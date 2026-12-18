using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public class CharacterEditorWindow : UFEEditorWindow
    {
        public static CharacterEditorWindow window;
        public static UFE3D.CharacterInfo sentCharacterInfo;
        private UFE3D.CharacterInfo characterInfo;

        private bool autoSave;
        private GameObject character;
        private HitBoxesScript hitBoxesScript;
        private bool characterPreviewToggle;

        private int bloodTypeChoice;
        private string[] bloodTypeChoices = new string[] { "Unknown", "O-", "O+", "A-", "A+", "B-", "B+", "AB-", "AB+" };

        private int selectedPrefabIndex;
        private GameObject selectedPrefab;
        private string prefabResourcePath;

        private bool prefabsOption;
        private bool hitBoxesOption;
        private bool hitBoxesToggle;
        private bool bendingSegmentsToggle;
        private bool nonAffectedJointsToggle;
        private bool altCostumesToggle;

        private bool physicsOption;
        private bool headLookOption;
        private bool customControlsOption;
        private bool gaugeDisplayOptions;
        private bool animationOptions;
        private bool moveSetOption;
        private bool aiInstructionsOption;
        private bool characterWarning;
        private bool moreSettingsToggle;
        private string errorMsg;

        [MenuItem("Window/UFE/Character Editor", false, 1)]
        public static void Initialize()
        {
            Initialize(true);
        }

        public static void Initialize(bool newWindow)
        {
            if (newWindow)
                window = EditorWindow.CreateInstance<CharacterEditorWindow>();
            else
                window = EditorWindow.GetWindow<CharacterEditorWindow>(false, "Character Editor", true);

            window.Show();
            window.Populate();
        }

        void OnDisable()
        {
            ClosePreview();
        }

        void OnDestroy()
        {
            ClosePreview();
        }

        void Update()
        {
            if (EditorApplication.isPlayingOrWillChangePlaymode && character != null)
            {
                ClosePreview();
            }
        }

        public override void Populate()
        {
            base.Populate();

            if (sentCharacterInfo != null)
            {
                ExcelConfig.Select(sentCharacterInfo);
                characterInfo = sentCharacterInfo;
                sentCharacterInfo = null;

                if (lockSelection && characterInfo != null)
                    CharacterEditorWindow.Initialize(true);
            }

            if (lockSelection && characterInfo != null)
                return;

            this.titleContent = new GUIContent("Character", (Texture)Resources.Load("Icons/Character"));

#if UFE_LITE
		    UFE.IsAiAddonInstalled = false;
#else
            UFE.IsAiAddonInstalled = UFE.IsInstalled("RuleBasedAI");
#endif
            UFE.IsControlFreak2Installed = UFE.IsInstalled("ControlFreak2.UFEBridge");

            GameConfig.ConfigRecord[] selection = ExcelConfig.Filter(typeof(UFE3D.CharacterInfo), SelectionMode.Assets);
            if (selection.Length > 0)
            {
                if (selection[0] == null) return;
                characterInfo = (UFE3D.CharacterInfo)selection[0];
            }
        }

        public override void OnGUI()
        {
            base.OnGUI();
            if (characterInfo == null)
            {
                GUILayout.BeginHorizontal("GroupBox");
                GUILayout.Label("Select a character file\nor create a new character.", UFEEditorUIStyle.LabelStyle);
                GUILayout.EndHorizontal();
                EditorGUILayout.Space();
                if (GUILayout.Button("Create new character"))
                    ExcelConfig.Create<CharacterInfo>();

                characterInfo = (CharacterInfo)ExcelConfig.Field("Or open an existing one:", characterInfo, typeof(CharacterInfo), false);
                return;
            }

            characterInfo = (CharacterInfo)UFEGUILayout.EditorHeader(characterInfo, ref autoSave);

            EditorGUILayout.BeginVertical(UFEEditorUIStyle.TitleStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
#if !UFE_LITE && !UFE_BASIC
                    EditorGUILayout.LabelField("", characterInfo.characterName == "" ? "New Character" : characterInfo.characterName + " " + (characterInfo.gameplayType == GameplayType._2DFighter ? "(2D)" : "(3D)"), UFEEditorUIStyle.TitleGUIStyle, GUILayout.Height(32));
#else
                    EditorGUILayout.LabelField("", characterInfo.characterName == ""? "New Character" : characterInfo.characterName, UFEEditorUIStyle.TitleGUIStyle, GUILayout.Height(32));
#endif
                    UFEGUILayout.PaneOptions("character:start");
                    lockSelection = GUILayout.Toggle(lockSelection, GUIContent.none, UFEEditorUIStyle.LockButtonStyle);
                }
                EditorGUILayout.EndHorizontal();
            }
            EditorGUILayout.EndVertical();

            scrollPos = EditorGUILayout.BeginScrollView(scrollPos);
            {
                // Character Info
                CharacterInfoOptionsUI.Edit(
                    characterInfo,
                    ref bloodTypeChoices,
                    ref bloodTypeChoice,
                    ref moreSettingsToggle
                );

                // Character Prefabs
                CharacterPrefabsOptionsUI.Edit(
                    ref prefabsOption,
                    ref altCostumesToggle,
                    ref characterWarning,
                    ref errorMsg,
                    characterInfo,
                    ValidatePrefab
                );

                // Hit Boxes
                HitBoxSetupOptionsUI.Edit(
                    ref hitBoxesOption,
                    ref hitBoxesToggle,
                    ref characterPreviewToggle,
                    ref selectedPrefabIndex,
                    ref prefabResourcePath,
                    ref selectedPrefab,
                    character,
                    hitBoxesScript,
                    characterInfo,
                    PreviewCharacter,
                    ClosePreview
                );

                // Animation Options
                CharacterAnimationOptionsUI.Edit(
                    ref animationOptions,
                    characterInfo
                );

                // Gauge Options
                CharacterGaugeOptionsUI.Edit(
                    ref gaugeDisplayOptions,
                    characterInfo
                );

                // Physics
                PhysicsOptionsUI.Edit(
                    ref physicsOption,
                    null,
                    characterInfo,
                    characterInfo.physics,
                    false,
                    "Physics"
                );

                // Head Look
                HeadLookOptionsUI.Edit(
                    ref headLookOption,
                    ref bendingSegmentsToggle,
                    ref nonAffectedJointsToggle,
                    characterInfo,
                    characterInfo.headLook
                );

                // Custom Controls
                CustomControlsOptionsUI.Edit(
                    ref customControlsOption,
                    characterInfo,
                    characterInfo.customControls
                );

                // Move Sets
                MoveSetsOptionsUI.Edit(
                    ref moveSetOption,
                    characterInfo
                );

#if !UFE_LITE
                // AI Instructions
                AIInstructionsOptionsUI.Edit(
                    ref aiInstructionsOption,
                    characterInfo
                );
#endif
            }
            EditorGUILayout.EndScrollView();


            Repaint();

            if (GUI.changed)
                ExcelConfig.Changed(characterInfo,autoSave);
        }

        public void PreviewCharacter(bool hasAnimator = false)
        {
            if (selectedPrefab == null) return;
            characterPreviewToggle = true;

            UFEGUILayout.ResetSceneView();

            if (character == null)
            {
                character = (GameObject)PrefabUtility.InstantiatePrefab(selectedPrefab);
                character.transform.position = new Vector3(0, 0, 0);
                character.transform.rotation = characterInfo.initialRotation.ToQuaternion();
                character.transform.localScale = characterInfo.initialScale.ToVector();
            }
            hitBoxesScript = character.GetComponent<HitBoxesScript>();
            hitBoxesScript.animationMaps = null;
            hitBoxesScript.previewAllBoxes = true;
            hitBoxesScript.UpdateRenderer();

            if (hasAnimator)
            {
                Animator animator = character.GetComponent<Animator>();
                if (animator == null)
                {
                    animator = character.AddComponent<Animator>();
                    animator.avatar = characterInfo.avatar;
                    if (animator.runtimeAnimatorController == null)
                        animator.runtimeAnimatorController = (RuntimeAnimatorController)Resources.Load("MC_Controller");
                }
            }
        }

        public void ClosePreview()
        {
            characterPreviewToggle = false;
            if (character != null)
            {
                DestroyImmediate(character);
                character = null;
            }
            selectedPrefab = null;
            hitBoxesScript = null;
        }

        public void ValidatePrefab(GameObject prefab, bool alt)
        {
            characterWarning = false;
            errorMsg = "";

            if (prefab != null)
            {
#if UNITY_2018_3_OR_NEWER
                if (PrefabUtility.GetPrefabAssetType(prefab) != PrefabAssetType.Regular)
                {
#else
            if (PrefabUtility.GetPrefabType(prefab) != PrefabType.Prefab) {
#endif
                    characterWarning = true;
                    errorMsg = "This character is not a prefab.";
                }
                else if (prefab.GetComponent<HitBoxesScript>() == null)
                {
                    characterWarning = true;
                    errorMsg = "This character doesn't have hitboxes!\n Please add the HitboxesScript and try again.";
                }
            }
        }
    }
}

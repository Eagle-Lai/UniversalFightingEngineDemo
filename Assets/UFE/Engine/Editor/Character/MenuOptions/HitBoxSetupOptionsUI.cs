using FPLibrary;
using System;
using UnityEditor;
using UnityEngine;


namespace UFE3D
{
    public static class HitBoxSetupOptionsUI
    {
        public static void Edit(
            ref bool showHitBoxesOption,
            ref bool hitBoxesToggle,
            ref bool characterPreviewToggle,
            ref int selectedPrefabIndex,
            ref string prefabResourcePath,
            ref GameObject selectedPrefab,
            GameObject character,
            HitBoxesScript hitBoxesScript,
            CharacterInfo characterInfo,
            Action<bool> PreviewCharacter,
            Action ClosePreview
        )
        {
            // Hit Boxes
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showHitBoxesOption = UFEEditorGUILayout.Foldout(showHitBoxesOption, "Hit Box Setup", null);
                    UFEGUILayout.PaneOptions("character:hitbox");
                }
                EditorGUILayout.EndHorizontal();

                if (showHitBoxesOption)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        EditorGUILayout.Space();
                        EditorGUI.indentLevel += 1;

                        int arraySize = characterInfo.alternativeCostumes.Length > 0 ? (characterInfo.alternativeCostumes.Length + 1) : 1;
                        string[] prefabSelect = new string[arraySize];
                        prefabSelect[0] = "Default";
                        for (int i = 0; i < characterInfo.alternativeCostumes.Length; i++)
                        {
                            if (characterInfo.alternativeCostumes[i].prefab != null)
                            {
                                prefabSelect[i + 1] = characterInfo.alternativeCostumes[i].name;
                            }
                        }
                        selectedPrefabIndex = EditorGUILayout.Popup("Prefab Selection:", selectedPrefabIndex, prefabSelect);

                        if (selectedPrefabIndex > 0)
                        {
                            if (characterInfo.alternativeCostumes[selectedPrefabIndex - 1].characterPrefabStorage == PrefabStorageType.PrefabReference)
                            {
                                selectedPrefab = characterInfo.alternativeCostumes[selectedPrefabIndex - 1].prefab;
                            }
                            else
                            {
                                prefabResourcePath = characterInfo.alternativeCostumes[selectedPrefabIndex - 1].prefabResourcePath;
                                selectedPrefab = Resources.Load<GameObject>(prefabResourcePath);
                            }
                        }
                        else
                        {
                            if (characterInfo.characterPrefabStorage == PrefabStorageType.PrefabReference)
                            {
                                selectedPrefab = characterInfo.characterPrefab;
                            }
                            else
                            {
                                prefabResourcePath = characterInfo.prefabResourcePath;
                                selectedPrefab = Resources.Load<GameObject>(prefabResourcePath);
                            }
                        }

                        if (selectedPrefab != null)
                        {
                            EditorGUILayout.Space();
                            EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                            {
                                EditorGUI.indentLevel += 1;
                                characterInfo.initialScale = UFEEditorGUILayout.FPVectorField("Scale", characterInfo.initialScale, characterInfo);
                                if (character != null) character.transform.localScale = characterInfo.initialScale.ToVector();

                                FPVector initRotation = UFEEditorGUILayout.FPVectorField("Rotation", characterInfo.initialRotation.eulerAngles, characterInfo);
                                characterInfo.initialRotation = FPQuaternion.Euler(initRotation);
                                if (character != null) character.transform.rotation = characterInfo.initialRotation.ToQuaternion();

                                EditorGUILayout.Space();
                                EditorGUI.indentLevel -= 1;
                            }
                            EditorGUILayout.EndVertical();

                            if (character != null)
                            {
                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                {
                                    EditorGUILayout.Space();

                                    if (characterInfo.animationType == AnimationType.Mecanim3D && UFEGUILayout.StyledButton("Force T-Pose"))
                                    {
                                        AnimationClip animationClip = (AnimationClip)Resources.Load("T-Pose");
                                        animationClip.SampleAnimation(character, 1);
                                    }

                                    EditorGUI.BeginDisabledGroup(UFEGUILayout.FindTransform("Head", character) == null);
                                    {
                                        if (UFEGUILayout.StyledButton("Auto-Setup for Mixamo Auto-rigger"))
                                        {
                                            if (EditorUtility.DisplayDialog("Replace Hitboxes?",
                                                                            "This action will delete your current hitbox setup. Are you sure you want to replace it?",
                                                                            "Yes", "No"))
                                            {
                                                hitBoxesScript.hitBoxes = new HitBox[0];
                                                for (int i = 0; i <= 14; i++)
                                                {
                                                    HitBox newHitBox = new HitBox();
                                                    if (i == 0)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.head;
                                                        newHitBox.collisionType = CollisionType.bodyCollider;
                                                        newHitBox.type = HitBoxType.high;
                                                        newHitBox._radius = .7;
                                                        newHitBox.position = UFEGUILayout.FindTransform("Head", character);
                                                    }
                                                    else if (i == 1)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.upperTorso;
                                                        newHitBox.collisionType = CollisionType.bodyCollider;
                                                        newHitBox.type = HitBoxType.high;
                                                        newHitBox._radius = .9f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("Spine2", character);
                                                    }
                                                    else if (i == 2)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.lowerTorso;
                                                        newHitBox.collisionType = CollisionType.bodyCollider;
                                                        newHitBox.type = HitBoxType.low;
                                                        newHitBox._radius = .9f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("Spine", character);
                                                    }
                                                    else if (i == 3)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.leftUpperArm;
                                                        newHitBox.collisionType = CollisionType.hitCollider;
                                                        newHitBox.type = HitBoxType.high;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("LeftArm", character);
                                                    }
                                                    else if (i == 4)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.rightUpperArm;
                                                        newHitBox.collisionType = CollisionType.hitCollider;
                                                        newHitBox.type = HitBoxType.high;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("RightArm", character);
                                                    }
                                                    else if (i == 5)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.leftForearm;
                                                        newHitBox.collisionType = CollisionType.noCollider;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("LeftForeArm", character);
                                                    }
                                                    else if (i == 6)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.rightForearm;
                                                        newHitBox.collisionType = CollisionType.noCollider;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("RightForeArm", character);
                                                    }
                                                    else if (i == 7)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.leftHand;
                                                        newHitBox.collisionType = CollisionType.noCollider;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("LeftHand", character);
                                                    }
                                                    else if (i == 8)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.rightHand;
                                                        newHitBox.collisionType = CollisionType.noCollider;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("RightHand", character);
                                                    }
                                                    else if (i == 9)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.leftThigh;
                                                        newHitBox.collisionType = CollisionType.hitCollider;
                                                        newHitBox.type = HitBoxType.low;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("LeftUpLeg", character);
                                                    }
                                                    else if (i == 10)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.rightThigh;
                                                        newHitBox.collisionType = CollisionType.hitCollider;
                                                        newHitBox.type = HitBoxType.low;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("RightUpLeg", character);
                                                    }
                                                    else if (i == 11)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.leftCalf;
                                                        newHitBox.collisionType = CollisionType.hitCollider;
                                                        newHitBox.type = HitBoxType.low;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("LeftLeg", character);
                                                    }
                                                    else if (i == 12)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.rightCalf;
                                                        newHitBox.collisionType = CollisionType.hitCollider;
                                                        newHitBox.type = HitBoxType.low;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("RightLeg", character);
                                                    }
                                                    else if (i == 13)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.leftFoot;
                                                        newHitBox.collisionType = CollisionType.hitCollider;
                                                        newHitBox.type = HitBoxType.low;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("LeftFoot", character);
                                                    }
                                                    else if (i == 14)
                                                    {
                                                        newHitBox.bodyPart = BodyPart.rightFoot;
                                                        newHitBox.collisionType = CollisionType.hitCollider;
                                                        newHitBox.type = HitBoxType.low;
                                                        newHitBox._radius = .5f;
                                                        newHitBox.position = UFEGUILayout.FindTransform("RightFoot", character);
                                                    }
                                                    hitBoxesScript.hitBoxes = UFEGUILayout.AddElement<HitBox>(hitBoxesScript.hitBoxes, newHitBox);
                                                }
                                            }
                                        }
                                    }
                                    EditorGUI.EndDisabledGroup();

                                    hitBoxesToggle = UFEEditorGUILayout.Foldout(hitBoxesToggle, "Hit Boxes", null);
                                    if (hitBoxesToggle)
                                    {
                                        EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                                        {
                                            hitBoxesScript.collisionBoxSize = characterInfo.physics._groundCollisionMass;
                                            for (int i = 0; i < hitBoxesScript.hitBoxes.Length; i++)
                                            {
                                                EditorGUILayout.Space();
                                                EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubArrayElementStyle);
                                                {
                                                    EditorGUILayout.Space();
                                                    EditorGUILayout.BeginHorizontal();
                                                    {
                                                        hitBoxesScript.hitBoxes[i].bodyPart = (BodyPart)UFEEditorGUILayout.EnumPopup("Body Part:", hitBoxesScript.hitBoxes[i].bodyPart, characterInfo);
                                                        if (GUILayout.Button("", "PaneOptions"))
                                                        {
                                                            UFEGUILayout.PaneOptions<HitBox>(characterInfo, hitBoxesScript.hitBoxes, hitBoxesScript.hitBoxes[i], delegate (HitBox[] newElement) { hitBoxesScript.hitBoxes = newElement; });
                                                        }
                                                    }
                                                    EditorGUILayout.EndHorizontal();
                                                    hitBoxesScript.hitBoxes[i].position = (Transform)UFEEditorGUILayout.ObjectField("Link:", hitBoxesScript.hitBoxes[i].position, typeof(Transform), characterInfo);

                                                    if (characterInfo.gameplayType == GameplayType._2DFighter)
                                                        hitBoxesScript.hitBoxes[i].shape = (HitBoxShape)UFEEditorGUILayout.EnumPopup("Shape:", hitBoxesScript.hitBoxes[i].shape, characterInfo);
                                                    else
                                                        hitBoxesScript.hitBoxes[i].shape = HitBoxShape.circle;

                                                    if (hitBoxesScript.hitBoxes[i].shape == HitBoxShape.circle)
                                                    {
                                                        hitBoxesScript.hitBoxes[i]._radius = UFEEditorGUILayout.Slider("Radius:", hitBoxesScript.hitBoxes[i]._radius, .1f, 10, characterInfo);
                                                        hitBoxesScript.hitBoxes[i]._offSet = UFEEditorGUILayout.FPVector2Field("Off Set:", hitBoxesScript.hitBoxes[i]._offSet, characterInfo);
                                                    }
                                                    else
                                                    {
                                                        hitBoxesScript.hitBoxes[i]._rect = UFEEditorGUILayout.FPRectField("Rectangle:", hitBoxesScript.hitBoxes[i]._rect, characterInfo);
                                                    }
                                                    hitBoxesScript.hitBoxes[i].invertOnRightSide = UFEEditorGUILayout.Toggle("Invert On Right Side", hitBoxesScript.hitBoxes[i].invertOnRightSide, characterInfo);

                                                    hitBoxesScript.hitBoxes[i].collisionType = (CollisionType)UFEEditorGUILayout.EnumPopup("Collision Type:", hitBoxesScript.hitBoxes[i].collisionType, characterInfo);
                                                    EditorGUI.BeginDisabledGroup(hitBoxesScript.hitBoxes[i].collisionType == CollisionType.noCollider || hitBoxesScript.hitBoxes[i].collisionType == CollisionType.throwCollider);
                                                    {
                                                        hitBoxesScript.hitBoxes[i].type = (HitBoxType)UFEEditorGUILayout.EnumPopup("Hit Box Type:", hitBoxesScript.hitBoxes[i].type, characterInfo);
                                                    }
                                                    EditorGUI.EndDisabledGroup();

                                                    hitBoxesScript.hitBoxes[i].defaultVisibility = UFEEditorGUILayout.Toggle("Default Visibility", hitBoxesScript.hitBoxes[i].defaultVisibility, characterInfo);
                                                    EditorGUILayout.Space();
                                                }
                                                EditorGUILayout.EndVertical();
                                            }
                                            if (UFEGUILayout.StyledButton("New Hit Box"))
                                                hitBoxesScript.hitBoxes = UFEGUILayout.AddElement<HitBox>(hitBoxesScript.hitBoxes, new HitBox());

                                        }
                                        EditorGUILayout.EndVertical();
                                    }

                                    EditorGUILayout.Space();
                                    EditorGUILayout.BeginHorizontal();
                                    {
                                        if (UFEGUILayout.StyledButton("Reset Scene View"))
                                        {
                                            UFEGUILayout.ResetSceneView();
                                        }
                                        if (UFEGUILayout.StyledButton("Apply Changes"))
                                        {
                                            Vector3 originalScale = character.transform.localScale;
                                            Quaternion originalRotation = character.transform.rotation;
                                            character.transform.localScale = new Vector3(1, 1, 1);
                                            character.transform.rotation = Quaternion.identity;
#if UNITY_2018_3_OR_NEWER
                                            PrefabUtility.ApplyPrefabInstance(character, InteractionMode.AutomatedAction);
#elif UNITY_2018_2
                                            PrefabUtility.ReplacePrefab(character, PrefabUtility.GetCorrespondingObjectFromSource(character), ReplacePrefabOptions.ConnectToPrefab);
#else
                                            PrefabUtility.ReplacePrefab(character, PrefabUtility.GetPrefabParent(character), ReplacePrefabOptions.ConnectToPrefab);
#endif
                                            character.transform.localScale = originalScale;
                                            character.transform.rotation = originalRotation;

                                            hitBoxesScript.animationMaps = null;
                                        }
                                    }
                                    EditorGUILayout.EndHorizontal();
                                    EditorGUILayout.Space();
                                }
                                EditorGUILayout.EndVertical();
                            }

                            if (!characterPreviewToggle)
                            {
                                if (UFEGUILayout.StyledButton("Open Character"))
                                {
                                    EditorWindow.FocusWindowIfItsOpen<SceneView>();
                                    PreviewCharacter(characterInfo.animationType == AnimationType.Mecanim3D || characterInfo.animationType == AnimationType.Mecanim2D);
                                }
                            }
                            else
                            {
                                if (UFEGUILayout.StyledButton("Close Character")) ClosePreview();
                            }
                        }
                        else
                        {
                            GUILayout.BeginHorizontal("GroupBox");
                            GUILayout.Label("Select a character prefab first", "CN EntryWarn");
                            GUILayout.EndHorizontal();
                        }

                        EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.Space();
                    EditorGUILayout.EndVertical();
                }
                else
                {
                    ClosePreview();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
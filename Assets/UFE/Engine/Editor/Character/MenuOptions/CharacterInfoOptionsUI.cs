using UnityEditor;
using UnityEngine;

namespace UFE3D
{
    public static class CharacterInfoOptionsUI
    {
        public static void Edit(
            CharacterInfo characterInfo,
            ref string[] bloodTypeChoices,
            ref int bloodTypeChoice,
            ref bool moreSettingsToggle
        )
        {
            // Character Info and Basic Settings
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
#if !UFE_LITE && !UFE_BASIC
                EditorGUIUtility.labelWidth = 120;
                characterInfo.gameplayType = (GameplayType)UFEEditorGUILayout.EnumPopup("Gameplay Type:", characterInfo.gameplayType, characterInfo);
                EditorGUIUtility.labelWidth = 150;
#endif
                EditorGUILayout.BeginHorizontal();
                {
                    characterInfo.profilePictureSmall = (Texture2D)UFEEditorGUILayout.ObjectField(characterInfo.profilePictureSmall, typeof(Texture2D), characterInfo, GUILayout.Width(100), GUILayout.Height(122));

                    EditorGUILayout.BeginVertical();
                    {
                        EditorGUIUtility.labelWidth = 90;
                        characterInfo.characterName = UFEEditorGUILayout.TextField("Name:", characterInfo.characterName, characterInfo);
                        characterInfo.lifePoints = UFEEditorGUILayout.IntField("Life Points:", characterInfo.lifePoints, characterInfo);
                        characterInfo.gender = (Gender)UFEEditorGUILayout.EnumPopup("Gender:", characterInfo.gender, characterInfo);
                        bloodTypeChoice = EditorGUILayout.Popup("Blood Type:", bloodTypeChoice, bloodTypeChoices);
                        characterInfo.bloodType = bloodTypeChoices[bloodTypeChoice];
                        characterInfo.age = UFEEditorGUILayout.IntField("Age:", characterInfo.age, characterInfo);
                        characterInfo.height = UFEEditorGUILayout.Fix64Field("Height:", characterInfo.height, characterInfo);
                    }
                    EditorGUILayout.EndVertical();
                }
                EditorGUILayout.EndHorizontal();

                moreSettingsToggle = UFEEditorGUILayout.Foldout(moreSettingsToggle, "More Settings", null);
                if (moreSettingsToggle)
                {
                    EditorGUI.indentLevel += 1;
                    EditorGUIUtility.labelWidth = 190;
                    characterInfo.usePicAsIcon = UFEEditorGUILayout.Toggle("Use Picture as Project Icon", characterInfo.usePicAsIcon, characterInfo);
                    characterInfo.profilePictureBig = (Texture2D)UFEEditorGUILayout.ObjectField("Large Portrait:", characterInfo.profilePictureBig, typeof(Texture2D), characterInfo);
                    EditorGUILayout.Space();

                    characterInfo.selectionAnimation = (AnimationClip)UFEEditorGUILayout.ObjectField("Selection Animation:", characterInfo.selectionAnimation, typeof(AnimationClip), characterInfo);
                    characterInfo.selectionSound = (AudioClip)UFEEditorGUILayout.ObjectField("Selection Sound:", characterInfo.selectionSound, typeof(AudioClip), characterInfo);
                    characterInfo.deathSound = (AudioClip)UFEEditorGUILayout.ObjectField("Defeat Sound:", characterInfo.deathSound, typeof(AudioClip), characterInfo);

                    EditorGUIUtility.labelWidth = 200;
                    EditorGUILayout.LabelField("Description:", GUILayout.Width(200));
                    Rect rect = GUILayoutUtility.GetRect(50, 50);
                    EditorStyles.textField.wordWrap = true;
                    characterInfo.characterDescription = EditorGUI.TextArea(rect, characterInfo.characterDescription);

                    EditorGUI.indentLevel -= 1;
                }
            }

            EditorGUIUtility.labelWidth = 150;
            EditorGUILayout.EndVertical();
        }
    }
}
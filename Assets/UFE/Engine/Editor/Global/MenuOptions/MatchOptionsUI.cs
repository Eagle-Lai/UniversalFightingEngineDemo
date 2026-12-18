using UnityEditor;

namespace UFE3D
{
    public static class MatchOptionsUI
    {
        public static void Edit(
            ref bool showMatchOptions,
            ref bool characterRotationOptions,
            ref bool roundOptions,
            ref bool counterHitOptions,
            ref bool comboOptions,
            ref bool bounceOptions,
            ref bool blockOptions,
            ref bool knockDownOptions,
            ref bool hitOptions,
            GlobalInfo globalInfo
        )
        {
            // Match Options
            EditorGUILayout.BeginVertical(UFEEditorUIStyle.RootGroupStyle);
            {
                EditorGUILayout.BeginHorizontal();
                {
                    showMatchOptions = UFEEditorGUILayout.Foldout(showMatchOptions, "Match Options", null);
                    UFEGUILayout.PaneOptions("global:match");
                }
                EditorGUILayout.EndHorizontal();

                if (showMatchOptions)
                {
                    EditorGUILayout.BeginVertical(UFEEditorUIStyle.SubGroupStyle);
                    {
                        //EditorGUI.indentLevel += 1;

                        // Round Options
                        RoundOptionsUI.Edit(
                            ref roundOptions,
                            globalInfo
                        );

                        // Block Options
                        BlockOptionsUI.Edit(
                            ref blockOptions,
                            globalInfo,
                            globalInfo.blockOptions
                        );

                        // Combo Options
                        ComboOptionsUI.Edit(
                            ref comboOptions,
                            globalInfo,
                            globalInfo.comboOptions
                        );

                        // Dizzy Options
                        /*DizzyOption.Edit(
                            ref dizzyOptions,
                            globalInfo,
                            globalInfo.dizzyOptions
                        );*/

                        // Character Rotation Options
                        CharacterRotationOptionsUI.Edit(
                            ref characterRotationOptions,
                            globalInfo
                        );

                        // Counter Hit Options
                        CounterHitOptionsUI.Edit(
                            ref counterHitOptions,
                            globalInfo,
                            globalInfo.counterHitOptions
                        );

                        // Bounce Options
                        BounceOptionsUI.Edit(
                            ref bounceOptions,
                            globalInfo
                        );

                        // Knock Down Options
                        KnockDownOptionsUI.Edit(
                            ref knockDownOptions,
                            globalInfo,
                            globalInfo.knockDownOptions
                        );

                        // Hit Effects Options
                        HitEffectsOptionsUI.Edit(
                            ref hitOptions,
                            globalInfo
                        );

                        //EditorGUI.indentLevel -= 1;
                    }
                    EditorGUILayout.EndVertical();
                }
            }
            EditorGUILayout.EndVertical();
        }
    }
}
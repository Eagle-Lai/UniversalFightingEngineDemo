//Maya ASCII 2025 scene
//Name: 09_MoChao.ma
//Last modified: Tue, Dec 29, 2026 05:48:55 PM
//Codeset: 936
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "23CF47BC-4E94-FCC1-E542-1ABEF46A53FE";
createNode transform -s -n "persp";
	rename -uid "6A2E93A0-41A0-0133-44A2-958364B43356";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "3BAA86B2-4043-3CF8-6236-EE9EC74B5B7B";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "18D29618-469F-5349-8BBA-86BA9DFB112C";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "CADE4146-415A-A432-D331-5692A9D2F790";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
createNode transform -s -n "front";
	rename -uid "094FE3FF-438C-9613-E40A-77A6EF06F97D";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "6CB6055D-4D33-9DB3-37E1-83B4046F0FF0";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
createNode transform -s -n "side";
	rename -uid "AED14C1F-4A3F-595C-7444-F3ABE04654F6";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "6FE657FE-4F70-1EED-FA89-509943DB9529";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode joint -n "J_root";
	rename -uid "B5D1B02C-41A5-8F4B-D0DC-8296C695519C";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_pelvis" -p "J_root";
	rename -uid "06BB4D60-4216-B471-1393-BCBA3F9AF9F1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_spine" -p "J_pelvis";
	rename -uid "E0D961BE-458B-9B20-44A7-1E84F51E5A7F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 14.843969345092773 8.8817841970012523e-16 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_chest" -p "J_spine";
	rename -uid "49664DD6-4AE2-3507-5E04-12B0516B8AC6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 22.648735046386719 0.62636977434158325 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_neck" -p "J_chest";
	rename -uid "F5C58EF7-4D1A-2D2C-7539-11B39C0E6E06";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 17.415067672729492 0.21873229742050171 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_head" -p "J_neck";
	rename -uid "F91B6E2C-4866-14FF-3D96-D2B63FCB4AC1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 10.403703689575195 0.78544783592224121 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_L" -p "J_head";
	rename -uid "AB2F0B7A-42B3-84D4-E254-62901905FFF6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 7.5850396156311035 6.1205277442932129 12.381242752075195 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_R" -p "J_head";
	rename -uid "35A1C06C-47E3-479A-1DE5-CD872B1FCCCE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -7.5850396156311035 6.1205277442932129 12.381242752075195 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_jaw" -p "J_head";
	rename -uid "209C0564-494E-BFD7-9957-BFAF0E7F913A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 4 7 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_tendril_inner_L" -p "J_head";
	rename -uid "1B940A18-490D-B170-B972-DE9F014AC910";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.1376111507415771 2.0282449722290039 11.851313591003418 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_tendril_inner_LEnd" -p "J_tendril_inner_L";
	rename -uid "70F0513A-4416-6AC7-1939-E3AA353E5403";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.1758396625518799 -4.9493651390075684 3.4269883632659912 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.4200000000000001;
	setAttr ".fbxID" 5;
createNode joint -n "J_tendril_outer_L" -p "J_head";
	rename -uid "B1EE2992-4B11-973D-0322-6DBF0E4CA227";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 7.8147087097167969 2.488577127456665 10.215792655944824 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_tendril_outer_LEnd" -p "J_tendril_outer_L";
	rename -uid "B11CE2C6-45FB-0AFF-C0D4-48BECEF396D6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.6741559505462646 -2.7259514331817627 2.4044148921966553 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.4200000000000001;
	setAttr ".fbxID" 5;
createNode joint -n "J_tendril_inner_R" -p "J_head";
	rename -uid "9E6FCB19-494E-B237-1191-B98A3FD7665D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.1376111507415771 2.0282449722290039 11.851313591003418 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_tendril_inner_REnd" -p "J_tendril_inner_R";
	rename -uid "3EE4AF1F-42FE-8999-C111-A8A0B09B3D06";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.1758396625518799 -5.3928451538085938 3.4269883632659912 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.4200000000000001;
	setAttr ".fbxID" 5;
createNode joint -n "J_tendril_outer_R" -p "J_head";
	rename -uid "EDED3822-4B4B-2B58-56D6-0B9F0E54335F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -7.9340171813964844 2.3473954200744629 10.041801452636719 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_tendril_outer_REnd" -p "J_tendril_outer_R";
	rename -uid "6F40C93E-4523-51BF-D1DC-1E8A24E6EF94";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.2780969142913818 -3.1923980712890625 4.1679439544677734 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.4200000000000001;
	setAttr ".fbxID" 5;
createNode joint -n "J_pen" -p "J_tendril_outer_REnd";
	rename -uid "70F3A73C-424D-75C6-CC34-EC840A57755F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.3053390979766846 -3.1170346736907959 4.513740062713623 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_L" -p "J_chest";
	rename -uid "8146D234-47E2-40C5-E2BF-488A2B2CD2EB";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 6.7767243385314941 15.901918411254883 -0.05170036107301712 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_L" -p "J_clavicle_L";
	rename -uid "707517A4-43C0-FA7D-86D3-BDBA8306F597";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 14.400539398193359 -3.2154443264007568 -0.57466942071914673 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_L" -p "J_shoulder_L";
	rename -uid "8EA8AFE1-4C58-ABF2-9319-5B86B8E9D18C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 15.987342834472656 -27.24211311340332 -0.44740697741508484 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_L" -p "J_elbow_L";
	rename -uid "5D78AAA2-4953-3B48-166E-9FB2C1BED36D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 7.8743629455566406 -8.3515968322753906 26.476551055908203 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_L" -p "J_wrist_L";
	rename -uid "0663FD14-4787-7E2F-B8C3-929D328B9ED9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.8612347841262817 0.42951571941375732 7.158595085144043 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_L" -p "J_palm_L";
	rename -uid "0DAA48EA-406D-1E33-FF84-93B78EE7060D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_disc" -p "J_grip_L";
	rename -uid "B44D6AF0-4054-535E-9596-B4B6C444ECE2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.2805564403533936 5.0377974510192871 8.8562030792236328 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_L" -p "J_palm_L";
	rename -uid "6D9C9FDF-40C4-4CEF-C1A8-50AEE55CEBF8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.1514832973480225 0.01176100317388773 -0.28286206722259521 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_L" -p "J_index1_L";
	rename -uid "D9E6EFA7-4B01-F0EF-C888-38A7EB5F9704";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.59591960906982422 0.52916145324707031 2.0572471618652344 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_L" -p "J_index2_L";
	rename -uid "ED2103F9-48AE-0C38-56F6-24826AA2D20D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.94892072677612305 0.30677604675292969 2.4015822410583496 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_L" -p "J_palm_L";
	rename -uid "86473154-4094-9CB7-BE97-1C831005D2AA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.2369364500045776 0.05818968266248703 0.67523300647735596 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_L" -p "J_middle1_L";
	rename -uid "61D83CDD-4C10-4D48-BC69-0C92F72972FE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.61909055709838867 0.54821395874023438 2.2997207641601562 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_L" -p "J_middle2_L";
	rename -uid "E5034BCE-4FE0-6D71-D024-12A8EBB0A250";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.81913232803344727 0.29587841033935547 2.7433156967163086 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_L" -p "J_palm_L";
	rename -uid "6A6C4BB5-4BA1-A4DC-51C4-429BDE98978C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.86199444532394409 0.029382044449448586 0.92902576923370361 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_L" -p "J_ringFinger1_L";
	rename -uid "1E216A5B-45D1-EDD3-2C6E-D2BC735E9AB8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.54265594482421875 0.53677082061767578 2.1689462661743164 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_L" -p "J_ringFinger2_L";
	rename -uid "61B3D30D-4F09-3916-F349-3C8319AC559C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.57282638549804688 0.30287361145019531 2.6284122467041016 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_L" -p "J_palm_L";
	rename -uid "E46A48B3-43ED-2C93-D0C6-26BE608421CB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.0800979137420654 -0.048061080276966095 0.71071207523345947 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_L" -p "J_little1_L";
	rename -uid "8FF49852-447F-2DBD-0624-98B91D6B12A6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.41804647445678711 0.50276470184326172 1.8230905532836914 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_L" -p "J_little2_L";
	rename -uid "FDA0894B-485F-C464-8359-328FF202DE7C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.24998569488525391 0.32658767700195312 2.2444548606872559 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_L" -p "J_palm_L";
	rename -uid "2E4F9AB3-46EB-7519-3E35-99B6BD4BA253";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.7792600393295288 0.93245059251785278 -5.4961271286010742 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_L" -p "J_thumb1_L";
	rename -uid "F4CB1433-4387-C0CB-6082-F0BE4E056734";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.9670286178588867 0.57303714752197266 0.66793346405029297 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_L" -p "J_thumb2_L";
	rename -uid "CAD5B5C5-4E52-AF31-C4FE-528DF37DDF74";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.2092695236206055 0.45513725280761719 1.107083797454834 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_L" -p "J_elbow_L";
	rename -uid "282A38EF-4494-F697-1477-B1A7FA88090F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 4.8821048736572266 -5.1779899597167969 16.415462493896484 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_L" -p "J_shoulder_L";
	rename -uid "6A81B15C-4EAF-2620-B00F-4B897BA135D9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 15.987342834472656 -27.24211311340332 -0.44740697741508484 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_mantle_L" -p "J_shoulder_L";
	rename -uid "4691BF1B-405E-BEAC-AFE9-98BA673BD869";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 1.4210854715202004e-14 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_R" -p "J_chest";
	rename -uid "07C971DF-4B70-7667-A3A2-6A8B75C400EB";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -6.7767243385314941 15.901918411254883 -0.05170036107301712 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_R" -p "J_clavicle_R";
	rename -uid "4E2AC952-424E-879D-322F-68B773B20699";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -14.400539398193359 -3.2154443264007568 -0.57466942071914673 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_R" -p "J_shoulder_R";
	rename -uid "C3BE550C-4F75-7C93-397B-B881F77FB987";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -15.987342834472656 -27.24211311340332 -0.44740697741508484 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_R" -p "J_elbow_R";
	rename -uid "0F674F5B-499C-C34D-99C1-B899C40A99BC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -10.210821151733398 -25.154214859008789 6.1046195030212402 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_R" -p "J_wrist_R";
	rename -uid "2BF41878-4671-1D35-4FC1-239FE640EF02";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.7188162803649902 -6.6977658271789551 1.6254656314849854 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_R" -p "J_palm_R";
	rename -uid "75E96677-4B24-194D-1731-F6911F7F5F64";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 0 1.4210854715202004e-14 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_R" -p "J_palm_R";
	rename -uid "73BC5441-4B76-3576-450E-70BB84AC66E0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.3465436697006226 0.78551024198532104 2.7246975898742676 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_R" -p "J_index1_R";
	rename -uid "AD3555D7-4904-6098-21CB-F6AF19B0FB21";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.7846369743347168 -2.0491447448730469 0.64018714427947998 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_R" -p "J_index2_R";
	rename -uid "1050FA91-47D0-F710-1C66-8CB3DC2A97CE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.40543413162231445 -2.3008718490600586 1.1704771518707275 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_R" -p "J_palm_R";
	rename -uid "7CD8E1B3-4A4F-30ED-8E85-05A99A42A349";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.67342889308929443 -0.41060143709182739 1.0806145668029785 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_R" -p "J_middle1_R";
	rename -uid "55D724FE-4281-FA21-8A7B-4CB8828A4C75";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.82122325897216797 -2.3712167739868164 0.68923956155776978 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_R" -p "J_middle2_R";
	rename -uid "EBC6AE62-4F3E-AF96-CC36-18B71E9E4030";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.21921920776367188 -2.7091846466064453 1.2004250288009644 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_R" -p "J_palm_R";
	rename -uid "4AC58660-4E50-97B5-7C13-7C96985C3689";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.246771439909935 -0.97806912660598755 -0.72219902276992798 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_R" -p "J_ringFinger1_R";
	rename -uid "DE6B5DA0-464D-DD4B-BAC9-EC9C1A47D0CB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.69414377212524414 -2.4559440612792969 0.6867792010307312 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_R" -p "J_ringFinger2_R";
	rename -uid "C46A9751-459C-04B2-F656-509F3ED0ADB2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.2698211669921875 -2.7661552429199219 1.2213075160980225 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_R" -p "J_palm_R";
	rename -uid "BAC9A15F-4DCF-2B88-31E3-54A659DA4450";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.3276978731155396 -1.1091889142990112 -2.6303329467773438 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_R" -p "J_little1_R";
	rename -uid "662AC9DD-4952-6FF8-2A21-DCAD271874BE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.43050432205200195 -2.3552637100219727 0.6219480037689209 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_R" -p "J_little2_R";
	rename -uid "225FAAC0-42DE-2784-8B20-FDB3B7D9C9C9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.87420749664306641 -2.5058565139770508 1.1438354253768921 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_R" -p "J_palm_R";
	rename -uid "D3EC1121-4867-6299-A35D-10B91805C133";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.8167997598648071 5.0699996948242188 2.256011962890625 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_R" -p "J_thumb1_R";
	rename -uid "E8D0940E-43C9-B036-D0D0-D9829FE15714";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.55359697341918945 -0.72256660461425781 1.9381105899810791 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_R" -p "J_thumb2_R";
	rename -uid "31F4AD94-472F-6C6B-35AE-1BAD11464BDF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.50061225891113281 -1.7505817413330078 1.7753254175186157 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_R" -p "J_elbow_R";
	rename -uid "F928D549-4599-7FBE-4B36-078EB227A55A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -6.3307094573974609 -15.595613479614258 3.7848641872406006 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_R" -p "J_shoulder_R";
	rename -uid "4C3A471F-4A39-4603-323B-409BB0F0502D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -15.987342834472656 -27.24211311340332 -0.44740697741508484 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_mantle_R" -p "J_shoulder_R";
	rename -uid "47D7DA8C-4F02-FF9A-07B7-7D98AD5FCDF3";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -4.4408920985006262e-16 1.4210854715202004e-14 -1.4210854715202004e-14 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_cape" -p "J_chest";
	rename -uid "BC273D0B-40D8-2367-79C7-3DA381222921";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 0 -12 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_scroll" -p "J_chest";
	rename -uid "61A67B3B-491C-E1BE-80E6-3180F67199AD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 28.198570251464844 18.810977935791016 -25.076642990112305 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_unroll" -p "J_scroll";
	rename -uid "C72DD032-4AFB-F0FA-8C65-E8AD96EAA296";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -57.041408538818359 -60.616687774658203 -10.096484184265137 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_L" -p "J_pelvis";
	rename -uid "719849F4-4205-04F6-BC1C-15A01E11D79E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 10.041801452636719 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_L" -p "J_hip_L";
	rename -uid "B750283F-4A1C-7037-8AC1-0F88486A8838";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 4.1757984161376953 -41.986660003662109 2.1773805618286133 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_L" -p "J_knee_L";
	rename -uid "E4A2E3F9-4859-5C94-09ED-B5B64B56C0CE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.5850181579589844 -40.564899444580078 -2.1773805618286133 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_L" -p "J_ankle_L";
	rename -uid "E8AA85F6-4A0C-8EE6-BE42-93897BD97E24";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -5.8162908554077148 11.929588317871094 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_L" -p "J_pelvis";
	rename -uid "99610237-4ADB-9D12-14D7-558C7BF1FB70";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 10.041801452636719 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_R" -p "J_pelvis";
	rename -uid "A855161B-4A1C-6935-3496-82ADBB1C3555";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -10.041801452636719 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_R" -p "J_hip_R";
	rename -uid "14456711-4C8E-021C-8CFF-F6BDD494F13E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -4.1757984161376953 -41.986660003662109 2.1773805618286133 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_R" -p "J_knee_R";
	rename -uid "453EDFB1-4FAF-124F-A65D-23BC15392FD1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.5850181579589844 -40.564899444580078 -2.1773805618286133 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_R" -p "J_ankle_R";
	rename -uid "24416613-4D45-B7EC-5DA8-9FB5D6A96BBB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -5.8162908554077148 11.929588317871094 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_R" -p "J_pelvis";
	rename -uid "BCD1346C-4D68-2D44-00A3-908B92CEF878";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -10.041801452636719 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "766708DD-49FD-DE0A-0B47-76A80CB282EB";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "4E031B0F-4E43-3C13-98DE-598F53C30DFF";
createNode displayLayer -n "defaultLayer";
	rename -uid "C35278AD-4849-67B7-6C18-EA9845CB41D1";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "2F907A32-452F-578F-9638-1E946055EDED";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "ABDCE1AA-437F-3E6B-3A82-7595C3A1AC67";
	setAttr ".g" yes;
createNode animCurveTA -n "J_ankle_L_rotateX";
	rename -uid "583DDA81-4D9A-5474-9A66-588E686D2BFF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -16.03802490234375 2 -16.03802490234375
		 3 -16.03802490234375 4 -16.03802490234375 5 -17.270540104478393 6 -20.945483463662011
		 7 -25.462580297862594 8 -34.088428878784178 9 -38.158420562744141 10 -38.158420562744141
		 11 -38.158420562744141 12 -36.901919429959101 13 -21.40231209771974 14 -19.910458084515163
		 15 -20.885128021240234 16 -20.885128021240234 17 -20.885128021240234 18 -20.921136856079105
		 19 -21.358402107443126 20 -21.757945407071084 21 -21.059892063208178 22 -18.97065036670692
		 23 -16.637950611763259 24 -16.03802490234375 25 -16.03802490234375 26 -16.03802490234375
		 27 -16.03802490234375 28 -16.03802490234375 29 -16.03802490234375 30 -16.03802490234375
		 31 -16.03802490234375 32 -16.03802490234375 33 -16.03802490234375 34 -16.03802490234375
		 38 -42.697086334228516 39 -45.557757573296428 40 -48.720652486600031 41 -48.809907073974628
		 42 -43.004980662663776 43 -75.723941965435444 44 -107.9550643283948 45 -121.20921683050666
		 46 -120.83592811149803 47 -119.11664794921877 48 -120.28768696697392 49 -111.56546294720317
		 50 -38.158420562744141 51 -38.158420562744141 52 -38.158420562744141 53 -38.158420562744141
		 54 -34.663656808561136 55 -20.25587263690208 56 -20.885128021240234 57 -18.918549994413542
		 58 -18.080580622452455 59 -16.849428459697844 60 -16.03802490234375 61 -16.03802490234375
		 62 -16.03802490234375 63 -16.03802490234375 64 -16.03802490234375 65 -16.03802490234375
		 66 -16.03802490234375 67 -16.03802490234375 68 -16.03802490234375 69 -16.03802490234375
		 70 -16.03802490234375 71 -16.03802490234375 72 -16.03802490234375 73 -16.03802490234375
		 74 -16.03802490234375 75 -16.03802490234375 76 -16.03802490234375 80 -42.697086334228516
		 81 -41.511894201473311 82 -38.110160843815123 83 -32.339456880000057 84 -24.948214660882972
		 85 -18.007623571382933 86 -15.051127025260365 87 -16.703270740325827 88 -20.899592870666943
		 89 -28.166010281445967 90 -41.836510878040492 91 -38.346375198364171 92 -13.930133458028779
		 93 0.63287742024381421 94 7.8371234884942131 95 10.635708557140214 96 4.8341294843527791
		 97 -6.0597351341245886 98 -13.376324458585685 99 -15.667127305432251 100 -19.046736364430487
		 101 -26.394672370944914 102 -38.158420562744141 103 -38.158420562744141 104 -38.158420562744141
		 105 -38.158420562744141 106 -38.158420562744141 107 -36.529168908961125 108 -29.191102215056649
		 109 -23.65123602762036 110 -20.362149489646047 111 -17.081281732130229 112 -16.03802490234375
		 113 -16.03802490234375 114 -16.03802490234375 115 -16.03802490234375 116 -16.03802490234375
		 117 -16.03802490234375 118 -16.03802490234375 119 -16.03802490234375 120 -16.03802490234375
		 121 -16.03802490234375 122 -16.03802490234375 123 -16.03802490234375 127 -16.03802490234375
		 128 -16.695554649323824 129 -18.06673761894265 130 -19.170700881501446 131 -19.650632677379917
		 132 -20.128022645624309 133 -21.176207823923654 134 -21.38668914493898 135 -20.89585088680715
		 136 -22.921511253220697 137 -31.463736873086564 138 -38.158420562744141 139 -38.158420562744141
		 140 -38.158420562744141 141 -38.158420562744141 142 -38.158420562744141 143 -49.384024525506192
		 144 -81.303797533184479 145 -83.031309557512444 146 -74.708437932209065 147 -73.554087126284216
		 148 -78.819765464529709 149 -81.495981248281382 150 -64.001698296784852 151 -33.343860522307558
		 152 -20.055441021283482 153 -16.03802490234375 154 -22.647632876908645 155 -22.845464608474657
		 156 -20.93611393294529 157 -21.313651706689885 158 -21.736231195560929 159 -21.513696274384358
		 160 -20.167814907897913 161 -18.074921548159754 162 -16.357963268396798 163 -16.03802490234375
		 164 -16.03802490234375 165 -16.03802490234375 166 -16.03802490234375 167 -16.03802490234375
		 168 -16.03802490234375 169 -16.03802490234375 170 -16.03802490234375 171 -16.03802490234375
		 172 -16.03802490234375 173 -16.03802490234375 174 -16.03802490234375 175 -16.03802490234375;
createNode animCurveTA -n "J_ankle_L_rotateY";
	rename -uid "8579EA28-4F34-780E-1047-FE9174E30671";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 21.457359313964847 2 21.457359313964847
		 3 21.457359313964847 4 21.457359313964847 5 23.331622971623933 6 31.469492416041238
		 7 44.622403256542825 8 54.176408935546874 9 56.083305358886719 10 56.083305358886719
		 11 56.083305358886719 12 55.378903557543858 13 45.313795418398733 14 33.336017870941944
		 15 28.216293334960938 16 28.216293334960938 17 28.216293334960938 18 28.221020248413087
		 19 28.225720039445527 20 27.795543547317283 21 26.354478082556302 22 24.063217312358677
		 23 21.956504992076329 24 21.457359313964847 25 21.457359313964847 26 21.457359313964847
		 27 21.457359313964847 28 21.457359313964847 29 21.457359313964847 30 21.457359313964847
		 31 21.457359313964847 32 21.457359313964847 33 21.457359313964847 34 21.457359313964847
		 38 15.60639476776123 39 20.637407946836376 40 33.809324481698155 41 48.769328536987281
		 42 55.170394925435382 43 43.886733432839577 44 29.839562892115843 45 31.350469800884234
		 46 49.245395004296796 47 50.277375335693321 48 34.491070153075839 49 33.083702459807306
		 50 56.083305358886719 51 56.083305358886719 52 56.083305358886719 53 56.083305358886719
		 54 53.134448860778228 55 39.386911741665571 56 28.216293334960938 57 25.501013236258299
		 58 24.067586309617877 59 22.418456942183635 60 21.457359313964847 61 21.457359313964847
		 62 21.457359313964847 63 21.457359313964847 64 21.457359313964847 65 21.457359313964847
		 66 21.457359313964847 67 21.457359313964847 68 21.457359313964847 69 21.457359313964847
		 70 21.457359313964847 71 21.457359313964847 72 21.457359313964847 73 21.457359313964847
		 74 21.457359313964847 75 21.457359313964847 76 21.457359313964847 80 15.60639476776123
		 81 16.571787948180216 82 18.498618699737957 83 20.349213308408181 84 21.348831509749093
		 85 21.48778778732715 86 22.913492508730986 87 27.791945979459083 88 36.059105809524098
		 89 46.620832456426484 90 55.232481041018197 91 56.078102798461913 92 49.20116608875967
		 93 40.235712916251138 94 33.130287714578017 95 28.854478852705078 96 27.900761027168279
		 97 26.996425583839432 98 24.351102702668747 99 22.246775244827155 100 29.206151676280616
		 101 42.610301826817881 102 56.083305358886719 103 56.083305358886719 104 56.083305358886719
		 105 56.083305358886719 106 56.083305358886719 107 55.45324592030299 108 50.520310939010407
		 109 40.136056154056746 110 29.739063640312249 111 22.935077435317517 112 21.457359313964847
		 113 21.457359313964847 114 21.457359313964847 115 21.457359313964847 116 21.457359313964847
		 117 21.457359313964847 118 21.457359313964847 119 21.457359313964847 120 21.457359313964847
		 121 21.457359313964847 122 21.457359313964847 123 21.457359313964847 127 21.457359313964847
		 128 22.105884092836966 129 23.541504946703814 130 24.94394115537203 131 25.960810484586922
		 132 27.061794852642777 133 29.368760782893826 134 33.730721530109832 135 39.934474562669251
		 136 47.337920592716763 137 53.999132420408472 138 56.083305358886719 139 56.083305358886719
		 140 56.083305358886719 141 56.083305358886719 142 56.083305358886719 143 56.683651520456571
		 144 45.703892289919146 145 31.621360359198381 146 30.861589458095779 147 30.842040190017141
		 148 31.359332822240134 149 39.135516350422826 150 51.538166037885595 151 50.382101142709814
		 152 33.355598136729959 153 21.457359313964847 154 24.825616928713597 155 27.998399181602757
		 156 28.223635486475466 157 28.243981214375722 158 27.961174587759842 159 27.022745010601433
		 160 25.274837863850774 161 23.218330534039708 162 21.721902983117261 163 21.457359313964847
		 164 21.457359313964847 165 21.457359313964847 166 21.457359313964847 167 21.457359313964847
		 168 21.457359313964847 169 21.457359313964847 170 21.457359313964847 171 21.457359313964847
		 172 21.457359313964847 173 21.457359313964847 174 21.457359313964847 175 21.457359313964847;
createNode animCurveTA -n "J_ankle_L_rotateZ";
	rename -uid "262B935E-4D85-3074-4D03-F697029B3128";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.7168073654174805 2 2.7168073654174805
		 3 2.7168073654174805 4 2.7168073654174805 5 2.1450387488088642 6 -1.5249819465833037
		 7 -12.555610280466722 8 -30.714951416015619 9 -37.799823760986328 10 -37.799823760986328
		 11 -37.799823760986328 12 -36.046774845653673 13 -13.197125884554231 14 -1.2450296555416964
		 15 1.9479458332061768 16 1.9479458332061768 17 1.9479458332061768 18 1.9331782863140106
		 19 1.7516558140072287 20 1.5594445629200462 21 1.7067171878899341 22 2.1789131702256639
		 23 2.6202722360082222 24 2.7168073654174805 25 2.7168073654174805 26 2.7168073654174805
		 27 2.7168073654174805 28 2.7168073654174805 29 2.7168073654174805 30 2.7168073654174805
		 31 2.7168073654174805 32 2.7168073654174805 33 2.7168073654174805 34 2.7168073654174805
		 38 2.0516362190246582 39 1.0971330984105074 40 -4.9932618310589669 41 -20.202712326049753
		 42 -34.334258008956908 43 -70.690862945606753 44 -88.242347024178017 45 -72.687044872465535
		 46 -57.113313476320826 47 -55.419183197021532 48 -74.358448227619618 49 -93.292657239913964
		 50 -37.799823760986328 51 -37.799823760986328 52 -37.799823760986328 53 -37.799823760986328
		 54 -31.925413225240334 55 -6.4253497575632004 56 1.9479458332061768 57 2.8154905389679126
		 58 2.6966085060842993 59 2.6427304943757397 60 2.7168073654174805 61 2.7168073654174805
		 62 2.7168073654174805 63 2.7168073654174805 64 2.7168073654174805 65 2.7168073654174805
		 66 2.7168073654174805 67 2.7168073654174805 68 2.7168073654174805 69 2.7168073654174805
		 70 2.7168073654174805 71 2.7168073654174805 72 2.7168073654174805 73 2.7168073654174805
		 74 2.7168073654174805 75 2.7168073654174805 76 2.7168073654174805 80 2.0516362190246582
		 81 1.9677754881041387 82 1.8116812448150346 83 1.7979196929245886 84 2.1010076578138825
		 85 2.5688873952825837 86 2.4517394094531926 87 0.63264959187058756 88 -4.275234743422212
		 89 -14.986158534189382 90 -34.513793521268923 91 -37.743447662353546 92 -18.833913523593768
		 93 -7.0447657143067834 94 -0.95583345920177121 95 1.7346345572560842 96 1.9544148292221113
		 97 1.7031806831806935 98 2.1402279932977875 99 2.5553827626042258 100 -1.2708565159564038
		 101 -13.77629111590719 102 -37.799823760986328 103 -37.799823760986328 104 -37.799823760986328
		 105 -37.799823760986328 106 -37.799823760986328 107 -35.037119631959754 108 -21.387553183696962
		 109 -7.807102879582847 110 -0.59647708701599655 111 2.3035068920802031 112 2.7168073654174805
		 113 2.7168073654174805 114 2.7168073654174805 115 2.7168073654174805 116 2.7168073654174805
		 117 2.7168073654174805 118 2.7168073654174805 119 2.7168073654174805 120 2.7168073654174805
		 121 2.7168073654174805 122 2.7168073654174805 123 2.7168073654174805 127 2.7168073654174805
		 128 2.6234634095564187 129 2.4516090167030997 130 2.3987691185035476 131 2.4877432432005393
		 132 2.3642538681204659 133 1.305054161374577 134 -1.4920382701985582 135 -6.7413281981518987
		 136 -15.711533361503049 137 -29.606399208258548 138 -37.799823760986328 139 -37.799823760986328
		 140 -37.799823760986328 141 -37.799823760986328 142 -37.799823760986328 143 -52.08516378865928
		 144 -90.161933359126635 145 -101.08395256255274 146 -101.86445642232894 147 -102.09719043084228
		 148 -101.64850254596008 149 -95.878906009800403 150 -69.849889836052839 151 -28.464948581246585
		 152 -3.063427270184174 153 2.7168073654174805 154 2.0279328871351252 155 1.6515451150810232
		 156 1.9270617979618963 157 1.7710506801136892 158 1.5800753525889855 159 1.5956406676508212
		 160 1.9192015442307877 161 2.3602343594389308 162 2.6661232486152335 163 2.7168073654174805
		 164 2.7168073654174805 165 2.7168073654174805 166 2.7168073654174805 167 2.7168073654174805
		 168 2.7168073654174805 169 2.7168073654174805 170 2.7168073654174805 171 2.7168073654174805
		 172 2.7168073654174805 173 2.7168073654174805 174 2.7168073654174805 175 2.7168073654174805;
createNode animCurveTA -n "J_ankle_R_rotateX";
	rename -uid "28914FF1-4669-4290-A333-EAA7BFD8FE5C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -42.697086334228516 2 -41.631999585936668
		 3 -41.596861761404547 4 -43.27075067612914 5 -45.903705724484261 6 -45.748713143042153
		 7 -40.952125357702478 8 -34.847097534179689 9 -33.904124664953777 10 5.3527778451717918
		 11 76.41729112020154 12 88.016852872157614 13 54.742189188480431 14 15.695363761614786
		 15 10.806174278259277 16 5.278914871917415 17 -10.550616065256332 18 -40.428110282897983
		 19 -47.055253245168799 20 -34.561947908337416 21 -26.765360999218462 22 -21.518982898601877
		 23 -17.154359873460265 24 -16.03802490234375 25 -16.03802490234375 26 -16.03802490234375
		 27 -16.03802490234375 28 -16.03802490234375 29 -16.03802490234375 30 -16.03802490234375
		 31 -16.03802490234375 32 -16.03802490234375 33 -16.03802490234375 34 -16.03802490234375
		 38 -42.697086334228516 39 -43.236847040951652 40 -40.598072677015431 41 -31.465412406921416
		 42 -22.763788585344951 43 -21.050433768119941 44 -18.047121526251033 45 -16.570284016304271
		 46 -41.603016936336289 47 -74.220339050292992 48 -84.074658212914741 49 -94.707940868163604
		 50 -38.093112368106766 51 -15.079073090462366 52 -0.74949951865160558 53 7.7329344367981081
		 54 10.806174278259277 55 10.806174278259277 56 10.806174278259277 57 6.4325193809794499
		 58 -3.2000955710109307 59 -14.078451549489865 60 -21.27022257176549 61 -23.992500298091347
		 62 -24.416957988054577 63 -22.294349776791076 64 -19.047519402005253 65 -16.566401721518865
		 66 -16.03802490234375 67 -16.03802490234375 68 -16.03802490234375 69 -16.03802490234375
		 70 -16.03802490234375 71 -16.03802490234375 72 -16.03802490234375 73 -16.03802490234375
		 74 -16.03802490234375 75 -16.03802490234375 76 -16.03802490234375 80 -42.697086334228516
		 81 -43.101185696348857 82 -39.869452069884261 83 -29.23577439550861 84 -13.653398968094917
		 85 -3.3704773078448702 86 -3.8724215292937845 87 -6.3326899253471005 88 -6.9235020061731367
		 89 -9.6461037052820906 90 -29.549808301478986 91 -70.740997291565648 92 -16.575367829130215
		 93 -6.8057195771754477 94 -5.6078945779582163 95 -1.2136688441725658 96 -4.4124350064149604
		 97 -12.831471077978485 98 -18.301174295116425 99 -20.394360798631407 100 -20.885128021240234
		 101 -20.885128021240234 102 -20.885128021240234 103 -18.952263833545455 104 -14.835995078186466
		 105 -11.930057182934812 106 -18.947132065709784 107 -57.554524005532699 108 -84.469782552816355
		 109 -56.323938858966677 110 -48.931484875795782 111 -44.219383970612597 112 -42.697086334228516
		 113 -42.697086334228516 114 -42.697086334228516 115 -42.697086334228516 116 -42.697086334228516
		 117 -42.697086334228516 118 -42.697086334228516 119 -42.697086334228516 120 -42.697086334228516
		 121 -42.697086334228516 122 -42.697086334228516 123 -42.697086334228516 127 -42.697086334228516
		 128 -42.176104407466191 129 -38.001702772853335 130 -26.191271482827631 131 -8.3965221298857298
		 132 6.2836213858338068 133 10.472112774331958 134 9.7450934402829148 135 8.8036335107343611
		 136 2.6985503393156236 137 -21.997844453842887 138 -72.951313995225092 139 -78.481986291067926
		 140 -89.485170043945246 141 -77.821621759521818 142 -39.545129894564909 143 -19.017629812785543
		 144 -4.0254160913954982 145 6.0617096917885069 146 10.487956370087305 147 7.74354538122045
		 148 -0.94604271408127272 149 -11.024889127935822 150 -18.197414861898086 151 -16.893713981236161
		 152 -3.8329280845766442 153 10.806174278259277 154 7.1213863435963072 155 -12.667325510530587
		 156 -42.784532691949209 157 -49.991456791423609 158 -37.8123560307383 159 -29.221103896393302
		 160 -24.215120426140711 161 -19.86667728140646 162 -16.645327865253485 163 -16.03802490234375
		 164 -16.03802490234375 165 -16.03802490234375 166 -16.03802490234375 167 -16.03802490234375
		 168 -16.03802490234375 169 -16.03802490234375 170 -16.03802490234375 171 -16.03802490234375
		 172 -16.03802490234375 173 -16.03802490234375 174 -16.03802490234375 175 -16.03802490234375;
createNode animCurveTA -n "J_ankle_R_rotateY";
	rename -uid "A335A765-47E1-F3F6-E03B-4FAD50990EB8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -15.60639476776123 2 -5.6281081190822873
		 3 12.314447536906416 4 23.306208153294058 5 24.460865155945832 6 24.022536724550385
		 7 26.100500504487229 8 26.410554672241211 9 18.42175570005989 10 2.0721894124933273
		 11 -0.33018055969063637 12 10.810124370841359 13 -4.9108928674714631 14 -27.174937620941471
		 15 -28.882501602172855 16 -34.309369499162742 17 -46.303612754471473 18 -56.289190750122074
		 19 -56.055469680416337 20 -48.344308476949216 21 -37.152893818094626 22 -28.175842579580497
		 23 -22.570231799365715 24 -21.457359313964847 25 -21.457359313964847 26 -21.457359313964847
		 27 -21.457359313964847 28 -21.457359313964847 29 -21.457359313964847 30 -21.457359313964847
		 31 -21.457359313964847 32 -21.457359313964847 33 -21.457359313964847 34 -21.457359313964847
		 38 -15.60639476776123 39 -19.0752344346533 40 -24.873374639092667 41 -27.209624176025393
		 42 -27.371665461222328 43 -31.761914356468473 44 -41.98615863750743 45 -54.556693489334258
		 46 -52.041249301262425 47 -30.450161972045894 48 -30.845850256389504 49 -38.980480756827774
		 50 -56.056778464408112 51 -46.284522833215952 52 -36.867434844704754 53 -30.959925842285148
		 54 -28.882501602172855 55 -28.882501602172855 56 -28.882501602172855 57 -28.804853481571691
		 58 -28.622687056388983 59 -28.380135731575439 60 -28.19808611078976 61 -27.893269968305319
		 62 -26.975688357768412 63 -25.200880981868632 64 -23.142807746894515 65 -21.741698194596228
		 66 -21.457359313964847 67 -21.457359313964847 68 -21.457359313964847 69 -21.457359313964847
		 70 -21.457359313964847 71 -21.457359313964847 72 -21.457359313964847 73 -21.457359313964847
		 74 -21.457359313964847 75 -21.457359313964847 76 -21.457359313964847 80 -15.60639476776123
		 81 -14.934533018345734 82 -13.162679220466385 83 -10.150947632501261 84 -8.4559245897474788
		 85 -9.2656521295503609 86 -11.49645691798422 87 -16.808743355464113 88 -26.569937281217072
		 89 -40.345151737757988 90 -51.909559891745012 91 -31.574954280852879 92 -48.941639502931238
		 93 -27.686743394315226 94 -14.004237256300046 95 -9.7560406377996731 96 -9.9339400112458573
		 97 -14.663975348591732 98 -21.961231146055802 99 -26.628817786474656 100 -28.216293334960938
		 101 -28.216293334960938 102 -28.216293334960938 103 -30.107429470561847 104 -34.837299997213115
		 105 -41.811297557752994 106 -50.452933535313129 107 -56.064389440122916 108 -57.061612842073217
		 109 -44.912217170715827 110 -27.512763565958728 111 -17.582810085000261 112 -15.60639476776123
		 113 -15.60639476776123 114 -15.60639476776123 115 -15.60639476776123 116 -15.60639476776123
		 117 -15.60639476776123 118 -15.60639476776123 119 -15.60639476776123 120 -15.60639476776123
		 121 -15.60639476776123 122 -15.60639476776123 123 -15.60639476776123 127 -15.60639476776123
		 128 -18.665555964309323 129 -25.123274490581075 130 -29.877653473721068 131 -30.105725289823262
		 132 -28.62227331047966 133 -30.437569648469392 134 -36.253704996848576 135 -44.275676831298902
		 136 -53.064760272707261 137 -56.750928566322223 138 -30.474106517638475 139 -29.811575562613346
		 140 -31.272062408447251 141 -49.901535451267748 142 -56.021677720361815 143 -49.075227418627051
		 144 -41.129379252930093 145 -34.751186761862542 146 -30.483707813878436 147 -28.527909155647773
		 148 -28.060031420926656 149 -28.077279746870609 150 -28.172216121481391 151 -28.217896177664102
		 152 -28.323187667230357 153 -28.882501602172855 154 -36.180631323480128 155 -48.565510892796645
		 156 -56.526610557724837 157 -56.750165414367402 158 -50.702598008814334 159 -41.113547569837777
		 160 -32.246649615310552 161 -25.724971629721779 162 -22.038886798057412 163 -21.457359313964847
		 164 -21.457359313964847 165 -21.457359313964847 166 -21.457359313964847 167 -21.457359313964847
		 168 -21.457359313964847 169 -21.457359313964847 170 -21.457359313964847 171 -21.457359313964847
		 172 -21.457359313964847 173 -21.457359313964847 174 -21.457359313964847 175 -21.457359313964847;
createNode animCurveTA -n "J_ankle_R_rotateZ";
	rename -uid "E75BC447-450E-EBCA-FE4F-118B2D7A8CDA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.0516362190246582 2 -6.5647017462723936
		 3 -12.051211581193671 4 -13.974902511622631 5 -14.097653651112603 6 -10.108621375262739
		 7 -0.82939352158553759 8 10.935862419128416 9 25.263187713865531 10 43.014934325725839
		 11 11.792475245943701 12 0.24915866490560271 13 -2.4505260511551645 14 1.7863042802895863
		 15 -1.7281768321990967 16 2.0788194044500319 17 14.962958627807877 18 39.073984497070342
		 19 37.573877357327206 20 17.577681710690459 21 5.3422263835013739 22 -0.17685016990265054
		 23 -2.4038037761640374 24 -2.7168073654174805 25 -2.7168073654174805 26 -2.7168073654174805
		 27 -2.7168073654174805 28 -2.7168073654174805 29 -2.7168073654174805 30 -2.7168073654174805
		 31 -2.7168073654174805 32 -2.7168073654174805 33 -2.7168073654174805 34 -2.7168073654174805
		 38 -2.0516362190246582 39 -1.3838799365491163 40 -0.19660204349075597 41 -0.71868161976336897
		 42 -1.9394518834153811 43 -0.02765239784857413 44 7.7128403117439763 45 27.556814602287538
		 46 70.811527031345477 47 101.42366851806639 48 99.656771530540638 49 97.21786751599214
		 50 37.733921300206781 51 14.933860646582387 52 4.3381984564796721 53 -0.37010537270457111
		 54 -1.7281768321990967 55 -1.7281768321990967 56 -1.7281768321990967 57 -1.7921010731562068
		 58 -1.9108702829571407 59 -1.9982392592484852 60 -1.9231755216371034 61 -1.7275531291049355
		 62 -1.6975862123850658 63 -1.9875824172843464 64 -2.3951012564800203 65 -2.6647353975353187
		 66 -2.7168073654174805 67 -2.7168073654174805 68 -2.7168073654174805 69 -2.7168073654174805
		 70 -2.7168073654174805 71 -2.7168073654174805 72 -2.7168073654174805 73 -2.7168073654174805
		 74 -2.7168073654174805 75 -2.7168073654174805 76 -2.7168073654174805 80 -2.0516362190246582
		 81 -0.96366996236966507 82 2.8502672787125976 83 8.9686803430074686 84 15.146794563389943
		 85 19.113759996758819 86 20.361625399162993 87 21.34301476380617 88 24.763510401124112
		 89 34.214573299696582 90 61.268933226557472 91 100.77963414001533 92 45.244432005206377
		 93 24.218587248568749 94 20.094142371552337 95 19.913948261904032 96 15.593530355203439
		 97 8.3544518067837874 98 2.3107012603748425 99 -0.92837788158414247 100 -1.9479458332061768
		 101 -1.9479458332061768 102 -1.9479458332061768 103 -0.90950265842389377 104 2.2448152828257411
		 105 8.5232987465372201 106 21.252131549296756 107 51.473395964528642 108 58.74172014689956
		 109 15.068615089572701 110 1.4220457004179285 111 -1.8169291443060918 112 -2.0516362190246582
		 113 -2.0516362190246582 114 -2.0516362190246582 115 -2.0516362190246582 116 -2.0516362190246582
		 117 -2.0516362190246582 118 -2.0516362190246582 119 -2.0516362190246582 120 -2.0516362190246582
		 121 -2.0516362190246582 122 -2.0516362190246582 123 -2.0516362190246582 127 -2.0516362190246582
		 128 -1.4536933076460787 129 0.34801498791612073 130 1.5764372858130098 131 0.25103287732042823
		 132 -1.5453431146312109 133 -0.8784622961452514 134 2.8774413780582044 135 10.464910344140824
		 136 25.603514719588407 137 57.243200058571816 138 101.75829494571684 139 99.622743524823875
		 140 98.962442016601571 141 80.97235543961439 142 39.299553627147333 143 19.258554607255107
		 144 8.5018834250579598 145 2.4713043082062782 146 -0.70926612975662939 147 -1.9135512380541169
		 148 -2.1398494449580201 149 -2.0842961625727447 150 -1.9904975397985194 151 -1.9726242865221635
		 152 -1.9897329303259352 153 -1.7281768321990967 154 3.6093984830784156 155 18.192956533427903
		 156 40.701801334757469 157 40.705887577170387 158 21.915535121899122 159 8.5858105010524763
		 160 1.9638527753250146 161 -1.2683774585626573 162 -2.5587196700224295 163 -2.7168073654174805
		 164 -2.7168073654174805 165 -2.7168073654174805 166 -2.7168073654174805 167 -2.7168073654174805
		 168 -2.7168073654174805 169 -2.7168073654174805 170 -2.7168073654174805 171 -2.7168073654174805
		 172 -2.7168073654174805 173 -2.7168073654174805 174 -2.7168073654174805 175 -2.7168073654174805;
createNode animCurveTA -n "J_cape_rotateX";
	rename -uid "B3549CAD-4ABE-E5E9-C8CA-DC80C35F8597";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 5.5799999237060547 2 5.5799999237060547
		 3 5.5799999237060547 4 5.5799999237060547 5 5.5799999237060547 6 5.5799999237060547
		 7 5.5799999237060547 8 5.5799999237060547 9 5.5799999237060547 10 5.5799999237060547
		 11 5.5799999237060547 12 5.5799999237060547 13 5.5799999237060547 14 5.5799999237060547
		 15 5.5799999237060547 16 5.5799999237060547 17 5.5799999237060547 18 5.5799999237060547
		 19 5.5799999237060547 20 5.5799999237060547 21 5.5799999237060547 22 5.5799999237060547
		 23 5.5799999237060547 24 5.5799999237060547 25 5.5799999237060547 26 5.5799999237060547
		 27 5.5799999237060547 28 5.5799999237060547 29 5.5799999237060547 30 5.5799999237060547
		 31 5.5799999237060547 32 5.5799999237060547 33 5.5799999237060547 34 5.5799999237060547
		 38 5.5799999237060547 39 5.5799999237060547 40 5.5799999237060547 41 5.5799999237060547
		 42 5.5799999237060547 43 5.5799999237060547 44 5.5799999237060547 45 5.5799999237060547
		 46 5.5799999237060547 47 5.5799999237060547 48 5.5799999237060547 49 5.5799999237060547
		 50 5.5799999237060547 51 5.5799999237060547 52 5.5799999237060547 53 5.5799999237060547
		 54 5.5799999237060547 55 5.5799999237060547 56 5.5799999237060547 57 5.5799999237060547
		 58 5.5799999237060547 59 5.5799999237060547 60 5.5799999237060547 61 5.5799999237060547
		 62 5.5799999237060547 63 5.5799999237060547 64 5.5799999237060547 65 5.5799999237060547
		 66 5.5799999237060547 67 5.5799999237060547 68 5.5799999237060547 69 5.5799999237060547
		 70 5.5799999237060547 71 5.5799999237060547 72 5.5799999237060547 73 5.5799999237060547
		 74 5.5799999237060547 75 5.5799999237060547 76 5.5799999237060547 80 5.5799999237060547
		 81 5.5799999237060547 82 5.5799999237060547 83 5.5799999237060547 84 5.5799999237060547
		 85 5.5799999237060547 86 5.5799999237060547 87 5.5799999237060547 88 5.5799999237060547
		 89 5.5799999237060547 90 5.5799999237060547 91 5.5799999237060547 92 5.5799999237060547
		 93 5.5799999237060547 94 5.5799999237060547 95 5.5799999237060547 96 5.5799999237060547
		 97 5.5799999237060547 98 5.5799999237060547 99 5.5799999237060547 100 5.5799999237060547
		 101 5.5799999237060547 102 5.5799999237060547 103 5.5799999237060547 104 5.5799999237060547
		 105 5.5799999237060547 106 5.5799999237060547 107 5.5799999237060547 108 5.5799999237060547
		 109 5.5799999237060547 110 5.5799999237060547 111 5.5799999237060547 112 5.5799999237060547
		 113 5.5799999237060547 114 5.5799999237060547 115 5.5799999237060547 116 5.5799999237060547
		 117 5.5799999237060547 118 5.5799999237060547 119 5.5799999237060547 120 5.5799999237060547
		 121 5.5799999237060547 122 5.5799999237060547 123 5.5799999237060547 127 5.5799999237060547
		 128 5.5799999237060547 129 5.5799999237060547 130 5.5799999237060547 131 5.5799999237060547
		 132 5.5799999237060547 133 5.5799999237060547 134 5.5799999237060547 135 5.5799999237060547
		 136 5.5799999237060547 137 5.5799999237060547 138 5.5799999237060547 139 5.5799999237060547
		 140 5.5799999237060547 141 5.5799999237060547 142 5.5799999237060547 143 5.5799999237060547
		 144 5.5799999237060547 145 5.5799999237060547 146 5.5799999237060547 147 5.5799999237060547
		 148 5.5799999237060547 149 5.5799999237060547 150 5.5799999237060547 151 5.5799999237060547
		 152 5.5799999237060547 153 5.5799999237060547 154 5.5799999237060547 155 5.5799999237060547
		 156 5.5799999237060547 157 5.5799999237060547 158 5.5799999237060547 159 5.5799999237060547
		 160 5.5799999237060547 161 5.5799999237060547 162 5.5799999237060547 163 5.5799999237060547
		 164 5.5799999237060547 165 5.5799999237060547 166 5.5799999237060547 167 5.5799999237060547
		 168 5.5799999237060547 169 5.5799999237060547 170 5.5799999237060547 171 5.5799999237060547
		 172 5.5799999237060547 173 5.5799999237060547 174 5.5799999237060547 175 5.5799999237060547;
createNode animCurveTA -n "J_chest_rotateX";
	rename -uid "131C5F4E-4FD8-D3EA-7CB7-9C91BD9E863E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.4800000190734863 2 4.4800000190734863
		 3 4.4800000190734863 4 4.4800000190734863 5 4.4800000190734863 6 4.4800000190734863
		 7 4.4800000190734863 8 4.4800000190734863 9 4.4800000190734863 10 4.4800000190734863
		 11 4.4800000190734863 12 4.4422082789144959 13 3.8759607322003169 14 3.0139454864871751
		 15 2.559999942779541 16 2.559999942779541 17 2.559999942779541 18 2.559999942779541
		 19 2.559999942779541 20 2.559999942779541 21 2.559999942779541 22 2.559999942779541
		 23 2.559999942779541 24 2.559999942779541 25 2.559999942779541 26 2.559999942779541
		 27 2.559999942779541 28 2.559999942779541 29 2.559999942779541 30 2.559999942779541
		 31 2.559999942779541 32 2.559999942779541 33 2.559999942779541 34 2.559999942779541
		 38 4.4800000190734863 39 4.4800000190734863 40 4.4800000190734863 41 4.4800000190734863
		 42 4.4800000190734863 43 4.4800000190734863 44 4.4800000190734863 45 4.4800000190734863
		 46 4.4800000190734863 47 4.3479999351501455 48 3.748459264842833 49 2.9626248574214316
		 50 2.559999942779541 51 2.559999942779541 52 2.559999942779541 53 2.559999942779541
		 54 2.559999942779541 55 2.559999942779541 56 2.559999942779541 57 2.559999942779541
		 58 2.559999942779541 59 2.559999942779541 60 2.559999942779541 61 2.559999942779541
		 62 2.559999942779541 63 2.559999942779541 64 2.559999942779541 65 2.559999942779541
		 66 2.559999942779541 67 2.559999942779541 68 2.559999942779541 69 2.559999942779541
		 70 2.559999942779541 71 2.559999942779541 72 2.559999942779541 73 2.559999942779541
		 74 2.559999942779541 75 2.559999942779541 76 2.559999942779541 80 4.4800000190734863
		 81 4.4800000190734863 82 4.4800000190734863 83 4.4800000190734863 84 4.4800000190734863
		 85 4.4800000190734863 86 4.4800000190734863 87 4.4800000190734863 88 4.4800000190734863
		 89 4.4800000190734863 90 4.4800000190734863 91 4.4800000190734863 92 4.4800000190734863
		 93 4.4800000190734863 94 4.4800000190734863 95 4.4800000190734863 96 4.4800000190734863
		 97 4.4800000190734863 98 4.4800000190734863 99 4.4800000190734863 100 4.0354208177340007
		 101 3.282831808236979 102 2.559999942779541 103 2.559999942779541 104 2.559999942779541
		 105 2.559999942779541 106 2.559999942779541 107 2.559999942779541 108 2.559999942779541
		 109 2.559999942779541 110 2.559999942779541 111 2.559999942779541 112 2.559999942779541
		 113 2.559999942779541 114 2.559999942779541 115 2.559999942779541 116 2.559999942779541
		 117 2.559999942779541 118 2.559999942779541 119 2.559999942779541 120 2.559999942779541
		 121 2.559999942779541 122 2.559999942779541 123 2.559999942779541 127 4.4800000190734863
		 128 4.4800000190734863 129 4.4800000190734863 130 4.4800000190734863 131 4.4800000190734863
		 132 4.4800000190734863 133 4.4273592864595308 134 4.1543497817824502 135 3.6682819680927388
		 136 3.1241892925330577 137 2.696089684958666 138 2.559999942779541 139 2.559999942779541
		 140 2.559999942779541 141 2.559999942779541 142 2.559999942779541 143 2.559999942779541
		 144 2.559999942779541 145 2.559999942779541 146 2.559999942779541 147 2.559999942779541
		 148 2.559999942779541 149 2.559999942779541 150 2.559999942779541 151 2.559999942779541
		 152 2.559999942779541 153 2.559999942779541 154 2.559999942779541 155 2.559999942779541
		 156 2.559999942779541 157 2.559999942779541 158 2.559999942779541 159 2.559999942779541
		 160 2.559999942779541 161 2.559999942779541 162 2.559999942779541 163 2.559999942779541
		 164 2.559999942779541 165 2.559999942779541 166 2.559999942779541 167 2.559999942779541
		 168 2.559999942779541 169 2.559999942779541 170 2.559999942779541 171 2.559999942779541
		 172 2.559999942779541 173 2.559999942779541 174 2.559999942779541 175 2.559999942779541;
createNode animCurveTA -n "J_clavicle_L_rotateY";
	rename -uid "FA50A981-4487-BC10-669E-6BA8F2BA89E8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.0529838800430298 2 -1.0019210403971122
		 3 -0.85092408105791839 4 -0.60060153038648978 5 -0.23890474499925529 6 0.25141983994016681
		 7 0.80561022676177763 8 1.3028833942413329 9 1.6525281418070301 10 1.8516266235903818
		 11 1.9683784032303864 12 2.0716999957610147 13 2.1734874327608518 14 2.2425586549603209
		 15 2.2694323062896729 16 1.7311213406046135 17 0.78928326403790439 18 0.33412179690599492
		 19 0.73057325213067992 20 1.5920950854826645 21 2.7044093504114213 22 3.7700753009839314
		 23 4.5261324321737089 24 4.6857352256774902 25 4.6857352256774902 26 4.6857352256774902
		 27 4.6857352256774902 28 4.6857352256774902 29 4.6857352256774902 30 4.6857352256774902
		 31 4.6857352256774902 32 4.6857352256774902 33 4.6857352256774902 34 4.6857352256774902
		 38 -1.3550217151641846 39 -2.3334752489498682 40 -3.084132131274461 41 -3.5948995590209951
		 42 -3.8568889553944268 43 -3.8144792896165534 44 -3.3727049431926539 45 -2.6280028748025668
		 46 -1.7942571961516318 47 -1.0499144339561441 48 -0.31819126607382725 49 0.39332377195483792
		 50 0.9779553638554771 51 1.4259883764386174 52 1.7783775942556697 53 1.9931489419937136
		 54 1.8932860501769415 55 1.0799543341430269 56 0.30618640780448914 57 0.63682153122365603
		 58 1.3807444602909973 59 2.2595484017398264 60 2.9260534527461965 61 3.3881429758728765
		 62 3.8324083692411182 63 4.212605760004446 64 4.5052158335581103 65 4.6580313067351069
		 66 4.6857352256774902 67 4.6857352256774902 68 4.6857352256774902 69 4.6857352256774902
		 70 4.6857352256774902 71 4.6857352256774902 72 4.6857352256774902 73 4.6857352256774902
		 74 4.6857352256774902 75 4.6857352256774902 76 4.6857352256774902 80 -4.6774377822875977
		 81 -4.2873751306144552 82 -3.398003754906711 83 -2.2579730167655812 84 -1.1862936875809547
		 85 -0.56903831891395185 86 -0.47717985972780019 87 -0.59881761357872809 88 -0.78003762029200396
		 89 -0.97333184507083581 90 -1.1286520936338635 91 -1.195819590806962 92 -0.68117963149618854
		 93 0.47290810431344316 94 1.5769736930798728 95 2.0633371577104742 96 2.0391914865563114
		 97 1.9596059517562401 98 1.8188800983064035 99 1.6139299918375125 100 1.2046695712634308
		 101 0.66979847917511015 102 0.15516747534275055 103 -0.21681029384406275 104 -0.55608922899256863
		 105 -0.83391912131042001 106 -1.0116516691444277 107 -0.97483557627662609 108 -0.4958038198133759
		 109 0.37218399825689757 110 1.3018099095486884 111 1.9667282887951123 112 2.1184134483337402
		 113 2.1184134483337402 114 2.1184134483337402 115 2.1184134483337402 116 2.1184134483337402
		 117 2.1184134483337402 118 2.1184134483337402 119 2.1184134483337402 120 2.1184134483337402
		 121 2.1184134483337402 122 2.1184134483337402 123 2.1184134483337402 127 -1.9590973854064939
		 128 -1.9448166176062456 129 -1.8972275120312361 130 -1.8080983377065576 131 -1.669134284539441
		 132 -1.4714243729364924 133 -1.1984370861912057 134 -0.82435131468578382 135 -0.36546470682479076
		 136 0.13398240013739868 137 0.6246662380401854 138 1.0614601383564031 139 1.4974571671869061
		 140 1.9183003463745094 141 2.2384069818598871 142 2.3764064013893096 143 2.096486954582589
		 144 1.467846705140712 145 0.79778329717514551 146 0.34922284538532494 147 0.344632342869719
		 148 0.79333455673514108 149 1.412403400630224 150 1.8819576309777981 151 1.8205220736309811
		 152 1.0505542710513955 153 0.30618640780448914 154 1.0717910836862385 155 2.3605920027759986
		 156 2.8668071640961021 157 2.8108890504269373 158 2.688637058412441 159 2.5311656085026724
		 160 2.3637586012685392 161 2.2208807591500936 162 2.1328733413997956 163 2.1184134483337402
		 164 2.1184134483337402 165 2.1184134483337402 166 2.1184134483337402 167 2.1184134483337402
		 168 2.1184134483337402 169 2.1184134483337402 170 2.1184134483337402 171 2.1184134483337402
		 172 2.1184134483337402 173 2.1184134483337402 174 2.1184134483337402 175 2.1184134483337402;
createNode animCurveTA -n "J_clavicle_L_rotateZ";
	rename -uid "4E428DA4-4EB6-3E49-3577-F0BE4A152D1A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.8600000143051147 2 1.8600000143051147
		 3 1.8600000143051147 4 1.8600000143051147 5 1.8600000143051147 6 1.8600000143051147
		 7 1.8600000143051147 8 1.8600000143051147 9 1.8600000143051147 10 1.8600000143051147
		 11 1.8600000143051147 12 1.8715404517063681 13 2.0444550369722503 14 2.3076877740451267
		 15 2.4463088512420654 16 2.2855461332065112 17 2.0042732276442092 18 1.8600000143051147
		 19 1.8600000143051147 20 1.8600000143051147 21 1.8600000143051147 22 1.8600000143051147
		 23 1.8600000143051147 24 1.8600000143051147 25 1.8600000143051147 26 1.8600000143051147
		 27 1.8600000143051147 28 1.8600000143051147 29 1.8600000143051147 30 1.8600000143051147
		 31 1.8600000143051147 32 1.8600000143051147 33 1.8600000143051147 34 1.8600000143051147
		 38 2.0554361343383789 39 2.0335036268425841 40 1.9804704678022131 41 1.9181305384635925
		 42 1.8728015676935517 43 1.8600000143051147 44 1.8600000143051147 45 1.8600000143051147
		 46 1.8600000143051147 47 1.8600000143051147 48 1.8600000143051147 49 1.8600000143051147
		 50 1.8600000143051147 51 1.8600000143051147 52 1.8600000143051147 53 1.8600000143051147
		 54 1.8600000143051147 55 1.8600000143051147 56 1.8600000143051147 57 2.0776753498534788
		 58 2.5398706667966597 59 3.0186260222658809 60 3.218855435231105 61 3.0843487554375009
		 62 2.8018446518782856 63 2.4403051814902206 64 2.1026455037539118 65 1.8996987672910397
		 66 1.8600000143051147 67 1.8600000143051147 68 1.8600000143051147 69 1.8600000143051147
		 70 1.8600000143051147 71 1.8600000143051147 72 1.8600000143051147 73 1.8600000143051147
		 74 1.8600000143051147 75 1.8600000143051147 76 1.8600000143051147 80 1.8600000143051147
		 81 1.8600000143051147 82 1.8600000143051147 83 1.8600000143051147 84 1.8600000143051147
		 85 1.8600000143051147 86 2.0751038284538037 87 2.7234979199298976 88 3.6894968980316776
		 89 4.719858041599081 90 5.5477977904063449 91 5.9058359451294002 92 5.2744875069014556
		 93 3.8390435067164228 94 2.4658168335603339 95 1.8600000143051147 96 1.8600000143051147
		 97 1.8600000143051147 98 1.8600000143051147 99 1.8600000143051147 100 1.8600000143051147
		 101 1.8600000143051147 102 1.8600000143051147 103 1.8600000143051147 104 1.8600000143051147
		 105 1.8600000143051147 106 1.8600000143051147 107 1.8600000143051147 108 1.8600000143051147
		 109 1.8600000143051147 110 1.8600000143051147 111 1.8600000143051147 112 1.8600000143051147
		 113 1.8600000143051147 114 1.8600000143051147 115 1.8600000143051147 116 1.8600000143051147
		 117 1.8600000143051147 118 1.8600000143051147 119 1.8600000143051147 120 1.8600000143051147
		 121 1.8600000143051147 122 1.8600000143051147 123 1.8600000143051147 127 1.8600000143051147
		 128 1.8600000143051147 129 1.8600000143051147 130 1.8600000143051147 131 1.8600000143051147
		 132 1.8600000143051147 133 1.8600000143051147 134 1.8600000143051147 135 1.8600000143051147
		 136 1.8600000143051147 137 1.8600000143051147 138 1.8600000143051147 139 1.8600000143051147
		 140 1.8600000143051147 141 1.8600000143051147 142 1.8600000143051147 143 1.8600000143051147
		 144 1.8600000143051147 145 1.8600000143051147 146 1.8600000143051147 147 1.8600000143051147
		 148 1.8600000143051147 149 1.8600000143051147 150 1.8600000143051147 151 1.8600000143051147
		 152 1.8600000143051147 153 1.8600000143051147 154 2.2679692520347081 155 2.9547351957669044
		 156 3.2159135138089354 157 3.1146028909959957 158 2.8931109966670179 159 2.6078096642380695
		 160 2.3045074462981883 161 2.0456467506464344 162 1.8861979359068022 163 1.8600000143051147
		 164 1.8600000143051147 165 1.8600000143051147 166 1.8600000143051147 167 1.8600000143051147
		 168 1.8600000143051147 169 1.8600000143051147 170 1.8600000143051147 171 1.8600000143051147
		 172 1.8600000143051147 173 1.8600000143051147 174 1.8600000143051147 175 1.8600000143051147;
createNode animCurveTA -n "J_clavicle_R_rotateY";
	rename -uid "C7E59BA0-4A64-0EC8-61D7-E1B82F054676";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.0529838800430298 2 0.74664331417910901
		 3 0.089680485563162798 4 -0.48096290506400979 5 -0.55891146859161711 6 -0.18055140795851404
		 7 0.36948259784762738 8 0.76917230844497675 9 0.73690471042477235 10 0.20986123456509825
		 11 -0.52115005248013968 12 -1.1201899938446522 13 -1.5893610611302509 14 -1.9607559984143899
		 15 -2.1184134483337402 16 -2.1184134483337402 17 -2.1184134483337402 18 -2.1184134483337402
		 19 -2.1184134483337402 20 -2.1184134483337402 21 -2.1184134483337402 22 -2.1184134483337402
		 23 -2.1184134483337402 24 -2.1184134483337402 25 -2.1184134483337402 26 -2.1184134483337402
		 27 -2.1184134483337402 28 -2.1184134483337402 29 -2.1184134483337402 30 -2.1184134483337402
		 31 -2.1184134483337402 32 -2.1184134483337402 33 -2.1184134483337402 34 -2.1184134483337402
		 38 1.0529838800430298 39 1.1792856962732514 40 1.2560085081527024 41 1.2935838079452513
		 42 1.3054172787467639 43 1.2220563327562652 44 0.86127373526240292 45 0.27345106420386978
		 46 -0.3320119861929498 47 -0.78805758237838852 48 -1.1457944914739651 49 -1.4121274616842978
		 50 -1.5199626292813384 51 -1.3479909307159943 52 -1.026990230272824 53 -0.756524802446365
		 54 -0.80777357216007362 55 -1.5568213502691626 56 -2.2694323062896729 57 -1.7407922567606529
		 58 -0.61831783393562301 59 0.54437382746259544 60 1.0316603654748722 61 0.71984948346809474
		 62 0.064953784424710184 63 -0.77316049420962596 64 -1.5559169732323068 65 -2.0263844624070488
		 66 -2.1184134483337402 67 -2.1184134483337402 68 -2.1184134483337402 69 -2.1184134483337402
		 70 -2.1184134483337402 71 -2.1184134483337402 72 -2.1184134483337402 73 -2.1184134483337402
		 74 -2.1184134483337402 75 -2.1184134483337402 76 -2.1184134483337402 80 1.0529838800430298
		 81 0.81627907998951088 82 0.27657502299396408 83 -0.41523847622672727 84 -1.0655737922367223
		 85 -1.4401475015424532 86 -1.4973195936868375 87 -1.4278122630995127 88 -1.3242579886036951
		 89 -1.213804170781456 90 -1.1250496836973658 91 -1.0866683487892144 92 -1.2404788163992551
		 93 -1.5867050432256602 94 -1.9179247428498043 95 -2.0535635304719588 96 -1.6967851700007919
		 97 -0.94619788670540994 98 -0.21602556093687417 99 0.19559523371185425 100 -0.23839958492837093
		 101 -1.1973651216906103 102 -2.1184134483337402 103 -2.1184134483337402 104 -2.1184134483337402
		 105 -2.1184134483337402 106 -2.1184134483337402 107 -2.1816763318664503 108 -2.5694639498262912
		 109 -3.272120719607976 110 -4.0246750211289974 111 -4.5629422863233229 112 -4.6857352256774902
		 113 -4.6857352256774902 114 -4.6857352256774902 115 -4.6857352256774902 116 -4.6857352256774902
		 117 -4.6857352256774902 118 -4.6857352256774902 119 -4.6857352256774902 120 -4.6857352256774902
		 121 -4.6857352256774902 122 -4.6857352256774902 123 -4.6857352256774902 127 1.0529838800430298
		 128 1.4984460822386374 129 1.8508354661656279 130 2.1109660790531213 131 2.282846057238018
		 132 2.3716120757864037 133 2.3105596894598532 134 1.8776487468213472 135 1.1068916687249268
		 136 0.2441245316059466 137 -0.43471212245846874 138 -0.6505095362663269 139 -0.6505095362663269
		 140 -0.6505095362663269 141 -0.6505095362663269 142 -0.6505095362663269 143 -0.40838247047361231
		 144 0.12849160056503858 145 0.70074202469939351 146 1.0838235676843608 147 1.0903299599168768
		 148 0.67152739616551738 149 -0.045478773313263846 150 -0.90484639954104384 151 -2.0268147026865506
		 152 -3.5529828422961569 153 -4.6857352256774902 154 -3.9201304953779674 155 -2.6313294371877429
		 156 -2.1184134483337402 157 -2.1184134483337402 158 -2.1184134483337402 159 -2.1184134483337402
		 160 -2.1184134483337402 161 -2.1184134483337402 162 -2.1184134483337402 163 -2.1184134483337402
		 164 -2.1184134483337402 165 -2.1184134483337402 166 -2.1184134483337402 167 -2.1184134483337402
		 168 -2.1184134483337402 169 -2.1184134483337402 170 -2.1184134483337402 171 -2.1184134483337402
		 172 -2.1184134483337402 173 -2.1184134483337402 174 -2.1184134483337402 175 -2.1184134483337402;
createNode animCurveTA -n "J_clavicle_R_rotateZ";
	rename -uid "6927EFA2-4C77-D8D0-BAC6-8A94D3583978";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.8600000143051147 2 -2.3112676807650092
		 3 -3.2790339843138137 4 -4.1196438107657798 5 -4.2851411535610149 6 -3.9229264112561943
		 7 -3.3424658327757504 8 -2.7790304279327396 9 -2.3829249588375796 10 -2.1020186840809734
		 11 -1.918120315767267 12 -1.8600000143051147 13 -1.8600000143051147 14 -1.8600000143051147
		 15 -1.8600000143051147 16 -1.8600000143051147 17 -1.8600000143051147 18 -1.8600000143051147
		 19 -1.8600000143051147 20 -1.8600000143051147 21 -1.8600000143051147 22 -1.8600000143051147
		 23 -1.8600000143051147 24 -1.8600000143051147 25 -1.8600000143051147 26 -1.8600000143051147
		 27 -1.8600000143051147 28 -1.8600000143051147 29 -1.8600000143051147 30 -1.8600000143051147
		 31 -1.8600000143051147 32 -1.8600000143051147 33 -1.8600000143051147 34 -1.8600000143051147
		 38 -1.8600000143051147 39 -1.8600000143051147 40 -1.8600000143051147 41 -1.8600000143051147
		 42 -1.8600000143051147 43 -2.0040990545281843 44 -2.5933537988500532 45 -3.4730352821998891
		 46 -4.1639548252046517 47 -4.1968801403045646 48 -3.4132925656285833 49 -2.3862227805749483
		 50 -1.8611996352828699 51 -2.3573045489754598 52 -3.2833286804041837 53 -4.0635682153701795
		 54 -4.1996764251682999 55 -3.3702318013432193 56 -2.4463088512420654 57 -2.1216225928592229
		 58 -1.9429979213727571 59 -1.8711888273790176 60 -1.8600000143051147 61 -1.8600000143051147
		 62 -1.8600000143051147 63 -1.8600000143051147 64 -1.8600000143051147 65 -1.8600000143051147
		 66 -1.8600000143051147 67 -1.8600000143051147 68 -1.8600000143051147 69 -1.8600000143051147
		 70 -1.8600000143051147 71 -1.8600000143051147 72 -1.8600000143051147 73 -1.8600000143051147
		 74 -1.8600000143051147 75 -1.8600000143051147 76 -1.8600000143051147 80 -1.8600000143051147
		 81 -1.8600000143051147 82 -1.8600000143051147 83 -1.8600000143051147 84 -1.8600000143051147
		 85 -1.8600000143051147 86 -1.8600000143051147 87 -1.8600000143051147 88 -1.8600000143051147
		 89 -1.8600000143051147 90 -1.8600000143051147 91 -1.8600000143051147 92 -1.8600000143051147
		 93 -1.8600000143051147 94 -1.8600000143051147 95 -1.8600000143051147 96 -1.8600000143051147
		 97 -1.8600000143051147 98 -1.8600000143051147 99 -1.8600000143051147 100 -1.8600000143051147
		 101 -1.8600000143051147 102 -1.8600000143051147 103 -1.8600000143051147 104 -1.8600000143051147
		 105 -1.8600000143051147 106 -1.8600000143051147 107 -1.8600000143051147 108 -1.8600000143051147
		 109 -1.8600000143051147 110 -1.8600000143051147 111 -1.8600000143051147 112 -1.8600000143051147
		 113 -1.8600000143051147 114 -1.8600000143051147 115 -1.8600000143051147 116 -1.8600000143051147
		 117 -1.8600000143051147 118 -1.8600000143051147 119 -1.8600000143051147 120 -1.8600000143051147
		 121 -1.8600000143051147 122 -1.8600000143051147 123 -1.8600000143051147 127 -1.8600000143051147
		 128 -1.8600000143051147 129 -1.8600000143051147 130 -1.8600000143051147 131 -1.8600000143051147
		 132 -1.8600000143051147 133 -1.9288002721618127 134 -2.285618212693401 135 -2.9208992357500319
		 136 -3.6320174220119203 137 -4.1915347994042893 138 -4.3694014549255371 139 -4.3694014549255371
		 140 -4.3694014549255371 141 -4.3694014549255371 142 -4.3694014549255371 143 -4.5721514294828696
		 144 -5.0217139525502716 145 -5.5008993766101062 146 -5.8216802300038397 147 -5.6339854815537453
		 148 -4.6491178335152075 149 -3.290307917266456 150 -2.2596716205792382 151 -1.8600000143051147
		 152 -1.8600000143051147 153 -1.8600000143051147 154 -1.8600000143051147 155 -1.8600000143051147
		 156 -1.8600000143051147 157 -1.8600000143051147 158 -1.8600000143051147 159 -1.8600000143051147
		 160 -1.8600000143051147 161 -1.8600000143051147 162 -1.8600000143051147 163 -1.8600000143051147
		 164 -1.8600000143051147 165 -1.8600000143051147 166 -1.8600000143051147 167 -1.8600000143051147
		 168 -1.8600000143051147 169 -1.8600000143051147 170 -1.8600000143051147 171 -1.8600000143051147
		 172 -1.8600000143051147 173 -1.8600000143051147 174 -1.8600000143051147 175 -1.8600000143051147;
createNode animCurveTA -n "J_elbowCushion_L_rotateX";
	rename -uid "A0D9F346-4C81-5BAE-D665-4E9DE5CE7A55";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -8.055150032043457 2 -8.6355000613465602
		 3 -10.054936064520662 4 -11.946064504794117 5 -14.296860146753234 6 -17.142476183133468
		 7 -20.001658769005818 8 -22.302472824096679 9 -22.467307927704994 10 -17.460728210797122
		 11 -9.4144099262498688 12 -5.6411127885190782 13 -7.4723707248142759 14 -10.182745641080697
		 15 -12.446050643920898 16 -13.127423426019902 17 -11.277251177719656 18 -10.114729246139529
		 19 -11.925364342200513 20 -14.55614596974201 21 -16.364247116848322 22 -16.558952835473075
		 23 -15.87273247225755 24 -15.636290550231934 25 -15.636290550231934 26 -15.636290550231934
		 27 -15.636290550231934 28 -15.636290550231934 29 -15.636290550231934 30 -15.636290550231934
		 31 -15.636290550231934 32 -15.636290550231934 33 -15.636290550231934 34 -15.636290550231934
		 38 -9.5952644348144531 39 -3.0354850645412008 40 3.2284452443293281 41 9.0862753868102857
		 42 13.787410854498544 43 14.586343941787884 44 10.092520657281488 45 3.5885448999729022
		 46 -2.1942803834036138 47 -6.3456049156189058 48 -9.1289183440342203 49 -11.335108986528553
		 50 -13.460999150276187 51 -14.271180839022811 52 -11.29907622331344 53 -6.206419749259938
		 54 -4.2035940629876531 55 -7.4796284437495526 56 -9.9536972045898438 57 -14.321958552503288
		 58 -19.779748764054325 59 -24.588757332125478 60 -27.492354990183909 61 -29.258076538494656
		 62 -29.478232163169757 63 -25.937977005698258 64 -20.556893224460765 65 -16.498915811600732
		 66 -15.636290550231934 67 -15.636290550231934 68 -15.636290550231934 69 -15.636290550231934
		 70 -15.636290550231934 71 -15.636290550231934 72 -15.636290550231934 73 -15.636290550231934
		 74 -15.636290550231934 75 -15.636290550231934 76 -15.636290550231934 80 26.178234100341797
		 81 18.250159347923429 82 7.5361023552219066 83 -1.8015620855116861 84 -8.7100490904067076
		 85 -12.316297334385959 86 -13.15570286025239 87 -12.830596209153825 88 -11.506263797439255
		 89 -9.1764533582917878 90 -6.6208829404430851 91 -5.2073945474624415 92 -7.2886420810787831
		 93 -9.2766296724600519 94 -7.4959805861158788 95 -5.6080019354593418 96 -8.6966888436134901
		 97 -14.561893504619512 98 -19.615719117381119 99 -22.37832088566315 100 -21.656388829844243
		 101 -18.557900067734813 102 -14.773185729980469 103 -12.328541207131854 104 -9.6973651291982677
		 105 -7.1116037695067158 106 -5.0516980900890154 107 -4.679639693742466 108 -7.2431745912675431
		 109 -11.763587700979933 110 -16.102819353200964 111 -18.902435540897496 112 -19.500091552734375
		 113 -19.500091552734375 114 -19.500091552734375 115 -19.500091552734375 116 -19.500091552734375
		 117 -19.500091552734375 118 -19.500091552734375 119 -19.500091552734375 120 -19.500091552734375
		 121 -19.500091552734375 122 -19.500091552734375 123 -19.500091552734375 127 3.5648698806762695
		 128 2.7264678118825012 129 1.3727151368857267 130 -0.30376683792382136 131 -2.1571117807814622
		 132 -3.9982804560961269 133 -5.7245889529646661 134 -7.321232744671045 135 -8.8582458499213796
		 136 -10.405521542412894 137 -12.037303182677336 138 -13.947479349474118 139 -16.665123329843784
		 140 -19.683249435424788 141 -22.011160920956499 142 -22.995423426425372 143 -21.822125862053461
		 144 -19.002290567297518 145 -15.755709331629211 146 -13.439506578883339 147 -12.69057800349654
		 148 -11.770399367274065 149 -8.8355766476112354 150 -5.2856542918550984 151 -4.465527456603783
		 152 -7.4509768550314828 153 -9.9536972045898438 154 -17.203736368544934 155 -24.897609330803345
		 156 -27.285201868084823 157 -27.336880581730888 158 -27.021383271737164 159 -25.896470563752324
		 160 -23.833479991105158 161 -21.478626291545069 162 -19.795466684137065 163 -19.500091552734375
		 164 -19.500091552734375 165 -19.500091552734375 166 -19.500091552734375 167 -19.500091552734375
		 168 -19.500091552734375 169 -19.500091552734375 170 -19.500091552734375 171 -19.500091552734375
		 172 -19.500091552734375 173 -19.500091552734375 174 -19.500091552734375 175 -19.500091552734375;
createNode animCurveTA -n "J_elbowCushion_L_rotateY";
	rename -uid "1E7C1BB1-44C0-E16C-5B68-978D46232FA2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.8452391624450684 2 -5.2041162534311516
		 3 -6.0886391693791557 4 -7.2828686572074082 5 -8.795357529315007 6 -10.671196531355379
		 7 -12.616326824989448 8 -14.236625953674316 9 -14.354267358459989 10 -10.90116970934552
		 11 -5.6915649666774044 12 -3.3691151268549104 13 -4.4883697560514708 14 -6.16904922069092
		 15 -7.5995497703552246 16 -8.0366111828088762 17 -6.8583403858505934 18 -6.125434670448306
		 19 -7.2692745676454233 20 -8.9618040350659385 21 -10.149927140518921 22 -10.278991753444785
		 23 -9.8241275248884339 24 -9.6681747436523438 25 -9.6681747436523438 26 -9.6681747436523438
		 27 -9.6681747436523438 28 -9.6681747436523438 29 -9.6681747436523438 30 -9.6681747436523438
		 31 -9.6681747436523438 32 -9.6681747436523438 33 -9.6681747436523438 34 -9.6681747436523438
		 38 -5.8004388809204102 39 -1.7892044716197633 40 2.3581526588753055 41 6.7894436740875115
		 42 10.540728708108265 43 11.197033405590629 44 7.5796563889915447 45 2.6165987719062036
		 46 -1.3023506704373247 47 -3.8005741691589412 48 -5.5121745195096832 49 -6.8944378178837358
		 50 -8.2508666968913342 51 -8.776768089411819 52 -6.8819532523496045 53 -3.7163300514221125
		 54 -2.5041410917506011 55 -4.492883967905609 56 -6.0243487358093262 57 -8.8191219511429644
		 58 -12.481085529935614 59 -15.908035383954331 60 -18.107908350493638 61 -19.513915253814385
		 62 -19.690470191374935 63 -16.929015594029924 64 -13.00942526626954 65 -10.240243441407777
		 66 -9.6681747436523438 67 -9.6681747436523438 68 -9.6681747436523438 69 -9.6681747436523438
		 70 -9.6681747436523438 71 -9.6681747436523438 72 -9.6681747436523438 73 -9.6681747436523438
		 74 -9.6681747436523438 75 -9.6681747436523438 76 -9.6681747436523438 80 22.142663955688477
		 81 14.439199344284676 82 5.6880907422375104 83 -0.88861109575132879 84 -5.2682042438643206
		 85 -7.5203476633549053 86 -8.0543163491625389 87 -7.8457369957258019 88 -7.0027225287996426
		 89 -5.5413358858499517 90 -3.9661592341995293 91 -3.1060384922027455 92 -4.3738624389840366
		 93 -5.6021526329250051 94 -4.5014508055172264 95 -3.3492383403013903 96 -5.2421892741140521
		 97 -8.9746939983963383 98 -12.36923435456411 99 -14.295558280857255 100 -13.788915762351419
		 101 -11.641845966672367 102 -9.1021633148193359 103 -7.5265351785704997 104 -5.8668139177572485
		 105 -4.2667708735611916 106 -3.0118405117830451 107 -2.7873725850712665 108 -4.3476174998216166
		 109 -7.1707748709891987 110 -9.9817566526763351 111 -11.858780479940016 112 -12.268478393554688
		 113 -12.268478393554688 114 -12.268478393554688 115 -12.268478393554688 116 -12.268478393554688
		 117 -12.268478393554688 118 -12.268478393554688 119 -12.268478393554688 120 -12.268478393554688
		 121 -12.268478393554688 122 -12.268478393554688 123 -12.268478393554688 127 2.5974700450897217
		 128 1.9807438818569123 129 0.99330625137521134 130 -0.17920878737907231 131 -1.2768790149093601
		 132 -2.3777088974377678 133 -3.4203418727984438 134 -4.3947492745328081 135 -5.3428136187743123
		 136 -6.3080341227224892 137 -7.3391836256366529 138 -8.5676880687219814 139 -10.35575579319681
		 140 -12.40090995788573 141 -14.028591550365185 142 -14.732187907505196 143 -13.894321939468382
		 144 -11.933572710399728 145 -9.7525613459924347 146 -8.238055718454774 147 -7.7559209986738606
		 148 -7.1717803553634738 149 -5.3386292332726697 150 -3.1567656851994537 151 -2.6625190616862251
		 152 -4.47594773226895 153 -6.0243487358093262 154 -10.743953428343767 155 -16.141574751401421
		 156 -17.944271278457578 157 -17.984505618697121 158 -17.739791118919445 159 -16.87894352672458
		 160 -15.343256072616914 161 -13.650474521262304 162 -12.47229615746874 163 -12.268478393554688
		 164 -12.268478393554688 165 -12.268478393554688 166 -12.268478393554688 167 -12.268478393554688
		 168 -12.268478393554688 169 -12.268478393554688 170 -12.268478393554688 171 -12.268478393554688
		 172 -12.268478393554688 173 -12.268478393554688 174 -12.268478393554688 175 -12.268478393554688;
createNode animCurveTA -n "J_elbowCushion_L_rotateZ";
	rename -uid "D020143D-42DC-D599-C038-ABA0739351FC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.56328648328781128 2 0.57630463619134864
		 3 0.5914368646990279 4 0.57416444671605105 5 0.48935063486200364 6 0.28928135843282304
		 7 -0.037843906341988434 8 -0.41366374683380114 9 -0.44375862092970775 10 0.22525343514575874
		 11 0.58009176458656575 12 0.46566454125925588 13 0.54128855973801426 14 0.59099573560819341
		 15 0.56731659173965454 16 0.54558212829343211 17 0.58532916657839518 18 0.59316209280490872
		 19 0.57551241547827214 20 0.48077340226877657 21 0.36149485935141545 22 0.34626770471605361
		 23 0.39992019795134764 24 0.41677027940750122 25 0.41677027940750122 26 0.41677027940750122
		 27 0.41677027940750122 28 0.41677027940750122 29 0.41677027940750122 30 0.41677027940750122
		 31 0.41677027940750122 32 0.41677027940750122 33 0.41677027940750122 34 0.41677027940750122
		 38 0.590781569480896 39 0.31031833100764922 40 0.44262081486138871 41 0.92113070011138887
		 42 0.9554890954991182 43 0.93042926293738204 44 0.95005227542866255 45 0.50074721198827832
		 46 0.20802362810154512 47 0.49225722551345863 48 0.58004989185108213 49 0.58576020952952768
		 50 0.53430427562232508 51 0.49475144218087042 52 0.56154127208391857 53 0.48388478875160151
		 54 0.36813049620896859 55 0.54138520914589805 56 0.59323316812515259 57 0.47223329931379548
		 58 -0.04456033406906091 59 -0.91181655620167568 60 -1.7026875137078537 61 -2.3255194952001377
		 62 -2.4057793110763135 63 -1.276782928739127 64 -0.13276807339586899 65 0.34875656265537358
		 66 0.41677027940750122 67 0.41677027940750122 68 0.41677027940750122 69 0.41677027940750122
		 70 0.41677027940750122 71 0.41677027940750122 72 0.41677027940750122 73 0.41677027940750122
		 74 0.41677027940750122 75 0.41677027940750122 76 0.41677027940750122 80 -1.5992541313171387
		 81 0.45967962959591352 82 0.67801338381621812 83 0.4557792685520059 84 0.53162712432577086
		 85 0.5623011218156847 86 0.54564633008741392 87 0.55611271794338035 88 0.58376094662078837
		 89 0.58179984835347764 90 0.5108824127922369 91 0.44230078613757978 92 0.53941988276652131
		 93 0.58673478573611504 94 0.54563343143197374 95 0.46334693972061974 96 0.57704543870304492
		 97 0.4599204179123062 98 -0.02560317162498257 99 -0.43725932700900078 100 -0.32292304774601199
		 101 0.11119101926228213 102 0.47130027413368225 103 0.56569496672777952 104 0.58518864362625977
		 105 0.52925011183412674 106 0.43322759773934466 107 0.40973133951265661 108 0.53338386908728308
		 109 0.56880752551312674 110 0.37106861423731397 111 0.10797100320688986 112 0.033155355602502823
		 113 0.033155355602502823 114 0.033155355602502823 115 0.033155355602502823 116 0.033155355602502823
		 117 0.033155355602502823 118 0.033155355602502823 119 0.033155355602502823 120 0.033155355602502823
		 121 0.033155355602502823 122 0.033155355602502823 123 0.033155355602502823 127 0.50132906436920166
		 128 0.39769052948148942 129 0.21238978172844877 130 0.032514268918396171 131 0.21546876440414417
		 132 0.36249268062678769 133 0.46849183757618373 134 0.53821189439702188 135 0.57889885558043497
		 136 0.59288488593697541 137 0.57626522190184648 138 0.50832887523639025 139 0.32458728192640268
		 140 -0.0038406424522376839 141 -0.36022235909687078 142 -0.54222666684705323 143 -0.32701684983774781
		 144 0.082403184411701746 145 0.39628242181348056 146 0.53283583739506368 147 0.56058543304703679
		 148 0.57611800359432808 149 0.55374971158300612 150 0.43708883313575964 151 0.38369865684662285
		 152 0.53874085886208767 153 0.59323316812515259 154 0.21772442510218501 155 -0.99489365335563651
		 156 -1.6323984643800731 157 -1.6487031143577326 158 -1.5510748033664465 159 -1.2271740697165929
		 160 -0.72155482696711837 161 -0.26695165161927203 162 -0.0065553052499580542 163 0.033155355602502823
		 164 0.033155355602502823 165 0.033155355602502823 166 0.033155355602502823 167 0.033155355602502823
		 168 0.033155355602502823 169 0.033155355602502823 170 0.033155355602502823 171 0.033155355602502823
		 172 0.033155355602502823 173 0.033155355602502823 174 0.033155355602502823 175 0.033155355602502823;
createNode animCurveTA -n "J_elbowCushion_R_rotateX";
	rename -uid "56D0A1A2-4684-377C-9B1B-318CEF19F83A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -26.444141387939457 2 -30.011601134112095
		 3 -35.787815554832939 4 -38.055304634110456 5 -37.383723882375122 6 -35.832555168696807
		 7 -33.02975728620639 8 -28.900804061889652 9 -23.37060996445263 10 -13.097637364816517
		 11 5.3041917728830335 12 4.467813142840976 13 -14.217169365508191 14 -35.47750862631505
		 15 -40.609760284423828 16 -40.609760284423828 17 -40.609760284423828 18 -40.609760284423828
		 19 -40.609760284423828 20 -40.609760284423828 21 -40.609760284423828 22 -40.609760284423828
		 23 -40.609760284423828 24 -40.609760284423828 25 -40.609760284423828 26 -40.609760284423828
		 27 -40.609760284423828 28 -40.609760284423828 29 -40.609760284423828 30 -40.609760284423828
		 31 -40.609760284423828 32 -40.609760284423828 33 -40.609760284423828 34 -40.609760284423828
		 38 -26.444141387939457 39 -25.539383792656619 40 -24.717333391416638 41 -24.055470657348636
		 42 -23.659079662322998 43 -24.733044982538743 44 -29.000427748560096 45 -33.915096300916623
		 46 -36.575809712192644 47 -38.943067932128912 48 -41.757319003027312 49 -43.100561339835735
		 50 -42.992322733288717 51 -41.377741846663611 52 -38.213972580280455 53 -35.420808486938469
		 54 -34.26133618850448 55 -33.784049496845363 56 -31.142848968505856 57 -31.458003611807918
		 58 -29.771448372788971 59 -25.486065328072538 60 -22.783771311112815 61 -24.375192796415213
		 62 -28.010327669772977 63 -32.623920274946137 64 -37.061556281045974 65 -39.989836552629662
		 66 -40.609760284423828 67 -40.609760284423828 68 -40.609760284423828 69 -40.609760284423828
		 70 -40.609760284423828 71 -40.609760284423828 72 -40.609760284423828 73 -40.609760284423828
		 74 -40.609760284423828 75 -40.609760284423828 76 -40.609760284423828 80 -26.444141387939457
		 81 -28.83821552813783 82 -33.329614775720096 83 -39.20706653455823 84 -48.120330598524617
		 85 -53.225794671324635 86 -50.06192598918976 87 -44.331418029321156 88 -40.129417524678303
		 89 -36.766235223899919 90 -33.781387946410931 91 -31.196893894195515 92 -28.9034433963356
		 93 -26.637204260891043 94 -24.714384461805967 95 -23.89884240598095 96 -24.543782936407581
		 97 -25.573449608325944 98 -26.283412884240246 99 -27.323114034720842 100 -31.144899325689689
		 101 -36.396456462175742 102 -40.609760284423828 103 -40.609760284423828 104 -40.609760284423828
		 105 -40.609760284423828 106 -40.609760284423828 107 -40.660830040878174 108 -40.742124902929575
		 109 -39.787127111629616 110 -37.573764442093506 111 -35.474767227635098 112 -34.940376281738281
		 113 -34.940376281738281 114 -34.940376281738281 115 -34.940376281738281 116 -34.940376281738281
		 117 -34.940376281738281 118 -34.940376281738281 119 -34.940376281738281 120 -34.940376281738281
		 121 -34.940376281738281 122 -34.940376281738281 123 -34.940376281738281 127 -26.444141387939457
		 128 -23.894645628082529 129 -21.612544349328193 130 -19.786800877297811 131 -18.617458617017384
		 132 -18.291226780807076 133 -19.298036379477605 134 -22.549680385459833 135 -27.028340618116491
		 136 -31.058084355558663 137 -33.606919891445003 138 -34.289867401123047 139 -34.289867401123047
		 140 -34.289867401123047 141 -34.289867401123047 142 -34.289867401123047 143 -32.447700730596267
		 144 -28.42992929758994 145 -24.073453697527324 146 -21.022440736814413 147 -21.058216892741967
		 148 -24.711132674484848 149 -30.644336715854042 150 -37.736904936732188 151 -44.159722272965361
		 152 -45.319377005301384 153 -34.940376281738281 154 -37.831627747564838 155 -40.624149033137726
		 156 -40.609760284423828 157 -40.609760284423828 158 -40.609760284423828 159 -40.609760284423828
		 160 -40.609760284423828 161 -40.609760284423828 162 -40.609760284423828 163 -40.609760284423828
		 164 -40.609760284423828 165 -40.609760284423828 166 -40.609760284423828 167 -40.609760284423828
		 168 -40.609760284423828 169 -40.609760284423828 170 -40.609760284423828 171 -40.609760284423828
		 172 -40.609760284423828 173 -40.609760284423828 174 -40.609760284423828 175 -40.609760284423828;
createNode animCurveTA -n "J_elbowCushion_R_rotateY";
	rename -uid "94034CCC-4751-8EC7-42AB-29A04BF11815";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 10.583559036254883 2 11.399827615439488
		 3 12.46642498222419 4 12.797210903697273 5 12.70596041611871 6 12.478589493206568
		 7 12.00408047616725 8 11.149974075317383 9 9.7330270282427467 10 6.2068955118524425
		 11 -3.3457997217774356 12 -2.8992770317318577 13 6.4279423431243137 14 12.411639676770385
		 15 13.098405838012695 16 13.098405838012695 17 13.098405838012695 18 13.098405838012695
		 19 13.098405838012695 20 13.098405838012695 21 13.098405838012695 22 13.098405838012695
		 23 13.098405838012695 24 13.098405838012695 25 13.098405838012695 26 13.098405838012695
		 27 13.098405838012695 28 13.098405838012695 29 13.098405838012695 30 13.098405838012695
		 31 13.098405838012695 32 13.098405838012695 33 13.098405838012695 34 13.098405838012695
		 38 10.583559036254883 39 10.35310199974751 40 10.136368000359761 41 9.9568780136108401
		 42 9.847310414950055 43 10.134954980976321 44 11.171148632787522 45 12.164420341491702
		 46 12.589525167344785 47 12.90206039428711 48 13.205333428998383 49 13.325167171957544
		 50 13.31698781142916 51 13.170666791552184 52 12.810298195303707 53 12.413962936401367
		 54 12.225306759659125 55 12.138097039188663 56 11.645000457763672 57 11.70791340549949
		 58 11.34965681271488 59 10.328357796133783 60 9.5990176639159532 61 10.039231036088903
		 62 10.961219133031612 63 11.920147431998835 64 12.656747151515919 65 13.030652157463589
		 66 13.098405838012695 67 13.098405838012695 68 13.098405838012695 69 13.098405838012695
		 70 13.098405838012695 71 13.098405838012695 72 13.098405838012695 73 13.098405838012695
		 74 13.098405838012695 75 13.098405838012695 76 13.098405838012695 80 10.583559036254883
		 81 11.148715975897652 82 12.039707291693915 83 12.898821004479935 84 13.834951667189594
		 85 15.390041263057253 86 14.250234322860868 87 13.381437716620303 88 13.036177446328454
		 89 12.613265203323497 90 12.139174802665787 91 11.654809675216667 92 11.16706881919038
		 93 10.630947639269097 94 10.13560970237994 95 9.9138284508030434 96 10.089894448249515
		 97 10.36146584320068 98 10.542763955181957 99 10.797089346079197 100 11.579692369301748
		 101 12.535304812207524 102 13.098405838012695 103 13.098405838012695 104 13.098405838012695
		 105 13.098405838012695 106 13.098405838012695 107 13.103709235798339 108 13.112138619727018
		 109 13.007029196019081 110 12.729631026817827 111 12.424106647270879 112 12.338547706604004
		 113 12.338547706604004 114 12.338547706604004 115 12.338547706604004 116 12.338547706604004
		 117 12.338547706604004 118 12.338547706604004 119 12.338547706604004 120 12.338547706604004
		 121 12.338547706604004 122 12.338547706604004 123 12.338547706604004 127 10.583559036254883
		 128 9.9125778452425628 129 9.2543841316172859 130 8.6878761000049334 131 8.306551846662753
		 132 8.1974601952015949 133 8.5250372505431269 134 9.5131480568087792 135 10.710494662394321
		 136 11.621300955193384 137 12.111645350219037 138 12.230175971984863 139 12.230175971984863
		 140 12.230175971984863 141 12.230175971984863 142 12.230175971984863 143 11.894074914455413
		 144 11.044109285901195 145 9.9467844750337804 146 9.0722541464944246 147 9.0801128850753585
		 148 10.097968092203143 149 11.481573196268831 150 12.670519027251382 151 13.382225061846833
		 152 13.365866185803803 153 12.338547706604004 154 12.75700405791097 155 13.099014162456097
		 156 13.098405838012695 157 13.098405838012695 158 13.098405838012695 159 13.098405838012695
		 160 13.098405838012695 161 13.098405838012695 162 13.098405838012695 163 13.098405838012695
		 164 13.098405838012695 165 13.098405838012695 166 13.098405838012695 167 13.098405838012695
		 168 13.098405838012695 169 13.098405838012695 170 13.098405838012695 171 13.098405838012695
		 172 13.098405838012695 173 13.098405838012695 174 13.098405838012695 175 13.098405838012695;
createNode animCurveTA -n "J_elbowCushion_R_rotateZ";
	rename -uid "E54C844B-4124-663E-74C2-708AA60C18A5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 20.150358200073242 2 23.14327824682119
		 3 28.136575264813949 4 30.151045299728715 5 29.55005738521271 6 28.172700162274502
		 7 25.723973133361259 8 22.208761459350587 9 17.649231827427737 10 9.6000146075393964
		 11 -3.8811254722325947 12 -3.2719668539665308 13 10.558177565881163 14 27.867095496742088
		 15 32.467544555664062 16 32.467544555664062 17 32.467544555664062 18 32.467544555664062
		 19 32.467544555664062 20 32.467544555664062 21 32.467544555664062 22 32.467544555664062
		 23 32.467544555664062 24 32.467544555664062 25 32.467544555664062 26 32.467544555664062
		 27 32.467544555664062 28 32.467544555664062 29 32.467544555664062 30 32.467544555664062
		 31 32.467544555664062 32 32.467544555664062 33 32.467544555664062 34 32.467544555664062
		 38 20.150358200073242 39 19.404040535555403 40 18.729749267918724 41 18.189391174316405
		 42 17.866810157140097 43 18.745457684936973 44 22.293160138143161 45 26.491042046267989
		 46 28.831397042840514 47 30.955979766845715 48 33.527644012451169 49 34.772283064219415
		 50 34.670949291410899 51 33.176470210780906 52 30.298583518774343 53 27.809805564880367
		 54 26.792137156869277 55 26.379070783907082 56 24.099603652954102 57 24.369170305985168
		 58 22.938942643331011 59 19.365923646566827 60 17.157628779369148 61 18.452611998791596
		 62 21.453556228984787 63 25.378670491870558 64 29.265246491602472 65 31.90176245450974
		 66 32.467544555664062 67 32.467544555664062 68 32.467544555664062 69 32.467544555664062
		 70 32.467544555664062 71 32.467544555664062 72 32.467544555664062 73 32.467544555664062
		 74 32.467544555664062 75 32.467544555664062 76 32.467544555664062 80 20.150358200073242
		 81 22.149042714177344 82 25.994872984488808 83 31.218021831641487 84 39.745106339057259
		 85 45.199171255835047 86 41.704538036235952 87 35.951394736568815 88 32.035863987848813
		 89 29.003223637681455 90 26.375880041029877 91 24.146408962249719 92 22.201879501388223
		 93 20.310548900455078 94 18.727320799890052 95 18.061806333207763 96 18.587761307442257
		 97 19.432301471471774 98 20.017700673373373 99 20.880887089454404 100 24.139713832373687
		 101 28.690368505372547 102 32.467544555664062 103 32.467544555664062 104 32.467544555664062
		 105 32.467544555664062 106 32.467544555664062 107 32.514344782055637 108 32.588849827630177
		 109 31.717747794170812 110 29.721536662705081 111 27.856306282289992 112 27.386404037475589
		 113 27.386404037475589 114 27.386404037475589 115 27.386404037475589 116 27.386404037475589
		 117 27.386404037475589 118 27.386404037475589 119 27.386404037475589 120 27.386404037475589
		 121 27.386404037475589 122 27.386404037475589 123 27.386404037475589 127 20.150358200073242
		 128 18.058437468411981 129 16.21471599978776 130 14.758706927917842 131 13.834645257697627
		 132 13.578056479990076 133 14.374034491637532 134 16.977400671355568 135 20.643808384905036
		 136 24.030979589189801 137 26.222213509520699 138 26.817037582397461 139 26.817037582397461
		 140 26.817037582397461 141 26.817037582397461 142 26.817037582397461 143 25.222406990323744
		 144 21.812618846928999 145 18.211511228850082 146 15.743666911902471 147 15.77372742490784
		 148 18.743416961441248 149 23.710255808874138 150 29.921544604732158 151 35.780542458226066
		 152 36.939403405612843 153 27.386404037475589 154 29.957354757750064 155 32.481334321378846
		 156 32.467544555664062 157 32.467544555664062 158 32.467544555664062 159 32.467544555664062
		 160 32.467544555664062 161 32.467544555664062 162 32.467544555664062 163 32.467544555664062
		 164 32.467544555664062 165 32.467544555664062 166 32.467544555664062 167 32.467544555664062
		 168 32.467544555664062 169 32.467544555664062 170 32.467544555664062 171 32.467544555664062
		 172 32.467544555664062 173 32.467544555664062 174 32.467544555664062 175 32.467544555664062;
createNode animCurveTA -n "J_elbow_L_rotateX";
	rename -uid "9396306F-4B43-73AE-FD6B-F0BB3C62A6C7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -16.243526458740234 2 -17.726843964552881
		 3 -21.473637871787943 4 -26.591380109643243 5 -32.853588883682377 6 -40.125333895267801
		 7 -47.20657918802037 8 -52.679847747802732 9 -52.757938911038508 10 -40.856391843751709
		 11 -22.701262762601893 12 -13.671610044711091 13 -16.188367637675103 14 -20.905187627090562
		 15 -25.295827865600589 16 -26.901730368998468 17 -23.571737965209621 18 -21.96591642761231
		 19 -26.693987252232375 20 -33.249486600772663 21 -38.075179764209153 22 -39.290227670545804
		 23 -38.341833478733911 24 -38.018363952636719 25 -37.837441814994442 26 -37.316497281993655
		 27 -36.518363952636719 28 -35.539308485637513 29 -34.497419419635932 30 -33.518363952636719
		 31 -32.720230623279782 32 -32.199286090278996 33 -32.018363952636719 34 -32.018363952636719
		 38 -19.396846771240234 39 -6.2664365811776621 40 5.7945635132265991 41 17.006927947998012
		 42 26.011781120270886 43 26.703139250390599 44 16.120040231354384 45 1.9155282119135757
		 46 -10.219460221172824 47 -18.7715277862549 48 -24.26295468399244 49 -28.286786350084327
		 50 -31.919060808136361 51 -32.648356406100547 52 -25.413784160646735 53 -13.989903821945168
		 54 -9.143373980535646 55 -15.254642916525931 56 -20.133829116821289 57 -29.419415613607434
		 58 -41.693607689167578 59 -53.359059188275353 60 -61.257240241009278 61 -66.714594677291117
		 62 -68.23375128304879 63 -60.278009391407281 64 -48.397291439865704 65 -39.82518815724297
		 66 -37.977447862844883 67 -37.656785206256188 68 -37.050208667513942 69 -36.223450226595631
		 70 -35.266101989053716 71 -34.281907491214319 72 -33.377519478269441 73 -32.650942424447535
		 74 -32.180912227534812 75 -32.018363952636719 76 -32.018363952636719 80 58.721084594726562
		 81 38.582447697935621 82 14.992234458845354 83 -4.6403349257562745 84 -19.368726192755737
		 85 -27.606187391601935 86 -30.205928785900181 87 -30.345233863926218 88 -28.308006367816958
		 89 -24.064461976586053 90 -19.204649691106454 91 -16.461622636794999 92 -20.560104310434365
		 93 -24.266936977737984 94 -20.068819670285851 95 -15.51880005141185 96 -20.98216957088648
		 97 -32.333818388870299 98 -42.453943161711365 99 -47.901508741651519 100 -45.723035817015251
		 101 -38.488979687924797 102 -30.18494987487793 103 -25.201981975022452 104 -20.184837046776344
		 105 -15.560702812758226 106 -12.219933103462475 107 -12.396103350956754 108 -18.518976427243565
		 109 -28.651457163908802 110 -38.454766851461684 111 -44.929156087962227 112 -46.390071868896484
		 113 -46.243241417781945 114 -45.817122852021328 115 -45.153427625773901 116 -44.317122852021328
		 117 -43.390071868896484 118 -42.463020885771641 119 -41.626716112019068 120 -40.963020885771641
		 121 -40.536902320011023 122 -40.390071868896484 123 -40.390071868896484 127 7.1632933616638192
		 128 5.3843320270135155 129 2.4061819857032853 130 -1.3623735987904237 131 -5.6171593401823214
		 132 -9.9592744573384593 133 -14.147420495379611 134 -18.11114082765652 135 -21.950652806858038
		 136 -25.769900114432161 137 -29.690520126913324 138 -34.1036744766797 139 -40.148068910685403
		 140 -46.811070404052693 141 -51.929125734834322 142 -53.91630463422986 143 -50.833314464808794
		 144 -44.016144792832172 145 -36.350344118722639 146 -30.737912165772261 147 -28.444550540088059
		 148 -25.831132793675231 149 -19.154900322759019 150 -11.379498897051789 151 -9.3143420388134839
		 152 -15.103765438083986 153 -20.133829116821289 154 -35.600960762861185 155 -53.262768133594378
		 156 -59.602880894740714 157 -60.505202564211835 158 -60.599343992894347 159 -58.755570934993322
		 160 -54.705078073456221 161 -50.00886581150283 162 -46.745975042613495 163 -46.356564347571869
		 164 -46.356564347571869 165 -46.092978472603747 166 -45.589227484385965 167 -44.890071868896484
		 168 -44.057634670765431 169 -43.165881588137211 170 -42.294048795797302 171 -41.519602463320282
		 172 -40.911355545948503 173 -40.523353451538064 174 -40.390071868896484 175 -40.390071868896484;
createNode animCurveTA -n "J_elbow_L_rotateY";
	rename -uid "F873CDF7-40F0-5A56-49E1-8484904C8E4A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -9.5624990463256836 2 -10.260825298387177
		 3 -11.976495331856668 4 -14.281144413651656 5 -17.181698715859124 6 -20.754399222731589
		 7 -24.433046505496613 8 -27.480241134643553 9 -27.701112216891886 10 -21.184770211296026
		 11 -11.205063318618304 12 -6.6753261224493663 13 -8.8650774140187636 14 -12.131902972260296
		 15 -14.891553878784181 16 -15.730434212347681 17 -13.463403255997866 18 -12.048203529357913
		 19 -14.255234586384832 20 -17.501074675314282 21 -19.765574254295455 22 -20.011011305386518
		 23 -19.146018039612542 24 -18.849084854125977 25 -18.849084854125977 26 -18.849084854125977
		 27 -18.849084854125977 28 -18.849084854125977 29 -18.849084854125977 30 -18.849084854125977
		 31 -18.849084854125977 32 -18.849084854125977 33 -18.849084854125977 34 -18.849084854125977
		 38 -11.41884708404541 39 -3.5593183256472885 40 4.6783313188248927 41 13.327556915283179
		 42 20.517357892990116 43 21.765535617544547 44 14.849290171971939 45 5.1948378390876231
		 46 -2.5904876198500038 47 -7.5185478210449324 48 -10.857837414396048 49 -13.533328916077714
		 50 -16.141493747915543 51 -17.147191291378473 52 -13.501583826295418 53 -7.3527570152282591
		 54 -4.9694818828933256 55 -8.8738398439445891 56 -11.852705001831055 57 -17.223402241684177
		 58 -24.172465568886349 59 -30.612137351473969 60 -34.729355595546522 61 -37.362687678823669
		 62 -37.693421304190238 63 -32.523197400791318 64 -25.171977637337218 65 -19.93684189245409
		 66 -18.849084854125977 67 -18.849084854125977 68 -18.849084854125977 69 -18.849084854125977
		 70 -18.849084854125977 71 -18.849084854125977 72 -18.849084854125977 73 -18.849084854125977
		 74 -18.849084854125977 75 -18.849084854125977 76 -18.849084854125977 80 42.287330627441406
		 81 27.872229975019174 82 11.139448666835117 83 -1.7705722675933759 84 -10.369863555878378
		 85 -14.736905981931944 86 -15.764682405664001 87 -15.364371711488468 88 -13.742181351440262
		 89 -10.914837229274591 90 -7.8450642456496151 91 -6.1587157163619732 92 -8.6430146427101313
		 93 -11.034033653557763 94 -8.8918046688977661 95 -6.6361084897185956 96 -10.334691501357417
		 97 -17.520043307304274 98 -23.96003911931172 99 -27.589882468700434 100 -26.636610887926327
		 101 -22.586771776995608 102 -17.769760131835938 103 -14.749868529910092 104 -11.545440500933205
		 105 -8.4325166782262251 106 -5.9734893628581833 107 -5.5314488313702457 108 -8.5902091501135587
		 109 -14.062830828491379 110 -19.443285447237454 111 -23.003879386231187 112 -23.777475357055664
		 113 -23.777475357055664 114 -23.777475357055664 115 -23.777475357055664 116 -23.777475357055664
		 117 -23.777475357055664 118 -23.777475357055664 119 -23.777475357055664 120 -23.777475357055664
		 121 -23.777475357055664 122 -23.777475357055664 123 -23.777475357055664 127 5.1585655212402344
		 128 3.9402444080528021 129 1.9811237814956659 130 -0.3578717640339224 131 -2.5439636845973714
		 132 -4.7231604804230267 133 -6.7753205400036309 134 -8.6829903874948666 135 -10.529910689131329
		 136 -12.401298026527678 137 -14.390667752775599 138 -16.74681730305014 139 -20.154152127674639
		 140 -24.025316284179663 141 -27.08961321488934 142 -28.410433756056285 143 -26.83734555510112
		 144 -23.142790243766758 145 -19.006951395610542 146 -16.116320887918366 147 -15.191984646732305
		 148 -14.066861062329638 149 -10.513578070422142 150 -6.2549137044919583 151 -5.2810214346416036
		 152 -8.840207473178296 153 -11.852705001831055 154 -20.879682335989656 155 -31.0487021365944
		 156 -34.4230292061916 157 -34.498307625622978 158 -34.040484417586107 159 -32.43009160063707
		 160 -29.555531355669732 161 -26.379299116755018 162 -24.161891625978498 163 -23.777475357055664
		 164 -23.777475357055664 165 -23.777475357055664 166 -23.777475357055664 167 -23.777475357055664
		 168 -23.777475357055664 169 -23.777475357055664 170 -23.777475357055664 171 -23.777475357055664
		 172 -23.777475357055664 173 -23.777475357055664 174 -23.777475357055664 175 -23.777475357055664;
createNode animCurveTA -n "J_elbow_L_rotateZ";
	rename -uid "811A69C7-4F32-F323-57CF-6489CE8DD2CF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.8146350383758543 2 1.9471533184570522
		 3 2.2727288066988089 4 2.7100722528496366 5 3.2604980579464611 6 3.9384745797940659
		 7 4.6365560684423048 8 5.2148090896606449 9 5.2567226096349104 10 4.0201440932120214
		 11 2.1263374931806212 12 1.2667483828381005 13 1.6822882917438229 14 2.3022199955582612
		 15 2.8259072303771973 16 2.9850980255102018 17 2.5548930358546107 18 2.2863366761207589
		 19 2.7051555653761845 20 3.3211048741871805 21 3.750829465236388 22 3.7974047578581338
		 23 3.6332589742683234 24 3.5769109725952148 25 3.5769109725952148 26 3.5769109725952148
		 27 3.5769109725952148 28 3.5769109725952148 29 3.5769109725952148 30 3.5769109725952148
		 31 3.5769109725952148 32 3.5769109725952148 33 3.5769109725952148 34 3.5769109725952148
		 38 2.1669061183929443 39 0.72827071593864023 40 1.0568381754624232 41 3.0107041215896548
		 42 4.6348848393758129 43 4.9168492206294534 44 3.3544647894282731 45 1.1735173195689628
		 46 0.49158585066594224 47 1.4267629718780537 48 2.060445772976899 49 2.5681625215794361
		 50 3.0631028788969643 51 3.2539500569235917 52 2.5621385416368323 53 1.3953015208244299
		 54 0.94303755181663207 55 1.683950947618599 56 2.2492377758026123 57 3.2684120572647335
		 58 4.5871064030880877 59 5.8091355810603291 60 6.590442761385523 61 7.0901589928159909
		 62 7.1529211591141566 63 6.1717895135618024 64 4.7767799443128229 65 3.7833299647378067
		 66 3.5769109725952148 67 3.5769109725952148 68 3.5769109725952148 69 3.5769109725952148
		 70 3.5769109725952148 71 3.5769109725952148 72 3.5769109725952148 73 3.5769109725952148
		 74 3.5769109725952148 75 3.5769109725952148 76 3.5769109725952148 80 9.5527362823486328
		 81 6.2963552582799149 82 2.5164088345177116 83 1.1367646719851747 84 1.9678451693696597
		 85 2.7965602183395677 86 2.991596950449912 87 2.9156316503712083 88 2.6077955288092238
		 89 2.0712624790846941 90 1.4887245946314924 91 1.1687134840488385 92 1.6401482776694256
		 93 2.0938817084889942 94 1.6873602056443153 95 1.2593062116953848 96 1.9611706090605789
		 97 3.3247044507115868 98 4.5467953059977377 99 5.2356152448027773 100 5.0547169099005878
		 101 4.2861960702803916 102 3.3720920085906982 103 2.7990201146829623 104 2.1909293730751411
		 105 1.6002029660940147 106 1.1335637801187175 107 1.0496796525564644 108 1.6301275629245995
		 109 2.6686439773792849 110 3.6896698948144935 111 4.3653487202352785 112 4.512150764465332
		 113 4.512150764465332 114 4.512150764465332 115 4.512150764465332 116 4.512150764465332
		 117 4.512150764465332 118 4.512150764465332 119 4.512150764465332 120 4.512150764465332
		 121 4.512150764465332 122 4.512150764465332 123 4.512150764465332 127 1.1653234958648682
		 128 0.89010381830711927 129 0.4491683379135567 130 0.067911808591949299 131 0.48275722321161846
		 132 0.89629420055033182 133 1.2857238657835897 134 1.647734287972352 135 1.9982164711420005
		 136 2.3533418017370362 137 2.7308560331424254 138 3.1779726302971461 139 3.8245681451899647
		 140 4.5591822662353474 141 5.1406812255362242 142 5.3913279832220402 143 5.0928095404761171
		 144 4.391709360903219 145 3.6068687257022636 146 3.0583258979168457 147 2.8829185569324864
		 148 2.6694086578494423 149 1.9951171693310605 150 1.186968555988698 151 1.0021571300073322
		 152 1.6775688289366397 153 2.2492377758026123 154 3.9622490367949927 155 5.8919809455563374
		 156 6.5323125681761578 157 6.5465980940219906 158 6.45971905907198 159 6.1541214659556687
		 160 5.6086278021923599 161 5.0058878994900358 162 4.5850998703468395 163 4.512150764465332
		 164 4.512150764465332 165 4.512150764465332 166 4.512150764465332 167 4.512150764465332
		 168 4.512150764465332 169 4.512150764465332 170 4.512150764465332 171 4.512150764465332
		 172 4.512150764465332 173 4.512150764465332 174 4.512150764465332 175 4.512150764465332;
createNode animCurveTA -n "J_elbow_R_rotateX";
	rename -uid "2D3F9B54-4841-359A-A4B2-76841DD54451";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -49.783287048339851 2 -55.77393842282595
		 3 -64.884099814716208 4 -67.128744484342988 5 -63.927953181088881 6 -59.353546122765479
		 7 -53.0878389817873 8 -45.216414367675782 9 -35.637599187922234 10 -17.904142745815612
		 11 16.403432384508299 12 12.751325279194207 13 -25.525153847684191 14 -65.57709330010583
		 15 -75.177711486816406 16 -74.906328280352994 17 -74.124911480851807 18 -72.927711486816406
		 19 -71.459128286317593 20 -69.896294687315219 21 -68.427711486816406 22 -67.230511492781005
		 23 -66.449094693279818 24 -66.177711486816406 25 -66.449094693279818 26 -67.230511492781005
		 27 -68.427711486816406 28 -69.896294687315219 29 -71.459128286317593 30 -72.927711486816406
		 31 -74.124911480851807 32 -74.906328280352994 33 -75.177711486816406 34 -75.177711486816406
		 38 -49.783287048339851 39 -47.872803803082007 40 -45.59974367263699 41 -43.199888305664068
		 42 -41.010315227464446 43 -41.397755795342881 44 -47.645606597686296 45 -55.281869993774208
		 46 -59.258266326967778 47 -63.208807373046895 48 -68.48952310752729 49 -71.658703648404938
		 50 -72.663667765481122 51 -71.261865202724024 52 -67.190526942345286 53 -63.673201141357417
		 54 -62.796491398149691 55 -62.722255374987753 56 -58.256420135498047 57 -58.578764153494475
		 58 -54.838485871162661 59 -46.005367446446527 60 -39.739228091863289 61 -41.157743065218284
		 62 -46.306536251457352 63 -53.364811895099699 64 -60.395982668818348 65 -65.135550584658091
		 66 -66.239085621504159 67 -66.720079606387202 68 -67.629944414500571 69 -68.870082075878045
		 70 -70.306104432190907 71 -71.782396178949995 72 -73.138978198367326 73 -74.228843779100174
		 74 -74.933889074469263 75 -75.177711486816406 76 -75.177711486816406 80 -49.783287048339851
		 81 -53.924823393964282 82 -61.461110477153127 83 -71.120576814417021 84 -85.906075249519404
		 85 -93.982544405885719 86 -86.918813301101878 87 -75.418942674685269 88 -66.874529640993487
		 89 -60.04064604555267 90 -54.171544911582387 91 -49.353289939880291 92 -45.408023295148134
		 93 -41.846848844227431 94 -39.20032643534006 95 -38.795719787321957 96 -41.196975247103666
		 97 -44.346212936265552 98 -46.861519137294913 99 -49.819368347739406 100 -57.530169753964614
		 101 -67.479798915635953 102 -75.177711486816406 103 -74.957465810144598 104 -74.318287961503671
		 105 -73.322745122132531 106 -72.068287961503671 107 -70.76858324153082 108 -69.522660700456228
		 109 -66.568089568195106 110 -61.627414279187207 111 -57.240211779729293 112 -56.064384460449219
		 113 -56.284630137121027 114 -56.923807985761954 115 -57.919350825133094 116 -59.173807985761954
		 117 -60.564384460449226 118 -61.954960935136477 119 -63.209418095765358 120 -64.204960935136484
		 121 -64.84413878377741 122 -65.064384460449219 123 -65.064384460449219 127 -49.783287048339851
		 128 -45.026663806651193 129 -40.481112204807033 130 -36.520562249773519 131 -33.558870214732664
		 132 -31.997380137839233 133 -32.794677445772848 134 -37.658451165877722 135 -44.739183765609255
		 136 -51.046155141441673 137 -54.809065579959814 138 -55.415815621376957 139 -55.031129558399165
		 140 -54.900367736816399 141 -55.031129558399165 142 -55.41581562137695 143 -52.729604300411879
		 144 -46.311009354812441 145 -39.381528105294628 146 -34.873629524716392 147 -36.022710151370156
		 148 -43.72469732596597 149 -55.401704237086122 150 -68.915086948248472 151 -80.969239232370498
		 152 -83.401262501562826 153 -65.064384460449219 154 -70.026918275849937 155 -74.421270526748813
		 156 -73.483415595180702 157 -72.321746096465191 158 -71.013996907955317 159 -69.676367284012997
		 160 -68.427711486816406 161 -67.378978063582196 162 -66.62335158125552 163 -66.227972768803326
		 164 -66.227972768803326 165 -66.62335158125552 166 -67.378978063582196 167 -68.427711486816406
		 168 -69.676367284012997 169 -71.013996907955317 170 -72.321746096465176 171 -73.483415595180702
		 172 -74.395785971238382 173 -74.97778911285404 174 -75.177711486816406 175 -75.177711486816406;
createNode animCurveTA -n "J_elbow_R_rotateY";
	rename -uid "64C42DF8-48FB-46FF-9517-BA84D1F45807";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 28.644964218139648 2 32.348362714131675
		 3 38.308754230246251 4 40.638525192132612 5 39.949146034232612 6 38.355280249970299
		 7 35.468502074750916 8 31.195755126953127 9 25.427751180077085 10 14.50557345963742
		 11 -6.2091681849794274 12 -5.2632397697823583 13 15.661886406268367 14 37.989031794100384
		 15 43.256740570068366 16 43.256740570068366 17 43.256740570068366 18 43.256740570068366
		 19 43.256740570068366 20 43.256740570068366 21 43.256740570068366 22 43.256740570068366
		 23 43.256740570068366 24 43.256740570068366 25 43.256740570068366 26 43.256740570068366
		 27 43.256740570068366 28 43.256740570068366 29 43.256740570068366 30 43.256740570068366
		 31 43.256740570068366 32 43.256740570068366 33 43.256740570068366 34 43.256740570068366
		 38 28.644964218139648 39 27.701835930825901 40 26.843555118677564 41 26.151555595397951
		 42 25.7367035074234 43 26.85887891864046 44 31.298860026593111 45 36.381575830783994
		 46 39.119191039656293 47 41.548453826904307 48 44.43079150646561 49 45.804694037359589
		 50 45.694082614489965 51 44.042482263730498 52 40.800619031620698 53 37.931758651733404
		 54 36.738448085330781 55 36.246109526400701 56 33.520347595214844 57 33.846115856112263
		 58 32.099664424909207 59 27.644247739339374 60 24.819322186669527 61 26.484973990401443
		 62 30.273832154611341 63 35.048683688222134 64 39.617902053253971 65 42.621774347728611
		 66 43.256740570068366 67 43.256740570068366 68 43.256740570068366 69 43.256740570068366
		 70 43.256740570068366 71 43.256740570068366 72 43.256740570068366 73 43.256740570068366
		 74 43.256740570068366 75 43.256740570068366 76 43.256740570068366 80 28.644964218139648
		 81 31.132858224518447 82 35.775339914531934 83 41.81595366186523 84 51.610574909278299
		 85 59.523124830378933 86 54.164803144178926 87 47.060435879525549 88 42.764028828541385
		 89 39.314480376048991 90 36.24359323895208 91 33.576085578918416 92 31.201123123284958
		 93 28.84589284444348 94 26.840479117319731 95 25.987682753790001 96 26.662219471159414
		 97 27.737286108493787 98 28.47744624654614 99 29.559383690379114 100 33.513505428820444
		 101 38.932299785808709 102 43.256740570068366 103 43.256740570068366 104 43.256740570068366
		 105 43.256740570068366 106 43.256740570068366 107 43.309028737725036 108 43.392261732130635
		 109 42.414027535886227 110 40.14402694314839 111 37.98743842504463 112 37.437602996826172
		 113 37.437602996826172 114 37.437602996826172 115 37.437602996826172 116 37.437602996826172
		 117 37.437602996826172 118 37.437602996826172 119 37.437602996826172 120 37.437602996826172
		 121 37.437602996826172 122 37.437602996826172 123 37.437602996826172 127 28.644964218139648
		 128 25.983273732292428 129 23.589142985038208 130 21.66485632266722 131 20.427941186884638
		 132 20.082175228652495 133 21.14700174110682 134 24.569787224127307 135 29.250059480316761
		 136 33.431750797271718 137 36.06412760447482 138 36.767837524414062 139 36.767837524414062
		 140 36.767837524414062 141 36.767837524414062 142 36.767837524414062 143 34.867621684074393
		 144 30.707182191950942 145 26.167300399332607 146 22.967420361402073 147 23.004390143065216
		 148 26.829995299932918 149 32.996159832988567 150 40.304443675187272 151 46.885733009044806
		 152 48.063756861170965 153 37.437602996826172 154 40.408046304991402 155 43.271406394536797
		 156 43.256740570068366 157 43.256740570068366 158 43.256740570068366 159 43.256740570068366
		 160 43.256740570068366 161 43.256740570068366 162 43.256740570068366 163 43.256740570068366
		 164 43.256740570068366 165 43.256740570068366 166 43.256740570068366 167 43.256740570068366
		 168 43.256740570068366 169 43.256740570068366 170 43.256740570068366 171 43.256740570068366
		 172 43.256740570068366 173 43.256740570068366 174 43.256740570068366 175 43.256740570068366;
createNode animCurveTA -n "J_elbow_R_rotateZ";
	rename -uid "DE25D541-4CAE-C503-068A-A1B2C0DB8DF2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 34.762741088867188 2 39.257084821636177
		 3 46.490452142316464 4 49.317797232107239 5 48.481185526145559 6 46.546913936649048
		 7 43.043599671302196 8 37.858314239501951 9 30.858421875106231 10 17.603566434109311
		 11 -8.1486621038848774 12 -6.9705691107925345 13 19.006835669517486 14 46.102447557741279
		 15 52.495193481445312 16 52.495193481445312 17 52.495193481445312 18 52.495193481445312
		 19 52.495193481445312 20 52.495193481445312 21 52.495193481445312 22 52.495193481445312
		 23 52.495193481445312 24 52.495193481445312 25 52.495193481445312 26 52.495193481445312
		 27 52.495193481445312 28 52.495193481445312 29 52.495193481445312 30 52.495193481445312
		 31 52.495193481445312 32 52.495193481445312 33 52.495193481445312 34 52.495193481445312
		 38 34.762741088867188 39 33.618189834821791 40 32.576600364993219 41 31.736809577941894
		 42 31.233356699307759 43 32.595196910297787 44 37.983439363933748 45 44.151681599727311
		 46 47.473975018480203 47 50.422063293457043 48 53.919989608054252 49 55.587318164942211
		 50 55.453084791910072 51 53.448749484981811 52 49.514512197040396 53 46.032940902709953
		 54 44.584772309322751 55 43.987287144699927 56 40.679374694824219 57 41.074718715537969
		 58 38.955270762670594 59 33.548299551496719 60 30.120048834304423 61 32.141438166482104
		 62 36.739492892570233 63 42.534119861987151 64 48.079197060648248 65 51.724615561499888
		 66 52.495193481445312 67 52.495193481445312 68 52.495193481445312 69 52.495193481445312
		 70 52.495193481445312 71 52.495193481445312 72 52.495193481445312 73 52.495193481445312
		 74 52.495193481445312 75 52.495193481445312 76 52.495193481445312 80 34.762741088867188
		 81 37.78198128836496 82 43.415970107430503 83 50.746693536265518 84 61.756730960607499
		 85 67.982980059542598 86 64.157386885633073 87 57.111255687207432 88 51.897250861780911
		 89 47.710973108512235 90 43.984229495729565 91 40.747015739440862 92 37.864828312627367
		 93 35.006584037826244 94 32.572868830709268 95 31.537939972470419 96 32.356537804764933
		 97 33.661211357593515 98 34.559448449859808 99 35.872458183775151 100 40.671070669870247
		 101 47.24716958727489 102 52.495193481445312 103 52.495193481445312 104 52.495193481445312
		 105 52.495193481445312 106 52.495193481445312 107 52.558649287155689 108 52.659661002674881
		 109 51.472501660249733 110 48.717690351233188 111 46.10051148920644 112 45.433246612548828
		 113 45.433246612548828 114 45.433246612548828 115 45.433246612548828 116 45.433246612548828
		 117 45.433246612548828 118 45.433246612548828 119 45.433246612548828 120 45.433246612548828
		 121 45.433246612548828 122 45.433246612548828 123 45.433246612548828 127 34.762741088867188
		 128 31.532588970914198 129 28.627135185365777 130 26.291873401010111 131 24.790789631348083
		 132 24.37117695488735 133 25.663419970168555 134 29.817217913569223 135 35.497068522302442
		 136 40.571854775565008 137 43.766433841354981 138 44.62043762207032 139 44.62043762207032
		 140 44.62043762207032 141 44.62043762207032 142 44.62043762207032 143 42.314388612338469
		 144 37.265393741679034 145 31.75591752768209 146 27.872631511685789 147 27.917495904898146
		 148 32.560144335260212 149 40.043233417014811 150 48.912368020252444 151 56.899239037700241
		 152 58.328856359851621 153 45.433246612548828 154 49.03809489794159 155 52.51298961816515
		 156 52.495193481445312 157 52.495193481445312 158 52.495193481445312 159 52.495193481445312
		 160 52.495193481445312 161 52.495193481445312 162 52.495193481445312 163 52.495193481445312
		 164 52.495193481445312 165 52.495193481445312 166 52.495193481445312 167 52.495193481445312
		 168 52.495193481445312 169 52.495193481445312 170 52.495193481445312 171 52.495193481445312
		 172 52.495193481445312 173 52.495193481445312 174 52.495193481445312 175 52.495193481445312;
createNode animCurveTA -n "J_head_rotateX";
	rename -uid "18CB9C3C-4D51-343B-6053-BAACA7348F25";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.11999999731779099 2 -0.11999999731779099
		 3 -0.11999999731779099 4 -0.11999999731779099 5 -0.11999999731779099 6 -0.11999999731779099
		 7 -0.11999999731779099 8 -0.11999999731779099 9 -0.11999999731779099 10 -0.11999999731779099
		 11 -0.11999999731779099 12 -0.051502458663487141 13 0.97482133508686331 14 2.5372239232622835
		 15 3.3599998950958252 16 3.3599998950958252 17 3.3599998950958252 18 3.3599998950958252
		 19 3.3599998950958252 20 3.3599998950958252 21 3.3599998950958252 22 3.3599998950958252
		 23 3.3599998950958252 24 3.3599998950958252 25 3.3599998950958252 26 3.3599998950958252
		 27 3.3599998950958252 28 3.3599998950958252 29 3.3599998950958252 30 3.3599998950958252
		 31 3.3599998950958252 32 3.3599998950958252 33 3.3599998950958252 34 3.3599998950958252
		 38 -0.11999999731779099 39 -0.11999999731779099 40 -0.11999999731779099 41 -0.11999999731779099
		 42 -0.11999999731779099 43 -0.11999999731779099 44 -0.11999999731779099 45 -0.11999999731779099
		 46 -0.11999999731779099 47 0.11925000727176854 48 1.2059174598252425 49 2.6302423532006096
		 50 3.3599998950958252 51 3.3599998950958252 52 3.3599998950958252 53 3.3599998950958252
		 54 3.3599998950958252 55 3.3599998950958252 56 3.3599998950958252 57 3.3599998950958252
		 58 3.3599998950958252 59 3.3599998950958252 60 3.3599998950958252 61 3.3599998950958252
		 62 3.3599998950958252 63 3.3599998950958252 64 3.3599998950958252 65 3.3599998950958252
		 66 3.3599998950958252 67 3.3599998950958252 68 3.3599998950958252 69 3.3599998950958252
		 70 3.3599998950958252 71 3.3599998950958252 72 3.3599998950958252 73 3.3599998950958252
		 74 3.3599998950958252 75 3.3599998950958252 76 3.3599998950958252 80 -0.11999999731779099
		 81 -0.11999999731779099 82 -0.11999999731779099 83 -0.11999999731779099 84 -0.11999999731779099
		 85 -0.11999999731779099 86 -0.11999999731779099 87 -0.11999999731779099 88 -0.11999999731779099
		 89 -0.11999999731779099 90 -0.11999999731779099 91 -0.11999999731779099 92 -0.11999999731779099
		 93 -0.11999999731779099 94 -0.11999999731779099 95 -0.11999999731779099 96 -0.11999999731779099
		 97 -0.11999999731779099 98 -0.11999999731779099 99 -0.11999999731779099 100 0.6857997740565287
		 101 2.0498672735921404 102 3.3599998950958252 103 3.3599998950958252 104 3.3599998950958252
		 105 3.3599998950958252 106 3.3599998950958252 107 3.3599998950958252 108 3.3599998950958252
		 109 3.3599998950958252 110 3.3599998950958252 111 3.3599998950958252 112 3.3599998950958252
		 113 3.3599998950958252 114 3.3599998950958252 115 3.3599998950958252 116 3.3599998950958252
		 117 3.3599998950958252 118 3.3599998950958252 119 3.3599998950958252 120 3.3599998950958252
		 121 3.3599998950958252 122 3.3599998950958252 123 3.3599998950958252 127 -0.11999999731779099
		 128 -0.11999999731779099 129 -0.11999999731779099 130 -0.11999999731779099 131 -0.11999999731779099
		 132 -0.11999999731779099 133 -0.024588793550640076 134 0.47024096080478139 135 1.3512389651738363
		 136 2.3374070306037154 137 3.1133372231375178 138 3.3599998950958252 139 3.3599998950958252
		 140 3.3599998950958252 141 3.3599998950958252 142 3.3599998950958252 143 3.3599998950958252
		 144 3.3599998950958252 145 3.3599998950958252 146 3.3599998950958252 147 3.3599998950958252
		 148 3.3599998950958252 149 3.3599998950958252 150 3.3599998950958252 151 3.3599998950958252
		 152 3.3599998950958252 153 3.3599998950958252 154 3.3599998950958252 155 3.3599998950958252
		 156 3.3599998950958252 157 3.3599998950958252 158 3.3599998950958252 159 3.3599998950958252
		 160 3.3599998950958252 161 3.3599998950958252 162 3.3599998950958252 163 3.3599998950958252
		 164 3.3599998950958252 165 3.3599998950958252 166 3.3599998950958252 167 3.3599998950958252
		 168 3.3599998950958252 169 3.3599998950958252 170 3.3599998950958252 171 3.3599998950958252
		 172 3.3599998950958252 173 3.3599998950958252 174 3.3599998950958252 175 3.3599998950958252;
createNode animCurveTA -n "J_hipCushion_L_rotateX";
	rename -uid "D33A90BC-49D1-720A-3B4B-458BE2E85075";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -22.192359924316406 2 -22.192359924316406
		 3 -22.192359924316406 4 -22.192359924316406 5 -24.102906031988102 6 -31.682307847227367
		 7 -42.351770797752195 8 -49.450230529785152 9 -51.029335021972656 10 -51.029335021972656
		 11 -51.029335021972656 12 -50.841447083317505 13 -47.692661991323753 14 -40.661289450995781
		 15 -36.569602966308594 16 -36.569602966308594 17 -36.569602966308594 18 -36.499344940185544
		 19 -35.464118432765105 20 -32.963940924022474 21 -29.282796942079148 22 -25.33562802930917
		 23 -22.317667519154195 24 -21.654720306396484 25 -21.654720306396484 26 -21.654720306396484
		 27 -21.654720306396484 28 -21.654720306396484 29 -21.654720306396484 30 -21.654720306396484
		 31 -21.654720306396484 32 -21.654720306396484 33 -21.654720306396484 34 -21.654720306396484
		 38 -9.1887531280517578 39 -14.056419628341178 40 -25.474160315458494 41 -38.682670211791958
		 42 -48.089429653803506 43 -43.423730968493217 44 -31.596876373550518 45 -20.316026480746057
		 46 -15.843965354908891 47 -15.770028228759772 48 -21.850823187575038 49 -33.395033370679748
		 50 -50.487255096435547 51 -50.487255096435547 52 -50.487255096435547 53 -50.487255096435547
		 54 -49.550880367836967 55 -44.579038740975619 56 -36.569602966308594 57 -31.892628591608815
		 58 -27.449686030173783 59 -23.421355271607037 60 -21.654720306396484 61 -21.654720306396484
		 62 -21.654720306396484 63 -21.654720306396484 64 -21.654720306396484 65 -21.654720306396484
		 66 -21.654720306396484 67 -21.654720306396484 68 -21.654720306396484 69 -21.654720306396484
		 70 -21.654720306396484 71 -21.654720306396484 72 -21.654720306396484 73 -21.654720306396484
		 74 -21.654720306396484 75 -21.654720306396484 76 -21.654720306396484 80 -9.1887531280517578
		 81 -10.435937393188476 82 -13.210320097605388 83 -16.598566890295732 84 -19.65046912539572
		 85 -21.689928741409656 86 -24.299170188378405 87 -29.362505966872721 88 -36.180506393631411
		 89 -43.108319324292239 90 -47.987887100351294 91 -50.928762092590375 92 -52.042325074007763
		 93 -49.918192314971975 94 -46.14927083392385 95 -42.314531649926863 96 -38.364452964221655
		 97 -32.845937024593439 98 -26.928522081961464 99 -23.376215733798158 100 -29.104072337832179
		 101 -40.420224761661395 102 -50.487255096435547 103 -50.487255096435547 104 -50.487255096435547
		 105 -50.487255096435547 106 -50.487255096435547 107 -49.93102832220044 108 -46.147686977162735
		 109 -38.335964803579131 110 -29.616489229270375 111 -23.190980229102056 112 -21.654720306396484
		 113 -21.654720306396484 114 -21.654720306396484 115 -21.654720306396484 116 -21.654720306396484
		 117 -21.654720306396484 118 -21.654720306396484 119 -21.654720306396484 120 -21.654720306396484
		 121 -21.654720306396484 122 -21.654720306396484 123 -21.654720306396484 127 -22.192359924316406
		 128 -23.190483651638026 129 -25.707801940823085 130 -28.937444516846128 131 -32.193770643152327
		 132 -35.194410592893334 133 -38.172343080360065 134 -41.735950528722221 135 -45.611761449453766
		 136 -48.876228282655987 137 -50.453340969547938 138 -50.487255096435547 139 -50.487255096435547
		 140 -50.487255096435547 141 -50.487255096435547 142 -50.487255096435547 143 -51.309334575108117
		 144 -49.492342769626049 145 -49.542751018615029 146 -53.299707218900025 147 -53.873713889926471
		 148 -51.505231286447874 149 -49.981665919946181 150 -50.546311708314072 151 -46.167469821503417
		 152 -32.869012192924025 153 -21.654720306396484 154 -26.747269138160906 155 -34.157888369848919
		 156 -36.472338898764171 157 -35.635313637347444 158 -33.615561026904061 159 -30.712433449265124
		 160 -27.269058397383947 161 -24.07620398803633 162 -22.004201047112332 163 -21.654720306396484
		 164 -21.654720306396484 165 -21.654720306396484 166 -21.654720306396484 167 -21.654720306396484
		 168 -21.654720306396484 169 -21.654720306396484 170 -21.654720306396484 171 -21.654720306396484
		 172 -21.654720306396484 173 -21.654720306396484 174 -21.654720306396484 175 -21.654720306396484;
createNode animCurveTA -n "J_hipCushion_L_rotateY";
	rename -uid "6C047A3F-4DC3-07F0-3F40-F396FB3EC5D2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.1671082973480225 2 -2.1671082973480225
		 3 -2.1671082973480225 4 -2.1671082973480225 5 -2.0820768918425454 6 -1.841425250146006
		 7 -2.7697178275021557 8 -5.9053675460815427 9 -7.1963853836059579 10 -7.1963853836059579
		 11 -7.1963853836059579 12 -6.9418871341840385 13 -3.7026074606776258 14 -2.6294048054583214
		 15 -2.8085324764251709 16 -2.8085324764251709 17 -2.8085324764251709 18 -2.8104375300407409
		 19 -2.8296715930049525 20 -2.8171333383028809 21 -2.6977080945510439 22 -2.4839482062670859
		 23 -2.2759764279638017 24 -2.2244224548339844 25 -2.2244224548339844 26 -2.2244224548339844
		 27 -2.2244224548339844 28 -2.2244224548339844 29 -2.2244224548339844 30 -2.2244224548339844
		 31 -2.2244224548339844 32 -2.2244224548339844 33 -2.2244224548339844 34 -2.2244224548339844
		 38 -0.92320787906646729 39 -0.84467498125647822 40 -0.6566375913563256 41 -2.5557215142249938
		 42 -6.0364311958948758 43 -12.429772878222293 44 -14.363031744058441 45 -3.3165633376244279
		 46 10.56773378387236 47 11.105264186859102 48 -3.2915688460055437 49 -14.405923119160599
		 50 -7.139798641204834 51 -7.139798641204834 52 -7.139798641204834 53 -7.139798641204834
		 54 -6.3343717249120823 55 -2.9719380262299486 56 -2.8085324764251709 57 -3.0208684247421975
		 58 -2.9095245041490401 59 -2.4976372303737682 60 -2.2244224548339844 61 -2.2244224548339844
		 62 -2.2244224548339844 63 -2.2244224548339844 64 -2.2244224548339844 65 -2.2244224548339844
		 66 -2.2244224548339844 67 -2.2244224548339844 68 -2.2244224548339844 69 -2.2244224548339844
		 70 -2.2244224548339844 71 -2.2244224548339844 72 -2.2244224548339844 73 -2.2244224548339844
		 74 -2.2244224548339844 75 -2.2244224548339844 76 -2.2244224548339844 80 -0.92320787906646729
		 81 -1.0491611337613087 82 -1.3175739340448662 83 -1.6306865653828553 84 -1.9047983463747156
		 85 -2.1115948166323144 86 -2.1390350632752679 87 -1.9198763780505614 88 -1.8411125453788606
		 89 -2.9364282195679485 90 -5.9744581007460154 91 -7.1608740854263475 92 -4.7159260127828624
		 93 -2.8433162771865006 94 -2.1744166297742278 95 -2.2349972006739427 96 -2.5587783206238943
		 97 -2.68612839964032 98 -2.4776653952142422 99 -2.2567061721667323 100 -2.0757568581428099
		 101 -3.2470859309049351 102 -7.139798641204834 103 -7.139798641204834 104 -7.139798641204834
		 105 -7.139798641204834 106 -7.139798641204834 107 -6.6418521826164376 108 -4.2021959834543257
		 109 -2.2105552199470919 110 -1.9307896737188712 111 -2.158206789550833 112 -2.2244224548339844
		 113 -2.2244224548339844 114 -2.2244224548339844 115 -2.2244224548339844 116 -2.2244224548339844
		 117 -2.2244224548339844 118 -2.2244224548339844 119 -2.2244224548339844 120 -2.2244224548339844
		 121 -2.2244224548339844 122 -2.2244224548339844 123 -2.2244224548339844 127 -2.1671082973480225
		 128 -2.2986227428925274 129 -2.573483291906463 130 -2.8101918141082645 131 -2.898166112761007
		 132 -2.8276793876377506 133 -2.6717050848009229 134 -2.597676465216137 135 -2.9305345040258675
		 136 -4.0635585265329901 137 -6.0469883589750575 138 -7.139798641204834 139 -7.139798641204834
		 140 -7.139798641204834 141 -7.139798641204834 142 -7.139798641204834 143 -9.6381352630683441
		 144 -17.639127549336866 145 -23.423938606443869 146 -24.791278011893745 147 -24.923378717857155
		 148 -24.117496650900158 149 -20.585382744891209 150 -13.262302463668224 151 -5.667177362230019
		 152 -1.8859864754817712 153 -2.2244224548339844 154 -2.5538774152221668 155 -2.8231834518078234
		 156 -2.8112783342623189 157 -2.8290803190072378 158 -2.8273299302469912 159 -2.7568337409345278
		 160 -2.59896594627374 161 -2.4020762666740585 162 -2.2518657495261856 163 -2.2244224548339844
		 164 -2.2244224548339844 165 -2.2244224548339844 166 -2.2244224548339844 167 -2.2244224548339844
		 168 -2.2244224548339844 169 -2.2244224548339844 170 -2.2244224548339844 171 -2.2244224548339844
		 172 -2.2244224548339844 173 -2.2244224548339844 174 -2.2244224548339844 175 -2.2244224548339844;
createNode animCurveTA -n "J_hipCushion_L_rotateZ";
	rename -uid "D958FF09-4C53-5EC2-E0F7-BBAC75B408A3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.2186884880065918 2 4.2186884880065918
		 3 4.2186884880065918 4 4.2186884880065918 5 4.3404948018043221 6 3.9917105841210909
		 7 1.2237463504396342 8 -2.0133228836059565 9 -2.8217403888702393 10 -2.8217403888702393
		 11 -2.8217403888702393 12 -2.4417530341866116 13 2.5992551963116401 14 5.8392629144191739
		 15 6.2253990173339844 16 6.2253990173339844 17 6.2253990173339844 18 6.2091796092987055
		 19 5.9814991733115548 20 5.5148263140503238 21 4.9877204660193453 22 4.5499881811148057
		 23 4.2498245198710443 24 4.1839056015014648 25 4.1839056015014648 26 4.1839056015014648
		 27 4.1839056015014648 28 4.1839056015014648 29 4.1839056015014648 30 4.1839056015014648
		 31 4.1839056015014648 32 4.1839056015014648 33 4.1839056015014648 34 4.1839056015014648
		 38 3.846066951751709 39 3.9289239313294293 40 2.1471526082036356 41 -1.9338027429580624
		 42 -3.1644882952769602 43 -9.0852108555323312 44 -17.221510495434003 45 -20.716121523383539
		 46 -16.467057984249927 47 -15.864778747558608 48 -19.566103759590458 49 -16.100090008677263
		 50 -2.9168105125427246 51 -2.9168105125427246 52 -2.9168105125427246 53 -2.9168105125427246
		 54 -1.5162959060701104 55 4.5231923346689547 56 6.2253990173339844 57 5.6642236892284963
		 58 4.9476405433489328 59 4.3831109951466942 60 4.1839056015014648 61 4.1839056015014648
		 62 4.1839056015014648 63 4.1839056015014648 64 4.1839056015014648 65 4.1839056015014648
		 66 4.1839056015014648 67 4.1839056015014648 68 4.1839056015014648 69 4.1839056015014648
		 70 4.1839056015014648 71 4.1839056015014648 72 4.1839056015014648 73 4.1839056015014648
		 74 4.1839056015014648 75 4.1839056015014648 76 4.1839056015014648 80 3.846066951751709
		 81 3.8370784468164247 82 3.8347220673199214 83 3.8940318436786847 84 4.0315047136481317
		 85 4.1770487495297877 86 4.4087108741074275 87 4.4592042915841343 88 3.3238366565611859
		 89 0.27528884884160115 90 -3.4141837520527223 91 -2.8565584774017174 92 2.0687361212073996
		 93 5.7528861502603172 94 7.2694536950460442 95 7.3992576087109017 96 6.696527956187948
		 97 5.6224738672375842 98 4.7815276750125477 99 4.3506504178253946 100 3.6123655590776531
		 101 1.4700546951996682 102 -2.9168105125427246 103 -2.9168105125427246 104 -2.9168105125427246
		 105 -2.9168105125427246 106 -2.9168105125427246 107 -2.6253128444285108 108 -0.70555784754512163
		 109 2.3599775849993723 110 4.1435369052789675 111 4.3105151955560368 112 4.1839056015014648
		 113 4.1839056015014648 114 4.1839056015014648 115 4.1839056015014648 116 4.1839056015014648
		 117 4.1839056015014648 118 4.1839056015014648 119 4.1839056015014648 120 4.1839056015014648
		 121 4.1839056015014648 122 4.1839056015014648 123 4.1839056015014648 127 4.2186884880065918
		 128 4.3233093010673711 129 4.6193796363434414 130 5.0735602123984691 131 5.6020285000486805
		 132 6.0628208451607595 133 6.2556103455878436 134 5.9059524943033868 135 4.5998342103708847
		 136 2.0363204333867362 137 -1.3333252830780467 138 -2.9168105125427246 139 -2.9168105125427246
		 140 -2.9168105125427246 141 -2.9168105125427246 142 -2.9168105125427246 143 -4.4698897370440651
		 144 -7.533066931103364 145 -5.5387628571774057 146 -2.3608877253425873 147 -1.8694403810618643
		 148 -3.9254805814940172 149 -6.3639049449678833 150 -5.7185285939135779 151 -1.1356378845557444
		 152 3.6147039821267524 153 4.1839056015014648 154 4.71412659453493 155 5.7385705391784878
		 156 6.2028117090408896 157 6.0157494462586572 158 5.6259013885480629 159 5.1712104011403097
		 160 4.7524137414941201 161 4.4233766493839877 162 4.218732137509754 163 4.1839056015014648
		 164 4.1839056015014648 165 4.1839056015014648 166 4.1839056015014648 167 4.1839056015014648
		 168 4.1839056015014648 169 4.1839056015014648 170 4.1839056015014648 171 4.1839056015014648
		 172 4.1839056015014648 173 4.1839056015014648 174 4.1839056015014648 175 4.1839056015014648;
createNode animCurveTA -n "J_hipCushion_R_rotateX";
	rename -uid "386BC08D-4B59-E953-48D4-5CB4DBC88A41";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -9.1887531280517578 2 -7.3029437174115861
		 3 -3.0175698006468816 4 0.17319645896290117 5 -0.8946984850461932 6 -4.8028434644958784
		 7 -10.212531959650466 8 -17.911938354492186 9 -30.966414426895234 10 -54.098579554165269
		 11 -78.991975352066731 12 -78.186654985233233 13 -67.995887342248665 14 -51.237839892912902
		 15 -41.898632049560547 16 -45.226313180013584 17 -50.049816153779325 18 -50.079034820556629
		 19 -46.70147895173637 20 -41.739480006245529 21 -34.654524802603689 22 -27.775064087585537
		 23 -22.762206654159392 24 -21.654720306396484 25 -21.654720306396484 26 -21.654720306396484
		 27 -21.654720306396484 28 -21.654720306396484 29 -21.654720306396484 30 -21.654720306396484
		 31 -21.654720306396484 32 -21.654720306396484 33 -21.654720306396484 34 -21.654720306396484
		 38 -9.1887531280517578 39 -12.948850035427377 40 -21.107125986936158 41 -28.907799148559558
		 42 -34.454875815073642 43 -40.624507878243499 44 -49.88000511744233 45 -59.805562156210172
		 46 -62.157067409385611 47 -53.867649993896471 48 -48.816201688678902 49 -44.708366022148908
		 50 -50.482225843111664 51 -48.51544447438571 52 -45.597043008454008 53 -42.99502204895019
		 54 -41.898632049560547 55 -41.898632049560547 56 -41.898632049560547 57 -41.356182778218972
		 58 -40.039741285512243 59 -38.243799311920093 60 -36.331239469563876 61 -33.969971018032155
		 62 -30.839271521386646 63 -27.263698231628972 64 -23.987029507585955 65 -22.033276341375039
		 66 -21.654720306396484 67 -21.654720306396484 68 -21.654720306396484 69 -21.654720306396484
		 70 -21.654720306396484 71 -21.654720306396484 72 -21.654720306396484 73 -21.654720306396484
		 74 -21.654720306396484 75 -21.654720306396484 76 -21.654720306396484 80 -9.1887531280517578
		 81 -12.878629505935981 82 -20.194332201140266 83 -26.81462282142277 84 -29.777199327803789
		 85 -31.22774691166196 86 -35.772628852455156 87 -43.300204382676043 88 -52.234983474152578
		 89 -60.656574156975203 90 -64.427449132355022 91 -55.418384094238114 92 -63.876160430079644
		 93 -52.757644973969327 94 -39.890908408630779 95 -31.620449249160529 96 -31.30185692920978
		 97 -34.015863391399343 98 -36.020063430971021 99 -36.879092161840333 100 -36.980484424216399
		 101 -36.770909278032725 102 -36.569602966308594 103 -38.470112326394997 104 -42.711399644871307
		 105 -47.684537214785223 106 -51.069574149978401 107 -47.54046311943415 108 -39.296117854517455
		 109 -30.479062636083793 110 -18.834393894682101 111 -10.581292798886119 112 -8.6510791778564453
		 113 -8.6510791778564453 114 -8.6510791778564453 115 -8.6510791778564453 116 -8.6510791778564453
		 117 -8.6510791778564453 118 -8.6510791778564453 119 -8.6510791778564453 120 -8.6510791778564453
		 121 -8.6510791778564453 122 -8.6510791778564453 123 -8.6510791778564453 127 -9.1887531280517578
		 128 -12.339887267896087 129 -19.937705526433021 130 -28.732513075118195 131 -35.594972818776832
		 132 -39.927344363053621 133 -44.128402071177561 134 -49.960700269011397 135 -56.741294325050013
		 136 -62.852175414085394 137 -65.095128955208608 138 -53.99429456751686 139 -50.829103388105125
		 140 -45.969420623779328 141 -48.392275765493586 142 -50.446455416225241 143 -49.372431289127903
		 144 -47.717480914109423 145 -45.497722364347794 146 -43.143457623014633 147 -41.099827025176729
		 148 -39.35616554896685 149 -37.882693134307843 150 -36.92049871071017 151 -37.155897777751989
		 152 -39.177560031731922 153 -41.898632049560547 154 -46.947029230481029 155 -50.999449359374786
		 156 -49.77668482686709 157 -46.848089488483602 158 -42.936453447588455 159 -37.257565044221472
		 160 -31.02304000395501 161 -25.659552536193203 162 -22.237546287474977 163 -21.654720306396484
		 164 -21.654720306396484 165 -21.654720306396484 166 -21.654720306396484 167 -21.654720306396484
		 168 -21.654720306396484 169 -21.654720306396484 170 -21.654720306396484 171 -21.654720306396484
		 172 -21.654720306396484 173 -21.654720306396484 174 -21.654720306396484 175 -21.654720306396484;
createNode animCurveTA -n "J_hipCushion_R_rotateY";
	rename -uid "6A5280C2-4846-6492-F635-779E6107FE5C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.92320787906646729 2 -4.3448411423949169
		 3 -12.955382266375484 4 -17.551773601875823 5 -17.855409029004527 6 -16.471752291832651
		 7 -14.468053049002378 8 -12.432553176879885 9 -9.6951925330068782 10 -13.927339538756673
		 11 -29.611436952032197 12 -27.466142255520342 13 -19.570011588726747 14 -3.2473155154537254
		 15 2.3255107402801514 16 2.4768526534809139 17 4.1018784046392085 18 7.187251190185548
		 19 6.0339992546281032 20 2.8791181323686419 21 1.6631348244953319 22 1.8106815510191985
		 23 2.1478423191373848 24 2.2244224548339844 25 2.2244224548339844 26 2.2244224548339844
		 27 2.2244224548339844 28 2.2244224548339844 29 2.2244224548339844 30 2.2244224548339844
		 31 2.2244224548339844 32 2.2244224548339844 33 2.2244224548339844 34 2.2244224548339844
		 38 0.92320787906646729 39 1.4871741072541593 40 2.4530486373917602 41 2.997426724433899
		 42 2.897363773941994 43 2.6623633045410222 44 3.4004527951203238 45 7.4661191187488978
		 46 16.637737013271078 47 25.040979690551758 48 23.470058266143411 49 18.589867900050411
		 50 7.130236473855506 51 3.851872685450985 52 2.6132935964152955 53 2.3303629779815678
		 54 2.3255107402801514 55 2.3255107402801514 56 2.3255107402801514 57 2.3898940343773694
		 58 2.533842456942919 59 2.6993787551473596 60 2.8151867805119277 61 2.8516301283568755
		 62 2.7991596409698731 63 2.6303676609147573 64 2.4146583477027579 65 2.2574979327664688
		 66 2.2244224548339844 67 2.2244224548339844 68 2.2244224548339844 69 2.2244224548339844
		 70 2.2244224548339844 71 2.2244224548339844 72 2.2244224548339844 73 2.2244224548339844
		 74 2.2244224548339844 75 2.2244224548339844 76 2.2244224548339844 80 0.92320787906646729
		 81 0.041928571295676835 82 -1.3207633952595781 83 -2.682640904307136 84 -4.0685041902817387
		 85 -4.9382303303230746 86 -4.9617209294377469 87 -3.9685641794463913 88 -1.3658063138263428
		 89 4.0196442735001101 90 13.127720993473018 91 24.738130325317581 92 8.723889302092827
		 93 -1.0668024642536478 94 -4.4741884640965885 95 -5.1018180194419998 96 -4.1384089720119697
		 97 -1.9441545089483596 98 0.61209540989826805 99 2.1914242825333381 100 2.7442070437818775
		 101 2.7770674146673313 102 2.8085324764251709 103 2.6798404243787108 104 2.5841965097231556
		 105 3.0935534352623719 106 4.963850014751463 107 8.1020484335999328 108 5.8549677303847858
		 109 0.35534261333427669 110 0.30183653757177792 111 0.8956218430403684 112 0.97706681489944458
		 113 0.97706681489944458 114 0.97706681489944458 115 0.97706681489944458 116 0.97706681489944458
		 117 0.97706681489944458 118 0.97706681489944458 119 0.97706681489944458 120 0.97706681489944458
		 121 0.97706681489944458 122 0.97706681489944458 123 0.97706681489944458 127 0.92320787906646729
		 128 1.3143692502239506 129 2.0745756251523075 130 2.7659841783142021 131 2.8918301331691829
		 132 2.5021977640907402 133 2.1881647753811815 134 2.3583994246891553 135 3.6927505559957665
		 136 7.1581874768393359 137 13.711734077699244 138 25.096322394342653 139 24.587571278640212
		 140 22.298803054809589 141 14.767547112953133 142 7.3710202112275187 143 4.4651287734253051
		 144 3.041188963317345 145 2.4269398094377128 146 2.2937482894251549 147 2.3984029494688213
		 148 2.5650732226900912 149 2.7051914316093453 150 2.7840480082144548 151 2.7619165338668088
		 152 2.5920945772287398 153 2.3255107402801514 154 2.5585426149412753 155 4.5994018450148193
		 156 7.3161948669313617 157 6.4250517738759427 158 3.4451753769000044 159 1.7952450849432662
		 160 1.6367904076481952 161 1.9386987404821785 162 2.1833212222643459 163 2.2244224548339844
		 164 2.2244224548339844 165 2.2244224548339844 166 2.2244224548339844 167 2.2244224548339844
		 168 2.2244224548339844 169 2.2244224548339844 170 2.2244224548339844 171 2.2244224548339844
		 172 2.2244224548339844 173 2.2244224548339844 174 2.2244224548339844 175 2.2244224548339844;
createNode animCurveTA -n "J_hipCushion_R_rotateZ";
	rename -uid "C4C2AA78-4330-5277-B68A-C999A86228F5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.846066951751709 2 -5.4482901737965701
		 3 -9.3851142529322171 4 -13.76305146882161 5 -17.913406587688694 6 -23.061309577311789
		 7 -28.877176815853637 8 -33.126569122314457 9 -32.622416130283256 10 -32.528653067536901
		 11 -6.3447021846564509 12 4.2382223849454776 13 -2.7910771622657706 14 -8.5778088384477478
		 15 -7.3746132850646973 16 -6.6743061828011179 17 -2.9411410958973643 18 3.2997746706008972
		 19 4.4086884472710741 20 0.92993777932855048 21 -2.6636871377539877 22 -4.1781642759932947
		 23 -4.2774023419740246 24 -4.1839056015014648 25 -4.1839056015014648 26 -4.1839056015014648
		 27 -4.1839056015014648 28 -4.1839056015014648 29 -4.1839056015014648 30 -4.1839056015014648
		 31 -4.1839056015014648 32 -4.1839056015014648 33 -4.1839056015014648 34 -4.1839056015014648
		 38 -3.846066951751709 39 -3.8200389518324211 40 -4.0391045207129874 41 -4.9620153713226287
		 42 -5.9329949670632667 43 -6.1350054121246558 44 -4.8049751144225912 45 -2.0795505612431624
		 46 -0.4772327066797768 47 1.9239037227630689 48 6.0805677891817558 49 10.0795682608096
		 50 2.9016505533343082 51 -2.4804395301956275 52 -5.9483542015811919 53 -7.174621572494507
		 54 -7.3746132850646973 55 -7.3746132850646973 56 -7.3746132850646973 57 -7.2534549014365579
		 58 -6.9641958631666325 59 -6.5803141712777471 60 -6.1758387704828142 61 -5.7107840826900631
		 62 -5.1999524380179487 63 -4.7557774869720557 64 -4.4119898425954958 65 -4.2207260837968512
		 66 -4.1839056015014648 67 -4.1839056015014648 68 -4.1839056015014648 69 -4.1839056015014648
		 70 -4.1839056015014648 71 -4.1839056015014648 72 -4.1839056015014648 73 -4.1839056015014648
		 74 -4.1839056015014648 75 -4.1839056015014648 76 -4.1839056015014648 80 -3.846066951751709
		 81 -5.4933681057715917 82 -8.8766233340757221 83 -12.943639007363263 84 -15.726110906302923
		 85 -17.178460782152449 86 -18.866058799294446 87 -19.635742019296512 88 -17.697147078116689
		 89 -12.359262855203831 90 -4.8070416684737314 91 0.78245517110833473 92 -7.7803301384234222
		 93 -16.977366394996572 94 -19.362435229222054 95 -17.451641650502356 96 -15.423613735868468
		 97 -12.550436536788986 98 -9.1062742297284593 99 -6.9866501724318422 100 -6.2628442023420812
		 101 -6.24380671395331 102 -6.2253990173339844 103 -6.2155970789818511 104 -5.7991737230456364
		 105 -4.328011419885005 106 -0.9939253678153519 107 5.8460897375810532 108 9.9204827621007343
		 109 1.862290813718698 110 -3.1151044562605037 111 -3.9548274072644882 112 -3.8312618732452388
		 113 -3.8312618732452388 114 -3.8312618732452388 115 -3.8312618732452388 116 -3.8312618732452388
		 117 -3.8312618732452388 118 -3.8312618732452388 119 -3.8312618732452388 120 -3.8312618732452388
		 121 -3.8312618732452388 122 -3.8312618732452388 123 -3.8312618732452388 127 -3.846066951751709
		 128 -3.8608621162516727 129 -3.880715357724096 130 -4.4572364269734299 131 -5.8519714877745219
		 132 -7.0008684988909806 133 -7.4278903182560487 134 -7.1369124824108736 135 -5.9972529076885275
		 136 -4.2565052042348048 137 -2.2130150204593093 138 1.6892115272709354 139 4.2186454726116898
		 140 8.2571653366088622 141 8.0934829819099114 142 3.1032938596132071 143 -1.2615153710969891
		 144 -4.789789556139989 145 -6.6851932991885059 146 -7.3147557968582433 147 -7.2538746737845914
		 148 -6.9289109376924385 149 -6.5709768416230725 150 -6.3195063632763144 151 -6.3666597696125082
		 152 -6.8331250062933577 153 -7.3746132850646973 154 -6.4971609641220631 155 -2.1125882300164971
		 156 3.6885278303574767 157 4.9640731358428791 158 1.9543066379211342 159 -1.5705806649397509
		 160 -3.6887728091212635 161 -4.3195594530385364 162 -4.237785385251855 163 -4.1839056015014648
		 164 -4.1839056015014648 165 -4.1839056015014648 166 -4.1839056015014648 167 -4.1839056015014648
		 168 -4.1839056015014648 169 -4.1839056015014648 170 -4.1839056015014648 171 -4.1839056015014648
		 172 -4.1839056015014648 173 -4.1839056015014648 174 -4.1839056015014648 175 -4.1839056015014648;
createNode animCurveTA -n "J_hip_L_rotateX";
	rename -uid "416A69C7-4EDD-918D-4420-34B46644B3EF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -44.500617980957031 2 -44.500617980957031
		 3 -44.500617980957031 4 -44.500617980957031 5 -48.306671044625389 6 -63.421399313041128
		 7 -84.846416661145724 8 -99.509684265136713 9 -102.95810699462891 10 -102.95810699462891
		 11 -102.95810699462891 12 -102.53316370372386 13 -95.613638428824302 14 -81.373594269032381
		 15 -73.228675842285156 16 -73.228675842285156 17 -73.228675842285156 18 -73.08942134094238
		 19 -71.035419169970922 20 -66.060289909325476 21 -58.710366043205973 22 -50.810216892133774
		 23 -44.761956561990345 24 -43.432537078857422 25 -43.432537078857422 26 -43.432537078857422
		 27 -43.432537078857422 28 -43.432537078857422 29 -43.432537078857422 30 -43.432537078857422
		 31 -43.432537078857422 32 -43.432537078857422 33 -43.432537078857422 34 -43.432537078857422
		 38 -18.420269012451172 39 -28.138952148671045 40 -50.948684144526162 41 -77.462538146972577
		 42 -96.757781478881839 43 -88.157081754554781 44 -62.05761982762084 45 -38.551009709987426
		 46 -34.592024435953213 47 -34.639181976318355 48 -42.219532373983014 49 -66.572365933574005
		 50 -101.84571838378906 51 -101.84571838378906 52 -101.84571838378906 53 -101.84571838378906
		 54 -99.825562972814822 55 -89.267811232158323 56 -73.228675842285156 57 -63.948331493903126
		 58 -55.078990723843447 59 -46.989915953704305 60 -43.432537078857422 61 -43.432537078857422
		 62 -43.432537078857422 63 -43.432537078857422 64 -43.432537078857422 65 -43.432537078857422
		 66 -43.432537078857422 67 -43.432537078857422 68 -43.432537078857422 69 -43.432537078857422
		 70 -43.432537078857422 71 -43.432537078857422 72 -43.432537078857422 73 -43.432537078857422
		 74 -43.432537078857422 75 -43.432537078857422 76 -43.432537078857422 80 -18.420269012451172
		 81 -20.920948432221707 82 -26.483701928144406 83 -33.277817934602425 84 -39.398446063881813
		 85 -43.491706185491701 86 -48.704215596280306 87 -58.790615200769608 88 -72.413597302425714
		 89 -86.359936744417354 90 -96.524785789606923 91 -102.74514093017588 92 -104.46694943299271
		 93 -99.853202577383541 94 -92.195914447512223 95 -84.553995554943413 96 -76.756070287938243
		 97 -65.805121501922784 98 -53.98637947055763 99 -46.873763006273528 100 -58.300437512758641
		 101 -81.104567786742592 102 -101.84571838378906 103 -101.84571838378906 104 -101.84571838378906
		 105 -101.84571838378906 106 -101.84571838378906 107 -100.61411847412356 108 -92.597873575346981
		 109 -76.757783861121808 110 -59.302905900273963 111 -46.493900929040699 112 -43.432537078857422
		 113 -43.432537078857422 114 -43.432537078857422 115 -43.432537078857422 116 -43.432537078857422
		 117 -43.432537078857422 118 -43.432537078857422 119 -43.432537078857422 120 -43.432537078857422
		 121 -43.432537078857422 122 -43.432537078857422 123 -43.432537078857422 127 -44.500617980957031
		 128 -46.507406355468589 129 -51.56333361252311 130 -58.034735703719747 131 -64.533805616900992
		 132 -70.495511975632198 133 -76.403892201631251 134 -83.509611955707541 135 -91.319390940072537
		 136 -98.037306597028447 137 -101.55070818735628 138 -101.84571838378906 139 -101.84571838378906
		 140 -101.84571838378906 141 -101.84571838378906 142 -101.84571838378906 143 -104.34870866503034
		 144 -105.04294325010468 145 -110.57145240783699 146 -120.07822252186953 147 -121.38029132037263
		 148 -115.57089597367266 149 -108.83955890931882 150 -104.78510515704443 151 -92.979020847992103
		 152 -65.800451995794504 153 -43.432537078857422 154 -53.634293801456664 155 -68.436157959983433
		 156 -73.035920927991668 157 -71.375716162658861 158 -67.35867363688412 159 -61.567895135303793
		 160 -54.681966790828632 161 -48.286966644695823 162 -44.133389849377309 163 -43.432537078857422
		 164 -43.432537078857422 165 -43.432537078857422 166 -43.432537078857422 167 -43.432537078857422
		 168 -43.432537078857422 169 -43.432537078857422 170 -43.432537078857422 171 -43.432537078857422
		 172 -43.432537078857422 173 -43.432537078857422 174 -43.432537078857422 175 -43.432537078857422;
createNode animCurveTA -n "J_hip_L_rotateY";
	rename -uid "706D647C-4620-F3CD-A655-238ECB5D53EE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.5749444961547856 2 -2.5749444961547856
		 3 -2.5749444961547856 4 -2.5749444961547856 5 -2.2032701620904058 6 -1.3202539608201811
		 7 -3.9908398912173926 8 -11.247863075256346 9 -13.884840965270996 10 -13.884840965270996
		 11 -13.884840965270996 12 -13.190815718813827 13 -4.2862027857686833 14 -0.81693904236567194
		 15 -1.3467353582382202 16 -1.3467353582382202 17 -1.3467353582382202 18 -1.3679114799499514
		 19 -1.6545394643907037 20 -2.1691024358269515 21 -2.600400769761833 22 -2.7724163070363654
		 23 -2.761731637172959 24 -2.7424511909484863 25 -2.7424511909484863 26 -2.7424511909484863
		 27 -2.7424511909484863 28 -2.7424511909484863 29 -2.7424511909484863 30 -2.7424511909484863
		 31 -2.7424511909484863 32 -2.7424511909484863 33 -2.7424511909484863 34 -2.7424511909484863
		 38 -1.2187162637710571 39 -0.71701625756627352 40 -0.38684285886428249 41 -5.720091924667333
		 42 -12.369052832126615 43 -27.424774839355361 44 -35.252326586126472 45 -13.315973134773829
		 46 15.757438931885639 47 16.99006425857538 48 -13.32955411542552 49 -34.916366725070155
		 50 -13.903370857238771 51 -13.903370857238771 52 -13.903370857238771 53 -13.903370857238771
		 54 -11.592812417777981 55 -1.9311544976654176 56 -1.3467353582382202 57 -2.5769439250630222
		 58 -3.1920238475085934 59 -3.0363982068671267 60 -2.7424511909484863 61 -2.7424511909484863
		 62 -2.7424511909484863 63 -2.7424511909484863 64 -2.7424511909484863 65 -2.7424511909484863
		 66 -2.7424511909484863 67 -2.7424511909484863 68 -2.7424511909484863 69 -2.7424511909484863
		 70 -2.7424511909484863 71 -2.7424511909484863 72 -2.7424511909484863 73 -2.7424511909484863
		 74 -2.7424511909484863 75 -2.7424511909484863 76 -2.7424511909484863 80 -1.2187162637710571
		 81 -1.3839562184080789 82 -1.7207273644652394 83 -2.0754465712670833 84 -2.3360545004407558
		 85 -2.5236464791399271 86 -2.2667646708307898 87 -1.4062512319498284 88 -1.3859105396845559
		 89 -4.9111389331799051 90 -12.495798783763073 91 -13.858836462020889 92 -5.9704083469140254
		 93 -0.26999965121252623 94 1.5603643540122842 95 1.0951445270091633 96 -0.40269570099615093
		 97 -1.8777001267559603 98 -2.4961409108806003 99 -2.5901956100454742 100 -2.2080620282266299
		 101 -4.7771277557356591 102 -13.903370857238771 103 -13.903370857238771 104 -13.903370857238771
		 105 -13.903370857238771 106 -13.903370857238771 107 -12.899775052805438 108 -7.611620711948289
		 109 -2.501435074786805 110 -1.5729415520149845 111 -2.4388809812717644 112 -2.7424511909484863
		 113 -2.7424511909484863 114 -2.7424511909484863 115 -2.7424511909484863 116 -2.7424511909484863
		 117 -2.7424511909484863 118 -2.7424511909484863 119 -2.7424511909484863 120 -2.7424511909484863
		 121 -2.7424511909484863 122 -2.7424511909484863 123 -2.7424511909484863 127 -2.5749444961547856
		 128 -2.7031217115302466 129 -2.8804657647787106 130 -2.8038517035706088 131 -2.3541381604532656
		 132 -1.6342800446969763 133 -0.90124072171696978 134 -0.60690554290563847 135 -1.6971218468230509
		 136 -5.1963378022142805 137 -10.904494749818509 138 -13.903370857238771 139 -13.903370857238771
		 140 -13.903370857238771 141 -13.903370857238771 142 -13.903370857238771 143 -19.072992377553685
		 144 -34.328616106495559 145 -41.329906433617971 146 -39.412645301225226 147 -38.965932081488525
		 148 -40.392866448061817 149 -37.740788747943057 150 -25.828366268166242 151 -10.414176537394304
		 152 -1.529433986036244 153 -2.7424511909484863 154 -2.6890695822516721 155 -1.9223499626517322
		 156 -1.3763576838496803 157 -1.6146707740191915 158 -2.0567445200957399 159 -2.4759856192078287
		 160 -2.7225691607391735 161 -2.7827059419468352 162 -2.7533504108182423 163 -2.7424511909484863
		 164 -2.7424511909484863 165 -2.7424511909484863 166 -2.7424511909484863 167 -2.7424511909484863
		 168 -2.7424511909484863 169 -2.7424511909484863 170 -2.7424511909484863 171 -2.7424511909484863
		 172 -2.7424511909484863 173 -2.7424511909484863 174 -2.7424511909484863 175 -2.7424511909484863;
createNode animCurveTA -n "J_hip_L_rotateZ";
	rename -uid "E168C571-4063-FA80-B4F2-A6916EEAD413";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 8.9470338821411133 2 8.9470338821411133
		 3 8.9470338821411133 4 8.9470338821411133 5 9.1504685354054409 6 8.3523797865424836
		 7 4.0394851749740095 8 1.2553009090423586 9 1.1166452169418335 10 1.1166452169418335
		 11 1.1166452169418335 12 1.5271208560056171 13 7.1403915421026039 14 11.980737074404345
		 15 12.898970603942871 16 12.898970603942871 17 12.898970603942871 18 12.872599542617797
		 19 12.495525599496705 20 11.675926587215086 21 10.660436811689211 22 9.7292422668824408
		 23 9.0498255106056629 24 8.8974885940551758 25 8.8974885940551758 26 8.8974885940551758
		 27 8.8974885940551758 28 8.8974885940551758 29 8.8974885940551758 30 8.8974885940551758
		 31 8.8974885940551758 32 8.8974885940551758 33 8.8974885940551758 34 8.8974885940551758
		 38 7.7908625602722168 39 7.9442331530796437 40 4.4277594527683135 41 -1.7230948662757872
		 42 -0.70504614082972461 43 -7.8421326012055941 44 -25.180235104108338 45 -39.327608577806181
		 46 -35.792787487716083 47 -34.894303131103534 48 -36.711389294896811 49 -21.936503579674913
		 50 0.84952127933502197 51 0.84952127933502197 52 0.84952127933502197 53 0.84952127933502197
		 54 2.5175235775105334 55 9.8494372331852436 56 12.898970603942871 57 12.068593061973441
		 58 10.68312006533551 59 9.4037567190613078 60 8.8974885940551758 61 8.8974885940551758
		 62 8.8974885940551758 63 8.8974885940551758 64 8.8974885940551758 65 8.8974885940551758
		 66 8.8974885940551758 67 8.8974885940551758 68 8.8974885940551758 69 8.8974885940551758
		 70 8.8974885940551758 71 8.8974885940551758 72 8.8974885940551758 73 8.8974885940551758
		 74 8.8974885940551758 75 8.8974885940551758 76 8.8974885940551758 80 7.7908625602722168
		 81 7.8018172084068755 82 7.8722329218472753 83 8.0958044704997665 84 8.472428109319436
		 85 8.8425272057530826 86 9.3071092770002473 87 9.2792918398185584 88 7.1050970804946303
		 89 2.5335860360605751 90 -1.168849904273235 91 1.0182942929268339 92 7.0852984507482342
		 93 11.63456253014448 94 13.872794830691229 95 14.372178202312812 96 13.532777833600457
		 97 11.795091163516071 98 10.160438611405242 99 9.2425355284396442 100 7.7764807775719351
		 101 5.0433646261767358 102 0.84952127933502197 103 0.84952127933502197 104 0.84952127933502197
		 105 0.84952127933502197 106 0.84952127933502197 107 0.86679712095483963 108 1.8841841742212126
		 109 5.6112389145091077 110 8.702196149251904 111 9.1251687216393833 112 8.8974885940551758
		 113 8.8974885940551758 114 8.8974885940551758 115 8.8974885940551758 116 8.8974885940551758
		 117 8.8974885940551758 118 8.8974885940551758 119 8.8974885940551758 120 8.8974885940551758
		 121 8.8974885940551758 122 8.8974885940551758 123 8.8974885940551758 127 8.9470338821411133
		 128 9.2066049831886652 129 9.9028068669126146 130 10.8775186493263 131 11.887903039374718
		 132 12.644981603614324 133 12.821345363001839 134 12.045241660085669 135 9.9286849598726583
		 136 6.4673613476242364 137 2.5501083004026217 138 0.84952127933502197 139 0.84952127933502197
		 140 0.84952127933502197 141 0.84952127933502197 142 0.84952127933502197 143 0.58994626416053131
		 144 3.0700177433096765 145 13.429731063135687 146 21.58599560933213 147 22.661682863751246
		 148 17.656478828301221 149 8.7646276640157605 150 1.9844100956711317 151 2.6746446218419968
		 152 7.6603995246753378 153 8.8974885940551758 154 10.0711703426862 155 12.069185639285712
		 156 12.8623314292589 157 12.554354960583504 158 11.877334300458433 159 11.028261464874769
		 160 10.171388483075875 161 9.4461117243766779 162 8.9780620570880192 163 8.8974885940551758
		 164 8.8974885940551758 165 8.8974885940551758 166 8.8974885940551758 167 8.8974885940551758
		 168 8.8974885940551758 169 8.8974885940551758 170 8.8974885940551758 171 8.8974885940551758
		 172 8.8974885940551758 173 8.8974885940551758 174 8.8974885940551758 175 8.8974885940551758;
createNode animCurveTA -n "J_hip_R_rotateX";
	rename -uid "EDAC22C6-40B7-FEB1-D791-D180B1A11B03";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -18.420269012451172 2 -14.189179455348421
		 3 -3.7921555738120691 4 5.387104954445646 5 4.7260037092057638 6 -2.2420421353727562
		 7 -12.20892152464957 8 -27.0444312133789 9 -54.745125865193465 10 -108.52878121349757
		 11 -178.83978850419825 12 -169.46227094755369 13 -145.01183874416355 14 -102.41584680779128
		 15 -83.736923217773438 16 -90.417800771927347 17 -100.37295927281284 18 -101.01473664855955
		 19 -93.896063515546359 20 -83.593263456409474 21 -69.355780088191139 22 -55.614526135079728
		 23 -45.636740804529531 24 -43.432537078857422 25 -43.432537078857422 26 -43.432537078857422
		 27 -43.432537078857422 28 -43.432537078857422 29 -43.432537078857422 30 -43.432537078857422
		 31 -43.432537078857422 32 -43.432537078857422 33 -43.432537078857422 34 -43.432537078857422
		 38 -18.420269012451172 39 -25.974654384095647 40 -42.36055140176763 41 -57.997504806518528
		 42 -69.033344670613602 43 -81.294201010107145 44 -99.883779994250958 45 -120.59449500383656
		 46 -130.4056015000408 47 -121.49975799560545 48 -109.01352681354602 49 -94.986990539356142
		 50 -101.83384244455611 51 -97.277624188938915 52 -91.204985120630639 53 -85.931845550537105
		 54 -83.736923217773438 55 -83.736923217773438 56 -83.736923217773438 57 -82.669981118727705
		 58 -80.078611154491398 59 -76.53770585721854 60 -72.755937461736238 61 -68.066390246800012
		 62 -61.825945983555854 63 -54.674812832165756 64 -48.110271019959967 65 -44.192032143120862
		 66 -43.432537078857422 67 -43.432537078857422 68 -43.432537078857422 69 -43.432537078857422
		 70 -43.432537078857422 71 -43.432537078857422 72 -43.432537078857422 73 -43.432537078857422
		 74 -43.432537078857422 75 -43.432537078857422 76 -43.432537078857422 80 -18.420269012451172
		 81 -25.699784734531331 82 -39.993478297080316 83 -52.674501352224432 84 -58.090782930283318
		 85 -60.689479060171408 86 -69.559063830781483 87 -84.724510704235541 88 -103.11855992065188
		 89 -120.84816911252327 90 -131.86865067200799 91 -124.30664335632309 92 -128.57149467198752
		 93 -104.29070486749995 94 -77.841307086229961 95 -61.418406036415881 96 -61.210373389711187
		 97 -67.208805953502562 98 -71.735108351843678 99 -73.739706273477921 100 -74.037818488821671
		 101 -73.625101583967393 102 -73.228675842285156 103 -76.999614785330735 104 -85.4566512103181
		 105 -95.482214898712812 106 -102.58013015782751 107 -95.867768787258143 108 -78.369592428752597
		 109 -60.917183788222317 110 -37.662447862099583 111 -21.200344775598939 112 -17.349935531616211
		 113 -17.349935531616211 114 -17.349935531616211 115 -17.349935531616211 116 -17.349935531616211
		 117 -17.349935531616211 118 -17.349935531616211 119 -17.349935531616211 120 -17.349935531616211
		 121 -17.349935531616211 122 -17.349935531616211 123 -17.349935531616211 127 -18.420269012451172
		 128 -24.744653858340477 129 -39.986692904225812 130 -57.621761009498584 131 -71.305960176072077
		 132 -79.84942461363471 133 -88.16195596417603 134 -99.817410817048952 135 -113.54103827853098
		 136 -126.46977935000828 137 -133.81674714725855 138 -121.82282540900367 139 -114.74068030629842
		 140 -101.37290307617197 141 -100.65312772823837 142 -101.8407261958025 143 -99.095952948434018
		 144 -95.524737658688821 145 -90.953350927054444 146 -86.216409565049744 147 -82.160395044813356
		 148 -78.722383164678291 149 -75.819364008105481 150 -73.921592966459215 151 -74.38567989411969
		 152 -78.374014730609176 153 -83.736923217773438 154 -93.864093069874357 155 -102.3637576916104
		 156 -100.42034827701734 157 -94.222689608573887 158 -86.024829899570591 159 -74.572617156976051
		 160 -62.090524229241169 161 -51.401187128315158 162 -44.592521446682134 163 -43.432537078857422
		 164 -43.432537078857422 165 -43.432537078857422 166 -43.432537078857422 167 -43.432537078857422
		 168 -43.432537078857422 169 -43.432537078857422 170 -43.432537078857422 171 -43.432537078857422
		 172 -43.432537078857422 173 -43.432537078857422 174 -43.432537078857422 175 -43.432537078857422;
createNode animCurveTA -n "J_hip_R_rotateY";
	rename -uid "7D3FF6A7-4027-81A1-A95B-EF98DC389F7C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.2187162637710571 2 -9.3143459913811757
		 3 -26.159129911062667 4 -34.459126123854901 5 -35.048742414443673 6 -33.486801401376724
		 7 -32.043904534641577 8 -32.456737243652341 9 -33.235038952589029 10 -47.382061544672951
		 11 -35.961619901413826 12 -25.701487997142632 13 -27.333656842912962 14 -11.900728268389509
		 15 -0.87045270204544067 16 -0.50720198592893417 17 4.4810819786270173 18 14.294655096054083
		 19 13.359638457672938 20 5.6598030260430292 21 1.533759499482152 22 1.4683100423366833
		 23 2.4682245287461337 24 2.7424511909484863 25 2.7424511909484863 26 2.7424511909484863
		 27 2.7424511909484863 28 2.7424511909484863 29 2.7424511909484863 30 2.7424511909484863
		 31 2.7424511909484863 32 2.7424511909484863 33 2.7424511909484863 34 2.7424511909484863
		 38 1.2187162637710571 39 2.0757413270449145 40 3.2681326142890117 41 3.1994698476791417
		 42 1.9160636686881396 43 0.69305521324381025 44 1.9207887385131748 45 9.358978078232365
		 46 23.359294909444817 47 39.155583496093755 48 41.993519691399158 49 38.445484626176402
		 50 13.876473841190304 51 4.5435322853306301 52 0.19503836053103898 53 -0.85873007178306582
		 54 -0.87045270204544067 55 -0.87045270204544067 56 -0.87045270204544067 57 -0.61186548409724772
		 58 -0.011721341719937607 59 0.73872650109497406 60 1.4150324083601147 61 2.01408462091733
		 62 2.5275493001722968 63 2.7789185004088339 64 2.8195311127952776 65 2.7609216510063534
		 66 2.7424511909484863 67 2.7424511909484863 68 2.7424511909484863 69 2.7424511909484863
		 70 2.7424511909484863 71 2.7424511909484863 72 2.7424511909484863 73 2.7424511909484863
		 74 2.7424511909484863 75 2.7424511909484863 76 2.7424511909484863 80 1.2187162637710571
		 81 -1.1515242944688227 82 -5.6731897052200067 83 -10.904393097957271 84 -15.282113648056972
		 85 -17.89627847076191 86 -19.839568418463937 87 -20.157307353713879 88 -16.090398146947141
		 89 -4.7874744881339764 90 14.080260822737644 91 37.228994922638329 92 5.4923629037026487
		 93 -15.14824725745472 94 -20.149399852923047 95 -18.415858167700193 96 -15.565637583719711
		 97 -10.513696913480835 98 -4.2237603577326981 99 -0.24979537536444021 100 1.1613288679019562
		 101 1.2559289916400009 102 1.3467353582382202 103 0.90684375294119735 104 0.55351238275449155
		 105 1.9771467774145555 106 7.2934208199138624 107 17.757183005611111 108 16.598740906477119
		 109 1.7173482586243991 110 -0.35825041145960324 111 1.0475896226017856 112 1.3648973703384399
		 113 1.3648973703384399 114 1.3648973703384399 115 1.3648973703384399 116 1.3648973703384399
		 117 1.3648973703384399 118 1.3648973703384399 119 1.3648973703384399 120 1.3648973703384399
		 121 1.3648973703384399 122 1.3648973703384399 123 1.3648973703384399 127 1.2187162637710571
		 128 1.770686230888777 129 2.6949747422456132 130 3.0319161099808709 131 1.8221731039686091
		 132 -0.077879335304675584 133 -1.4094612441064958 134 -1.5821676826022941 135 0.68530783434864329
		 136 6.5584415764212576 137 17.122911688064878 138 38.993682451986132 139 41.498713970184319
		 140 42.697671051025388 141 30.430455546566492 142 14.424366698673044 143 6.4061425527419313
		 144 1.5434832884636152 145 -0.63743762507748802 146 -1.034546701321871 147 -0.56617036507414498
		 148 0.14813559682610397 149 0.79732985020566549 150 1.2053936654377984 151 1.1080233847372967
		 152 0.27763125598390298 153 -0.87045270204544067 154 -0.43298412422555943 155 5.842086741716864
		 156 14.820784789030675 157 14.426229595351774 158 7.3036390351999971 159 2.2820576195903035
		 160 1.1446289382540469 161 1.8133174034831481 162 2.5950366938312879 163 2.7424511909484863
		 164 2.7424511909484863 165 2.7424511909484863 166 2.7424511909484863 167 2.7424511909484863
		 168 2.7424511909484863 169 2.7424511909484863 170 2.7424511909484863 171 2.7424511909484863
		 172 2.7424511909484863 173 2.7424511909484863 174 2.7424511909484863 175 2.7424511909484863;
createNode animCurveTA -n "J_hip_R_rotateZ";
	rename -uid "D698825E-4157-46C9-E794-69B68B29606C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -7.7908625602722168 2 -10.407354081056557
		 3 -18.944561347562438 4 -29.823892641964413 5 -38.503681500535428 6 -47.9145526095799
		 7 -58.25561463998288 8 -64.640242553710934 9 -58.932571867516252 10 -40.700617889594078
		 11 28.397371519179551 12 35.19978540029819 13 16.918051933646236 14 -11.366975746388336
		 15 -14.415188789367678 16 -13.149715838966323 17 -8.0308430757376499 18 -0.19697469544409693
		 19 2.9672584405462357 20 -0.33304938880657131 21 -5.8185761479431255 22 -8.7161474291986334
		 23 -9.0556885247327852 24 -8.8974885940551758 25 -8.8974885940551758 26 -8.8974885940551758
		 27 -8.8974885940551758 28 -8.8974885940551758 29 -8.8974885940551758 30 -8.8974885940551758
		 31 -8.8974885940551758 32 -8.8974885940551758 33 -8.8974885940551758 34 -8.8974885940551758
		 38 -7.7908625602722168 39 -7.8807096121761262 40 -8.695593358952987 41 -10.750033893585199
		 42 -12.453501337051391 43 -12.516502922328153 44 -10.543471191561952 45 -9.6846188708454548
		 46 -16.980894319728129 47 -22.728170089721665 48 -12.305662539362924 49 2.1696985014750179
		 50 -0.86655727310267949 51 -7.0401186149466968 52 -11.985120637617937 53 -14.010283203125001
		 54 -14.415188789367678 55 -14.415188789367678 56 -14.415188789367678 57 -14.274675652382324
		 58 -13.922415076445558 59 -13.416982839703561 60 -12.81853218349794 61 -12.04008633013161
		 62 -11.103460166582444 63 -10.191826049177017 64 -9.4290173957785814 65 -8.9843088052649893
		 66 -8.8974885940551758 67 -8.8974885940551758 68 -8.8974885940551758 69 -8.8974885940551758
		 70 -8.8974885940551758 71 -8.8974885940551758 72 -8.8974885940551758 73 -8.8974885940551758
		 74 -8.8974885940551758 75 -8.8974885940551758 76 -8.8974885940551758 80 -7.7908625602722168
		 81 -10.847618475836153 82 -16.705711899442331 83 -23.348810508823838 84 -27.647958402151144
		 85 -29.736912760761314 86 -31.784908799831623 87 -31.716965642802545 88 -27.811342828018244
		 89 -22.075164589216964 90 -19.265131136937917 91 -24.377933216095062 92 -19.100853551790671
		 93 -26.658451920382678 94 -31.876017155823316 95 -30.099790717639056 96 -26.747889640262436
		 97 -21.998333738327098 98 -16.88330812480865 99 -13.897795910692921 100 -12.916540991453493
		 101 -12.907870350067308 102 -12.898970603942871 103 -12.746868717806672 104 -11.817245378219305
		 105 -9.5485395938912099 106 -5.511896496868756 107 3.9053359149633273 108 13.933335632937194
		 109 3.2028169274527918 110 -6.1590581301073781 111 -8.0064584146196776 112 -7.7667317390441895
		 113 -7.7667317390441895 114 -7.7667317390441895 115 -7.7667317390441895 116 -7.7667317390441895
		 117 -7.7667317390441895 118 -7.7667317390441895 119 -7.7667317390441895 120 -7.7667317390441895
		 121 -7.7667317390441895 122 -7.7667317390441895 123 -7.7667317390441895 127 -7.7908625602722168
		 128 -7.9149367055017121 129 -8.2402273206532399 130 -9.6947983161567954 131 -12.284979528481442
		 132 -13.965028470940327 133 -14.275648409474869 134 -13.543894446522204 135 -12.411153703977872
		 136 -12.654633194719041 137 -16.236212447571454 138 -23.21173877997057 139 -17.686015595708596
		 140 -5.9496746950150348 141 1.3311842032190824 142 -0.73506842655803772 143 -5.5048231381007646
		 144 -10.27539606480614 145 -13.106446760682841 146 -14.218259385804743 147 -14.291944276351508
		 148 -13.908128547437336 149 -13.415471094688584 150 -13.043883687386705 151 -13.104754626858394
		 152 -13.760108746821377 153 -14.415188789367678 154 -12.824846684176956 155 -7.0586251014098202
		 156 0.38269189528308456 157 3.6108965957824761 158 0.99190105655861616 159 -3.9184108134485456
		 160 -7.6970748008797525 161 -9.0512140096389508 162 -8.9901641117261359 163 -8.8974885940551758
		 164 -8.8974885940551758 165 -8.8974885940551758 166 -8.8974885940551758 167 -8.8974885940551758
		 168 -8.8974885940551758 169 -8.8974885940551758 170 -8.8974885940551758 171 -8.8974885940551758
		 172 -8.8974885940551758 173 -8.8974885940551758 174 -8.8974885940551758 175 -8.8974885940551758;
createNode animCurveTA -n "J_jaw_rotateX";
	rename -uid "AC1BF18D-4A0B-B2B8-109D-F68C50E607A6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 3.7200000286102295 2 3.7200000286102295
		 3 3.7200000286102295 4 3.7200000286102295 5 3.7200000286102295 6 3.7200000286102295
		 7 3.7200000286102295 8 3.7200000286102295 9 3.7200000286102295 10 3.7200000286102295
		 11 3.7200000286102295 12 3.7200000286102295 13 3.7200000286102295 14 3.7200000286102295
		 15 3.7200000286102295 16 3.7200000286102295 17 3.7200000286102295 18 3.7200000286102295
		 19 3.7200000286102295 20 3.7200000286102295 21 3.7200000286102295 22 3.7200000286102295
		 23 3.7200000286102295 24 3.7200000286102295 25 3.7200000286102295 26 3.7200000286102295
		 27 3.7200000286102295 28 3.7200000286102295 29 3.7200000286102295 30 3.7200000286102295
		 31 3.7200000286102295 32 3.7200000286102295 33 3.7200000286102295 34 3.7200000286102295
		 38 3.7200000286102295 39 3.7200000286102295 40 3.7200000286102295 41 3.7200000286102295
		 42 3.7200000286102295 43 3.7200000286102295 44 3.7200000286102295 45 3.7200000286102295
		 46 3.7200000286102295 47 3.7200000286102295 48 3.7200000286102295 49 3.7200000286102295
		 50 3.7200000286102295 51 3.7200000286102295 52 3.7200000286102295 53 3.7200000286102295
		 54 3.7200000286102295 55 3.7200000286102295 56 3.7200000286102295 57 3.7200000286102295
		 58 3.7200000286102295 59 3.7200000286102295 60 3.7200000286102295 61 3.7200000286102295
		 62 3.7200000286102295 63 3.7200000286102295 64 3.7200000286102295 65 3.7200000286102295
		 66 3.7200000286102295 67 3.7200000286102295 68 3.7200000286102295 69 3.7200000286102295
		 70 3.7200000286102295 71 3.7200000286102295 72 3.7200000286102295 73 3.7200000286102295
		 74 3.7200000286102295 75 3.7200000286102295 76 3.7200000286102295 80 3.7200000286102295
		 81 3.7200000286102295 82 3.7200000286102295 83 3.7200000286102295 84 3.7200000286102295
		 85 3.7200000286102295 86 3.7200000286102295 87 3.7200000286102295 88 3.7200000286102295
		 89 3.7200000286102295 90 3.7200000286102295 91 3.7200000286102295 92 3.7200000286102295
		 93 3.7200000286102295 94 3.7200000286102295 95 3.7200000286102295 96 3.7200000286102295
		 97 3.7200000286102295 98 3.7200000286102295 99 3.7200000286102295 100 3.7200000286102295
		 101 3.7200000286102295 102 3.7200000286102295 103 3.7200000286102295 104 3.7200000286102295
		 105 3.7200000286102295 106 3.7200000286102295 107 3.7200000286102295 108 3.7200000286102295
		 109 3.7200000286102295 110 3.7200000286102295 111 3.7200000286102295 112 3.7200000286102295
		 113 3.7200000286102295 114 3.7200000286102295 115 3.7200000286102295 116 3.7200000286102295
		 117 3.7200000286102295 118 3.7200000286102295 119 3.7200000286102295 120 3.7200000286102295
		 121 3.7200000286102295 122 3.7200000286102295 123 3.7200000286102295 127 3.7200000286102295
		 128 3.7200000286102295 129 3.7200000286102295 130 3.7200000286102295 131 3.7200000286102295
		 132 3.7200000286102295 133 3.7200000286102295 134 3.7200000286102295 135 3.7200000286102295
		 136 3.7200000286102295 137 3.7200000286102295 138 3.7200000286102295 139 3.7200000286102295
		 140 3.7200000286102295 141 3.7200000286102295 142 3.7200000286102295 143 3.7200000286102295
		 144 3.7200000286102295 145 3.7200000286102295 146 3.7200000286102295 147 3.7200000286102295
		 148 3.7200000286102295 149 3.7200000286102295 150 3.7200000286102295 151 3.7200000286102295
		 152 3.7200000286102295 153 3.7200000286102295 154 3.7200000286102295 155 3.7200000286102295
		 156 3.7200000286102295 157 3.7200000286102295 158 3.7200000286102295 159 3.7200000286102295
		 160 3.7200000286102295 161 3.7200000286102295 162 3.7200000286102295 163 3.7200000286102295
		 164 3.7200000286102295 165 3.7200000286102295 166 3.7200000286102295 167 3.7200000286102295
		 168 3.7200000286102295 169 3.7200000286102295 170 3.7200000286102295 171 3.7200000286102295
		 172 3.7200000286102295 173 3.7200000286102295 174 3.7200000286102295 175 3.7200000286102295;
createNode animCurveTA -n "J_knee_L_rotateX";
	rename -uid "777AB945-4B23-C7F9-B440-4FB1BED30445";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 55.821563720703125 2 55.821563720703125
		 3 55.821563720703125 4 55.821563720703125 5 60.9390864292521 6 79.637057781900666
		 7 102.70220253030297 8 117.55487280273439 9 121.16360473632812 10 121.16360473632812
		 11 121.16360473632812 12 119.87096873452712 13 101.1662513001306 14 77.008664734275996
		 15 63.755630493164062 16 63.755630493164062 17 63.755630493164062 18 63.808009689331058
		 19 64.419820661817269 20 64.830674963042853 21 63.50591503351724 22 60.221317058947626
		 23 56.712165438399026 24 55.821563720703125 25 55.821563720703125 26 55.821563720703125
		 27 55.821563720703125 28 55.821563720703125 29 55.821563720703125 30 55.821563720703125
		 31 55.821563720703125 32 55.821563720703125 33 55.821563720703125 34 55.821563720703125
		 38 56.844329833984375 39 68.659555427278789 40 91.882598508821928 41 111.90741333007809
		 42 119.90767174657185 43 136.48025786635333 44 154.63760759330287 45 160.51416788321777
		 46 158.47720927514186 47 157.92891357421877 48 158.55330135127477 49 151.04546176618459
		 50 121.16360473632812 51 121.16360473632812 52 121.16360473632812 53 121.16360473632812
		 54 115.73789109734766 55 89.709304913268127 56 63.755630493164062 57 57.121218142937629
		 58 56.194037320824705 59 56.0832470890454 60 55.821563720703125 61 55.821563720703125
		 62 55.821563720703125 63 55.821563720703125 64 55.821563720703125 65 55.821563720703125
		 66 55.821563720703125 67 55.821563720703125 68 55.821563720703125 69 55.821563720703125
		 70 55.821563720703125 71 55.821563720703125 72 55.821563720703125 73 55.821563720703125
		 74 55.821563720703125 75 55.821563720703125 76 55.821563720703125 80 56.844329833984375
		 81 58.001171042150382 82 59.858584998448684 83 60.652304085162235 84 59.387201764583601
		 85 56.717229859537021 86 59.221100391281041 87 71.140281944959682 88 88.319338218711962
		 89 106.00138523226356 90 120.02437751242638 91 121.16459915161133 92 107.8189676082835
		 93 91.058478610499805 94 75.522063284465659 95 64.735559064060652 96 62.916456815920768
		 97 63.271202799320214 98 60.150052995847219 99 57.063094367830097 100 72.767971579893285
		 101 99.517130085724929 102 121.16360473632812 103 121.16360473632812 104 121.16360473632812
		 105 121.16360473632812 106 121.16360473632812 107 119.8584996739603 108 111.59491527545711
		 109 95.448182616876593 110 76.079839659282086 111 59.997361099484891 112 55.821563720703125
		 113 55.821563720703125 114 55.821563720703125 115 55.821563720703125 116 55.821563720703125
		 117 55.821563720703125 118 55.821563720703125 119 55.821563720703125 120 55.821563720703125
		 121 55.821563720703125 122 55.821563720703125 123 55.821563720703125 127 55.821563720703125
		 128 56.464013041437887 129 57.748270502371042 130 58.629257271233065 131 59.09354346511801
		 132 60.881298579245176 133 66.786855080971108 134 77.605797979030442 135 91.027372323804897
		 136 104.85203542300633 137 116.68866288759268 138 121.16360473632812 139 121.16360473632812
		 140 121.16360473632812 141 121.16360473632812 142 121.16360473632812 143 126.66828225735259
		 144 141.04000710938899 145 148.25185575220542 146 147.97944018340598 147 147.83083419568845
		 148 147.99234499499264 149 144.3596054052235 150 132.66893709564187 151 111.99242733225539
		 152 83.126858694984847 153 55.821563720703125 154 61.245058407368212 155 64.629347896913274
		 156 63.830130475383228 157 64.365242380743936 158 64.851444037972669 159 64.281410452459951
		 160 62.06661904732389 161 58.862528660467696 162 56.296145550260725 163 55.821563720703125
		 164 55.821563720703125 165 55.821563720703125 166 55.821563720703125 167 55.821563720703125
		 168 55.821563720703125 169 55.821563720703125 170 55.821563720703125 171 55.821563720703125
		 172 55.821563720703125 173 55.821563720703125 174 55.821563720703125 175 55.821563720703125;
createNode animCurveTA -n "J_knee_L_rotateY";
	rename -uid "9CF6BED7-4A3D-4F21-CE9F-C784BF2D28EA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.5716805458068848 2 4.5716805458068848
		 3 4.5716805458068848 4 4.5716805458068848 5 4.9907961999966579 6 6.522124577994858
		 7 8.4111162501678987 8 9.6275217971801759 9 9.923069953918457 10 9.923069953918457
		 11 9.923069953918457 12 9.8172055628397032 13 8.2853251143949382 14 6.3068636647925098
		 15 5.2214655876159668 16 5.2214655876159668 17 5.2214655876159668 18 5.2257553396224976
		 19 5.2758614992402038 20 5.3095098131296989 21 5.2010144123578961 22 4.9320119983959367
		 23 4.6446189993903753 24 4.5716805458068848 25 4.5716805458068848 26 4.5716805458068848
		 27 4.5716805458068848 28 4.5716805458068848 29 4.5716805458068848 30 4.5716805458068848
		 31 4.5716805458068848 32 4.5716805458068848 33 4.5716805458068848 34 4.5716805458068848
		 38 4.6554431915283203 39 5.6230880958648761 40 7.5250109450290044 41 9.1650053787231425
		 42 9.8202112394968673 43 11.546158621040728 44 14.04715114587667 45 15.261101568728082
		 46 14.84031691954209 47 14.727051887512209 48 14.856034883002845 49 13.305103515435237
		 50 9.923069953918457 51 9.923069953918457 52 9.923069953918457 53 9.923069953918457
		 54 9.478714308271595 55 7.3470224857403572 56 5.2214655876159668 57 4.6781196029843102
		 58 4.6021853418698928 59 4.5931120902360707 60 4.5716805458068848 61 4.5716805458068848
		 62 4.5716805458068848 63 4.5716805458068848 64 4.5716805458068848 65 4.5716805458068848
		 66 4.5716805458068848 67 4.5716805458068848 68 4.5716805458068848 69 4.5716805458068848
		 70 4.5716805458068848 71 4.5716805458068848 72 4.5716805458068848 73 4.5716805458068848
		 74 4.5716805458068848 75 4.5716805458068848 76 4.5716805458068848 80 4.6554431915283203
		 81 4.7501862424928314 82 4.9023046805745079 83 4.967309194375261 84 4.8636995367918701
		 85 4.6450338597559213 86 4.8500962312602791 87 5.8262545999150994 88 7.2331866776148717
		 89 8.6813124410724853 90 9.8297691083611731 91 9.9231513843536376 92 8.8301694438670673
		 93 7.4575173334199905 94 6.1851139869818006 95 5.3017195776972628 96 5.1527386610887129
		 97 5.181791575312614 98 4.9261757751940483 99 4.6733596530660053 100 5.9595591079836803
		 101 8.1502644376256335 102 9.923069953918457 103 9.923069953918457 104 9.923069953918457
		 105 9.923069953918457 106 9.923069953918457 107 9.8161844918034635 108 9.139413220179339
		 109 7.8170257192144987 110 6.2307950620213299 111 4.9136705109710244 112 4.5716805458068848
		 113 4.5716805458068848 114 4.5716805458068848 115 4.5716805458068848 116 4.5716805458068848
		 117 4.5716805458068848 118 4.5716805458068848 119 4.5716805458068848 120 4.5716805458068848
		 121 4.5716805458068848 122 4.5716805458068848 123 4.5716805458068848 127 4.5716805458068848
		 128 4.6242959118570601 129 4.7294740885382609 130 4.8016252084238591 131 4.8396493616821807
		 132 4.9860632966785179 133 5.4697170602413667 134 6.3557679142335619 135 7.4549698255591199
		 136 8.5871830584491988 137 9.5565812909359806 138 9.923069953918457 139 9.923069953918457
		 140 9.923069953918457 141 9.923069953918457 142 9.923069953918457 143 10.373892725706101
		 144 11.690239268251014 145 12.728016078082071 146 12.671740829987185 147 12.641043055513277
		 148 12.674407835551671 149 12.145138777736481 150 10.865335079377994 151 9.1719679808718073
		 152 6.8079327569847248 153 4.5716805458068848 154 5.0158544667606373 155 5.2930216634938505
		 156 5.227567029621123 157 5.2713918614799073 158 5.3112105542267276 159 5.2645261827729604
		 160 5.0831385057982148 161 4.8207299750435118 162 4.6105476343323577 163 4.5716805458068848
		 164 4.5716805458068848 165 4.5716805458068848 166 4.5716805458068848 167 4.5716805458068848
		 168 4.5716805458068848 169 4.5716805458068848 170 4.5716805458068848 171 4.5716805458068848
		 172 4.5716805458068848 173 4.5716805458068848 174 4.5716805458068848 175 4.5716805458068848;
createNode animCurveTA -n "J_knee_L_rotateZ";
	rename -uid "F665DB53-42E2-0E05-7FE9-DB9D01B266FB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -18.898859024047852 2 -18.898859024047852
		 3 -18.898859024047852 4 -18.898859024047852 5 -20.631439261953037 6 -26.961794385995187
		 7 -34.770693591432504 8 -39.799188476562492 9 -41.020954132080078 10 -41.020954132080078
		 11 -41.020954132080078 12 -40.583321345942366 13 -34.250682069233491 14 -26.071928610023193
		 15 -21.585002899169925 16 -21.585002899169925 17 -21.585002899169925 18 -21.602736274719238
		 19 -21.809870040932477 20 -21.948967739001425 21 -21.50045993729757 22 -20.388431234387316
		 23 -19.200380103117755 24 -18.898859024047852 25 -18.898859024047852 26 -18.898859024047852
		 27 -18.898859024047852 28 -18.898859024047852 29 -18.898859024047852 30 -18.898859024047852
		 31 -18.898859024047852 32 -18.898859024047852 33 -18.898859024047852 34 -18.898859024047852
		 38 -19.245124816894531 39 -23.245269061206955 40 -31.107622359665086 41 -37.88719169616698
		 42 -40.595747436523439 43 -44.339283437633171 44 -37.894834641476066 45 -28.531804176797642
		 46 -31.777260555673621 47 -32.65085548400878 48 -31.656027743577955 49 -43.618148422922424
		 50 -41.020954132080078 51 -41.020954132080078 52 -41.020954132080078 53 -41.020954132080078
		 54 -39.184033406400317 55 -30.371837710429322 56 -21.585002899169925 57 -19.338867695471052
		 58 -19.024962272822449 59 -18.987454380526835 60 -18.898859024047852 61 -18.898859024047852
		 62 -18.898859024047852 63 -18.898859024047852 64 -18.898859024047852 65 -18.898859024047852
		 66 -18.898859024047852 67 -18.898859024047852 68 -18.898859024047852 69 -18.898859024047852
		 70 -18.898859024047852 71 -18.898859024047852 72 -18.898859024047852 73 -18.898859024047852
		 74 -18.898859024047852 75 -18.898859024047852 76 -18.898859024047852 80 -19.245124816894531
		 81 -19.636782903943743 82 -20.265624664085252 83 -20.534346541779385 84 -20.106035000908943
		 85 -19.202093947893914 86 -20.049799848107302 87 -24.085139534977948 88 -29.901252058829684
		 89 -35.887655537845276 90 -40.635257223367887 91 -41.021290725708006 92 -36.503014239531915
		 93 -30.828611883419857 94 -25.568628184000794 95 -21.916766180729375 96 -21.300893854087736
		 97 -21.420995869874954 98 -20.36430462881254 99 -19.319189394960588 100 -24.636206233275519
		 101 -33.692357153616925 102 -41.020954132080078 103 -41.020954132080078 104 -41.020954132080078
		 105 -41.020954132080078 106 -41.020954132080078 107 -40.57910019437152 108 -37.781393640965881
		 109 -32.314783536560839 110 -25.757467529725041 111 -20.312608859802612 112 -18.898859024047852
		 113 -18.898859024047852 114 -18.898859024047852 115 -18.898859024047852 116 -18.898859024047852
		 117 -18.898859024047852 118 -18.898859024047852 119 -18.898859024047852 120 -18.898859024047852
		 121 -18.898859024047852 122 -18.898859024047852 123 -18.898859024047852 127 -18.898859024047852
		 128 -19.116364222526549 129 -19.551161296848537 130 -19.849426541158131 131 -20.006613784148577
		 132 -20.611873774361442 133 -22.611249214467549 134 -26.274092397105925 135 -30.818079840852263
		 136 -35.498533534186222 137 -39.505926019610186 138 -41.020954132080078 139 -41.020954132080078
		 140 -41.020954132080078 141 -41.020954132080078 142 -41.020954132080078 143 -42.884607216290071
		 144 -47.22499083677603 145 -48.069145473035832 146 -48.503186759369719 147 -48.739956746438736
		 148 -48.482620753658061 149 -47.855952722758644 150 -44.916179720216789 151 -37.915975126701987
		 152 -28.143294955247132 153 -18.898859024047852 154 -20.735028029367193 155 -21.880807504738268
		 156 -21.610225511524142 157 -21.791392125186473 158 -21.955999546336479 159 -21.76301101610369
		 160 -21.013174353124345 161 -19.928401963309366 162 -19.059532343724957 163 -18.898859024047852
		 164 -18.898859024047852 165 -18.898859024047852 166 -18.898859024047852 167 -18.898859024047852
		 168 -18.898859024047852 169 -18.898859024047852 170 -18.898859024047852 171 -18.898859024047852
		 172 -18.898859024047852 173 -18.898859024047852 174 -18.898859024047852 175 -18.898859024047852;
createNode animCurveTA -n "J_knee_R_rotateX";
	rename -uid "DA696AA4-4F9A-B171-C80D-848676308407";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 56.844329833984375 2 55.274036156375388
		 3 52.370968113188837 4 53.466407089765376 5 63.938662366623781 6 78.034561042104443
		 7 89.919565996851233 8 101.30378448486329 9 118.28791739406716 10 117.97680398111279
		 11 92.276549100875869 12 72.732058737813205 13 81.976415523256577 14 79.972660362010117
		 15 64.789009094238281 16 78.168758284831512 17 102.55391596229713 18 121.81982690429689
		 19 121.94625315319762 20 109.4234124666428 21 91.716686775042092 22 73.600035248201749
		 23 59.196567462415118 24 55.821563720703125 25 55.821563720703125 26 55.821563720703125
		 27 55.821563720703125 28 55.821563720703125 29 55.821563720703125 30 55.821563720703125
		 31 55.821563720703125 32 55.821563720703125 33 55.821563720703125 34 55.821563720703125
		 38 56.844329833984375 39 61.319104135403016 40 66.843633821214951 41 65.083614120483418
		 42 62.066156106948846 43 72.138764687865745 44 92.767243813663924 45 113.93163304335415
		 46 132.4806117142204 47 148.3477429199219 48 149.30231637799008 49 145.33859097757144
		 50 121.1161495547521 51 103.47127610625054 52 84.690527732849233 53 70.441009826660135
		 54 64.789009094238281 55 64.789009094238281 56 64.789009094238281 57 64.584938046727856
		 58 64.158584561445281 59 63.731476950499484 60 63.822812535850375 61 64.258877188157072
		 62 63.798255888380965 63 61.636741764920103 64 58.594334444294184 65 56.303734924331003
		 66 55.821563720703125 67 55.821563720703125 68 55.821563720703125 69 55.821563720703125
		 70 55.821563720703125 71 55.821563720703125 72 55.821563720703125 73 55.821563720703125
		 74 55.821563720703125 75 55.821563720703125 76 55.821563720703125 80 56.844329833984375
		 81 61.97316493007115 82 67.188452859606059 83 62.60187637593782 84 47.263435812620941
		 85 36.607959366060477 86 46.417061213639826 87 66.667896211692792 88 88.025006765729245
		 89 108.13560896141659 90 126.83521971044813 91 147.02279321289095 92 119.22095756141893
		 93 89.996331671144745 94 58.515007746141094 95 34.47625678286262 96 36.741741481459805
		 97 49.412335796832842 98 58.553212027447529 99 62.635120926565079 100 63.755630493164062
		 101 63.755630493164062 102 63.755630493164062 103 68.86643087786733 104 80.298852783806865
		 105 94.689886826807211 106 110.25494952761075 107 126.65599201445619 108 131.33209886877881
		 109 109.06354262527221 110 83.120531199124329 111 62.274219836037254 112 56.844329833984375
		 113 56.844329833984375 114 56.844329833984375 115 56.844329833984375 116 56.844329833984375
		 117 56.844329833984375 118 56.844329833984375 119 56.844329833984375 120 56.844329833984375
		 121 56.844329833984375 122 56.844329833984375 123 56.844329833984375 127 56.844329833984375
		 128 61.736638065026696 129 70.583041145606913 130 74.415155264406764 131 70.031697518446066
		 132 64.390082607373074 133 68.546481016006595 134 81.493080872620013 135 96.554144213793137
		 136 111.50247804450989 137 126.52245053281571 138 148.12404755655925 139 149.62115568433489
		 140 149.53479956054687 141 138.01485908087912 142 121.70725516634577 143 108.42123792566571
		 144 93.602391932967592 145 79.651093061447071 146 69.05104978693744 147 63.851990623876361
		 148 62.716579957057021 149 63.024113390844704 150 63.527780580068132 151 63.627001441417093
		 152 63.520665258102674 153 64.789009094238281 154 82.300023348451134 155 106.68173820934162
		 156 122.59360847252246 157 123.42550818911052 158 113.06555087015907 159 98.532101850931468
		 160 82.579203433406732 161 67.754635780076583 162 57.618736869143746 163 55.821563720703125
		 164 55.821563720703125 165 55.821563720703125 166 55.821563720703125 167 55.821563720703125
		 168 55.821563720703125 169 55.821563720703125 170 55.821563720703125 171 55.821563720703125
		 172 55.821563720703125 173 55.821563720703125 174 55.821563720703125 175 55.821563720703125;
createNode animCurveTA -n "J_knee_R_rotateY";
	rename -uid "74128045-4BFD-46AD-E753-B9ACD757A713";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.6554431915283203 2 -4.5268392044119281
		 3 -4.2890834752455049 4 -4.3787974961290557 5 -5.2364554410653863 6 -6.3908828512259888
		 7 -7.3642424916726394 8 -8.296588546752929 9 -9.6875568144706659 10 -9.6620770257784407
		 11 -7.557274864086895 12 -5.9566182443657691 13 -6.7137133094157493 14 -6.5496100185963595
		 15 -5.3060970306396484 16 -6.4018733085892627 17 -8.3989716547362701 18 -9.9768134059906028
		 19 -9.9871675636671018 20 -8.9615707537442653 21 -7.5114229717877032 22 -6.0277038733367219
		 23 -4.8480871198128694 24 -4.5716805458068848 25 -4.5716805458068848 26 -4.5716805458068848
		 27 -4.5716805458068848 28 -4.5716805458068848 29 -4.5716805458068848 30 -4.5716805458068848
		 31 -4.5716805458068848 32 -4.5716805458068848 33 -4.5716805458068848 34 -4.5716805458068848
		 38 -4.6554431915283203 39 -5.0219187960567924 40 -5.4743671977755159 41 -5.3302249622344986
		 42 -5.0831009031931558 43 -5.9080285441857177 44 -7.5974618787797938 45 -9.3307848352964307
		 46 -10.961566480562398 47 -12.747822952270509 48 -12.945014103254493 49 -12.234823833606679
		 50 -9.9191834644362995 51 -8.4741017549481938 52 -6.9359940667103839 53 -5.7689854812622059
		 54 -5.3060970306396484 55 -5.3060970306396484 56 -5.3060970306396484 57 -5.2893844215010297
		 58 -5.2544668326410306 59 -5.2194873265405084 60 -5.2269676887502472 61 -5.2626806539710689
		 62 -5.2249569049814122 63 -5.0479325600242131 64 -4.7987652273324093 65 -4.6111696596991045
		 66 -4.5716805458068848 67 -4.5716805458068848 68 -4.5716805458068848 69 -4.5716805458068848
		 70 -4.5716805458068848 71 -4.5716805458068848 72 -4.5716805458068848 73 -4.5716805458068848
		 74 -4.5716805458068848 75 -4.5716805458068848 76 -4.5716805458068848 80 -4.6554431915283203
		 81 -5.0754850987414928 82 -5.5026074772221696 83 -5.1269753172888128 84 -3.870785893886576
		 85 -2.9981225457954812 86 -3.8014694473812787 87 -5.4599744375084951 88 -7.2090814201264442
		 89 -8.8561013858374977 90 -10.387564826889978 91 -12.545691913604772 92 -9.7639705505799359
		 93 -7.3705298091968601 94 -4.7922682757491915 95 -2.8235401566659122 96 -3.0090791277951272
		 97 -4.0467769123613673 98 -4.7953976147630959 99 -5.1296980858919587 100 -5.2214655876159668
		 101 -5.2214655876159668 102 -5.2214655876159668 103 -5.6400305055436739 104 -6.5763243826348292
		 105 -7.7549225542691351 106 -9.029671663594085 107 -10.372885988230562 108 -10.755849967387261
		 109 -8.9320980166027066 110 -6.8074140913097176 111 -5.1001406933600473 112 -4.6554431915283203
		 113 -4.6554431915283203 114 -4.6554431915283203 115 -4.6554431915283203 116 -4.6554431915283203
		 117 -4.6554431915283203 118 -4.6554431915283203 119 -4.6554431915283203 120 -4.6554431915283203
		 121 -4.6554431915283203 122 -4.6554431915283203 123 -4.6554431915283203 127 -4.6554431915283203
		 128 -5.0561139599449767 129 -5.7806176033105166 130 -6.0944607174964167 131 -5.7354634446078059
		 132 -5.2734255946651611 133 -5.6138270492902418 134 -6.6741293918713387 135 -7.9076020023342242
		 136 -9.131842421804155 137 -10.384576188611724 138 -12.701613502967927 139 -13.010879089151109
		 140 -12.993040290832521 141 -11.448110244145612 142 -9.9675939135819114 143 -8.8794942975384838
		 144 -7.6658587794535036 145 -6.5232737453308181 146 -5.655150485867745 147 -5.2293571191722039
		 148 -5.1363693591660384 149 -5.1615557651507622 150 -5.202805071504141 151 -5.2109311113730579
		 152 -5.2022223312445233 153 -5.3060970306396484 154 -6.7402164745217004 155 -8.7370325645248883
		 156 -10.040184646882981 157 -10.108316257490998 158 -9.2598544460141756 159 -8.0695925614967745
		 160 -6.7630804848650792 161 -5.548976615655179 162 -4.7188658848660294 163 -4.5716805458068848
		 164 -4.5716805458068848 165 -4.5716805458068848 166 -4.5716805458068848 167 -4.5716805458068848
		 168 -4.5716805458068848 169 -4.5716805458068848 170 -4.5716805458068848 171 -4.5716805458068848
		 172 -4.5716805458068848 173 -4.5716805458068848 174 -4.5716805458068848 175 -4.5716805458068848;
createNode animCurveTA -n "J_knee_R_rotateZ";
	rename -uid "48A2D52C-46AF-01AC-A847-3DAE2C909F20";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 19.245124816894531 2 18.713488395639015
		 3 17.730630235190297 4 18.10150064488171 5 21.646969892191237 6 26.419253359266687
		 7 30.443022433675068 8 34.297246124267581 9 40.047366832253076 10 39.942036075423367
		 11 31.24099819189837 12 24.624049151663872 13 27.753802845750538 14 27.075415926845714
		 15 21.934862136840824 16 26.464687485271568 17 34.720485696344973 18 41.243124031066898
		 19 41.28592803263178 20 37.046214828402 21 31.051451866806772 22 24.917908553574367
		 23 20.041493386638411 24 18.898859024047852 25 18.898859024047852 26 18.898859024047852
		 27 18.898859024047852 28 18.898859024047852 29 18.898859024047852 30 18.898859024047852
		 31 18.898859024047852 32 18.898859024047852 33 18.898859024047852 34 18.898859024047852
		 38 19.245124816894531 39 20.760096210945218 40 22.630472591111452 41 22.034602622985847
		 42 21.013017531712851 43 24.423183694162322 44 31.407128907271794 45 38.572506893651045
		 46 44.604245607619383 47 47.916376342773425 48 46.39546743307308 49 48.198483504723541
		 50 41.00488778059821 51 35.031067357883167 52 28.672687978653716 53 23.848394851684564
		 54 21.934862136840824 55 21.934862136840824 56 21.934862136840824 57 21.865771385445889
		 58 21.721426908256245 59 21.576826098038225 60 21.607747901786752 61 21.755381551898257
		 62 21.599435278126982 63 20.86763447976843 64 19.837603623319648 65 19.062101862661695
		 66 18.898859024047852 67 18.898859024047852 68 18.898859024047852 69 18.898859024047852
		 70 18.898859024047852 71 18.898859024047852 72 18.898859024047852 73 18.898859024047852
		 74 18.898859024047852 75 18.898859024047852 76 18.898859024047852 80 19.245124816894531
		 81 20.981535443831465 82 22.747214247669493 83 21.194388976366298 84 16.001431555677051
		 85 12.393931616922638 86 15.714885225274298 87 22.570974332282503 88 29.801603676909611
		 89 36.610216006541691 90 42.941127056053979 91 48.653781166076747 92 40.363253864531004
		 93 30.469014102293816 94 19.810747086442966 95 11.672226113874903 96 12.43922451628266
		 97 16.72896047115319 98 19.82368024115172 99 21.205644847592538 100 21.585002899169925
		 101 21.585002899169925 102 21.585002899169925 103 23.315307914506864 104 27.185849423914679
		 105 32.058052657691825 106 37.327737166515014 107 42.880446473218761 108 44.463579220693958
		 109 36.924377324162919 110 28.141151832580547 111 21.083457931316659 112 19.245124816894531
		 113 19.245124816894531 114 19.245124816894531 115 19.245124816894531 116 19.245124816894531
		 117 19.245124816894531 118 19.245124816894531 119 19.245124816894531 120 19.245124816894531
		 121 19.245124816894531 122 19.245124816894531 123 19.245124816894531 127 19.245124816894531
		 128 20.901456084494676 129 23.896480460526988 130 25.193875724575957 131 23.709817570345763
		 132 21.79980086025251 133 23.206985936477071 134 27.59016648568911 135 32.689215445691197
		 136 37.750099894659854 137 42.78494728100538 138 48.272783765066229 139 45.88746020112719
		 140 46.025051483154286 141 45.905410755078002 142 41.205011550212411 143 36.70691940402984
		 144 31.689873540926961 145 26.966544344418693 146 23.377811840196031 147 21.61762661060995
		 148 21.233223415593713 149 21.33734108686691 150 21.507862063760665 151 21.541454513758218
		 152 21.50545366568792 153 21.934862136840824 154 27.863363775639193 155 36.117994467491982
		 156 41.505094280299708 157 41.78674116595586 158 38.279289315017735 159 33.358867384037239
		 160 27.957880399081215 161 22.938899709120083 162 19.507306797102181 163 18.898859024047852
		 164 18.898859024047852 165 18.898859024047852 166 18.898859024047852 167 18.898859024047852
		 168 18.898859024047852 169 18.898859024047852 170 18.898859024047852 171 18.898859024047852
		 172 18.898859024047852 173 18.898859024047852 174 18.898859024047852 175 18.898859024047852;
createNode animCurveTA -n "J_pelvis_rotateX";
	rename -uid "11A654FF-4A73-30D5-2D59-B4A40D43408F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.5199999809265137 2 2.5199999809265137
		 3 2.5199999809265137 4 2.5199999809265137 5 2.5199999809265137 6 2.5199999809265137
		 7 2.5199999809265137 8 2.5199999809265137 9 2.5199999809265137 10 2.5199999809265137
		 11 2.5199999809265137 12 2.4987421259557716 13 2.1802278688720302 14 1.6953443168438216
		 15 1.440000057220459 16 1.440000057220459 17 1.440000057220459 18 1.440000057220459
		 19 1.440000057220459 20 1.440000057220459 21 1.440000057220459 22 1.440000057220459
		 23 1.440000057220459 24 1.440000057220459 25 1.440000057220459 26 1.440000057220459
		 27 1.440000057220459 28 1.440000057220459 29 1.440000057220459 30 1.440000057220459
		 31 1.440000057220459 32 1.440000057220459 33 1.440000057220459 34 1.440000057220459
		 38 2.5199999809265137 39 2.5199999809265137 40 2.5199999809265137 41 2.5199999809265137
		 42 2.5199999809265137 43 2.5199999809265137 44 2.5199999809265137 45 2.5199999809265137
		 46 2.5199999809265137 47 2.4457499599456782 48 2.1085083662764155 49 1.6664765246860223
		 50 1.440000057220459 51 1.440000057220459 52 1.440000057220459 53 1.440000057220459
		 54 1.440000057220459 55 1.440000057220459 56 1.440000057220459 57 1.440000057220459
		 58 1.440000057220459 59 1.440000057220459 60 1.440000057220459 61 1.440000057220459
		 62 1.440000057220459 63 1.440000057220459 64 1.440000057220459 65 1.440000057220459
		 66 1.440000057220459 67 1.440000057220459 68 1.440000057220459 69 1.440000057220459
		 70 1.440000057220459 71 1.440000057220459 72 1.440000057220459 73 1.440000057220459
		 74 1.440000057220459 75 1.440000057220459 76 1.440000057220459 80 2.5199999809265137
		 81 2.5199999809265137 82 2.5199999809265137 83 2.5199999809265137 84 2.5199999809265137
		 85 2.5199999809265137 86 2.5199999809265137 87 2.5199999809265137 88 2.5199999809265137
		 89 2.5199999809265137 90 2.5199999809265137 91 2.5199999809265137 92 2.5199999809265137
		 93 2.5199999809265137 94 2.5199999809265137 95 2.5199999809265137 96 2.5199999809265137
		 97 2.5199999809265137 98 2.5199999809265137 99 2.5199999809265137 100 2.2699242077761621
		 101 1.8465929366609608 102 1.440000057220459 103 1.440000057220459 104 1.440000057220459
		 105 1.440000057220459 106 1.440000057220459 107 1.440000057220459 108 1.440000057220459
		 109 1.440000057220459 110 1.440000057220459 111 1.440000057220459 112 1.440000057220459
		 113 1.440000057220459 114 1.440000057220459 115 1.440000057220459 116 1.440000057220459
		 117 1.440000057220459 118 1.440000057220459 119 1.440000057220459 120 1.440000057220459
		 121 1.440000057220459 122 1.440000057220459 123 1.440000057220459 127 2.5199999809265137
		 128 2.5199999809265137 129 2.5199999809265137 130 2.5199999809265137 131 2.5199999809265137
		 132 2.5199999809265137 133 2.4903896350155073 134 2.3368218013283353 135 2.0634086129528546
		 136 1.7573564558114325 137 1.5165504944202857 138 1.440000057220459 139 1.440000057220459
		 140 1.440000057220459 141 1.440000057220459 142 1.440000057220459 143 1.440000057220459
		 144 1.440000057220459 145 1.440000057220459 146 1.440000057220459 147 1.440000057220459
		 148 1.440000057220459 149 1.440000057220459 150 1.440000057220459 151 1.440000057220459
		 152 1.440000057220459 153 1.440000057220459 154 1.440000057220459 155 1.440000057220459
		 156 1.440000057220459 157 1.440000057220459 158 1.440000057220459 159 1.440000057220459
		 160 1.440000057220459 161 1.440000057220459 162 1.440000057220459 163 1.440000057220459
		 164 1.440000057220459 165 1.440000057220459 166 1.440000057220459 167 1.440000057220459
		 168 1.440000057220459 169 1.440000057220459 170 1.440000057220459 171 1.440000057220459
		 172 1.440000057220459 173 1.440000057220459 174 1.440000057220459 175 1.440000057220459;
createNode animCurveTL -n "J_pelvis_translateY";
	rename -uid "2D202FBA-4682-7E84-BC83-67BF66EE316C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 76.499702453613281 2 76.499702453613281
		 3 76.499702453613281 4 76.499702453613281 5 76.499702453613281 6 76.499702453613281
		 7 76.499702453613281 8 76.499702453613281 9 76.499702453613281 10 76.499702453613281
		 11 76.499702453613281 12 76.499702453613281 13 76.499702453613281 14 76.499702453613281
		 15 76.499702453613281 16 76.499702453613281 17 76.499702453613281 18 76.499702453613281
		 19 76.499702453613281 20 76.499702453613281 21 76.499702453613281 22 76.499702453613281
		 23 76.499702453613281 24 76.499702453613281 25 76.499702453613281 26 76.499702453613281
		 27 76.499702453613281 28 76.499702453613281 29 76.499702453613281 30 76.499702453613281
		 31 76.499702453613281 32 76.499702453613281 33 76.499702453613281 34 76.499702453613281
		 38 76.499702453613281 39 76.499702453613281 40 76.499702453613281 41 76.499702453613281
		 42 76.499702453613281 43 76.499702453613281 44 76.499702453613281 45 76.499702453613281
		 46 76.499702453613281 47 76.499702453613281 48 76.499702453613281 49 76.499702453613281
		 50 76.499702453613281 51 76.499702453613281 52 76.499702453613281 53 76.499702453613281
		 54 76.499702453613281 55 76.499702453613281 56 76.499702453613281 57 76.499702453613281
		 58 76.499702453613281 59 76.499702453613281 60 76.499702453613281 61 76.499702453613281
		 62 76.499702453613281 63 76.499702453613281 64 76.499702453613281 65 76.499702453613281
		 66 76.499702453613281 67 76.499702453613281 68 76.499702453613281 69 76.499702453613281
		 70 76.499702453613281 71 76.499702453613281 72 76.499702453613281 73 76.499702453613281
		 74 76.499702453613281 75 76.499702453613281 76 76.499702453613281 80 76.499702453613281
		 81 76.499702453613281 82 76.499702453613281 83 76.499702453613281 84 76.499702453613281
		 85 76.499702453613281 86 76.499702453613281 87 76.499702453613281 88 76.499702453613281
		 89 76.499702453613281 90 76.499702453613281 91 76.499702453613281 92 76.499702453613281
		 93 76.499702453613281 94 76.499702453613281 95 76.499702453613281 96 76.499702453613281
		 97 76.499702453613281 98 76.499702453613281 99 76.499702453613281 100 76.499702453613281
		 101 76.499702453613281 102 76.499702453613281 103 76.499702453613281 104 76.499702453613281
		 105 76.499702453613281 106 76.499702453613281 107 76.499702453613281 108 76.499702453613281
		 109 76.499702453613281 110 76.499702453613281 111 76.499702453613281 112 76.499702453613281
		 113 76.499702453613281 114 76.499702453613281 115 76.499702453613281 116 76.499702453613281
		 117 76.499702453613281 118 76.499702453613281 119 76.499702453613281 120 76.499702453613281
		 121 76.499702453613281 122 76.499702453613281 123 76.499702453613281 127 76.499702453613281
		 128 76.499702453613281 129 76.499702453613281 130 76.499702453613281 131 76.499702453613281
		 132 76.499702453613281 133 76.499702453613281 134 76.499702453613281 135 76.499702453613281
		 136 76.499702453613281 137 76.499702453613281 138 76.499702453613281 139 76.499702453613281
		 140 76.499702453613281 141 76.499702453613281 142 76.499702453613281 143 76.499702453613281
		 144 76.499702453613281 145 76.499702453613281 146 76.499702453613281 147 76.499702453613281
		 148 76.499702453613281 149 76.499702453613281 150 76.499702453613281 151 76.499702453613281
		 152 76.499702453613281 153 76.499702453613281 154 76.499702453613281 155 76.499702453613281
		 156 76.499702453613281 157 76.499702453613281 158 76.499702453613281 159 76.499702453613281
		 160 76.499702453613281 161 76.499702453613281 162 76.499702453613281 163 76.499702453613281
		 164 76.499702453613281 165 76.499702453613281 166 76.499702453613281 167 76.499702453613281
		 168 76.499702453613281 169 76.499702453613281 170 76.499702453613281 171 76.499702453613281
		 172 76.499702453613281 173 76.499702453613281 174 76.499702453613281 175 76.499702453613281;
createNode animCurveTA -n "J_pen_rotateX";
	rename -uid "EF647D66-4D4A-E11F-0151-52AF7382347F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.3400001525878906 2 4.3400001525878906
		 3 4.3400001525878906 4 4.3400001525878906 5 4.3400001525878906 6 4.3400001525878906
		 7 4.3400001525878906 8 4.3400001525878906 9 4.3400001525878906 10 4.3400001525878906
		 11 4.3400001525878906 12 4.3400001525878906 13 4.3400001525878906 14 4.3400001525878906
		 15 4.3400001525878906 16 4.3400001525878906 17 4.3400001525878906 18 4.3400001525878906
		 19 4.3400001525878906 20 4.3400001525878906 21 4.3400001525878906 22 4.3400001525878906
		 23 4.3400001525878906 24 4.3400001525878906 25 4.3400001525878906 26 4.3400001525878906
		 27 4.3400001525878906 28 4.3400001525878906 29 4.3400001525878906 30 4.3400001525878906
		 31 4.3400001525878906 32 4.3400001525878906 33 4.3400001525878906 34 4.3400001525878906
		 38 4.3400001525878906 39 4.3400001525878906 40 4.3400001525878906 41 4.3400001525878906
		 42 4.3400001525878906 43 4.3400001525878906 44 4.3400001525878906 45 4.3400001525878906
		 46 4.3400001525878906 47 4.3400001525878906 48 4.3400001525878906 49 4.3400001525878906
		 50 4.3400001525878906 51 4.3400001525878906 52 4.3400001525878906 53 4.3400001525878906
		 54 4.3400001525878906 55 4.3400001525878906 56 4.3400001525878906 57 4.3400001525878906
		 58 4.3400001525878906 59 4.3400001525878906 60 4.3400001525878906 61 4.3400001525878906
		 62 4.3400001525878906 63 4.3400001525878906 64 4.3400001525878906 65 4.3400001525878906
		 66 4.3400001525878906 67 4.3400001525878906 68 4.3400001525878906 69 4.3400001525878906
		 70 4.3400001525878906 71 4.3400001525878906 72 4.3400001525878906 73 4.3400001525878906
		 74 4.3400001525878906 75 4.3400001525878906 76 4.3400001525878906 80 4.3400001525878906
		 81 4.3400001525878906 82 4.3400001525878906 83 4.3400001525878906 84 4.3400001525878906
		 85 4.3400001525878906 86 4.3400001525878906 87 4.3400001525878906 88 4.3400001525878906
		 89 4.3400001525878906 90 4.3400001525878906 91 4.3400001525878906 92 4.3400001525878906
		 93 4.3400001525878906 94 4.3400001525878906 95 4.3400001525878906 96 4.3400001525878906
		 97 4.3400001525878906 98 4.3400001525878906 99 4.3400001525878906 100 4.3400001525878906
		 101 4.3400001525878906 102 4.3400001525878906 103 4.3400001525878906 104 4.3400001525878906
		 105 4.3400001525878906 106 4.3400001525878906 107 4.3400001525878906 108 4.3400001525878906
		 109 4.3400001525878906 110 4.3400001525878906 111 4.3400001525878906 112 4.3400001525878906
		 113 4.3400001525878906 114 4.3400001525878906 115 4.3400001525878906 116 4.3400001525878906
		 117 4.3400001525878906 118 4.3400001525878906 119 4.3400001525878906 120 4.3400001525878906
		 121 4.3400001525878906 122 4.3400001525878906 123 4.3400001525878906 127 4.3400001525878906
		 128 4.3400001525878906 129 4.3400001525878906 130 4.3400001525878906 131 4.3400001525878906
		 132 4.3400001525878906 133 4.3400001525878906 134 4.3400001525878906 135 4.3400001525878906
		 136 4.3400001525878906 137 4.3400001525878906 138 4.3400001525878906 139 4.3400001525878906
		 140 4.3400001525878906 141 4.3400001525878906 142 4.3400001525878906 143 4.3400001525878906
		 144 4.3400001525878906 145 4.3400001525878906 146 4.3400001525878906 147 4.3400001525878906
		 148 4.3400001525878906 149 4.3400001525878906 150 4.3400001525878906 151 4.3400001525878906
		 152 4.3400001525878906 153 4.3400001525878906 154 4.3400001525878906 155 4.3400001525878906
		 156 4.3400001525878906 157 4.3400001525878906 158 4.3400001525878906 159 4.3400001525878906
		 160 4.3400001525878906 161 4.3400001525878906 162 4.3400001525878906 163 4.3400001525878906
		 164 4.3400001525878906 165 4.3400001525878906 166 4.3400001525878906 167 4.3400001525878906
		 168 4.3400001525878906 169 4.3400001525878906 170 4.3400001525878906 171 4.3400001525878906
		 172 4.3400001525878906 173 4.3400001525878906 174 4.3400001525878906 175 4.3400001525878906;
createNode animCurveTA -n "J_root_rotateX";
	rename -uid "B53CA226-4CA1-C0A8-B4DF-1EA1F78729B6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 -2.9039979881429354 3 -5.8321020436165272
		 4 -9.5714974755527198 5 -14.81625551172908 6 -21.425734143768036 7 -28.807714167609504
		 8 -36.269824920654294 9 -43.120618939299163 10 -49.253529319670733 11 -55.434771143254785
		 12 -62.792148292444175 13 -73.80105432483127 14 -84.827491786139348 15 -90 16 -87.806444834183679
		 17 -83.968563775510191 18 -82.034699035644536 19 -82.537910331959637 20 -83.694200126021897
		 21 -85.330174987572391 22 -87.183592043996669 23 -88.997404591566848 24 -90 25 -90
		 26 -90 27 -90 28 -90 29 -90 30 -90 31 -90 32 -90 33 -90 34 -90 38 0 39 5.4574610552828311
		 40 11.97148369776961 41 20.618536682128873 42 32.387170473416631 43 47.97500413043317
		 44 67.513032801167498 45 90.486988248448881 46 116.01285855223212 47 142.223353881836
		 48 167.72454521408855 49 191.1956838245392 50 211.56411119061428 51 228.04769529928478
		 52 241.10242074979399 53 251.18039154052738 54 258.97219711168771 55 265.19683171969035
		 56 270 57 271.75025639210912 58 275.46658189111827 59 279.31605991168902 60 280.94957228057234
		 61 280.19505040258292 62 278.52611481252654 63 276.13860761868227 64 273.50639318349408
		 65 271.0301542694715 66 270 67 270 68 270 69 270 70 270 71 270 72 270 73 270 74 270
		 75 270 76 270 80 1080 81 1078.0265084353077 82 1076.124416155134 83 1074.1210881468583
		 84 1071.8035902622769 85 1068.9218198965682 86 1065.2822862384821 87 1060.9619533967518
		 88 1056.2005974302745 89 1051.2797520031572 90 1046.4975818763264 91 1042.1552285156249
		 92 1038.8866555561403 93 1036.4438719374468 94 1033.7314052825202 95 1029.8398266568347
		 96 1024.3885352791508 97 1018.0515333480836 98 1011.5754709361329 99 1005.5008057338168
		 100 999.21798016147193 101 993.63924219253431 102 990.00000000000011 103 991.12304514712378
		 104 993.68887679228487 105 996.79725414416259 106 999.31686160174513 107 999.83139089545443
		 108 998.7617366030945 109 996.64746623385702 110 994.01494992875087 111 991.38454234012943
		 112 990.00000000000011 113 990.00000000000011 114 990.00000000000011 115 990.00000000000011
		 116 990.00000000000011 117 990.00000000000011 118 990.00000000000011 119 990.00000000000011
		 120 990.00000000000011 121 990.00000000000011 122 990.00000000000011 123 990.00000000000011
		 127 360 128 363.72200791868869 129 367.77869257689497 130 372.54413822725525 131 378.39797037551511
		 132 385.70216342461509 133 394.75732625215232 134 405.72212157870956 135 418.59543495812699
		 136 433.25144837733677 137 449.4679248011841 138 466.90753250131155 139 485.05282530103403
		 140 503.42278100585924 141 521.45271589664526 142 538.61227888384963 143 554.40988327026366
		 144 568.63652486258786 145 581.13817383066828 146 591.8517355148939 147 600.82101395104849
		 148 608.19557554252776 149 614.22586048616688 150 619.20259162186608 151 623.39339987499216
		 152 626.97665628586333 153 630 154 631.78926865433664 155 634.80128156887747 156 635.96393094487098
		 157 635.65693588874456 158 634.95074078724667 159 633.97718915809583 160 632.81968359162204
		 161 631.61328922038172 162 630.48552495995341 163 630 164 630 165 630 166 630 167 630
		 168 630 169 630 170 630 171 630 172 630 173 630 174 630 175 630;
createNode animCurveTA -n "J_root_rotateY";
	rename -uid "CDF1C1BF-4F5C-8429-12B6-C1AC5EE114DE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.2719064596234537 3 2.5817187073401038
		 4 4.0942879929315472 5 6.0866959604927056 6 8.7353938638525346 7 11.495204861730134
		 8 13.416512268066406 9 13.775955516581632 10 12.445513029925273 11 10.182508689509767
		 12 7.7750491200369254 13 4.6453675977928341 14 1.4861307473109713 15 0 16 0 17 0
		 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0
		 38 0 39 -3.9582413486590986 40 -8.2919539486413196 41 -12.575359592437731 42 -16.296930368741354
		 43 -19.066019021146957 44 -20.979157437399131 45 -22.113656422932948 46 -22.285498405425731
		 47 -21.425937499999996 48 -19.164555075630851 49 -15.805248937864688 50 -11.987212146577363
		 51 -7.2095190628986003 52 -1.9007392378826851 53 2.5442187500000104 54 4.6114353741496519
		 55 2.641056122449013 56 0 57 0.31822630180981393 58 0.99392394549992824 59 1.6938312696102915
		 60 1.9908313237404334 61 1.8536455277423471 62 1.5502026931866497 63 1.1161104761240448
		 64 0.63752603336256619 65 0.18730077626753802 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 3.0251371530124138 82 6.163370999058797 83 9.3939727299220053
		 84 12.687259320162582 85 16.005154569142107 86 19.683687460570219 87 23.977185096976005
		 88 28.458542214013356 89 32.430248334933275 90 35.17225208294159 91 35.976985664367682
		 92 32.556241885230811 93 25.157244565795288 94 17.30821477399574 95 11.944125577965545
		 96 10.042512306680539 97 9.8310791015625032 98 9.9301872708067602 99 9.3406413125797112
		 100 6.6844834183672095 101 3.0117993197278392 102 0 103 -0.33691799346642265 104 -1.1066634142432554
		 105 -2.0391758160688478 106 -2.7950533792202168 107 -2.9494199201230544 108 -2.6285211995177193
		 109 -1.9942393480904441 110 -1.2044831380515664 111 -0.4153582811833989 112 0 113 0
		 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0 122 0 123 0 127 0 128 2.0023269472645135
		 129 4.0730241736700741 130 6.1979262976257266 131 8.3588236017944695 132 10.533951063924084
		 133 12.798909977749496 134 15.41594386527651 135 18.232637230228391 136 20.782657407215662
		 137 22.535453846150514 138 22.83207585521539 139 21.516307791641786 140 18.858961822509784
		 141 15.265152274196263 142 11.140196425429023 143 5.8229766258874056 144 -0.62092684870779802
		 145 -6.8833796044941158 146 -11.836727138508362 147 -14.698183726615641 148 -15.508817645262699
		 149 -14.869463825626013 150 -13.326572612191926 151 -10.175960379713873 152 -4.5873868410121101
		 153 0 154 0 155 0 156 0 157 0 158 0 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0
		 167 0 168 0 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateX";
	rename -uid "2932A2F7-4B89-70FB-F236-5DBC33A970F0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0.16961333010336826 3 0.66402904580842825
		 4 1.5583062169128272 5 3.100249475852983 6 5.5785788704723513 7 8.8799335579289647
		 8 12.109553337097166 9 13.952188932231634 10 13.764074146888186 11 12.109057895753823
		 12 9.7949242176906601 13 6.2174479415063004 14 2.0534835680052792 15 0 16 0 17 0
		 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0
		 38 0 39 0.56794383812351423 40 2.5341436334471052 41 6.3658334350585779 42 12.235951325668116
		 43 19.455823514811261 44 26.346375257663983 45 30.182906423266285 46 27.346956213241395
		 47 18.550102729797331 48 7.0291101380084697 49 -2.4443914778554685 50 -7.1124163762160686
		 51 -6.0848941383149597 52 -1.4778651707527954 53 3.6369812822342049 54 6.2087772627062927
		 55 3.5569299766759612 56 0 57 0.42436114839026418 58 1.3193310259520832 59 2.2302478520283264
		 60 2.6091684464116889 61 2.4352147646144946 62 2.0466120681158539 63 1.4810407159579366
		 64 0.84942663941532692 65 0.24998908441760834 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 0.18956649638747844 82 0.7085155276409385 83 1.5871181701002659
		 84 2.901168605671741 85 4.7838514303886068 86 7.5165778517455477 87 11.333902742676031
		 88 16.081691403893572 89 21.212086059699235 90 25.898171565293801 91 29.170948474884085
		 92 28.633735753913562 93 23.863236446743294 94 17.751214269353692 95 13.282745381897961
		 96 11.918590946713223 97 12.205147949732964 98 12.720849369668473 99 12.209482917365865
		 100 8.8499585617340859 101 4.0361209247742584 102 0 103 -0.44959703698329689 104 -1.4734150434580742
		 105 -2.701623965908075 106 -3.6811153119257116 107 -3.8783719115950688 108 -3.4671224543385444
		 109 -2.6434863250499121 110 -1.6035180841088268 111 -0.55435092803991337 112 0 113 0
		 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0 122 0 123 0 127 0 128 -0.15106594222427039
		 129 -0.6473590752447701 130 -1.6069710067127603 131 -3.1945910473583616 132 -5.5934289957678969
		 133 -9.0110447847067174 134 -13.699614595944112 135 -19.325758703395906 136 -24.683875547441364
		 137 -27.879440281920026 138 -26.733105769881519 139 -21.273875117910091 140 -13.167585990905815
		 141 -4.9506224458209021 142 1.1080997627510216 143 3.1687154893602525 144 0.61402123022425403
		 145 -5.1250406232070223 146 -11.510523324984456 147 -16.235141116981847 148 -18.441946597190626
		 149 -18.511885557237242 150 -17.093584703280232 151 -13.298076437912703 152 -6.0807155098344303
		 153 0 154 0 155 0 156 0 157 0 158 0 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0
		 167 0 168 0 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateY";
	rename -uid "6BE87879-4E44-9356-1DBB-728159D6AC51";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.0811583024405991e-06 2 1.9291781530482597
		 3 4.6651809590986364 4 8.9023904165387773 5 15.902273933711765 6 26.410310923829531
		 7 38.366317054240376 8 46.814238433837893 9 48.678618375128934 10 47.120016926169157
		 11 42.71711164654463 12 38.058629557366821 13 36.259192737045169 14 38.535436659463102
		 15 41.945831298828125 16 40.016250185649092 17 36.579160603052308 18 35.730471359252924
		 19 35.847818299179451 20 37.122321563065995 21 38.9543721793152 22 40.904152874728226
		 23 42.701188917453102 24 43.645831298828128 25 43.59457002649615 26 43.446969075479259
		 27 43.220831298828124 28 42.943432249845017 29 42.648230347811236 30 42.370831298828122
		 31 42.144693522176993 32 41.997092571160103 33 41.945831298828125 34 41.945831298828125
		 38 -1.0811583024405991e-06 39 24.287168958215332 40 48.163101250446765 41 72.288227233886658
		 42 98.117534195802335 43 127.77846142287504 44 162.82223873784588 45 202.09687909763443
		 46 239.30496424088608 47 265.63655761718758 48 275.38453440789556 49 267.12304170625453
		 50 243.97032162711722 51 210.97342225858497 52 174.68965117497342 53 138.48997695922841
		 54 103.84331225414584 55 69.635907499014323 56 41.945831298828125 57 40.416588994586149
		 58 37.845562016995316 59 39.918806057538589 60 41.927071986457861 61 40.742322964725112
		 62 38.292777345819758 63 37.707319264169065 64 40.363047134866378 65 42.71310161839601
		 66 43.634238406720442 67 43.543383987353643 68 43.371520634710002 69 43.137272409783151
		 70 42.866023742479605 71 42.587168634758449 72 42.330925364424061 73 42.12506186584119
		 74 41.991886643382585 75 41.945831298828125 76 41.945831298828125 80 -1.0811583024405991e-06
		 81 2.0930931468896183 82 3.8319068229924715 83 5.7402070122960396 84 8.5072758112171503
		 85 12.998229157700695 86 19.990526231191946 87 29.462168615973074 88 40.830084964150593
		 89 53.272087935592616 90 65.783755337726774 91 77.229463623047053 92 88.208367909231498
		 93 98.107755615042066 94 97.13568108663101 95 96.636839020804359 96 93.058650861388372
		 97 86.872636500837032 98 78.412777901009761 99 67.780845486511126 100 53.238148407628309
		 101 41.872171131084031 102 41.945831298828125 103 40.982581572318821 104 38.752146613691735
		 105 35.99706832571065 106 37.732046624760933 107 39.34054392600062 108 37.846485818428405
		 109 37.14337725296172 110 39.827710470553278 111 42.365548259040636 112 43.645831298828128
		 113 43.604229337679008 114 43.483495744046827 115 43.295448763276724 116 43.05849574404683
		 117 42.795831298828126 118 42.533166853609423 119 42.296213834379522 120 42.108166853609418
		 121 41.987433259977244 122 41.945831298828125 123 41.945831298828125 127 -1.0811583024405991e-06
		 128 18.623932577569676 129 36.924542981974533 130 55.041558219436432 131 73.306502938712811
		 132 92.264398862489927 133 112.68932433076324 134 135.37455057846896 135 160.68143137711721
		 136 188.34985296692042 137 217.23101262533052 138 244.77042032386379 139 268.23171411876683
		 140 284.97281982421867 141 292.94878513199041 142 291.47992452455901 143 280.80763718784721
		 144 263.40636670001231 145 241.50032300267077 146 216.88770854898172 147 190.86785037656256
		 148 164.26548984175469 149 137.71062469084492 150 111.62489454474088 151 85.811135292537855
		 152 60.983547352222438 153 41.945831298828125 154 40.374414521230484 155 45.880082320104982
		 156 50.110179110067357 157 48.851008362309429 158 46.092974845194156 159 42.317975220753127
		 160 40.688808859432626 161 41.974702665932334 162 43.130356239851643 163 43.636337501119485
		 164 43.636337501119485 165 43.561654836545181 166 43.418925389883476 167 43.220831298828124
		 168 42.98497409269099 169 42.732310719279667 170 42.485291428116689 171 42.265864967248199
		 172 42.093528340659532 173 41.983594413909906 174 41.945831298828125 175 41.945831298828125;
createNode animCurveTL -n "J_root_translateZ";
	rename -uid "46C4BDDF-484A-E9D1-DA69-E6BC0F16491E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 6.4731622794910546 3 14.035213382597032
		 4 21.909821843997779 5 29.281009457796792 6 35.746765802101052 7 40.601043245757985
		 8 43.179789276123046 9 43.226049218458044 10 40.525728798128959 11 36.558987939494997
		 12 32.960451088433992 13 29.72112044395006 14 25.337493098056584 15 22.499698638916016
		 16 21.038087520308739 17 17.956842263640588 18 15.439415683746336 19 14.221392020192376
		 20 13.283628566374487 21 12.596943909810513 22 12.088647314628371 23 11.715505221402871
		 24 11.499698638916016 25 11.650467086951245 26 12.08458753111857 27 12.749698638916016
		 28 13.56557819474869 29 14.433819083083341 30 15.249698638916016 31 15.914809746713461
		 32 16.348930190880786 33 16.499698638916016 34 16.499698638916016 38 0 39 -3.1573061533838431
		 40 -7.4087430918250679 41 -12.671815223693836 42 -18.179672029715519 43 -21.990231395273682
		 44 -20.539534808561104 45 -9.1692070669193235 46 17.932150151975186 47 58.334572753906386
		 48 106.76644984145288 49 155.90501621435712 50 198.9061252127149 51 231.64444142256596
		 52 255.34462042674906 53 271.67941589355473 54 283.04650655409176 55 291.52079646265031
		 56 296.49969482421875 57 297.51035403809084 58 299.66834088006084 59 302.12586301604773
		 60 304.4585543714096 61 306.75229678929435 62 309.03595333845436 63 311.08889121662077
		 64 312.77787552614268 65 314.0398045398029 66 314.45877873442691 67 314.13811607783822
		 68 313.531539539096 69 312.70478109817765 70 311.74743286063574 71 310.76323836279636
		 72 309.85885034985148 73 309.13227329602955 74 308.66224309911684 75 308.49969482421875
		 76 308.49969482421875 80 0 81 5.0427911448351628 82 10.926358613934724 83 17.392330066184329
		 84 24.0795499291991 85 30.522643385527591 86 36.56538556574111 87 42.091662574762928
		 88 46.515917468616351 89 49.277115424579421 90 50.189442359285017 91 49.444116271972632
		 92 47.124482571156463 93 42.861050370750029 94 36.548793971533449 95 28.954903152153211
		 96 20.242965577766263 97 10.179188975445919 98 -0.33900867070574758 99 -10.3428949212852
		 100 -19.542607048686037 101 -26.923243512481058 102 -31.500301361083984 103 -32.631376868390745
		 104 -35.509859159727178 105 -39.551894161547594 106 -43.743864792523347 107 -46.559433802463538
		 108 -48.203778316619832 109 -49.14104519729991 110 -49.711250735550905 111 -50.177881051478735
		 112 -50.500301361083984 113 -50.328999168117022 114 -49.831860841396299 115 -49.057549744107639
		 116 -48.081860841396299 117 -47.000301361083984 118 -45.91874188077167 119 -44.943052978060329
		 120 -44.16874188077167 121 -43.671603554050947 122 -43.500301361083984 123 -43.500301361083984
		 127 0 128 -1.530949244010444 129 -3.5733967462433576 130 -6.1333620081534637 131 -9.1128762620054928
		 132 -12.228370615196855 133 -14.897855117082472 134 -16.122275353277345 135 -14.4731857932778
		 136 -8.3490669459262605 137 3.8467821711530465 138 23.508973495706911 139 50.294666750553475
		 140 83.631980041503681 141 121.585162971833 142 161.15461329833286 143 199.02980807942143
		 144 232.72190074231466 145 260.69949281606392 146 282.83599877625295 147 300.19325364090275
		 148 314.06669998844148 149 325.34350747410991 150 334.5541747431526 151 342.25741572917758
		 152 348.67294260859728 153 352.49969482421875 154 355.86897188838503 155 361.93185352850873
		 156 365.95159125981615 157 368.2863708379316 158 370.32524100009022 159 372.09859947559056
		 160 373.57587987692176 161 374.8034163535944 162 375.84901470312934 163 376.45501812911925
		 164 376.45501812911925 165 376.10357029582843 166 375.43190231153807 167 374.49969482421875
		 168 373.38977856004402 169 372.20077444987305 170 371.03833072675314 171 370.0057356167838
		 172 369.19473972695477 173 368.67740360107416 174 368.49969482421875 175 368.49969482421875;
createNode animCurveTA -n "J_shoulder_L_rotateX";
	rename -uid "255504C0-416E-5654-EB98-5B81640BE4AE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -32.464382171630859 2 -32.970929779156535
		 3 -34.122872727734702 4 -35.163006594125918 5 -35.251879190624983 6 -34.806014384542188
		 7 -34.302973536043758 8 -33.454993591308593 9 -32.684015011699827 10 -34.966109578932219
		 11 -40.010346297098664 12 -42.41724299121389 13 -40.503763494491579 14 -37.863716180061807
		 15 -36.158260345458984 16 -35.258705499507947 17 -35.312822325803793 18 -33.549294017791738
		 19 -26.651779610132682 20 -15.936661620149804 21 -3.378204381829371 22 7.7317467747701549
		 23 14.882066150100856 24 16.272758483886719 25 16.272758483886719 26 16.272758483886719
		 27 16.272758483886719 28 16.272758483886719 29 16.272758483886719 30 16.272758483886719
		 31 16.272758483886719 32 16.272758483886719 33 16.272758483886719 34 16.272758483886719
		 38 -49.894138336181641 39 -55.234834412685061 40 -58.979050937555286 41 -62.149650726318356
		 42 -64.773307136535635 43 -63.752475393903509 44 -56.700021100686534 45 -47.528057045242377
		 46 -39.357055050953704 47 -32.460479812622054 48 -25.642217068146692 49 -19.071985290936055
		 50 -14.030489288159783 51 -16.448959669829627 52 -26.308080931332576 53 -35.469675750732435
		 54 -38.409658272918378 55 -35.745790263643087 56 -34.237766265869141 57 -32.727373098461001
		 58 -32.651250392336422 59 -34.071962306937387 60 -33.882831552834723 61 -25.826244707594114
		 62 -10.525446236758004 63 4.8430734450503525 64 13.691836032313926 65 16.048776340667082
		 66 16.272758483886719 67 16.272758483886719 68 16.272758483886719 69 16.272758483886719
		 70 16.272758483886719 71 16.272758483886719 72 16.272758483886719 73 16.272758483886719
		 74 16.272758483886719 75 16.272758483886719 76 16.272758483886719 80 -82.836860656738281
		 81 -72.637491544762426 82 -59.083804089114786 83 -47.648753525214751 84 -39.423386703445821
		 85 -35.974852169093644 86 -37.947917282750112 87 -43.519452605779627 88 -50.661892023938172
		 89 -57.427964861136672 90 -62.229242658148202 91 -64.06206787872317 92 -58.590606029251191
		 93 -48.865809980152576 94 -43.449885409003244 95 -42.489071088690331 96 -40.482192540790003
		 97 -36.70090185070044 98 -33.805163941602331 99 -32.92858599951802 100 -33.037444360557885
		 101 -33.378740415822897 102 -33.601936340332031 103 -33.09205727767943 104 -32.471885376969148
		 105 -31.974171426656291 106 -31.57918769913142 107 -30.359065191103578 108 -25.718482764550707
		 109 -18.178917058905981 110 -10.377246017820964 111 -4.7484837235282482 112 -3.4431130886077881
		 113 -3.4431130886077881 114 -3.4431130886077881 115 -3.4431130886077881 116 -3.4431130886077881
		 117 -3.4431130886077881 118 -3.4431130886077881 119 -3.4431130886077881 120 -3.4431130886077881
		 121 -3.4431130886077881 122 -3.4431130886077881 123 -3.4431130886077881 127 -42.605960845947266
		 128 -42.473914560493157 129 -41.646283434225587 130 -40.292308116186227 131 -38.481111281044647
		 132 -36.374357452395834 133 -33.869985912527355 134 -30.44549212511544 135 -26.122062314833936
		 136 -21.43692634882246 137 -16.992663962962702 138 -13.531610855014543 139 -11.541003767081673
		 140 -11.226188705444335 141 -12.141915960751826 142 -12.924376340850676 143 -14.673775257962093
		 144 -18.521712286655589 145 -22.680447734519756 146 -25.525409918950533 147 -26.723312471840654
		 148 -28.715269349789143 149 -32.950478366937034 150 -37.152421409032819 151 -38.185859712224435
		 152 -35.776685640510252 153 -34.237766265869141 154 -31.931218031682139 155 -32.907581246603101
		 156 -34.141875341817624 157 -31.219825710881306 158 -24.831131007750852 159 -17.123205176269582
		 160 -10.290472103422241 161 -5.8498807359775702 162 -3.7379430629878563 163 -3.4431130886077881
		 164 -3.4431130886077881 165 -3.4431130886077881 166 -3.4431130886077881 167 -3.4431130886077881
		 168 -3.4431130886077881 169 -3.4431130886077881 170 -3.4431130886077881 171 -3.4431130886077881
		 172 -3.4431130886077881 173 -3.4431130886077881 174 -3.4431130886077881 175 -3.4431130886077881;
createNode animCurveTA -n "J_shoulder_L_rotateY";
	rename -uid "7989A784-4ECA-91C2-2325-948CAE2826CB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -6.8987360000610352 2 -5.7270093140699423
		 3 -2.9163929295292017 4 0.4036878486935328 5 3.4657242637191494 6 6.9388782007779382
		 7 10.84324575472851 8 14.234652351379394 9 19.318793928415598 10 28.192453231834218
		 11 33.322541669315221 12 34.569754062204943 13 33.782680350201481 14 31.630428333233819
		 15 29.8157958984375 16 24.153473524232304 17 15.15905205308173 18 9.5941236934661838
		 19 9.0978768495491575 20 11.050987745978395 21 14.459114264105049 22 17.480188572546247
		 23 19.085371199919251 24 19.338581085205078 25 19.338581085205078 26 19.338581085205078
		 27 19.338581085205078 28 19.338581085205078 29 19.338581085205078 30 19.338581085205078
		 31 19.338581085205078 32 19.338581085205078 33 19.338581085205078 34 19.338581085205078
		 38 0.31568926572799688 39 -3.3320060109264991 40 -7.003534902563719 41 -10.694357490539542
		 42 -13.227406897703805 43 -14.266766861746504 44 -13.372786432756051 45 -10.519099781788924
		 46 -7.3645221390539675 47 -5.1779274177551216 48 -3.6153667041957394 49 -2.1452590579892283
		 50 -0.17015601325191806 51 8.9390293133422958 52 20.917676844051854 53 27.516880645751961
		 54 27.693638599953655 55 19.748068749695534 56 9.7648000717163086 57 8.6738166327914481
		 58 10.832066358214343 59 14.871008756768937 60 18.687197200557815 61 20.582956151066995
		 62 23.40709491117633 63 25.698643026648735 64 23.379719504288285 65 20.09441020255186
		 66 19.338581085205078 67 19.338581085205078 68 19.338581085205078 69 19.338581085205078
		 70 19.338581085205078 71 19.338581085205078 72 19.338581085205078 73 19.338581085205078
		 74 19.338581085205078 75 19.338581085205078 76 19.338581085205078 80 -12.904953956604004
		 81 -14.517782656961558 82 -11.611250584920247 83 -6.9737812170813216 84 -2.2680378848926432
		 85 1.1711779100859039 86 3.1192471336307213 87 5.1135340599306698 88 7.7299775654787561
		 89 10.688395111343464 90 13.297242744368059 91 14.653110675811787 92 17.794352983770576
		 93 25.237453783401634 94 32.083991651580348 95 34.596486099097184 96 34.023456874764712
		 97 31.442675546646157 98 25.681680828683252 99 18.682843712682555 100 11.225696341438301
		 101 4.4585472181933197 102 -0.61368083953857422 103 -3.3231255847953949 104 -5.9846182987252812
		 105 -8.3441664770379464 106 -10.071720331821316 107 -10.510965319442523 108 -8.9697590236128928
		 109 -5.5047302580561999 110 -1.3542309825903811 111 1.8601641153359065 112 2.6319193840026855
		 113 2.6319193840026855 114 2.6319193840026855 115 2.6319193840026855 116 2.6319193840026855
		 117 2.6319193840026855 118 2.6319193840026855 119 2.6319193840026855 120 2.6319193840026855
		 121 2.6319193840026855 122 2.6319193840026855 123 2.6319193840026855 127 -4.6785950660705575
		 128 -4.3991206692359901 129 -4.583185908811636 130 -5.0905291514757574 131 -5.8661289470173452
		 132 -6.1096163390189639 133 -5.5224221304352987 134 -4.6762287411203207 135 -3.8802959216772335
		 136 -2.9189080508095882 137 -1.6047026064687002 138 0.34857241239918418 139 3.4454377293586638
		 140 7.1846726455688232 141 10.351271008474475 142 11.790703751122054 143 10.028045034323418
		 144 6.267235260111141 145 2.5433016571635529 146 0.19025315562977119 147 2.1587738052068617
		 148 10.751930699981013 149 20.993419068110359 150 27.300123369452944 151 27.035421243644109
		 152 19.426126413988438 153 9.7648000717163086 154 10.360203733526058 155 15.655425681639677
		 156 18.248601168137821 157 16.616432251600983 158 13.631504440572806 159 10.517408094134485
		 160 7.5284650000990903 161 4.7833295436659631 162 2.9467235509980223 163 2.6319193840026855
		 164 2.6319193840026855 165 2.6319193840026855 166 2.6319193840026855 167 2.6319193840026855
		 168 2.6319193840026855 169 2.6319193840026855 170 2.6319193840026855 171 2.6319193840026855
		 172 2.6319193840026855 173 2.6319193840026855 174 2.6319193840026855 175 2.6319193840026855;
createNode animCurveTA -n "J_shoulder_L_rotateZ";
	rename -uid "BE64EC3D-4D8F-CA2B-0651-898CA5D993F9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 6.9747138023376465 2 6.9209922126264747
		 3 6.5833348186182103 4 5.7109097638190045 5 4.1585689759462223 6 2.5109730845110168
		 7 1.2662981105360913 8 0.44915666198730625 9 -0.15394799323215302 10 -0.12505325673366308
		 11 2.0751827706184667 12 4.8457262649514874 13 7.3316341188363223 14 9.9639535006374658
		 15 11.057678222656252 16 11.106383624590352 17 10.771585005406703 18 8.4017714080810482
		 19 3.4264502602617899 20 -2.3033738339457632 21 -7.0006254828307686 22 -9.6374761537262561
		 23 -10.714283152443388 24 -10.986092805862427 25 -10.714709599399013 26 -9.9332927998978278
		 27 -8.7360928058624268 28 -7.267509605363613 29 -5.7046760063612414 30 -4.2360928058624268
		 31 -3.0388928118270266 32 -2.2574760123258399 33 -1.9860928058624268 34 -1.9860928058624268
		 38 18.157266616821289 39 20.350801767334033 40 20.686339962749258 41 19.975575256347653
		 42 18.73277525748545 43 15.838281380872148 44 10.305666046136089 45 4.4598700914634151
		 46 -0.072790041661786375 47 -3.2198592948913634 48 -5.1173396484561833 49 -5.873849848894646
		 50 -5.579090528543504 51 -2.7891998542185288 52 1.9849230310772601 53 7.2196572685241795
		 54 10.382262394331748 55 10.800601193873446 56 11.034813880920412 57 10.507509718990562
		 58 10.144399388178108 59 10.027478460362266 60 8.6310378915843486 61 2.4293258543898313
		 62 -6.1980380140745623 63 -9.8621640523530196 64 -10.842973724576314 65 -11.776853754199411
		 66 -11.917899322876039 67 -11.383461561894874 68 -10.372500663991135 69 -8.9945699291272767
		 70 -7.3989895332240883 71 -5.7586653701584334 72 -4.2513520152502942 73 -3.0403902588804597
		 74 -2.2570065973592537 75 -1.9860928058624268 76 -1.9860928058624268 80 33.016719818115234
		 81 27.248980551759836 82 19.590875147634449 83 12.952325076337919 84 7.8917023698788844
		 85 5.0203150069755651 86 4.5421355274821513 87 5.8934857003316754 88 8.7082682234154696
		 89 12.360007217100017 90 15.686396695391389 91 17.211667308807396 92 13.354344835759553
		 93 6.0169531816442205 94 1.1267685602611852 95 0.4955072765200379 96 1.2422241664862126
		 97 2.1852748577855801 98 4.2380189491723073 99 6.6751754013930888 100 9.0281242834316142
		 101 10.720991869102166 102 11.291614532470703 103 10.120866958247884 104 8.3018272425661657
		 105 6.1148941854313561 106 3.8087372022765695 107 1.3436472120668581 108 -2.081410485227047
		 109 -5.8143847103363786 110 -8.7378996578745785 111 -10.439252924465203 112 -10.881493151187897
		 113 -10.61230399081124 114 -9.8310866202501082 115 -8.6143120387965002 116 -7.0810866202501082
		 117 -5.3814931511878976 118 -3.6818996821256875 119 -2.148674263579295 120 -0.93189968212568641
		 121 -0.15068231156455247 122 0.11850684881210327 123 0.11850684881210327 127 10.120256423950195
		 128 10.114720577885294 129 9.4710507560299213 130 8.2603782134629249 131 6.4936276501333765
		 132 4.3905204583111193 133 2.0209738802401551 134 -0.60804980975577383 135 -3.3211324222270964
		 136 -5.8454633373068372 137 -7.9548172315404635 138 -9.4395416454011229 139 -9.9581134612164881
		 140 -9.5881985950470003 141 -8.742335107796853 142 -7.8599471655743329 143 -6.5764187750671841
		 144 -4.5085991867235018 145 -2.1332886361557453 146 0.063907442592785912 147 1.9831983100032486
		 148 4.1861774963372316 149 6.8357043775792325 150 9.3635754567958038 151 10.828773449996689
		 152 10.953609199873236 153 11.034813880920412 154 10.358088734154355 155 10.635241263807339
		 156 10.29288430623237 157 7.09501681476402 158 2.1730599660826053 159 -2.8035964885543452
		 160 -6.7292114079910705 161 -9.4748611458744545 162 -11.178831676819533 163 -11.814478108538667
		 164 -11.814478108538667 165 -11.287306358602413 166 -10.279804382166855 167 -8.8814931511878985
		 168 -7.2166187549257845 169 -5.4331125896693564 170 -3.6894470049895283 171 -2.1405543400354969
		 172 -0.92406050529192751 173 -0.14805631647105333 174 0.11850684881210327 175 0.11850684881210327;
createNode animCurveTA -n "J_shoulder_R_rotateX";
	rename -uid "C3A43071-4460-9FBD-7A0D-69884209AF7A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -51.954307556152344 2 -53.038282693564483
		 3 -59.004616077734504 4 -68.4424311093765 5 -72.234730304497432 6 -71.799705715179456
		 7 -71.816190259446898 8 -73.890581848144521 9 -77.589289769289451 10 -85.953724621857091
		 11 -104.31640304837907 12 -103.72382036794937 13 -81.049159347534243 14 -37.393567804482544
		 15 -18.316011428833008 16 -18.316011428833008 17 -18.316011428833008 18 -18.316011428833008
		 19 -18.316011428833008 20 -18.316011428833008 21 -18.316011428833008 22 -18.316011428833008
		 23 -18.316011428833008 24 -18.316011428833008 25 -18.316011428833008 26 -18.316011428833008
		 27 -18.316011428833008 28 -18.316011428833008 29 -18.316011428833008 30 -18.316011428833008
		 31 -18.316011428833008 32 -18.316011428833008 33 -18.316011428833008 34 -18.316011428833008
		 38 -51.954307556152344 39 -53.261428361302329 40 -54.34634673334628 41 -55.160645294189457
		 42 -55.625506743113199 43 -56.030895655606066 44 -58.15682281653735 45 -63.968480529785182
		 46 -70.670052880225541 47 -69.635035400390606 48 -59.964337831905915 49 -49.445918941458878
		 50 -44.730787015597045 51 -49.666483896970746 52 -58.97883829980961 53 -66.709654083251962
		 54 -69.338695124308273 55 -68.309747037848638 56 -70.41064453125 57 -61.257046594535353
		 58 -52.713255637648949 59 -50.426847557632286 60 -50.557432263559214 61 -47.308314436036717
		 62 -40.95886522441657 63 -32.581397907826393 64 -24.390213975541489 65 -19.313474880736699
		 66 -18.316011428833008 67 -18.316011428833008 68 -18.316011428833008 69 -18.316011428833008
		 70 -18.316011428833008 71 -18.316011428833008 72 -18.316011428833008 73 -18.316011428833008
		 74 -18.316011428833008 75 -18.316011428833008 76 -18.316011428833008 80 -51.954307556152344
		 81 -51.49774734356938 82 -49.437632323844085 83 -46.755650078374458 84 -44.872903758344201
		 85 -46.903263499435099 86 -47.784266498137484 87 -50.463775636296788 88 -54.525036472502279
		 89 -58.778359491685592 90 -63.050722594475438 91 -67.222334579467841 92 -72.180064409791086
		 93 -78.19522900088289 94 -83.367338932468698 95 -85.455722347136231 96 -82.156381082804117
		 97 -75.79193704128275 98 -69.887752944420825 99 -64.260196077395406 100 -51.314710270525829
		 101 -33.903088832324599 102 -18.316011428833008 103 -18.316011428833008 104 -18.316011428833008
		 105 -18.316011428833008 106 -18.316011428833008 107 -17.757850129847682 108 -14.5510498334316
		 109 -9.6504180988001558 110 -5.3745211456868027 111 -2.9215056101988033 112 -2.4670684337615967
		 113 -2.4670684337615967 114 -2.4670684337615967 115 -2.4670684337615967 116 -2.4670684337615967
		 117 -2.4670684337615967 118 -2.4670684337615967 119 -2.4670684337615967 120 -2.4670684337615967
		 121 -2.4670684337615967 122 -2.4670684337615967 123 -2.4670684337615967 127 -51.954307556152344
		 128 -56.453526051385033 129 -60.11880865529605 130 -63.076542662463233 131 -65.463110051307538
		 132 -67.440250074457936 133 -68.83738129636869 134 -68.809578851193805 135 -68.211200294650325
		 136 -68.344837277548649 137 -69.219118661101987 138 -69.655654907226562 139 -69.655654907226562
		 140 -69.655654907226562 141 -69.655654907226562 142 -69.655654907226562 143 -72.521132134846283
		 144 -78.404396484816147 145 -84.149316981283206 146 -87.80007412292521 147 -87.560520464222463
		 148 -82.160163781419087 149 -71.697611710188141 150 -56.751667603862302 151 -37.167911439405096
		 152 -15.169565559762091 153 -2.4670684337615967 154 -6.0294999513150733 155 -14.144309644428219
		 156 -18.316011428833008 157 -18.316011428833008 158 -18.316011428833008 159 -18.316011428833008
		 160 -18.316011428833008 161 -18.316011428833008 162 -18.316011428833008 163 -18.316011428833008
		 164 -18.316011428833008 165 -18.316011428833008 166 -18.316011428833008 167 -18.316011428833008
		 168 -18.316011428833008 169 -18.316011428833008 170 -18.316011428833008 171 -18.316011428833008
		 172 -18.316011428833008 173 -18.316011428833008 174 -18.316011428833008 175 -18.316011428833008;
createNode animCurveTA -n "J_shoulder_R_rotateY";
	rename -uid "82968A38-496F-6B0C-4D53-3690AB6B18B9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -11.925918579101562 2 -12.323830593550287
		 3 -12.188624771157089 4 -15.024101238828534 5 -18.602339869055616 6 -20.881551669154849
		 7 -22.758333139200602 8 -22.388108825683595 9 -17.018259316120012 10 -5.1805448175644511
		 11 6.9964962408047944 12 6.1960280318795427 13 4.2341525682764489 14 -4.2866955886312743
		 15 -15.882076263427734 16 -15.882076263427734 17 -15.882076263427734 18 -15.882076263427734
		 19 -15.882076263427734 20 -15.882076263427734 21 -15.882076263427734 22 -15.882076263427734
		 23 -15.882076263427734 24 -15.882076263427734 25 -15.882076263427734 26 -15.882076263427734
		 27 -15.882076263427734 28 -15.882076263427734 29 -15.882076263427734 30 -15.882076263427734
		 31 -15.882076263427734 32 -15.882076263427734 33 -15.882076263427734 34 -15.882076263427734
		 38 -11.925918579101562 39 -11.803177454848679 40 -12.201857315050502 41 -12.810951671600339
		 42 -13.290803430080413 43 -13.7645412808385 44 -14.406427310406757 45 -14.644475987233273
		 46 -16.508186936493637 47 -16.470080566406242 48 -12.421402234096922 49 -9.8320340728200204
		 50 -10.053638596262255 51 -11.503511739625003 52 -14.028909824523783 53 -15.805864601135257
		 54 -18.741994948510456 55 -29.956727729174421 56 -40.463539123535156 57 -35.982520069380143
		 58 -25.888536345374796 59 -15.322079958526476 60 -10.633028790467453 61 -11.881931091055577
		 62 -14.134907665348377 63 -15.945596539131232 64 -16.534152535248776 65 -16.076450024417468
		 66 -15.882076263427734 67 -15.882076263427734 68 -15.882076263427734 69 -15.882076263427734
		 70 -15.882076263427734 71 -15.882076263427734 72 -15.882076263427734 73 -15.882076263427734
		 74 -15.882076263427734 75 -15.882076263427734 76 -15.882076263427734 80 -11.925918579101562
		 81 -12.322306037630353 82 -12.318183171266602 83 -9.8539310676260321 84 2.4391292805472569
		 85 11.436372320769969 86 0.68949635119409503 87 -13.814345200319591 88 -22.493710653185961
		 89 -28.067936717623724 90 -32.050174704705121 91 -34.984706237793013 92 -38.367465184954483
		 93 -42.119835683310036 94 -44.741376170385415 95 -45.628599484560425 96 -43.508969222993329
		 97 -38.200025256156998 98 -31.759734644816874 99 -26.396523901168134 100 -22.510466873205335
		 101 -19.314385356225067 102 -15.882076263427734 103 -15.882076263427734 104 -15.882076263427734
		 105 -15.882076263427734 106 -15.882076263427734 107 -16.421077282628179 108 -20.008527392051587
		 109 -27.538067218858153 110 -36.000960015919759 111 -41.752316314314484 112 -42.994422912597656
		 113 -42.994422912597656 114 -42.994422912597656 115 -42.994422912597656 116 -42.994422912597656
		 117 -42.994422912597656 118 -42.994422912597656 119 -42.994422912597656 120 -42.994422912597656
		 121 -42.994422912597656 122 -42.994422912597656 123 -42.994422912597656 127 -11.925918579101562
		 128 -10.538188062205615 129 -9.5119763121049417 130 -8.8324934657921581 131 -8.5093063559475404
		 132 -8.5203882849338104 133 -9.0840715657934847 134 -10.846428328819009 135 -13.003432260454908
		 136 -14.691627883843012 137 -15.927298975738941 138 -16.382118225097656 139 -16.382118225097656
		 140 -16.382118225097656 141 -16.382118225097656 142 -16.382118225097656 143 -16.654228583199636
		 144 -16.47383723664365 145 -15.428851461509451 146 -14.342665215931371 147 -14.267366859019205
		 148 -15.171835942081046 149 -15.616121163604205 150 -13.410422881796586 151 -13.078314312239863
		 152 -24.349979484517522 153 -42.994422912597656 154 -34.783013578306452 155 -20.694395801823191
		 156 -15.882076263427734 157 -15.882076263427734 158 -15.882076263427734 159 -15.882076263427734
		 160 -15.882076263427734 161 -15.882076263427734 162 -15.882076263427734 163 -15.882076263427734
		 164 -15.882076263427734 165 -15.882076263427734 166 -15.882076263427734 167 -15.882076263427734
		 168 -15.882076263427734 169 -15.882076263427734 170 -15.882076263427734 171 -15.882076263427734
		 172 -15.882076263427734 173 -15.882076263427734 174 -15.882076263427734 175 -15.882076263427734;
createNode animCurveTA -n "J_shoulder_R_rotateZ";
	rename -uid "DDA4AB53-4A2C-025F-A44A-49AE5D89723A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 14.60319709777832 2 14.573528341335805
		 3 12.563681437589477 4 9.1720264156390776 5 10.248360689528441 6 14.16128688562971
		 7 17.495054154780142 8 18.055330619812011 9 10.228390670559689 10 -15.73993517123702
		 11 -52.937939905808364 12 -62.249307702108851 13 -31.393070941901584 14 5.0251136943189909
		 15 17.380582809448242 16 17.591658636697566 17 18.19942725853182 18 19.130582809448242
		 19 20.272814187613985 20 21.488351431282499 21 22.630582809448242 22 23.561738360364664
		 23 24.169506982198925 24 24.380582809448242 25 24.169506982198925 26 23.561738360364664
		 27 22.630582809448242 28 21.488351431282499 29 20.272814187613989 30 19.130582809448242
		 31 18.19942725853182 32 17.591658636697566 33 17.380582809448242 34 17.380582809448242
		 38 14.60319709777832 39 14.756100381340952 40 15.463283925720461 41 16.597287979125976
		 42 17.971104640311129 43 19.332193597036149 44 19.941370158309027 45 18.096656866585466
		 46 14.484205224558561 47 13.285891628265382 48 14.764031670085174 49 17.085775574925162
		 50 17.430113884869073 51 14.6015775669436 52 10.939814037052971 53 8.1019478893280006
		 54 7.5615300271388026 55 12.283938030505423 56 18.896608352661133 57 17.788325847204419
		 58 15.642186284807227 59 15.355125265503501 60 16.521059681021306 61 18.136646746033406
		 62 19.761245950216086 63 21.322661794241554 64 23.12406553462818 65 24.930994548531071
		 66 25.326028023059131 67 24.898477814274202 68 24.089709095951207 69 22.987364508060121
		 70 21.710900191337572 71 20.398640860885045 72 19.192790176958535 73 18.224020771862669
		 74 17.597313842645704 75 17.380582809448242 76 17.380582809448242 80 14.60319709777832
		 81 14.515120109240369 82 14.670028698483289 83 14.976936641338218 84 17.095625877586766
		 85 19.536928938964138 86 19.562353959323175 87 20.357029083799333 88 22.55345644873271
		 89 24.933891267164213 90 26.982285285099742 91 28.528536632537865 92 30.307778248186615
		 93 32.548182415740769 94 34.083102960358325 95 33.910691744239934 96 30.495158790720268
		 97 25.08329408349271 98 20.514131333200325 99 17.6939853925197 100 16.46642166615587
		 101 16.468151134604671 102 17.380582809448242 103 17.600828486120051 104 18.240006334760977
		 105 19.235549174132114 106 20.490006334760977 107 21.928834777878251 108 23.346405723626503
		 109 23.183586645750719 110 20.984019665831184 111 18.781173348276159 112 18.336355209350586
		 113 18.116109532678777 114 17.476931684037851 115 16.481388844666718 116 15.226931684037849
		 117 13.836355209350586 118 12.445778734663325 119 11.191321574034458 120 10.195778734663323
		 121 9.5566008860223945 122 9.3363552093505859 123 9.3363552093505859 127 14.60319709777832
		 128 14.155965665737694 129 14.038291686065017 130 14.206809813631509 131 14.591236469845787
		 132 15.073705879544875 133 15.603866017314298 134 16.304082478737495 135 16.634350815132223
		 136 16.038013387597346 137 15.012730242223892 138 14.971403301026058 139 15.39883225989027
		 140 15.54412317276001 141 15.39883225989027 142 14.971403301026061 143 14.060998028649482
		 144 12.326386261203872 145 9.8131821865810931 146 7.3224777285552918 147 6.0495375516239775
		 148 6.2693825377618655 149 7.2951702900577873 150 9.5701001861222554 151 15.9458539679136
		 152 23.298760840164491 153 9.3363552093505859 154 13.457907682209473 155 18.14955066191018
		 156 19.263133800154574 157 20.553877687616268 158 22.006932341516119 159 23.493187479229814
		 160 24.880582809448242 161 26.045842168597371 162 26.885427148960339 163 27.324736940573885
		 164 27.324736940573885 165 26.885427148960339 166 26.045842168597375 167 24.880582809448242
		 168 23.493187479229817 169 22.00693234151613 170 20.553877687616268 171 19.263133800154577
		 172 18.249388937868268 173 17.602718780517538 174 17.380582809448242 175 17.380582809448242;
createNode animCurveTA -n "J_spine_rotateX";
	rename -uid "94561902-48FC-EDC4-94EE-58AF400C5F0A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7 2 7 3 7 4 7 5 7 6 7 7 7 8 7 9 7 10 7
		 11 7 12 6.9409504048702688 13 6.056188573666982 14 4.7092895859066326 15 4 16 4 17 4
		 18 4 19 4 20 4 21 4 22 4 23 4 24 4 25 4 26 4 27 4 28 4 29 4 30 4 31 4 32 4 33 4 34 4
		 38 7 39 7 40 7 41 7 42 7 43 7 44 7 45 7 46 7 47 6.7937499999999984 48 5.8569677136479612
		 49 4.6291014827806114 50 4 51 4 52 4 53 4 54 4 55 4 56 4 57 4 58 4 59 4 60 4 61 4
		 62 4 63 4 64 4 65 4 66 4 67 4 68 4 69 4 70 4 71 4 72 4 73 4 74 4 75 4 76 4 80 7 81 7
		 82 7 83 7 84 7 85 7 86 7 87 7 88 7 89 7 90 7 91 7 92 7 93 7 94 7 95 7 96 7 97 7 98 7
		 99 7 100 6.3053450255101628 101 5.12942474489794 102 4 103 4 104 4 105 4 106 4 107 4
		 108 4 109 4 110 4 111 4 112 4 113 4 114 4 115 4 116 4 117 4 118 4 119 4 120 4 121 4
		 122 4 123 4 127 7 128 7 129 7 130 7 131 7 132 7 133 6.9177489214750372 134 6.491171583110785
		 135 5.7316905810455925 136 4.8815455441815514 137 4.2126404075172497 138 4 139 4
		 140 4 141 4 142 4 143 4 144 4 145 4 146 4 147 4 148 4 149 4 150 4 151 4 152 4 153 4
		 154 4 155 4 156 4 157 4 158 4 159 4 160 4 161 4 162 4 163 4 164 4 165 4 166 4 167 4
		 168 4 169 4 170 4 171 4 172 4 173 4 174 4 175 4;
createNode animCurveTA -n "J_tendril_inner_L_rotateX";
	rename -uid "CBD3FF54-496D-6C40-D32D-E99C702916B4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -13.100000381469727 2 -13.100000381469727
		 3 -13.100000381469727 4 -13.100000381469727 5 -13.100000381469727 6 -13.100000381469727
		 7 -13.100000381469727 8 -13.100000381469727 9 -13.100000381469727 10 -13.100000381469727
		 11 -13.100000381469727 12 -13.100000381469727 13 -13.100000381469727 14 -13.100000381469727
		 15 -13.100000381469727 16 -13.100000381469727 17 -13.100000381469727 18 -13.100000381469727
		 19 -13.100000381469727 20 -13.100000381469727 21 -13.100000381469727 22 -13.100000381469727
		 23 -13.100000381469727 24 -13.100000381469727 25 -13.100000381469727 26 -13.100000381469727
		 27 -13.100000381469727 28 -13.100000381469727 29 -13.100000381469727 30 -13.100000381469727
		 31 -13.100000381469727 32 -13.100000381469727 33 -13.100000381469727 34 -13.100000381469727
		 38 -13.100000381469727 39 -13.100000381469727 40 -13.100000381469727 41 -13.100000381469727
		 42 -13.100000381469727 43 -13.100000381469727 44 -13.100000381469727 45 -13.100000381469727
		 46 -13.100000381469727 47 -13.100000381469727 48 -13.100000381469727 49 -13.100000381469727
		 50 -13.100000381469727 51 -13.100000381469727 52 -13.100000381469727 53 -13.100000381469727
		 54 -13.100000381469727 55 -13.100000381469727 56 -13.100000381469727 57 -13.100000381469727
		 58 -13.100000381469727 59 -13.100000381469727 60 -13.100000381469727 61 -13.100000381469727
		 62 -13.100000381469727 63 -13.100000381469727 64 -13.100000381469727 65 -13.100000381469727
		 66 -13.100000381469727 67 -13.100000381469727 68 -13.100000381469727 69 -13.100000381469727
		 70 -13.100000381469727 71 -13.100000381469727 72 -13.100000381469727 73 -13.100000381469727
		 74 -13.100000381469727 75 -13.100000381469727 76 -13.100000381469727 80 -13.100000381469727
		 81 -13.100000381469727 82 -13.100000381469727 83 -13.100000381469727 84 -13.100000381469727
		 85 -13.100000381469727 86 -13.100000381469727 87 -13.100000381469727 88 -13.100000381469727
		 89 -13.100000381469727 90 -13.100000381469727 91 -13.100000381469727 92 -13.100000381469727
		 93 -13.100000381469727 94 -13.100000381469727 95 -13.100000381469727 96 -13.100000381469727
		 97 -13.100000381469727 98 -13.100000381469727 99 -13.100000381469727 100 -13.100000381469727
		 101 -13.100000381469727 102 -13.100000381469727 103 -13.100000381469727 104 -13.100000381469727
		 105 -13.100000381469727 106 -13.100000381469727 107 -13.100000381469727 108 -13.100000381469727
		 109 -13.100000381469727 110 -13.100000381469727 111 -13.100000381469727 112 -13.100000381469727
		 113 -13.100000381469727 114 -13.100000381469727 115 -13.100000381469727 116 -13.100000381469727
		 117 -13.100000381469727 118 -13.100000381469727 119 -13.100000381469727 120 -13.100000381469727
		 121 -13.100000381469727 122 -13.100000381469727 123 -13.100000381469727 127 -13.100000381469727
		 128 -13.100000381469727 129 -13.100000381469727 130 -13.100000381469727 131 -13.100000381469727
		 132 -13.100000381469727 133 -13.100000381469727 134 -13.100000381469727 135 -13.100000381469727
		 136 -13.100000381469727 137 -13.100000381469727 138 -13.100000381469727 139 -13.100000381469727
		 140 -13.100000381469727 141 -13.100000381469727 142 -13.100000381469727 143 -13.100000381469727
		 144 -13.100000381469727 145 -13.100000381469727 146 -13.100000381469727 147 -13.100000381469727
		 148 -13.100000381469727 149 -13.100000381469727 150 -13.100000381469727 151 -13.100000381469727
		 152 -13.100000381469727 153 -13.100000381469727 154 -13.100000381469727 155 -13.100000381469727
		 156 -13.100000381469727 157 -13.100000381469727 158 -13.100000381469727 159 -13.100000381469727
		 160 -13.100000381469727 161 -13.100000381469727 162 -13.100000381469727 163 -13.100000381469727
		 164 -13.100000381469727 165 -13.100000381469727 166 -13.100000381469727 167 -13.100000381469727
		 168 -13.100000381469727 169 -13.100000381469727 170 -13.100000381469727 171 -13.100000381469727
		 172 -13.100000381469727 173 -13.100000381469727 174 -13.100000381469727 175 -13.100000381469727;
createNode animCurveTA -n "J_tendril_inner_L_rotateZ";
	rename -uid "A283D475-49BF-2E86-0830-FFA42A58A50E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 6.0000000000000009 2 6.0000000000000009
		 3 6.0000000000000009 4 6.0000000000000009 5 6.0000000000000009 6 6.0000000000000009
		 7 6.0000000000000009 8 6.0000000000000009 9 6.0000000000000009 10 6.0000000000000009
		 11 6.0000000000000009 12 6.0000000000000009 13 6.0000000000000009 14 6.0000000000000009
		 15 6.0000000000000009 16 6.0000000000000009 17 6.0000000000000009 18 6.0000000000000009
		 19 6.0000000000000009 20 6.0000000000000009 21 6.0000000000000009 22 6.0000000000000009
		 23 6.0000000000000009 24 6.0000000000000009 25 6.0000000000000009 26 6.0000000000000009
		 27 6.0000000000000009 28 6.0000000000000009 29 6.0000000000000009 30 6.0000000000000009
		 31 6.0000000000000009 32 6.0000000000000009 33 6.0000000000000009 34 6.0000000000000009
		 38 6.0000000000000009 39 6.0000000000000009 40 6.0000000000000009 41 6.0000000000000009
		 42 6.0000000000000009 43 6.0000000000000009 44 6.0000000000000009 45 6.0000000000000009
		 46 6.0000000000000009 47 6.0000000000000009 48 6.0000000000000009 49 6.0000000000000009
		 50 6.0000000000000009 51 6.0000000000000009 52 6.0000000000000009 53 6.0000000000000009
		 54 6.0000000000000009 55 6.0000000000000009 56 6.0000000000000009 57 6.0000000000000009
		 58 6.0000000000000009 59 6.0000000000000009 60 6.0000000000000009 61 6.0000000000000009
		 62 6.0000000000000009 63 6.0000000000000009 64 6.0000000000000009 65 6.0000000000000009
		 66 6.0000000000000009 67 6.0000000000000009 68 6.0000000000000009 69 6.0000000000000009
		 70 6.0000000000000009 71 6.0000000000000009 72 6.0000000000000009 73 6.0000000000000009
		 74 6.0000000000000009 75 6.0000000000000009 76 6.0000000000000009 80 6.0000000000000009
		 81 6.0000000000000009 82 6.0000000000000009 83 6.0000000000000009 84 6.0000000000000009
		 85 6.0000000000000009 86 6.0000000000000009 87 6.0000000000000009 88 6.0000000000000009
		 89 6.0000000000000009 90 6.0000000000000009 91 6.0000000000000009 92 6.0000000000000009
		 93 6.0000000000000009 94 6.0000000000000009 95 6.0000000000000009 96 6.0000000000000009
		 97 6.0000000000000009 98 6.0000000000000009 99 6.0000000000000009 100 6.0000000000000009
		 101 6.0000000000000009 102 6.0000000000000009 103 6.0000000000000009 104 6.0000000000000009
		 105 6.0000000000000009 106 6.0000000000000009 107 6.0000000000000009 108 6.0000000000000009
		 109 6.0000000000000009 110 6.0000000000000009 111 6.0000000000000009 112 6.0000000000000009
		 113 6.0000000000000009 114 6.0000000000000009 115 6.0000000000000009 116 6.0000000000000009
		 117 6.0000000000000009 118 6.0000000000000009 119 6.0000000000000009 120 6.0000000000000009
		 121 6.0000000000000009 122 6.0000000000000009 123 6.0000000000000009 127 6.0000000000000009
		 128 6.0000000000000009 129 6.0000000000000009 130 6.0000000000000009 131 6.0000000000000009
		 132 6.0000000000000009 133 6.0000000000000009 134 6.0000000000000009 135 6.0000000000000009
		 136 6.0000000000000009 137 6.0000000000000009 138 6.0000000000000009 139 6.0000000000000009
		 140 6.0000000000000009 141 6.0000000000000009 142 6.0000000000000009 143 6.0000000000000009
		 144 6.0000000000000009 145 6.0000000000000009 146 6.0000000000000009 147 6.0000000000000009
		 148 6.0000000000000009 149 6.0000000000000009 150 6.0000000000000009 151 6.0000000000000009
		 152 6.0000000000000009 153 6.0000000000000009 154 6.0000000000000009 155 6.0000000000000009
		 156 6.0000000000000009 157 6.0000000000000009 158 6.0000000000000009 159 6.0000000000000009
		 160 6.0000000000000009 161 6.0000000000000009 162 6.0000000000000009 163 6.0000000000000009
		 164 6.0000000000000009 165 6.0000000000000009 166 6.0000000000000009 167 6.0000000000000009
		 168 6.0000000000000009 169 6.0000000000000009 170 6.0000000000000009 171 6.0000000000000009
		 172 6.0000000000000009 173 6.0000000000000009 174 6.0000000000000009 175 6.0000000000000009;
createNode animCurveTA -n "J_tendril_inner_LEnd_rotateX";
	rename -uid "89322690-4D21-AC15-AFFE-ECBBB80BC61B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 12.579999923706055 2 12.579999923706055
		 3 12.579999923706055 4 12.579999923706055 5 12.579999923706055 6 12.579999923706055
		 7 12.579999923706055 8 12.579999923706055 9 12.579999923706055 10 12.579999923706055
		 11 12.579999923706055 12 12.579999923706055 13 12.579999923706055 14 12.579999923706055
		 15 12.579999923706055 16 12.579999923706055 17 12.579999923706055 18 12.579999923706055
		 19 12.579999923706055 20 12.579999923706055 21 12.579999923706055 22 12.579999923706055
		 23 12.579999923706055 24 12.579999923706055 25 12.579999923706055 26 12.579999923706055
		 27 12.579999923706055 28 12.579999923706055 29 12.579999923706055 30 12.579999923706055
		 31 12.579999923706055 32 12.579999923706055 33 12.579999923706055 34 12.579999923706055
		 38 12.579999923706055 39 12.579999923706055 40 12.579999923706055 41 12.579999923706055
		 42 12.579999923706055 43 12.579999923706055 44 12.579999923706055 45 12.579999923706055
		 46 12.579999923706055 47 12.579999923706055 48 12.579999923706055 49 12.579999923706055
		 50 12.579999923706055 51 12.579999923706055 52 12.579999923706055 53 12.579999923706055
		 54 12.579999923706055 55 12.579999923706055 56 12.579999923706055 57 12.579999923706055
		 58 12.579999923706055 59 12.579999923706055 60 12.579999923706055 61 12.579999923706055
		 62 12.579999923706055 63 12.579999923706055 64 12.579999923706055 65 12.579999923706055
		 66 12.579999923706055 67 12.579999923706055 68 12.579999923706055 69 12.579999923706055
		 70 12.579999923706055 71 12.579999923706055 72 12.579999923706055 73 12.579999923706055
		 74 12.579999923706055 75 12.579999923706055 76 12.579999923706055 80 12.579999923706055
		 81 12.579999923706055 82 12.579999923706055 83 12.579999923706055 84 12.579999923706055
		 85 12.579999923706055 86 12.579999923706055 87 12.579999923706055 88 12.579999923706055
		 89 12.579999923706055 90 12.579999923706055 91 12.579999923706055 92 12.579999923706055
		 93 12.579999923706055 94 12.579999923706055 95 12.579999923706055 96 12.579999923706055
		 97 12.579999923706055 98 12.579999923706055 99 12.579999923706055 100 12.579999923706055
		 101 12.579999923706055 102 12.579999923706055 103 12.579999923706055 104 12.579999923706055
		 105 12.579999923706055 106 12.579999923706055 107 12.579999923706055 108 12.579999923706055
		 109 12.579999923706055 110 12.579999923706055 111 12.579999923706055 112 12.579999923706055
		 113 12.579999923706055 114 12.579999923706055 115 12.579999923706055 116 12.579999923706055
		 117 12.579999923706055 118 12.579999923706055 119 12.579999923706055 120 12.579999923706055
		 121 12.579999923706055 122 12.579999923706055 123 12.579999923706055 127 12.579999923706055
		 128 12.579999923706055 129 12.579999923706055 130 12.579999923706055 131 12.579999923706055
		 132 12.579999923706055 133 12.579999923706055 134 12.579999923706055 135 12.579999923706055
		 136 12.579999923706055 137 12.579999923706055 138 12.579999923706055 139 12.579999923706055
		 140 12.579999923706055 141 12.579999923706055 142 12.579999923706055 143 12.579999923706055
		 144 12.579999923706055 145 12.579999923706055 146 12.579999923706055 147 12.579999923706055
		 148 12.579999923706055 149 12.579999923706055 150 12.579999923706055 151 12.579999923706055
		 152 12.579999923706055 153 12.579999923706055 154 12.579999923706055 155 12.579999923706055
		 156 12.579999923706055 157 12.579999923706055 158 12.579999923706055 159 12.579999923706055
		 160 12.579999923706055 161 12.579999923706055 162 12.579999923706055 163 12.579999923706055
		 164 12.579999923706055 165 12.579999923706055 166 12.579999923706055 167 12.579999923706055
		 168 12.579999923706055 169 12.579999923706055 170 12.579999923706055 171 12.579999923706055
		 172 12.579999923706055 173 12.579999923706055 174 12.579999923706055 175 12.579999923706055;
createNode animCurveTA -n "J_tendril_inner_LEnd_rotateZ";
	rename -uid "E4F67452-41AD-428C-885F-1986058D786C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 10.340000152587891 2 10.340000152587891
		 3 10.340000152587891 4 10.340000152587891 5 10.340000152587891 6 10.340000152587891
		 7 10.340000152587891 8 10.340000152587891 9 10.340000152587891 10 10.340000152587891
		 11 10.340000152587891 12 10.340000152587891 13 10.340000152587891 14 10.340000152587891
		 15 10.340000152587891 16 10.340000152587891 17 10.340000152587891 18 10.340000152587891
		 19 10.340000152587891 20 10.340000152587891 21 10.340000152587891 22 10.340000152587891
		 23 10.340000152587891 24 10.340000152587891 25 10.340000152587891 26 10.340000152587891
		 27 10.340000152587891 28 10.340000152587891 29 10.340000152587891 30 10.340000152587891
		 31 10.340000152587891 32 10.340000152587891 33 10.340000152587891 34 10.340000152587891
		 38 10.340000152587891 39 10.340000152587891 40 10.340000152587891 41 10.340000152587891
		 42 10.340000152587891 43 10.340000152587891 44 10.340000152587891 45 10.340000152587891
		 46 10.340000152587891 47 10.340000152587891 48 10.340000152587891 49 10.340000152587891
		 50 10.340000152587891 51 10.340000152587891 52 10.340000152587891 53 10.340000152587891
		 54 10.340000152587891 55 10.340000152587891 56 10.340000152587891 57 10.340000152587891
		 58 10.340000152587891 59 10.340000152587891 60 10.340000152587891 61 10.340000152587891
		 62 10.340000152587891 63 10.340000152587891 64 10.340000152587891 65 10.340000152587891
		 66 10.340000152587891 67 10.340000152587891 68 10.340000152587891 69 10.340000152587891
		 70 10.340000152587891 71 10.340000152587891 72 10.340000152587891 73 10.340000152587891
		 74 10.340000152587891 75 10.340000152587891 76 10.340000152587891 80 10.340000152587891
		 81 10.340000152587891 82 10.340000152587891 83 10.340000152587891 84 10.340000152587891
		 85 10.340000152587891 86 10.340000152587891 87 10.340000152587891 88 10.340000152587891
		 89 10.340000152587891 90 10.340000152587891 91 10.340000152587891 92 10.340000152587891
		 93 10.340000152587891 94 10.340000152587891 95 10.340000152587891 96 10.340000152587891
		 97 10.340000152587891 98 10.340000152587891 99 10.340000152587891 100 10.340000152587891
		 101 10.340000152587891 102 10.340000152587891 103 10.340000152587891 104 10.340000152587891
		 105 10.340000152587891 106 10.340000152587891 107 10.340000152587891 108 10.340000152587891
		 109 10.340000152587891 110 10.340000152587891 111 10.340000152587891 112 10.340000152587891
		 113 10.340000152587891 114 10.340000152587891 115 10.340000152587891 116 10.340000152587891
		 117 10.340000152587891 118 10.340000152587891 119 10.340000152587891 120 10.340000152587891
		 121 10.340000152587891 122 10.340000152587891 123 10.340000152587891 127 10.340000152587891
		 128 10.340000152587891 129 10.340000152587891 130 10.340000152587891 131 10.340000152587891
		 132 10.340000152587891 133 10.340000152587891 134 10.340000152587891 135 10.340000152587891
		 136 10.340000152587891 137 10.340000152587891 138 10.340000152587891 139 10.340000152587891
		 140 10.340000152587891 141 10.340000152587891 142 10.340000152587891 143 10.340000152587891
		 144 10.340000152587891 145 10.340000152587891 146 10.340000152587891 147 10.340000152587891
		 148 10.340000152587891 149 10.340000152587891 150 10.340000152587891 151 10.340000152587891
		 152 10.340000152587891 153 10.340000152587891 154 10.340000152587891 155 10.340000152587891
		 156 10.340000152587891 157 10.340000152587891 158 10.340000152587891 159 10.340000152587891
		 160 10.340000152587891 161 10.340000152587891 162 10.340000152587891 163 10.340000152587891
		 164 10.340000152587891 165 10.340000152587891 166 10.340000152587891 167 10.340000152587891
		 168 10.340000152587891 169 10.340000152587891 170 10.340000152587891 171 10.340000152587891
		 172 10.340000152587891 173 10.340000152587891 174 10.340000152587891 175 10.340000152587891;
createNode animCurveTA -n "J_tendril_inner_R_rotateX";
	rename -uid "EA298104-463F-9F53-1494-F884A5B627AE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -13.100000381469727 2 -13.100000381469727
		 3 -13.100000381469727 4 -13.100000381469727 5 -13.100000381469727 6 -13.100000381469727
		 7 -13.100000381469727 8 -13.100000381469727 9 -13.100000381469727 10 -13.100000381469727
		 11 -13.100000381469727 12 -13.100000381469727 13 -13.100000381469727 14 -13.100000381469727
		 15 -13.100000381469727 16 -13.100000381469727 17 -13.100000381469727 18 -13.100000381469727
		 19 -13.100000381469727 20 -13.100000381469727 21 -13.100000381469727 22 -13.100000381469727
		 23 -13.100000381469727 24 -13.100000381469727 25 -13.100000381469727 26 -13.100000381469727
		 27 -13.100000381469727 28 -13.100000381469727 29 -13.100000381469727 30 -13.100000381469727
		 31 -13.100000381469727 32 -13.100000381469727 33 -13.100000381469727 34 -13.100000381469727
		 38 -13.100000381469727 39 -13.100000381469727 40 -13.100000381469727 41 -13.100000381469727
		 42 -13.100000381469727 43 -13.100000381469727 44 -13.100000381469727 45 -13.100000381469727
		 46 -13.100000381469727 47 -13.100000381469727 48 -13.100000381469727 49 -13.100000381469727
		 50 -13.100000381469727 51 -13.100000381469727 52 -13.100000381469727 53 -13.100000381469727
		 54 -13.100000381469727 55 -13.100000381469727 56 -13.100000381469727 57 -13.100000381469727
		 58 -13.100000381469727 59 -13.100000381469727 60 -13.100000381469727 61 -13.100000381469727
		 62 -13.100000381469727 63 -13.100000381469727 64 -13.100000381469727 65 -13.100000381469727
		 66 -13.100000381469727 67 -13.100000381469727 68 -13.100000381469727 69 -13.100000381469727
		 70 -13.100000381469727 71 -13.100000381469727 72 -13.100000381469727 73 -13.100000381469727
		 74 -13.100000381469727 75 -13.100000381469727 76 -13.100000381469727 80 -13.100000381469727
		 81 -13.100000381469727 82 -13.100000381469727 83 -13.100000381469727 84 -13.100000381469727
		 85 -13.100000381469727 86 -13.100000381469727 87 -13.100000381469727 88 -13.100000381469727
		 89 -13.100000381469727 90 -13.100000381469727 91 -13.100000381469727 92 -13.100000381469727
		 93 -13.100000381469727 94 -13.100000381469727 95 -13.100000381469727 96 -13.100000381469727
		 97 -13.100000381469727 98 -13.100000381469727 99 -13.100000381469727 100 -13.100000381469727
		 101 -13.100000381469727 102 -13.100000381469727 103 -13.100000381469727 104 -13.100000381469727
		 105 -13.100000381469727 106 -13.100000381469727 107 -13.100000381469727 108 -13.100000381469727
		 109 -13.100000381469727 110 -13.100000381469727 111 -13.100000381469727 112 -13.100000381469727
		 113 -13.100000381469727 114 -13.100000381469727 115 -13.100000381469727 116 -13.100000381469727
		 117 -13.100000381469727 118 -13.100000381469727 119 -13.100000381469727 120 -13.100000381469727
		 121 -13.100000381469727 122 -13.100000381469727 123 -13.100000381469727 127 -13.100000381469727
		 128 -13.100000381469727 129 -13.100000381469727 130 -13.100000381469727 131 -13.100000381469727
		 132 -13.100000381469727 133 -13.100000381469727 134 -13.100000381469727 135 -13.100000381469727
		 136 -13.100000381469727 137 -13.100000381469727 138 -13.100000381469727 139 -13.100000381469727
		 140 -13.100000381469727 141 -13.100000381469727 142 -13.100000381469727 143 -13.100000381469727
		 144 -13.100000381469727 145 -13.100000381469727 146 -13.100000381469727 147 -13.100000381469727
		 148 -13.100000381469727 149 -13.100000381469727 150 -13.100000381469727 151 -13.100000381469727
		 152 -13.100000381469727 153 -13.100000381469727 154 -13.100000381469727 155 -13.100000381469727
		 156 -13.100000381469727 157 -13.100000381469727 158 -13.100000381469727 159 -13.100000381469727
		 160 -13.100000381469727 161 -13.100000381469727 162 -13.100000381469727 163 -13.100000381469727
		 164 -13.100000381469727 165 -13.100000381469727 166 -13.100000381469727 167 -13.100000381469727
		 168 -13.100000381469727 169 -13.100000381469727 170 -13.100000381469727 171 -13.100000381469727
		 172 -13.100000381469727 173 -13.100000381469727 174 -13.100000381469727 175 -13.100000381469727;
createNode animCurveTA -n "J_tendril_inner_R_rotateZ";
	rename -uid "F3055F4F-4AFA-9ABF-D17B-EA84067BF59F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -6.0000000000000009 2 -6.0000000000000009
		 3 -6.0000000000000009 4 -6.0000000000000009 5 -6.0000000000000009 6 -6.0000000000000009
		 7 -6.0000000000000009 8 -6.0000000000000009 9 -6.0000000000000009 10 -6.0000000000000009
		 11 -6.0000000000000009 12 -6.0000000000000009 13 -6.0000000000000009 14 -6.0000000000000009
		 15 -6.0000000000000009 16 -6.0000000000000009 17 -6.0000000000000009 18 -6.0000000000000009
		 19 -6.0000000000000009 20 -6.0000000000000009 21 -6.0000000000000009 22 -6.0000000000000009
		 23 -6.0000000000000009 24 -6.0000000000000009 25 -6.0000000000000009 26 -6.0000000000000009
		 27 -6.0000000000000009 28 -6.0000000000000009 29 -6.0000000000000009 30 -6.0000000000000009
		 31 -6.0000000000000009 32 -6.0000000000000009 33 -6.0000000000000009 34 -6.0000000000000009
		 38 -6.0000000000000009 39 -6.0000000000000009 40 -6.0000000000000009 41 -6.0000000000000009
		 42 -6.0000000000000009 43 -6.0000000000000009 44 -6.0000000000000009 45 -6.0000000000000009
		 46 -6.0000000000000009 47 -6.0000000000000009 48 -6.0000000000000009 49 -6.0000000000000009
		 50 -6.0000000000000009 51 -6.0000000000000009 52 -6.0000000000000009 53 -6.0000000000000009
		 54 -6.0000000000000009 55 -6.0000000000000009 56 -6.0000000000000009 57 -6.0000000000000009
		 58 -6.0000000000000009 59 -6.0000000000000009 60 -6.0000000000000009 61 -6.0000000000000009
		 62 -6.0000000000000009 63 -6.0000000000000009 64 -6.0000000000000009 65 -6.0000000000000009
		 66 -6.0000000000000009 67 -6.0000000000000009 68 -6.0000000000000009 69 -6.0000000000000009
		 70 -6.0000000000000009 71 -6.0000000000000009 72 -6.0000000000000009 73 -6.0000000000000009
		 74 -6.0000000000000009 75 -6.0000000000000009 76 -6.0000000000000009 80 -6.0000000000000009
		 81 -6.0000000000000009 82 -6.0000000000000009 83 -6.0000000000000009 84 -6.0000000000000009
		 85 -6.0000000000000009 86 -6.0000000000000009 87 -6.0000000000000009 88 -6.0000000000000009
		 89 -6.0000000000000009 90 -6.0000000000000009 91 -6.0000000000000009 92 -6.0000000000000009
		 93 -6.0000000000000009 94 -6.0000000000000009 95 -6.0000000000000009 96 -6.0000000000000009
		 97 -6.0000000000000009 98 -6.0000000000000009 99 -6.0000000000000009 100 -6.0000000000000009
		 101 -6.0000000000000009 102 -6.0000000000000009 103 -6.0000000000000009 104 -6.0000000000000009
		 105 -6.0000000000000009 106 -6.0000000000000009 107 -6.0000000000000009 108 -6.0000000000000009
		 109 -6.0000000000000009 110 -6.0000000000000009 111 -6.0000000000000009 112 -6.0000000000000009
		 113 -6.0000000000000009 114 -6.0000000000000009 115 -6.0000000000000009 116 -6.0000000000000009
		 117 -6.0000000000000009 118 -6.0000000000000009 119 -6.0000000000000009 120 -6.0000000000000009
		 121 -6.0000000000000009 122 -6.0000000000000009 123 -6.0000000000000009 127 -6.0000000000000009
		 128 -6.0000000000000009 129 -6.0000000000000009 130 -6.0000000000000009 131 -6.0000000000000009
		 132 -6.0000000000000009 133 -6.0000000000000009 134 -6.0000000000000009 135 -6.0000000000000009
		 136 -6.0000000000000009 137 -6.0000000000000009 138 -6.0000000000000009 139 -6.0000000000000009
		 140 -6.0000000000000009 141 -6.0000000000000009 142 -6.0000000000000009 143 -6.0000000000000009
		 144 -6.0000000000000009 145 -6.0000000000000009 146 -6.0000000000000009 147 -6.0000000000000009
		 148 -6.0000000000000009 149 -6.0000000000000009 150 -6.0000000000000009 151 -6.0000000000000009
		 152 -6.0000000000000009 153 -6.0000000000000009 154 -6.0000000000000009 155 -6.0000000000000009
		 156 -6.0000000000000009 157 -6.0000000000000009 158 -6.0000000000000009 159 -6.0000000000000009
		 160 -6.0000000000000009 161 -6.0000000000000009 162 -6.0000000000000009 163 -6.0000000000000009
		 164 -6.0000000000000009 165 -6.0000000000000009 166 -6.0000000000000009 167 -6.0000000000000009
		 168 -6.0000000000000009 169 -6.0000000000000009 170 -6.0000000000000009 171 -6.0000000000000009
		 172 -6.0000000000000009 173 -6.0000000000000009 174 -6.0000000000000009 175 -6.0000000000000009;
createNode animCurveTA -n "J_tendril_inner_REnd_rotateX";
	rename -uid "38BEDCDD-439B-DCFD-92B9-81AD3D459920";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 12.579999923706055 2 12.579999923706055
		 3 12.579999923706055 4 12.579999923706055 5 12.579999923706055 6 12.579999923706055
		 7 12.579999923706055 8 12.579999923706055 9 12.579999923706055 10 12.579999923706055
		 11 12.579999923706055 12 12.579999923706055 13 12.579999923706055 14 12.579999923706055
		 15 12.579999923706055 16 12.579999923706055 17 12.579999923706055 18 12.579999923706055
		 19 12.579999923706055 20 12.579999923706055 21 12.579999923706055 22 12.579999923706055
		 23 12.579999923706055 24 12.579999923706055 25 12.579999923706055 26 12.579999923706055
		 27 12.579999923706055 28 12.579999923706055 29 12.579999923706055 30 12.579999923706055
		 31 12.579999923706055 32 12.579999923706055 33 12.579999923706055 34 12.579999923706055
		 38 12.579999923706055 39 12.579999923706055 40 12.579999923706055 41 12.579999923706055
		 42 12.579999923706055 43 12.579999923706055 44 12.579999923706055 45 12.579999923706055
		 46 12.579999923706055 47 12.579999923706055 48 12.579999923706055 49 12.579999923706055
		 50 12.579999923706055 51 12.579999923706055 52 12.579999923706055 53 12.579999923706055
		 54 12.579999923706055 55 12.579999923706055 56 12.579999923706055 57 12.579999923706055
		 58 12.579999923706055 59 12.579999923706055 60 12.579999923706055 61 12.579999923706055
		 62 12.579999923706055 63 12.579999923706055 64 12.579999923706055 65 12.579999923706055
		 66 12.579999923706055 67 12.579999923706055 68 12.579999923706055 69 12.579999923706055
		 70 12.579999923706055 71 12.579999923706055 72 12.579999923706055 73 12.579999923706055
		 74 12.579999923706055 75 12.579999923706055 76 12.579999923706055 80 12.579999923706055
		 81 12.579999923706055 82 12.579999923706055 83 12.579999923706055 84 12.579999923706055
		 85 12.579999923706055 86 12.579999923706055 87 12.579999923706055 88 12.579999923706055
		 89 12.579999923706055 90 12.579999923706055 91 12.579999923706055 92 12.579999923706055
		 93 12.579999923706055 94 12.579999923706055 95 12.579999923706055 96 12.579999923706055
		 97 12.579999923706055 98 12.579999923706055 99 12.579999923706055 100 12.579999923706055
		 101 12.579999923706055 102 12.579999923706055 103 12.579999923706055 104 12.579999923706055
		 105 12.579999923706055 106 12.579999923706055 107 12.579999923706055 108 12.579999923706055
		 109 12.579999923706055 110 12.579999923706055 111 12.579999923706055 112 12.579999923706055
		 113 12.579999923706055 114 12.579999923706055 115 12.579999923706055 116 12.579999923706055
		 117 12.579999923706055 118 12.579999923706055 119 12.579999923706055 120 12.579999923706055
		 121 12.579999923706055 122 12.579999923706055 123 12.579999923706055 127 12.579999923706055
		 128 12.579999923706055 129 12.579999923706055 130 12.579999923706055 131 12.579999923706055
		 132 12.579999923706055 133 12.579999923706055 134 12.579999923706055 135 12.579999923706055
		 136 12.579999923706055 137 12.579999923706055 138 12.579999923706055 139 12.579999923706055
		 140 12.579999923706055 141 12.579999923706055 142 12.579999923706055 143 12.579999923706055
		 144 12.579999923706055 145 12.579999923706055 146 12.579999923706055 147 12.579999923706055
		 148 12.579999923706055 149 12.579999923706055 150 12.579999923706055 151 12.579999923706055
		 152 12.579999923706055 153 12.579999923706055 154 12.579999923706055 155 12.579999923706055
		 156 12.579999923706055 157 12.579999923706055 158 12.579999923706055 159 12.579999923706055
		 160 12.579999923706055 161 12.579999923706055 162 12.579999923706055 163 12.579999923706055
		 164 12.579999923706055 165 12.579999923706055 166 12.579999923706055 167 12.579999923706055
		 168 12.579999923706055 169 12.579999923706055 170 12.579999923706055 171 12.579999923706055
		 172 12.579999923706055 173 12.579999923706055 174 12.579999923706055 175 12.579999923706055;
createNode animCurveTA -n "J_tendril_inner_REnd_rotateZ";
	rename -uid "A2BD6A52-42A4-9053-B9F6-039F41198BEA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -10.340000152587891 2 -10.340000152587891
		 3 -10.340000152587891 4 -10.340000152587891 5 -10.340000152587891 6 -10.340000152587891
		 7 -10.340000152587891 8 -10.340000152587891 9 -10.340000152587891 10 -10.340000152587891
		 11 -10.340000152587891 12 -10.340000152587891 13 -10.340000152587891 14 -10.340000152587891
		 15 -10.340000152587891 16 -10.340000152587891 17 -10.340000152587891 18 -10.340000152587891
		 19 -10.340000152587891 20 -10.340000152587891 21 -10.340000152587891 22 -10.340000152587891
		 23 -10.340000152587891 24 -10.340000152587891 25 -10.340000152587891 26 -10.340000152587891
		 27 -10.340000152587891 28 -10.340000152587891 29 -10.340000152587891 30 -10.340000152587891
		 31 -10.340000152587891 32 -10.340000152587891 33 -10.340000152587891 34 -10.340000152587891
		 38 -10.340000152587891 39 -10.340000152587891 40 -10.340000152587891 41 -10.340000152587891
		 42 -10.340000152587891 43 -10.340000152587891 44 -10.340000152587891 45 -10.340000152587891
		 46 -10.340000152587891 47 -10.340000152587891 48 -10.340000152587891 49 -10.340000152587891
		 50 -10.340000152587891 51 -10.340000152587891 52 -10.340000152587891 53 -10.340000152587891
		 54 -10.340000152587891 55 -10.340000152587891 56 -10.340000152587891 57 -10.340000152587891
		 58 -10.340000152587891 59 -10.340000152587891 60 -10.340000152587891 61 -10.340000152587891
		 62 -10.340000152587891 63 -10.340000152587891 64 -10.340000152587891 65 -10.340000152587891
		 66 -10.340000152587891 67 -10.340000152587891 68 -10.340000152587891 69 -10.340000152587891
		 70 -10.340000152587891 71 -10.340000152587891 72 -10.340000152587891 73 -10.340000152587891
		 74 -10.340000152587891 75 -10.340000152587891 76 -10.340000152587891 80 -10.340000152587891
		 81 -10.340000152587891 82 -10.340000152587891 83 -10.340000152587891 84 -10.340000152587891
		 85 -10.340000152587891 86 -10.340000152587891 87 -10.340000152587891 88 -10.340000152587891
		 89 -10.340000152587891 90 -10.340000152587891 91 -10.340000152587891 92 -10.340000152587891
		 93 -10.340000152587891 94 -10.340000152587891 95 -10.340000152587891 96 -10.340000152587891
		 97 -10.340000152587891 98 -10.340000152587891 99 -10.340000152587891 100 -10.340000152587891
		 101 -10.340000152587891 102 -10.340000152587891 103 -10.340000152587891 104 -10.340000152587891
		 105 -10.340000152587891 106 -10.340000152587891 107 -10.340000152587891 108 -10.340000152587891
		 109 -10.340000152587891 110 -10.340000152587891 111 -10.340000152587891 112 -10.340000152587891
		 113 -10.340000152587891 114 -10.340000152587891 115 -10.340000152587891 116 -10.340000152587891
		 117 -10.340000152587891 118 -10.340000152587891 119 -10.340000152587891 120 -10.340000152587891
		 121 -10.340000152587891 122 -10.340000152587891 123 -10.340000152587891 127 -10.340000152587891
		 128 -10.340000152587891 129 -10.340000152587891 130 -10.340000152587891 131 -10.340000152587891
		 132 -10.340000152587891 133 -10.340000152587891 134 -10.340000152587891 135 -10.340000152587891
		 136 -10.340000152587891 137 -10.340000152587891 138 -10.340000152587891 139 -10.340000152587891
		 140 -10.340000152587891 141 -10.340000152587891 142 -10.340000152587891 143 -10.340000152587891
		 144 -10.340000152587891 145 -10.340000152587891 146 -10.340000152587891 147 -10.340000152587891
		 148 -10.340000152587891 149 -10.340000152587891 150 -10.340000152587891 151 -10.340000152587891
		 152 -10.340000152587891 153 -10.340000152587891 154 -10.340000152587891 155 -10.340000152587891
		 156 -10.340000152587891 157 -10.340000152587891 158 -10.340000152587891 159 -10.340000152587891
		 160 -10.340000152587891 161 -10.340000152587891 162 -10.340000152587891 163 -10.340000152587891
		 164 -10.340000152587891 165 -10.340000152587891 166 -10.340000152587891 167 -10.340000152587891
		 168 -10.340000152587891 169 -10.340000152587891 170 -10.340000152587891 171 -10.340000152587891
		 172 -10.340000152587891 173 -10.340000152587891 174 -10.340000152587891 175 -10.340000152587891;
createNode animCurveTA -n "J_tendril_outer_L_rotateX";
	rename -uid "734F9B23-4B1C-BE4F-8ABD-55BCFC039C3F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -15.579999923706055 2 -15.579999923706055
		 3 -15.579999923706055 4 -15.579999923706055 5 -15.579999923706055 6 -15.579999923706055
		 7 -15.579999923706055 8 -15.579999923706055 9 -15.579999923706055 10 -15.579999923706055
		 11 -15.579999923706055 12 -15.579999923706055 13 -15.579999923706055 14 -15.579999923706055
		 15 -15.579999923706055 16 -15.579999923706055 17 -15.579999923706055 18 -15.579999923706055
		 19 -15.579999923706055 20 -15.579999923706055 21 -15.579999923706055 22 -15.579999923706055
		 23 -15.579999923706055 24 -15.579999923706055 25 -15.579999923706055 26 -15.579999923706055
		 27 -15.579999923706055 28 -15.579999923706055 29 -15.579999923706055 30 -15.579999923706055
		 31 -15.579999923706055 32 -15.579999923706055 33 -15.579999923706055 34 -15.579999923706055
		 38 -15.579999923706055 39 -15.579999923706055 40 -15.579999923706055 41 -15.579999923706055
		 42 -15.579999923706055 43 -15.579999923706055 44 -15.579999923706055 45 -15.579999923706055
		 46 -15.579999923706055 47 -15.579999923706055 48 -15.579999923706055 49 -15.579999923706055
		 50 -15.579999923706055 51 -15.579999923706055 52 -15.579999923706055 53 -15.579999923706055
		 54 -15.579999923706055 55 -15.579999923706055 56 -15.579999923706055 57 -15.579999923706055
		 58 -15.579999923706055 59 -15.579999923706055 60 -15.579999923706055 61 -15.579999923706055
		 62 -15.579999923706055 63 -15.579999923706055 64 -15.579999923706055 65 -15.579999923706055
		 66 -15.579999923706055 67 -15.579999923706055 68 -15.579999923706055 69 -15.579999923706055
		 70 -15.579999923706055 71 -15.579999923706055 72 -15.579999923706055 73 -15.579999923706055
		 74 -15.579999923706055 75 -15.579999923706055 76 -15.579999923706055 80 -15.579999923706055
		 81 -15.579999923706055 82 -15.579999923706055 83 -15.579999923706055 84 -15.579999923706055
		 85 -15.579999923706055 86 -15.579999923706055 87 -15.579999923706055 88 -15.579999923706055
		 89 -15.579999923706055 90 -15.579999923706055 91 -15.579999923706055 92 -15.579999923706055
		 93 -15.579999923706055 94 -15.579999923706055 95 -15.579999923706055 96 -15.579999923706055
		 97 -15.579999923706055 98 -15.579999923706055 99 -15.579999923706055 100 -15.579999923706055
		 101 -15.579999923706055 102 -15.579999923706055 103 -15.579999923706055 104 -15.579999923706055
		 105 -15.579999923706055 106 -15.579999923706055 107 -15.579999923706055 108 -15.579999923706055
		 109 -15.579999923706055 110 -15.579999923706055 111 -15.579999923706055 112 -15.579999923706055
		 113 -15.579999923706055 114 -15.579999923706055 115 -15.579999923706055 116 -15.579999923706055
		 117 -15.579999923706055 118 -15.579999923706055 119 -15.579999923706055 120 -15.579999923706055
		 121 -15.579999923706055 122 -15.579999923706055 123 -15.579999923706055 127 -15.579999923706055
		 128 -15.579999923706055 129 -15.579999923706055 130 -15.579999923706055 131 -15.579999923706055
		 132 -15.579999923706055 133 -15.579999923706055 134 -15.579999923706055 135 -15.579999923706055
		 136 -15.579999923706055 137 -15.579999923706055 138 -15.579999923706055 139 -15.579999923706055
		 140 -15.579999923706055 141 -15.579999923706055 142 -15.579999923706055 143 -15.579999923706055
		 144 -15.579999923706055 145 -15.579999923706055 146 -15.579999923706055 147 -15.579999923706055
		 148 -15.579999923706055 149 -15.579999923706055 150 -15.579999923706055 151 -15.579999923706055
		 152 -15.579999923706055 153 -15.579999923706055 154 -15.579999923706055 155 -15.579999923706055
		 156 -15.579999923706055 157 -15.579999923706055 158 -15.579999923706055 159 -15.579999923706055
		 160 -15.579999923706055 161 -15.579999923706055 162 -15.579999923706055 163 -15.579999923706055
		 164 -15.579999923706055 165 -15.579999923706055 166 -15.579999923706055 167 -15.579999923706055
		 168 -15.579999923706055 169 -15.579999923706055 170 -15.579999923706055 171 -15.579999923706055
		 172 -15.579999923706055 173 -15.579999923706055 174 -15.579999923706055 175 -15.579999923706055;
createNode animCurveTA -n "J_tendril_outer_L_rotateZ";
	rename -uid "D6AC7370-46BE-51F2-ED2A-25915C7A547C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 10 2 10 3 10 4 10 5 10 6 10 7 10 8 10
		 9 10 10 10 11 10 12 10 13 10 14 10 15 10 16 10 17 10 18 10 19 10 20 10 21 10 22 10
		 23 10 24 10 25 10 26 10 27 10 28 10 29 10 30 10 31 10 32 10 33 10 34 10 38 10 39 10
		 40 10 41 10 42 10 43 10 44 10 45 10 46 10 47 10 48 10 49 10 50 10 51 10 52 10 53 10
		 54 10 55 10 56 10 57 10 58 10 59 10 60 10 61 10 62 10 63 10 64 10 65 10 66 10 67 10
		 68 10 69 10 70 10 71 10 72 10 73 10 74 10 75 10 76 10 80 10 81 10 82 10 83 10 84 10
		 85 10 86 10 87 10 88 10 89 10 90 10 91 10 92 10 93 10 94 10 95 10 96 10 97 10 98 10
		 99 10 100 10 101 10 102 10 103 10 104 10 105 10 106 10 107 10 108 10 109 10 110 10
		 111 10 112 10 113 10 114 10 115 10 116 10 117 10 118 10 119 10 120 10 121 10 122 10
		 123 10 127 10 128 10 129 10 130 10 131 10 132 10 133 10 134 10 135 10 136 10 137 10
		 138 10 139 10 140 10 141 10 142 10 143 10 144 10 145 10 146 10 147 10 148 10 149 10
		 150 10 151 10 152 10 153 10 154 10 155 10 156 10 157 10 158 10 159 10 160 10 161 10
		 162 10 163 10 164 10 165 10 166 10 167 10 168 10 169 10 170 10 171 10 172 10 173 10
		 174 10 175 10;
createNode animCurveTA -n "J_tendril_outer_LEnd_rotateX";
	rename -uid "9EE8C007-455F-28FD-312A-968D03886689";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 12.579999923706055 2 12.579999923706055
		 3 12.579999923706055 4 12.579999923706055 5 12.579999923706055 6 12.579999923706055
		 7 12.579999923706055 8 12.579999923706055 9 12.579999923706055 10 12.579999923706055
		 11 12.579999923706055 12 12.579999923706055 13 12.579999923706055 14 12.579999923706055
		 15 12.579999923706055 16 12.579999923706055 17 12.579999923706055 18 12.579999923706055
		 19 12.579999923706055 20 12.579999923706055 21 12.579999923706055 22 12.579999923706055
		 23 12.579999923706055 24 12.579999923706055 25 12.579999923706055 26 12.579999923706055
		 27 12.579999923706055 28 12.579999923706055 29 12.579999923706055 30 12.579999923706055
		 31 12.579999923706055 32 12.579999923706055 33 12.579999923706055 34 12.579999923706055
		 38 12.579999923706055 39 12.579999923706055 40 12.579999923706055 41 12.579999923706055
		 42 12.579999923706055 43 12.579999923706055 44 12.579999923706055 45 12.579999923706055
		 46 12.579999923706055 47 12.579999923706055 48 12.579999923706055 49 12.579999923706055
		 50 12.579999923706055 51 12.579999923706055 52 12.579999923706055 53 12.579999923706055
		 54 12.579999923706055 55 12.579999923706055 56 12.579999923706055 57 12.579999923706055
		 58 12.579999923706055 59 12.579999923706055 60 12.579999923706055 61 12.579999923706055
		 62 12.579999923706055 63 12.579999923706055 64 12.579999923706055 65 12.579999923706055
		 66 12.579999923706055 67 12.579999923706055 68 12.579999923706055 69 12.579999923706055
		 70 12.579999923706055 71 12.579999923706055 72 12.579999923706055 73 12.579999923706055
		 74 12.579999923706055 75 12.579999923706055 76 12.579999923706055 80 12.579999923706055
		 81 12.579999923706055 82 12.579999923706055 83 12.579999923706055 84 12.579999923706055
		 85 12.579999923706055 86 12.579999923706055 87 12.579999923706055 88 12.579999923706055
		 89 12.579999923706055 90 12.579999923706055 91 12.579999923706055 92 12.579999923706055
		 93 12.579999923706055 94 12.579999923706055 95 12.579999923706055 96 12.579999923706055
		 97 12.579999923706055 98 12.579999923706055 99 12.579999923706055 100 12.579999923706055
		 101 12.579999923706055 102 12.579999923706055 103 12.579999923706055 104 12.579999923706055
		 105 12.579999923706055 106 12.579999923706055 107 12.579999923706055 108 12.579999923706055
		 109 12.579999923706055 110 12.579999923706055 111 12.579999923706055 112 12.579999923706055
		 113 12.579999923706055 114 12.579999923706055 115 12.579999923706055 116 12.579999923706055
		 117 12.579999923706055 118 12.579999923706055 119 12.579999923706055 120 12.579999923706055
		 121 12.579999923706055 122 12.579999923706055 123 12.579999923706055 127 12.579999923706055
		 128 12.579999923706055 129 12.579999923706055 130 12.579999923706055 131 12.579999923706055
		 132 12.579999923706055 133 12.579999923706055 134 12.579999923706055 135 12.579999923706055
		 136 12.579999923706055 137 12.579999923706055 138 12.579999923706055 139 12.579999923706055
		 140 12.579999923706055 141 12.579999923706055 142 12.579999923706055 143 12.579999923706055
		 144 12.579999923706055 145 12.579999923706055 146 12.579999923706055 147 12.579999923706055
		 148 12.579999923706055 149 12.579999923706055 150 12.579999923706055 151 12.579999923706055
		 152 12.579999923706055 153 12.579999923706055 154 12.579999923706055 155 12.579999923706055
		 156 12.579999923706055 157 12.579999923706055 158 12.579999923706055 159 12.579999923706055
		 160 12.579999923706055 161 12.579999923706055 162 12.579999923706055 163 12.579999923706055
		 164 12.579999923706055 165 12.579999923706055 166 12.579999923706055 167 12.579999923706055
		 168 12.579999923706055 169 12.579999923706055 170 12.579999923706055 171 12.579999923706055
		 172 12.579999923706055 173 12.579999923706055 174 12.579999923706055 175 12.579999923706055;
createNode animCurveTA -n "J_tendril_outer_LEnd_rotateZ";
	rename -uid "0368882A-4A00-5525-108F-AD8D97A6400D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 10.340000152587891 2 10.340000152587891
		 3 10.340000152587891 4 10.340000152587891 5 10.340000152587891 6 10.340000152587891
		 7 10.340000152587891 8 10.340000152587891 9 10.340000152587891 10 10.340000152587891
		 11 10.340000152587891 12 10.340000152587891 13 10.340000152587891 14 10.340000152587891
		 15 10.340000152587891 16 10.340000152587891 17 10.340000152587891 18 10.340000152587891
		 19 10.340000152587891 20 10.340000152587891 21 10.340000152587891 22 10.340000152587891
		 23 10.340000152587891 24 10.340000152587891 25 10.340000152587891 26 10.340000152587891
		 27 10.340000152587891 28 10.340000152587891 29 10.340000152587891 30 10.340000152587891
		 31 10.340000152587891 32 10.340000152587891 33 10.340000152587891 34 10.340000152587891
		 38 10.340000152587891 39 10.340000152587891 40 10.340000152587891 41 10.340000152587891
		 42 10.340000152587891 43 10.340000152587891 44 10.340000152587891 45 10.340000152587891
		 46 10.340000152587891 47 10.340000152587891 48 10.340000152587891 49 10.340000152587891
		 50 10.340000152587891 51 10.340000152587891 52 10.340000152587891 53 10.340000152587891
		 54 10.340000152587891 55 10.340000152587891 56 10.340000152587891 57 10.340000152587891
		 58 10.340000152587891 59 10.340000152587891 60 10.340000152587891 61 10.340000152587891
		 62 10.340000152587891 63 10.340000152587891 64 10.340000152587891 65 10.340000152587891
		 66 10.340000152587891 67 10.340000152587891 68 10.340000152587891 69 10.340000152587891
		 70 10.340000152587891 71 10.340000152587891 72 10.340000152587891 73 10.340000152587891
		 74 10.340000152587891 75 10.340000152587891 76 10.340000152587891 80 10.340000152587891
		 81 10.340000152587891 82 10.340000152587891 83 10.340000152587891 84 10.340000152587891
		 85 10.340000152587891 86 10.340000152587891 87 10.340000152587891 88 10.340000152587891
		 89 10.340000152587891 90 10.340000152587891 91 10.340000152587891 92 10.340000152587891
		 93 10.340000152587891 94 10.340000152587891 95 10.340000152587891 96 10.340000152587891
		 97 10.340000152587891 98 10.340000152587891 99 10.340000152587891 100 10.340000152587891
		 101 10.340000152587891 102 10.340000152587891 103 10.340000152587891 104 10.340000152587891
		 105 10.340000152587891 106 10.340000152587891 107 10.340000152587891 108 10.340000152587891
		 109 10.340000152587891 110 10.340000152587891 111 10.340000152587891 112 10.340000152587891
		 113 10.340000152587891 114 10.340000152587891 115 10.340000152587891 116 10.340000152587891
		 117 10.340000152587891 118 10.340000152587891 119 10.340000152587891 120 10.340000152587891
		 121 10.340000152587891 122 10.340000152587891 123 10.340000152587891 127 10.340000152587891
		 128 10.340000152587891 129 10.340000152587891 130 10.340000152587891 131 10.340000152587891
		 132 10.340000152587891 133 10.340000152587891 134 10.340000152587891 135 10.340000152587891
		 136 10.340000152587891 137 10.340000152587891 138 10.340000152587891 139 10.340000152587891
		 140 10.340000152587891 141 10.340000152587891 142 10.340000152587891 143 10.340000152587891
		 144 10.340000152587891 145 10.340000152587891 146 10.340000152587891 147 10.340000152587891
		 148 10.340000152587891 149 10.340000152587891 150 10.340000152587891 151 10.340000152587891
		 152 10.340000152587891 153 10.340000152587891 154 10.340000152587891 155 10.340000152587891
		 156 10.340000152587891 157 10.340000152587891 158 10.340000152587891 159 10.340000152587891
		 160 10.340000152587891 161 10.340000152587891 162 10.340000152587891 163 10.340000152587891
		 164 10.340000152587891 165 10.340000152587891 166 10.340000152587891 167 10.340000152587891
		 168 10.340000152587891 169 10.340000152587891 170 10.340000152587891 171 10.340000152587891
		 172 10.340000152587891 173 10.340000152587891 174 10.340000152587891 175 10.340000152587891;
createNode animCurveTA -n "J_tendril_outer_R_rotateX";
	rename -uid "F80E8FAA-47CD-6E1B-1DCB-9890B51962BA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -15.579999923706055 2 -15.579999923706055
		 3 -15.579999923706055 4 -15.579999923706055 5 -15.579999923706055 6 -15.579999923706055
		 7 -15.579999923706055 8 -15.579999923706055 9 -15.579999923706055 10 -15.579999923706055
		 11 -15.579999923706055 12 -15.579999923706055 13 -15.579999923706055 14 -15.579999923706055
		 15 -15.579999923706055 16 -15.579999923706055 17 -15.579999923706055 18 -15.579999923706055
		 19 -15.579999923706055 20 -15.579999923706055 21 -15.579999923706055 22 -15.579999923706055
		 23 -15.579999923706055 24 -15.579999923706055 25 -15.579999923706055 26 -15.579999923706055
		 27 -15.579999923706055 28 -15.579999923706055 29 -15.579999923706055 30 -15.579999923706055
		 31 -15.579999923706055 32 -15.579999923706055 33 -15.579999923706055 34 -15.579999923706055
		 38 -15.579999923706055 39 -15.579999923706055 40 -15.579999923706055 41 -15.579999923706055
		 42 -15.579999923706055 43 -15.579999923706055 44 -15.579999923706055 45 -15.579999923706055
		 46 -15.579999923706055 47 -15.579999923706055 48 -15.579999923706055 49 -15.579999923706055
		 50 -15.579999923706055 51 -15.579999923706055 52 -15.579999923706055 53 -15.579999923706055
		 54 -15.579999923706055 55 -15.579999923706055 56 -15.579999923706055 57 -15.579999923706055
		 58 -15.579999923706055 59 -15.579999923706055 60 -15.579999923706055 61 -15.579999923706055
		 62 -15.579999923706055 63 -15.579999923706055 64 -15.579999923706055 65 -15.579999923706055
		 66 -15.579999923706055 67 -15.579999923706055 68 -15.579999923706055 69 -15.579999923706055
		 70 -15.579999923706055 71 -15.579999923706055 72 -15.579999923706055 73 -15.579999923706055
		 74 -15.579999923706055 75 -15.579999923706055 76 -15.579999923706055 80 -15.579999923706055
		 81 -15.579999923706055 82 -15.579999923706055 83 -15.579999923706055 84 -15.579999923706055
		 85 -15.579999923706055 86 -15.579999923706055 87 -15.579999923706055 88 -15.579999923706055
		 89 -15.579999923706055 90 -15.579999923706055 91 -15.579999923706055 92 -15.579999923706055
		 93 -15.579999923706055 94 -15.579999923706055 95 -15.579999923706055 96 -15.579999923706055
		 97 -15.579999923706055 98 -15.579999923706055 99 -15.579999923706055 100 -15.579999923706055
		 101 -15.579999923706055 102 -15.579999923706055 103 -15.579999923706055 104 -15.579999923706055
		 105 -15.579999923706055 106 -15.579999923706055 107 -15.579999923706055 108 -15.579999923706055
		 109 -15.579999923706055 110 -15.579999923706055 111 -15.579999923706055 112 -15.579999923706055
		 113 -15.579999923706055 114 -15.579999923706055 115 -15.579999923706055 116 -15.579999923706055
		 117 -15.579999923706055 118 -15.579999923706055 119 -15.579999923706055 120 -15.579999923706055
		 121 -15.579999923706055 122 -15.579999923706055 123 -15.579999923706055 127 -15.579999923706055
		 128 -15.579999923706055 129 -15.579999923706055 130 -15.579999923706055 131 -15.579999923706055
		 132 -15.579999923706055 133 -15.579999923706055 134 -15.579999923706055 135 -15.579999923706055
		 136 -15.579999923706055 137 -15.579999923706055 138 -15.579999923706055 139 -15.579999923706055
		 140 -15.579999923706055 141 -15.579999923706055 142 -15.579999923706055 143 -15.579999923706055
		 144 -15.579999923706055 145 -15.579999923706055 146 -15.579999923706055 147 -15.579999923706055
		 148 -15.579999923706055 149 -15.579999923706055 150 -15.579999923706055 151 -15.579999923706055
		 152 -15.579999923706055 153 -15.579999923706055 154 -15.579999923706055 155 -15.579999923706055
		 156 -15.579999923706055 157 -15.579999923706055 158 -15.579999923706055 159 -15.579999923706055
		 160 -15.579999923706055 161 -15.579999923706055 162 -15.579999923706055 163 -15.579999923706055
		 164 -15.579999923706055 165 -15.579999923706055 166 -15.579999923706055 167 -15.579999923706055
		 168 -15.579999923706055 169 -15.579999923706055 170 -15.579999923706055 171 -15.579999923706055
		 172 -15.579999923706055 173 -15.579999923706055 174 -15.579999923706055 175 -15.579999923706055;
createNode animCurveTA -n "J_tendril_outer_R_rotateZ";
	rename -uid "2F88EB5A-4649-27BD-237D-DD8774CA19E5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -10 2 -10 3 -10 4 -10 5 -10 6 -10 7 -10
		 8 -10 9 -10 10 -10 11 -10 12 -10 13 -10 14 -10 15 -10 16 -10 17 -10 18 -10 19 -10
		 20 -10 21 -10 22 -10 23 -10 24 -10 25 -10 26 -10 27 -10 28 -10 29 -10 30 -10 31 -10
		 32 -10 33 -10 34 -10 38 -10 39 -10 40 -10 41 -10 42 -10 43 -10 44 -10 45 -10 46 -10
		 47 -10 48 -10 49 -10 50 -10 51 -10 52 -10 53 -10 54 -10 55 -10 56 -10 57 -10 58 -10
		 59 -10 60 -10 61 -10 62 -10 63 -10 64 -10 65 -10 66 -10 67 -10 68 -10 69 -10 70 -10
		 71 -10 72 -10 73 -10 74 -10 75 -10 76 -10 80 -10 81 -10 82 -10 83 -10 84 -10 85 -10
		 86 -10 87 -10 88 -10 89 -10 90 -10 91 -10 92 -10 93 -10 94 -10 95 -10 96 -10 97 -10
		 98 -10 99 -10 100 -10 101 -10 102 -10 103 -10 104 -10 105 -10 106 -10 107 -10 108 -10
		 109 -10 110 -10 111 -10 112 -10 113 -10 114 -10 115 -10 116 -10 117 -10 118 -10 119 -10
		 120 -10 121 -10 122 -10 123 -10 127 -10 128 -10 129 -10 130 -10 131 -10 132 -10 133 -10
		 134 -10 135 -10 136 -10 137 -10 138 -10 139 -10 140 -10 141 -10 142 -10 143 -10 144 -10
		 145 -10 146 -10 147 -10 148 -10 149 -10 150 -10 151 -10 152 -10 153 -10 154 -10 155 -10
		 156 -10 157 -10 158 -10 159 -10 160 -10 161 -10 162 -10 163 -10 164 -10 165 -10 166 -10
		 167 -10 168 -10 169 -10 170 -10 171 -10 172 -10 173 -10 174 -10 175 -10;
createNode animCurveTA -n "J_tendril_outer_REnd_rotateX";
	rename -uid "2946EF74-4C25-AD36-1B28-71B1B0112B08";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 12.579999923706055 2 12.579999923706055
		 3 12.579999923706055 4 12.579999923706055 5 12.579999923706055 6 12.579999923706055
		 7 12.579999923706055 8 12.579999923706055 9 12.579999923706055 10 12.579999923706055
		 11 12.579999923706055 12 12.579999923706055 13 12.579999923706055 14 12.579999923706055
		 15 12.579999923706055 16 12.579999923706055 17 12.579999923706055 18 12.579999923706055
		 19 12.579999923706055 20 12.579999923706055 21 12.579999923706055 22 12.579999923706055
		 23 12.579999923706055 24 12.579999923706055 25 12.579999923706055 26 12.579999923706055
		 27 12.579999923706055 28 12.579999923706055 29 12.579999923706055 30 12.579999923706055
		 31 12.579999923706055 32 12.579999923706055 33 12.579999923706055 34 12.579999923706055
		 38 12.579999923706055 39 12.579999923706055 40 12.579999923706055 41 12.579999923706055
		 42 12.579999923706055 43 12.579999923706055 44 12.579999923706055 45 12.579999923706055
		 46 12.579999923706055 47 12.579999923706055 48 12.579999923706055 49 12.579999923706055
		 50 12.579999923706055 51 12.579999923706055 52 12.579999923706055 53 12.579999923706055
		 54 12.579999923706055 55 12.579999923706055 56 12.579999923706055 57 12.579999923706055
		 58 12.579999923706055 59 12.579999923706055 60 12.579999923706055 61 12.579999923706055
		 62 12.579999923706055 63 12.579999923706055 64 12.579999923706055 65 12.579999923706055
		 66 12.579999923706055 67 12.579999923706055 68 12.579999923706055 69 12.579999923706055
		 70 12.579999923706055 71 12.579999923706055 72 12.579999923706055 73 12.579999923706055
		 74 12.579999923706055 75 12.579999923706055 76 12.579999923706055 80 12.579999923706055
		 81 12.579999923706055 82 12.579999923706055 83 12.579999923706055 84 12.579999923706055
		 85 12.579999923706055 86 12.579999923706055 87 12.579999923706055 88 12.579999923706055
		 89 12.579999923706055 90 12.579999923706055 91 12.579999923706055 92 12.579999923706055
		 93 12.579999923706055 94 12.579999923706055 95 12.579999923706055 96 12.579999923706055
		 97 12.579999923706055 98 12.579999923706055 99 12.579999923706055 100 12.579999923706055
		 101 12.579999923706055 102 12.579999923706055 103 12.579999923706055 104 12.579999923706055
		 105 12.579999923706055 106 12.579999923706055 107 12.579999923706055 108 12.579999923706055
		 109 12.579999923706055 110 12.579999923706055 111 12.579999923706055 112 12.579999923706055
		 113 12.579999923706055 114 12.579999923706055 115 12.579999923706055 116 12.579999923706055
		 117 12.579999923706055 118 12.579999923706055 119 12.579999923706055 120 12.579999923706055
		 121 12.579999923706055 122 12.579999923706055 123 12.579999923706055 127 12.579999923706055
		 128 12.579999923706055 129 12.579999923706055 130 12.579999923706055 131 12.579999923706055
		 132 12.579999923706055 133 12.579999923706055 134 12.579999923706055 135 12.579999923706055
		 136 12.579999923706055 137 12.579999923706055 138 12.579999923706055 139 12.579999923706055
		 140 12.579999923706055 141 12.579999923706055 142 12.579999923706055 143 12.579999923706055
		 144 12.579999923706055 145 12.579999923706055 146 12.579999923706055 147 12.579999923706055
		 148 12.579999923706055 149 12.579999923706055 150 12.579999923706055 151 12.579999923706055
		 152 12.579999923706055 153 12.579999923706055 154 12.579999923706055 155 12.579999923706055
		 156 12.579999923706055 157 12.579999923706055 158 12.579999923706055 159 12.579999923706055
		 160 12.579999923706055 161 12.579999923706055 162 12.579999923706055 163 12.579999923706055
		 164 12.579999923706055 165 12.579999923706055 166 12.579999923706055 167 12.579999923706055
		 168 12.579999923706055 169 12.579999923706055 170 12.579999923706055 171 12.579999923706055
		 172 12.579999923706055 173 12.579999923706055 174 12.579999923706055 175 12.579999923706055;
createNode animCurveTA -n "J_tendril_outer_REnd_rotateZ";
	rename -uid "4F29161D-4C50-88CB-7A91-C8BF1919EBAA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -10.340000152587891 2 -10.340000152587891
		 3 -10.340000152587891 4 -10.340000152587891 5 -10.340000152587891 6 -10.340000152587891
		 7 -10.340000152587891 8 -10.340000152587891 9 -10.340000152587891 10 -10.340000152587891
		 11 -10.340000152587891 12 -10.340000152587891 13 -10.340000152587891 14 -10.340000152587891
		 15 -10.340000152587891 16 -10.340000152587891 17 -10.340000152587891 18 -10.340000152587891
		 19 -10.340000152587891 20 -10.340000152587891 21 -10.340000152587891 22 -10.340000152587891
		 23 -10.340000152587891 24 -10.340000152587891 25 -10.340000152587891 26 -10.340000152587891
		 27 -10.340000152587891 28 -10.340000152587891 29 -10.340000152587891 30 -10.340000152587891
		 31 -10.340000152587891 32 -10.340000152587891 33 -10.340000152587891 34 -10.340000152587891
		 38 -10.340000152587891 39 -10.340000152587891 40 -10.340000152587891 41 -10.340000152587891
		 42 -10.340000152587891 43 -10.340000152587891 44 -10.340000152587891 45 -10.340000152587891
		 46 -10.340000152587891 47 -10.340000152587891 48 -10.340000152587891 49 -10.340000152587891
		 50 -10.340000152587891 51 -10.340000152587891 52 -10.340000152587891 53 -10.340000152587891
		 54 -10.340000152587891 55 -10.340000152587891 56 -10.340000152587891 57 -10.340000152587891
		 58 -10.340000152587891 59 -10.340000152587891 60 -10.340000152587891 61 -10.340000152587891
		 62 -10.340000152587891 63 -10.340000152587891 64 -10.340000152587891 65 -10.340000152587891
		 66 -10.340000152587891 67 -10.340000152587891 68 -10.340000152587891 69 -10.340000152587891
		 70 -10.340000152587891 71 -10.340000152587891 72 -10.340000152587891 73 -10.340000152587891
		 74 -10.340000152587891 75 -10.340000152587891 76 -10.340000152587891 80 -10.340000152587891
		 81 -10.340000152587891 82 -10.340000152587891 83 -10.340000152587891 84 -10.340000152587891
		 85 -10.340000152587891 86 -10.340000152587891 87 -10.340000152587891 88 -10.340000152587891
		 89 -10.340000152587891 90 -10.340000152587891 91 -10.340000152587891 92 -10.340000152587891
		 93 -10.340000152587891 94 -10.340000152587891 95 -10.340000152587891 96 -10.340000152587891
		 97 -10.340000152587891 98 -10.340000152587891 99 -10.340000152587891 100 -10.340000152587891
		 101 -10.340000152587891 102 -10.340000152587891 103 -10.340000152587891 104 -10.340000152587891
		 105 -10.340000152587891 106 -10.340000152587891 107 -10.340000152587891 108 -10.340000152587891
		 109 -10.340000152587891 110 -10.340000152587891 111 -10.340000152587891 112 -10.340000152587891
		 113 -10.340000152587891 114 -10.340000152587891 115 -10.340000152587891 116 -10.340000152587891
		 117 -10.340000152587891 118 -10.340000152587891 119 -10.340000152587891 120 -10.340000152587891
		 121 -10.340000152587891 122 -10.340000152587891 123 -10.340000152587891 127 -10.340000152587891
		 128 -10.340000152587891 129 -10.340000152587891 130 -10.340000152587891 131 -10.340000152587891
		 132 -10.340000152587891 133 -10.340000152587891 134 -10.340000152587891 135 -10.340000152587891
		 136 -10.340000152587891 137 -10.340000152587891 138 -10.340000152587891 139 -10.340000152587891
		 140 -10.340000152587891 141 -10.340000152587891 142 -10.340000152587891 143 -10.340000152587891
		 144 -10.340000152587891 145 -10.340000152587891 146 -10.340000152587891 147 -10.340000152587891
		 148 -10.340000152587891 149 -10.340000152587891 150 -10.340000152587891 151 -10.340000152587891
		 152 -10.340000152587891 153 -10.340000152587891 154 -10.340000152587891 155 -10.340000152587891
		 156 -10.340000152587891 157 -10.340000152587891 158 -10.340000152587891 159 -10.340000152587891
		 160 -10.340000152587891 161 -10.340000152587891 162 -10.340000152587891 163 -10.340000152587891
		 164 -10.340000152587891 165 -10.340000152587891 166 -10.340000152587891 167 -10.340000152587891
		 168 -10.340000152587891 169 -10.340000152587891 170 -10.340000152587891 171 -10.340000152587891
		 172 -10.340000152587891 173 -10.340000152587891 174 -10.340000152587891 175 -10.340000152587891;
createNode animCurveTA -n "J_toe_L_rotateX";
	rename -uid "ACC66305-4D71-A658-BC54-FF8888376636";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0 3 0 4 0 5 -0.12034400928570392 6 -0.61744356902848385
		 7 -1.3400929743791516 8 -1.8652160358428953 9 -2 10 -2 11 -2 12 -1.8326927911728947
		 13 0.67413258356600547 14 4.4903457384158134 15 6.5 16 6.5 17 6.5 18 6.4585391082763657
		 19 5.8701371361260515 20 4.591491571548743 21 2.9406266119843036 22 1.3589958084327041
		 23 0.23687775958278834 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 -0.036775389192990129 40 -0.21099614967284225 41 -0.63248001933097642 42 -1.4255920372406634
		 43 -2.9055275919365395 44 -5.4009786936884012 45 -8.3178119082807811 46 -10.401713408255254
		 47 -10.381249999999994 48 -7.5709031409438809 49 -3.8873044483418329 50 -2 51 -2
		 52 -2 53 -2 54 -1.1743001700680111 55 2.758503826530565 56 6.5 57 5.4657644114984842
		 58 3.2697471746781983 59 0.99504854078348071 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0 81 0 82 0 83 0 84 0 85 0 86 -0.10603414037177901
		 87 -0.42565601367430822 88 -0.90183939369325239 89 -1.4097497067161524 90 -1.8178774240120501
		 91 -1.9943703691959409 92 -1.5247262037627767 93 -0.46333625637757947 94 0.55204938616069699
		 95 0.99824707695578174 96 0.93858862138605603 97 0.76783593750000256 98 0.50223732461734794
		 99 0.15508872767856785 100 -0.52099123086737775 101 -1.3411688988095354 102 -2 103 -2
		 104 -2 105 -2 106 -2 107 -1.9507168153338945 108 -1.648621753224615 109 -1.1012366678544607
		 110 -0.51498027426992621 111 -0.095658272962375682 112 0 113 0 114 0 115 0 116 0
		 117 0 118 0 119 0 120 0 121 0 122 0 123 0 127 0 128 0.47926815157672292 129 1.7129879346308443
		 130 3.3553489108018804 131 4.9875920311019835 132 6.1365457075712602 133 6.2669553951736612
		 134 5.0583193933785413 135 2.9064564933253911 136 0.49771263038473607 137 -1.3975191495521899
		 138 -2 139 -2 140 -2 141 -2 142 -2 143 -2.163734751071249 144 -2.5267873688125277
		 145 -2.913762670225434 146 -3.172815582563683 147 -3.2081089764030617 148 -3.0378327923058239
		 149 -2.7260202830649702 150 -2.3152251275510145 151 -1.7835396072491518 152 -1.032162069515308
		 153 0 154 2.6986835166408061 155 5.5230829689595904 156 6.4423179996029845 157 5.9609636071040493
		 158 4.9085948201346996 159 3.5530496103068319 160 2.1119774765567021 161 0.88205900990689245
		 162 0.12447367309363042 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTA -n "J_toe_R_rotateX";
	rename -uid "D8F0855F-437F-ED9F-E352-D5B00AC47A34";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.1689000850340141 3 3.6756655373086726
		 4 5.8530628520939638 5 6.376055837905934 6 5.8330417198581355 7 4.9255143052282788
		 8 3.9556160392761233 9 3.0612462199723636 10 2.1014613375537055 11 1.294868873913779
		 12 1 13 1 14 1 15 1 16 0.17741681281887831 17 -1.2617885841836756 18 -1.987242805957794
		 19 -1.80619611644532 20 -1.4127665521423933 21 -0.90480816726660251 22 -0.41815254873816665
		 23 -0.072885460622583581 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 0.72945781554524936 40 2.4932823765359 41 4.5666398906707704 42 6.0742325921853375
		 43 5.9401189852312335 44 3.650635267942536 45 0.23273077325430294 46 -2.4517600199868093
		 47 -3.2078906249999997 48 -2.981895154057717 49 -2.5557909109933026 50 -1.99765157645089
		 51 -1.110691981724331 52 -0.065233451583764396 53 0.71207031250000119 54 1 55 1 56 1
		 57 1.8751223680585911 58 3.7332909693340923 59 5.6580358715993979 60 6.4562959764960652
		 61 5.8172178531568877 62 4.4749634054793797 63 2.7571897645288632 64 1.1528757398955753
		 65 0.18861979581871793 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0
		 81 0.66687453778179373 82 2.1873966750422755 83 4.1364605742685194 84 5.9686667889995189
		 85 7.0239631182841267 86 6.6933208430372702 87 5.015305833415872 88 2.5153431496931962
		 89 -0.15118618852080565 90 -2.2938567442841644 91 -3.2204444484710826 92 -1.5865417131697184
		 93 2.1283231026784719 94 5.6821728515624397 95 7.2467132692920924 96 7.1348536650988548
		 97 6.8995244140625038 98 6.670595792809312 99 6.5415416234853305 100 6.5 101 6.5
		 102 6.5 103 5.5453990075360924 104 3.3644535838997327 105 0.72233541029447301 106 -1.4193182009689671
		 107 -1.9507168153338945 108 -1.648621753224615 109 -1.1012366678544607 110 -0.51498027426992621
		 111 -0.095658272962375682 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 0.073733560640060328 129 0.26353659857255801 130 0.51620752072595433
		 131 0.76732179923152688 132 0.94408395154992075 133 0.8834776975868307 134 0.27915974281353462
		 135 -0.79677172465534396 136 -2.0011436082465304 137 -2.9487595747760951 138 -3.2354220569552412
		 139 -3.1135838817272874 140 -2.848912008285525 141 -2.472403403070814 142 -2.0156489419470858
		 143 -1.5153363206088539 144 -0.96013594144810932 145 -0.30320128852117167 146 0.49625667143189744
		 147 1.6213835166879207 148 3.2234924881288025 149 4.9066879276408448 150 6.0698491449033805
		 151 5.8361880848584198 152 3.628925478342039 153 1 154 -0.65494351750863766 155 -1.7223354022123758
		 156 -1.9822517131488944 157 -1.8341425406539007 158 -1.5103368483727087 159 -1.0932460213650284
		 160 -0.64983924563011497 161 -0.27140277284206998 162 -0.038299593370400627 163 0
		 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_twist_L_rotateX";
	rename -uid "E6CE6049-4DA6-5382-0501-8384CB46792B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 16.72602653503418 2 17.498047504191497
		 3 19.322100230606235 4 21.479169551658792 5 23.573463862304784 6 25.80504119694233
		 7 27.951078474039932 8 29.464558609008787 9 29.000248370473074 10 25.55265676108591
		 11 22.063926366924427 12 20.82338149659974 13 22.048846271344594 14 23.936336169836469
		 15 25.309499740600586 16 25.228688407786038 17 23.674308864846516 18 21.860966117858883
		 19 20.291568502932179 20 17.786321581908634 21 13.727739401162076 22 8.7683932816299102
		 23 4.7402377043451613 24 3.8474526405334468 25 3.8474526405334468 26 3.8474526405334468
		 27 3.8474526405334468 28 3.8474526405334468 29 3.8474526405334468 30 3.8474526405334468
		 31 3.8474526405334468 32 3.8474526405334468 33 3.8474526405334468 34 3.8474526405334468
		 38 25.862966537475586 39 22.449933916419546 40 18.370475459269109 41 14.176968994140637
		 42 10.549327486515047 43 9.1271322738394449 44 10.381024993570483 45 12.513888834687329
		 46 14.298204430732193 47 15.274648513793949 48 15.627910703303863 49 15.817626510505773
		 50 16.083463069052929 51 17.80859258309432 52 19.86642799130264 53 20.557201843261716
		 54 20.639269350862829 55 21.198374519659538 56 22.038131713867188 57 24.986856892107316
		 58 29.512278592327029 59 33.953337461461814 60 36.153791858926112 61 35.217132015111495
		 62 30.099091617979973 63 19.944205414073839 64 10.246197756541065 65 4.8583007918085359
		 66 3.8474526405334468 67 3.8474526405334468 68 3.8474526405334468 69 3.8474526405334468
		 70 3.8474526405334468 71 3.8474526405334468 72 3.8474526405334468 73 3.8474526405334468
		 74 3.8474526405334468 75 3.8474526405334468 76 3.8474526405334468 80 4.6472949981689453
		 81 9.146660618996135 82 13.94347363628092 83 17.753700698777994 84 20.45382039896079
		 85 22.162347726495891 86 23.742995061199736 87 25.827086887257494 88 27.727871643923606
		 89 28.762159944722434 90 28.978735534823674 91 28.835362926483157 92 28.152459424956366
		 93 25.728520387873449 94 22.437004030653473 95 20.772081402137985 96 21.815447126608287
		 97 24.085914171695674 98 26.812571166101758 99 29.088702886800398 100 29.461381036342374
		 101 28.141472475249714 102 25.956069946289062 103 23.589644104821307 104 20.938919433043846
		 105 18.316628829994968 106 16.183510814510232 107 15.271991324927132 108 15.624456831686338
		 109 16.495545808908872 110 17.074373798360632 111 17.21545894969077 112 17.207735061645511
		 113 17.207735061645511 114 17.207735061645511 115 17.207735061645511 116 17.207735061645511
		 117 17.207735061645511 118 17.207735061645511 119 17.207735061645511 120 17.207735061645511
		 121 17.207735061645511 122 17.207735061645511 123 17.207735061645511 127 10.618003845214844
		 128 11.338857902502523 129 12.163615010298432 130 13.03725810685734 131 13.909814251470317
		 132 14.66489251150241 133 15.22291442813111 134 15.549426982853689 135 15.709494803873859
		 136 15.796876420021055 137 15.907901985700034 138 16.313873923051929 139 17.966879597731992
		 140 20.675263626098616 141 23.276607749159634 142 24.540962805230599 143 24.173905921595438
		 144 23.213984735702983 145 22.069610801351306 146 21.225881303646126 147 21.042080078648873
		 148 21.165779186394751 149 21.04203238773589 150 20.72838373816986 151 20.669774551715168
		 152 21.183773103817792 153 22.038131713867188 154 27.056217281881548 155 33.769541442241781
		 156 36.080821432897018 157 35.382442229463933 158 33.153699064919749 159 29.326624271516934
		 160 24.522953029327692 161 20.253362295214011 162 17.634360323776185 163 17.207735061645511
		 164 17.207735061645511 165 17.207735061645511 166 17.207735061645511 167 17.207735061645511
		 168 17.207735061645511 169 17.207735061645511 170 17.207735061645511 171 17.207735061645511
		 172 17.207735061645511 173 17.207735061645511 174 17.207735061645511 175 17.207735061645511;
createNode animCurveTA -n "J_twist_L_rotateY";
	rename -uid "3F54EB84-471E-C341-6EFB-A090ABF43ED0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 10.849032402038574 2 10.906054840892351
		 3 11.12943755445675 4 11.613356558069485 5 12.413604128904893 6 13.409837381073405
		 7 14.347538425947533 8 14.893778030395508 9 12.952256390588623 10 5.497352943477793
		 11 -3.0646252500615536 12 -6.535306992315518 13 -4.6888579853858303 14 -1.3532213044166599
		 15 1.4308280944824219 16 4.2271670220025932 17 6.1557159052333077 18 6.7054600839614871
		 19 6.3918374851820419 20 5.080824324546926 21 2.5819228438771504 22 -0.23005109958800157
		 23 -2.2361373765533465 24 -2.6454908847808838 25 -2.6454908847808838 26 -2.6454908847808838
		 27 -2.6454908847808838 28 -2.6454908847808838 29 -2.6454908847808838 30 -2.6454908847808838
		 31 -2.6454908847808838 32 -2.6454908847808838 33 -2.6454908847808838 34 -2.6454908847808838
		 38 14.70973587036133 39 12.390414595556908 40 9.487455579975828 41 6.3227010726928796
		 42 3.7905044688383751 43 3.1664711585801055 44 4.7820338592204923 45 7.0138928481381049
		 46 8.4245336508102167 47 8.9692274475097662 48 9.0803997909730789 49 9.0091215774331772
		 50 8.8907458997453883 51 5.9075240966242841 52 0.36301625404556181 53 -4.5017720270156945
		 54 -5.3238026033852046 55 0.58563667263531405 56 6.7159309387207031 57 10.528446669900518
		 58 14.595167321704695 59 18.328190975602784 60 19.903335212981617 61 16.780929804315374
		 62 9.3865092027771198 63 2.3633175061488934 64 -1.2463295081010601 65 -2.455510689036883
		 66 -2.6454908847808838 67 -2.6454908847808838 68 -2.6454908847808838 69 -2.6454908847808838
		 70 -2.6454908847808838 71 -2.6454908847808838 72 -2.6454908847808838 73 -2.6454908847808838
		 74 -2.6454908847808838 75 -2.6454908847808838 76 -2.6454908847808838 80 0.1097707599401474
		 81 3.0851839453158352 82 7.1818864529189606 83 9.9489666916882502 84 11.294534967811332
		 85 11.857128515315297 86 12.47709347261379 87 13.563295952934828 88 14.691579117857291
		 89 15.25133516143779 90 15.094741278610655 91 14.653187808990472 92 12.552642672520035
		 93 5.9860756108045514 94 -2.4883490088360465 95 -6.5779073471961986 96 -3.9785110793874718
		 97 1.8209389172493518 98 8.2474901835039329 99 13.147264154469523 100 15.379792056325771
		 101 15.483433695075446 102 14.46670627593994 103 13.361667617502651 104 12.20709516727921
		 105 11.138049775999415 106 10.319931075535663 107 10.027339203444059 108 10.310391784874755
		 109 10.682357273257505 110 10.59997661742872 111 10.170797228012363 112 10.01390266418457
		 113 10.01390266418457 114 10.01390266418457 115 10.01390266418457 116 10.01390266418457
		 117 10.01390266418457 118 10.01390266418457 119 10.01390266418457 120 10.01390266418457
		 121 10.01390266418457 122 10.01390266418457 123 10.01390266418457 127 3.2393937110900879
		 128 3.8559587322887077 129 4.9738309795230009 130 6.3196554032211463 131 7.5479114704150243
		 132 8.4878864061718868 133 8.9414595676542969 134 9.0797178566601797 135 9.1048411032423715
		 136 9.0583247965063372 137 8.9746717015152075 138 8.9204457815005664 139 9.1329409173556719
		 140 9.5938207550048791 141 10.125663484741633 142 10.432755391778588 143 10.734553557259698
		 144 11.09948795527017 145 11.129661027967524 146 10.975540128761407 147 9.8967533380247392
		 148 6.0784070349396364 149 0.23838540573561032 150 -4.5796984210355332 151 -4.838884085124846
		 152 0.70648931261059666 153 6.7159309387207031 154 12.193860694663783 155 17.838742942844103
		 156 19.966337764581851 157 18.936271376365703 158 16.672793940250575 159 14.058017608259831
		 160 11.957301079261887 161 10.697340831051067 162 10.100372683578605 163 10.01390266418457
		 164 10.01390266418457 165 10.01390266418457 166 10.01390266418457 167 10.01390266418457
		 168 10.01390266418457 169 10.01390266418457 170 10.01390266418457 171 10.01390266418457
		 172 10.01390266418457 173 10.01390266418457 174 10.01390266418457 175 10.01390266418457;
createNode animCurveTA -n "J_twist_L_rotateZ";
	rename -uid "3A2225CF-48C2-DFB1-362F-78A4033D5A6F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.1570717096328735 2 -1.5450262972189457
		 3 -2.4918408821389382 4 -3.5503182513259706 5 -4.2167305693399335 6 -4.7070856373863563
		 7 -5.1891391081234222 8 -5.4401019630432135 9 -7.4528432417645769 10 -13.183021212902599
		 11 -16.672767258623018 12 -17.122152045254804 13 -17.28358560967445 14 -17.127336630101109
		 15 -16.627580642700195 16 -14.259857191656321 17 -10.919172054631366 18 -8.3898340358734096
		 19 -6.3955495319147495 20 -4.2222433102585022 21 -2.1649868796160132 22 -0.64429388160859935
		 23 0.24871672211582302 24 0.42024245858192449 25 0.42024245858192449 26 0.42024245858192449
		 27 0.42024245858192449 28 0.42024245858192449 29 0.42024245858192449 30 0.42024245858192449
		 31 0.42024245858192449 32 0.42024245858192449 33 0.42024245858192449 34 0.42024245858192449
		 38 -6.2888383865356445 39 -6.0418133993935426 40 -5.3205349534449908 41 -4.1397666692733814
		 42 -2.5494089897672345 43 -1.8754595373346383 44 -2.4636771121608967 45 -2.6750121188650331
		 46 -2.2539320903750908 47 -1.961435656547545 48 -1.5131335349490453 49 -1.0589397348515228
		 50 -0.65587337957607339 51 -3.7552305291261558 52 -9.9981342302373939 53 -14.303298473358158
		 54 -14.943472206968829 55 -12.308859840018455 56 -8.6315546035766602 57 -7.306384215897034
		 58 -6.4815603615637523 59 -6.2057784003505896 60 -6.0736277986189089 61 -3.692230396956814
		 62 -0.95976546602214674 63 -0.38990039284751665 64 -0.027741126466475707 65 0.33621065261013511
		 66 0.42024245858192449 67 0.42024245858192449 68 0.42024245858192449 69 0.42024245858192449
		 70 0.42024245858192449 71 0.42024245858192449 72 0.42024245858192449 73 0.42024245858192449
		 74 0.42024245858192449 75 0.42024245858192449 76 0.42024245858192449 80 3.1882119178771973
		 81 -0.95008438848476251 82 -3.2492085687124299 83 -3.6553436668390518 84 -3.6549968558549879
		 85 -3.8981738501403997 86 -4.849553204604188 87 -6.7522297190947302 88 -9.4901841614417144
		 89 -12.516997263992701 90 -14.970444667984127 91 -16.086811243057266 92 -16.589879229742639
		 93 -17.297261174763136 94 -17.440374914441801 95 -17.103020685306209 96 -16.942521087857337
		 97 -15.256408673048044 98 -11.39351025094793 99 -7.207750943761658 100 -4.6392984557166539
		 101 -3.6709673350155332 102 -3.5418457984924321 103 -3.0185347519261425 104 -2.4419422665536232
		 105 -1.8959132239113023 106 -1.4528107026999901 107 -1.1678912952511986 108 -0.77318415645069716
		 109 0.008287669597205987 110 1.0622749334470376 111 1.9200827629250907 112 2.1254346370697021
		 113 2.1254346370697021 114 2.1254346370697021 115 2.1254346370697021 116 2.1254346370697021
		 117 2.1254346370697021 118 2.1254346370697021 119 2.1254346370697021 120 2.1254346370697021
		 121 2.1254346370697021 122 2.1254346370697021 123 2.1254346370697021 127 -3.550511360168457
		 128 -3.6286365307180244 129 -3.4148357657410053 130 -2.9724409617437981 131 -2.611301691788904
		 132 -2.2643301011699002 133 -2.0655292026077707 134 -1.87673145586455 135 -1.5933115990441689
		 136 -1.2622144655116969 137 -0.91835043516846548 138 -0.61104015980891468 139 -0.5016055690922907
		 140 -0.64208443403243876 141 -0.95490284456649588 142 -1.1750818336072819 143 -1.4357486370461336
		 144 -1.9798870763019427 145 -2.4957346665153719 146 -2.7880175713416273 147 -3.8907388777702359
		 148 -7.441448556335617 149 -11.909045053202338 150 -14.676160526151575 151 -14.732222740930773
		 152 -12.193905841498154 153 -8.6315546035766602 154 -6.9856065467531376 155 -6.1278452539890003
		 156 -6.073886229973458 157 -4.548517475319751 158 -1.9520399221042559 159 0.25287571727997021
		 160 1.4720864644621228 161 1.9631102519269503 162 2.1107859679472698 163 2.1254346370697021
		 164 2.1254346370697021 165 2.1254346370697021 166 2.1254346370697021 167 2.1254346370697021
		 168 2.1254346370697021 169 2.1254346370697021 170 2.1254346370697021 171 2.1254346370697021
		 172 2.1254346370697021 173 2.1254346370697021 174 2.1254346370697021 175 2.1254346370697021;
createNode animCurveTA -n "J_twist_R_rotateX";
	rename -uid "A65E9CB8-4BC7-E26A-8330-99AA1BE9CDE9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.9756933982368879e-16 2 0.40483232687363024
		 3 0.53509247507459112 4 -2.7071671587771098 5 -5.9261012223861647 6 -8.6120590129068901
		 7 -12.88962690697884 8 -17.695389114379878 9 -21.412421150462968 10 -22.991051668139541
		 11 -23.277334261710951 12 -18.732757121694323 13 -25.756450572626935 14 -23.288740930148535
		 15 -21.211872100830078 16 -20.676650720803107 17 -20.023012572541528 18 -19.730072525024415
		 19 -19.87432071779212 20 -20.181585853647217 21 -20.565480397638009 22 -20.919066704828722
		 23 -21.16167335688662 24 -21.211872100830078 25 -21.211872100830078 26 -21.211872100830078
		 27 -21.211872100830078 28 -21.211872100830078 29 -21.211872100830078 30 -21.211872100830078
		 31 -21.211872100830078 32 -21.211872100830078 33 -21.211872100830078 34 -21.211872100830078
		 38 5.9635401238251114e-15 39 6.500989948516394 40 10.074357909054989 41 11.960249233245845
		 42 13.917222275892891 43 18.917007394265543 44 28.940035210622412 45 40.567766881514615
		 46 49.455862183900109 47 52.695560455322259 48 49.241796220107965 49 5.1579471237105396
		 50 -19.28849898056761 51 -31.002191109302089 52 -38.811031862194014 53 -41.675947418212893
		 54 -42.036460716883361 55 -43.931938608286316 56 -44.834804534912109 57 -40.532037958433818
		 58 -36.75711009158568 59 -34.871081622911959 60 -33.684667007728493 61 -32.189948166710991
		 62 -30.394781184394347 63 -27.856203628294331 64 -24.657041313465779 65 -21.881706038239049
		 66 -21.211872100830078 67 -21.211872100830078 68 -21.211872100830078 69 -21.211872100830078
		 70 -21.211872100830078 71 -21.211872100830078 72 -21.211872100830078 73 -21.211872100830078
		 74 -21.211872100830078 75 -21.211872100830078 76 -21.211872100830078 80 -1.7939342977150823e-14
		 81 -1.9840740289201579 82 -5.4330504717394001 83 -9.2096211165693216 84 -5.2756218522255098
		 85 -2.8323731507872871 86 -12.310606981485881 87 -20.505635260518861 88 -20.847433792574041
		 89 -18.831373681256576 90 -18.215252297581443 91 -19.690346649169946 92 -22.221210975218757
		 93 -23.975153917828376 94 -24.283667770561724 95 -24.13280953481247 96 -25.667733041101528
		 97 -29.182127231359431 98 -32.911570324537685 99 -35.263915737181307 100 -33.548195680978196
		 101 -28.296368732549581 102 -21.211872100830078 103 -20.822382609231123 104 -20.1643163410352
		 105 -19.486138476352298 106 -19.10071377006842 107 -19.447983810269076 108 -20.962523678054588
		 109 -24.804341816181914 110 -29.789215728292671 111 -33.236464908569026 112 -33.959503173828125
		 113 -33.959503173828125 114 -33.959503173828125 115 -33.959503173828125 116 -33.959503173828125
		 117 -33.959503173828125 118 -33.959503173828125 119 -33.959503173828125 120 -33.959503173828125
		 121 -33.959503173828125 122 -33.959503173828125 123 -33.959503173828125 127 -8.6600343595418655e-14
		 128 5.7326138642782718 129 8.7075885464009772 130 9.9917759750408397 131 10.895622869397089
		 132 12.876769315658764 133 17.172669075354431 134 23.460029699312571 135 30.336351689839812
		 136 36.816918640681678 137 42.493949399383666 138 48.310619593177549 139 57.100710569109211
		 140 68.117406188964779 141 78.508271834727026 142 87.238427883803411 143 -79.313622597013193
		 144 -71.520270227321973 145 -64.31163396957939 146 -59.02705168382488 147 -56.179252201793965
		 148 -52.88627233571421 149 -44.380359562674158 150 -29.589151735252024 151 -15.717355216834838
		 152 -15.202406089385315 153 -33.959503173828125 154 -29.442963792116576 155 -21.791036720022881
		 156 -20.185067350106177 157 -20.502782257721545 158 -20.755443752314768 159 -20.950852145345841
		 160 -21.086106648153194 161 -21.168265528958671 162 -21.206769070404729 163 -21.211872100830078
		 164 -21.211872100830078 165 -21.211872100830078 166 -21.211872100830078 167 -21.211872100830078
		 168 -21.211872100830078 169 -21.211872100830078 170 -21.211872100830078 171 -21.211872100830078
		 172 -21.211872100830078 173 -21.211872100830078 174 -21.211872100830078 175 -21.211872100830078;
createNode animCurveTA -n "J_twist_R_rotateY";
	rename -uid "44E8FCFA-430F-F603-79B3-A095659EBF8A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.1380372945600193e-33 2 3.1264479708314759
		 3 6.5600842553583947 4 4.1635127305358042 5 1.6105812469347807 6 1.1044975524502141
		 7 1.3027364271527442 8 2.5604852294921869 9 5.3323903422506707 10 4.0690829542168787
		 11 -2.7317351746265159 12 -3.4195882742502386 13 11.774086904491677 14 28.435260299711825
		 15 17.374282836914062 16 15.714717627994869 17 15.326128141189109 18 15.394270751953126
		 19 15.585306359984436 20 15.993533578022403 21 16.505982765299123 22 16.980202994037647
		 23 17.30663440341041 24 17.374282836914062 25 17.374282836914062 26 17.374282836914062
		 27 17.374282836914062 28 17.374282836914062 29 17.374282836914062 30 17.374282836914062
		 31 17.374282836914062 32 17.374282836914062 33 17.374282836914062 34 17.374282836914062
		 38 -1.5902773592947552e-15 39 -2.2040901399946127 40 -3.7225027417710872 41 -4.8714737415313678
		 42 -6.3527281023661288 43 -8.3302728746399541 44 -9.7428587462139777 45 -12.477385603457094
		 46 -18.697556087261159 47 -22.335614624023439 48 -19.244102309820612 49 34.943521039320565
		 50 43.189637995538249 51 42.178737613444426 52 38.902623476547483 53 33.927479248046865
		 54 27.555037375346284 55 16.143828678437792 56 4.277369499206543 57 6.9815070293878501
		 58 12.580676433869789 59 16.773335777217021 60 18.594355360751251 61 19.734086955576533
		 62 20.826847760988741 63 20.778497095942498 64 19.469884802991036 65 17.804365649320641
		 66 17.374282836914062 67 17.374282836914062 68 17.374282836914062 69 17.374282836914062
		 70 17.374282836914062 71 17.374282836914062 72 17.374282836914062 73 17.374282836914062
		 74 17.374282836914062 75 17.374282836914062 76 17.374282836914062 80 9.213864311005248e-15
		 81 -4.7853015479652283 82 -8.6957775532063977 83 -11.299895992098252 84 -9.8645056092881109
		 85 -8.9717228071803152 86 -14.654942631429797 87 -20.581204477143245 88 -21.784002511609167
		 89 -18.584016849916836 90 -13.116763761768292 91 -8.7289642715453404 92 -7.1287443059542905
		 93 -7.412650519455342 94 -8.4565997834517628 95 -8.956077766763503 96 -7.0805527805270945
		 97 -2.6558194310367784 98 2.5266861771785902 99 7.3934594767021133 100 12.880267274079481
		 101 17.038413282916665 102 17.374282836914062 103 16.36842210111163 104 15.905731387131063
		 105 15.870391080525458 106 16.09884554865733 107 16.223020627311303 108 15.460234225589421
		 109 12.836402267456149 110 8.8739246990680591 111 5.6195574045465229 112 4.8505463600158691
		 113 4.8505463600158691 114 4.8505463600158691 115 4.8505463600158691 116 4.8505463600158691
		 117 4.8505463600158691 118 4.8505463600158691 119 4.8505463600158691 120 4.8505463600158691
		 121 4.8505463600158691 122 4.8505463600158691 123 4.8505463600158691 127 2.0345805931947653e-14
		 128 -1.6462200202692427 129 -2.7404250372938148 130 -3.4614908168616978 131 -4.0817026306744486
		 132 -4.8829542840398839 133 -6.4287164947015514 134 -9.7525435197142407 135 -14.646571580856403
		 136 -20.160779301370891 137 -25.133115189756648 138 -27.538250636713844 139 -27.557705433028087
		 140 -26.138756347656262 141 -24.117504931615333 142 -23.327743141214864 143 41.411787762233182
		 144 35.574323158230108 145 29.688168240759623 146 26.221472193807966 147 26.818807423559164
		 148 30.547244598987159 149 33.351524459688044 150 32.072453406689064 151 26.510909943604982
		 152 17.471398055481693 153 4.8505463600158691 154 9.90534364924169 155 15.278924418921363
		 156 15.838106856835941 157 15.795887097628343 158 15.987711847694145 159 16.321241334587537
		 160 16.726242543961725 161 17.09658069432998 162 17.334225459484831 163 17.374282836914062
		 164 17.374282836914062 165 17.374282836914062 166 17.374282836914062 167 17.374282836914062
		 168 17.374282836914062 169 17.374282836914062 170 17.374282836914062 171 17.374282836914062
		 172 17.374282836914062 173 17.374282836914062 174 17.374282836914062 175 17.374282836914062;
createNode animCurveTA -n "J_twist_R_rotateZ";
	rename -uid "EEB88545-4AF5-240B-6CBF-BCB4E577688C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.192708045940846e-15 2 -0.67482254302238109
		 3 0.28026252176219124 4 2.4037555957969761 5 4.0427568183005054 6 5.6065194318762845
		 7 6.8605860482385372 8 6.2983689193725594 9 0.33424947393548382 10 -13.258258093771669
		 11 -20.215292397506381 12 -24.302143101706797 13 -18.677529408267603 14 13.378748048923429
		 15 32.944198608398445 16 31.975635207626286 17 30.773029066066346 18 30.222037437438967
		 19 30.449945435451003 20 30.959065889695065 21 31.644431837467113 22 32.331245892902615
		 23 32.83564601301336 24 32.944198608398445 25 32.944198608398445 26 32.944198608398445
		 27 32.944198608398445 28 32.944198608398445 29 32.944198608398445 30 32.944198608398445
		 31 32.944198608398445 32 32.944198608398445 33 32.944198608398445 34 32.944198608398445
		 38 -3.1805547185895103e-15 39 -2.6931495006256756 40 -5.7941247544823931 41 -9.2687583541870033
		 42 -12.781747994263965 43 -16.582172801102498 44 -22.463117043281088 45 -30.875859390777826
		 46 -41.022440764608845 47 -55.426197357177784 48 -74.760780698863798 49 46.461547658589588
		 50 51.959950308209308 51 33.42664326364654 52 17.596616306042261 53 7.0800049972533952
		 54 0.71411075679621505 55 -2.853557888878874 56 -1.082589864730835 57 2.1287251818364679
		 58 3.6561744936489751 59 3.9653655587136742 60 5.6728695828748492 61 9.7967467896695037
		 62 15.335640648817531 63 21.982652884461423 64 28.323701954228508 65 32.190614658119735
		 66 32.944198608398445 67 32.944198608398445 68 32.944198608398445 69 32.944198608398445
		 70 32.944198608398445 71 32.944198608398445 72 32.944198608398445 73 32.944198608398445
		 74 32.944198608398445 75 32.944198608398445 76 32.944198608398445 80 -4.7010625034145208e-15
		 81 1.5670450189648846 82 5.8864867259597489 83 10.432822213531836 84 9.1709297861655656
		 85 5.7735529123054246 86 10.64839029786644 87 15.567956892673745 88 16.462424076789901
		 89 16.538936500977496 90 16.828032285031018 91 16.179189651489246 92 13.192378088686427
		 93 8.7204772764404854 94 4.9315570308020309 95 3.3824393158382677 96 3.0353739110498106
		 97 3.0151914475858215 98 4.2793180985733512 99 6.9133050025184835 100 14.048861498847646
		 101 23.841639663655901 102 32.944198608398445 103 32.653597532181507 104 32.184174045961711
		 105 31.394230036871765 106 30.079277437429035 107 28.177668938756053 108 26.743813478129269
		 109 26.195475121011537 110 26.670821707890962 111 27.770724085309876 112 28.140209197998047
		 113 28.140209197998047 114 28.140209197998047 115 28.140209197998047 116 28.140209197998047
		 117 28.140209197998047 118 28.140209197998047 119 28.140209197998047 120 28.140209197998047
		 121 28.140209197998047 122 28.140209197998047 123 28.140209197998047 127 1.8755528678532016e-14
		 128 0.62162189080763464 129 1.6892949618965281 130 2.7680639754722351 131 3.5356579983583085
		 132 3.7393462166990976 133 3.056109946463383 134 0.9343555214129422 135 -2.7086292853378011
		 136 -7.1473358838473038 137 -10.75094669908284 138 -12.467411381386585 139 -16.630646695409485
		 140 -24.587198379516547 141 -34.021196006295597 142 -42.472066984676147 143 -22.356207379545488
		 144 -25.959713399661638 145 -27.946133127314706 146 -27.344518736102131 147 -22.947096032494613
		 148 -12.26879031231327 149 4.1668772451290437 150 21.518056320911974 151 31.14781173274794
		 152 28.633895189856187 153 28.140209197998047 154 27.834749381180512 155 29.672864859564768
		 156 31.054458103781663 157 31.653682019409679 158 32.118768560563623 159 32.476663359979383
		 160 32.72331621195994 161 32.870164283197752 162 32.936021841146513 163 32.944198608398445
		 164 32.944198608398445 165 32.944198608398445 166 32.944198608398445 167 32.944198608398445
		 168 32.944198608398445 169 32.944198608398445 170 32.944198608398445 171 32.944198608398445
		 172 32.944198608398445 173 32.944198608398445 174 32.944198608398445 175 32.944198608398445;
createNode animCurveTA -n "J_wrist_L_rotateX";
	rename -uid "97ABBFD6-461C-408A-8D4A-6EBB4925EF1A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 34.169532775878906 2 35.695199499221076
		 3 39.312585248879024 4 43.651614921806619 5 48.028668863273801 6 52.829577541691911
		 7 57.51514690279798 8 60.849285858154289 9 58.894921467745377 10 50.112136393819547
		 11 44.091467134401107 12 42.745299363155752 13 44.51337419094358 14 47.256633651110583
		 15 49.402072906494148 16 49.189847526720591 17 46.437177924214566 18 43.138772262573234
		 19 40.233144991631413 20 35.405015582760171 21 27.397130935563524 22 17.536158974368973
		 23 9.4814035600545505 24 7.6877803802490225 25 7.6877803802490225 26 7.6877803802490225
		 27 7.6877803802490225 28 7.6877803802490225 29 7.6877803802490225 30 7.6877803802490225
		 31 7.6877803802490225 32 7.6877803802490225 33 7.6877803802490225 34 7.6877803802490225
		 38 52.938579559326172 39 45.285178792606409 40 36.648427824691836 41 28.155396652221704
		 42 20.993366523106896 43 18.190710719093172 44 20.663890621542119 45 24.98534187846283
		 46 28.743746317529357 47 30.823473815917975 48 31.624495617073407 49 32.072500519640592
		 50 32.659811110541938 51 35.578386603277551 52 39.485073203729101 53 41.634383544921882
		 54 42.099718996982183 55 41.940384826017862 56 43.462882995605476 57 50.045610488145577
		 58 60.699683831922087 59 72.005047711547519 60 77.858889186703422 61 74.404351943502618
		 62 61.262943944133056 63 39.958407773450993 64 20.500239494309227 65 9.715294409169223
		 66 7.6877803802490225 67 7.6877803802490225 68 7.6877803802490225 69 7.6877803802490225
		 70 7.6877803802490225 71 7.6877803802490225 72 7.6877803802490225 73 7.6877803802490225
		 74 7.6877803802490225 75 7.6877803802490225 76 7.6877803802490225 80 9.2934980392456055
		 81 18.260572772785114 82 27.828835789987021 83 35.739004764479162 84 41.460125113271516
		 85 45.043033713322899 86 48.258619685565634 87 52.44437674811109 88 56.049914999609953
		 89 57.512595662227291 90 57.138200128433631 91 56.362700843811034 92 54.495496771283804
		 93 49.486823962367446 94 44.592043949944717 95 42.661661608955498 96 43.837986236984193
		 97 47.132854141712137 98 52.959234021391161 99 59.293815186413021 100 61.215648835060499
		 101 58.69153456284392 102 53.720130920410156 103 48.548739768527739 104 42.876390087789247
		 105 37.35684611394452 106 32.924505780237872 107 31.066724598203393 108 31.895738516724816
		 109 33.875051624998711 110 35.221360480347464 111 35.558789437182099 112 35.541526794433594
		 113 35.541526794433594 114 35.541526794433594 115 35.541526794433594 116 35.541526794433594
		 117 35.541526794433594 118 35.541526794433594 119 35.541526794433594 120 35.541526794433594
		 121 35.541526794433594 122 35.541526794433594 123 35.541526794433594 127 21.074821472167969
		 128 22.499846758414279 129 24.162686427127746 130 25.987070935623997 131 27.847940697905145
		 132 29.493105681806995 133 30.698885546245545 134 31.407855711281702 135 31.781215282758883
		 136 32.005194845472069 137 32.273516051963881 138 33.139014617250091 139 36.552058727400627
		 140 42.128977874755826 141 47.497819234909635 142 50.117064847534202 143 49.392532990591867
		 144 47.412371856319659 145 44.973569496994926 146 43.153439607007151 147 42.44000438610064
		 148 42.023824310156762 149 41.797265398312589 150 41.999354002709296 151 42.038192310154841
		 152 41.925197739023737 153 43.462882995605476 154 54.790479464089564 155 71.35372331904712
		 156 77.742923117686274 157 75.825594843228643 158 70.21410227111248 159 61.340940775920018
		 160 50.88660567575581 161 41.881174394938405 162 36.426276848235076 163 35.541526794433594
		 164 35.541526794433594 165 35.541526794433594 166 35.541526794433594 167 35.541526794433594
		 168 35.541526794433594 169 35.541526794433594 170 35.541526794433594 171 35.541526794433594
		 172 35.541526794433594 173 35.541526794433594 174 35.541526794433594 175 35.541526794433594;
createNode animCurveTA -n "J_wrist_L_rotateY";
	rename -uid "7D40C1BE-4E4B-34FA-B201-FD9000ED042D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 21.559198379516602 2 21.76079219568992
		 3 22.447974998371947 4 23.708321524709259 5 25.456116129121003 6 27.497420724289761
		 7 29.402460570891694 8 30.46960372924805 9 27.813432555117572 10 15.967063606653099
		 11 0.38948112904448023 12 -6.3415216155423231 13 -2.4390811618311146 14 4.3152923423818104
		 15 9.7145452499389648 16 14.024515194531604 17 16.122334777773645 18 16.020709844589231
		 19 14.592413922898624 20 11.208094183497687 21 5.6084244770565839 22 -0.35319120604964882
		 23 -4.4848316583503642 24 -5.3131899833679199 25 -5.3131899833679199 26 -5.3131899833679199
		 27 -5.3131899833679199 28 -5.3131899833679199 29 -5.3131899833679199 30 -5.3131899833679199
		 31 -5.3131899833679199 32 -5.3131899833679199 33 -5.3131899833679199 34 -5.3131899833679199
		 38 30.652204513549801 39 26.130361380294879 40 20.155444769366245 41 13.466205749511738
		 42 7.9896058814525626 43 6.5894363951970902 44 9.9290882260272291 45 14.438391559315392
		 46 17.141581642180885 47 18.13450813293457 48 18.228060765436716 49 17.959740487896667
		 50 17.607804670322491 51 12.704662417877699 52 4.1118778441999 53 -3.5998727178573753
		 54 -4.8967160622927173 55 5.5414088833330712 56 16.142694473266602 57 23.109223836052209
		 58 30.383781836535672 59 36.755711301784117 60 39.19377903826382 61 32.375943730432162
		 62 17.948615721287371 63 4.6820142598303738 64 -2.4683551524005254 65 -4.9298927557985399
		 66 -5.3131899833679199 67 -5.3131899833679199 68 -5.3131899833679199 69 -5.3131899833679199
		 70 -5.3131899833679199 71 -5.3131899833679199 72 -5.3131899833679199 73 -5.3131899833679199
		 74 -5.3131899833679199 75 -5.3131899833679199 76 -5.3131899833679199 80 -0.039169881492853165
		 81 6.3187430786224406 82 14.94324278103454 83 20.518676616133558 84 23.138380107453884
		 85 24.293856228672723 86 25.8353445377026 87 28.693226630381254 88 32.073324943031643
		 89 34.564608033296999 90 35.415602648647486 91 35.074165649414049 92 31.244688139310753
		 93 18.667625308493431 94 1.8737320239738757 95 -6.444490292816706 96 -1.3005925302433996
		 97 9.6018663165567624 98 20.616503689611402 99 28.003399057811681 100 30.971600371032363
		 101 30.763221982206584 102 28.965450286865234 103 26.7761279231934 104 24.457296666422604
		 105 22.2942437014677 106 20.627584538394903 107 20.000810354179261 108 20.436350878506282
		 109 20.900208851794808 110 20.386500642085561 111 19.276348547408375 112 18.908233642578125
		 113 18.908233642578125 114 18.908233642578125 115 18.908233642578125 116 18.908233642578125
		 117 18.908233642578125 118 18.908233642578125 119 18.908233642578125 120 18.908233642578125
		 121 18.908233642578125 122 18.908233642578125 123 18.908233642578125 127 7.0731000900268555
		 128 8.3451102166321736 129 10.550905463728775 130 13.143537379389729 131 15.499291943710663
		 132 17.269705013742247 133 18.108413813000634 134 18.326522516886392 135 18.2966341027435
		 136 18.112885099955967 137 17.850879163109528 138 17.644370225395473 139 17.961314300128389
		 140 18.776946197509758 141 19.779480756425528 142 20.382677523183172 143 21.087366684164323
		 144 22.055216087967359 145 22.362199886463124 146 22.202352056167566 147 20.522468341687922
		 148 14.410134951866382 149 4.7241683891617781 150 -3.5685304304802972 151 -4.0427463392597369
		 152 5.7287261290740608 153 16.142694473266602 154 26.129770952117539 155 35.844882723989919
		 156 39.31429932047071 157 36.679086828754045 158 31.45753205809384 159 26.039278236072118
		 160 22.134258164240414 161 19.993766487033998 162 19.04217015656322 163 18.908233642578125
		 164 18.908233642578125 165 18.908233642578125 166 18.908233642578125 167 18.908233642578125
		 168 18.908233642578125 169 18.908233642578125 170 18.908233642578125 171 18.908233642578125
		 172 18.908233642578125 173 18.908233642578125 174 18.908233642578125 175 18.908233642578125;
createNode animCurveTA -n "J_wrist_L_rotateZ";
	rename -uid "FC051F11-4B29-D32D-C16F-D4AFFCE9E721";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.0104966163635254 2 0.40774633649741687
		 3 -1.0247067829487575 4 -2.4637150783519557 5 -2.9296392300777696 6 -2.8218422877362799
		 7 -2.6382523199587453 8 -2.3362368640899658 9 -7.5128489912249652 10 -22.866758486737588
		 11 -33.265519144178249 12 -35.529911371542489 13 -35.065170592853008 14 -33.353728988550145
		 15 -31.195880889892578 16 -25.599348690453844 17 -18.659708627778645 18 -13.822123111724848
		 19 -10.256989982789877 20 -6.7104816176218227 21 -3.6435628548593955 22 -1.2956115297100652
		 23 0.31282287065674552 24 0.66267949342727661 25 0.66267949342727661 26 0.66267949342727661
		 27 0.66267949342727661 28 0.66267949342727661 29 0.66267949342727661 30 0.66267949342727661
		 31 0.66267949342727661 32 0.66267949342727661 33 0.66267949342727661 34 0.66267949342727661
		 38 -5.2612810134887695 39 -6.8678364416855535 40 -7.4253606418241436 41 -6.6206345081329419
		 42 -4.3588249882062291 43 -3.2308710243127172 44 -4.031751590250706 45 -3.7840620750115823
		 46 -2.3428385420730522 47 -1.4511068654060335 48 -0.46335825566795519 49 0.45419305726216852
		 50 1.2650616797208587 51 -5.5481720982613512 52 -19.31060114656168 53 -29.30328250885011
		 54 -30.877780319155452 55 -23.600072250507438 56 -14.264096260070803 57 -9.5076135741735577
		 58 -4.4541328164124012 59 0.33495212206121855 60 2.8746125815196555 61 4.3148066743660944
		 62 3.1322149711944625 63 0.15862928906665164 64 -0.25426008732885075 65 0.46516181021111525
		 66 0.66267949342727661 67 0.66267949342727661 68 0.66267949342727661 69 0.66267949342727661
		 70 0.66267949342727661 71 0.66267949342727661 72 0.66267949342727661 73 0.66267949342727661
		 74 0.66267949342727661 75 0.66267949342727661 76 0.66267949342727661 80 6.3748340606689453
		 81 -1.3657719742035437 82 -4.6242275734494136 83 -4.05165968469624 84 -3.028719900328491
		 85 -2.8960335650918427 86 -4.115344349283597 87 -6.785271215500547 88 -11.051058790839928
		 89 -16.469024695952694 90 -21.454263892748131 91 -24.011427661895791 92 -26.227768857933942
		 93 -30.786297457104531 94 -34.508689139093633 95 -35.511903107344693 96 -34.145373457029599
		 97 -28.568080038309184 98 -18.028724834366759 99 -6.825536506156423 100 -0.45298572988266211
		 101 1.1225687300755154 102 0.098808959126472473 103 -0.086820715697217013 104 -0.12148314783917835
		 105 -0.03781322472447441 106 0.13810893800117244 107 0.44818242381982698 108 1.3934553258618045
		 109 3.2460494693346829 110 5.4317375626734377 111 7.0111318973314951 112 7.3611845970153817
		 113 7.3611845970153817 114 7.3611845970153817 115 7.3611845970153817 116 7.3611845970153817
		 117 7.3611845970153817 118 7.3611845970153817 119 7.3611845970153817 120 7.3611845970153817
		 121 7.3611845970153817 122 7.3611845970153817 123 7.3611845970153817 127 -6.4592256546020508
		 128 -6.4494270797748952 129 -5.7311879532146639 130 -4.4646165081133802 131 -3.338527818191324
		 132 -2.2893085881854844 133 -1.6760975248718848 134 -1.2038110970120868 135 -0.60264432985655225
		 136 0.059729937328291335 137 0.73914123426134071 138 1.4004036491069785 139 1.9558476464024599
		 140 2.2997068347930893 141 2.3627828737440564 142 2.3029326492270243 143 1.8698499619620177
		 144 0.78460594211444223 145 -0.45489187376347467 146 -1.2765420801832685 147 -3.9187788761810394
		 148 -12.247003362025561 149 -22.978540058394017 150 -30.054967772415754 151 -30.289613529751108
		 152 -23.334719423774974 153 -14.264096260070803 154 -7.4764905391356828 155 0.018567858831899851
		 156 2.9039696585200536 157 4.5465478121531948 158 6.8158369252797231 159 8.1166290509051979
		 160 8.2321064272705406 161 7.8216940878970282 162 7.433377422496573 163 7.3611845970153817
		 164 7.3611845970153817 165 7.3611845970153817 166 7.3611845970153817 167 7.3611845970153817
		 168 7.3611845970153817 169 7.3611845970153817 170 7.3611845970153817 171 7.3611845970153817
		 172 7.3611845970153817 173 7.3611845970153817 174 7.3611845970153817 175 7.3611845970153817;
createNode animCurveTA -n "J_wrist_R_rotateX";
	rename -uid "AA032C5B-45D7-03FC-FF61-82A6CBD691A0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.6178810056304578e-14 2 0.77818633030223205
		 3 1.1090590693689133 4 -5.2710173266397238 5 -11.735076529348385 6 -17.083604486499514
		 7 -25.556454963384027 8 -35.115924774169919 9 -43.124129654276132 10 -46.165410537080696
		 11 -44.572042112853254 12 -34.773190924498479 13 -53.829086547102243 14 -67.162315450376212
		 15 -211.27000427246094 16 -211.52257373414722 17 -210.94802387720225 18 -210.57473281860351
		 19 -210.67839202709592 20 -210.87725463023153 21 -211.07847587691197 22 -211.20828126994283
		 23 -211.26308864801112 24 -211.27000427246094 25 -211.27000427246094 26 -211.27000427246094
		 27 -211.27000427246094 28 -211.27000427246094 29 -211.27000427246094 30 -211.27000427246094
		 31 -211.27000427246094 32 -211.27000427246094 33 -211.27000427246094 34 -211.27000427246094
		 38 -360 39 -346.88687609411744 40 -339.4751426450768 41 -335.35987121582031 42 -330.93868904113771
		 43 -320.32821925961247 44 -300.54359716879912 45 -278.44409096646461 46 -300.05394206192398
		 47 -439.90002075195315 48 -458.10434514890397 49 -476.43293984027787 50 -481.24720384979241
		 51 -436.02477978118594 52 -310.73933469250755 53 -293.14581848144536 54 -281.22844467900069
		 55 -273.07698350649468 56 -269.98806762695312 57 -261.7671550094189 58 -255.61695500159749
		 59 -253.53286895654637 60 -251.64567586032061 61 -247.79948905851401 62 -242.04331621380243
		 63 -306.65493044559253 64 -400.87986767009818 65 -392.93327266770967 66 -391.26998901367188
		 67 -391.26998901367188 68 -391.26998901367188 69 -391.26998901367188 70 -391.26998901367188
		 71 -391.26998901367188 72 -391.26998901367188 73 -391.26998901367188 74 -391.26998901367188
		 75 -391.26998901367188 76 -391.26998901367188 80 -900 81 -904.14412715242349 82 -912.02613501775829
		 83 -920.94153364085525 84 -912.40606083461239 85 -1032.7342341448716 86 -980.04039983300004
		 87 -949.868703401527 88 -951.63058396384815 89 -945.07176077363943 90 -940.53287772704118
		 91 -941.35977893066399 92 -945.68147769416737 93 -949.12336383586012 94 -949.8027677764893
		 95 -949.49336459770973 96 -952.13622252740652 97 -958.52818312072736 98 -965.80341185799409
		 99 -970.75713554436823 100 -966.14828492020558 101 -996.43046441526042 102 -1111.27001953125
		 103 -1111.1451253691173 104 -1110.2559180958028 105 -1109.2636195417133 106 -1109.0067458082963
		 107 -1110.6266876743859 108 -1114.8036348459673 109 -943.83833329181255 110 -954.78306845809004
		 111 -962.03339158466895 112 -963.52191162109375 113 -963.52191162109375 114 -963.52191162109375
		 115 -963.52191162109375 116 -963.52191162109375 117 -963.52191162109375 118 -963.52191162109375
		 119 -963.52191162109375 120 -963.52191162109375 121 -963.52191162109375 122 -963.52191162109375
		 123 -963.52191162109375 127 -540 128 -528.54563500073493 129 -522.63733626263161
		 130 -520.13463412810336 131 -518.38703822915727 132 -514.42797782002674 133 -505.62675781548427
		 134 -492.09814149942207 135 -475.84020730684256 136 -458.6295540106637 137 -442.47295268856755
		 138 -428.75021336364745 139 -413.7531662532262 140 -398.2545930175782 141 -384.89114544076995
		 142 -372.97464835536732 143 -356.35106518663679 144 -335.44002426059234 145 -316.77284894211431
		 146 -304.87761001108123 147 -302.04898310283738 148 -304.15740500524089 149 -293.66277538299522
		 150 -313.13423538846502 151 -372.35503347405938 152 -352.6012801204476 153 -243.52192687988278
		 154 -233.39069928122569 155 -372.38609567333339 156 -390.90985355375904 157 -391.2893090536935
		 158 -391.48259179971654 159 -391.53446588224296 160 -391.47475796628163 161 -391.36968577346022
		 162 -391.28564625269064 163 -391.26998901367188 164 -391.26998901367188 165 -391.26998901367188
		 166 -391.26998901367188 167 -391.26998901367188 168 -391.26998901367188 169 -391.26998901367188
		 170 -391.26998901367188 171 -391.26998901367188 172 -391.26998901367188 173 -391.26998901367188
		 174 -391.26998901367188 175 -391.26998901367188;
createNode animCurveTA -n "J_wrist_R_rotateY";
	rename -uid "2BBD5948-40D1-4527-DEAC-4FA2BA6BED28";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.5444437748716082e-14 2 6.2569084822466596
		 3 13.127993899749251 4 8.4576471451788535 5 3.6330877224080216 6 3.0383067408842699
		 7 4.0903510308628581 8 6.8712811737060528 9 10.311994583622129 10 2.5710448061132638
		 11 -12.980298314826424 12 -14.057501292266432 13 13.681423227863593 14 67.531588234804033
		 15 136.83819580078125 16 140.33029234907579 17 141.57576635664336 18 141.68303097534181
		 19 141.22020560361901 20 140.2280379366907 21 138.97626521667169 22 137.81123921621412
		 23 137.00559189206078 24 136.83819580078125 25 136.83819580078125 26 136.83819580078125
		 27 136.83819580078125 28 136.83819580078125 29 136.83819580078125 30 136.83819580078125
		 31 136.83819580078125 32 136.83819580078125 33 136.83819580078125 34 136.83819580078125
		 38 5.4069430004263438e-14 39 -4.0800122423431491 40 -6.3425272625952376 41 -7.6354838466644246
		 42 -9.2509795850117982 43 -10.397070407476154 44 -6.7765789369701528 45 -1.3095968491171277
		 46 37.783422441642244 47 171.68411376953122 48 158.963992970525 49 138.98150499153132
		 50 113.54252078755691 51 96.705593720475022 52 106.20146694528479 53 120.58940780639654
		 54 134.06864119118421 55 154.78144038780343 56 173.46208190917969 57 166.33457222211922
		 58 155.22893504720153 59 147.4118687581043 60 143.03027910795663 61 138.52871281479815
		 62 133.61697944853907 63 97.321282346764747 64 47.542498041367054 65 44.142191143498124
		 66 43.161811828613281 67 43.161811828613281 68 43.161811828613281 69 43.161811828613281
		 70 43.161811828613281 71 43.161811828613281 72 43.161811828613281 73 43.161811828613281
		 74 43.161811828613281 75 43.161811828613281 76 43.161811828613281 80 540 81 549.50269819485413
		 82 556.65628001440143 83 560.4434087344838 84 558.56169524874008 85 658.91512541042948
		 86 606.75764196517446 87 572.70660730842042 88 574.44113028226582 89 569.5137687578266
		 90 559.60311777083677 91 551.16109533691395 92 548.56414932889356 93 550.53214400466607
		 94 554.05905947912299 95 555.68351642323194 96 552.11216551852067 97 543.51093961334243
		 98 533.05212475764995 99 522.59683237192564 100 508.97218705364094 101 474.75276943925485
		 102 403.16180419921875 103 401.06780263700938 104 399.81410536824438 105 399.29306166730606
		 106 399.3224252350995 107 399.36658396950548 108 398.23224215807238 109 505.45340060237953
		 110 510.89584850217858 111 515.12207682395467 112 516.06182861328125 113 516.06182861328125
		 114 516.06182861328125 115 516.06182861328125 116 516.06182861328125 117 516.06182861328125
		 118 516.06182861328125 119 516.06182861328125 120 516.06182861328125 121 516.06182861328125
		 122 516.06182861328125 123 516.06182861328125 127 180 128 183.34645347392799 129 185.70464186550973
		 130 187.34871320954801 131 188.75362351400025 132 190.46439562094289 133 193.4229792031139
		 134 198.92293661685864 135 205.49526253931859 136 210.84167853219168 137 213.90503380366735
		 138 213.08458977976298 139 205.25498853410997 140 191.30550817871105 141 175.81061786269501
		 142 163.56810165834756 143 160.15862173788889 144 162.6350341063519 145 165.73934635656707
		 146 166.18153757891361 147 160.33657997799571 148 145.60357272194838 149 125.15172573982908
		 150 93.834660383335788 151 56.906481055501416 152 60.006530318461131 153 156.06182861328125
		 154 148.65286087137355 155 52.587276484334133 156 39.501936501433249 157 39.679537000077111
		 158 40.238319552994106 159 41.012335453511895 160 41.868430306846584 161 42.616379127964677
		 162 43.084162336148367 163 43.161811828613281 164 43.161811828613281 165 43.161811828613281
		 166 43.161811828613281 167 43.161811828613281 168 43.161811828613281 169 43.161811828613281
		 170 43.161811828613281 171 43.161811828613281 172 43.161811828613281 173 43.161811828613281
		 174 43.161811828613281 175 43.161811828613281;
createNode animCurveTA -n "J_wrist_R_rotateZ";
	rename -uid "9EB37649-48B4-B341-DFAD-0E849920E4EE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.8624990561481461e-14 2 -1.327146573530269
		 3 0.63612465767458704 4 4.6735552320148868 5 7.9065792992684703 6 10.989713179171085
		 7 13.26444948007947 8 11.529947631835938 9 -1.3393120218738466 10 -27.047192574441812
		 11 -38.047926267393585 12 -46.936092531486437 13 -40.959176914445052 14 -3.743809416466688
		 15 -116.04466247558594 16 -118.32763616874266 17 -120.78536388046886 18 -121.87360083007812
		 19 -121.40322584823687 20 -120.34041065587154 21 -118.88418012329672 22 -117.39583840976769
		 23 -116.28569775211569 24 -116.04466247558594 25 -116.04466247558594 26 -116.04466247558594
		 27 -116.04466247558594 28 -116.04466247558594 29 -116.04466247558594 30 -116.04466247558594
		 31 -116.04466247558594 32 -116.04466247558594 33 -116.04466247558594 34 -116.04466247558594
		 38 6.9972205926551595e-14 39 -5.6263989787843736 40 -12.18180975301413 41 -19.417498855590797
		 42 -26.870394475618994 43 -35.186849901003072 44 -46.828660180124288 45 -62.279481143250827
		 46 -43.008190137110411 47 73.782607574462816 48 39.416762060150852 49 11.274055941114593
		 50 -0.23722831961115534 51 32.775693807847553 52 145.15209273523857 53 150.83855712890625
		 54 153.92333504574316 55 162.35026689809666 56 175.111328125 57 179.15370295907366
		 58 178.5619435341504 59 176.40733986698851 60 178.57686699820539 61 186.45258111292003
		 62 198.11419273802048 63 140.29661606187796 64 51.65667202042065 65 61.991482290151168
		 66 63.95533752441407 67 63.95533752441407 68 63.95533752441407 69 63.95533752441407
		 70 63.95533752441407 71 63.95533752441407 72 63.95533752441407 73 63.95533752441407
		 74 63.95533752441407 75 63.95533752441407 76 63.95533752441407 80 540 81 543.34421473911823
		 82 552.87117587679904 83 563.21559484780255 84 559.70935943058566 85 678.25348037351159
		 86 617.04504894152319 87 580.96109054113924 88 583.74086945252202 89 580.90875477257578
		 90 577.94715666276568 91 574.63036450195318 92 568.23085997863063 93 559.85144142825607
		 94 553.10912779708133 95 550.35210658430231 96 548.94978331715072 97 546.93025499725343
		 98 546.43721513872731 99 548.22712085568173 100 559.80724939992547 101 535.46010394813709
		 102 423.95535278320312 103 423.24674144635878 104 422.38383424486432 105 420.89835364267782
		 106 418.17270980251078 107 413.82028025475341 108 409.96747889577131 109 587.40708526237654
		 110 587.35726599650479 111 589.38522686341992 112 590.1514892578125 113 590.1514892578125
		 114 590.1514892578125 115 590.1514892578125 116 590.1514892578125 117 590.1514892578125
		 118 590.1514892578125 119 590.1514892578125 120 590.1514892578125 121 590.1514892578125
		 122 590.1514892578125 123 590.1514892578125 127 180 128 181.07544722218415 129 182.94829213808021
		 130 184.90546185636197 131 186.25624611434159 132 186.31543155618266 133 184.04426887946875
		 134 177.63693872776165 135 166.4962884152082 136 152.3296589682443 137 139.52955497819553
		 138 133.27131133719851 139 127.9912536961692 140 121.61768255615239 141 115.85836625984088
		 142 111.22379498370815 143 109.25243892587935 144 109.81566874005843 145 112.03836688353741
		 146 115.20547370851286 147 119.804238383105 148 128.67700707219572 149 150.52087615172769
		 150 134.33347695586025 151 68.664976539418859 152 85.407152350610346 153 230.15147399902347
		 154 229.7185751371448 155 78.877134506161354 156 59.845442098870578 157 61.038627319835484
		 158 62.002322031695826 159 62.782510341430196 160 63.362156302085538 161 63.740822133774664
		 162 63.929295445974176 163 63.95533752441407 164 63.95533752441407 165 63.95533752441407
		 166 63.95533752441407 167 63.95533752441407 168 63.95533752441407 169 63.95533752441407
		 170 63.95533752441407 171 63.95533752441407 172 63.95533752441407 173 63.95533752441407
		 174 63.95533752441407 175 63.95533752441407;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "70F9B1AB-4F2F-6F3E-31E1-C793E957C69B";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "6AD6AA9C-4424-61B5-0060-CC869E16B6DF";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 175 -ast 1 -aet 175 ";
	setAttr ".st" 6;
select -ne :time1;
	setAttr ".o" 1;
	setAttr ".unw" 1;
select -ne :hardwareRenderingGlobals;
	setAttr ".otfna" -type "stringArray" 22 "NURBS Curves" "NURBS Surfaces" "Polygons" "Subdiv Surface" "Particles" "Particle Instance" "Fluids" "Strokes" "Image Planes" "UI" "Lights" "Cameras" "Locators" "Joints" "IK Handles" "Deformers" "Motion Trails" "Components" "Hair Systems" "Follicles" "Misc. UI" "Ornaments"  ;
	setAttr ".otfva" -type "Int32Array" 22 0 1 1 1 1 1
		 1 1 1 0 0 0 0 0 0 0 0 0
		 0 0 0 0 ;
	setAttr ".fprt" yes;
	setAttr ".rtfm" 1;
select -ne :renderPartition;
	setAttr -s 2 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 5 ".s";
select -ne :postProcessList1;
	setAttr -s 2 ".p";
select -ne :defaultRenderingList1;
select -ne :standardSurface1;
	setAttr ".bc" -type "float3" 0.40000001 0.40000001 0.40000001 ;
	setAttr ".sr" 0.5;
select -ne :initialShadingGroup;
	setAttr ".ro" yes;
select -ne :initialParticleSE;
	setAttr ".ro" yes;
select -ne :defaultRenderGlobals;
	addAttr -ci true -h true -sn "dss" -ln "defaultSurfaceShader" -dt "string";
	setAttr ".dss" -type "string" "standardSurface1";
select -ne :defaultResolution;
	setAttr ".pa" 1;
select -ne :defaultColorMgtGlobals;
	setAttr ".cfe" yes;
	setAttr ".cfp" -type "string" "<MAYA_RESOURCES>/OCIO-configs/Maya2022-default/config.ocio";
	setAttr ".vtn" -type "string" "ACES 1.0 SDR-video (sRGB)";
	setAttr ".vn" -type "string" "ACES 1.0 SDR-video";
	setAttr ".dn" -type "string" "sRGB";
	setAttr ".wsn" -type "string" "ACEScg";
	setAttr ".otn" -type "string" "ACES 1.0 SDR-video (sRGB)";
	setAttr ".potn" -type "string" "ACES 1.0 SDR-video (sRGB)";
select -ne :hardwareRenderGlobals;
	setAttr ".ctrs" 256;
	setAttr ".btrs" 512;
connectAttr "J_root_translateX.o" "J_root.tx";
connectAttr "J_root_translateY.o" "J_root.ty";
connectAttr "J_root_translateZ.o" "J_root.tz";
connectAttr "J_root_rotateX.o" "J_root.rx";
connectAttr "J_root_rotateY.o" "J_root.ry";
connectAttr "J_root.s" "J_pelvis.is";
connectAttr "J_pelvis_translateY.o" "J_pelvis.ty";
connectAttr "J_pelvis_rotateX.o" "J_pelvis.rx";
connectAttr "J_pelvis.s" "J_spine.is";
connectAttr "J_spine_rotateX.o" "J_spine.rx";
connectAttr "J_spine.s" "J_chest.is";
connectAttr "J_chest_rotateX.o" "J_chest.rx";
connectAttr "J_chest.s" "J_neck.is";
connectAttr "J_neck.s" "J_head.is";
connectAttr "J_head_rotateX.o" "J_head.rx";
connectAttr "J_head.s" "J_eye_L.is";
connectAttr "J_head.s" "J_eye_R.is";
connectAttr "J_head.s" "J_jaw.is";
connectAttr "J_jaw_rotateX.o" "J_jaw.rx";
connectAttr "J_head.s" "J_tendril_inner_L.is";
connectAttr "J_tendril_inner_L_rotateX.o" "J_tendril_inner_L.rx";
connectAttr "J_tendril_inner_L_rotateZ.o" "J_tendril_inner_L.rz";
connectAttr "J_tendril_inner_L.s" "J_tendril_inner_LEnd.is";
connectAttr "J_tendril_inner_LEnd_rotateX.o" "J_tendril_inner_LEnd.rx";
connectAttr "J_tendril_inner_LEnd_rotateZ.o" "J_tendril_inner_LEnd.rz";
connectAttr "J_head.s" "J_tendril_outer_L.is";
connectAttr "J_tendril_outer_L_rotateX.o" "J_tendril_outer_L.rx";
connectAttr "J_tendril_outer_L_rotateZ.o" "J_tendril_outer_L.rz";
connectAttr "J_tendril_outer_L.s" "J_tendril_outer_LEnd.is";
connectAttr "J_tendril_outer_LEnd_rotateX.o" "J_tendril_outer_LEnd.rx";
connectAttr "J_tendril_outer_LEnd_rotateZ.o" "J_tendril_outer_LEnd.rz";
connectAttr "J_head.s" "J_tendril_inner_R.is";
connectAttr "J_tendril_inner_R_rotateX.o" "J_tendril_inner_R.rx";
connectAttr "J_tendril_inner_R_rotateZ.o" "J_tendril_inner_R.rz";
connectAttr "J_tendril_inner_R.s" "J_tendril_inner_REnd.is";
connectAttr "J_tendril_inner_REnd_rotateX.o" "J_tendril_inner_REnd.rx";
connectAttr "J_tendril_inner_REnd_rotateZ.o" "J_tendril_inner_REnd.rz";
connectAttr "J_head.s" "J_tendril_outer_R.is";
connectAttr "J_tendril_outer_R_rotateX.o" "J_tendril_outer_R.rx";
connectAttr "J_tendril_outer_R_rotateZ.o" "J_tendril_outer_R.rz";
connectAttr "J_tendril_outer_R.s" "J_tendril_outer_REnd.is";
connectAttr "J_tendril_outer_REnd_rotateX.o" "J_tendril_outer_REnd.rx";
connectAttr "J_tendril_outer_REnd_rotateZ.o" "J_tendril_outer_REnd.rz";
connectAttr "J_tendril_outer_REnd.s" "J_pen.is";
connectAttr "J_pen_rotateX.o" "J_pen.rx";
connectAttr "J_chest.s" "J_clavicle_L.is";
connectAttr "J_clavicle_L_rotateY.o" "J_clavicle_L.ry";
connectAttr "J_clavicle_L_rotateZ.o" "J_clavicle_L.rz";
connectAttr "J_clavicle_L.s" "J_shoulder_L.is";
connectAttr "J_shoulder_L_rotateX.o" "J_shoulder_L.rx";
connectAttr "J_shoulder_L_rotateY.o" "J_shoulder_L.ry";
connectAttr "J_shoulder_L_rotateZ.o" "J_shoulder_L.rz";
connectAttr "J_shoulder_L.s" "J_elbow_L.is";
connectAttr "J_elbow_L_rotateX.o" "J_elbow_L.rx";
connectAttr "J_elbow_L_rotateY.o" "J_elbow_L.ry";
connectAttr "J_elbow_L_rotateZ.o" "J_elbow_L.rz";
connectAttr "J_elbow_L.s" "J_wrist_L.is";
connectAttr "J_wrist_L_rotateX.o" "J_wrist_L.rx";
connectAttr "J_wrist_L_rotateY.o" "J_wrist_L.ry";
connectAttr "J_wrist_L_rotateZ.o" "J_wrist_L.rz";
connectAttr "J_wrist_L.s" "J_palm_L.is";
connectAttr "J_palm_L.s" "J_grip_L.is";
connectAttr "J_grip_L.s" "J_disc.is";
connectAttr "J_palm_L.s" "J_index1_L.is";
connectAttr "J_index1_L.s" "J_index2_L.is";
connectAttr "J_index2_L.s" "J_index3_L.is";
connectAttr "J_palm_L.s" "J_middle1_L.is";
connectAttr "J_middle1_L.s" "J_middle2_L.is";
connectAttr "J_middle2_L.s" "J_middle3_L.is";
connectAttr "J_palm_L.s" "J_ringFinger1_L.is";
connectAttr "J_ringFinger1_L.s" "J_ringFinger2_L.is";
connectAttr "J_ringFinger2_L.s" "J_ringFinger3_L.is";
connectAttr "J_palm_L.s" "J_little1_L.is";
connectAttr "J_little1_L.s" "J_little2_L.is";
connectAttr "J_little2_L.s" "J_little3_L.is";
connectAttr "J_palm_L.s" "J_thumb1_L.is";
connectAttr "J_thumb1_L.s" "J_thumb2_L.is";
connectAttr "J_thumb2_L.s" "J_thumb3_L.is";
connectAttr "J_elbow_L.s" "J_twist_L.is";
connectAttr "J_twist_L_rotateX.o" "J_twist_L.rx";
connectAttr "J_twist_L_rotateY.o" "J_twist_L.ry";
connectAttr "J_twist_L_rotateZ.o" "J_twist_L.rz";
connectAttr "J_shoulder_L.s" "J_elbowCushion_L.is";
connectAttr "J_elbowCushion_L_rotateX.o" "J_elbowCushion_L.rx";
connectAttr "J_elbowCushion_L_rotateY.o" "J_elbowCushion_L.ry";
connectAttr "J_elbowCushion_L_rotateZ.o" "J_elbowCushion_L.rz";
connectAttr "J_shoulder_L.s" "J_mantle_L.is";
connectAttr "J_chest.s" "J_clavicle_R.is";
connectAttr "J_clavicle_R_rotateY.o" "J_clavicle_R.ry";
connectAttr "J_clavicle_R_rotateZ.o" "J_clavicle_R.rz";
connectAttr "J_clavicle_R.s" "J_shoulder_R.is";
connectAttr "J_shoulder_R_rotateX.o" "J_shoulder_R.rx";
connectAttr "J_shoulder_R_rotateY.o" "J_shoulder_R.ry";
connectAttr "J_shoulder_R_rotateZ.o" "J_shoulder_R.rz";
connectAttr "J_shoulder_R.s" "J_elbow_R.is";
connectAttr "J_elbow_R_rotateX.o" "J_elbow_R.rx";
connectAttr "J_elbow_R_rotateY.o" "J_elbow_R.ry";
connectAttr "J_elbow_R_rotateZ.o" "J_elbow_R.rz";
connectAttr "J_elbow_R.s" "J_wrist_R.is";
connectAttr "J_wrist_R_rotateX.o" "J_wrist_R.rx";
connectAttr "J_wrist_R_rotateY.o" "J_wrist_R.ry";
connectAttr "J_wrist_R_rotateZ.o" "J_wrist_R.rz";
connectAttr "J_wrist_R.s" "J_palm_R.is";
connectAttr "J_palm_R.s" "J_grip_R.is";
connectAttr "J_palm_R.s" "J_index1_R.is";
connectAttr "J_index1_R.s" "J_index2_R.is";
connectAttr "J_index2_R.s" "J_index3_R.is";
connectAttr "J_palm_R.s" "J_middle1_R.is";
connectAttr "J_middle1_R.s" "J_middle2_R.is";
connectAttr "J_middle2_R.s" "J_middle3_R.is";
connectAttr "J_palm_R.s" "J_ringFinger1_R.is";
connectAttr "J_ringFinger1_R.s" "J_ringFinger2_R.is";
connectAttr "J_ringFinger2_R.s" "J_ringFinger3_R.is";
connectAttr "J_palm_R.s" "J_little1_R.is";
connectAttr "J_little1_R.s" "J_little2_R.is";
connectAttr "J_little2_R.s" "J_little3_R.is";
connectAttr "J_palm_R.s" "J_thumb1_R.is";
connectAttr "J_thumb1_R.s" "J_thumb2_R.is";
connectAttr "J_thumb2_R.s" "J_thumb3_R.is";
connectAttr "J_elbow_R.s" "J_twist_R.is";
connectAttr "J_twist_R_rotateX.o" "J_twist_R.rx";
connectAttr "J_twist_R_rotateY.o" "J_twist_R.ry";
connectAttr "J_twist_R_rotateZ.o" "J_twist_R.rz";
connectAttr "J_shoulder_R.s" "J_elbowCushion_R.is";
connectAttr "J_elbowCushion_R_rotateX.o" "J_elbowCushion_R.rx";
connectAttr "J_elbowCushion_R_rotateY.o" "J_elbowCushion_R.ry";
connectAttr "J_elbowCushion_R_rotateZ.o" "J_elbowCushion_R.rz";
connectAttr "J_shoulder_R.s" "J_mantle_R.is";
connectAttr "J_chest.s" "J_cape.is";
connectAttr "J_cape_rotateX.o" "J_cape.rx";
connectAttr "J_chest.s" "J_scroll.is";
connectAttr "J_scroll.s" "J_unroll.is";
connectAttr "J_pelvis.s" "J_hip_L.is";
connectAttr "J_hip_L_rotateX.o" "J_hip_L.rx";
connectAttr "J_hip_L_rotateY.o" "J_hip_L.ry";
connectAttr "J_hip_L_rotateZ.o" "J_hip_L.rz";
connectAttr "J_hip_L.s" "J_knee_L.is";
connectAttr "J_knee_L_rotateX.o" "J_knee_L.rx";
connectAttr "J_knee_L_rotateY.o" "J_knee_L.ry";
connectAttr "J_knee_L_rotateZ.o" "J_knee_L.rz";
connectAttr "J_knee_L.s" "J_ankle_L.is";
connectAttr "J_ankle_L_rotateX.o" "J_ankle_L.rx";
connectAttr "J_ankle_L_rotateY.o" "J_ankle_L.ry";
connectAttr "J_ankle_L_rotateZ.o" "J_ankle_L.rz";
connectAttr "J_ankle_L.s" "J_toe_L.is";
connectAttr "J_toe_L_rotateX.o" "J_toe_L.rx";
connectAttr "J_pelvis.s" "J_hipCushion_L.is";
connectAttr "J_hipCushion_L_rotateX.o" "J_hipCushion_L.rx";
connectAttr "J_hipCushion_L_rotateY.o" "J_hipCushion_L.ry";
connectAttr "J_hipCushion_L_rotateZ.o" "J_hipCushion_L.rz";
connectAttr "J_pelvis.s" "J_hip_R.is";
connectAttr "J_hip_R_rotateX.o" "J_hip_R.rx";
connectAttr "J_hip_R_rotateY.o" "J_hip_R.ry";
connectAttr "J_hip_R_rotateZ.o" "J_hip_R.rz";
connectAttr "J_hip_R.s" "J_knee_R.is";
connectAttr "J_knee_R_rotateX.o" "J_knee_R.rx";
connectAttr "J_knee_R_rotateY.o" "J_knee_R.ry";
connectAttr "J_knee_R_rotateZ.o" "J_knee_R.rz";
connectAttr "J_knee_R.s" "J_ankle_R.is";
connectAttr "J_ankle_R_rotateX.o" "J_ankle_R.rx";
connectAttr "J_ankle_R_rotateY.o" "J_ankle_R.ry";
connectAttr "J_ankle_R_rotateZ.o" "J_ankle_R.rz";
connectAttr "J_ankle_R.s" "J_toe_R.is";
connectAttr "J_toe_R_rotateX.o" "J_toe_R.rx";
connectAttr "J_pelvis.s" "J_hipCushion_R.is";
connectAttr "J_hipCushion_R_rotateX.o" "J_hipCushion_R.rx";
connectAttr "J_hipCushion_R_rotateY.o" "J_hipCushion_R.ry";
connectAttr "J_hipCushion_R_rotateZ.o" "J_hipCushion_R.rz";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of 09_MoChao.ma

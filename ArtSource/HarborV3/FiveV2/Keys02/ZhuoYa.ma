//Maya ASCII 2025 scene
//Name: ZhuoYa.ma
//Last modified: Tue, Dec 29, 2026 07:18:19 PM
//Codeset: 936
file -rdi 1 -ns "F" -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ZhuoYa.ma";
file -r -ns "F" -dr 1 -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ZhuoYa.ma";
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "F31E7A05-45E8-C839-98D8-BA86FE7AE19F";
createNode transform -s -n "persp";
	rename -uid "7DA6577E-4DC5-E0D9-9923-2D9B2F77BF94";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "D8BE83B8-41E4-B43E-0DDB-25BA5B4BE554";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "E94783EA-4435-1EF1-4C42-C6B3EF9A86C4";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "CA2F3B5B-4EE5-9799-2BC3-3CA6444681C2";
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
	rename -uid "DA358EAF-472A-DFE7-E271-6E83816003AC";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "FA537D3F-497C-40D1-0F85-79AE351D5895";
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
	rename -uid "7EAD9F2A-4038-9EA8-C10B-3E938A66A29A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "FD65D633-458C-FA4B-EFDC-21B9AF0034C0";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "FBA6F914-4590-CA97-E6EF-01BF83F889B5";
	setAttr -s 12 ".lnk";
	setAttr -s 12 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "AEE60C5B-4EFF-8598-322C-6B872CBFBBC4";
createNode displayLayer -n "defaultLayer";
	rename -uid "7EB629C0-42C0-9DAF-E725-F4927BEA67B1";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "4056BBEF-446F-375F-4E7E-04B389D51F7D";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "422FA00A-431D-B0E5-833A-2CB6E590C5E8";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "DDE910BB-4DA1-30B5-583E-C7900D101A92";
	setAttr -s 141 ".phl";
	setAttr ".phl[1]" 0;
	setAttr ".phl[2]" 0;
	setAttr ".phl[3]" 0;
	setAttr ".phl[4]" 0;
	setAttr ".phl[5]" 0;
	setAttr ".phl[6]" 0;
	setAttr ".phl[7]" 0;
	setAttr ".phl[8]" 0;
	setAttr ".phl[9]" 0;
	setAttr ".phl[10]" 0;
	setAttr ".phl[11]" 0;
	setAttr ".phl[12]" 0;
	setAttr ".phl[13]" 0;
	setAttr ".phl[14]" 0;
	setAttr ".phl[15]" 0;
	setAttr ".phl[16]" 0;
	setAttr ".phl[17]" 0;
	setAttr ".phl[18]" 0;
	setAttr ".phl[19]" 0;
	setAttr ".phl[20]" 0;
	setAttr ".phl[21]" 0;
	setAttr ".phl[22]" 0;
	setAttr ".phl[23]" 0;
	setAttr ".phl[24]" 0;
	setAttr ".phl[25]" 0;
	setAttr ".phl[26]" 0;
	setAttr ".phl[27]" 0;
	setAttr ".phl[28]" 0;
	setAttr ".phl[29]" 0;
	setAttr ".phl[30]" 0;
	setAttr ".phl[31]" 0;
	setAttr ".phl[32]" 0;
	setAttr ".phl[33]" 0;
	setAttr ".phl[34]" 0;
	setAttr ".phl[35]" 0;
	setAttr ".phl[36]" 0;
	setAttr ".phl[37]" 0;
	setAttr ".phl[38]" 0;
	setAttr ".phl[39]" 0;
	setAttr ".phl[40]" 0;
	setAttr ".phl[41]" 0;
	setAttr ".phl[42]" 0;
	setAttr ".phl[43]" 0;
	setAttr ".phl[44]" 0;
	setAttr ".phl[45]" 0;
	setAttr ".phl[46]" 0;
	setAttr ".phl[47]" 0;
	setAttr ".phl[48]" 0;
	setAttr ".phl[49]" 0;
	setAttr ".phl[50]" 0;
	setAttr ".phl[51]" 0;
	setAttr ".phl[52]" 0;
	setAttr ".phl[53]" 0;
	setAttr ".phl[54]" 0;
	setAttr ".phl[55]" 0;
	setAttr ".phl[56]" 0;
	setAttr ".phl[57]" 0;
	setAttr ".phl[58]" 0;
	setAttr ".phl[59]" 0;
	setAttr ".phl[60]" 0;
	setAttr ".phl[61]" 0;
	setAttr ".phl[62]" 0;
	setAttr ".phl[63]" 0;
	setAttr ".phl[64]" 0;
	setAttr ".phl[65]" 0;
	setAttr ".phl[66]" 0;
	setAttr ".phl[67]" 0;
	setAttr ".phl[68]" 0;
	setAttr ".phl[69]" 0;
	setAttr ".phl[70]" 0;
	setAttr ".phl[71]" 0;
	setAttr ".phl[72]" 0;
	setAttr ".phl[73]" 0;
	setAttr ".phl[74]" 0;
	setAttr ".phl[75]" 0;
	setAttr ".phl[76]" 0;
	setAttr ".phl[77]" 0;
	setAttr ".phl[78]" 0;
	setAttr ".phl[79]" 0;
	setAttr ".phl[80]" 0;
	setAttr ".phl[81]" 0;
	setAttr ".phl[82]" 0;
	setAttr ".phl[83]" 0;
	setAttr ".phl[84]" 0;
	setAttr ".phl[85]" 0;
	setAttr ".phl[86]" 0;
	setAttr ".phl[87]" 0;
	setAttr ".phl[88]" 0;
	setAttr ".phl[89]" 0;
	setAttr ".phl[90]" 0;
	setAttr ".phl[91]" 0;
	setAttr ".phl[92]" 0;
	setAttr ".phl[93]" 0;
	setAttr ".phl[94]" 0;
	setAttr ".phl[95]" 0;
	setAttr ".phl[96]" 0;
	setAttr ".phl[97]" 0;
	setAttr ".phl[98]" 0;
	setAttr ".phl[99]" 0;
	setAttr ".phl[100]" 0;
	setAttr ".phl[101]" 0;
	setAttr ".phl[102]" 0;
	setAttr ".phl[103]" 0;
	setAttr ".phl[104]" 0;
	setAttr ".phl[105]" 0;
	setAttr ".phl[106]" 0;
	setAttr ".phl[107]" 0;
	setAttr ".phl[108]" 0;
	setAttr ".phl[109]" 0;
	setAttr ".phl[110]" 0;
	setAttr ".phl[111]" 0;
	setAttr ".phl[112]" 0;
	setAttr ".phl[113]" 0;
	setAttr ".phl[114]" 0;
	setAttr ".phl[115]" 0;
	setAttr ".phl[116]" 0;
	setAttr ".phl[117]" 0;
	setAttr ".phl[118]" 0;
	setAttr ".phl[119]" 0;
	setAttr ".phl[120]" 0;
	setAttr ".phl[121]" 0;
	setAttr ".phl[122]" 0;
	setAttr ".phl[123]" 0;
	setAttr ".phl[124]" 0;
	setAttr ".phl[125]" 0;
	setAttr ".phl[126]" 0;
	setAttr ".phl[127]" 0;
	setAttr ".phl[128]" 0;
	setAttr ".phl[129]" 0;
	setAttr ".phl[130]" 0;
	setAttr ".phl[131]" 0;
	setAttr ".phl[132]" 0;
	setAttr ".phl[133]" 0;
	setAttr ".phl[134]" 0;
	setAttr ".phl[135]" 0;
	setAttr ".phl[136]" 0;
	setAttr ".phl[137]" 0;
	setAttr ".phl[138]" 0;
	setAttr ".phl[139]" 0;
	setAttr ".phl[140]" 0;
	setAttr ".phl[141]" 0;
	setAttr ".ed" -type "dataReferenceEdits" 
		"FRN"
		"FRN" 0
		"FRN" 142
		2 "|F:Controls" "visibility" " 0"
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip.rotateX" 
		"FRN.placeHolderList[1]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip.rotateY" 
		"FRN.placeHolderList[2]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip.rotateZ" 
		"FRN.placeHolderList[3]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip.translateX" 
		"FRN.placeHolderList[4]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip.translateY" 
		"FRN.placeHolderList[5]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip.translateZ" 
		"FRN.placeHolderList[6]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine.rotateX" 
		"FRN.placeHolderList[7]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine.rotateY" 
		"FRN.placeHolderList[8]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine.rotateZ" 
		"FRN.placeHolderList[9]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L.rotateX" 
		"FRN.placeHolderList[10]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L.rotateY" 
		"FRN.placeHolderList[11]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L.rotateZ" 
		"FRN.placeHolderList[12]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L.rotateX" 
		"FRN.placeHolderList[13]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L.rotateY" 
		"FRN.placeHolderList[14]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L.rotateZ" 
		"FRN.placeHolderList[15]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L.rotateX" 
		"FRN.placeHolderList[16]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L.rotateY" 
		"FRN.placeHolderList[17]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L.rotateZ" 
		"FRN.placeHolderList[18]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L.rotateX" 
		"FRN.placeHolderList[19]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L.rotateY" 
		"FRN.placeHolderList[20]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L.rotateZ" 
		"FRN.placeHolderList[21]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L|F:Space_Index3_L|F:CTRL_Index3_L.rotateX" 
		"FRN.placeHolderList[22]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L|F:Space_Index3_L|F:CTRL_Index3_L.rotateY" 
		"FRN.placeHolderList[23]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L|F:Space_Index3_L|F:CTRL_Index3_L.rotateZ" 
		"FRN.placeHolderList[24]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L.rotateX" 
		"FRN.placeHolderList[25]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L.rotateY" 
		"FRN.placeHolderList[26]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L.rotateZ" 
		"FRN.placeHolderList[27]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L.rotateX" 
		"FRN.placeHolderList[28]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L.rotateY" 
		"FRN.placeHolderList[29]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L.rotateZ" 
		"FRN.placeHolderList[30]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L|F:Space_Middle3_L|F:CTRL_Middle3_L.rotateX" 
		"FRN.placeHolderList[31]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L|F:Space_Middle3_L|F:CTRL_Middle3_L.rotateY" 
		"FRN.placeHolderList[32]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L|F:Space_Middle3_L|F:CTRL_Middle3_L.rotateZ" 
		"FRN.placeHolderList[33]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L.rotateX" 
		"FRN.placeHolderList[34]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L.rotateY" 
		"FRN.placeHolderList[35]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L.rotateZ" 
		"FRN.placeHolderList[36]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L.rotateX" 
		"FRN.placeHolderList[37]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L.rotateY" 
		"FRN.placeHolderList[38]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L.rotateZ" 
		"FRN.placeHolderList[39]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L|F:Space_Pinky3_L|F:CTRL_Pinky3_L.rotateX" 
		"FRN.placeHolderList[40]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L|F:Space_Pinky3_L|F:CTRL_Pinky3_L.rotateY" 
		"FRN.placeHolderList[41]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L|F:Space_Pinky3_L|F:CTRL_Pinky3_L.rotateZ" 
		"FRN.placeHolderList[42]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L.rotateX" 
		"FRN.placeHolderList[43]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L.rotateY" 
		"FRN.placeHolderList[44]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L.rotateZ" 
		"FRN.placeHolderList[45]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L.rotateX" 
		"FRN.placeHolderList[46]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L.rotateY" 
		"FRN.placeHolderList[47]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L.rotateZ" 
		"FRN.placeHolderList[48]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L|F:Space_Ring3_L|F:CTRL_Ring3_L.rotateX" 
		"FRN.placeHolderList[49]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L|F:Space_Ring3_L|F:CTRL_Ring3_L.rotateY" 
		"FRN.placeHolderList[50]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L|F:Space_Ring3_L|F:CTRL_Ring3_L.rotateZ" 
		"FRN.placeHolderList[51]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateX" 
		"FRN.placeHolderList[52]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateY" 
		"FRN.placeHolderList[53]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateZ" 
		"FRN.placeHolderList[54]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateX" 
		"FRN.placeHolderList[55]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateY" 
		"FRN.placeHolderList[56]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateZ" 
		"FRN.placeHolderList[57]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R.rotateX" 
		"FRN.placeHolderList[58]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R.rotateY" 
		"FRN.placeHolderList[59]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R.rotateZ" 
		"FRN.placeHolderList[60]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R.rotateX" 
		"FRN.placeHolderList[61]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R.rotateY" 
		"FRN.placeHolderList[62]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R.rotateZ" 
		"FRN.placeHolderList[63]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R|F:Space_Index3_R|F:CTRL_Index3_R.rotateX" 
		"FRN.placeHolderList[64]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R|F:Space_Index3_R|F:CTRL_Index3_R.rotateY" 
		"FRN.placeHolderList[65]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R|F:Space_Index3_R|F:CTRL_Index3_R.rotateZ" 
		"FRN.placeHolderList[66]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R.rotateX" 
		"FRN.placeHolderList[67]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R.rotateY" 
		"FRN.placeHolderList[68]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R.rotateZ" 
		"FRN.placeHolderList[69]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R.rotateX" 
		"FRN.placeHolderList[70]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R.rotateY" 
		"FRN.placeHolderList[71]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R.rotateZ" 
		"FRN.placeHolderList[72]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R|F:Space_Middle3_R|F:CTRL_Middle3_R.rotateX" 
		"FRN.placeHolderList[73]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R|F:Space_Middle3_R|F:CTRL_Middle3_R.rotateY" 
		"FRN.placeHolderList[74]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R|F:Space_Middle3_R|F:CTRL_Middle3_R.rotateZ" 
		"FRN.placeHolderList[75]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R.rotateX" 
		"FRN.placeHolderList[76]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R.rotateY" 
		"FRN.placeHolderList[77]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R.rotateZ" 
		"FRN.placeHolderList[78]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R.rotateX" 
		"FRN.placeHolderList[79]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R.rotateY" 
		"FRN.placeHolderList[80]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R.rotateZ" 
		"FRN.placeHolderList[81]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R|F:Space_Pinky3_R|F:CTRL_Pinky3_R.rotateX" 
		"FRN.placeHolderList[82]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R|F:Space_Pinky3_R|F:CTRL_Pinky3_R.rotateY" 
		"FRN.placeHolderList[83]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R|F:Space_Pinky3_R|F:CTRL_Pinky3_R.rotateZ" 
		"FRN.placeHolderList[84]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R.rotateX" 
		"FRN.placeHolderList[85]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R.rotateY" 
		"FRN.placeHolderList[86]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R.rotateZ" 
		"FRN.placeHolderList[87]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R.rotateX" 
		"FRN.placeHolderList[88]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R.rotateY" 
		"FRN.placeHolderList[89]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R.rotateZ" 
		"FRN.placeHolderList[90]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R|F:Space_Ring3_R|F:CTRL_Ring3_R.rotateX" 
		"FRN.placeHolderList[91]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R|F:Space_Ring3_R|F:CTRL_Ring3_R.rotateY" 
		"FRN.placeHolderList[92]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R|F:Space_Ring3_R|F:CTRL_Ring3_R.rotateZ" 
		"FRN.placeHolderList[93]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateX" 
		"FRN.placeHolderList[94]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateY" 
		"FRN.placeHolderList[95]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateZ" 
		"FRN.placeHolderList[96]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Jaw|F:CTRL_Jaw.rotateX" 
		"FRN.placeHolderList[97]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Jaw|F:CTRL_Jaw.rotateY" 
		"FRN.placeHolderList[98]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Jaw|F:CTRL_Jaw.rotateZ" 
		"FRN.placeHolderList[99]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0.rotateX" 
		"FRN.placeHolderList[100]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0.rotateY" 
		"FRN.placeHolderList[101]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0.rotateZ" 
		"FRN.placeHolderList[102]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1.rotateX" 
		"FRN.placeHolderList[103]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1.rotateY" 
		"FRN.placeHolderList[104]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1.rotateZ" 
		"FRN.placeHolderList[105]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2.rotateX" 
		"FRN.placeHolderList[106]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2.rotateY" 
		"FRN.placeHolderList[107]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2.rotateZ" 
		"FRN.placeHolderList[108]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3.rotateX" 
		"FRN.placeHolderList[109]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3.rotateY" 
		"FRN.placeHolderList[110]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3.rotateZ" 
		"FRN.placeHolderList[111]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4.rotateX" 
		"FRN.placeHolderList[112]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4.rotateY" 
		"FRN.placeHolderList[113]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4.rotateZ" 
		"FRN.placeHolderList[114]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5.rotateX" 
		"FRN.placeHolderList[115]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5.rotateY" 
		"FRN.placeHolderList[116]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5.rotateZ" 
		"FRN.placeHolderList[117]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6.rotateX" 
		"FRN.placeHolderList[118]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6.rotateY" 
		"FRN.placeHolderList[119]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6.rotateZ" 
		"FRN.placeHolderList[120]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6|F:Space_Tail7|F:CTRL_Tail7.rotateX" 
		"FRN.placeHolderList[121]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6|F:Space_Tail7|F:CTRL_Tail7.rotateY" 
		"FRN.placeHolderList[122]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6|F:Space_Tail7|F:CTRL_Tail7.rotateZ" 
		"FRN.placeHolderList[123]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateX" 
		"FRN.placeHolderList[124]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateY" 
		"FRN.placeHolderList[125]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateZ" 
		"FRN.placeHolderList[126]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateX" 
		"FRN.placeHolderList[127]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateY" 
		"FRN.placeHolderList[128]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateZ" 
		"FRN.placeHolderList[129]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateX" 
		"FRN.placeHolderList[130]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateY" 
		"FRN.placeHolderList[131]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateZ" 
		"FRN.placeHolderList[132]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateX" 
		"FRN.placeHolderList[133]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateY" 
		"FRN.placeHolderList[134]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateZ" 
		"FRN.placeHolderList[135]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateX" 
		"FRN.placeHolderList[136]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateY" 
		"FRN.placeHolderList[137]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateZ" 
		"FRN.placeHolderList[138]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateX" 
		"FRN.placeHolderList[139]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateY" 
		"FRN.placeHolderList[140]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateZ" 
		"FRN.placeHolderList[141]" "";
lockNode -l 1 ;
createNode animCurveTA -n "CTRL_Hip_rotateX";
	rename -uid "5E04A404-461D-F2EC-2B41-2ABCA0985E8E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "EF0B7A73-4FD2-B514-255A-5CAC51AC2B84";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -23 2 -18.842 3 -23.588 4 -28.334 5 -33.08
		 6 -33.92 7 -34.76 8 -35.6 9 -34.529 10 -33.458 11 -32.387 12 -31.316000000000003
		 13 -30.245 14 -29.174 15 -27.683 16 -26.192 17 -24.701 18 -23.21 19 -21.719 20 -20.228
		 21 -20.69 22 -21.152 23 -21.614 24 -22.076 25 -22.538 26 -23 27 -23;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "B9D78DA5-4D9E-BFC4-69C0-62883643EFF8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "41BAD293-4669-8708-515D-48B09E7D8E81";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 8 2 10.31 3 7.6733299999999991 4 5.0366700000000009
		 5 2.4 6 1.9333300000000002 7 1.46667 8 1 9 1.595 10 2.19 11 2.785 12 3.38 13 3.975
		 14 4.57 15 5.3983300000000005 16 6.22667 17 7.055 18 7.8833300000000008 19 8.71167
		 20 9.54 21 9.28333 22 9.02667 23 8.77 24 8.51333 25 8.25667 26 8 27 8;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "1A2C123C-44A9-7237-EC17-02A01FE27668";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -4 2 1.082 3 -4.7186700000000013 4 -10.519330000000002
		 5 -16.32 6 -17.34667 7 -18.37333 8 -19.4 9 -18.091 10 -16.782 11 -15.473 12 -14.164
		 13 -12.855 14 -11.546 15 -9.723670000000002 16 -7.90133 17 -6.079 18 -4.25667 19 -2.43433
		 20 -0.612 21 -1.1766700000000003 22 -1.74133 23 -2.306 24 -2.87067 25 -3.4353300000000004
		 26 -4 27 -4;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "B185D383-4C7C-2561-1956-768A00E21266";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "129CF222-47EE-4E74-9C3E-10B58E800C01";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -8.96357 2 -8.90189 3 -8.96792 4 -8.87319
		 5 -8.29794 6 -8.10798 7 -7.8808899999999991 8 -7.6110800000000012 9 -7.94735 10 -8.21673
		 11 -8.43015 12 -8.59668 13 -8.72395 14 -8.81842 15 -8.9056 16 -8.95242 17 -8.96938
		 18 -8.96536 19 -8.94808 20 -8.92435 21 -8.93201 22 -8.93947 23 -8.94655 24 -8.95305
		 25 -8.95879 26 -8.96357 27 -8.96357;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "A6E0C69E-4D7D-3341-DC92-9B88AE23BA42";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 26.71625 2 18.55292 3 27.875700000000002
		 4 37.26179 5 46.65867 6 48.318 7 49.97497 8 51.62898 9 49.51957 10 47.40563 11 45.28832
		 12 43.16867 13 41.04758 14 38.92586 15 35.97238 16 33.020870000000009 17 30.07296
		 18 27.13022 19 24.19412 20 21.26614 21 22.17244 22 23.07963 23 23.98764 24 24.89644
		 25 25.80599 26 26.71625 27 26.71625;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "E508317F-4EB2-DE20-2FB2-51BC408B7F06";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -4.05618 2 -3.50028 3 -4.08656 4 -3.8443899999999998
		 5 -2.54547 6 -2.17264 7 -1.74701 8 -1.26323 9 -1.8696099999999998 10 -2.38393 11 -2.81652
		 12 -3.17586 13 -3.4689 14 -3.7013500000000006 15 -3.9328700000000003 16 -4.06629
		 17 -4.10949 18 -4.06846 19 -3.9476700000000005 20 -3.7503700000000006 21 -3.81954
		 22 -3.88152 23 -3.9362500000000002 24 -3.98366 25 -4.02367 26 -4.05618 27 -4.05618;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "86889260-4592-3E5F-80A7-1185DF0749D6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "675B9C19-4ACD-37ED-3AE1-87B7A67896AA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -17.42222 2 -21.01556 3 -16.91407 4 -12.81259
		 5 -8.71111 6 -7.98519 7 -7.25926 8 -6.53333 9 -7.45889 10 -8.38444 11 -9.31 12 -10.23556
		 13 -11.16111 14 -12.08667 15 -13.37519 16 -14.6637 17 -15.95222 18 -17.24074 19 -18.52926
		 20 -19.81778 21 -19.41852 22 -19.01926 23 -18.62 24 -18.22074 25 -17.82148 26 -17.42222
		 27 -17.42222;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "9F9E3C99-45C0-554A-DE76-B5A182F29701";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.98 3 0.28 4 2.54 5 4.8 6 5.2 7 5.6
		 8 6 9 5.49 10 4.98 11 4.47 12 3.96 13 3.45 14 2.94 15 2.23 16 1.52 17 0.81 18 0.1
		 19 -0.61 20 -1.32 21 -1.1 22 -0.88 23 -0.66 24 -0.44 25 -0.22 26 0 27 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "8A88E1F9-4786-B60E-6C57-B19A9FF22EA2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -39.38702 2 -45.69122 3 -38.48347 4 -31.0374
		 5 -23.16314 6 -21.69571 7 -20.19578 8 -18.65654 9 -20.61185 10 -22.50646 11 -24.35299
		 12 -26.16044 13 -27.93546 14 -29.683149999999998 15 -32.07809000000001 16 -34.43603
		 17 -36.76328 18 -39.06472 19 -41.34418 20 -43.60472 21 -42.90614 22 -42.20591 23 -41.50396
		 24 -40.80022 25 -40.0946 26 -39.38702 27 -39.38702;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "6067226B-48BD-59EB-DDFA-149178AF50EF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 25.8076 2 22.67308 3 26.25895 4 29.972480000000004
		 5 33.81279 6 34.50672 7 35.20541 8 35.90915 9 35.01278 10 34.12449 11 33.24369 12 32.36999
		 13 31.50307 14 30.642740000000003 15 29.45573 16 28.281040000000004 17 27.11862 18 25.96857
		 19 24.83112 20 23.70655 21 24.05361 22 24.40193 23 24.7515 24 25.10231 25 25.45434
		 26 25.8076 27 25.8076;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "1CFFF0E1-430C-3D80-B683-A095E647294A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 16.70543 2 17.25704 3 16.62254 4 15.868659999999998
		 5 14.82839 6 14.589969999999997 7 14.326890000000002 8 14.03381 9 14.401970000000002
		 10 14.723870000000002 11 15.00945 12 15.26596 13 15.498880000000002 14 15.71246 15 15.983849999999999
		 16 16.23141 17 16.46068 18 16.67601 19 16.88092 20 17.07827 21 17.01777 22 16.95672
		 23 16.89503 24 16.83264 25 16.76947 26 16.70543 27 16.70543;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "AE0D6510-47D2-EEDD-FEA7-8DB47F79DB94";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 59.27545 2 64.54536 3 58.450769999999991
		 4 50.93963 5 41.40711 6 39.41408 7 37.29529 8 35.02861 9 37.89165 10 40.52464 11 42.968720000000005
		 12 45.25332 13 47.40033 14 49.42648 15 52.070050000000009 16 54.53139 17 56.8307
		 18 58.983330000000009 19 61.001089999999991 20 62.89311 21 62.31983 22 61.73498 23 61.13835
		 24 60.52972 25 59.90884 26 59.27545 27 59.27545;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "AD3914C2-4B17-91B1-0819-66B86DE843E9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 12.56219 2 14.634230000000002 3 12.26063
		 4 9.72532 5 6.94789 6 6.42172 7 5.88237 8 5.32821 9 6.03209 10 6.71265 11 7.3729999999999993
		 12 8.01551 13 8.64209 14 9.25432 15 10.08521 16 10.8939 17 11.683 18 12.45477 19 13.21122
		 20 13.9542 21 13.72532 22 13.495260000000002 23 13.26397 24 13.03139 25 12.79749
		 26 12.56219 27 12.56219;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "D9F0580B-4502-BE49-91C0-C8A4FB3CFF7A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -15.384460000000002 2 -16.44233 3 -15.224750000000002
		 4 -13.7663 5 -11.775700000000002 6 -11.32865 7 -10.84017 8 -10.30209 9 -10.97906
		 10 -11.57922 11 -12.11785 12 -12.60617 13 -13.05275 14 -13.46436 15 -13.98926 16 -14.46875
		 17 -14.91232 18 -15.32781 19 -15.721850000000002 20 -16.1002 21 -15.98432 22 -15.867280000000001
		 23 -15.748940000000001 24 -15.62913 25 -15.507700000000002 26 -15.384460000000002
		 27 -15.384460000000002;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "99EA9AFD-48F0-DE3A-877F-BF857FDDE394";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -14.43589 2 -14.55805 3 -14.360930000000002
		 4 -13.16479 5 -10.66642 6 -10.0407 7 -9.34268 8 -8.56112 9 -9.54243 10 -10.3932 11 -11.13433
		 12 -11.78073 13 -12.34344 14 -12.83086 15 -13.39617 16 -13.84161 17 -14.177270000000002
		 18 -14.410840000000002 19 -14.54825 20 -14.59416 21 -14.58948 22 -14.57627 23 -14.55443
		 24 -14.52384 25 -14.484370000000002 26 -14.43589 27 -14.43589;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "3DCDE199-4402-8161-BC31-638C40842E55";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 7.4591499999999993 2 8.08129 3 7.3828999999999994
		 4 6.88974 5 6.66987 6 6.66955 7 6.68431 8 6.71634 9 6.67864 10 6.66798 11 6.6802500000000009
		 12 6.7124400000000009 13 6.76228 14 6.828 15 6.94335 16 7.08382 17 7.24715 18 7.43156
		 19 7.63567 20 7.85836 21 7.7874299999999987 22 7.7182200000000005 23 7.6507500000000013
		 24 7.5850700000000009 25 7.52119 26 7.4591499999999993 27 7.4591499999999993;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "EEACC204-427A-91D3-9723-39B24EABF53D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 2.87012 2 3.78151 3 2.73383 4 1.54591
		 5 0.14023 6 -0.14172 7 -0.43711000000000005 8 -0.74813 9 -0.35442 10 0.0149 11 0.36393
		 12 0.69569 13 1.01247 14 1.31607 15 1.71946 16 2.10325 17 2.46997 18 2.82168 19 3.16018
		 20 3.48698 21 3.38688 22 3.28575 23 3.18356 24 3.08025 25 2.97578 26 2.87012 27 2.87012;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "FD9D5B03-4B8C-A986-D1C9-2D8F822068DA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -32.91731 2 -27.40791 3 -34.29826 4 -43.48265
		 5 -13.42273 6 -5.26811 7 1.84059 8 6.69609 9 0.04852 10 -9.68523 11 -20.27795 12 -29.96475
		 13 -37.42019 14 -41.97206 15 -43.557580000000009 16 -41.17742 17 -37.21447 18 -33.39526
		 19 -30.39903 20 -28.36268 21 -28.888570000000005 22 -29.50951 23 -30.22377 24 -31.030540000000002
		 25 -31.929000000000002 26 -32.91731 27 -32.91731;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "5473794F-49E5-ADF7-2C9F-DDB9B2D9E083";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -15.38683 2 -20.93636 3 -15.770480000000001
		 4 -13.77935 5 -1.30845 6 -2.36124 7 -4.97607 8 -9.2373 9 -4.09976 10 -1.59071 11 -1.57312
		 12 -3.70566 13 -7.2180500000000007 14 -11.10077 15 -15.387469999999999 16 -17.14163
		 17 -16.66785 18 -15.50755 19 -15.257799999999998 20 -16.96773 21 -16.18475 22 -15.63675
		 23 -15.305060000000001 24 -15.169400000000001 25 -15.20612 26 -15.38683 27 -15.38683;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "607A408F-4177-9A94-5BFB-CF9ED3E4305E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -24.09264 2 -32.06883 3 -21.51534 4 17.39128
		 5 68.67536 6 77.18271 7 85.24082 8 93.21813 9 83.06069 10 72.56161 11 61.34618 12 49.71452
		 13 38.00104 14 26.37139 15 10.60758 16 -3.7179300000000004 17 -15.211850000000002
		 18 -23.22796 19 -28.18177 20 -30.91869 21 -30.259370000000004 22 -29.43912 23 -28.43723
		 24 -27.22979 25 -25.79066 26 -24.09264 27 -24.09264;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "9AF8CF2D-4CEF-24D2-C2E9-2DB5103E4EAD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -97.64526 2 -38.07809 3 -101.93083000000001
		 4 -90.6071 5 -44.4296 6 -35.90281 7 -27.17797 8 -17.48623 9 -29.62617 10 -40.5937
		 11 -51.50216 12 -62.512220000000006 13 -73.34101 14 -83.48956 15 -95.42276 16 -103.39477
		 17 -105.59027 18 -99.38063 19 -82.12469 20 -57.81469 21 -65.40739 22 -73.11214 23 -80.52357
		 24 -87.24851 25 -93.0023 26 -97.64526 27 -97.64526;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "D8FC7184-497C-8330-D1FF-F797447CD335";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -57.27019 2 -49.98764 3 -54.541480000000007
		 4 -27.29484 5 -12.47498 6 -11.43662 7 -10.30434 8 -8.25652 9 -10.65714 10 -11.99118
		 11 -13.523010000000001 12 -15.77422 13 -19.00328 14 -23.27481 15 -30.74882 16 -39.42144
		 17 -48.40279 18 -56.35246 19 -60.886860000000006 20 -58.83869 21 -60.310889999999993
		 22 -61.01939 23 -60.990240000000007 24 -60.289460000000005 25 -59.013220000000004
		 26 -57.27019 27 -57.27019;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "08E8E307-4169-3B43-0655-53AB3E176017";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 60.13468000000001 2 6.65203 3 65.2654
		 4 76.7748 5 61.85293 6 54.92556 7 45.74722 8 33.15736 9 48.54136 10 58.973989999999993
		 11 66.25023 12 71.167 13 74.29168 14 76.08695 15 76.92 16 75.82441 17 71.72634 18 62.12266
		 19 44.22567 20 21.91943 21 28.60431 22 35.66156 23 42.67902 24 49.26142 25 55.12532
		 26 60.13468000000001 27 60.13468000000001;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "D1FFA48F-4A3D-C8DC-EB85-11A4AAA5CB11";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "94B960CE-433C-7EEB-2A0C-35BD45B67567";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "95F1C1C2-4955-5BDE-9AA1-63B5A369DFE0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 27 -44;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "3570C6F3-435C-468A-2283-0B8BEB7B28D5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "A38E4E5D-4C17-DBDC-E6AC-E9B3095DF6D2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "582C4833-48FF-8807-95E9-0598806BA6A1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "18309C71-4C9C-A0A2-6AA8-B7B9870E40A7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "19BDE21A-41F4-10B8-08E9-AD9674D68F36";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "94109833-47D4-810B-15FD-A5B75002384D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "5BEBF3C3-4E52-70F9-2FFD-D39DCFA1892C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "A9BF0876-4B16-D5AF-0746-018DE326C241";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "37D014D0-4D5B-CF89-176B-9EA0844D2EBF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 27 -44;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "865A7D6C-4489-E653-11AA-29BC0CF47B05";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "08482A44-4839-CD92-DEA2-B9989C49683B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "5F3B3AF4-4FE6-BCBA-DA8E-C3A3A7FBAB17";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "52D98A79-4155-CD7C-20F4-94ACB417AF00";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "E6D3DB1F-4307-C106-BF2B-1FBE2B74172E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "044D7E3F-4E7F-8BD5-DFE3-BDADCEA5B5F4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "E43CCDEA-4A8C-A1F8-EBDB-A5A0499315E2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "BC25AE40-4E6E-2D1A-23A6-83853E28557E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "E17C2C21-4897-4067-70BA-098D33C3E785";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 27 -44;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "08B8DADC-4857-D436-5CC0-D7B9A05ADEFD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "875692DE-40A8-FFCD-7777-4DA0A2E9E8CE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "F39A639F-4E97-BA58-7EE9-51B88AF79921";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "E60606B6-4842-562A-7B84-DDBBD4848AB8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "83AAE945-46ED-9D7C-EE66-8EB3EEE95AF2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "E43DD7BA-4C04-006A-CD88-EB9FF3A0CF02";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "AFE05C92-457F-20B4-CEE3-169D648FF4CF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "9400960D-4617-FA5C-16AC-E499B055CEF4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "90D62F04-4925-5D9D-79EE-0A9DE1460AB4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 27 -44;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "95B9F3A1-4147-484A-1B1D-7A9C097C77C1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "E5C0835B-4402-5D52-E106-50814707EE15";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "2AB0702B-4584-03D6-A97C-55A4C19B6B1D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "6D9F5512-4FBA-7313-E2E6-8D93501A7C16";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "9F997F49-4239-DCE2-13FF-F79664D1FFDC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "0489D2D9-497F-2692-D610-8FB4444D2C1F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "42D5CA34-43C8-45F7-E2B0-87B6F59D434C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -16.1392 2 -19.15357 3 -15.651519999999998
		 4 -10.917090000000002 5 -3.6302100000000004 6 -1.76871 7 0.45045 8 3.27297 9 -0.20553000000000002
		 10 -2.82791 11 -4.97891 12 -6.81967 13 -8.43623 14 -9.88106 15 -11.67004 16 -13.25508
		 17 -14.677740000000002 18 -15.967039999999999 19 -17.14409 20 -18.22474 21 -17.8994
		 22 -17.56567 23 -17.22318 24 -16.87156 25 -16.51038 26 -16.1392 27 -16.1392;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "3525A843-4448-32F4-A869-D1A99195A414";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 21.34508 2 16.65348 3 22.01241 4 27.4419
		 5 32.97299 6 33.96667 7 34.96614 8 35.97235 9 34.69066 10 33.41948 11 32.15708 12 30.90231
		 13 29.654249999999998 14 28.41221 15 26.69205 16 24.98116 17 23.27852 18 21.58329
		 19 19.89477 20 18.21236 21 18.73305 22 19.25429 23 19.7761 24 20.29848 25 20.82147
		 26 21.34508 27 21.34508;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "CC679591-4149-BFF8-FD86-5FAAFD40C070";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -15.87831 2 -16.65455 3 -15.757810000000001
		 4 -14.586739999999999 5 -12.60625 6 -12.050820000000002 7 -11.36196 8 -10.446 9 -11.56855
		 10 -12.36941 11 -12.99565 12 -13.50961 13 -13.944900000000002 14 -14.32222 15 -14.77626
		 16 -15.169429999999998 17 -15.5186 18 -15.83569 19 -16.12953 20 -16.40686 21 -16.32235
		 22 -16.23662 23 -16.14953 24 -16.0609 25 -15.970559999999999 26 -15.87831 27 -15.87831;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "722C6BA1-4D42-8785-A503-9AADDC00E247";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 57.36613 2 65.724000000000018 3 56.09962
		 4 44.73188 5 29.582210000000003 6 26.03435 7 21.93617 8 16.90042 9 23.13383 10 28.03984
		 11 32.22362 12 35.93647 13 39.311720000000008 14 42.43025 15 46.44188 16 50.15403
		 17 53.63065 18 56.91663 19 60.04497 20 63.04077 21 62.12539 22 61.198670000000007
		 23 60.26002 24 59.30884 25 58.344449999999995 26 57.36613 27 57.36613;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "89C494F1-412F-920B-1641-CDBF40ED41EF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -9.24165 2 -11.37144 3 -8.92302 4 -6.17836
		 5 -3.06582 6 -2.46285 7 -1.8371699999999997 8 -1.18059 9 -2.01184 10 -2.79698 11 -3.54916
		 12 -4.27448 13 -4.97653 14 -5.65766 15 -6.57418 16 -7.45668 17 -8.3075 18 -9.12836
		 19 -9.92055 20 -10.68503 21 -10.45107 22 -10.21449 23 -9.97529 24 -9.73343 25 -9.48889
		 26 -9.24165 27 -9.24165;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "2BE518A3-438C-3E90-C0A0-3B91ED9F5936";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 14.91048 2 15.65436 3 14.76119 4 13.00568
		 5 9.58302 6 8.6201 7 7.43911 8 5.89398 9 7.79161 10 9.17141 11 10.2622 12 11.16 13 11.91619
		 14 12.562230000000001 15 13.31642 16 13.93489 17 14.442989999999998 18 14.85858 19 15.194810000000002
		 20 15.46167 21 15.385889999999998 22 15.304000000000002 23 15.21577 24 15.120959999999998
		 25 15.019289999999998 26 14.91048 27 14.91048;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "01E65E92-4B8A-343D-9F6D-1184DB7131F4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -50.65947 2 -54.9681 3 -50.00354 4 -44.08946
		 5 -36.1409 6 -34.26608 7 -32.09196 8 -29.405380000000005 9 -32.72837 10 -35.32662
		 11 -37.53291 12 -39.48477 13 -41.25481 14 -42.886880000000005 15 -44.98185 16 -46.91588
		 17 -48.72296 18 -50.42675 19 -52.04446 20 -53.58906 21 -53.11762 22 -52.63986 23 -52.1555
		 24 -51.66421 25 -51.16566 26 -50.65947 27 -50.65947;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "98F24321-4ACC-45FA-B56C-339189512A0E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -17.37275 2 -15.484829999999999 3 -17.65434
		 4 -20.1453 5 -23.39444 6 -24.14591 7 -25.0093 8 -26.062820000000002 9 -24.75752 10 -23.72158
		 11 -22.83265 12 -22.0397 13 -21.31549 14 -20.64335 15 -19.77409 16 -18.96439 17 -18.20057
		 18 -17.4728 19 -16.77366 20 -16.0973 21 -16.30474 22 -16.51404 23 -16.72534 24 -16.93879
		 25 -17.15453 26 -17.37275 27 -17.37275;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "FAF3DA6F-432D-8867-0B46-9388E80C6913";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 17.78932 2 17.67449 3 17.799960000000002
		 4 17.80835 5 17.54482 6 17.4321 7 17.2758 8 17.04383 9 17.32443 10 17.49834 11 17.61559
		 12 17.696760000000005 13 17.75263 14 17.78968 15 17.8176 16 17.82454 17 17.815340000000003
		 18 17.79331 19 17.7608 20 17.71955 21 17.73319 22 17.74607 23 17.75817 24 17.76944
		 25 17.77984 26 17.78932 27 17.78932;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "039B129B-43D8-753F-ABAB-6F861F784641";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -9.91829 2 -14.890820000000001 3 -9.02928
		 4 8.35275 5 150.78105 6 155.03427 7 157.80212000000003 8 159.76477 9 157.14065 10 152.94972
		 11 145.01819 12 124.90194999999999 13 66.17896 14 20.89483 15 3.15342 16 -3.40885
		 17 -7.06711 18 -9.6099 19 -11.63242 20 -13.387730000000001 21 -12.86334 22 -12.32287
		 23 -11.76284 24 -11.17907 25 -10.56636 26 -9.91829 27 -9.91829;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "73CD7EDA-4F1A-C055-E6D7-96AD818B7404";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 71.01306 2 60.31815 3 72.51386 4 84.34634
		 5 82.96547 6 80.93935 7 78.88864 8 76.82552 9 79.45415 10 82.05809 11 84.59655 12 86.88937
		 13 87.84935 14 86.23527 15 82.78705 16 79.1007 17 75.34321 18 71.54949 19 67.73186
		 20 63.896350000000005 21 65.08648 22 66.27516 23 67.46229 24 68.64774 25 69.83139
		 26 71.01306 27 71.01306;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "747C29A5-468E-A072-6BD3-3FB797E1DFBE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 27.99289 2 26.819650000000003 3 28.42598
		 4 42.88235 5 183.77798 6 187.91384000000002 7 190.61331 8 192.55811000000003 9 189.96569
		 10 185.88786 11 178.14793 12 158.29944 13 99.91846 14 55.04907 15 38.00383 16 32.27356
		 17 29.581060000000004 18 28.13612 19 27.34218 20 26.945030000000003 21 27.0348 22 27.15302
		 23 27.30318 24 27.489530000000002 25 27.71727 26 27.99289 27 27.99289;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "CE571F2B-4598-AAEC-2E57-52BD26FC36A0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -74.84916 2 -93.35693 3 -72.46999 4 -55.00599
		 5 -39.86885 6 -37.36101 7 -34.89275 8 -32.45926 9 -35.56785 10 -38.73512 11 -41.9709
		 12 -45.28477 13 -48.68641 14 -52.18592 15 -57.2409 16 -62.53739 17 -68.10937 18 -73.99325
		 19 -80.22603 20 -86.84176 21 -84.74911 22 -82.69512 23 -80.67904 24 -78.69999 25 -76.75704
		 26 -74.84916 27 -74.84916;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "E8606FE9-457F-05D1-E2C1-9DAFACC16018";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 49.38555 2 54.72239 3 48.52775 4 40.96568
		 5 32.52708 6 30.94901 7 29.342740000000003 8 27.70587 9 29.787400000000005 10 31.820309999999996
		 11 33.80899 12 35.75615 13 37.66314 14 39.53008 15 42.06026 16 44.50397 17 46.84991
		 18 49.0816 19 51.17683 20 53.10699 21 52.52855000000001 22 51.93205 23 51.31853 24 50.689
		 25 50.04438 26 49.38555 27 49.38555;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "3653F73C-4509-12B3-4BF9-76B5A064EF78";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -47.21886 2 -58.51016 3 -45.8355 4 -36.10544
		 5 -28.04441 6 -26.71033 7 -25.39076 8 -24.08051 9 -25.75249 10 -27.44195 11 -29.15959
		 12 -30.916069999999998 13 -32.72235 14 -34.58991 15 -37.31501 16 -40.21837 17 -43.339140000000008
		 18 -46.71942 19 -50.40256 20 -54.42959 21 -53.14279 22 -51.89141 23 -50.674450000000007
		 24 -49.49083000000001 25 -48.33937 26 -47.21886 27 -47.21886;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "E55D1138-4563-E6F6-98B3-4E81D7182BB7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "4BEB413F-4B3D-8F43-9D07-E4B9AFB9C7FC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "5AE65CBA-4DE2-1645-9212-FEBF0467AFD4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 27 44;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "6D03EF3A-4743-B87A-344E-74920DCCDC06";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "D1BBA649-4FAD-0114-0E09-C3915562D446";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "991DB6C7-46F1-A7B6-7D27-BD81086CAB3C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "3A06A8B8-421A-1260-CD4A-C990E2F49672";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "E348B919-4C30-259C-A401-6B959F046D6E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "884CF566-4290-1C93-BA7B-63AF9B2E9858";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "F02D54EE-45F6-0392-ED9C-07871F660F25";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "BA72FF81-4A4C-D747-F756-589CEAB96999";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "C00854D2-4B29-C468-9F13-25BB99FB0432";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 27 44;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "D49B29D2-4CE4-C4C3-9DEE-A985374EE29A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "27B7E9B1-4240-A1F5-CB2A-85991C645E3D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "E7E0B5C7-4D02-8031-DFE7-FDBFF20BB0D1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "54635B72-42A3-8210-AE2A-B885DF381AA0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "8E54A41D-4AC8-9AD8-A4A1-258428586C09";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "9072C8DE-466B-E1E9-46AC-FC832E473A4D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "C27B5340-4423-F641-937C-0FA61B63BC93";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "218764C3-4429-5110-6255-98B44C1D61FF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "69331FAF-425C-CFD3-36D7-5F87E630275F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 27 44;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "0D905346-4681-F46B-5525-21B1D2F15F97";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "7A1E09DB-4816-19B6-DA8A-15B45D3D5BC2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "D3F1A6E8-44FA-DC4E-D286-AC98EF9DB971";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "E6D661EF-44A0-A2E4-3555-FC933A837CFB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "03E58205-4ECB-E5F2-66EC-BA95D88FFB7B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "E7BCB69B-4BD8-B1C6-D98C-2CAC533F47BA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "C3214C59-46B1-8298-96F9-D08068EBBBDE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "4331F750-47A5-FD6B-963B-7696103156A0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "04A43686-40D8-5833-619B-DAB5F125B11B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 27 44;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "409DCBB1-439D-67E8-5B38-619487CD90AC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "BB052DD5-453D-B044-47C5-0F8650BAD649";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "88D05F5C-49BE-56B2-4C68-45A56E8EDD47";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "64798B11-4944-CDE0-B62C-E28A04DA83E2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "0F8657AC-4748-AC5E-CBDD-51B0803EFE9B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "050F9866-4612-E56F-92CC-D2A6ABD411CA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Jaw_rotateX";
	rename -uid "D46AF6E2-4B54-C7D9-21EF-F1AEA39CE09B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 0 3 0.56 4 5.08 5 9.6 6 10.4 7 11.2
		 8 12.000000000000002 9 10.98 10 9.96 11 8.94 12 7.92 13 6.9 14 5.88 15 4.46 16 3.04
		 17 1.62 18 0.2 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0;
createNode animCurveTA -n "CTRL_Jaw_rotateY";
	rename -uid "A0BBE372-4C2D-571B-2695-37AC941E52FD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Jaw_rotateZ";
	rename -uid "4421B48B-4AF6-B205-F366-318108510FA4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail0_rotateX";
	rename -uid "B2656FFC-4CEE-7723-4F25-C898207E135E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail0_rotateY";
	rename -uid "C8D830A6-4FFC-B490-1E93-D4A86ABEF0FF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 1.60039 2 3.08482 3 4.34572 4 5.29175
		 5 5.85434 6 5.99274 7 5.69691 8 4.9883 9 3.9182400000000004 10 2.56428 11 1.0245100000000003
		 12 -0.58949 13 -2.16078 14 -3.5755000000000003 15 -4.73115 16 -5.54399 17 -5.95512
		 18 -5.93475 19 -5.48436 20 -4.63659 21 -3.45285 22 -2.01893 23 -0.43872 24 1.17328
		 25 2.70026 26 4.03159 27 4.03159;
createNode animCurveTA -n "CTRL_Tail0_rotateZ";
	rename -uid "505527E4-4E8E-96A6-59F3-F2BBA2D1BA57";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail1_rotateX";
	rename -uid "7CE3B1A9-4120-B33A-0DEB-49B6F2AEA3B0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail1_rotateY";
	rename -uid "F608DA23-4FE5-FCDC-F9EF-82B83084A152";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -0.89663 2 0.71827 3 2.28113 4 3.6787000000000005
		 5 4.80972 6 5.59223 7 5.96955 8 5.91432 9 5.43054 10 4.5532800000000009 11 3.3461
		 12 1.89647 13 0.30942 14 -1.30005 15 -2.8153200000000003 16 -4.1266 17 -5.13887 18 -5.77879
		 19 -5.99998 20 -5.78643 21 -5.15361 22 -4.14736 23 -2.8406 24 -1.32802 25 0.28079
		 26 1.86925 27 1.86925;
createNode animCurveTA -n "CTRL_Tail1_rotateZ";
	rename -uid "22A27ACC-4BDB-C028-5B0C-B5AFE1BE7676";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail2_rotateX";
	rename -uid "6B2FD69E-49DA-3177-2DFD-22A17051E8B7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail2_rotateY";
	rename -uid "F3023C3E-49FF-02AF-13CE-BC9012E0E1BF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -3.23779 2 -1.7731200000000003 3 -0.17997
		 4 1.42622 5 2.92906 6 4.21968 7 5.20454 8 5.81229 9 5.9988900000000012 10 5.75083
		 11 5.08607 12 4.05278 13 2.72583 14 1.20138 15 -0.41012 16 -1.99191 17 -3.42937 18 -4.61834
		 19 -5.47267 20 -5.93047 21 -5.9585500000000007 22 -5.55489 23 -4.74873 24 -3.59848
		 25 -2.1875 26 -0.61801 27 -0.61801;
createNode animCurveTA -n "CTRL_Tail2_rotateZ";
	rename -uid "024BB1CF-4C31-11CF-4663-6ABED09E1473";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail3_rotateX";
	rename -uid "DA56AC18-4A7E-7136-3475-11BF35238096";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail3_rotateY";
	rename -uid "391E4BD4-4ACC-0ED8-2EC9-5A9635B86476";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -5.01616 2 -3.9563099999999998 3 -2.60979
		 4 -1.07418 5 0.53927 6 2.11365 7 3.5348700000000006 8 4.69996 9 5.5245 10 5.94875
		 11 5.94196 12 5.50463 13 4.66844 14 3.4939800000000005 15 2.06636 16 0.48901000000000006
		 17 -1.12377 18 -2.65512 19 -3.9940900000000004 20 -5.04366 21 -5.72777 22 -5.99685
		 23 -5.83142 24 -5.24345 25 -4.27555 26 -2.9978500000000006 27 -2.9978500000000006;
createNode animCurveTA -n "CTRL_Tail3_rotateZ";
	rename -uid "61277436-4D27-ED49-91D4-9FAC1682973A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail4_rotateX";
	rename -uid "2575AA1D-4176-CFF3-E564-D285E1A18D72";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail4_rotateY";
	rename -uid "CE3B0D3D-43C0-5B9B-A668-65A05CC03F30";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -5.9226 2 -5.4518 3 -4.58597 4 -3.38785
		 5 -1.94426 6 -0.35978 7 1.25076 8 2.77068 9 4.089830000000001 10 5.11265 11 5.76501
		 12 5.99965 13 5.79957 14 5.17926 15 4.18367 16 2.88494 17 1.37717 18 -0.23038999999999998
		 19 -1.82125 20 -3.28015 21 -4.50137 22 -5.39643 23 -5.90048 24 -5.97699 25 -5.6204100000000006
		 26 -4.8566 27 -4.8566;
createNode animCurveTA -n "CTRL_Tail4_rotateZ";
	rename -uid "A8D5AD81-4FD8-8941-3839-F993622C431A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail5_rotateX";
	rename -uid "E8AC6ABB-478D-1664-06C7-B8892106650A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail5_rotateY";
	rename -uid "26A12631-4BCD-12DC-91B8-E6B8C7F5FCD3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -5.79957 2 -5.99965 3 -5.76501 4 -5.11265
		 5 -4.089830000000001 6 -2.77068 7 -1.25076 8 0.35978 9 1.94426 10 3.38785 11 4.58597
		 12 5.4518 13 5.9226 14 5.96426 15 5.57376 16 4.77939 17 3.63872 18 2.23439 19 0.66817
		 20 -0.94647 21 -2.49254 22 -3.85799 23 -4.94391 24 -5.67159 25 -5.98833 26 -5.87116
		 27 -5.87116;
createNode animCurveTA -n "CTRL_Tail5_rotateZ";
	rename -uid "CA2C0D08-4405-DE07-A65E-09B48037D5CF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail6_rotateX";
	rename -uid "A1A78472-42BB-005C-39DE-D3A6D9634D8A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail6_rotateY";
	rename -uid "161E7D23-4A39-D6D0-1F8C-DAB6B61E9988";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -4.66844 2 -5.50463 3 -5.94196 4 -5.94875
		 5 -5.5245 6 -4.69996 7 -3.5348700000000006 8 -2.11365 9 -0.53927 10 1.07418 11 2.60979
		 12 3.9563099999999998 13 5.01616 14 5.71254 15 5.99501 16 5.84309 17 5.26778 18 4.31079
		 19 3.04144 20 1.55172 21 -0.05044 22 -1.64895 23 -3.12797 24 -4.38035 25 -5.31534
		 26 -5.86518 27 -5.86518;
createNode animCurveTA -n "CTRL_Tail6_rotateZ";
	rename -uid "02E86070-4BB3-BB86-E21A-CC9FF40F92EE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail7_rotateX";
	rename -uid "9044F309-421E-909D-CB0D-E4BE3496B846";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail7_rotateY";
	rename -uid "7FF9A272-4AE4-7202-7056-8C8E19FE018E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -2.72583 2 -4.05278 3 -5.08607 4 -5.75083
		 5 -5.9988900000000012 6 -5.81229 7 -5.20454 8 -4.21968 9 -2.92906 10 -1.42622 11 0.17997
		 12 1.7731200000000003 13 3.23779 14 4.46786 15 5.37419 16 5.89112 17 5.98119 18 5.63787
		 19 4.88605 20 3.78018 21 2.4004200000000004 22 0.84672 23 -0.76833 24 -2.32771 25 -3.71842
		 26 -4.83971 27 -4.83971;
createNode animCurveTA -n "CTRL_Tail7_rotateZ";
	rename -uid "7FFF9586-47BA-2D8C-13C7-378705A7E761";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "D8665386-41F6-ABF4-70B1-1F8A375A3C3F";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "1D3FF1EC-411F-C45C-8FE8-79BDFDF75501";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 27 -ast 1 -aet 27 ";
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
	setAttr -s 12 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 15 ".s";
select -ne :postProcessList1;
	setAttr -s 2 ".p";
select -ne :defaultRenderingList1;
	setAttr -s 2 ".r";
select -ne :defaultTextureList1;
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
connectAttr "CTRL_Hip_rotateX.o" "FRN.phl[1]";
connectAttr "CTRL_Hip_rotateY.o" "FRN.phl[2]";
connectAttr "CTRL_Hip_rotateZ.o" "FRN.phl[3]";
connectAttr "CTRL_Hip_translateX.o" "FRN.phl[4]";
connectAttr "CTRL_Hip_translateY.o" "FRN.phl[5]";
connectAttr "CTRL_Hip_translateZ.o" "FRN.phl[6]";
connectAttr "CTRL_Spine_rotateX.o" "FRN.phl[7]";
connectAttr "CTRL_Spine_rotateY.o" "FRN.phl[8]";
connectAttr "CTRL_Spine_rotateZ.o" "FRN.phl[9]";
connectAttr "CTRL_Shoulder_L_rotateX.o" "FRN.phl[10]";
connectAttr "CTRL_Shoulder_L_rotateY.o" "FRN.phl[11]";
connectAttr "CTRL_Shoulder_L_rotateZ.o" "FRN.phl[12]";
connectAttr "CTRL_Elbow_L_rotateX.o" "FRN.phl[13]";
connectAttr "CTRL_Elbow_L_rotateY.o" "FRN.phl[14]";
connectAttr "CTRL_Elbow_L_rotateZ.o" "FRN.phl[15]";
connectAttr "CTRL_Index1_L_rotateX.o" "FRN.phl[16]";
connectAttr "CTRL_Index1_L_rotateY.o" "FRN.phl[17]";
connectAttr "CTRL_Index1_L_rotateZ.o" "FRN.phl[18]";
connectAttr "CTRL_Index2_L_rotateX.o" "FRN.phl[19]";
connectAttr "CTRL_Index2_L_rotateY.o" "FRN.phl[20]";
connectAttr "CTRL_Index2_L_rotateZ.o" "FRN.phl[21]";
connectAttr "CTRL_Index3_L_rotateX.o" "FRN.phl[22]";
connectAttr "CTRL_Index3_L_rotateY.o" "FRN.phl[23]";
connectAttr "CTRL_Index3_L_rotateZ.o" "FRN.phl[24]";
connectAttr "CTRL_Middle1_L_rotateX.o" "FRN.phl[25]";
connectAttr "CTRL_Middle1_L_rotateY.o" "FRN.phl[26]";
connectAttr "CTRL_Middle1_L_rotateZ.o" "FRN.phl[27]";
connectAttr "CTRL_Middle2_L_rotateX.o" "FRN.phl[28]";
connectAttr "CTRL_Middle2_L_rotateY.o" "FRN.phl[29]";
connectAttr "CTRL_Middle2_L_rotateZ.o" "FRN.phl[30]";
connectAttr "CTRL_Middle3_L_rotateX.o" "FRN.phl[31]";
connectAttr "CTRL_Middle3_L_rotateY.o" "FRN.phl[32]";
connectAttr "CTRL_Middle3_L_rotateZ.o" "FRN.phl[33]";
connectAttr "CTRL_Pinky1_L_rotateX.o" "FRN.phl[34]";
connectAttr "CTRL_Pinky1_L_rotateY.o" "FRN.phl[35]";
connectAttr "CTRL_Pinky1_L_rotateZ.o" "FRN.phl[36]";
connectAttr "CTRL_Pinky2_L_rotateX.o" "FRN.phl[37]";
connectAttr "CTRL_Pinky2_L_rotateY.o" "FRN.phl[38]";
connectAttr "CTRL_Pinky2_L_rotateZ.o" "FRN.phl[39]";
connectAttr "CTRL_Pinky3_L_rotateX.o" "FRN.phl[40]";
connectAttr "CTRL_Pinky3_L_rotateY.o" "FRN.phl[41]";
connectAttr "CTRL_Pinky3_L_rotateZ.o" "FRN.phl[42]";
connectAttr "CTRL_Ring1_L_rotateX.o" "FRN.phl[43]";
connectAttr "CTRL_Ring1_L_rotateY.o" "FRN.phl[44]";
connectAttr "CTRL_Ring1_L_rotateZ.o" "FRN.phl[45]";
connectAttr "CTRL_Ring2_L_rotateX.o" "FRN.phl[46]";
connectAttr "CTRL_Ring2_L_rotateY.o" "FRN.phl[47]";
connectAttr "CTRL_Ring2_L_rotateZ.o" "FRN.phl[48]";
connectAttr "CTRL_Ring3_L_rotateX.o" "FRN.phl[49]";
connectAttr "CTRL_Ring3_L_rotateY.o" "FRN.phl[50]";
connectAttr "CTRL_Ring3_L_rotateZ.o" "FRN.phl[51]";
connectAttr "CTRL_Shoulder_R_rotateX.o" "FRN.phl[52]";
connectAttr "CTRL_Shoulder_R_rotateY.o" "FRN.phl[53]";
connectAttr "CTRL_Shoulder_R_rotateZ.o" "FRN.phl[54]";
connectAttr "CTRL_Elbow_R_rotateX.o" "FRN.phl[55]";
connectAttr "CTRL_Elbow_R_rotateY.o" "FRN.phl[56]";
connectAttr "CTRL_Elbow_R_rotateZ.o" "FRN.phl[57]";
connectAttr "CTRL_Index1_R_rotateX.o" "FRN.phl[58]";
connectAttr "CTRL_Index1_R_rotateY.o" "FRN.phl[59]";
connectAttr "CTRL_Index1_R_rotateZ.o" "FRN.phl[60]";
connectAttr "CTRL_Index2_R_rotateX.o" "FRN.phl[61]";
connectAttr "CTRL_Index2_R_rotateY.o" "FRN.phl[62]";
connectAttr "CTRL_Index2_R_rotateZ.o" "FRN.phl[63]";
connectAttr "CTRL_Index3_R_rotateX.o" "FRN.phl[64]";
connectAttr "CTRL_Index3_R_rotateY.o" "FRN.phl[65]";
connectAttr "CTRL_Index3_R_rotateZ.o" "FRN.phl[66]";
connectAttr "CTRL_Middle1_R_rotateX.o" "FRN.phl[67]";
connectAttr "CTRL_Middle1_R_rotateY.o" "FRN.phl[68]";
connectAttr "CTRL_Middle1_R_rotateZ.o" "FRN.phl[69]";
connectAttr "CTRL_Middle2_R_rotateX.o" "FRN.phl[70]";
connectAttr "CTRL_Middle2_R_rotateY.o" "FRN.phl[71]";
connectAttr "CTRL_Middle2_R_rotateZ.o" "FRN.phl[72]";
connectAttr "CTRL_Middle3_R_rotateX.o" "FRN.phl[73]";
connectAttr "CTRL_Middle3_R_rotateY.o" "FRN.phl[74]";
connectAttr "CTRL_Middle3_R_rotateZ.o" "FRN.phl[75]";
connectAttr "CTRL_Pinky1_R_rotateX.o" "FRN.phl[76]";
connectAttr "CTRL_Pinky1_R_rotateY.o" "FRN.phl[77]";
connectAttr "CTRL_Pinky1_R_rotateZ.o" "FRN.phl[78]";
connectAttr "CTRL_Pinky2_R_rotateX.o" "FRN.phl[79]";
connectAttr "CTRL_Pinky2_R_rotateY.o" "FRN.phl[80]";
connectAttr "CTRL_Pinky2_R_rotateZ.o" "FRN.phl[81]";
connectAttr "CTRL_Pinky3_R_rotateX.o" "FRN.phl[82]";
connectAttr "CTRL_Pinky3_R_rotateY.o" "FRN.phl[83]";
connectAttr "CTRL_Pinky3_R_rotateZ.o" "FRN.phl[84]";
connectAttr "CTRL_Ring1_R_rotateX.o" "FRN.phl[85]";
connectAttr "CTRL_Ring1_R_rotateY.o" "FRN.phl[86]";
connectAttr "CTRL_Ring1_R_rotateZ.o" "FRN.phl[87]";
connectAttr "CTRL_Ring2_R_rotateX.o" "FRN.phl[88]";
connectAttr "CTRL_Ring2_R_rotateY.o" "FRN.phl[89]";
connectAttr "CTRL_Ring2_R_rotateZ.o" "FRN.phl[90]";
connectAttr "CTRL_Ring3_R_rotateX.o" "FRN.phl[91]";
connectAttr "CTRL_Ring3_R_rotateY.o" "FRN.phl[92]";
connectAttr "CTRL_Ring3_R_rotateZ.o" "FRN.phl[93]";
connectAttr "CTRL_Head_rotateX.o" "FRN.phl[94]";
connectAttr "CTRL_Head_rotateY.o" "FRN.phl[95]";
connectAttr "CTRL_Head_rotateZ.o" "FRN.phl[96]";
connectAttr "CTRL_Jaw_rotateX.o" "FRN.phl[97]";
connectAttr "CTRL_Jaw_rotateY.o" "FRN.phl[98]";
connectAttr "CTRL_Jaw_rotateZ.o" "FRN.phl[99]";
connectAttr "CTRL_Tail0_rotateX.o" "FRN.phl[100]";
connectAttr "CTRL_Tail0_rotateY.o" "FRN.phl[101]";
connectAttr "CTRL_Tail0_rotateZ.o" "FRN.phl[102]";
connectAttr "CTRL_Tail1_rotateX.o" "FRN.phl[103]";
connectAttr "CTRL_Tail1_rotateY.o" "FRN.phl[104]";
connectAttr "CTRL_Tail1_rotateZ.o" "FRN.phl[105]";
connectAttr "CTRL_Tail2_rotateX.o" "FRN.phl[106]";
connectAttr "CTRL_Tail2_rotateY.o" "FRN.phl[107]";
connectAttr "CTRL_Tail2_rotateZ.o" "FRN.phl[108]";
connectAttr "CTRL_Tail3_rotateX.o" "FRN.phl[109]";
connectAttr "CTRL_Tail3_rotateY.o" "FRN.phl[110]";
connectAttr "CTRL_Tail3_rotateZ.o" "FRN.phl[111]";
connectAttr "CTRL_Tail4_rotateX.o" "FRN.phl[112]";
connectAttr "CTRL_Tail4_rotateY.o" "FRN.phl[113]";
connectAttr "CTRL_Tail4_rotateZ.o" "FRN.phl[114]";
connectAttr "CTRL_Tail5_rotateX.o" "FRN.phl[115]";
connectAttr "CTRL_Tail5_rotateY.o" "FRN.phl[116]";
connectAttr "CTRL_Tail5_rotateZ.o" "FRN.phl[117]";
connectAttr "CTRL_Tail6_rotateX.o" "FRN.phl[118]";
connectAttr "CTRL_Tail6_rotateY.o" "FRN.phl[119]";
connectAttr "CTRL_Tail6_rotateZ.o" "FRN.phl[120]";
connectAttr "CTRL_Tail7_rotateX.o" "FRN.phl[121]";
connectAttr "CTRL_Tail7_rotateY.o" "FRN.phl[122]";
connectAttr "CTRL_Tail7_rotateZ.o" "FRN.phl[123]";
connectAttr "CTRL_Thigh_L_rotateX.o" "FRN.phl[124]";
connectAttr "CTRL_Thigh_L_rotateY.o" "FRN.phl[125]";
connectAttr "CTRL_Thigh_L_rotateZ.o" "FRN.phl[126]";
connectAttr "CTRL_Knee_L_rotateX.o" "FRN.phl[127]";
connectAttr "CTRL_Knee_L_rotateY.o" "FRN.phl[128]";
connectAttr "CTRL_Knee_L_rotateZ.o" "FRN.phl[129]";
connectAttr "CTRL_Foot_L_rotateX.o" "FRN.phl[130]";
connectAttr "CTRL_Foot_L_rotateY.o" "FRN.phl[131]";
connectAttr "CTRL_Foot_L_rotateZ.o" "FRN.phl[132]";
connectAttr "CTRL_Thigh_R_rotateX.o" "FRN.phl[133]";
connectAttr "CTRL_Thigh_R_rotateY.o" "FRN.phl[134]";
connectAttr "CTRL_Thigh_R_rotateZ.o" "FRN.phl[135]";
connectAttr "CTRL_Knee_R_rotateX.o" "FRN.phl[136]";
connectAttr "CTRL_Knee_R_rotateY.o" "FRN.phl[137]";
connectAttr "CTRL_Knee_R_rotateZ.o" "FRN.phl[138]";
connectAttr "CTRL_Foot_R_rotateX.o" "FRN.phl[139]";
connectAttr "CTRL_Foot_R_rotateY.o" "FRN.phl[140]";
connectAttr "CTRL_Foot_R_rotateZ.o" "FRN.phl[141]";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"FRN\" \"\" \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ZhuoYa.ma\" 3919839310 \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ZhuoYa.ma\" \"FileRef\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of ZhuoYa.ma

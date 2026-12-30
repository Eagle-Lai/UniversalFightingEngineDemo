//Maya ASCII 2025 scene
//Name: ZhuoYa.ma
//Last modified: Tue, Dec 29, 2026 07:17:12 PM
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
fileInfo "UUID" "A2A1C6C5-4903-4A14-E07E-75B820DED47B";
createNode transform -s -n "persp";
	rename -uid "C0167CAE-4328-9DAF-39BC-C7925039A237";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "33B9C3FA-49E8-7D2E-7AA6-91A4932C22D4";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "13279AC6-473B-394F-6E14-7A8B45521A36";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "466BEF8A-43AD-18A4-4614-03B117D70787";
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
	rename -uid "865B17B7-41F0-0054-D066-B0A970D497DC";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "74280900-497B-C7AB-897F-979FD4C82A08";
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
	rename -uid "023ACBF4-4E2D-0A78-C6CD-079F94948D7A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "065E7CAB-4450-97A6-1C66-B1BACBD65577";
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
	rename -uid "7DED53E8-4F6C-A50E-AE6F-43B6E6B06164";
	setAttr -s 12 ".lnk";
	setAttr -s 12 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "BBE17211-4447-C18B-4D9C-759F46EEF814";
createNode displayLayer -n "defaultLayer";
	rename -uid "44EC44C6-45F3-552E-0551-AF885176E752";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "CBF140DD-46D7-37A5-C477-9AB67AD61BF9";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "D3B7EC9C-48DC-A81D-A683-E0B04E8CB68E";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "04D65D8B-4DF9-16E2-9798-579582F7E877";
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
	rename -uid "6D19D888-4DC7-869B-4F5A-28B45D1C8EF5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "4D2907ED-4E4D-73A6-68CB-82A1E61A6497";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -23 2 -18.842 3 -23.588 4 -28.334 5 -33.08
		 6 -33.92 7 -34.76 8 -35.6 9 -34.529 10 -33.458 11 -32.387 12 -31.316000000000003
		 13 -30.245 14 -29.174 15 -27.683 16 -26.192 17 -24.701 18 -23.21 19 -21.719 20 -20.228
		 21 -20.69 22 -21.152 23 -21.614 24 -22.076 25 -22.538 26 -23 27 -23;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "C5F12977-48D8-C191-DCE0-1AAEA05C27F5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "6FF84BDC-4304-FAC3-4825-BD984FBDE4A3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 8 2 10.31 3 7.6733299999999991 4 5.0366700000000009
		 5 2.4 6 1.9333300000000002 7 1.46667 8 1 9 1.595 10 2.19 11 2.785 12 3.38 13 3.975
		 14 4.57 15 5.3983300000000005 16 6.22667 17 7.055 18 7.8833300000000008 19 8.71167
		 20 9.54 21 9.28333 22 9.02667 23 8.77 24 8.51333 25 8.25667 26 8 27 8;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "48DF5678-4B2B-0A75-81C8-AF8BC7CDA5C8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -4 2 1.082 3 -4.7186700000000013 4 -10.519330000000002
		 5 -16.32 6 -17.34667 7 -18.37333 8 -19.4 9 -18.091 10 -16.782 11 -15.473 12 -14.164
		 13 -12.855 14 -11.546 15 -9.723670000000002 16 -7.90133 17 -6.079 18 -4.25667 19 -2.43433
		 20 -0.612 21 -1.1766700000000003 22 -1.74133 23 -2.306 24 -2.87067 25 -3.4353300000000004
		 26 -4 27 -4;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "5D0D4D95-4EE8-D17A-908F-25BCB390D37E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "4EB4DE9D-4FE4-875C-83BD-85A19529A174";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -8.96357 2 -8.90189 3 -8.96792 4 -8.87319
		 5 -8.29794 6 -8.10798 7 -7.8808899999999991 8 -7.6110800000000012 9 -7.94735 10 -8.21673
		 11 -8.43015 12 -8.59668 13 -8.72395 14 -8.81842 15 -8.9056 16 -8.95242 17 -8.96938
		 18 -8.96536 19 -8.94808 20 -8.92435 21 -8.93201 22 -8.93947 23 -8.94655 24 -8.95305
		 25 -8.95879 26 -8.96357 27 -8.96357;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "DF3DE714-4D57-A1EE-8139-519DE6023ACD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 26.71625 2 18.55292 3 27.875700000000002
		 4 37.26179 5 46.65867 6 48.318 7 49.97497 8 51.62898 9 49.51957 10 47.40563 11 45.28832
		 12 43.16867 13 41.04758 14 38.92586 15 35.97238 16 33.020870000000009 17 30.07296
		 18 27.13022 19 24.19412 20 21.26614 21 22.17244 22 23.07963 23 23.98764 24 24.89644
		 25 25.80599 26 26.71625 27 26.71625;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "D0089661-4715-D122-2187-608ADB638C5B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -4.05618 2 -3.50028 3 -4.08656 4 -3.8443899999999998
		 5 -2.54547 6 -2.17264 7 -1.74701 8 -1.26323 9 -1.8696099999999998 10 -2.38393 11 -2.81652
		 12 -3.17586 13 -3.4689 14 -3.7013500000000006 15 -3.9328700000000003 16 -4.06629
		 17 -4.10949 18 -4.06846 19 -3.9476700000000005 20 -3.7503700000000006 21 -3.81954
		 22 -3.88152 23 -3.9362500000000002 24 -3.98366 25 -4.02367 26 -4.05618 27 -4.05618;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "4AFC326A-471E-B064-6F6A-CCB82B830891";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "F1C1FED6-402D-91D3-621A-AC94AFD20EEE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -17.42222 2 -21.73422 3 -16.81244 4 -11.89067
		 5 -6.96889 6 -6.09778 7 -5.22667 8 -4.35556 9 -5.46622 10 -6.57689 11 -7.68756 12 -8.79822
		 13 -9.90889 14 -11.01956 15 -12.56578 16 -14.112 17 -15.65822 18 -17.20444 19 -18.75067
		 20 -20.29689 21 -19.81778 22 -19.33867 23 -18.85956 24 -18.38044 25 -17.90133 26 -17.42222
		 27 -17.42222;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "7370AAA7-48AB-75D8-DE45-7FBD741F7BCC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.98 3 0.28 4 2.54 5 4.8 6 5.2 7 5.6
		 8 6 9 5.49 10 4.98 11 4.47 12 3.96 13 3.45 14 2.94 15 2.23 16 1.52 17 0.81 18 0.1
		 19 -0.61 20 -1.32 21 -1.1 22 -0.88 23 -0.66 24 -0.44 25 -0.22 26 0 27 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "33091DAC-441E-1D50-C787-918DE902BC41";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -39.38702 2 -46.41146 3 -38.379 4 -30.023150000000005
		 5 -20.91192 6 -19.13637 7 -17.27212 8 -15.28314 9 -17.79534 10 -20.12227 11 -22.32586
		 12 -24.441 13 -26.48959 14 -28.48637 15 -31.199180000000002 16 -33.85164 17 -36.45771
		 18 -39.02753 19 -41.56868 20 -44.08700000000001 21 -43.30883 22 -42.52878 23 -41.74672
		 24 -40.96251 25 -40.176 26 -39.38702 27 -39.38702;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "263579FE-4695-9D90-7F30-678F8A308A08";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 25.8076 2 22.84713 3 26.23727 4 29.80144
		 5 33.54117 6 34.2236 7 34.91333 8 35.611270000000005 9 34.72288 10 33.8474 11 32.98322000000001
		 12 32.12933 13 31.28509 14 30.45008 15 29.302459999999996 16 28.17175 17 27.05782
		 18 25.96075 19 24.88082 20 23.81844 21 24.14572 22 24.47472 23 24.80542 24 25.13781
		 25 25.47188 26 25.8076 27 25.8076;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "552722A7-459B-E59D-7B66-37910B769E08";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 16.70543 2 17.53064 3 16.57766 4 15.37529
		 5 13.593540000000003 6 13.15768 7 12.658680000000002 8 12.0731 9 12.80332 10 13.40414
		 11 13.9162 12 14.363089999999998 13 14.76001 14 15.117480000000002 15 15.5635 16 15.96262
		 17 16.32552 18 16.66019 19 16.97277 20 17.26811 21 17.17819 22 17.08688 23 16.99408
		 24 16.89966 25 16.80349 26 16.70543 27 16.70543;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "16A6CA8E-4312-C9B3-826F-25BE20AA8EB8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 59.27545 2 65.89561 3 58.234929999999991
		 4 48.635960000000004 5 35.78705 6 32.91606 7 29.74527 8 26.16724 9 30.65224 10 34.527300000000004
		 11 37.97784 12 41.10954 13 43.9893 14 46.66251 15 50.09943 16 53.2594 17 56.1851
		 18 58.907080000000008 19 61.44772 20 63.82369 21 63.10426 22 62.3699 23 61.620260000000009
		 24 60.85494 25 60.07349 26 59.27545 27 59.27545;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "D0D9164E-49DB-5DA5-E03F-318AF1F834EC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 12.56219 2 15.09828 3 12.19177 4 9.05466
		 5 5.53967 6 4.85714 7 4.14813 8 3.40582 9 4.34608 10 5.2354900000000013 11 6.08601
		 12 6.9048700000000007 13 7.69698 14 8.46594 15 9.50302 16 10.50644 17 11.48088 18 12.43029
		 19 13.35806 20 14.26726 21 13.98735 22 13.70584 23 13.42266 24 13.13772 25 12.850920000000002
		 26 12.56219 27 12.56219;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "4C26C0B6-4B04-FCBD-79A4-E29AD52FEFCF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -15.384460000000002 2 -16.56876 3 -15.19806
		 4 -13.3879 5 -10.56244 6 -9.85747 7 -9.04726 8 -8.09392 9 -9.28237 10 -10.25648 11 -11.081960000000002
		 12 -11.79705 13 -12.42647 14 -12.98746 15 -13.67776 16 -14.28476 17 -14.826939999999999
		 18 -15.318590000000002 19 -15.77121 20 -16.19443 21 -16.06591 22 -15.93514 23 -15.80188
		 24 -15.66585 25 -15.52681 26 -15.384460000000002 27 -15.384460000000002;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "6B7E5E0D-47B8-D9D1-3398-28AE0F3F1756";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -14.43589 2 -15.12213 3 -14.263020000000001
		 4 -12.055510000000002 5 -7.8472400000000011 6 -6.7633 7 -5.51583 8 -4.0496 9 -5.87781
		 10 -7.37718 11 -8.64297 12 -9.7292700000000014 13 -10.670120000000002 14 -11.48853
		 15 -12.45389 16 -13.24389 17 -13.879730000000002 18 -14.37644 19 -14.74498 20 -14.993469999999999
		 21 -14.92891 22 -14.85326 23 -14.766329999999998 24 -14.66794 25 -14.557870000000001
		 26 -14.43589 27 -14.43589;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "69A86B5E-4579-6259-63DB-AE9246FCE88F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 7.4591499999999993 2 8.07467 3 7.38723
		 4 6.96728 5 6.936020000000001 6 6.99437 7 7.08255 8 7.20986 9 7.0548800000000007
		 10 6.95901 11 6.90614 12 6.8869500000000006 13 6.89546 14 6.92756 15 7.00608 16 7.11897
		 17 7.2622199999999992 18 7.43301 19 7.62924 20 7.8494400000000013 21 7.77872 22 7.7102199999999987
		 23 7.64398 24 7.58003 25 7.5184 26 7.4591499999999993 27 7.4591499999999993;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "E613B461-4092-757A-C106-4FAC7967F9CE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 2.87012 2 3.8703200000000004 3 2.71846
		 4 1.36716 5 -0.33329 6 -0.69678 7 -1.09074 8 -1.52542 9 -0.97887000000000013 10 -0.49356000000000005
		 11 -0.05174 12 0.3568 13 0.73865 14 1.09835 15 1.56834 16 2.00831 17 2.42306 18 2.81629
		 19 3.19095 20 3.54954 21 3.44001 22 3.32909 23 3.21671 24 3.1028 25 2.9872900000000002
		 26 2.87012 27 2.87012;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "F70146D3-4A84-D3AC-3E42-FABF947FD6D7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -32.91731 2 -27.40791 3 -34.29826 4 -43.48265
		 5 -13.42273 6 -5.26811 7 1.84059 8 6.69609 9 0.04852 10 -9.68523 11 -20.27795 12 -29.96475
		 13 -37.42019 14 -41.97206 15 -43.557580000000009 16 -41.17742 17 -37.21447 18 -33.39526
		 19 -30.39903 20 -28.36268 21 -28.888570000000005 22 -29.50951 23 -30.22377 24 -31.030540000000002
		 25 -31.929000000000002 26 -32.91731 27 -32.91731;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "6D07201C-4FBE-244B-7ED0-6794413993B1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -15.38683 2 -20.93636 3 -15.770480000000001
		 4 -13.77935 5 -1.30845 6 -2.36124 7 -4.97607 8 -9.2373 9 -4.09976 10 -1.59071 11 -1.57312
		 12 -3.70566 13 -7.2180500000000007 14 -11.10077 15 -15.387469999999999 16 -17.14163
		 17 -16.66785 18 -15.50755 19 -15.257799999999998 20 -16.96773 21 -16.18475 22 -15.63675
		 23 -15.305060000000001 24 -15.169400000000001 25 -15.20612 26 -15.38683 27 -15.38683;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "DBAB63EA-459D-3ECA-D5CC-F185D9C74AF0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -24.09264 2 -32.06883 3 -21.51534 4 17.39128
		 5 68.67536 6 77.18271 7 85.24082 8 93.21813 9 83.06069 10 72.56161 11 61.34618 12 49.71452
		 13 38.00104 14 26.37139 15 10.60758 16 -3.7179300000000004 17 -15.211850000000002
		 18 -23.22796 19 -28.18177 20 -30.91869 21 -30.259370000000004 22 -29.43912 23 -28.43723
		 24 -27.22979 25 -25.79066 26 -24.09264 27 -24.09264;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "A09C7EFB-4297-9245-C11D-7EBAC6B2A36D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -97.64526 2 -38.07809 3 -101.93083000000001
		 4 -90.6071 5 -44.4296 6 -35.90281 7 -27.17797 8 -17.48623 9 -29.62617 10 -40.5937
		 11 -51.50216 12 -62.512220000000006 13 -73.34101 14 -83.48956 15 -95.42276 16 -103.39477
		 17 -105.59027 18 -99.38063 19 -82.12469 20 -57.81469 21 -65.40739 22 -73.11214 23 -80.52357
		 24 -87.24851 25 -93.0023 26 -97.64526 27 -97.64526;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "FB77B44C-4627-3265-1C1E-14854C0A5636";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -57.27019 2 -49.98764 3 -54.541480000000007
		 4 -27.29484 5 -12.47498 6 -11.43662 7 -10.30434 8 -8.25652 9 -10.65714 10 -11.99118
		 11 -13.523010000000001 12 -15.77422 13 -19.00328 14 -23.27481 15 -30.74882 16 -39.42144
		 17 -48.40279 18 -56.35246 19 -60.886860000000006 20 -58.83869 21 -60.310889999999993
		 22 -61.01939 23 -60.990240000000007 24 -60.289460000000005 25 -59.013220000000004
		 26 -57.27019 27 -57.27019;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "64A96333-4F97-D97F-09D1-32B36F8AD31A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 60.13468000000001 2 6.65203 3 65.2654
		 4 76.7748 5 61.85293 6 54.92556 7 45.74722 8 33.15736 9 48.54136 10 58.973989999999993
		 11 66.25023 12 71.167 13 74.29168 14 76.08695 15 76.92 16 75.82441 17 71.72634 18 62.12266
		 19 44.22567 20 21.91943 21 28.60431 22 35.66156 23 42.67902 24 49.26142 25 55.12532
		 26 60.13468000000001 27 60.13468000000001;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "3AE84EFA-4808-66E0-7C05-F08857A13429";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "687418BA-458E-139B-192C-C087A75E6924";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "10BDFA26-4358-3A37-076E-339A57133442";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 27 -44;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "42A2EEE4-4236-EAFF-5BE7-3683FCC2238D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "E126C0EF-4CF0-CF28-F68B-1381628E636D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "489A8DE1-4A23-1452-D50A-529D4AB33B29";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "B39E9DD5-4D90-D9AC-6E23-6B87229FD189";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "A7E113FB-4F60-A6FB-A6D6-90BD1606B1C1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "87ADF0E8-4EFA-9A50-E3BC-0A9E3798F1F3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "6E3D943A-4A9E-4187-656A-6188C9A7885D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "475B35F9-447A-A124-73B9-5283B5F073C6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "87FC926A-48C5-E1B3-7A6F-6F9E25D6437C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 27 -44;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "556FAAAD-45CC-5F78-590D-0E9EE5E342BA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "FE458583-4D56-A3AE-56B8-02A5FF1104C8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "7FB48DEA-484B-61F7-5A8C-29B271B1F51D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "9DF82F5F-411E-157B-517B-D99CEB56BBD3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "75A47D8E-4C46-C3AE-70B0-94B75CD8FBC1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "9FB20524-46FC-8706-FAEB-29997B155654";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "A918E040-4475-AD17-91FA-938E470B5588";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "FDCE7D52-4582-AF30-7CF6-AAA1D35E167B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "477C4CB6-46C5-F020-212D-E5B9406CBBAF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 27 -44;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "3BB90B63-4F24-7364-36A9-4E9A90716891";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "640939CF-4BF9-72F9-80A8-0A99A192B1FE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "616339D0-4E37-2E78-DE08-7DABA2958B05";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "79433FD6-40F7-E557-74D3-5C9CB62FDB79";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "4402AFB3-4AA7-14FA-C64F-3BA3D8B229B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "14438FED-4C2F-D830-AA7D-0EA647CC886A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "92C887A2-4372-F08C-3B5F-398EA26AE2AD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "7DCF6B6A-4007-5206-BE59-7FA8D7E202F0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "9F4C5CCA-410B-2CA7-4FA2-CE8A6130C351";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 27 -44;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "978D874C-4DB3-4734-E3D5-D083BFC3F093";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "F691FEC3-4481-CF52-9E19-DABCE66E57C6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "BDB12E9E-4499-B55A-5723-0A8A95210D9B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "DB25761B-4A6C-4BF3-DA3D-E09AD3D81EF2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "258543AD-4D88-A86A-89F2-4A8BB57A471D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "2AC894AC-4B37-AC26-88D2-7EB1E6FCCB18";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 27 -59.999999999999993;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "CB1E7BFE-4834-FE51-5DB5-649016123854";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -16.1392 2 -19.70657 3 -15.5501 4 -9.62565
		 5 0.92215000000000014 6 4.45116 7 12.146750000000003 8 12.26534 9 8.58745 10 2.35068
		 11 -1.2848100000000002 12 -4.0466 13 -6.3191700000000006 14 -8.26671 15 -10.59675
		 16 -12.60212 17 -14.36325 18 -15.93163 19 -17.3424 20 -18.62072 21 -18.23756 22 -17.84301
		 23 -17.43651 24 -17.01749 25 -16.58529 26 -16.1392 27 -16.1392;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "CC8C9211-4E75-C558-E863-D3AFCB21BF67";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 21.34508 2 16.54131 3 22.02944 4 27.60873
		 5 33.31713 6 34.345380000000006 7 35.37324 8 36.20824 9 35.0932 10 33.779130000000009
		 11 32.47325 12 31.1767 13 29.88861 14 28.60814 15 26.83691 16 25.0775 17 23.32866
		 18 21.58934 19 19.8587 20 18.13603 21 18.669 22 19.20269 23 19.73713 24 20.27233
		 25 20.8083 26 21.34508 27 21.34508;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "55EB9436-42CA-70A1-E64F-84AAAF9CD738";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -15.87831 2 -16.90737 3 -15.714780000000001
		 4 -14.06582 5 -10.83682 6 -9.65324 7 -6.93095 8 -6.9154 9 -8.21062 10 -10.36347 11 -11.5517
		 12 -12.41692 13 -13.10401 14 -13.67561 15 -14.340819999999999 16 -14.90066 17 -15.387000000000002
		 18 -15.820590000000001 19 -16.21589 20 -16.58345 21 -16.472 22 -16.35845 23 -16.24257
		 24 -16.12411 25 -16.00279 26 -15.87831 27 -15.87831;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "7A268391-4227-BA47-986E-3E948828A990";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 57.36613 2 67.13057 3 55.87104 4 42.12846
		 5 21.39062 6 15.10383 7 2.06457 8 1.60692 9 8.00239 10 18.81651 11 25.4567 12 30.722000000000005
		 13 35.22882 14 39.23844 15 44.24544 16 48.77065000000001 17 52.94052 18 56.83608
		 19 60.51305 20 64.01168 21 62.94469 22 61.86271 23 60.764870000000009 24 59.650199999999991
		 25 58.51767000000001 26 57.36613 27 57.36613;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "0D3E6A1A-464F-E704-3096-468E15E39F3A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -9.24165 2 -11.72875 3 -8.86569 4 -5.58828
		 5 -1.75659 6 -0.97576 7 -0.05453 8 -0.04064 9 -0.35086 10 -1.41228 11 -2.36625 12 -3.26718
		 13 -4.12894 14 -4.95813 15 -6.06535 16 -7.12349 17 -8.13677 18 -9.10809 19 -10.03948
		 20 -10.93238 21 -10.65975 22 -10.3835 23 -10.10361 24 -9.82002 25 -9.53272 26 -9.24165
		 27 -9.24165;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "06A526AA-467E-83E3-AAC4-56934200A23A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 14.91048 2 15.734720000000001 3 14.733209999999998
		 4 12.49679 5 7.2615900000000009 6 5.3051500000000011 7 0.82766 8 0.66180000000000017
		 9 2.92909 10 6.4786 11 8.44379 12 9.86809 13 10.98466 14 11.89343 15 12.91041 16 13.711740000000002
		 17 14.34726 18 14.849160000000001 19 15.2397 20 15.534979999999997 21 15.45288 22 15.36248
		 23 15.263450000000002 24 15.15539 25 15.037890000000003 26 14.91048 27 14.91048;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "01FCEAD0-48B2-415D-5B22-A980D36340BA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -50.65947 2 -55.80908 3 -49.86815 4 -42.56862
		 5 -31.461960000000005 6 -28.05942 7 -20.90699 8 -20.62107 9 -24.1831 10 -30.07159
		 11 -33.65148 12 -36.4767 13 -38.88773 14 -41.02818 15 -43.69584 16 -46.1021 17 -48.31531
		 18 -50.379 19 -52.32284 20 -54.16814 21 -53.60585 22 -53.035230000000006 23 -52.455810000000007
		 24 -51.86708 25 -51.2685 26 -50.65947 27 -50.65947;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "E8E19D76-44B4-819D-C777-C49E4FAA24EE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -17.37275 2 -15.0362 3 -17.72152 4 -20.84021
		 5 -25.3074 6 -26.610740000000003 7 -29.236900000000002 8 -29.3324 9 -28.05416 10 -25.84391
		 11 -24.45192 12 -23.32956 13 -22.35567 14 -21.4787 15 -20.36897 16 -19.35105 17 -18.399220000000003
		 18 -17.49664 19 -16.63142 20 -15.794660000000002 21 -16.05135 22 -16.31028 23 -16.57166
		 24 -16.8357 25 -17.10264 26 -17.37275 27 -17.37275;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "9272B568-4570-2CA6-F12F-EE90DF171DA7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 17.78932 2 17.70038 3 17.79186 4 17.67236
		 5 16.97016 6 16.62342 7 15.691009999999999 8 15.648040000000002 9 16.152100000000004
		 10 16.83604 11 17.16024 12 17.36759 13 17.51118 14 17.61334 15 17.70795 16 17.76277
		 17 17.78816 18 17.79056 19 17.77429 20 17.74231 21 17.75376 22 17.76385 23 17.77252
		 24 17.77971 25 17.78533 26 17.78932 27 17.78932;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "FA721913-4691-11ED-44AA-589E8943E37A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -9.91829 2 -14.890820000000001 3 -9.02928
		 4 8.35275 5 150.78105 6 155.03427 7 157.80212000000003 8 159.76477 9 157.14065 10 152.94972
		 11 145.01819 12 124.90194999999999 13 66.17896 14 20.89483 15 3.15342 16 -3.40885
		 17 -7.06711 18 -9.6099 19 -11.63242 20 -13.387730000000001 21 -12.86334 22 -12.32287
		 23 -11.76284 24 -11.17907 25 -10.56636 26 -9.91829 27 -9.91829;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "FA6FC4E1-4354-EE52-F8D6-BA81C8DA5719";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 71.01306 2 60.31815 3 72.51386 4 84.34634
		 5 82.96547 6 80.93935 7 78.88864 8 76.82552 9 79.45415 10 82.05809 11 84.59655 12 86.88937
		 13 87.84935 14 86.23527 15 82.78705 16 79.1007 17 75.34321 18 71.54949 19 67.73186
		 20 63.896350000000005 21 65.08648 22 66.27516 23 67.46229 24 68.64774 25 69.83139
		 26 71.01306 27 71.01306;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "57638DEF-46A8-92A0-8B09-9E863E499150";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 27.99289 2 26.819650000000003 3 28.42598
		 4 42.88235 5 183.77798 6 187.91384000000002 7 190.61331 8 192.55811000000003 9 189.96569
		 10 185.88786 11 178.14793 12 158.29944 13 99.91846 14 55.04907 15 38.00383 16 32.27356
		 17 29.581060000000004 18 28.13612 19 27.34218 20 26.945030000000003 21 27.0348 22 27.15302
		 23 27.30318 24 27.489530000000002 25 27.71727 26 27.99289 27 27.99289;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "9C7EE36C-423E-5622-4720-90A58C4B402F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -74.84916 2 -93.35693 3 -72.46999 4 -55.00599
		 5 -39.86885 6 -37.36101 7 -34.89275 8 -32.45926 9 -35.56785 10 -38.73512 11 -41.9709
		 12 -45.28477 13 -48.68641 14 -52.18592 15 -57.2409 16 -62.53739 17 -68.10937 18 -73.99325
		 19 -80.22603 20 -86.84176 21 -84.74911 22 -82.69512 23 -80.67904 24 -78.69999 25 -76.75704
		 26 -74.84916 27 -74.84916;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "EE4F4918-4D49-AB06-5746-EEA1F41282CD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 49.38555 2 54.72239 3 48.52775 4 40.96568
		 5 32.52708 6 30.94901 7 29.342740000000003 8 27.70587 9 29.787400000000005 10 31.820309999999996
		 11 33.80899 12 35.75615 13 37.66314 14 39.53008 15 42.06026 16 44.50397 17 46.84991
		 18 49.0816 19 51.17683 20 53.10699 21 52.52855000000001 22 51.93205 23 51.31853 24 50.689
		 25 50.04438 26 49.38555 27 49.38555;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "9317C2D1-4E15-C22F-B181-35A0E92A14C6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -47.21886 2 -58.51016 3 -45.8355 4 -36.10544
		 5 -28.04441 6 -26.71033 7 -25.39076 8 -24.08051 9 -25.75249 10 -27.44195 11 -29.15959
		 12 -30.916069999999998 13 -32.72235 14 -34.58991 15 -37.31501 16 -40.21837 17 -43.339140000000008
		 18 -46.71942 19 -50.40256 20 -54.42959 21 -53.14279 22 -51.89141 23 -50.674450000000007
		 24 -49.49083000000001 25 -48.33937 26 -47.21886 27 -47.21886;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "91E5D43E-42DF-7364-B6E7-8DBEB7F044D3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "6AC4E73C-4EC4-EC3A-A492-CB80140FBDDE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "FFCDD259-4EE1-0ABD-0DBD-4D93B5C38B03";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 27 44;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "1771015F-4FB3-4551-2CAF-11BBAC659915";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "7F4A93C3-4129-B798-9292-EE8F11D577DB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "5F938F52-4DA0-C1AB-1949-BABEA067FE41";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "20AA5D72-4C32-6A27-20F2-729E5461A714";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "5F0E0D6C-4111-1AB4-F72E-4CB97F6AE05D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "6AD31241-4343-F7C9-A130-74B2E60879D1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "C7F80224-44B4-FB42-D174-65A1C66A88BF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "235AEC1A-4C43-FD34-45D6-26ABE1CAD644";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "19BEC42D-46E0-13E6-39B5-C8A2B214E9EC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 27 44;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "00791BD8-4FE7-12F6-0B11-3DA0F9A3318D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "0082C28B-4C84-A827-A804-3795FEEB330A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "686270F7-4975-3D5E-4326-C3BBDAE35B71";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "4C1FCA96-459E-E892-1B7A-11899C9566DC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "5EAF1928-4CEF-B50C-C6BA-D4B17BFA5A12";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "7E6D959B-4366-30AD-B683-608B87B2C465";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "ACB06D37-4899-887C-B936-568B72F7EEEE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "9D3CE0C7-40C4-CEF9-0AC7-B2AD2EE0B7D8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "84E0477A-420C-2357-E3F9-21BC2021F30B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 27 44;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "6F3763C1-4937-03EA-349B-AF8BCE91BAA2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "1F84870A-456C-4C5A-3294-73938C4808C1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "785C1C9F-4DC1-9158-6F7E-E48E9354790B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "0C80F367-4D8F-3DF4-D566-C6B6398F9B9F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "511321AF-480D-CDBB-078F-2E94ADEC7358";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "3991FF2A-4055-FFEF-11C6-99AD8A02C227";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "9E8F2F4D-4124-27ED-7F6F-D08C87F54EDB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "A45E4769-4163-641B-ABB8-408B2D86B7A6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "DAC9D48F-47C7-CADE-FA30-54B9B66FAF63";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 27 44;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "56AAFCC0-482E-4A6B-1802-2EBE1DED22D3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "C2A9A848-424C-3EE3-9DA1-9A94402010E5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "9557DFE3-459A-E82B-7A60-6F90DA35E479";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "DF75E34B-46DD-EF3D-F6C3-2E96C8C48C11";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "EA5CF0DF-4965-4977-8A87-47B7FA91F458";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "BE61B642-4D3F-14FE-A151-BE89223A6DA9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 27 59.999999999999993;
createNode animCurveTA -n "CTRL_Jaw_rotateX";
	rename -uid "9760E6E7-4907-42DD-0EDA-60ACF6BFF4BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 0 3 0.56 4 5.08 5 9.6 6 10.4 7 11.2
		 8 12.000000000000002 9 10.98 10 9.96 11 8.94 12 7.92 13 6.9 14 5.88 15 4.46 16 3.04
		 17 1.62 18 0.2 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0;
createNode animCurveTA -n "CTRL_Jaw_rotateY";
	rename -uid "F9B71D3B-42F0-8897-01DB-D19B0383A6C2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Jaw_rotateZ";
	rename -uid "9BE821AD-4EA1-C022-2096-519F0C800B68";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail0_rotateX";
	rename -uid "D980D534-4C7A-DB44-D468-F1B7FE93540E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail0_rotateY";
	rename -uid "567015E9-4FDA-B981-7F84-7390F53E60AF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 1.60039 2 3.08482 3 4.34572 4 5.29175
		 5 5.85434 6 5.99274 7 5.69691 8 4.9883 9 3.9182400000000004 10 2.56428 11 1.0245100000000003
		 12 -0.58949 13 -2.16078 14 -3.5755000000000003 15 -4.73115 16 -5.54399 17 -5.95512
		 18 -5.93475 19 -5.48436 20 -4.63659 21 -3.45285 22 -2.01893 23 -0.43872 24 1.17328
		 25 2.70026 26 4.03159 27 4.03159;
createNode animCurveTA -n "CTRL_Tail0_rotateZ";
	rename -uid "A120DC10-429C-D718-DA52-CD91BDF1A5AE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail1_rotateX";
	rename -uid "22DEB81D-4877-597C-660A-8F9BB29FD2BD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail1_rotateY";
	rename -uid "15862A1E-4494-0453-81FF-F59B82196B0C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -0.89663 2 0.71827 3 2.28113 4 3.6787000000000005
		 5 4.80972 6 5.59223 7 5.96955 8 5.91432 9 5.43054 10 4.5532800000000009 11 3.3461
		 12 1.89647 13 0.30942 14 -1.30005 15 -2.8153200000000003 16 -4.1266 17 -5.13887 18 -5.77879
		 19 -5.99998 20 -5.78643 21 -5.15361 22 -4.14736 23 -2.8406 24 -1.32802 25 0.28079
		 26 1.86925 27 1.86925;
createNode animCurveTA -n "CTRL_Tail1_rotateZ";
	rename -uid "7FD3D8FC-4005-244D-5015-2EB058686568";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail2_rotateX";
	rename -uid "A3571B73-46D0-E61A-A976-93AB3A8A49DB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail2_rotateY";
	rename -uid "ED136D3C-4C9C-2593-F256-0F91121F602E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -3.23779 2 -1.7731200000000003 3 -0.17997
		 4 1.42622 5 2.92906 6 4.21968 7 5.20454 8 5.81229 9 5.9988900000000012 10 5.75083
		 11 5.08607 12 4.05278 13 2.72583 14 1.20138 15 -0.41012 16 -1.99191 17 -3.42937 18 -4.61834
		 19 -5.47267 20 -5.93047 21 -5.9585500000000007 22 -5.55489 23 -4.74873 24 -3.59848
		 25 -2.1875 26 -0.61801 27 -0.61801;
createNode animCurveTA -n "CTRL_Tail2_rotateZ";
	rename -uid "9F74333B-4A75-BD89-90BE-9FB2AA96DF9D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail3_rotateX";
	rename -uid "5AEB4A29-4128-9CFF-39C6-D6ACFDB91795";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail3_rotateY";
	rename -uid "11470E67-4FA4-7590-83F0-79AE01C5F88C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -5.01616 2 -3.9563099999999998 3 -2.60979
		 4 -1.07418 5 0.53927 6 2.11365 7 3.5348700000000006 8 4.69996 9 5.5245 10 5.94875
		 11 5.94196 12 5.50463 13 4.66844 14 3.4939800000000005 15 2.06636 16 0.48901000000000006
		 17 -1.12377 18 -2.65512 19 -3.9940900000000004 20 -5.04366 21 -5.72777 22 -5.99685
		 23 -5.83142 24 -5.24345 25 -4.27555 26 -2.9978500000000006 27 -2.9978500000000006;
createNode animCurveTA -n "CTRL_Tail3_rotateZ";
	rename -uid "523C7B72-4125-7291-AB6C-7FA793FA99E1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail4_rotateX";
	rename -uid "F91BF20E-46C9-F631-E722-2F9B9E4285FC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail4_rotateY";
	rename -uid "821D7210-443E-369D-FD5A-FBAC14896774";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -5.9226 2 -5.4518 3 -4.58597 4 -3.38785
		 5 -1.94426 6 -0.35978 7 1.25076 8 2.77068 9 4.089830000000001 10 5.11265 11 5.76501
		 12 5.99965 13 5.79957 14 5.17926 15 4.18367 16 2.88494 17 1.37717 18 -0.23038999999999998
		 19 -1.82125 20 -3.28015 21 -4.50137 22 -5.39643 23 -5.90048 24 -5.97699 25 -5.6204100000000006
		 26 -4.8566 27 -4.8566;
createNode animCurveTA -n "CTRL_Tail4_rotateZ";
	rename -uid "E6749D0D-4D3C-2A4F-0CE9-849F08DA404B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail5_rotateX";
	rename -uid "30F55D54-434D-FF21-DFAF-F3AF39D8DCAE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail5_rotateY";
	rename -uid "7CAE9DFC-4B35-CB5F-D405-0DA7273C1717";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -5.79957 2 -5.99965 3 -5.76501 4 -5.11265
		 5 -4.089830000000001 6 -2.77068 7 -1.25076 8 0.35978 9 1.94426 10 3.38785 11 4.58597
		 12 5.4518 13 5.9226 14 5.96426 15 5.57376 16 4.77939 17 3.63872 18 2.23439 19 0.66817
		 20 -0.94647 21 -2.49254 22 -3.85799 23 -4.94391 24 -5.67159 25 -5.98833 26 -5.87116
		 27 -5.87116;
createNode animCurveTA -n "CTRL_Tail5_rotateZ";
	rename -uid "49259BE0-4D30-E7F6-C11D-8AB77C9B2C3F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail6_rotateX";
	rename -uid "76AA8B9B-4795-F0AC-C72E-0D86CEA8FDF0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail6_rotateY";
	rename -uid "FD4DD723-4E72-E56A-1C66-F5A3B83AFD7A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -4.66844 2 -5.50463 3 -5.94196 4 -5.94875
		 5 -5.5245 6 -4.69996 7 -3.5348700000000006 8 -2.11365 9 -0.53927 10 1.07418 11 2.60979
		 12 3.9563099999999998 13 5.01616 14 5.71254 15 5.99501 16 5.84309 17 5.26778 18 4.31079
		 19 3.04144 20 1.55172 21 -0.05044 22 -1.64895 23 -3.12797 24 -4.38035 25 -5.31534
		 26 -5.86518 27 -5.86518;
createNode animCurveTA -n "CTRL_Tail6_rotateZ";
	rename -uid "45FB81D5-4792-D539-3C27-91A5169F367E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode animCurveTA -n "CTRL_Tail7_rotateX";
	rename -uid "1C45AD6E-41B0-B1A9-C1C2-3DBE052F0E57";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 0 2 -1.65 3 0.23333000000000004 4 2.11667
		 5 4 6 4.33333 7 4.66667 8 5 9 4.575 10 4.15 11 3.7250000000000005 12 3.3 13 2.875
		 14 2.45 15 1.85833 16 1.26667 17 0.675 18 0.08333 19 -0.50833 20 -1.1 21 -0.9166700000000001
		 22 -0.73333 23 -0.55 24 -0.36667 25 -0.18333 26 0 27 0;
createNode animCurveTA -n "CTRL_Tail7_rotateY";
	rename -uid "E37B8076-4A38-07C9-1067-A69CE3BA8A54";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 27 ".ktv[0:26]"  1 -2.72583 2 -4.05278 3 -5.08607 4 -5.75083
		 5 -5.9988900000000012 6 -5.81229 7 -5.20454 8 -4.21968 9 -2.92906 10 -1.42622 11 0.17997
		 12 1.7731200000000003 13 3.23779 14 4.46786 15 5.37419 16 5.89112 17 5.98119 18 5.63787
		 19 4.88605 20 3.78018 21 2.4004200000000004 22 0.84672 23 -0.76833 24 -2.32771 25 -3.71842
		 26 -4.83971 27 -4.83971;
createNode animCurveTA -n "CTRL_Tail7_rotateZ";
	rename -uid "E59AEBD0-44E3-3FBE-4D2B-8CAB2792B0E8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 27 0;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "7F6C7CDC-4FB4-4653-4193-1296B6C905F9";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "FCF9C395-4A7E-7D63-B284-CBB3D7A79E7A";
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

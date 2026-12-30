//Maya ASCII 2025 scene
//Name: LuShu.ma
//Last modified: Tue, Dec 29, 2026 07:18:17 PM
//Codeset: 936
file -rdi 1 -ns "F" -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/LuShu.ma";
file -r -ns "F" -dr 1 -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/LuShu.ma";
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "2236533C-43B8-AE12-1904-06B65F655981";
createNode transform -s -n "persp";
	rename -uid "BD802118-40A5-CDF7-4D06-1CA71406874A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "5B031020-4AAF-5F41-0FED-6E9F0D1960BF";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "59BE1F65-4825-B316-8276-FFB54402DABE";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "5C6B9F55-4968-89A1-552C-A78F2CB01AFE";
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
	rename -uid "213BE135-44DF-3647-D94B-A5BFFF348041";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "B97B167D-46C9-CA55-2611-958F0264D96D";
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
	rename -uid "28556CC5-404E-492A-CB93-0AA5C4566674";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "A1053DA6-4D94-0A7C-ED6B-D7978BE7F4D9";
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
	rename -uid "E55CB302-4A6B-296B-A5F0-A8ACDBAA3922";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "0096A53D-402F-B4BD-2327-DC84D24FF009";
createNode displayLayer -n "defaultLayer";
	rename -uid "7AE180EC-4B98-0FCE-2BB1-888E8A4C8A35";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "E094C209-4631-C454-1321-02B38F45E583";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "EEEFC1A2-4AFD-EE80-8118-F09E22356577";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "A17EE6B6-4C87-AFDC-7DE6-5F808E3C8F05";
	setAttr -s 114 ".phl";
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
	setAttr ".ed" -type "dataReferenceEdits" 
		"FRN"
		"FRN" 0
		"FRN" 115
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
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateX" 
		"FRN.placeHolderList[97]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateY" 
		"FRN.placeHolderList[98]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateZ" 
		"FRN.placeHolderList[99]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateX" 
		"FRN.placeHolderList[100]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateY" 
		"FRN.placeHolderList[101]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateZ" 
		"FRN.placeHolderList[102]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateX" 
		"FRN.placeHolderList[103]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateY" 
		"FRN.placeHolderList[104]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateZ" 
		"FRN.placeHolderList[105]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateX" 
		"FRN.placeHolderList[106]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateY" 
		"FRN.placeHolderList[107]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateZ" 
		"FRN.placeHolderList[108]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateX" 
		"FRN.placeHolderList[109]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateY" 
		"FRN.placeHolderList[110]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateZ" 
		"FRN.placeHolderList[111]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateX" 
		"FRN.placeHolderList[112]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateY" 
		"FRN.placeHolderList[113]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateZ" 
		"FRN.placeHolderList[114]" "";
lockNode -l 1 ;
createNode animCurveTA -n "CTRL_Hip_rotateX";
	rename -uid "99703F3C-4163-430C-9EE4-FE8837D10D62";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "1D2715B8-468E-824B-B31E-6BB21178F92D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -23 2 -22.622 3 -22.244 4 -21.866 5 -21.488
		 6 -21.11 7 -20.732 8 -20.354 9 -19.976 10 -23.882 11 -27.788 12 -31.693999999999996
		 13 -35.6 14 -34.97 15 -34.34 16 -33.71 17 -33.08 18 -32.45 19 -31.82 20 -31.19 21 -30.560000000000002
		 22 -29.930000000000003 23 -29.300000000000004 24 -28.670000000000005 25 -28.04 26 -27.41
		 27 -26.78 28 -26.15 29 -25.52 30 -24.89 31 -24.26 32 -23.63 33 -23 34 -23 35 -23
		 36 -24.728 37 -26.456 38 -21.992 39 -17.528 40 -13.064000000000002 41 -8.6 42 -9.32
		 43 -10.04 44 -11.12 45 -12.2 46 -13.28 47 -14.360000000000001 48 -15.44 49 -16.52
		 50 -17.6 51 -18.68 52 -19.76 53 -20.84 54 -21.92 55 -23 56 -23 57 -23 58 -22.244
		 59 -21.488 60 -20.732 61 -19.976 62 -23.882 63 -27.788 64 -31.693999999999996 65 -35.6
		 66 -34.97 67 -34.34 68 -33.63125 69 -32.9225 70 -32.21375 71 -31.505 72 -30.79625
		 73 -30.0875 74 -29.378749999999997 75 -28.670000000000005 76 -27.96125 77 -27.252500000000005
		 78 -26.54375 79 -25.835 80 -25.12625 81 -24.4175 82 -23.70875 83 -23 84 -23;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "1757993A-40EB-EB0A-63DF-CF8D3C9B956B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "089918E1-4DC9-2102-078B-D881CADD2D20";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 8 2 7.85 3 7.6999999999999993 4 7.55 5 7.4000000000000012
		 6 7.2500000000000009 7 7.1 8 6.95 9 6.8 10 8.35 11 9.9 12 11.450000000000001 13 13
		 14 12.75 15 12.5 16 12.25 17 12.000000000000002 18 11.75 19 11.5 20 11.25 21 11 22 10.75
		 23 10.5 24 10.25 25 10 26 9.75 27 9.5 28 9.25 29 9 30 8.75 31 8.5 32 8.25 33 8 34 8
		 35 8 36 7.4000000000000012 37 6.8 38 8.35 39 9.9 40 11.450000000000001 41 13 42 12.75
		 43 12.5 44 12.125 45 11.75 46 11.375 47 11 48 10.625 49 10.25 50 9.875 51 9.5 52 9.125
		 53 8.75 54 8.375 55 8 56 8 57 8 58 7.6999999999999993 59 7.4000000000000012 60 7.1
		 61 6.8 62 8.35 63 9.9 64 11.450000000000001 65 13 66 12.75 67 12.5 68 12.21875 69 11.9375
		 70 11.65625 71 11.375 72 11.09375 73 10.8125 74 10.53125 75 10.25 76 9.96875 77 9.6875
		 78 9.40625 79 9.125 80 8.84375 81 8.5625 82 8.28125 83 8 84 8;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "2BF80987-48B3-0FAB-3CB2-7A885174C6AD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -4 2 -3.538 3 -3.076 4 -2.614 5 -2.152
		 6 -1.69 7 -1.228 8 -0.766 9 -0.304 10 -5.078 11 -9.852 12 -14.626000000000001 13 -19.4
		 14 -18.63 15 -17.86 16 -17.09 17 -16.32 18 -15.549999999999999 19 -14.78 20 -14.01
		 21 -13.24 22 -12.47 23 -11.7 24 -10.93 25 -10.16 26 -9.39 27 -8.62 28 -7.85 29 -7.08
		 30 -6.31 31 -5.5400000000000009 32 -4.77 33 -4 34 -4 35 -4 36 -6.112 37 -8.224 38 -2.768
		 39 2.688 40 8.144 41 13.6 42 12.72 43 11.84 44 10.52 45 9.2000000000000011 46 7.88
		 47 6.56 48 5.24 49 3.9200000000000004 50 2.6 51 1.28 52 -0.04 53 -1.36 54 -2.68 55 -4
		 56 -4 57 -4 58 -3.076 59 -2.152 60 -1.228 61 -0.304 62 -5.078 63 -9.852 64 -14.626000000000001
		 65 -19.4 66 -18.63 67 -17.86 68 -16.99375 69 -16.1275 70 -15.261250000000002 71 -14.394999999999998
		 72 -13.52875 73 -12.6625 74 -11.79625 75 -10.93 76 -10.06375 77 -9.1975 78 -8.33125
		 79 -7.465 80 -6.59875 81 -5.7325 82 -4.86625 83 -4 84 -4;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "9308D640-4E55-D55F-48CD-678EA930E8FC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "BBFE950A-4CC2-91E1-0356-F882E27C0FA7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -8.96357 2 -8.7402000000000015 3 -8.52095
		 4 -8.30563 5 -8.09411 6 -7.88622 7 -7.68183 8 -7.4807799999999993 9 -7.28295 10 -9.50168
		 11 -12.22864 12 -15.725970000000002 13 -20.40559 14 -19.54722 15 -18.73276 16 -17.95912
		 17 -17.22345 18 -16.52312 19 -15.8557 20 -15.21895 21 -14.61078 22 -14.02928 23 -13.47265
		 24 -12.93926 25 -12.42756 26 -11.93614 27 -11.46368 28 -11.00894 29 -10.57078 30 -10.14813
		 31 -9.73999 32 -9.34543 33 -8.96357 34 -8.96357 35 -8.96357 36 -8.56147 37 -8.16205
		 38 -9.20124 39 -10.30584 40 -11.54796 41 -13.00257 42 -12.75012 43 -12.50506 44 -12.15049
		 45 -11.81041 46 -11.48361 47 -11.16896 48 -10.865360000000003 49 -10.57176 50 -10.28712
		 51 -10.01046 52 -9.74077 53 -9.47706 54 -9.21834 55 -8.96357 56 -8.96357 57 -8.96357
		 58 -8.52095 59 -8.09411 60 -7.68183 61 -7.28295 62 -9.50168 63 -12.22864 64 -15.725970000000002
		 65 -20.40559 66 -19.54722 67 -18.73276 68 -17.865140000000004 69 -17.04515 70 -16.26911
		 71 -15.53363 72 -14.835620000000002 73 -14.17226 74 -13.54093 75 -12.93926 76 -12.36506
		 77 -11.8163 78 -11.291140000000002 79 -10.78786 80 -10.30487 81 -9.84072 82 -9.39404
		 83 -8.96357 84 -8.96357;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "FD0A5CCA-4FF1-CA8D-2E10-759A72F9AB3F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 26.71625 2 25.9962 3 25.2752 4 24.55328
		 5 23.83048 6 23.106830000000002 7 22.38235 8 21.65709 9 20.93107 10 28.39246 11 35.73753
		 12 42.91035 13 49.82075 14 48.72925 15 47.62793 16 46.51752 17 45.39866 18 44.27197
		 19 43.13798 20 41.9972 21 40.85008 22 39.69705 23 38.5385 24 37.37479 25 36.206240000000008
		 26 35.03316 27 33.85584 28 32.67453 29 31.48949 30 30.300929999999997 31 29.109070000000003
		 32 27.91412 33 26.71625 34 26.71625 35 26.71625 36 30.099859999999996 37 33.48943
		 38 24.74553 39 16.04989 40 7.4181 41 -1.13027 42 0.24188 43 1.61674 44 3.68382 45 5.75637
		 46 7.83402 47 9.91647 48 12.00341 49 14.09457 50 16.18968 51 18.28849 52 20.39077
		 53 22.4963 54 24.60486 55 26.71625 56 26.71625 57 26.71625 58 25.2752 59 23.83048
		 60 22.38235 61 20.93107 62 28.39246 63 35.73753 64 42.91035 65 49.82075 66 48.72925
		 67 47.62793 68 46.37811 69 45.1177 70 43.847550000000005 71 42.56841 72 41.28096
		 73 39.98584 74 38.68361 75 37.37479 76 36.059850000000004 77 34.73922 78 33.4133
		 79 32.08246 80 30.747039999999995 81 29.40734 82 28.06365 83 26.71625 84 26.71625;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "55B5260D-434A-10E2-242E-3DA56D651112";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -4.05618 2 -3.8551000000000006 3 -3.6602300000000003
		 4 -3.47144 5 -3.28859 6 -3.11155 7 -2.9402 8 -2.77441 9 -2.61408 10 -4.55042 11 -7.2145099999999989
		 12 -10.85262 13 -15.866470000000001 14 -14.941400000000002 15 -14.06512 16 -13.23457
		 17 -12.44693 18 -11.6996 19 -10.99016 20 -10.316400000000002 21 -9.67628 22 -9.06791
		 23 -8.48954 24 -7.9395700000000007 25 -7.4165100000000006 26 -6.91899 27 -6.44575
		 28 -5.99561 29 -5.56749 30 -5.16038 31 -4.77335 32 -4.4055500000000007 33 -4.05618
		 34 -4.05618 35 -4.05618 36 -4.3177 37 -4.52496 38 -3.87906 39 -2.87801 40 -1.51112
		 41 0.26098 42 -0.05473 43 -0.35852 44 -0.79254 45 -1.20146 46 -1.58616 47 -1.94742
		 48 -2.28594 49 -2.60229 50 -2.89699 51 -3.17042 52 -3.42289 53 -3.6546200000000004
		 54 -3.86572 55 -4.05618 56 -4.05618 57 -4.05618 58 -3.6602300000000003 59 -3.28859
		 60 -2.9402 61 -2.61408 62 -4.55042 63 -7.2145099999999989 64 -10.85262 65 -15.866470000000001
		 66 -14.941400000000002 67 -14.06512 68 -13.13382 69 -12.25642 70 -11.42924 71 -10.64895
		 72 -9.912510000000001 73 -9.21712 74 -8.56025 75 -7.9395700000000007 76 -7.3529500000000008
		 77 -6.79845 78 -6.2743 79 -5.77886 80 -5.31064 81 -4.86827 82 -4.4505 83 -4.05618
		 84 -4.05618;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "5851D518-4ECD-5AE1-9C44-A3AE486DA193";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "AE7FC4CE-4765-93D0-8251-C8AC4C99F301";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -16.88889 2 -16.79389 3 -16.69889 4 -16.60389
		 5 -16.50889 6 -16.41389 7 -16.31889 8 -16.22389 9 -16.12889 10 -17.11056 11 -18.09222
		 12 -19.07389 13 -20.05556 14 -19.89722 15 -19.73889 16 -19.58056 17 -19.42222 18 -19.26389
		 19 -19.10556 20 -18.94722 21 -18.78889 22 -18.63056 23 -18.47222 24 -18.31389 25 -18.15556
		 26 -17.99722 27 -17.83889 28 -17.68056 29 -17.52222 30 -17.36389 31 -17.20556 32 -17.04722
		 33 -16.88889 34 -16.88889 35 -16.88889 36 -16.50889 37 -16.12889 38 -17.11056 39 -18.09222
		 40 -19.07389 41 -20.05556 42 -19.89722 43 -19.73889 44 -19.50139 45 -19.26389 46 -19.02639
		 47 -18.78889 48 -18.55139 49 -18.31389 50 -18.07639 51 -17.83889 52 -17.60139 53 -17.36389
		 54 -17.12639 55 -16.88889 56 -16.88889 57 -16.88889 58 -16.69889 59 -16.50889 60 -16.31889
		 61 -16.12889 62 -17.11056 63 -18.09222 64 -19.07389 65 -20.05556 66 -19.89722 67 -19.73889
		 68 -19.56076 69 -19.38264 70 -19.20451 71 -19.02639 72 -18.84826 73 -18.67014 74 -18.49201
		 75 -18.31389 76 -18.13576 77 -17.95764 78 -17.77951 79 -17.60139 80 -17.42326 81 -17.24514
		 82 -17.06701 83 -16.88889 84 -16.88889;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "E3365741-4462-DA79-762C-09861A1FF077";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 0 2 -0.18 3 -0.36 4 -0.54 5 -0.72 6 -0.9
		 7 -1.08 8 -1.26 9 -1.44 10 0.42 11 2.28 12 4.14 13 6 14 5.7 15 5.4 16 5.1 17 4.8
		 18 4.5 19 4.2 20 3.9 21 3.6 22 3.3 23 3 24 2.7 25 2.4 26 2.1 27 1.8 28 1.5 29 1.2
		 30 0.9 31 0.6 32 0.3 33 0 34 0 35 0 36 -1.08 37 -2.16 38 0.63 39 3.42 40 6.21 41 9
		 42 8.55 43 8.1 44 7.425 45 6.75 46 6.075 47 5.4 48 4.725 49 4.05 50 3.375 51 2.7
		 52 2.025 53 1.35 54 0.675 55 0 56 0 57 0 58 -0.72 59 -1.44 60 -2.16 61 -2.88 62 0.84
		 63 4.56 64 8.28 65 12 66 11.4 67 10.8 68 10.125 69 9.45 70 8.775 71 8.1 72 7.425
		 73 6.75 74 6.075 75 5.4 76 4.725 77 4.05 78 3.375 79 2.7 80 2.025 81 1.35 82 0.675
		 83 0 84 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "3970EADC-4231-C57F-9B2D-D4A3DEF79F7F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -33.81356 2 -33.98416 3 -34.15132 4 -34.31504
		 5 -34.47533 6 -34.63222 7 -34.78569 8 -34.93577 9 -35.08246 10 -33.40201 11 -31.34764
		 12 -28.896240000000002 13 -26.012670000000004 14 -26.50883 15 -26.992750000000004
		 16 -27.46464 17 -27.92471 18 -28.373170000000002 19 -28.8102 20 -29.235970000000002
		 21 -29.65067 22 -30.054450000000003 23 -30.447460000000003 24 -30.829860000000004
		 25 -31.201780000000003 26 -31.56335 27 -31.91468 28 -32.25589 29 -32.58709 30 -32.90837
		 31 -33.21982 32 -33.52153 33 -33.81356 34 -33.81356 35 -33.81356 36 -33.27513 37 -32.70359
		 38 -34.11299 39 -35.31772 40 -36.34187 41 -37.20657 42 -37.07707 43 -36.94385 44 -36.73687
		 45 -36.52106 46 -36.29615 47 -36.06186 48 -35.8179 49 -35.56397 50 -35.29978 51 -35.02502
		 52 -34.73935 53 -34.44245 54 -34.13397 55 -33.81356 56 -33.81356 57 -33.81356 58 -34.34865
		 59 -34.85906 60 -35.34462 61 -35.80514 62 -33.15826 63 -29.85711 64 -25.90415 65 -21.28885
		 66 -22.07875 67 -22.85104 68 -23.69891 69 -24.52472 70 -25.328560000000003 71 -26.11055
		 72 -26.87077 73 -27.609320000000004 74 -28.326270000000005 75 -29.02169 76 -29.69563
		 77 -30.348129999999998 78 -30.97923 79 -31.58893 80 -32.17725 81 -32.74415 82 -33.28961
		 83 -33.81356 84 -33.81356;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "3B366C5F-450A-FF3F-5550-B0ABB32ADF45";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 26.8062 2 26.42888 3 26.05095 4 25.67242
		 5 25.2933 6 24.91358 7 24.53326 8 24.15236 9 23.77087 10 27.68424 11 31.53139 12 35.30591
		 13 38.99785 14 38.408500000000004 15 37.8167 16 37.22253 17 36.62604 18 36.0273 19 35.42636000000001
		 20 34.82326 21 34.21807 22 33.61082 23 33.00157 24 32.39034 25 31.777190000000004
		 26 31.16213 27 30.54522 28 29.926470000000002 29 29.30592 30 28.683600000000002 31 28.05952
		 32 27.43371 33 26.8062 34 26.8062 35 26.8062 36 28.42206 37 30.03474 38 25.862250000000003
		 39 21.67127 40 17.46623 41 13.2515 42 13.93177 43 14.611879999999998 44 15.63171
		 45 16.65109 46 17.66996 47 18.68824 48 19.70588 49 20.72282 50 21.73899 51 22.75434
		 52 23.76879 53 24.7823 54 25.79479 55 26.8062 56 26.8062 57 26.8062 58 26.06327 59 25.31574
		 60 24.56357 61 23.8067 62 27.66719 63 31.406330000000004 64 35.02376 65 38.512260000000005
		 66 37.95882 67 37.40175 68 36.77078 69 36.13537 70 35.49563 71 34.8516 72 34.20337
		 73 33.55098 74 32.8945 75 32.23396 76 31.569390000000002 77 30.90083 78 30.228290000000005
		 79 29.5518 80 28.871339999999996 81 28.18693 82 27.498560000000005 83 26.8062 84 26.8062;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "A6B9D2AB-446C-F4A7-1C47-64A6998E45D1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 17.0023 2 16.884 3 16.76709 4 16.65153
		 5 16.5373 6 16.424350000000004 7 16.31265 8 16.20218 9 16.09291 10 17.28391 11 18.63567
		 12 20.19039 13 21.99823 14 21.68715 15 21.38394 16 21.088310000000003 17 20.80002
		 18 20.51882 19 20.24446 20 19.97671 21 19.71534 22 19.46013 23 19.21087 24 18.96735
		 25 18.72936 26 18.49671 27 18.26922 28 18.04668 29 17.82893 30 17.61578 31 17.40708
		 32 17.20264 33 17.0023 34 17.0023 35 17.0023 36 17.14292 37 17.29988 38 16.92774
		 39 16.66286 40 16.50333 41 16.44901 42 16.4506 43 16.45497 44 16.46668 45 16.48458
		 46 16.50863 47 16.53884 48 16.57518 49 16.61767 50 16.6663 51 16.72109 52 16.78205
		 53 16.84922 54 16.92263 55 17.0023 56 17.0023 57 17.0023 58 16.74689 59 16.495380000000004
		 60 16.24736 61 16.00243 62 17.30573 63 18.73604 64 20.348290000000002 65 22.19852
		 66 21.88162 67 21.57217 68 21.23264 69 20.90187 70 20.57952 71 20.26525 72 19.95873
		 73 19.6596 74 19.36754 75 19.08221 76 18.80328 77 18.53042 78 18.2633 79 18.00158
		 80 17.74495 81 17.49308 82 17.24564 83 17.0023 84 17.0023;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "AA879FD4-4C5C-EC1B-7669-D2B5B0B083E4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 47.32391 2 47.003980000000006 3 46.68158
		 4 46.35666 5 46.02922 6 45.69923 7 45.366670000000006 8 45.03152 9 44.69374 10 48.06084
		 11 51.16846 12 54.03248 13 56.66355 14 56.2546 15 55.83977 16 55.41901 17 54.99231000000001
		 18 54.55963 19 54.12094 20 53.6762 21 53.22538 22 52.768440000000005 23 52.30533
		 24 51.83602 25 51.36045 26 50.87857 27 50.39034 28 49.89569 29 49.39456 30 48.886890000000008
		 31 48.37261 32 47.85164 33 47.32391 34 47.32391 35 47.32391 36 46.06469 37 44.76952
		 38 48.042590000000004 39 51.09395 40 53.9473 41 56.619310000000006 42 56.20009 43 55.77641
		 44 55.13244 45 54.4782 46 53.81352 47 53.138210000000008 48 52.45207 49 51.754870000000004
		 50 51.04636 51 50.32627 52 49.59431 53 48.85017 54 48.09349 55 47.32391 56 47.32391
		 57 47.32391 58 46.49008 59 45.63048 60 44.74469 61 43.832210000000011 62 48.26464
		 63 52.02702 64 55.15024 65 57.650120000000008 66 57.28865 67 56.91118 68 56.46735
		 69 56.00318 70 55.5186 71 55.01356 72 54.488 73 53.94184 74 53.375 75 52.7874 76 52.17894
		 77 51.5495 78 50.89895 79 50.22716 80 49.53396 81 48.81916 82 48.08256 83 47.32391
		 84 47.32391;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "3159EFDB-40A2-13B9-DE7D-96AF2D62D0DB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 13.52964 2 13.47121 3 13.41148 4 13.35042
		 5 13.288040000000002 6 13.22432 7 13.15924 8 13.092810000000002 9 13.02501 10 13.660920000000003
		 11 14.16043 12 14.534810000000002 13 14.79598 14 14.76101 15 14.72335 16 14.682970000000001
		 17 14.63981 18 14.59382 19 14.54494 20 14.493120000000001 21 14.438320000000001 22 14.380480000000002
		 23 14.31955 24 14.25549 25 14.188230000000003 26 14.11774 27 14.04396 28 13.96685
		 29 13.88636 30 13.80244 31 13.71504 32 13.62412 33 13.52964 34 13.52964 35 13.52964
		 36 13.23008 37 12.91448 38 13.6971 39 14.375849999999998 40 14.95533 41 15.43967
		 42 15.36782 43 15.29359 44 15.177710000000001 45 15.05638 46 14.929509999999999 47 14.79707
		 48 14.65899 49 14.51522 50 14.3657 51 14.21036 52 14.049150000000001 53 13.88201
		 54 13.70886 55 13.52964 56 13.52964 57 13.52964 58 13.38727 59 13.23418 60 13.06999
		 61 12.89434 62 13.68268 63 14.20611 64 14.51483 65 14.65682 66 14.643320000000001
		 67 14.626450000000002 68 14.603240000000001 69 14.57529 70 14.54234 71 14.504109999999999
		 72 14.46032 73 14.410700000000002 74 14.35497 75 14.29283 76 14.22399 77 14.14816
		 78 14.06504 79 13.97433 80 13.87574 81 13.76897 82 13.6537 83 13.52964 84 13.52964;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "24A99719-41CE-B602-5021-F5B86F944495";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -13.00475 2 -13.03644 3 -13.06723 4 -13.09709
		 5 -13.12601 6 -13.15395 7 -13.18089 8 -13.20681 9 -13.23167 10 -12.92745 11 -12.53544
		 12 -12.07967 13 -11.58093 14 -11.6635 15 -11.74535 16 -11.82642 17 -11.90662 18 -11.98589
		 19 -12.06414 20 -12.1413 21 -12.21728 22 -12.292 23 -12.36537 24 -12.43731 25 -12.50772
		 26 -12.57652 27 -12.64361 28 -12.7089 29 -12.77229 30 -12.83367 31 -12.89294 32 -12.95001
		 33 -13.00475 34 -13.00475 35 -13.00475 36 -13.04311 37 -13.06758 38 -12.97635 39 -12.80201
		 40 -12.55828 41 -12.25695 42 -12.309000000000001 43 -12.35978 44 -12.43349 45 -12.504110000000003
		 46 -12.571490000000002 47 -12.63547 48 -12.69589 49 -12.7526 50 -12.80541 51 -12.85415
		 52 -12.89865 53 -12.93872 54 -12.97415 55 -13.00475 56 -13.00475 57 -13.00475 58 -13.09925
		 59 -13.18849 60 -13.27177 61 -13.34835 62 -12.88873 63 -12.32401 64 -11.72801 65 -11.15671
		 66 -11.24531 67 -11.33551 68 -11.43869 69 -11.543450000000002 70 -11.64953 71 -11.756670000000002
		 72 -11.86459 73 -11.97298 74 -12.08153 75 -12.18991 76 -12.29777 77 -12.40473 78 -12.51042
		 79 -12.61443 80 -12.71633 81 -12.81566 82 -12.91197 83 -13.00475 84 -13.00475;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "742B2F4D-4290-8A9A-BB9A-3FAD873CBA86";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -7.02578 2 -6.69889 3 -6.37093 4 -6.04188
		 5 -5.71173 6 -5.38049 7 -5.04813 8 -4.71464 9 -4.3800100000000013 10 -7.7844 11 -11.07668
		 12 -14.263420000000002 13 -17.34789 14 -16.85725 15 -16.36398 16 -15.868070000000001
		 17 -15.36952 18 -14.868340000000002 19 -14.364499999999998 20 -13.85802 21 -13.34887
		 22 -12.83704 23 -12.32254 24 -11.80533 25 -11.28541 26 -10.76276 27 -10.23736 28 -9.70919
		 29 -9.17822 30 -8.64442 31 -8.10778 32 -7.56824 33 -7.02578 34 -7.02578 35 -7.02578
		 36 -5.80213 37 -4.5632 38 -7.73297 39 -10.81172 40 -13.81446 41 -16.75266 42 -16.28273
		 43 -15.81133 44 -15.10137 45 -14.387880000000001 46 -13.67074 47 -12.9498 48 -12.22492
		 49 -11.49595 50 -10.7627 51 -10.02502 52 -9.28269 53 -8.53552 54 -7.7833 55 -7.02578
		 56 -7.02578 57 -7.02578 58 -6.00062 59 -4.96556 60 -3.92039 61 -2.86485 62 -8.20955
		 63 -13.29827 64 -18.14132 65 -22.73525 66 -22.01158 67 -21.28118 68 -20.451510000000003
		 69 -19.613490000000002 70 -18.76718 71 -17.91265 72 -17.04995 73 -16.17914 74 -15.30024
		 75 -14.413279999999999 76 -13.51827 77 -12.61522 78 -11.7041 79 -10.78487 80 -9.8575100000000013
		 81 -8.92193 82 -7.97806 83 -7.02578 84 -7.02578;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "10350033-4BCD-C3D0-AF4B-EC8489335B1D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 1.88075 2 1.9587 3 2.03613 4 2.11304 5 2.18944
		 6 2.26532 7 2.34069 8 2.41556 9 2.48993 10 1.6968 11 0.8468 12 -0.06255 13 -1.03226
		 14 -0.87177 15 -0.71285 16 -0.55549 17 -0.39972 18 -0.24550999999999998 19 -0.09288
		 20 0.058170000000000006 21 0.20766 22 0.35557 23 0.50192 24 0.64671 25 0.78994 26 0.93162
		 27 1.07176 28 1.21037 29 1.34745 30 1.48302 31 1.61708 32 1.74965 33 1.88075 34 1.88075
		 35 1.88075 36 2.09662 37 2.31201 38 1.75435 39 1.18696 40 0.59975 41 -0.0165 42 0.08522
		 43 0.18599 44 0.33547 45 0.48301 46 0.62876 47 0.77283 48 0.91534000000000015 49 1.05643
		 50 1.19624 51 1.33489 52 1.47252 53 1.60928 54 1.7453100000000001 55 1.88075 56 1.88075
		 57 1.88075 58 2.1068200000000004 59 2.32962 60 2.54914 61 2.76536 62 1.6129 63 0.37513
		 64 -0.94062 65 -2.32272 66 -2.0959 67 -1.87049 68 -1.61867 69 -1.36881 70 -1.121
		 71 -0.87532 72 -0.63185 73 -0.39068 74 -0.15188 75 0.08449 76 0.31835 77 0.54965
		 78 0.77833000000000008 79 1.00433 80 1.22762 81 1.44814 82 1.66586 83 1.88075 84 1.88075;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "45AF3FAB-4188-940E-0EC3-E59759C5A541";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 3.27318 2 3.31259 3 3.35155 4 3.39005
		 5 3.42808 6 3.46564 7 3.5027 8 3.5392700000000006 9 3.5753400000000006 10 3.1795
		 11 2.73838 12 2.2611 13 1.75636 14 1.8392800000000002 15 1.9216700000000002 16 2.00349
		 17 2.0847 18 2.16529 19 2.2452 20 2.3244 21 2.40287 22 2.48055 23 2.55743 24 2.63345
		 25 2.70858 26 2.78279 27 2.85604 28 2.92828 29 2.99949 30 3.06962 31 3.13864 32 3.20651
		 33 3.27318 34 3.27318 35 3.27318 36 3.22137 37 3.16174 38 3.2998 39 3.38605 40 3.42126
		 41 3.40673 42 3.41237 43 3.41675 44 3.42095 45 3.42228 46 3.42072 47 3.41623 48 3.40881
		 49 3.39842 50 3.38506 51 3.36871 52 3.34936 53 3.327 54 3.3016 55 3.27318 56 3.27318
		 57 3.27318 58 3.38756 59 3.50034 60 3.6112500000000005 61 3.72006 62 3.13799 63 2.52523
		 64 1.9087 65 1.3097 66 1.40442 67 1.4999500000000001 68 1.60832 69 1.71757 70 1.82759
		 71 1.9382800000000002 72 2.04953 73 2.16123 74 2.27326 75 2.38549 76 2.49778 77 2.61
		 78 2.722 79 2.83363 80 2.94473 81 3.0551300000000006 82 3.1646700000000005 83 3.27318
		 84 3.27318;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "FADB1E22-43AD-EBBB-0B65-11878EA7E714";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -43.32882 2 -42.59119 3 -41.89232 4 -41.2315
		 5 -40.60835 6 -40.02263 7 -39.47417 8 -38.96267 9 -38.48748 10 -45.2085 11 -60.041589999999992
		 12 -59.639839999999992 13 -57.23799 14 -57.59581 15 -57.96485 16 -58.345250000000007
		 17 -58.73712 18 -59.140520000000009 19 -59.55547 20 -59.98189 21 -60.41956 22 -60.868140000000004
		 23 -61.327069999999992 24 -61.795500000000004 25 -62.27228 26 -56.89787 27 -53.76063
		 28 -51.40322 29 -49.41752 30 -47.66666 31 -46.08774 32 -44.64782 33 -43.32882 34 -43.32882
		 35 -43.32882 36 -40.87793 37 -38.5339 38 -44.83296 39 -52.603030000000004 40 -63.52005
		 41 -79.73196 42 -76.68665 43 -73.81106 44 -69.81354 45 -66.18068 46 -62.887010000000004
		 47 -59.90127 48 -57.18996 49 -54.719590000000004 50 -52.45816 51 -50.37583 52 -48.4453
		 53 -46.6418 54 -44.94299 55 -43.32882 56 -43.32882 57 -43.32882 58 -41.738180000000007
		 59 -40.278 60 -38.94826 61 -37.75319 62 -45.35936 63 -60.73937 64 -59.45333999999999
		 65 -56.57436 66 -57.01973 67 -57.47266 68 -57.991080000000004 69 -58.518609999999995
		 70 -59.05486 71 -59.59928 72 -60.1511 73 -60.70933 74 -61.272609999999993 75 -61.839220000000005
		 76 -62.40688 77 -56.45044 78 -53.23947 79 -50.75015 80 -48.61149 81 -46.69572 82 -44.94462
		 83 -43.32882 84 -43.32882;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "2B4E02B7-4EF1-9924-6F07-CDB9197E7DB4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -19.30966 2 -19.39891 3 -19.49186 4 -19.58674
		 5 -19.68135 6 -19.77301 7 -19.85834 8 -19.93319 9 -19.99241 10 -19.12367 11 -19.11332
		 12 -12.79194 13 -5.31319 14 -6.56053 15 -7.79433 16 -9.0131200000000025 17 -10.21524
		 18 -11.39887 19 -12.56197 20 -13.70229 21 -14.81727 22 -15.90408 23 -16.95951 24 -17.97996
		 25 -18.96136 26 -18.99333 27 -18.89931 28 -18.87673 29 -18.90211 30 -18.96424 31 -19.05627
		 32 -19.17303 33 -19.30966 34 -19.30966 35 -19.30966 36 -14.50255 37 -9.58785 38 -22.05726
		 39 -33.59121 40 -43.59618 41 -50.81489 42 -49.92187 43 -48.90971 44 -47.19245 45 -45.26666
		 46 -43.16233 47 -40.90511 48 -38.51663 49 -36.01496 50 -33.41509 51 -30.72942 52 -27.9682
		 53 -25.13996 54 -22.25178 55 -19.30966 56 -19.30966 57 -19.30966 58 -19.48812 59 -19.67235
		 60 -19.853700000000003 61 -20.017770000000002 62 -19.11575 63 -18.61557 64 -12.06966
		 65 -4.65455 66 -5.88642 67 -7.10631 68 -8.46287 69 -9.80085 70 -11.11815 71 -12.4124
		 72 -13.68095 73 -14.9208 74 -16.12859 75 -17.30046 76 -18.43207 77 -18.63675 78 -18.68658
		 79 -18.77036 80 -18.87937 81 -19.00794 82 -19.15235 83 -19.30966 84 -19.30966;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "14CE6EB5-4F3E-D542-D763-75A2A3F4F76E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 11.17126 2 10.95527 3 10.85381 4 10.86702
		 5 10.99637 6 11.24466 7 11.61585 8 12.11499 9 12.74821 10 12.13238 11 32.44813 12 32.14486
		 13 28.1152 14 28.70916 15 29.322149999999997 16 29.955860000000005 17 30.61209 18 31.29279
		 19 32.00004 20 32.73603 21 33.50314 22 34.30389 23 35.14096 24 36.01721 25 36.93566
		 26 26.66053 27 21.5853 28 18.29054 29 15.894270000000002 30 14.09499 31 12.75186
		 32 11.79057 33 11.17126 34 11.17126 35 11.17126 36 9.86424 37 8.87057 38 12.09562
		 39 17.96366 40 27.82834 41 43.536740000000009 42 40.54757 43 37.73605 44 33.8522
		 45 30.35772 46 27.23122 47 24.44556 48 21.97137 49 19.77939 50 17.84189 51 16.13342
		 52 14.63111 53 13.31473 54 12.16658 55 11.17126 56 11.17126 57 11.17126 58 10.35763
		 59 9.95358 60 9.9676 61 10.42794 62 12.65841 63 35.65743 64 35.19885 65 31.782470000000004
		 66 32.2921 67 32.8161 68 33.4241 69 34.05323 70 34.70519 71 35.38179 72 36.08494
		 73 36.81666 74 37.57908 75 38.37443 76 39.20504 77 27.43239 78 22.11872 79 18.55523
		 80 15.90509 81 13.87225 82 12.3181 83 11.17126 84 11.17126;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "95415B0F-48B1-66B8-051E-F6A694BC1C6D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -59.92582 2 -63.771660000000004 3 -67.54285
		 4 -71.23099 5 -74.82666 6 -78.32015 7 -81.70216 8 -84.96432 9 -88.09967 10 -50.69261
		 11 6.06442 12 14.02326 13 14.01898 14 14.01952 15 14.02011 16 14.02076 17 14.02146
		 18 14.02223 19 14.02308 20 14.024010000000002 21 14.02504 22 14.02618 23 14.02744
		 24 14.028840000000002 25 14.03041 26 -4.78504 27 -15.918370000000001 28 -24.662710000000004
		 29 -32.42445 30 -39.67629 31 -46.62621 32 -53.36646 33 -59.92582 34 -59.92582 35 -59.92582
		 36 -63.06752 37 -65.98114 38 -57.99966 39 -48.79553 40 -38.72545 41 -27.77475 42 -29.6187
		 43 -31.428100000000004 44 -34.08576 45 -36.68436 46 -39.23081 47 -41.72944 48 -44.18246
		 49 -46.59022 50 -48.95145 51 -51.26345 52 -53.52228 53 -55.72296 54 -57.85965 55 -59.92582
		 56 -59.92582 57 -59.92582 58 -67.67387 59 -75.15606 60 -82.3108 61 -89.07513 62 -50.59853
		 63 7.9045499999999995 64 14.0312 65 14.02769 66 14.02815 67 14.02864 68 14.02924
		 69 14.0299 70 14.03062 71 14.03142 72 14.03229 73 14.033260000000002 74 14.03433
		 75 14.03553 76 14.03686 77 -7.30671 78 -18.97487 79 -28.36455 80 -36.81103 81 -44.77547
		 82 -52.45495 83 -59.92582 84 -59.92582;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "A80FA7E2-496B-D735-5171-54A62732707F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -25.95943 2 -26.57585 3 -26.97524 4 -27.165
		 5 -27.15257 6 -26.9457 7 -26.55253 8 -25.98171 9 -25.24247 10 -23.6322 11 12.97392
		 12 19.49914 13 19.47544 14 19.47861 15 19.482000000000003 16 19.48563 17 19.48953
		 18 19.49371 19 19.4982 20 19.50304 21 19.50825 22 19.51388 23 19.51996 24 19.52654
		 25 19.53368 26 4.04497 27 -4.6591 28 -10.80784 29 -15.55989 30 -19.30717 31 -22.23086
		 32 -24.42847 33 -25.95943 34 -25.95943 35 -25.95943 36 -26.25553 37 -26.30162 38 -25.66574
		 39 -23.24006 40 -18.90614 41 -12.54052 42 -13.71626 43 -14.831840000000001 44 -16.39757
		 45 -17.83926 46 -19.16106 47 -20.36576 48 -21.4553 49 -22.43106 50 -23.29411 51 -24.04545
		 52 -24.68616 53 -25.21755 54 -25.64128 55 -25.95943 56 -25.95943 57 -25.95943 58 -27.26909
		 59 -27.78225 60 -27.551590000000004 61 -26.6347 62 -23.35017 63 14.596400000000001
		 64 19.53722 65 19.52113 66 19.52328 67 19.52558 68 19.52837 69 19.53138 70 19.53465
		 71 19.5382 72 19.54206 73 19.54626 74 19.55085 75 19.55587 76 19.561370000000004
		 77 2.34621 78 -6.42073 79 -12.656720000000002 80 -17.44166 81 -21.15121 82 -23.959190000000003
		 83 -25.95943 84 -25.95943;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "F3455F9E-48AA-944E-3EA5-0895B617C188";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 40.53059 2 43.15139 3 45.76304 4 48.35103
		 5 50.90079 6 53.39829 7 55.83049 8 58.18574000000001 9 60.4541 10 34.45566 11 8.11784
		 12 5.75825 13 5.71413 14 5.72009 15 5.7264400000000011 16 5.73323 17 5.74048 18 5.74823
		 19 5.75652 20 5.76541 21 5.77494 22 5.78517 23 5.79616 24 5.80799 25 5.8207300000000011
		 26 11.57042 27 15.802309999999999 28 19.72993 29 23.67398 30 27.72323 31 31.89713
		 32 36.17952 33 40.53059 34 40.53059 35 40.53059 36 42.77779 37 44.92908 38 39.18729
		 39 33.11502 40 27.139860000000002 41 21.46448 42 22.36038 43 23.26274 44 24.63043
		 45 26.0168 46 27.42256 47 28.847200000000004 48 30.289110000000004 49 31.74562 50 33.21311
		 51 34.68704 52 36.162050000000008 53 37.63212 54 39.09063 55 40.53059 56 40.53059
		 57 40.53059 58 45.72365 59 50.87053 60 55.86756 61 60.61866 62 34.54093 63 7.7565400000000011
		 64 5.82703 65 5.79826 66 5.80213 67 5.80626 68 5.81125 69 5.81664 70 5.82246 71 5.8287500000000012
		 72 5.83558 73 5.84299 74 5.85104 75 5.85981 76 5.86937 77 12.84641 78 17.54274 79 21.95447
		 80 26.40659 81 30.987090000000002 82 35.70603 83 40.53059 84 40.53059;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "AD46679D-41F9-5B4A-45BC-158572F16136";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "AC81E3B4-4A79-EB07-F2EF-59859A54A17F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "8D9AEEF6-4B3A-5C87-A403-BAA93F246A3B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -44 34 -44 35 -44 56 -44 57 -44 84 -44;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "4B120367-4ABC-2399-2DE6-0BACC8F0D0E3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "41DA797A-48FF-B3D0-CBFB-5AB78D55ACB6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "368F9D09-4B3E-91EC-2DEB-34BFF00F946D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "9A73794F-4CBC-0CA5-BD9A-8BB5ADA4AC77";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "CF3CAAAC-4430-7132-AFC9-A6A8FD797C18";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "FCDEEF04-449D-5AE2-C234-9B9E59530A1D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "76A009DF-4377-E585-5C46-E1A599A36282";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "BBE6D74A-4876-398F-3464-F582D829124A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "AE202CD0-4587-D18B-8AD3-7E98C378AB5B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -44 34 -44 35 -44 56 -44 57 -44 84 -44;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "9BFDF033-48A9-519F-2350-D1AF31334D18";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "B4D5857A-4264-3D38-B17B-06A379AFA609";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "1C8DCF0C-42F7-6362-EC51-6AB09B844D91";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "D0CC71E9-4D60-67C7-F3A6-E38BF59FAD7F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "B25953F9-42A7-4423-806D-B4BA08E12CC0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "3FC678CD-4127-4531-C177-B1B786728F52";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "4B6F1235-4ACD-F83A-16FF-029EE9BF5AAA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "DD95867C-49F6-276B-AD05-27B694833E9D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "09BDC823-4FAA-347D-64E6-4F871E0CFA33";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -44 34 -44 35 -44 56 -44 57 -44 84 -44;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "B5557D09-4938-8555-4227-4DB5CDC3476F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "6AFBF595-4368-D70B-0BC3-E7962C147CE6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "8EC86D9C-489F-1726-6952-F9A68981FD87";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "014721D0-4D2E-8532-17F1-9F8E77C38572";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "CB7F8DF6-4344-49D8-565F-D9826CA3E9A4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "CF77D0C0-4ED8-02F1-FE2A-F3BC75B36F52";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "FFB3CC68-4252-A3CC-5B5C-C7AEE6A45749";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "8BA07A2E-451E-DDAC-6A40-1D81CBBDE7F1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "6554F4F3-4BF3-F056-E4E9-3B8FB8F495B5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -44 34 -44 35 -44 56 -44 57 -44 84 -44;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "52B41B56-4384-F54B-F7C7-778585F4B372";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "AD174329-4C09-B3B6-E69D-BE8252E0443B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "732DCA5F-430F-D7B2-7926-F9BF072CA471";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "F981B339-465A-5C95-79A6-C19BEF0A887F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "803AC3BE-4FF1-BF1B-F616-57817DBF5F19";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "931A3582-4F65-734A-3EEE-CBB46709524A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "2027270B-4385-9004-7D76-89A5B2234012";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -4.10954 2 -4.04894 3 -3.98893 4 -3.9295
		 5 -3.8706100000000006 6 -3.81226 7 -3.7544100000000005 8 -3.69705 9 -3.64016 10 -4.25336
		 11 -4.93817 12 -5.72233 13 -6.63919 14 -6.48075 15 -6.32662 16 -6.17661 17 -6.03056
		 18 -5.88829 19 -5.7496400000000012 20 -5.61446 21 -5.4826 22 -5.35391 23 -5.22824
		 24 -5.10546 25 -4.98544 26 -4.86804 27 -4.75313 28 -4.64061 29 -4.53033 30 -4.4222
		 31 -4.3161 32 -4.21191 33 -4.10954 34 -4.10954 35 -4.10954 36 -5.91546 37 -7.69997
		 38 -3.04591 39 1.75881 40 6.72849 41 11.88212 42 11.03743 43 10.19809 44 8.94882
		 45 7.7109000000000005 46 6.48396 47 5.2677 48 4.0618 49 2.866 50 1.6800500000000003
		 51 0.50372 52 -0.6632 53 -1.8209299999999997 54 -2.96964 55 -4.10954 56 -4.10954
		 57 -4.10954 58 -4.4304 59 -4.74837 60 -5.0634 61 -5.37541 62 -3.7316400000000005
		 63 -2.01381 64 -0.22468999999999997 65 1.64366 66 1.33615 67 1.03118 68 0.69095 69 0.3536
		 70 0.019 71 -0.31297 72 -0.6424 73 -0.96936000000000011 74 -1.29392 75 -1.61612 76 -1.9359700000000002
		 77 -2.25351 78 -2.56873 79 -2.88162 80 -3.19218 81 -3.50037 82 -3.8061699999999994
		 83 -4.10954 84 -4.10954;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "982A7995-46D5-EC18-9159-998E11238191";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 21.34297 2 20.98155 3 20.61993 4 20.25812
		 5 19.89612 6 19.53394 7 19.17158 8 18.80904 9 18.44634 10 22.18551 11 25.90212 12 29.59041
		 13 33.24301 14 32.65665 15 32.06918 16 31.48062 17 30.891010000000005 18 30.300409999999996
		 19 29.708830000000003 20 29.11633 21 28.52293 22 27.92867 23 27.33357 24 26.73767
		 25 26.141 26 25.54358 27 24.94545 28 24.34663 29 23.74714 30 23.147 31 22.54625 32 21.9449
		 33 21.34297 34 21.34297 35 21.34297 36 22.88828 37 24.43387 38 20.44164 39 16.45029
		 40 12.45689 41 8.45577 42 9.10199 43 9.74781 44 10.71588 45 11.68332 46 12.65023
		 47 13.61674 48 14.582929999999998 49 15.548880000000002 50 16.51467 51 17.48036 52 18.44599
		 53 19.411620000000003 54 20.37727 55 21.34297 56 21.34297 57 21.34297 58 20.578600000000005
		 59 19.81464 60 19.05109 61 18.28795 62 22.23525 63 26.19335 64 30.162240000000004
		 65 34.14239 66 33.49962 67 32.85718 68 32.1348 69 31.4128 70 30.691180000000003 71 29.969940000000005
		 72 29.249059999999997 73 28.52855 74 27.8084 75 27.0886 76 26.36916 77 25.65007 78 24.93134
		 79 24.21296 80 23.49493 81 22.77726 82 22.05994 83 21.34297 84 21.34297;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "13D93298-45A1-7B8A-7348-FAADFAC426D5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -16.2022 2 -16.10919 3 -16.01755 4 -15.927270000000002
		 5 -15.838330000000001 6 -15.7507 7 -15.664370000000002 8 -15.57932 9 -15.495529999999999
		 10 -16.42467 11 -17.50791 12 -18.77062 13 -20.244050000000005 14 -19.99065 15 -19.74353
		 16 -19.50254 17 -19.26751 18 -19.03827 19 -18.81468 20 -18.59658 21 -18.38383 22 -18.1763
		 23 -17.97384 24 -17.77634 25 -17.58366 26 -17.395680000000002 27 -17.21229 28 -17.03338
		 29 -16.85882 30 -16.68853 31 -16.52239 32 -16.36031 33 -16.2022 34 -16.2022 35 -16.2022
		 36 -16.43324 37 -16.67717 38 -16.07284 39 -15.540140000000001 40 -15.05443 41 -14.58707
		 42 -14.6626 43 -14.737860000000001 44 -14.850570000000001 45 -14.96354 46 -15.077260000000003
		 47 -15.19218 48 -15.308720000000001 49 -15.427300000000002 50 -15.54829 51 -15.672080000000001
		 52 -15.799020000000002 53 -15.92946 54 -16.06374 55 -16.2022 56 -16.2022 57 -16.2022
		 58 -16.05423 59 -15.91016 60 -15.76994 61 -15.63352 62 -16.37982 63 -17.23278 64 -18.19736
		 65 -19.27447 66 -19.0933 67 -18.91494 68 -18.71771 69 -18.52413 70 -18.33425 71 -18.14808
		 72 -17.96564 73 -17.78694 74 -17.61196 75 -17.44071 76 -17.27317 77 -17.10932 78 -16.94914
		 79 -16.79259 80 -16.63966 81 -16.49031 82 -16.3445 83 -16.2022 84 -16.2022;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "6591FF65-4768-E6D4-3D7A-1D8E601FCFD0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 34.95041 2 34.86942 3 34.787200000000006
		 4 34.70375 5 34.61909 6 34.5332 7 34.4461 8 34.35778 9 34.26825 10 35.13462 11 35.86899
		 12 36.46765 13 36.92575 14 36.8616 15 36.79367 16 36.72198 17 36.64657 18 36.56745
		 19 36.48465 20 36.39819 21 36.30809 22 36.21438 23 36.11707 24 36.01619 25 35.91176
		 26 35.80379 27 35.6923 28 35.57731 29 35.45884 30 35.3369 31 35.21151 32 35.082670000000007
		 33 34.95041 34 34.95041 35 34.95041 36 35.46821 37 35.90984 38 34.61267 39 32.79169
		 40 30.41385 41 27.4295 42 27.95465 43 28.46247 44 29.19252 45 29.88549 46 30.542380000000005
		 47 31.16406 48 31.751330000000003 49 32.30488 50 32.82537 51 33.31338 52 33.76942
		 53 34.19399 54 34.587520000000005 55 34.95041 56 34.95041 57 34.95041 58 35.180840000000011
		 59 35.39542 60 35.59432 61 35.7777 62 34.66131 63 33.11024 64 31.09115 65 28.557080000000003
		 66 29.00313 67 29.434410000000003 68 29.90233 69 30.35236 70 30.78488 71 31.200260000000004
		 72 31.598820000000003 73 31.98087 74 32.34673 75 32.69664 76 33.03089 77 33.3497
		 78 33.65331 79 33.94194 80 34.21577 81 34.47501 82 34.71984 83 34.95041 84 34.95041;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "FBF619F9-4E47-7CE8-1E60-CDB3D64D1AD7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -9.89481 2 -9.87313 3 -9.85116 4 -9.82891
		 5 -9.80636 6 -9.78353 7 -9.76041 8 -9.737 9 -9.7133 10 -9.94428 11 -10.1447 12 -10.31488
		 13 -10.45503 14 -10.43446 15 -10.4131 16 -10.39096 17 -10.36804 18 -10.34435 19 -10.31987
		 20 -10.29461 21 -10.26858 22 -10.24176 23 -10.21415 24 -10.18576 25 -10.15659 26 -10.12663
		 27 -10.095890000000002 28 -10.06435 29 -10.032030000000002 30 -9.99891 31 -9.96501
		 32 -9.93031 33 -9.89481 34 -9.89481 35 -9.89481 36 -9.97436 37 -10.03675 38 -9.84026
		 39 -9.52255 40 -9.06958 41 -8.46182 42 -8.57133 43 -8.67626 44 -8.82533 45 -8.96475
		 46 -9.09488 47 -9.21605 48 -9.32856 49 -9.43269 50 -9.5287000000000024 51 -9.61684
		 52 -9.69732 53 -9.77035 54 -9.83613 55 -9.89481 56 -9.89481 57 -9.89481 58 -9.93644
		 59 -9.97486 60 -10.010130000000002 61 -10.04228 62 -9.84211 63 -9.55255 64 -9.16218
		 65 -8.65422 66 -8.74499 67 -8.83222 68 -8.92624 69 -9.01606 70 -9.10181 71 -9.18362
		 72 -9.2616 73 -9.33588 74 -9.40655 75 -9.47372 76 -9.53747 77 -9.59791 78 -9.65509
		 79 -9.70911 80 -9.7600300000000022 81 -9.80791 82 -9.8528200000000012 83 -9.89481
		 84 -9.89481;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "BEA6A4CF-491E-FADD-6D73-CABE534D2EB9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 12.09298 2 12.08663 3 12.0802 4 12.07369
		 5 12.0671 6 12.06042 7 12.05365 8 12.046780000000002 9 12.03982 10 12.107510000000001
		 11 12.16795 12 12.22455 13 12.28055 14 12.27142 15 12.26235 16 12.25332 17 12.24432
		 18 12.23533 19 12.22635 20 12.21735 21 12.20832 22 12.19925 23 12.190140000000001
		 24 12.18095 25 12.17169 26 12.16233 27 12.15286 28 12.14327 29 12.13354 30 12.12366
		 31 12.11362 32 12.1034 33 12.09298 34 12.09298 35 12.09298 36 12.04431 37 11.9947
		 38 12.12066 39 12.23184 40 12.308 41 12.31626 42 12.3214 43 12.323730000000001 44 12.32248
		 45 12.3162 46 12.30556 47 12.29113 48 12.27347 49 12.25304 50 12.23026 51 12.20551
		 52 12.17912 53 12.1514 54 12.12261 55 12.09298 56 12.09298 57 12.09298 58 12.08069
		 59 12.06864 60 12.0569 61 12.04549 62 12.10757 63 12.17274 64 12.22847 65 12.25308
		 66 12.25248 67 12.25037 68 12.24639 69 12.24092 70 12.23415 71 12.22627 72 12.21745
		 73 12.20783 74 12.19755 75 12.18675 76 12.17553 77 12.164 78 12.15226 79 12.14038
		 80 12.12845 81 12.11653 82 12.10469 83 12.09298 84 12.09298;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "7029F6FF-490F-067F-01FE-71BEC393D548";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -37.65802 2 -37.53171 3 -37.40464 4 -37.2768
		 5 -37.14819 6 -37.01882 7 -36.88867 8 -36.757760000000005 9 -36.62608 10 -37.94975
		 11 -39.191410000000005 12 -40.35058 13 -41.42636 14 -41.25853 15 -41.08851 16 -40.9163
		 17 -40.74191 18 -40.56533 19 -40.38659 20 -40.20567 21 -40.02259 22 -39.83734 23 -39.64994
		 24 -39.46039 25 -39.26869 26 -39.07484 27 -38.87885 28 -38.68072 29 -38.48045 30 -38.27804
		 31 -38.0735 32 -37.86683 33 -37.65802 34 -37.65802 35 -37.65802 36 -36.95287 37 -36.20431
		 38 -38.04896 39 -39.59397 40 -40.82121 41 -41.70845 42 -41.58945 43 -41.46101 44 -41.2509
		 45 -41.02026 46 -40.769450000000006 47 -40.498850000000004 48 -40.20878 49 -39.89957
		 50 -39.57152 51 -39.224900000000005 52 -38.85998 53 -38.47703 54 -38.0763 55 -37.65802
		 56 -37.65802 57 -37.65802 58 -37.36952 59 -37.07168 60 -36.76454 61 -36.44815 62 -37.98273
		 63 -39.26469 64 -40.28482 65 -41.030350000000006 66 -40.92935 67 -40.82084 68 -40.68988
		 69 -40.54963 70 -40.40019 71 -40.24166 72 -40.07412 73 -39.89767 74 -39.71238000000001
		 75 -39.51832 76 -39.31557 77 -39.10419 78 -38.88424 79 -38.6558 80 -38.4189 81 -38.1736
		 82 -37.91996 83 -37.65802 84 -37.65802;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "90A6E39C-43C0-8785-D7F0-678F67320640";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -14.79294 2 -14.887440000000002 3 -14.981790000000002
		 4 -15.07601 5 -15.17009 6 -15.26404 7 -15.357840000000001 8 -15.4515 9 -15.545010000000001
		 10 -14.571950000000001 11 -13.5852 12 -12.58735 13 -11.58189 14 -11.7444 15 -11.906810000000002
		 16 -12.0691 17 -12.23124 18 -12.39322 19 -12.55502 20 -12.71662 21 -12.87801 22 -13.03917
		 23 -13.20008 24 -13.36074 25 -13.52113 26 -13.681230000000001 27 -13.841030000000002
		 28 -14.00052 29 -14.15969 30 -14.31853 31 -14.47702 32 -14.635160000000003 33 -14.79294
		 34 -14.79294 35 -14.79294 36 -15.11997 37 -15.463339999999999 38 -14.61036 39 -13.8843
		 40 -13.31902 41 -12.95802 42 -13.00022 43 -13.04894 44 -13.13367 45 -13.23163 46 -13.34206
		 47 -13.464240000000002 48 -13.59751 49 -13.74123 50 -13.89483 51 -14.05777 52 -14.22952
		 53 -14.40961 54 -14.59756 55 -14.79294 56 -14.79294 57 -14.79294 58 -14.98461 59 -15.17964
		 60 -15.37786 61 -15.579059999999998 62 -14.57386 63 -13.67093 64 -12.90291 65 -12.3107
		 66 -12.3923 67 -12.47957 68 -12.58424 69 -12.69547 70 -12.81295 71 -12.93639 72 -13.06552
		 73 -13.20006 74 -13.33977 75 -13.48441 76 -13.63374 77 -13.78754 78 -13.94561 79 -14.10773
		 80 -14.273710000000001 81 -14.443359999999998 82 -14.6165 83 -14.79294 84 -14.79294;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "0C8AF869-440F-9C99-6DCD-BB9F948A5BFC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 15.179570000000002 2 15.12303 3 15.06648
		 4 15.00993 5 14.95337 6 14.89681 7 14.840229999999998 8 14.783649999999998 9 14.72706
		 10 15.31149 11 15.89569 12 16.48047 13 17.06664 14 16.97196 15 16.87734 16 16.78278
		 17 16.688260000000003 18 16.59378 19 16.49935 20 16.40495 21 16.31059 22 16.21625
		 23 16.12195 24 16.02766 25 15.9334 26 15.839150000000002 27 15.74491 28 15.650680000000001
		 29 15.55646 30 15.46225 31 15.368029999999997 32 15.273800000000001 33 15.179570000000002
		 34 15.179570000000002 35 15.179570000000002 36 14.93671 37 14.688970000000001 38 15.319290000000002
		 39 15.92498 40 16.52007 41 17.12038 42 17.02249 43 16.92511 44 16.77985 45 16.63533
		 46 16.49129 47 16.34751 48 16.20373 49 16.05975 50 15.915340000000002 51 15.77028
		 52 15.624380000000002 53 15.47742 54 15.32921 55 15.179570000000002 56 15.179570000000002
		 57 15.179570000000002 58 15.007799999999998 59 14.834710000000001 60 14.660239999999998
		 61 14.48429 62 15.37842 63 16.24206 64 17.08698 65 17.92654 66 17.79088 67 17.6554
		 68 17.50314 69 17.35093 70 17.19869 71 17.04634 72 16.89377 73 16.74092 74 16.58771
		 75 16.43404 76 16.27984 77 16.12505 78 15.969570000000001 79 15.813350000000002 80 15.656310000000001
		 81 15.49838 82 15.33949 83 15.179570000000002 84 15.179570000000002;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "A045ACD1-49D1-D390-AECB-58A0D163F89B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -85.18777 2 -83.19568 3 -81.25347 4 -79.36444
		 5 -77.53121 6 -75.75574 7 -74.03934 8 -72.38277 9 -70.78626 10 -90.0061 11 -112.36178
		 12 -131.3339 13 -144.38553 14 -142.63915 15 -140.76638 16 -138.75852 17 -136.60723
		 18 -134.30491 19 -131.84518 20 -129.22351 21 -126.43793000000001 22 -123.48975 23 -120.38437999999998
		 24 -117.13195000000002 25 -113.74784 26 -110.25273 27 -106.67238 28 -103.03674 29 -99.37872
		 30 -95.73247 31 -92.13163 32 -88.60754 33 -85.18777 34 -85.18777 35 -85.18777 36 -86.6446
		 37 -86.54922 38 -84.86538 39 -105.93177 40 -107.01356 41 -91.40575 42 -93.61737 43 -95.97025
		 44 -99.73728 45 -103.72766000000001 46 -107.83972 47 -111.94085 48 -115.87850000000002
		 49 -119.4961 50 -105.02871 51 -95.00471 52 -89.09569 53 -85.95783 54 -84.88007 55 -85.18777
		 56 -85.18777 57 -85.18777 58 -81.25347 59 -77.53121 60 -74.03934 61 -70.78626 62 -90.0061
		 63 -112.36178 64 -131.3339 65 -144.38553 66 -142.63915 67 -140.76638 68 -138.49762
		 69 -136.04609 70 -133.40125 71 -130.55478 72 -127.50173000000001 73 -124.24182 74 -120.78085
		 75 -117.13195000000002 76 -113.31654 77 -109.36453 78 -105.31378 79 -101.2084 80 -97.09626
		 81 -93.02581 82 -89.04287 83 -85.18777 84 -85.18777;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "E26BA494-4776-57D4-88CC-5F9D45B8117A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 66.17797 2 65.90088 3 65.59171 4 65.25161
		 5 64.88177 6 64.48342 7 64.05782 8 63.606210000000004 9 63.129829999999991 10 66.69397
		 11 66.61467 12 62.97496000000001 13 56.9701 14 58.0478 15 59.08951 16 60.091250000000009
		 17 61.04866 18 61.95699 19 62.81112 20 63.60555 21 64.33452 22 64.9921 23 65.57228
		 24 66.069210000000012 25 66.47738 26 66.79188 27 67.00863 28 67.12461 29 67.13805
		 30 67.04853 31 66.85698 32 66.56566 33 66.17797 34 66.17797 35 66.17797 36 62.470920000000007
		 37 56.331250000000004 38 67.36153 39 64.07235 40 58.97126999999999 41 56.11074 42 56.891650000000006
		 43 57.565370000000009 44 58.350410000000004 45 58.830849999999991 46 58.970250000000007
		 47 58.736659999999993 48 58.104760000000006 49 57.05675 50 64.3754 51 66.97575 52 67.88981
		 53 67.98087 54 67.42211 55 66.17797 56 66.17797 57 66.17797 58 65.59171 59 64.88177
		 60 64.05782 61 63.129829999999991 62 66.69397 63 66.61467 64 62.97496000000001 65 56.9701
		 66 58.0478 67 59.08951 68 60.21344 69 61.28054 70 62.28393 71 63.216150000000006
		 72 64.0692 73 64.83473 74 65.50419 75 66.069210000000012 76 66.52191 77 66.85537
		 78 67.06406 79 67.14421 80 67.09413 81 66.91433 82 66.60743 83 66.17797 84 66.17797;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "C3183522-4B85-4EC4-4F0A-FDA55DD3DB7C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -53.63392 2 -51.63547 3 -49.68925 4 -47.7987
		 5 -45.966580000000008 6 -44.19498 7 -42.48538 8 -40.83868 9 -39.25528 10 -58.475509999999993
		 11 -81.04124 12 -100.31831 13 -113.68272 14 -111.88843 15 -109.96637 16 -107.90813
		 17 -105.70565 18 -103.35161000000001 19 -100.83996 20 -98.16649 21 -95.32953 22 -92.33074
		 23 -89.17587 24 -85.87543 25 -82.44516 26 -78.90614 27 -75.28454 28 -71.61074 29 -67.91809
		 30 -64.24124 31 -60.61431 32 -57.06916 33 -53.63392 34 -53.63392 35 -53.63392 36 -59.46212
		 37 -64.86336 38 -51.1077 39 -64.41553 40 -61.869389999999996 41 -43.25694 42 -45.93159
		 43 -48.753370000000004 44 -53.23824 45 -57.96939 46 -62.85263 47 -67.76454 48 -72.564
		 49 -77.10886 50 -63.60649 51 -55.1744 52 -51.0716 53 -49.90564 54 -50.97253 55 -53.63392
		 56 -53.63392 57 -53.63392 58 -49.68925 59 -45.966580000000008 60 -42.48538 61 -39.25528
		 62 -58.475509999999993 63 -81.04124 64 -100.31831 65 -113.68272 66 -111.88843 67 -109.96637
		 68 -107.64087000000002 69 -105.13161 70 -102.42849 71 -99.52363 72 -96.41252 73 -93.095370000000017
		 74 -89.57846 75 -85.87543 76 -82.00824 77 -78.00736 78 -73.91124 79 -69.76461 80 -65.61601
		 81 -61.51456 82 -57.506819999999991 83 -53.63392 84 -53.63392;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "83C1CF81-4B33-227F-0AA5-6F84A11153D7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -60.71498 2 -61.456570000000006 3 -62.200360000000011
		 4 -62.94628 5 -63.69427000000001 6 -64.44426 7 -65.19616 8 -65.94989 9 -66.70535
		 10 -58.993420000000008 11 -51.52716 12 -44.32196 13 -37.35474 14 -38.46401 15 -39.57859
		 16 -40.698660000000004 17 -41.82441 18 -42.95603 19 -44.09369 20 -45.23755 21 -46.38775
		 22 -47.54444 23 -48.70773 24 -49.87773 25 -51.05452 26 -52.23817 27 -53.428700000000006
		 28 -54.62614 29 -55.830460000000009 30 -57.04161 31 -58.25950000000001 32 -59.484009999999991
		 33 -60.71498 34 -60.71498 35 -60.71498 36 -72.14636 37 -79.89497 38 -52.67616 39 -6.20286
		 40 14.00611 41 14.00864 42 14.00793 43 14.0073 44 14.00656 45 14.00613 46 14.006150000000002
		 47 14.00675 48 14.00812 49 14.0105 50 -7.36453 51 -21.2319 52 -32.40638 53 -42.59035
		 54 -52.071180000000005 55 -60.71498 56 -60.71498 57 -60.71498 58 -62.200360000000011
		 59 -63.69427000000001 60 -65.19616 61 -66.70535 62 -58.993420000000008 63 -51.52716
		 64 -44.32196 65 -37.35474 66 -38.46401 67 -39.57859 68 -40.83906 69 -42.10676 70 -43.38194
		 71 -44.66483 72 -45.95567 73 -47.25465 74 -48.56195 75 -49.87773 76 -51.2021 77 -52.53515
		 78 -53.876930000000009 79 -55.22744 80 -56.58663 81 -57.9544 82 -59.33059 83 -60.71498
		 84 -60.71498;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "0F84F4FA-41C3-9EA8-6788-A19D4AA79E10";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 24.35178 2 24.59489 3 24.83201 4 25.06298
		 5 25.287640000000003 6 25.50586 7 25.71747 8 25.92231 9 26.12024 10 23.76203 11 20.81477
		 12 17.42796 13 13.72576 14 14.339889999999999 15 14.94803 16 15.549800000000001 17 16.1448
		 18 16.73263 19 17.31286 20 17.88504 21 18.44869 22 19.00334 23 19.54847 24 20.08356
		 25 20.60806 26 21.12141 27 21.62303 28 22.11233 29 22.58868 30 23.05145 31 23.5 32 23.93367
		 33 24.35178 34 24.35178 35 24.35178 36 21.31257 37 15.065370000000001 38 24.21801
		 39 -1.3463900000000002 40 -19.34051 41 -19.2788 42 -19.28687 43 -19.29557 44 -19.30995
		 45 -19.326120000000003 46 -19.34433 47 -19.36491 48 -19.3882 49 -19.41462 50 -0.32486
		 51 10.85239 52 17.77463 53 22.04302 54 24.14781 55 24.35178 56 24.35178 57 24.35178
		 58 24.83201 59 25.287640000000003 60 25.71747 61 26.12024 62 23.76203 63 20.81477
		 64 17.42796 65 13.72576 66 14.339889999999999 67 14.94803 68 15.62455 69 16.29245
		 70 16.951130000000003 71 17.59999 72 18.23835 73 18.86555 74 19.48087 75 20.08356
		 76 20.67285 77 21.24794 78 21.808 79 22.35216 80 22.87954 81 23.38924 82 23.8803
		 83 24.35178 84 24.35178;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "0835EB1E-4EC0-FB4D-2355-42A52F218903";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -41.95641 2 -42.39245 3 -42.83225 4 -43.27575
		 5 -43.72292 6 -44.17371 7 -44.628080000000004 8 -45.08595 9 -45.54725 10 -40.95369
		 11 -36.76288 12 -32.96445 13 -29.51093 14 -30.047230000000003 15 -30.59109 16 -31.14281
		 17 -31.70268 18 -32.27098 19 -32.84798 20 -33.43394 21 -34.0291 22 -34.63371 23 -35.24799
		 24 -35.87214 25 -36.50634 26 -37.15078 27 -37.80558 28 -38.47086 29 -39.14671 30 -39.83318
		 31 -40.53031 32 -41.23807 33 -41.95641 34 -41.95641 35 -41.95641 36 -51.57887 37 -59.16734
		 38 -35.73956 39 -10.25397 40 -5.43957 41 -5.29677 42 -5.31622 43 -5.33693 44 -5.37052
		 45 -5.40742 46 -5.448 47 -5.49263 48 -5.54175 49 -5.59581 50 -10.61795 51 -16.09787
		 52 -22.05919 53 -28.5363 54 -35.28817 55 -41.95641 56 -41.95641 57 -41.95641 58 -42.83225
		 59 -43.72292 60 -44.628080000000004 61 -45.54725 62 -40.95369 63 -36.76288 64 -32.96445
		 65 -29.51093 66 -30.047230000000003 67 -30.59109 68 -31.212350000000004 69 -31.843960000000003
		 70 -32.48632 71 -33.13982 72 -33.80482 73 -34.48166 74 -35.17067 75 -35.87214 76 -36.58634
		 77 -37.3135 78 -38.05382 79 -38.80746 80 -39.57451 81 -40.35503 82 -41.14902 83 -41.95641
		 84 -41.95641;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "E2965E97-412D-1D7B-16F8-34A90DBEE9DA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "625FBED1-475F-DC0D-F353-FCA4B175DF49";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "ACD88FCA-4F36-8D1F-8330-C0B8213D8D56";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 44 34 44 35 44 56 44 57 44 84 44;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "9873DCF5-4DF8-F03E-5AED-F28A5D800715";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "63EBF644-4EF0-9762-0390-E6A7F1451147";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "D61DDFE3-42D8-C6B1-2916-3C8AC7A66C7E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "0C2E2AC1-4B05-D8E5-9AFC-E6B243676910";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "41C2C113-458C-60DD-1277-57A34E575826";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "085E1DFD-4ACE-1AAB-BF89-F79A9DB66C24";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "5CC67BE7-480E-D837-783F-2CAD74E63857";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "A8E28DE7-4DC0-122D-AF09-DFAF0446928A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "84AA6098-491F-E089-4582-4BB3F10986BA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 44 34 44 35 44 56 44 57 44 84 44;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "ABB611C3-4C4C-350F-D8F4-DF8124748635";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "45BBE65A-40B0-8A69-C403-A6B949CBBFC6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "D65F6AE0-478A-F92C-8FFC-0E9CC2F29D88";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "A8AA1695-4CBF-E07C-D82B-5BAACBA64311";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "A2977CB9-407E-AC79-492B-F89364332038";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "05BFA8E8-499A-4A7C-1CDF-2598F57501F2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "C0DCDF9A-4F51-E1BE-CA2F-22B575AE1570";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "8DC68A3C-4EBC-3614-DE75-2AA6DB879589";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "A5F6C3E5-4D38-EDBB-0F1D-7BAF1104BEAE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 44 34 44 35 44 56 44 57 44 84 44;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "77F69C54-4EB3-12B1-93AC-2590E503C2AC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "C6795683-4BDB-1E40-BAB5-F78D9DBE52C0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "0386865D-442B-3114-8854-769EF11C5573";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "E827ABBC-4F66-EB4C-38F2-5A8D8FF7F1AA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "4C6C493E-4A72-7A20-2B65-63A5A28C4C1D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "F8542B52-45EF-783B-131C-8CB59EA5770E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "EB6BC476-458C-6025-34F9-7180D4286A5D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "6894B783-4C12-B951-36A5-35BC7732B8B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "26C8BF34-4811-5794-FDA7-52AB8082EC51";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 44 34 44 35 44 56 44 57 44 84 44;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "6E6F258A-49F2-A21F-C470-549CE2B23462";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "EC4BE214-45A1-2F63-4916-F7AE35E691FD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "BE3CEA35-4E36-C4A1-353D-C1B1EC4E939A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "D2EF95CA-4486-9F4B-8AB2-BC8A371598BE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "57F158F3-4975-7016-A005-95B5D9092BF0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "C742F435-4B9F-CBF0-EB52-5CAAB9744E20";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "A0F52344-4E66-93C7-12B9-90A305047D63";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "9A9BC3B4-4A58-E730-9589-9A942E553705";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 84 -ast 1 -aet 84 ";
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
	setAttr -s 3 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 6 ".s";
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
connectAttr "CTRL_Thigh_L_rotateX.o" "FRN.phl[97]";
connectAttr "CTRL_Thigh_L_rotateY.o" "FRN.phl[98]";
connectAttr "CTRL_Thigh_L_rotateZ.o" "FRN.phl[99]";
connectAttr "CTRL_Knee_L_rotateX.o" "FRN.phl[100]";
connectAttr "CTRL_Knee_L_rotateY.o" "FRN.phl[101]";
connectAttr "CTRL_Knee_L_rotateZ.o" "FRN.phl[102]";
connectAttr "CTRL_Foot_L_rotateX.o" "FRN.phl[103]";
connectAttr "CTRL_Foot_L_rotateY.o" "FRN.phl[104]";
connectAttr "CTRL_Foot_L_rotateZ.o" "FRN.phl[105]";
connectAttr "CTRL_Thigh_R_rotateX.o" "FRN.phl[106]";
connectAttr "CTRL_Thigh_R_rotateY.o" "FRN.phl[107]";
connectAttr "CTRL_Thigh_R_rotateZ.o" "FRN.phl[108]";
connectAttr "CTRL_Knee_R_rotateX.o" "FRN.phl[109]";
connectAttr "CTRL_Knee_R_rotateY.o" "FRN.phl[110]";
connectAttr "CTRL_Knee_R_rotateZ.o" "FRN.phl[111]";
connectAttr "CTRL_Foot_R_rotateX.o" "FRN.phl[112]";
connectAttr "CTRL_Foot_R_rotateY.o" "FRN.phl[113]";
connectAttr "CTRL_Foot_R_rotateZ.o" "FRN.phl[114]";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"FRN\" \"\" \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/LuShu.ma\" 1409777230 \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/LuShu.ma\" \"FileRef\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of LuShu.ma

//Maya ASCII 2025 scene
//Name: ChenZhong.ma
//Last modified: Tue, Dec 29, 2026 07:17:11 PM
//Codeset: 936
file -rdi 1 -ns "F" -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ChenZhong.ma";
file -r -ns "F" -dr 1 -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ChenZhong.ma";
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "B07473E4-4CDA-C6B0-2174-DF9AA7E2FC51";
createNode transform -s -n "persp";
	rename -uid "AA1F7471-496A-BC9C-E18C-9387038F09A5";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "3C909788-42AF-71E0-79AF-20B818302ADD";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "35AA0AA8-4AE7-F885-31DF-298FA5C267A7";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "E16C44EA-4638-67E5-9F0A-4081C03C1485";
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
	rename -uid "6ACCD449-4D40-637A-AE0A-D8B5B06521CF";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "31D00C3A-46BA-A582-7A24-91BD3BF7AD64";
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
	rename -uid "CE943F07-46D4-02D6-5AD7-628678923664";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "D2C8CFB1-4A05-4C87-68B4-4E964BC8115E";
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
	rename -uid "DAD26E6F-4118-F1DC-6E52-73A633B7AC81";
	setAttr -s 6 ".lnk";
	setAttr -s 6 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "B17754FA-4D39-1414-3D32-9A8390900F42";
createNode displayLayer -n "defaultLayer";
	rename -uid "C67A8D3E-4191-1296-8416-D08C22C95E78";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "F6CDD981-49BA-2DC9-8717-42B506BB2218";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "FDCA734E-47AF-0EE2-5C02-CE9E75F81B87";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "59CC2281-408E-8784-62D9-969659E1D1DE";
	setAttr -s 120 ".phl";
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
	setAttr ".ed" -type "dataReferenceEdits" 
		"FRN"
		"FRN" 0
		"FRN" 121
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
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope.rotateX" 
		"FRN.placeHolderList[97]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope.rotateY" 
		"FRN.placeHolderList[98]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope.rotateZ" 
		"FRN.placeHolderList[99]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope|F:Space_Knot|F:CTRL_Knot.rotateX" 
		"FRN.placeHolderList[100]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope|F:Space_Knot|F:CTRL_Knot.rotateY" 
		"FRN.placeHolderList[101]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope|F:Space_Knot|F:CTRL_Knot.rotateZ" 
		"FRN.placeHolderList[102]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateX" 
		"FRN.placeHolderList[103]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateY" 
		"FRN.placeHolderList[104]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateZ" 
		"FRN.placeHolderList[105]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateX" 
		"FRN.placeHolderList[106]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateY" 
		"FRN.placeHolderList[107]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateZ" 
		"FRN.placeHolderList[108]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateX" 
		"FRN.placeHolderList[109]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateY" 
		"FRN.placeHolderList[110]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateZ" 
		"FRN.placeHolderList[111]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateX" 
		"FRN.placeHolderList[112]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateY" 
		"FRN.placeHolderList[113]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateZ" 
		"FRN.placeHolderList[114]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateX" 
		"FRN.placeHolderList[115]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateY" 
		"FRN.placeHolderList[116]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateZ" 
		"FRN.placeHolderList[117]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateX" 
		"FRN.placeHolderList[118]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateY" 
		"FRN.placeHolderList[119]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateZ" 
		"FRN.placeHolderList[120]" "";
lockNode -l 1 ;
createNode animCurveTA -n "CTRL_Hip_rotateX";
	rename -uid "9F03AB92-4C86-B91C-82E1-CAAF26352D69";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "12A4CDF6-4110-C772-24DA-9AB0CFC91158";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -23 2 -22.1225 3 -21.245 4 -20.3675 5 -19.49
		 6 -18.6125 7 -18.5 8 -18.3875 9 -18.275 10 -18.1625 11 -18.05 12 -17.9375 13 -17.825
		 14 -17.7125 15 -17.6 16 -17.4875 17 -17.375 18 -17.2625 19 -17.17813 20 -17.09375
		 21 -17.00937 22 -16.925 23 -16.84062 24 -16.75625 25 -16.67188 26 -16.5875 27 -16.50312
		 28 -16.41875 29 -16.33438 30 -16.25 31 -16.25 32 -16.25 33 -16.25 34 -16.25 35 -16.25
		 36 -16.25 37 -16.25;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "9F037458-4007-7074-FAFC-F583BC19C169";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "E72B605A-4992-1660-F8CF-52BB3A2C0949";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 8 2 8.65 3 9.3 4 9.95 5 10.600000000000001
		 6 11.25 7 11.33333 8 11.41667 9 11.5 10 11.583330000000002 11 11.66667 12 11.75 13 11.83333
		 14 11.91667 15 12.000000000000002 16 12.08333 17 12.16667 18 12.25 19 12.3125 20 12.375
		 21 12.4375 22 12.5 23 12.562500000000002 24 12.625 25 12.6875 26 12.75 27 12.8125
		 28 12.875 29 12.9375 30 13 31 13 32 13 33 13 34 13 35 13 36 13 37 13;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "3099C180-4E61-2C73-3CCA-0C936562E246";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -4 2 -2.9275 3 -1.855 4 -0.78250000000000008
		 5 0.29 6 1.3625 7 1.5000000000000002 8 1.6375 9 1.775 10 1.9125000000000003 11 2.05
		 12 2.1875 13 2.325 14 2.4625 15 2.6 16 2.7375 17 2.875 18 3.0125 19 3.11562 20 3.21875
		 21 3.32187 22 3.4250000000000003 23 3.52812 24 3.63125 25 3.73438 26 3.8375 27 3.9406300000000005
		 28 4.04375 29 4.14688 30 4.25 31 4.25 32 4.25 33 4.25 34 4.25 35 4.25 36 4.25 37 4.25;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "94AF74A4-4959-48FF-28B8-57BE6126B866";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "E86875FF-4C6C-2D28-1C00-E3B311A35B1A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -8.96357 2 -9.55035 3 -10.12953 4 -10.70309
		 5 -11.27292 6 -11.84078 7 -11.91353 8 -11.98628 9 -12.059030000000002 10 -12.13178
		 11 -12.20454 12 -12.27732 13 -12.35011 14 -12.42293 15 -12.49576 16 -12.56862 17 -12.64151
		 18 -12.71443 19 -13.68581 20 -14.65721 21 -15.628640000000003 22 -16.60009 23 -17.57156
		 24 -18.54307 25 -19.514600000000005 26 -20.48616 27 -21.45775 28 -22.42937 29 -23.40103
		 30 -24.37272 31 -24.37272 32 -24.37272 33 -24.37272 34 -24.37272 35 -24.37272 36 -24.37272
		 37 -24.37272;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "9AA1C3A4-4C29-AB97-B06D-3CBBC079EED8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 26.71625 2 24.976550000000003 3 23.23988
		 4 21.50682 5 19.77791 6 18.05373 7 17.83305 8 17.61246 9 17.39196 10 17.17155 11 16.95123
		 12 16.73101 13 16.51088 14 16.29084 15 16.0709 16 15.851059999999999 17 15.63131
		 18 15.411670000000003 19 15.247 20 15.0824 21 14.91784 22 14.753350000000001 23 14.58892
		 24 14.42454 25 14.26023 26 14.09598 27 13.93179 28 13.76766 29 13.60359 30 13.43958
		 31 13.43958 32 13.43958 33 13.43958 34 13.43958 35 13.43958 36 13.43958 37 13.43958;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "91C2EF10-4E64-641E-2740-13931F628DD3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -4.05618 2 -4.06355 3 -4.032420000000001
		 4 -3.9638300000000006 5 -3.8586299999999993 6 -3.71749 7 -3.69682 8 -3.67557 9 -3.65375
		 10 -3.6313500000000003 11 -3.6083599999999993 12 -3.5848 13 -3.56067 14 -3.53595
		 15 -3.51067 16 -3.48481 17 -3.45837 18 -3.43136 19 -3.4107300000000005 20 -3.38977
		 21 -3.3685 22 -3.3469 23 -3.32498 24 -3.30274 25 -3.28018 26 -3.2573000000000003
		 27 -3.23409 28 -3.21057 29 -3.18673 30 -3.16256 31 -3.16256 32 -3.16256 33 -3.16256
		 34 -3.16256 35 -3.16256 36 -3.16256 37 -3.16256;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "340E1B65-4111-A7A7-70F8-319C4D9CF832";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "D02E6008-4872-A48D-C7CA-A3B4DEAE8F23";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -17.95556 2 -19.85211 3 -21.74867 4 -23.64522
		 5 -25.54178 6 -27.43833 7 -27.68148 8 -27.92463 9 -28.16778 10 -28.41093 11 -28.65407
		 12 -28.89722 13 -29.14037 14 -29.38352 15 -29.62667 16 -29.86981 17 -30.11296 18 -30.35611
		 19 -30.53847 20 -30.72083 21 -30.90319 22 -31.08556 23 -31.26792 24 -31.45028 25 -31.63264
		 26 -31.815 27 -31.99736 28 -32.17972 29 -32.36208 30 -32.54444 31 -32.54444 32 -32.54444
		 33 -32.54444 34 -32.54444 35 -32.54444 36 -32.54444 37 -32.54444;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "76FFC737-4A22-0FB0-6297-A4898ED6E3C1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 0 2 -0.91 3 -1.82 4 -2.73 5 -3.64 6 -4.55
		 7 -4.66667 8 -4.78333 9 -4.9 10 -5.01667 11 -5.13333 12 -5.25 13 -5.36667 14 -5.48333
		 15 -5.6 16 -5.71667 17 -5.83333 18 -5.95 19 -6.0375 20 -6.125 21 -6.2125 22 -6.3
		 23 -6.3875 24 -6.475 25 -6.5625 26 -6.65 27 -6.7375 28 -6.825 29 -6.9125 30 -7 31 -7
		 32 -7 33 -7 34 -7 35 -7 36 -7 37 -7;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "F1033A37-4980-1447-0BA7-C48BC6FE4A72";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -48.4629 2 -51.15202 3 -53.82847 4 -56.49953
		 5 -59.17061 6 -61.84561 7 -62.18898 8 -62.53248 9 -62.87608 10 -63.219809999999995
		 11 -63.56365000000001 12 -63.90763 13 -64.25173 14 -64.59596 15 -64.94032 16 -65.28481
		 17 -65.62943 18 -65.97419 19 -66.23285 20 -66.49159 21 -66.7504 22 -67.00928 23 -67.26824
		 24 -67.52728 25 -67.78639 26 -68.04557 27 -68.30483000000001 28 -68.56416 29 -68.82357
		 30 -69.08304 31 -69.08304 32 -69.08304 33 -69.08304 34 -69.08304 35 -69.08304 36 -69.08304
		 37 -69.08304;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "C9C19C24-451B-2BCF-3575-3AA33C7C0A16";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 17.20804 2 16.59471 3 16.04935 4 15.57221
		 5 15.1642 6 14.82678 7 14.788719999999998 8 14.751859999999999 9 14.7162 10 14.68174
		 11 14.648499999999999 12 14.61647 13 14.58566 14 14.556070000000002 15 14.527709999999999
		 16 14.500589999999999 17 14.47472 18 14.45008 19 14.432429999999998 20 14.41549 21 14.39925
		 22 14.38373 23 14.36891 24 14.354820000000002 25 14.34145 26 14.328789999999998 27 14.316860000000002
		 28 14.30566 29 14.29519 30 14.285440000000001 31 14.285440000000001 32 14.285440000000001
		 33 14.285440000000001 34 14.285440000000001 35 14.285440000000001 36 14.285440000000001
		 37 14.285440000000001;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "1A2793C9-4C30-8FA2-5DDF-4CAEEE7E91D7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 18.91338 2 20.2036 3 21.46921 4 22.71518
		 5 23.94539 6 25.16286 7 25.31815 8 25.47328 9 25.62825 10 25.78306 11 25.937720000000002
		 12 26.09223 13 26.246600000000004 14 26.40082 15 26.55491 16 26.70886 17 26.86268
		 18 27.01637 19 27.13156 20 27.24668 21 27.36173 22 27.47671 23 27.59163 24 27.70649
		 25 27.82128 26 27.93601 27 28.05068 28 28.16529 29 28.27985 30 28.39434 31 28.39434
		 32 28.39434 33 28.39434 34 28.39434 35 28.39434 36 28.39434 37 28.39434;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "7C486A39-435F-8E14-8095-729CCC0E2BAB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 64.18788 2 66.81441 3 69.21824 4 71.41676
		 5 73.42218 6 75.24251000000001 7 75.46277 8 75.68006 9 75.8944 10 76.10579 11 76.31423
		 12 76.51973 13 76.72228 14 76.92188 15 77.11854 16 77.31226 17 77.50302 18 77.69084
		 19 77.82976 20 77.96702 21 78.10262 22 78.23655 23 78.3688 24 78.49939 25 78.6283
		 26 78.75553 27 78.88107 28 79.00493 29 79.1271 30 79.24758 31 79.24758 32 79.24758
		 33 79.24758 34 79.24758 35 79.24758 36 79.24758 37 79.24758;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "6A8191A7-4F04-5080-94B5-08941A385899";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 12.8407 2 14.52849 3 16.21583 4 17.90115
		 5 19.5832 6 21.260870000000004 7 21.47558 8 21.69021 9 21.90474 10 22.11917 11 22.33351
		 12 22.54775 13 22.76189 14 22.97592 15 23.18985 16 23.40367 17 23.61739 18 23.83098
		 19 23.99111 20 24.15117 21 24.31116 22 24.47109 23 24.63095 24 24.79074 25 24.95045
		 26 25.1101 27 25.26968 28 25.429180000000002 29 25.58861 30 25.74797 31 25.74797
		 32 25.74797 33 25.74797 34 25.74797 35 25.74797 36 25.74797 37 25.74797;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "CC0441D1-4525-D0A8-FA52-49A411BE3898";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -15.906380000000002 2 -17.17772 3 -18.38064
		 4 -19.52963 5 -20.63777 6 -21.71732 7 -21.85427 8 -21.990970000000004 9 -22.12745
		 10 -22.26373 11 -22.39983 12 -22.53578 13 -22.67161 14 -22.80734 15 -22.943 16 -23.07861
		 17 -23.2142 18 -23.3498 19 -23.45151 20 -23.55325 21 -23.65503 22 -23.75686 23 -23.85875
		 24 -23.96071 25 -24.06276 26 -24.1649 27 -24.26715 28 -24.36952 29 -24.47201 30 -24.57465
		 31 -24.57465 32 -24.57465 33 -24.57465 34 -24.57465 35 -24.57465 36 -24.57465 37 -24.57465;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "F07429EE-4D7F-ACC1-313A-FA9A5775EF4D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -13.09039 2 -13.47261 3 -13.71074 4 -13.81151
		 5 -13.77954 6 -13.617890000000001 7 -13.58789 8 -13.5558 9 -13.52161 10 -13.48533
		 11 -13.44696 12 -13.406510000000003 13 -13.36397 14 -13.31934 15 -13.27263 16 -13.22384
		 17 -13.172960000000002 18 -13.12001 19 -13.07893 20 -13.03667 21 -12.99325 22 -12.948660000000002
		 23 -12.9029 24 -12.85597 25 -12.80787 26 -12.75861 27 -12.70817 28 -12.65656 29 -12.60378
		 30 -12.54983 31 -12.54983 32 -12.54983 33 -12.54983 34 -12.54983 35 -12.54983 36 -12.54983
		 37 -12.54983;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "09562EF7-4E00-766B-FF2F-E6AF5F968EF0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 17.79837 2 18.50707 3 19.23519 4 19.98439
		 5 20.75635 6 21.55277 7 21.65674 8 21.76114 9 21.865980000000004 10 21.97126 11 22.077
		 12 22.18318 13 22.28982 14 22.39692 15 22.50448 16 22.61251 17 22.72101 18 22.82998
		 19 22.91203 20 22.99435 21 23.07695 22 23.15982 23 23.24296 24 23.32639 25 23.4101
		 26 23.49409 27 23.578370000000003 28 23.66294 29 23.747790000000002 30 23.83293 31 23.83293
		 32 23.83293 33 23.83293 34 23.83293 35 23.83293 36 23.83293 37 23.83293;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "06D5F1C1-4158-A51F-D2CA-01AF88FEF97E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -2.32732 2 -2.0506 3 -1.80026 4 -1.57429
		 5 -1.37102 6 -1.18895 7 -1.16707 8 -1.14552 9 -1.12428 10 -1.10337 11 -1.08277 12 -1.06248
		 13 -1.0425 14 -1.02282 15 -1.00345 16 -0.98438 17 -0.96560999999999986 18 -0.94713
		 19 -0.93345999999999985 20 -0.91996000000000011 21 -0.90662 22 -0.89344 23 -0.88042
		 24 -0.86755 25 -0.85485 26 -0.8423 27 -0.8299 28 -0.81765 29 -0.80556 30 -0.79361
		 31 -0.79361 32 -0.79361 33 -0.79361 34 -0.79361 35 -0.79361 36 -0.79361 37 -0.79361;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "4B965024-4CA9-AA92-1C27-A8B24F3D3FE3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -42.08472 2 -40.53113 3 -39.07671 4 -37.7577
		 5 -36.60554 6 -35.64705 7 -35.53938 8 -35.43532 9 -35.3349 10 -35.23818 11 -35.14518
		 12 -35.05596 13 -34.97055 14 -34.889 15 -34.81133 16 -34.7376 17 -34.66783 18 -34.60207
		 19 -36.18674 20 -37.89388 21 -39.74181 22 -41.75297 23 -43.95508 24 -46.38291 25 -49.08083
		 26 -52.10693 27 -55.53997 28 -59.49233 29 -64.13751 30 -69.78123 31 -69.78123 32 -69.78123
		 33 -69.78123 34 -69.78123 35 -69.78123 36 -69.78123 37 -69.78123;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "7C10577F-44AC-94BE-677C-B281E277DE67";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -2.5017 2 -2.57361 3 -2.78413 4 -3.17517
		 5 -3.78419 6 -4.64347 7 -4.7732 8 -4.90755 9 -5.04657 10 -5.1903300000000012 11 -5.33886
		 12 -5.49222 13 -5.65047 14 -5.81364 15 -5.9818 16 -6.15498 17 -6.33324 18 -6.51663
		 19 -8.56516 20 -10.67431 21 -12.83812 22 -15.04945 23 -17.29981 24 -19.578980000000005
		 25 -21.87454 26 -24.17102 27 -26.448490000000003 28 -28.680140000000005 29 -30.82739
		 30 -32.82874 31 -32.82874 32 -32.82874 33 -32.82874 34 -32.82874 35 -32.82874 36 -32.82874
		 37 -32.82874;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "DE20C84B-4BB1-31DE-3E78-C0B9FB2E9083";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -12.79557 2 -14.586030000000001 3 -16.036880000000004
		 4 -17.18085 5 -18.05583 6 -18.70233 7 -18.77079 8 -18.83625 9 -18.898790000000005
		 10 -18.9585 11 -19.01545 12 -19.06974 13 -19.12143 14 -19.17061 15 -19.21736 16 -19.26175
		 17 -19.30386 18 -19.34377 19 -18.48298 20 -17.45968 21 -16.25386 22 -14.841980000000001
		 23 -13.19571 24 -11.28029 25 -9.05191 26 -6.45372 27 -3.40902 28 0.19137 29 4.51578
		 30 9.86029 31 9.86029 32 9.86029 33 9.86029 34 9.86029 35 9.86029 36 9.86029 37 9.86029;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "3301B398-4971-FDF9-2139-5BAE988FEAB1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -61.588200000000008 2 -59.92283 3 -57.71554
		 4 -55.02122 5 -51.90795 6 -48.45145 7 -47.98741 8 -47.51912 9 -47.046740000000007
		 10 -46.5704 11 -46.09024 12 -45.60641 13 -45.11903 14 -44.62823 15 -44.13413 16 -43.63685
		 17 -43.13649 18 -42.63316 19 -41.95749 20 -41.0627 21 -39.92992 22 -38.53776 23 -36.86092
		 24 -34.86829 25 -32.51988 26 -29.761860000000002 27 -26.51781 28 -22.67186 29 -18.03196
		 30 -12.23315 31 -12.23315 32 -12.23315 33 -12.23315 34 -12.23315 35 -12.23315 36 -12.23315
		 37 -12.23315;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "E74640E5-4249-6B77-9025-A3ACE2A28DC6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -36.1278 2 -37.06022 3 -37.62579 4 -37.78693
		 5 -37.50997 6 -36.76658 7 -36.63632 8 -36.49798 9 -36.35151 10 -36.19689 11 -36.03406
		 12 -35.863 13 -35.68367 14 -35.49604 15 -35.30007 16 -35.09574 17 -34.88301 18 -34.66184
		 19 -33.20407 20 -31.63353 21 -29.944020000000002 22 -28.12766 23 -26.17425 24 -24.07015
		 25 -21.79667 26 -19.32741 27 -16.62352 28 -13.62462 29 -10.22892 30 -6.24074 31 -6.24074
		 32 -6.24074 33 -6.24074 34 -6.24074 35 -6.24074 36 -6.24074 37 -6.24074;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "613D3AB0-4C0C-5733-7F09-C7B6DC6A3328";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 15.005020000000002 2 12.54778 3 9.93645
		 4 7.226160000000001 5 4.48954 6 1.8128 7 1.47874 8 1.14741 9 0.81901 10 0.49374 11 0.17181
		 12 -0.14658 13 -0.46123 14 -0.77194 15 -1.07851 16 -1.38074 17 -1.67844 18 -1.9714000000000003
		 19 -0.84317 20 0.22816 21 1.24193 22 2.19851 23 3.09935 24 3.94697 25 4.74514 26 5.49915
		 27 6.21636 28 6.90748 29 7.58943 30 8.29327 31 8.29327 32 8.29327 33 8.29327 34 8.29327
		 35 8.29327 36 8.29327 37 8.29327;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "DB659414-454E-65C8-172F-959A70F6C7DE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "3167883C-467C-B5B7-419A-61BE7CA34471";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "DC3CEBFB-4887-0993-14A0-E5A00B1C4700";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 37 -44;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "B0F35E5C-4446-9972-CE10-5FB0CC47E03E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "F2606570-4D6D-42F6-2CC8-F3BBDD734DBB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "AE7F61C0-478F-C5C3-D00B-59BB4F9CDA2C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "E18AA60E-44FA-033A-6DD7-AB8DB3A7C85E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "5F9C7D7A-4A6D-7E25-4ADE-6AB9D3D1DC06";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "EECB3750-4618-00B9-F3D2-9C92DAD07934";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "F81506BB-496C-585F-12DD-39B9DCAAEB2B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "77507D8C-4407-4702-8455-B59302EE5761";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "7F097BF6-42F6-D02C-BBA8-BDB1E4884B01";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 37 -44;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "AC381CC1-445B-2CD2-371D-2D9F775B561B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "66100327-4670-5FC5-BDF0-569C8AE8EA93";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "5F2EFA71-4697-189C-74F8-F8AC23522ED0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "45FA7561-4E1F-2D4A-A453-55A32821A49D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "85EE1F3A-411C-9A92-7659-0F8CD7177A3E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "95CFE128-475F-9A09-D985-1A9C801428BA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "8007771E-4DCA-FAD8-3EAF-2484C003C8CF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "5CE7CA3D-4F79-33B9-AB0C-648C49B0D69E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "3757AC86-41FA-7E89-B8AF-6BBC8B05FB06";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 37 -44;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "F9B20FF4-4018-6C56-B9E3-D18077B1E566";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "919B7CA2-47E0-E4FB-9A63-9D902EBD743F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "114A4D49-4392-E121-4FBC-3BBC369F2123";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "479CED29-4692-88AA-B094-189416FE083B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "A5DCBBD5-41A8-65ED-C32D-D599D63FF9CA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "AA117DEB-47F6-9316-8ACA-46BE7A1245C7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "C84A446B-45EB-0D8E-F36B-11BEA11A144D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "AC1482C4-43A4-1669-7BEC-C3BC8C7DC3C0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "DA6F5DF6-46E8-6408-0F5D-3BBF96D8029A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 37 -44;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "9DAFA2BA-424C-FA6A-1FFB-AB834A45D564";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "B402DF11-4A8D-C941-CACD-52B687879AF3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "1F0BEF9B-4CD0-245E-5A6E-149F6CEFAEE1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "E92905E7-48B6-5A12-FC40-4E92D18725B1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "28B4D1AD-4133-BC46-AE2E-F381AF797D9E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "19E7C629-4B38-19D1-5970-D1A62E36D37D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "00B43314-422A-A2BE-5281-1CA2F81ECF26";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -10.04422 2 -13.26142 3 -16.16731 4 -18.82873
		 5 -21.29062 6 -23.58506 7 -23.8684 8 -24.14944 9 -24.42822 10 -24.70476 11 -24.97912
		 12 -25.25133 13 -25.52143 14 -25.78946 15 -26.05544 16 -26.31941 17 -26.58141 18 -26.84147
		 19 -27.03526 20 -27.227980000000002 21 -27.41966 22 -27.61029 23 -27.79991 24 -27.9885
		 25 -28.1761 26 -28.36271 27 -28.54833 28 -28.732990000000004 29 -28.91669 30 -29.099450000000004
		 31 -29.099450000000004 32 -29.099450000000004 33 -29.099450000000004 34 -29.099450000000004
		 35 -29.099450000000004 36 -29.099450000000004 37 -29.099450000000004;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "375B72E2-447B-37BB-E7F8-9282C41E4087";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 24.75223 2 24.205900000000003 3 23.56904
		 4 22.86081 5 22.09408 6 21.27796 7 21.17012 8 21.0616 9 20.9524 10 20.84254 11 20.73202
		 12 20.62086 13 20.50906 14 20.39664 15 20.28361 16 20.16997 17 20.05574 18 19.94091
		 19 19.85442 20 19.7676 21 19.68046 22 19.593 23 19.50523 24 19.41715 25 19.32877
		 26 19.24008 27 19.15108 28 19.0618 29 18.97221 30 18.88233 31 18.88233 32 18.88233
		 33 18.88233 34 18.88233 35 18.88233 36 18.88233 37 18.88233;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "83E53D8A-40FA-69C3-A99A-27A77A87D14F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -10.01961 2 -11.42672 3 -12.74447 4 -13.99284
		 5 -15.185849999999999 6 -16.334020000000002 7 -16.47843 8 -16.62225 9 -16.7655 10 -16.90821
		 11 -17.05037 12 -17.19201 13 -17.33314 14 -17.47377 15 -17.61392 16 -17.7536 17 -17.89282
		 18 -18.03159 19 -18.13539 20 -18.23895 21 -18.34228 22 -18.44537 23 -18.54825 24 -18.65091
		 25 -18.75335 26 -18.85558 27 -18.95761 28 -19.05944 29 -19.16108 30 -19.26252 31 -19.26252
		 32 -19.26252 33 -19.26252 34 -19.26252 35 -19.26252 36 -19.26252 37 -19.26252;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "303FC6DA-4142-ADCD-876C-3CBBF33E6D33";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 49.07591 2 54.19447 3 58.83402000000001
		 4 63.112210000000005 5 67.10866 6 70.88062 7 71.35031 8 71.8171 9 72.28108 10 72.74232
		 11 73.20089 12 73.65686 13 74.11029 14 74.56126 15 75.00982 16 75.45605 17 75.899990000000017
		 18 76.3417 19 76.67157 20 77.00024 21 77.32774 22 77.65409 23 77.97931 24 78.30343
		 25 78.62647 26 78.94845 27 79.26939 28 79.5893 29 79.90822 30 80.22616 31 80.22616
		 32 80.22616 33 80.22616 34 80.22616 35 80.22616 36 80.22616 37 80.22616;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "04F61743-4BA8-7ED9-D6EA-E6ADE1AE6906";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -4.5341 2 -6.17033 3 -7.80565 4 -9.43275
		 5 -11.04633 6 -12.64216 7 -12.84528 8 -13.04805 9 -13.25044 10 -13.45246 11 -13.65411
		 12 -13.855360000000001 13 -14.05623 14 -14.25669 15 -14.45675 16 -14.656390000000002
		 17 -14.855609999999999 18 -15.0544 19 -15.20321 20 -15.35177 21 -15.50008 22 -15.648139999999998
		 23 -15.79594 24 -15.94348 25 -16.09076 26 -16.23778 27 -16.38453 28 -16.53101 29 -16.67721
		 30 -16.82314 31 -16.82314 32 -16.82314 33 -16.82314 34 -16.82314 35 -16.82314 36 -16.82314
		 37 -16.82314;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "939F1643-4A2D-D57B-7CBF-2AA3ED2855F3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 7.4524999999999988 2 9.18787 3 10.661380000000001
		 4 11.92268 5 13.005090000000001 6 13.93208 7 14.04061 8 14.146910000000002 9 14.25099
		 10 14.35289 11 14.45264 12 14.55026 13 14.645769999999999 14 14.7392 15 14.83058
		 16 14.919910000000002 17 15.007240000000001 18 15.09256 19 15.15526 20 15.216859999999999
		 21 15.27736 22 15.33678 23 15.395110000000003 24 15.45237 25 15.50857 26 15.56371
		 27 15.617790000000001 28 15.67083 29 15.722840000000001 30 15.7738 31 15.7738 32 15.7738
		 33 15.7738 34 15.7738 35 15.7738 36 15.7738 37 15.7738;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "A0A18A95-4974-E556-29F2-858C38058E7A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -47.09349 2 -49.62808 3 -51.91674 4 -54.01472
		 5 -55.95838 6 -57.772940000000006 7 -58.51269 8 -59.281899999999993 9 -60.080300000000008
		 10 -60.90751 11 -61.76308 12 -62.646470000000008 13 -63.557030000000005 14 -64.49402
		 15 -65.45659 16 -66.44374 17 -67.45438 18 -68.4873 19 -68.61252 20 -68.73681 21 -68.8602
		 22 -68.98269 23 -69.10429 24 -69.22501 25 -69.34486 26 -69.46383 27 -69.58195 28 -69.69922
		 29 -69.81564 30 -69.93122000000001 31 -69.93122000000001 32 -69.93122000000001 33 -69.93122000000001
		 34 -69.93122000000001 35 -69.93122000000001 36 -69.93122000000001 37 -69.93122000000001;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "8D612014-4BBF-5B35-C797-5686B020303C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -20.81989 2 -20.00671 3 -19.24366 4 -18.51622
		 5 -17.81428 6 -17.13019 7 -18.05197 8 -18.946100000000005 9 -19.81166 10 -20.64771
		 11 -21.4533 12 -22.22751 13 -22.96944 14 -23.67818 15 -24.35288 16 -24.99269 17 -25.59681
		 18 -26.16448 19 -26.0494 20 -25.934600000000003 21 -25.82009 22 -25.70586 23 -25.59191
		 24 -25.47823 25 -25.36481 26 -25.25165 27 -25.13874 28 -25.02608 29 -24.91366 30 -24.80148
		 31 -24.80148 32 -24.80148 33 -24.80148 34 -24.80148 35 -24.80148 36 -24.80148 37 -24.80148;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "2812C0EB-45A0-205F-2815-DB9FB15AE4A1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 22.59775 2 22.51609 3 22.40731 4 22.2772
		 5 22.12968 6 21.96761 7 23.65536 8 25.36876 9 27.1081 10 28.87358 11 30.665310000000005
		 12 32.483260000000008 13 34.32732 14 36.19724 15 38.09264 16 40.01304 17 41.95781
		 18 43.92617 19 43.92088 20 43.91526 21 43.909330000000004 22 43.903090000000006 23 43.89654
		 24 43.88969 25 43.88254 26 43.87510000000001 27 43.86737 28 43.85935 29 43.851060000000004
		 30 43.84249 31 43.84249 32 43.84249 33 43.84249 34 43.84249 35 43.84249 36 43.84249
		 37 43.84249;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "EDB4AF96-4DE1-2476-F07B-93AD9CB955E2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -35.82849 2 -29.840040000000002 3 -25.491350000000004
		 4 -22.22595 5 -19.70857 6 -17.73812 7 -17.51832 8 -17.30533 9 -17.099 10 -16.89917
		 11 -16.70571 12 -16.51851 13 -16.33743 14 -16.16239 15 -15.9933 16 -15.830050000000002
		 17 -15.6726 18 -15.520850000000001 19 -15.410760000000002 20 -15.303830000000001
		 21 -15.200039999999998 22 -15.09938 23 -15.00182 24 -14.90736 25 -14.815979999999998
		 26 -14.727670000000002 27 -14.64243 28 -14.560240000000002 29 -14.48111 30 -14.40504
		 31 -14.40504 32 -14.40504 33 -14.40504 34 -14.40504 35 -14.40504 36 -14.40504 37 -14.40504;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "C60B420E-4435-173F-668A-CA8C23D799F5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 56.62718 2 50.86941 3 44.96119 4 39.0713
		 5 33.32734 6 27.83406 7 27.15259 8 26.47686 9 25.80703 10 25.143260000000005 11 24.48569
		 12 23.83447 13 23.18974 14 22.55162 15 21.92026 16 21.29578 17 20.67828 18 20.06789
		 19 19.61483 20 19.16587 21 18.72104 22 18.2804 23 17.84399 24 17.41182 25 16.98395
		 26 16.5604 27 16.14121 28 15.726410000000001 29 15.31601 30 14.91006 31 14.91006
		 32 14.91006 33 14.91006 34 14.91006 35 14.91006 36 14.91006 37 14.91006;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "6315AF48-4093-D64D-5AFA-12BF2889CB12";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 4.58401 2 9.25104 3 12.20621 4 14.007590000000002
		 5 15.008150000000002 6 15.44542 7 15.470140000000002 8 15.488830000000002 9 15.50179
		 10 15.50932 11 15.51171 12 15.50926 13 15.502240000000002 14 15.49093 15 15.475589999999999
		 16 15.456500000000002 17 15.433910000000001 18 15.40808 19 15.38673 20 15.36381 21 15.33942
		 22 15.31367 23 15.28664 24 15.25846 25 15.229200000000002 26 15.198980000000002 27 15.1679
		 28 15.13604 29 15.10352 30 15.07041 31 15.07041 32 15.07041 33 15.07041 34 15.07041
		 35 15.07041 36 15.07041 37 15.07041;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "4926D850-446F-2656-DAFE-FE964901AEE2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -62.119910000000004 2 -64.38317 3 -65.70034
		 4 -65.99456 5 -65.187 6 -63.22050999999999 7 -62.88364 8 -62.52767 9 -62.152720000000009
		 10 -61.75895 11 -61.34654 12 -60.915699999999994 13 -60.466670000000008 14 -59.99973
		 15 -59.51521 16 -59.013430000000007 17 -58.4948 18 -57.959729999999993 19 -57.5479
		 20 -57.12729 21 -56.69809 22 -56.26055 23 -55.8149 24 -55.36138 25 -54.900250000000007
		 26 -54.43177 27 -53.95622 28 -53.473890000000004 29 -52.985060000000004 30 -52.49003
		 31 -52.49003 32 -52.49003 33 -52.49003 34 -52.49003 35 -52.49003 36 -52.49003 37 -52.49003;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "81FFBD17-488D-28AC-B8D4-A3BCF6D48599";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 32.39642 2 35.72943 3 38.90124 4 41.84121
		 5 44.46067 6 46.65221 7 46.89602 8 47.13051 9 47.35538 10 47.57038 11 47.7752 12 47.96958
		 13 48.15323 14 48.32587 15 48.48723 16 48.637040000000006 17 48.77502 18 48.9009
		 19 48.98721 20 49.06647000000001 21 49.13856 22 49.20338 23 49.26083 24 49.31081
		 25 49.35322 26 49.38797 27 49.41496 28 49.434120000000007 29 49.44536 30 49.4486
		 31 49.4486 32 49.4486 33 49.4486 34 49.4486 35 49.4486 36 49.4486 37 49.4486;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "152DC067-43FD-2EFB-8645-5592F4EE0CB7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -19.51504 2 -17.74902 3 -15.53624 4 -12.79992
		 5 -9.46281 6 -5.47024 7 -4.91017 8 -4.33934 9 -3.7578800000000006 10 -3.16595 11 -2.56374
		 12 -1.9514600000000002 13 -1.32938 14 -0.69779 15 -0.057009999999999991 16 0.5926
		 17 1.25064 18 1.91668 19 2.42117 20 2.92969 21 3.44201 22 3.9579000000000004 23 4.47711
		 24 4.99939 25 5.52448 26 6.05209 27 6.58195 28 7.11376 29 7.6472099999999994 30 8.18201
		 31 8.18201 32 8.18201 33 8.18201 34 8.18201 35 8.18201 36 8.18201 37 8.18201;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "C20E252C-4965-3AE5-41D2-D08D0C36A950";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "334E397D-4D5D-8FC7-DE15-59BDD1A092BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "B819AA64-4A40-9AC5-09BF-498C2A6C4C1B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 37 44;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "83AA890B-44E0-7285-B06B-B18B4F2D4531";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "75B80CC3-4694-33FA-B634-E38F629394B7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "55DB5946-4EBF-55EB-7D4D-0AAB5CA29B7D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "A8AB0A89-4D82-48D0-517E-60B17DE8D958";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "C4317629-42C5-885F-9280-5B92A95CEDA4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "217F8E21-4627-FD31-C032-868FAEC43535";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "AAB15883-432E-02A7-8315-F988436B60CB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "C5A08502-4FA7-47B1-B0B8-9BAB2199E456";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "0A670633-482A-9953-E5C3-01A0A5EC0359";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 37 44;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "7BA0AB5B-4BBF-A582-1BCD-9FB03CE4EF1C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "AF763125-4CD1-7C42-0D4D-4EAE5CCF7827";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "2C1842E7-4374-FA67-C045-1B9C543283AE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "0023B2C8-4F94-03E5-3D0C-A6B2B864A587";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "DC8A1BA8-4057-00E1-534D-0D83488FD3C2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "D3EC9428-4010-17A8-2F0F-2C97E69CFD3C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "B61F0FC6-4BC8-1B5E-A336-30A26FB66660";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "FC58FBC2-46EB-6276-95EF-6A8949538391";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "5E1551ED-4B7B-346A-5FDC-F09BA4CA1A47";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 37 44;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "0489AF60-4AFD-D8E5-6303-EE9CAC7CE2EA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "67417D4B-44F9-F54F-ECE3-FF83F1C5C6C8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "220DB312-4C46-4496-CF17-4F8286E9FB05";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "A85F8494-44F6-3368-F769-319F8289643B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "8D6872A0-45FB-78A6-9601-549DB785F52C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "324D0EC2-478A-08FA-B59A-869CF300D378";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "1B10BCF4-4391-735A-C0FD-279F4964251B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "3EB67912-4C34-0B6E-E15B-F2B191A18111";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "EE753E88-4DBD-07AA-0D92-A4B5E641A7B4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 37 44;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "CA50393C-4F1C-E38D-75E9-92AF7CA98E85";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "84EC015E-4A8C-C557-4E05-9F8DD84F385D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "886F62A0-49FF-EAF7-187E-CFB92DFCC804";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "DF255DD2-411F-FC83-D0E1-61B9F2FD026A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "412D961C-4322-3E71-8E7D-F0B7DA8ADCD8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "E757375D-4DEC-9A42-C02D-83BE439BCB82";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Knot_rotateX";
	rename -uid "83177F25-4FCF-E51F-8F58-A3A8AE00455C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 0 2 1.95 3 3.9 4 5.85 5 7.8 6 9.75 7 10
		 8 10.25 9 10.5 10 10.75 11 11 12 11.25 13 11.5 14 11.75 15 12.000000000000002 16 12.25
		 17 12.5 18 12.75 19 12.27083 20 11.79167 21 11.3125 22 10.83333 23 10.35417 24 9.875
		 25 9.39583 26 8.91667 27 8.4375 28 7.958330000000001 29 7.47917 30 7 31 7 32 7 33 7
		 34 7 35 7 36 7 37 7;
createNode animCurveTA -n "CTRL_Knot_rotateY";
	rename -uid "DCA6A959-4ECE-46A2-6DC8-DC9DE8C64286";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Knot_rotateZ";
	rename -uid "656FC917-4A94-FDCD-7A46-0CB8D594C0A3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Rope_rotateX";
	rename -uid "03931CC2-4B72-1928-405E-B68A0211831C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 0 2 0.52 3 1.04 4 1.5600000000000003 5 2.08
		 6 2.6 7 2.66667 8 2.73333 9 2.8 10 2.86667 11 2.93333 12 3.0000000000000004 13 3.06667
		 14 3.13333 15 3.2 16 3.26667 17 3.33333 18 3.4 19 3.45 20 3.5 21 3.55 22 3.6 23 3.6500000000000004
		 24 3.7000000000000006 25 3.7499999999999996 26 3.8 27 3.8499999999999996 28 3.9 29 3.95
		 30 4 31 4 32 4 33 4 34 4 35 4 36 4 37 4;
createNode animCurveTA -n "CTRL_Rope_rotateY";
	rename -uid "417FCBA5-4F31-883A-8C53-D38A236E6609";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Rope_rotateZ";
	rename -uid "8DD14FB7-46D0-82B1-DBFA-98ABFFF45873";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 0 2 0.44849999999999995 3 0.89699999999999991
		 4 1.3455 5 1.7939999999999998 6 2.2425 7 2.3000000000000003 8 2.3575 9 2.415 10 2.4725
		 11 2.53 12 2.5875 13 2.645 14 2.7025 15 2.76 16 2.8175 17 2.875 18 2.9325 19 2.97562
		 20 3.01875 21 3.06188 22 3.105 23 3.14812 24 3.19125 25 3.23438 26 3.2775000000000003
		 27 3.32062 28 3.36375 29 3.40688 30 3.45 31 3.45 32 3.45 33 3.45 34 3.45 35 3.45
		 36 3.45 37 3.45;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "4ECEA1BE-437C-898B-8FF3-3C81ECF0EA0F";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "9DDEBB3A-4625-1BCA-A2F8-BC945125E4FD";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 37 -ast 1 -aet 37 ";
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
	setAttr -s 6 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 9 ".s";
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
connectAttr "CTRL_Rope_rotateX.o" "FRN.phl[97]";
connectAttr "CTRL_Rope_rotateY.o" "FRN.phl[98]";
connectAttr "CTRL_Rope_rotateZ.o" "FRN.phl[99]";
connectAttr "CTRL_Knot_rotateX.o" "FRN.phl[100]";
connectAttr "CTRL_Knot_rotateY.o" "FRN.phl[101]";
connectAttr "CTRL_Knot_rotateZ.o" "FRN.phl[102]";
connectAttr "CTRL_Thigh_L_rotateX.o" "FRN.phl[103]";
connectAttr "CTRL_Thigh_L_rotateY.o" "FRN.phl[104]";
connectAttr "CTRL_Thigh_L_rotateZ.o" "FRN.phl[105]";
connectAttr "CTRL_Knee_L_rotateX.o" "FRN.phl[106]";
connectAttr "CTRL_Knee_L_rotateY.o" "FRN.phl[107]";
connectAttr "CTRL_Knee_L_rotateZ.o" "FRN.phl[108]";
connectAttr "CTRL_Foot_L_rotateX.o" "FRN.phl[109]";
connectAttr "CTRL_Foot_L_rotateY.o" "FRN.phl[110]";
connectAttr "CTRL_Foot_L_rotateZ.o" "FRN.phl[111]";
connectAttr "CTRL_Thigh_R_rotateX.o" "FRN.phl[112]";
connectAttr "CTRL_Thigh_R_rotateY.o" "FRN.phl[113]";
connectAttr "CTRL_Thigh_R_rotateZ.o" "FRN.phl[114]";
connectAttr "CTRL_Knee_R_rotateX.o" "FRN.phl[115]";
connectAttr "CTRL_Knee_R_rotateY.o" "FRN.phl[116]";
connectAttr "CTRL_Knee_R_rotateZ.o" "FRN.phl[117]";
connectAttr "CTRL_Foot_R_rotateX.o" "FRN.phl[118]";
connectAttr "CTRL_Foot_R_rotateY.o" "FRN.phl[119]";
connectAttr "CTRL_Foot_R_rotateZ.o" "FRN.phl[120]";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"FRN\" \"\" \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ChenZhong.ma\" 2423770429 \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ChenZhong.ma\" \"FileRef\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of ChenZhong.ma

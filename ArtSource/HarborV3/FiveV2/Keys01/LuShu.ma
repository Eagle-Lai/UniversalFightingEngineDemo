//Maya ASCII 2025 scene
//Name: LuShu.ma
//Last modified: Tue, Dec 29, 2026 07:17:11 PM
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
fileInfo "UUID" "A7A8B7B1-43DA-6BD8-9699-1BB6313E35C7";
createNode transform -s -n "persp";
	rename -uid "7B59061C-44FC-FBDC-EE2F-4FA20D6FB2D5";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "34EA401C-4559-1CC5-EC94-5881A12EFD5D";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "106F79B6-4794-9F0D-92EF-3A81FCC16C01";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "8814DA05-4DC8-5898-D73F-86AD0B77E6CE";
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
	rename -uid "6EE3974E-4EF7-1465-9369-8690326A7A95";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "5D1C14AE-45C0-8488-7AD4-029BB6C0A632";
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
	rename -uid "EC9BA22F-458D-1607-BCED-E4A7CC6D978F";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "AAF36B76-4F11-2C42-20A4-AA8F81FC3FC5";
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
	rename -uid "B11D521F-4132-A018-B581-DF836CEA804D";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "5BD1AABD-4BFC-4EEE-363F-799C84FA9490";
createNode displayLayer -n "defaultLayer";
	rename -uid "2A4DACFE-4A56-737D-EC38-408BE6882543";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "2ECA33CA-4695-AFE9-D1C4-90B4246A2A54";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "C72B1051-4933-3E8F-C16A-2882963CD1BB";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "D79A114A-415D-3419-BA8B-7F9DD5314580";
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
	rename -uid "72D63C39-4384-1F97-BAB3-42B44345A7BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "AF218D76-434C-1476-22F4-60ADEE0E193B";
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
	rename -uid "2F9FE349-4F99-A6D5-52A0-16855E1F6108";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "F3636A0E-4F4A-21D4-825A-158DCCF14026";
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
	rename -uid "CB8D7E94-48E9-5EE5-B25A-6CA75EBA0482";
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
	rename -uid "A3EDFE6B-40C7-25F8-CA56-71A373D1BDAF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "238E7809-4CF2-EEDE-9747-87B1C51B7BEA";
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
	rename -uid "D765451E-41CC-6F3D-BE8B-4E8069869858";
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
	rename -uid "5CA2E82F-4A1F-046D-4310-19BB0FA369DE";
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
	rename -uid "834816AD-4234-0BD9-F7EA-6887483CAE5A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "75E19A64-40F7-015E-48C0-9FB62140F42B";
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
	rename -uid "3F9F620A-45AD-9A3B-E230-7F84E4E0DE45";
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
	rename -uid "839502A0-46C5-1C49-53CC-EAAD9B860C25";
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
	rename -uid "7908E3C4-4655-6678-0A59-D991833EB7AC";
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
	rename -uid "20120A21-4C06-16F2-A64C-528678571670";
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
	rename -uid "9A93BC68-4BA9-6DB9-6DB2-2593589E1D33";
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
	rename -uid "9767C136-46BA-F30C-6776-2DB278C1AE43";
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
	rename -uid "E0F41E97-43D7-8325-1F3A-C1AC38C751EB";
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
	rename -uid "7B41C947-48CA-CF95-B26D-78B1F6D3C190";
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
	rename -uid "75DB2A20-46AE-B976-4458-15B4B8DFBC94";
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
	rename -uid "BB0CBD47-448C-3CC9-D943-5E96B29B7CAF";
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
	rename -uid "D795C4BD-4063-737D-9C49-959707F28B7F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -43.32882 2 -42.57266 3 -41.85389 4 -41.171890000000005
		 5 -40.52634 6 -39.91718 7 -39.34445 8 -38.80815 9 -38.30809 10 -45.2463 11 -60.19667
		 12 -59.604510000000005 13 -57.0868 14 -57.466040000000007 15 -57.855560000000004
		 16 -58.255419999999994 17 -58.66565 18 -59.086249999999993 19 -59.517109999999995
		 20 -59.95807 21 -60.4088 22 -60.86884 23 -61.337520000000005 24 -61.8139 25 -62.296680000000009
		 26 -57.01493 27 -53.86875 28 -51.5028 29 -49.505040000000008 30 -47.73821 31 -46.13938
		 32 -44.6756 33 -43.32882 34 -43.32882 35 -43.32882 36 -40.87793 37 -38.5339 38 -44.83296
		 39 -52.603030000000004 40 -63.52005 41 -79.73196 42 -76.68665 43 -73.81106 44 -69.81354
		 45 -66.18068 46 -62.887010000000004 47 -59.90127 48 -57.18996 49 -54.719590000000004
		 50 -52.45816 51 -50.37583 52 -48.4453 53 -46.6418 54 -44.94299 55 -43.32882 56 -43.32882
		 57 -43.32882 58 -41.85389 59 -40.52634 60 -39.34445 61 -38.30809 62 -45.2463 63 -60.19667
		 64 -59.604510000000005 65 -57.0868 66 -57.466040000000007 67 -57.855560000000004
		 68 -58.30613 69 -58.76983 70 -59.246629999999996 71 -59.736350000000009 72 -60.23865
		 73 -60.752990000000004 74 -61.27849 75 -61.8139 76 -62.3574 77 -56.1012 78 -52.92333
		 79 -50.46914 80 -48.3786 81 -46.52546000000001 82 -44.8519 83 -43.32882 84 -43.32882;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "88A3D4C8-4D35-362C-AC14-FCAEBEE22BDB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -19.30966 2 -19.3987 3 -19.49122 4 -19.58576
		 5 -19.68049 6 -19.77313 7 -19.86082 8 -19.94001 9 -20.00625 10 -19.12197 11 -18.99311
		 12 -12.61589 13 -5.15283 14 -6.39649 15 -7.62695 16 -8.84279 17 -10.04245 18 -11.22419
		 19 -12.38608 20 -13.52599 21 -14.6415 22 -15.72995 23 -16.78833 24 -17.81324 25 -18.80087
		 26 -18.90557 27 -18.84333 28 -18.84196 29 -18.88213 30 -18.95426 31 -19.05242 32 -19.17224
		 33 -19.30966 34 -19.30966 35 -19.30966 36 -14.50255 37 -9.58785 38 -22.05726 39 -33.59121
		 40 -43.59618 41 -50.81489 42 -49.92187 43 -48.90971 44 -47.19245 45 -45.26666 46 -43.16233
		 47 -40.90511 48 -38.51663 49 -36.01496 50 -33.41509 51 -30.72942 52 -27.9682 53 -25.13996
		 54 -22.25178 55 -19.30966 56 -19.30966 57 -19.30966 58 -19.49122 59 -19.68049 60 -19.86082
		 61 -20.00625 62 -19.12197 63 -18.99311 64 -12.61589 65 -5.15283 66 -6.39649 67 -7.62695
		 68 -8.99367 69 -10.33963 70 -11.66233 71 -12.95893 72 -14.22621 73 -15.46054 74 -16.65779
		 75 -17.81324 76 -18.92149 77 -18.88243 78 -18.83706 79 -18.85758 80 -18.92389 81 -19.02569
		 82 -19.15621 83 -19.30966 84 -19.30966;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "05689627-4079-4F05-C3E8-BDBE0D3ABB16";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 11.17126 2 10.89465 3 10.72965 4 10.6761
		 5 10.73527 6 10.90971 7 11.20316 8 11.62052 9 12.1678 10 12.26369 11 33.195900000000009
		 12 32.91039 13 29.03246 14 29.605650000000004 15 30.19668 16 30.80709 17 31.43851
		 18 32.0927 19 32.7715 20 33.47691 21 34.211030000000008 22 34.9761 23 35.77453 24 36.60883
		 25 37.48167 26 27.25765 27 22.08666 28 18.71368 29 16.24058 30 14.362110000000001
		 31 12.93565 32 11.88569 33 11.17126 34 11.17126 35 11.17126 36 9.86424 37 8.87057
		 38 12.09562 39 17.96366 40 27.82834 41 43.536740000000009 42 40.54757 43 37.73605
		 44 33.8522 45 30.35772 46 27.23122 47 24.44556 48 21.97137 49 19.77939 50 17.84189
		 51 16.13342 52 14.63111 53 13.31473 54 12.16658 55 11.17126 56 11.17126 57 11.17126
		 58 10.72965 59 10.73527 60 11.20316 61 12.1678 62 12.26369 63 33.195900000000009
		 64 32.91039 65 29.03246 66 29.605650000000004 67 30.19668 68 30.88483 69 31.59986
		 70 32.34426 71 33.12075 72 33.93223 73 34.78181 74 35.67282 75 36.60883 76 37.59363
		 77 25.67962 78 20.683230000000002 79 17.38953 80 15.0079 81 13.25477 82 11.99798
		 83 11.17126 84 11.17126;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "26D3A1C3-47C8-AE25-C773-FF9C55DA1594";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -59.92582 2 -63.786359999999995 3 -67.57618
		 4 -71.28748 5 -74.91129 6 -78.43826 7 -81.85932 8 -85.16625 9 -88.35212 10 -50.66986
		 11 6.43106 12 14.02511 13 14.02095 14 14.02148 15 14.02206 16 14.02269 17 14.02337
		 18 14.02412 19 14.02494 20 14.025840000000002 21 14.02682 22 14.02791 23 14.02911
		 24 14.03044 25 14.03192 26 -4.61621 27 -15.820110000000001 28 -24.59496 29 -32.37401
		 30 -39.63721 31 -46.59685 32 -53.34892 33 -59.92582 34 -59.92582 35 -59.92582 36 -63.06752
		 37 -65.98114 38 -57.99966 39 -48.79553 40 -38.72545 41 -27.77475 42 -29.6187 43 -31.428100000000004
		 44 -34.08576 45 -36.68436 46 -39.23081 47 -41.72944 48 -44.18246 49 -46.59022 50 -48.95145
		 51 -51.26345 52 -53.52228 53 -55.72296 54 -57.85965 55 -59.92582 56 -59.92582 57 -59.92582
		 58 -67.57618 59 -74.91129 60 -81.85932 61 -88.35212 62 -50.66986 63 6.43106 64 14.02511
		 65 14.02095 66 14.02148 67 14.02206 68 14.02277 69 14.02355 70 14.02442 71 14.02538
		 72 14.02644 73 14.02763 74 14.02895 75 14.03044 76 14.03211 77 -7.83159 78 -19.28004
		 79 -28.56952 80 -36.95711 81 -44.87881 82 -52.51471 83 -59.92582 84 -59.92582;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "757FCA6F-4AA4-A4E7-C7CD-D3A51BAC3BED";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -25.95943 2 -26.61118 3 -27.04875 4 -27.27929
		 5 -27.30999 6 -27.14825 7 -26.8019 8 -26.27926 9 -25.58922 10 -23.56189 11 13.3079
		 12 19.50859 13 19.48674 14 19.48966 15 19.49279 16 19.49613 17 19.499720000000003
		 18 19.50358 19 19.50772 20 19.51218 21 19.51699 22 19.52217 23 19.52777 24 19.53384
		 25 19.54041 26 4.25567 27 -4.47431 28 -10.63637 29 -15.40596 30 -19.17834 31 -22.13586
		 32 -24.37645 33 -25.95943 34 -25.95943 35 -25.95943 36 -26.25553 37 -26.30162 38 -25.66574
		 39 -23.24006 40 -18.90614 41 -12.54052 42 -13.71626 43 -14.831840000000001 44 -16.39757
		 45 -17.83926 46 -19.16106 47 -20.36576 48 -21.4553 49 -22.43106 50 -23.29411 51 -24.04545
		 52 -24.68616 53 -25.21755 54 -25.64128 55 -25.95943 56 -25.95943 57 -25.95943 58 -27.04875
		 59 -27.30999 60 -26.8019 61 -25.58922 62 -23.56189 63 13.3079 64 19.50859 65 19.48674
		 66 19.48966 67 19.49279 68 19.49657 69 19.50066 70 19.5051 71 19.50991 72 19.51514
		 73 19.520840000000003 74 19.52705 75 19.53384 76 19.54127 77 1.67941 78 -6.99144
		 79 -13.16287 80 -17.86641 81 -21.46663 82 -24.133330000000004 83 -25.95943 84 -25.95943;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "452279EA-4B28-25FE-AE22-1F967A47F3E9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 40.53059 2 43.14526 3 45.75354 4 48.34138
		 5 50.89455 6 53.39925 7 55.84249 8 58.21261 9 60.49951 10 34.47744 11 8.06129 12 5.77555
		 13 5.73529 14 5.74072 15 5.74652 16 5.75271 17 5.75932 18 5.7664 19 5.77397 20 5.7820900000000011
		 21 5.79079 22 5.80014 23 5.8102 24 5.82102 25 5.83268 26 11.60347 27 15.86902 28 19.80201
		 29 23.73886 30 27.77376 31 31.929860000000005 32 36.19433 33 40.53059 34 40.53059
		 35 40.53059 36 42.77779 37 44.92908 38 39.18729 39 33.11502 40 27.139860000000002
		 41 21.46448 42 22.36038 43 23.26274 44 24.63043 45 26.0168 46 27.42256 47 28.847200000000004
		 48 30.289110000000004 49 31.74562 50 33.21311 51 34.68704 52 36.162050000000008 53 37.63212
		 54 39.09063 55 40.53059 56 40.53059 57 40.53059 58 45.75354 59 50.89455 60 55.84249
		 61 60.49951 62 34.47744 63 8.06129 64 5.77555 65 5.73529 66 5.74072 67 5.74652 68 5.75351
		 69 5.76105 70 5.76918 71 5.77796 72 5.78746 73 5.79774 74 5.8089 75 5.82102 76 5.8342
		 77 12.74735 78 17.35504 79 21.76165 80 26.24674 81 30.879699999999996 82 35.65641
		 83 40.53059 84 40.53059;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "62B23F01-4F4F-E1F7-6FE3-369053B08BFA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "FC7C98B9-4A87-CF4F-5094-1B96418A5CBD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "E13B4C70-4CD2-42C4-558B-D78220FE78C4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -44 34 -44 35 -44 56 -44 57 -44 84 -44;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "8D462D14-46C3-84B0-7CA1-56A1A6FF64CD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "9CE79F97-4614-F380-344E-7B86DDDD4180";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "C47EB921-4B1D-5320-959E-1FB0107249CE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "7DED27AA-4B94-B92C-970C-8C83077B4529";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "C004CECE-4607-D3FC-53C9-73A1CCC18C23";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "7703D870-4187-310A-A3EB-D7A9E0F3656E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "58B3614B-4BB2-F75E-2FF1-73B3FB743009";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "DF4CE18E-42AD-7FE2-4C48-CD85B8EC9DDD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "4FB00ECB-404B-6568-F347-33B672EEF8A7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -44 34 -44 35 -44 56 -44 57 -44 84 -44;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "A2F98046-4AD1-FEEE-5660-45AF3015D57A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "C00B1206-45C9-1DED-A391-3B98F3A48F61";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "8A197968-4686-25DF-E081-8392F6B3135E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "7147293B-4D21-4A76-0883-12A4FE604B83";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "3A41708E-4733-F226-B575-35A39ED52164";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "712E466D-44F6-1AFB-0741-87A1B6C45A5F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "C912AC66-4A58-2F27-306D-F9B01CBC7F31";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "09B8C70F-4CF8-5360-BAF2-338648E5B1CB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "47D14B8D-4B09-88C2-90D8-918401A5DB4B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -44 34 -44 35 -44 56 -44 57 -44 84 -44;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "CBFE0D44-4294-3A84-CC08-C9B2A671FBD9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "E219F7D5-4173-0272-551B-B8927713759E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "795C8314-456E-6F90-B458-5C9809B5EBE3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "68F38D1D-427E-5A08-B9D3-9EAAA7E2DF62";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "3CF8FF03-4CBA-E566-FC98-EB9DCEFE555E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "7A36E54A-43B9-60C9-C1E0-CD819F1851A3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "46E482CD-4D1F-9D56-DDE2-01BB803CD2F4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "4FF9D89E-4B49-7063-F07F-F2B16BA84A1E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "F3F36117-4479-3DCD-395F-46B8E33293DA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -44 34 -44 35 -44 56 -44 57 -44 84 -44;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "7B0285B0-4857-F1ED-4025-7CB49DC443B9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "479C9E51-4BF5-56C1-3ADC-76914FB9B53D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "F3789428-4688-100F-961D-B6A7D6471B87";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "94CACE66-426B-7394-3E93-BF8C47738E1E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "15BE161F-4AE0-BBBA-7576-AE991B4A8673";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "444BF6C9-412C-566E-E604-6E9F336033ED";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 -59.999999999999993 34 -59.999999999999993
		 35 -59.999999999999993 56 -59.999999999999993 57 -59.999999999999993 84 -59.999999999999993;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "59850818-4E1A-ECE2-5868-B8B479E4EBAB";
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
	rename -uid "E95E5136-415A-66E7-AC26-D5A6E0AC4D75";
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
	rename -uid "0B99B964-403F-F6F3-C2B0-2FAEB0F2E723";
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
	rename -uid "A7E93DCC-427A-0F41-6605-418641B919D1";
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
	rename -uid "0B45D4C7-430D-A27B-E847-CDA44E59AA4E";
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
	rename -uid "EAC27A6E-4100-B37F-5636-FD9214114BF4";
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
	rename -uid "0FB08DEA-4601-B9B5-F8B7-ECB7228528CD";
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
	rename -uid "530FFE25-4E81-36E6-5BDD-AA8D9ECAE8C6";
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
	rename -uid "D959FECE-4D31-145A-9C94-8D962C0D51EC";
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
	rename -uid "ED64125B-4B91-55D6-ED10-AE9899AA8003";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -85.18777 2 -83.19568 3 -81.25347 4 -79.36444
		 5 -77.53121 6 -75.75574 7 -74.03934 8 -72.38277 9 -70.78626 10 -90.0061 11 -112.36178
		 12 -131.3339 13 -144.38553 14 -142.63915 15 -140.76638 16 -138.75852 17 -136.60723
		 18 -134.30491 19 -131.84518 20 -129.22351 21 -126.43793000000001 22 -123.48975 23 -120.38437999999998
		 24 -117.13195000000002 25 -113.74784 26 -110.25273 27 -106.67238 28 -103.03674 29 -99.37872
		 30 -95.73247 31 -92.13163 32 -88.60754 33 -85.18777 34 -85.18777 35 -85.18777 36 -83.88689
		 37 -82.85663 38 -86.84726 39 -110.1645 40 -111.30941 41 -98.71386 42 -100.63024 43 -102.60816000000001
		 44 -105.66728000000002 45 -108.79566 46 -111.93494 47 -115.01552 48 -117.95946000000002
		 49 -120.68433 50 -109.42663 51 -100.67241 52 -94.46581 53 -90.00796 54 -87.0021 55 -85.18777
		 56 -85.18777 57 -85.18777 58 -81.25347 59 -77.53121 60 -74.03934 61 -70.78626 62 -90.0061
		 63 -112.36178 64 -131.3339 65 -144.38553 66 -142.63915 67 -140.76638 68 -138.49762
		 69 -136.04609 70 -133.40125 71 -130.55478 72 -127.50173000000001 73 -124.24182 74 -120.78085
		 75 -117.13195000000002 76 -113.31654 77 -109.36453 78 -105.31378 79 -101.2084 80 -97.09626
		 81 -93.02581 82 -89.04287 83 -85.18777 84 -85.18777;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "7AB05880-493B-DE2F-7D1B-289F670235F2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 66.17797 2 65.90088 3 65.59171 4 65.25161
		 5 64.88177 6 64.48342 7 64.05782 8 63.606210000000004 9 63.129829999999991 10 66.69397
		 11 66.61467 12 62.97496000000001 13 56.9701 14 58.0478 15 59.08951 16 60.091250000000009
		 17 61.04866 18 61.95699 19 62.81112 20 63.60555 21 64.33452 22 64.9921 23 65.57228
		 24 66.069210000000012 25 66.47738 26 66.79188 27 67.00863 28 67.12461 29 67.13805
		 30 67.04853 31 66.85698 32 66.56566 33 66.17797 34 66.17797 35 66.17797 36 64.18196
		 37 60.302240000000005 38 66.59444 39 59.80018 40 52.89064 41 50.44166 42 51.08567
		 43 51.64189 44 52.29884 45 52.7261 46 52.90607 47 52.82334 48 52.46515 49 51.82151
		 50 60.183490000000006 51 63.83512 52 65.60367 53 66.43675 54 66.60451 55 66.17797
		 56 66.17797 57 66.17797 58 65.59171 59 64.88177 60 64.05782 61 63.129829999999991
		 62 66.69397 63 66.61467 64 62.97496000000001 65 56.9701 66 58.0478 67 59.08951 68 60.21344
		 69 61.28054 70 62.28393 71 63.216150000000006 72 64.0692 73 64.83473 74 65.50419
		 75 66.069210000000012 76 66.52191 77 66.85537 78 67.06406 79 67.14421 80 67.09413
		 81 66.91433 82 66.60743 83 66.17797 84 66.17797;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "966DA3DF-499E-58DF-9AF0-05A319BE8A9B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -53.63392 2 -51.63547 3 -49.68925 4 -47.7987
		 5 -45.966580000000008 6 -44.19498 7 -42.48538 8 -40.83868 9 -39.25528 10 -58.475509999999993
		 11 -81.04124 12 -100.31831 13 -113.68272 14 -111.88843 15 -109.96637 16 -107.90813
		 17 -105.70565 18 -103.35161000000001 19 -100.83996 20 -98.16649 21 -95.32953 22 -92.33074
		 23 -89.17587 24 -85.87543 25 -82.44516 26 -78.90614 27 -75.28454 28 -71.61074 29 -67.91809
		 30 -64.24124 31 -60.61431 32 -57.06916 33 -53.63392 34 -53.63392 35 -53.63392 36 -56.17256
		 37 -59.81644 38 -53.33325 39 -70.11837 40 -69.02166 41 -54.49873 42 -56.701020000000007
		 43 -58.97233 44 -62.48859 45 -66.09943 46 -69.75291 47 -73.38717 48 -76.93373 49 -80.32189
		 50 -69.443 51 -61.8994 52 -57.20381 53 -54.4611 54 -53.3548 55 -53.63392 56 -53.63392
		 57 -53.63392 58 -49.68925 59 -45.966580000000008 60 -42.48538 61 -39.25528 62 -58.475509999999993
		 63 -81.04124 64 -100.31831 65 -113.68272 66 -111.88843 67 -109.96637 68 -107.64087000000002
		 69 -105.13161 70 -102.42849 71 -99.52363 72 -96.41252 73 -93.095370000000017 74 -89.57846
		 75 -85.87543 76 -82.00824 77 -78.00736 78 -73.91124 79 -69.76461 80 -65.61601 81 -61.51456
		 82 -57.506819999999991 83 -53.63392 84 -53.63392;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "09F0EBCE-4B38-4293-786F-7E9D5FF002CF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -60.71498 2 -61.456570000000006 3 -62.200360000000011
		 4 -62.94628 5 -63.69427000000001 6 -64.44426 7 -65.19616 8 -65.94989 9 -66.70535
		 10 -58.993420000000008 11 -51.52716 12 -44.32196 13 -37.35474 14 -38.46401 15 -39.57859
		 16 -40.698660000000004 17 -41.82441 18 -42.95603 19 -44.09369 20 -45.23755 21 -46.38775
		 22 -47.54444 23 -48.70773 24 -49.87773 25 -51.05452 26 -52.23817 27 -53.428700000000006
		 28 -54.62614 29 -55.830460000000009 30 -57.04161 31 -58.25950000000001 32 -59.484009999999991
		 33 -60.71498 34 -60.71498 35 -60.71498 36 -73.30645 37 -83.09026 38 -52.38951 39 -5.9049
		 40 14.01171 41 14.00731 42 14.00773 43 14.008230000000001 44 14.00919 45 14.01045
		 46 14.01207 47 14.01415 48 14.0168 49 14.02015 50 -7.07317 51 -20.97308 52 -32.09756
		 53 -42.22989 54 -51.77322 55 -60.71498 56 -60.71498 57 -60.71498 58 -62.200360000000011
		 59 -63.69427000000001 60 -65.19616 61 -66.70535 62 -58.993420000000008 63 -51.52716
		 64 -44.32196 65 -37.35474 66 -38.46401 67 -39.57859 68 -40.83906 69 -42.10676 70 -43.38194
		 71 -44.66483 72 -45.95567 73 -47.25465 74 -48.56195 75 -49.87773 76 -51.2021 77 -52.53515
		 78 -53.876930000000009 79 -55.22744 80 -56.58663 81 -57.9544 82 -59.33059 83 -60.71498
		 84 -60.71498;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "5D580FFF-434B-C1F1-535B-CE8D4B8B41D2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 24.35178 2 24.59489 3 24.83201 4 25.06298
		 5 25.287640000000003 6 25.50586 7 25.71747 8 25.92231 9 26.12024 10 23.76203 11 20.81477
		 12 17.42796 13 13.72576 14 14.339889999999999 15 14.94803 16 15.549800000000001 17 16.1448
		 18 16.73263 19 17.31286 20 17.88504 21 18.44869 22 19.00334 23 19.54847 24 20.08356
		 25 20.60806 26 21.12141 27 21.62303 28 22.11233 29 22.58868 30 23.05145 31 23.5 32 23.93367
		 33 24.35178 34 24.35178 35 24.35178 36 22.70526 37 17.86242 38 23.5371 39 -2.46327
		 40 -19.42553 41 -19.37596 42 -19.382570000000005 43 -19.38965 44 -19.40126 45 -19.41416
		 46 -19.42853 47 -19.44456 48 -19.46249 49 -19.48258 50 -1.48272 51 9.33732 52 16.25148
		 53 20.79519 54 23.42418 55 24.35178 56 24.35178 57 24.35178 58 24.83201 59 25.287640000000003
		 60 25.71747 61 26.12024 62 23.76203 63 20.81477 64 17.42796 65 13.72576 66 14.339889999999999
		 67 14.94803 68 15.62455 69 16.29245 70 16.951130000000003 71 17.59999 72 18.23835
		 73 18.86555 74 19.48087 75 20.08356 76 20.67285 77 21.24794 78 21.808 79 22.35216
		 80 22.87954 81 23.38924 82 23.8803 83 24.35178 84 24.35178;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "144082E5-4BB8-63F2-17B0-7691DC9ED7CA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 84 ".ktv[0:83]"  1 -41.95641 2 -42.39245 3 -42.83225 4 -43.27575
		 5 -43.72292 6 -44.17371 7 -44.628080000000004 8 -45.08595 9 -45.54725 10 -40.95369
		 11 -36.76288 12 -32.96445 13 -29.51093 14 -30.047230000000003 15 -30.59109 16 -31.14281
		 17 -31.70268 18 -32.27098 19 -32.84798 20 -33.43394 21 -34.0291 22 -34.63371 23 -35.24799
		 24 -35.87214 25 -36.50634 26 -37.15078 27 -37.80558 28 -38.47086 29 -39.14671 30 -39.83318
		 31 -40.53031 32 -41.23807 33 -41.95641 34 -41.95641 35 -41.95641 36 -51.74787 37 -59.97868
		 38 -35.89138 39 -11.15787 40 -5.61763 41 -5.51612 42 -5.53001 43 -5.54478 44 -5.56868
		 45 -5.5948700000000011 46 -5.62358 47 -5.6550800000000008 48 -5.68965 49 -5.72762
		 50 -11.54756 51 -17.10921 52 -22.85895 53 -29.01045 54 -35.45659 55 -41.95641 56 -41.95641
		 57 -41.95641 58 -42.83225 59 -43.72292 60 -44.628080000000004 61 -45.54725 62 -40.95369
		 63 -36.76288 64 -32.96445 65 -29.51093 66 -30.047230000000003 67 -30.59109 68 -31.212350000000004
		 69 -31.843960000000003 70 -32.48632 71 -33.13982 72 -33.80482 73 -34.48166 74 -35.17067
		 75 -35.87214 76 -36.58634 77 -37.3135 78 -38.05382 79 -38.80746 80 -39.57451 81 -40.35503
		 82 -41.14902 83 -41.95641 84 -41.95641;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "9F146A67-4AF9-A797-E592-20B99873EFAF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "68796A07-4528-9F7F-494F-F3BD51E327DE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "268CAB7D-4B36-BBF0-31E7-A98ABCF66688";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 44 34 44 35 44 56 44 57 44 84 44;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "A73706D0-478A-1180-051C-8DAFC76299BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "FF2CFE20-479A-EC6A-4C1A-14BC903B3483";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "7D3AA8D9-49CB-3758-9020-A3AAAB57E7F3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "7404943D-4831-AE65-2E67-75A452DF3D30";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "849696E5-41D0-DBC3-56B9-8CB396B66CFF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "7DE90BDB-4918-8014-E0DC-C88D3B010A0C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "52DF09BF-4968-15B7-D7BB-9297FDB65620";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "DE166608-4E61-AF3E-7FB1-EF9C0AE39463";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "83B3AAC0-49D6-A7D2-A423-D9A28EAF40F4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 44 34 44 35 44 56 44 57 44 84 44;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "5E36AD33-4978-F247-3021-29B52D46580F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "6A3EFF5E-4AF2-5545-70EA-548C3258350D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "A76EC2D3-40B7-C397-24CB-00B465B002C5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "E0D18BDA-4ADA-0B6A-9E72-23A49399D2B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "7708380B-462F-22B4-5ECC-E4951E16D1E3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "3AF24277-4F5D-E215-3551-AEAD36B75981";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "3100F27C-4FE7-3516-DE43-06A99802D7F0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "ADE1926F-437A-2EF8-7DF2-1897DF37BDF7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "E0CC0179-4488-BA72-B5B0-8890EDEBE7D2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 44 34 44 35 44 56 44 57 44 84 44;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "3E982081-47F5-084F-7572-04843C49D530";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "A8AFE9D6-44BE-E164-E616-0B97B4785538";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "9AC340E1-418C-3920-B2D7-808C3A16C014";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "FF7B8A71-4545-7911-43CF-E686DD3072D6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "114E8707-40E2-1E1A-05E3-0AB89AEDBAC6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "6C1845C5-417C-15C2-BF22-D2AEABA371A7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "811F3FBD-43FB-4F01-3DD0-4395AEF06814";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "763FF5E9-4335-A7B4-A6E7-1B80F5AC3D6A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "4E7AD32F-4333-0F1C-9015-018B1807BC4B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 44 34 44 35 44 56 44 57 44 84 44;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "A9806EB3-49B8-619D-2683-6392C6974049";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "352BF292-42FB-44E0-2E6F-8681D8A5127A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "60625F42-448B-F79B-B5A4-039E3FB2C2E8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "C6DEA422-4FFE-8E87-3C90-54A14FD252E2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "4452E9AA-4461-077A-CE76-7282B1A2868F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 0 34 0 35 0 56 0 57 0 84 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "7E38DE1D-4526-20A8-B4A6-27AA8442D5FF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 6 ".ktv[0:5]"  1 59.999999999999993 34 59.999999999999993
		 35 59.999999999999993 56 59.999999999999993 57 59.999999999999993 84 59.999999999999993;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "30B7D98B-4275-88D4-442C-F2B0606E0FEF";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "208AB26A-4C64-6630-D267-A2843367A889";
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

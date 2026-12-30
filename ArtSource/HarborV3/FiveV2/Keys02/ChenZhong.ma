//Maya ASCII 2025 scene
//Name: ChenZhong.ma
//Last modified: Tue, Dec 29, 2026 07:18:17 PM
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
fileInfo "UUID" "51E2474E-4E83-207C-2415-0081ECF641B2";
createNode transform -s -n "persp";
	rename -uid "9B7C8B9B-4010-2B68-28F6-1B989EEFA2A7";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "DA4569D1-4E4F-4FBF-1FD6-779D29210FED";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "3DC1CE79-41F3-27ED-2BAC-698F8E90BCDF";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "670A3557-4E83-453F-C706-0F8C4491D67D";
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
	rename -uid "9EA7A1F8-47D3-E793-96A3-D58C4F5BF3DC";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "66BEF9A8-44BE-E5E3-1991-AAA4891C9C28";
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
	rename -uid "E7883A05-42BF-2B0C-A873-1AAA23032442";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "3A258415-49E4-68E2-B16E-DAA7752C94BC";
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
	rename -uid "3A3C6A27-47C0-B220-DBC4-64BD2C84397B";
	setAttr -s 6 ".lnk";
	setAttr -s 6 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "741BF20B-43E0-2F11-6992-AAB08985F2F0";
createNode displayLayer -n "defaultLayer";
	rename -uid "25B42805-45C2-2871-D091-53B83233A4A6";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "CB73D223-49CA-327F-70D0-AEA73A9409D6";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "B1852A45-44A4-3176-1C95-7A84C31A8E75";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "ED96F165-41C2-286F-F7F8-62A5DF810825";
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
	rename -uid "F8749A4A-4564-061E-9FEE-68850F37F173";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "ED612A4E-46B2-3D4C-1131-57995B956A71";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -23 2 -22.1225 3 -21.245 4 -20.3675 5 -19.49
		 6 -18.6125 7 -18.5 8 -18.3875 9 -18.275 10 -18.1625 11 -18.05 12 -17.9375 13 -17.825
		 14 -17.7125 15 -17.6 16 -17.4875 17 -17.375 18 -17.2625 19 -17.17813 20 -17.09375
		 21 -17.00937 22 -16.925 23 -16.84062 24 -16.75625 25 -16.67188 26 -16.5875 27 -16.50312
		 28 -16.41875 29 -16.33438 30 -16.25 31 -16.25 32 -16.25 33 -16.25 34 -16.25 35 -16.25
		 36 -16.25 37 -16.25;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "DB3874FF-44F1-5EF3-CDC8-CBA69D241267";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "6381C6E0-4916-760D-ED7A-EDADF841B261";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 8 2 8.65 3 9.3 4 9.95 5 10.600000000000001
		 6 11.25 7 11.33333 8 11.41667 9 11.5 10 11.583330000000002 11 11.66667 12 11.75 13 11.83333
		 14 11.91667 15 12.000000000000002 16 12.08333 17 12.16667 18 12.25 19 12.3125 20 12.375
		 21 12.4375 22 12.5 23 12.562500000000002 24 12.625 25 12.6875 26 12.75 27 12.8125
		 28 12.875 29 12.9375 30 13 31 13 32 13 33 13 34 13 35 13 36 13 37 13;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "313B64DE-4213-D0F4-884A-10A9C61DAF63";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -4 2 -2.9275 3 -1.855 4 -0.78250000000000008
		 5 0.29 6 1.3625 7 1.5000000000000002 8 1.6375 9 1.775 10 1.9125000000000003 11 2.05
		 12 2.1875 13 2.325 14 2.4625 15 2.6 16 2.7375 17 2.875 18 3.0125 19 3.11562 20 3.21875
		 21 3.32187 22 3.4250000000000003 23 3.52812 24 3.63125 25 3.73438 26 3.8375 27 3.9406300000000005
		 28 4.04375 29 4.14688 30 4.25 31 4.25 32 4.25 33 4.25 34 4.25 35 4.25 36 4.25 37 4.25;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "E1FDC4DC-4E03-EAE9-05C6-4D8DB4561947";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "020F2886-41C8-267C-7632-039F8A3A9864";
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
	rename -uid "C6FEA659-4E9F-5DBF-4BAC-C5B37F0EC991";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 26.71625 2 24.976550000000003 3 23.23988
		 4 21.50682 5 19.77791 6 18.05373 7 17.83305 8 17.61246 9 17.39196 10 17.17155 11 16.95123
		 12 16.73101 13 16.51088 14 16.29084 15 16.0709 16 15.851059999999999 17 15.63131
		 18 15.411670000000003 19 15.247 20 15.0824 21 14.91784 22 14.753350000000001 23 14.58892
		 24 14.42454 25 14.26023 26 14.09598 27 13.93179 28 13.76766 29 13.60359 30 13.43958
		 31 13.43958 32 13.43958 33 13.43958 34 13.43958 35 13.43958 36 13.43958 37 13.43958;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "73E9B464-4BE4-A1B4-BE7E-77B92DF389DF";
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
	rename -uid "C157F438-4AD2-8919-7C60-04ADF73AE4C8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "39B087CC-4170-A888-E2F1-44A6BB04CD25";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -17.95556 2 -19.85211 3 -21.74867 4 -23.64522
		 5 -25.54178 6 -27.43833 7 -27.68148 8 -27.92463 9 -28.16778 10 -28.41093 11 -28.65407
		 12 -28.89722 13 -29.14037 14 -29.38352 15 -29.62667 16 -29.86981 17 -30.11296 18 -30.35611
		 19 -30.53847 20 -30.72083 21 -30.90319 22 -31.08556 23 -31.26792 24 -31.45028 25 -31.63264
		 26 -31.815 27 -31.99736 28 -32.17972 29 -32.36208 30 -32.54444 31 -32.54444 32 -32.54444
		 33 -32.54444 34 -32.54444 35 -32.54444 36 -32.54444 37 -32.54444;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "E0890D65-477A-3452-80D5-128D3EB39C2B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 0 2 -0.91 3 -1.82 4 -2.73 5 -3.64 6 -4.55
		 7 -4.66667 8 -4.78333 9 -4.9 10 -5.01667 11 -5.13333 12 -5.25 13 -5.36667 14 -5.48333
		 15 -5.6 16 -5.71667 17 -5.83333 18 -5.95 19 -6.0375 20 -6.125 21 -6.2125 22 -6.3
		 23 -6.3875 24 -6.475 25 -6.5625 26 -6.65 27 -6.7375 28 -6.825 29 -6.9125 30 -7 31 -7
		 32 -7 33 -7 34 -7 35 -7 36 -7 37 -7;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "705C6862-4AD3-8625-67A5-08A8F8B54150";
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
	rename -uid "1320E657-43E9-AE9E-842C-7B9B65027E86";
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
	rename -uid "4EE18A83-49D9-A965-7FF2-23AA965C7AB5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 18.91338 2 20.2036 3 21.46921 4 22.71518
		 5 23.94539 6 25.16286 7 25.31815 8 25.47328 9 25.62825 10 25.78306 11 25.937720000000002
		 12 26.09223 13 26.246600000000004 14 26.40082 15 26.55491 16 26.70886 17 26.86268
		 18 27.01637 19 27.13156 20 27.24668 21 27.36173 22 27.47671 23 27.59163 24 27.70649
		 25 27.82128 26 27.93601 27 28.05068 28 28.16529 29 28.27985 30 28.39434 31 28.39434
		 32 28.39434 33 28.39434 34 28.39434 35 28.39434 36 28.39434 37 28.39434;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "AAFED0E7-4555-B1E0-784A-63BBF91AB0E6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 64.18788 2 66.81441 3 69.21824 4 71.41676
		 5 73.42218 6 75.24251000000001 7 75.46277 8 75.68006 9 75.8944 10 76.10579 11 76.31423
		 12 76.51973 13 76.72228 14 76.92188 15 77.11854 16 77.31226 17 77.50302 18 77.69084
		 19 77.82976 20 77.96702 21 78.10262 22 78.23655 23 78.3688 24 78.49939 25 78.6283
		 26 78.75553 27 78.88107 28 79.00493 29 79.1271 30 79.24758 31 79.24758 32 79.24758
		 33 79.24758 34 79.24758 35 79.24758 36 79.24758 37 79.24758;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "C6D7B9AD-42A4-84A3-8265-8F91F62D4B39";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 12.8407 2 14.52849 3 16.21583 4 17.90115
		 5 19.5832 6 21.260870000000004 7 21.47558 8 21.69021 9 21.90474 10 22.11917 11 22.33351
		 12 22.54775 13 22.76189 14 22.97592 15 23.18985 16 23.40367 17 23.61739 18 23.83098
		 19 23.99111 20 24.15117 21 24.31116 22 24.47109 23 24.63095 24 24.79074 25 24.95045
		 26 25.1101 27 25.26968 28 25.429180000000002 29 25.58861 30 25.74797 31 25.74797
		 32 25.74797 33 25.74797 34 25.74797 35 25.74797 36 25.74797 37 25.74797;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "D6DAC996-4294-78BB-4F49-6C85AC50FA9F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -15.906380000000002 2 -17.17772 3 -18.38064
		 4 -19.52963 5 -20.63777 6 -21.71732 7 -21.85427 8 -21.990970000000004 9 -22.12745
		 10 -22.26373 11 -22.39983 12 -22.53578 13 -22.67161 14 -22.80734 15 -22.943 16 -23.07861
		 17 -23.2142 18 -23.3498 19 -23.45151 20 -23.55325 21 -23.65503 22 -23.75686 23 -23.85875
		 24 -23.96071 25 -24.06276 26 -24.1649 27 -24.26715 28 -24.36952 29 -24.47201 30 -24.57465
		 31 -24.57465 32 -24.57465 33 -24.57465 34 -24.57465 35 -24.57465 36 -24.57465 37 -24.57465;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "F86BCD07-4F73-BD51-E168-50999143BF9C";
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
	rename -uid "04228875-4EF5-4951-9100-06BA1CC3B162";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 17.79837 2 18.50707 3 19.23519 4 19.98439
		 5 20.75635 6 21.55277 7 21.65674 8 21.76114 9 21.865980000000004 10 21.97126 11 22.077
		 12 22.18318 13 22.28982 14 22.39692 15 22.50448 16 22.61251 17 22.72101 18 22.82998
		 19 22.91203 20 22.99435 21 23.07695 22 23.15982 23 23.24296 24 23.32639 25 23.4101
		 26 23.49409 27 23.578370000000003 28 23.66294 29 23.747790000000002 30 23.83293 31 23.83293
		 32 23.83293 33 23.83293 34 23.83293 35 23.83293 36 23.83293 37 23.83293;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "121BFDF0-4824-2941-2E5B-7AA5C75071BE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -2.32732 2 -2.0506 3 -1.80026 4 -1.57429
		 5 -1.37102 6 -1.18895 7 -1.16707 8 -1.14552 9 -1.12428 10 -1.10337 11 -1.08277 12 -1.06248
		 13 -1.0425 14 -1.02282 15 -1.00345 16 -0.98438 17 -0.96560999999999986 18 -0.94713
		 19 -0.93345999999999985 20 -0.91996000000000011 21 -0.90662 22 -0.89344 23 -0.88042
		 24 -0.86755 25 -0.85485 26 -0.8423 27 -0.8299 28 -0.81765 29 -0.80556 30 -0.79361
		 31 -0.79361 32 -0.79361 33 -0.79361 34 -0.79361 35 -0.79361 36 -0.79361 37 -0.79361;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "3EB5D4BA-406F-E410-B3D7-E2A6BE91025C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -42.08472 2 -40.37081 3 -38.85936 4 -37.60388
		 5 -36.64913 6 -36.0334 7 -35.98081 8 -35.93446 9 -35.89442 10 -35.86078 11 -35.83361
		 12 -35.81301 13 -35.79905 14 -35.79184 15 -35.79147 16 -35.79805 17 -35.81167 18 -35.83246
		 19 -37.23248 20 -38.77141 21 -40.46816 22 -42.34574 23 -44.43244 24 -46.763400000000004
		 25 -49.38297 26 -52.34827 27 -55.73503 28 -59.64812 29 -64.2433 30 -69.78123 31 -69.78123
		 32 -69.78123 33 -69.78123 34 -69.78123 35 -69.78123 36 -69.78123 37 -69.78123;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "CA31216C-448C-1EFA-E57F-09B0A0E0C0B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -2.5017 2 -2.37387 3 -2.50098 4 -2.95551
		 5 -3.79836 6 -5.08096 7 -5.27964 8 -5.48643 9 -5.70144 10 -5.92477 11 -6.15654 12 -6.39686
		 13 -6.64585 14 -6.9036300000000006 15 -7.1703399999999995 16 -7.4461000000000013
		 17 -7.73107 18 -8.02539 19 -9.85521 20 -11.76895 21 -13.76131 22 -15.82491 23 -17.94994
		 24 -20.12375 25 -22.33012 26 -24.5483 27 -26.75138 28 -28.90346 29 -30.95451 30 -32.82874
		 31 -32.82874 32 -32.82874 33 -32.82874 34 -32.82874 35 -32.82874 36 -32.82874 37 -32.82874;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "C1888ED2-4F5A-E72A-70E9-E7B478099922";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -12.79557 2 -14.952800000000002 3 -16.6319
		 4 -17.90103 5 -18.83397 6 -19.50317 7 -19.57335 8 -19.64041 9 -19.70446 10 -19.76563
		 11 -19.82403 12 -19.87977 13 -19.93295 14 -19.98368 15 -20.03206 16 -20.07817 17 -20.12211
		 18 -20.16395 19 -19.27323 20 -18.22408 21 -16.99261 22 -15.55105 23 -13.86675 24 -11.90061
		 25 -9.60484 26 -6.9195 27 -3.76671 28 -0.04024 29 4.41587 30 9.86029 31 9.86029 32 9.86029
		 33 9.86029 34 9.86029 35 9.86029 36 9.86029 37 9.86029;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "B2A95F8C-4915-E079-B7CB-DB869A3FB5CD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -61.588200000000008 2 -58.98622000000001
		 3 -55.60997 4 -51.58752 5 -47.06376 6 -42.17512 7 -41.52766 8 -40.87607 9 -40.22045
		 10 -39.56091 11 -38.89753 12 -38.23037 13 -37.55948 14 -36.88486 15 -36.20649 16 -35.52435
		 17 -34.83835 18 -34.14841 19 -34.18622 20 -34.02474 21 -33.63624 22 -32.99072 23 -32.05497
		 24 -30.790969999999998 25 -29.153320000000004 26 -27.08486 27 -24.509060000000005
		 28 -21.31549 29 -17.32914 30 -12.23315 31 -12.23315 32 -12.23315 33 -12.23315 34 -12.23315
		 35 -12.23315 36 -12.23315 37 -12.23315;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "B30D411F-4722-A40C-DAAB-D2964C3CDA42";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -36.1278 2 -37.03044 3 -37.31756 4 -36.92231
		 5 -35.79078 6 -33.88259 7 -33.58012 8 -33.26431 9 -32.93509 10 -32.5924 11 -32.23616
		 12 -31.86631 13 -31.48278 14 -31.085480000000004 15 -30.674330000000005 16 -30.24924
		 17 -29.810109999999998 18 -29.356829999999995 19 -28.48035 20 -27.461670000000005
		 21 -26.29317 22 -24.966500000000003 23 -23.47195 24 -21.7974 25 -19.92683 26 -17.8379
		 27 -15.49775 28 -12.85514 29 -9.82384 30 -6.24074 31 -6.24074 32 -6.24074 33 -6.24074
		 34 -6.24074 35 -6.24074 36 -6.24074 37 -6.24074;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "C82ED3D1-4DF3-3BFA-C34B-078A932E7943";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 15.005020000000002 2 11.74892 3 8.32189
		 4 4.85962 5 1.52975 6 -1.48551 7 -1.8399800000000002 8 -2.1859300000000004 9 -2.523
		 10 -2.85082 11 -3.16904 12 -3.47729 13 -3.7752199999999996 14 -4.06247 15 -4.3386900000000006
		 16 -4.60352 17 -4.85661 18 -5.0976 19 -3.74588 20 -2.4193 21 -1.12614 22 0.12628
		 23 1.33184 24 2.48579 25 3.5848600000000004 26 4.62751 27 5.6141600000000009 28 6.54784
		 29 7.4357100000000012 30 8.29327 31 8.29327 32 8.29327 33 8.29327 34 8.29327 35 8.29327
		 36 8.29327 37 8.29327;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "66A84D49-43E3-6EF1-5667-C598519ECB20";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "BD742F86-4480-BA3A-B09B-57965F52DB17";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "D1B1E0DF-40CF-32CF-FAA4-32808DE1A85F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 37 -44;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "71D685AE-4727-072F-924E-AEA4E19AD91E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "133F4EC6-478C-8007-A395-96858E873F9F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "C47D2E76-4DA6-2836-6272-44BC19B080D8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "552B72CB-481C-FE47-980F-B091AF0F06ED";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "3C2A6FE5-44BF-99C9-6712-8A87F3D460F1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "4DA2A975-4493-1DF2-D428-84A00FFAB9F4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "CB171C56-4E7B-A682-1EBF-E1AAC5A3ED38";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "63876E1C-4715-0327-D68E-EC8966B45DAC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "01E9E7A5-4396-D600-32CC-319353D8A241";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 37 -44;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "6F795482-4002-D5B6-654A-8D9AB6269008";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "7DA01271-4BEC-57D2-A9DA-44ADEDBBED88";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "773F2D70-4FDF-6275-80D1-ECACCE5C30F4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "7FBFC5FE-41AE-A6F9-368D-44A6D9434FE8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "E8505DE7-46B8-5A23-19B3-418E30645C4D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "5E084C85-4660-EC0A-FC3B-B184F6E33DBA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "E182C8C0-446E-6D9C-11D0-8D8DCC2FF025";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "23F05A54-423E-FD1A-EAB0-8CA7787FDAEB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "0B2DCEF2-4341-6DBD-02BB-3A8DCE150014";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 37 -44;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "4327E1B5-4BEF-9535-2029-BEB79843E748";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "BB39CC8D-4C74-900A-3BF9-A5B72FF4A43F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "4D3CE614-49B5-E6DF-A0A6-218AD6266AEB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "EB293EDA-479F-D3F0-24D1-8BACB3D3C51A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "308DE0F4-4414-B85D-E510-F38E04BD4843";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "1B64B910-4CE4-B336-417E-DC8B992D2778";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "B0660A55-4E04-D3BE-D861-1D9E70E27561";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "BC4682B1-4014-20E4-3D25-45BA69101439";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "8E5DEFD1-410E-E020-D548-5597371C9611";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 37 -44;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "4D962E5C-4D8E-EB80-A93A-8290F1DC976A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "13ADCAF0-40AB-7163-BEA1-48BDDAA10B2F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "F2E74AB9-467D-6FF2-B1D7-D8B348B0CB53";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "952FD08C-4D12-F70B-1136-BA847199BF92";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "02A15725-4A42-0C27-6A62-E6BF849A3A7C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "2731BA4D-40CC-535B-F627-34BB9A3CB6B6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 37 -59.999999999999993;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "84BC7D91-44B5-6E98-8033-F28A563E405B";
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
	rename -uid "BD3E6515-4D0F-0B57-3E01-548353976E0F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 24.75223 2 24.205900000000003 3 23.56904
		 4 22.86081 5 22.09408 6 21.27796 7 21.17012 8 21.0616 9 20.9524 10 20.84254 11 20.73202
		 12 20.62086 13 20.50906 14 20.39664 15 20.28361 16 20.16997 17 20.05574 18 19.94091
		 19 19.85442 20 19.7676 21 19.68046 22 19.593 23 19.50523 24 19.41715 25 19.32877
		 26 19.24008 27 19.15108 28 19.0618 29 18.97221 30 18.88233 31 18.88233 32 18.88233
		 33 18.88233 34 18.88233 35 18.88233 36 18.88233 37 18.88233;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "CBE33873-4002-8DD4-667E-8DA9B5D874D5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -10.01961 2 -11.42672 3 -12.74447 4 -13.99284
		 5 -15.185849999999999 6 -16.334020000000002 7 -16.47843 8 -16.62225 9 -16.7655 10 -16.90821
		 11 -17.05037 12 -17.19201 13 -17.33314 14 -17.47377 15 -17.61392 16 -17.7536 17 -17.89282
		 18 -18.03159 19 -18.13539 20 -18.23895 21 -18.34228 22 -18.44537 23 -18.54825 24 -18.65091
		 25 -18.75335 26 -18.85558 27 -18.95761 28 -19.05944 29 -19.16108 30 -19.26252 31 -19.26252
		 32 -19.26252 33 -19.26252 34 -19.26252 35 -19.26252 36 -19.26252 37 -19.26252;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "06EECACD-4501-55F7-B8EE-CCA2761C4E3F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 49.07591 2 54.19447 3 58.83402000000001
		 4 63.112210000000005 5 67.10866 6 70.88062 7 71.35031 8 71.8171 9 72.28108 10 72.74232
		 11 73.20089 12 73.65686 13 74.11029 14 74.56126 15 75.00982 16 75.45605 17 75.899990000000017
		 18 76.3417 19 76.67157 20 77.00024 21 77.32774 22 77.65409 23 77.97931 24 78.30343
		 25 78.62647 26 78.94845 27 79.26939 28 79.5893 29 79.90822 30 80.22616 31 80.22616
		 32 80.22616 33 80.22616 34 80.22616 35 80.22616 36 80.22616 37 80.22616;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "3F08F682-47DE-0ADA-0B9A-4EA1E170F1F3";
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
	rename -uid "E65A9312-42FA-7944-D9D6-18938D540C99";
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
	rename -uid "96AC81D2-484B-B28C-D3C4-95B3B32D0524";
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
	rename -uid "C5B222AF-407F-702C-7312-0EA3BCE05203";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -20.81989 2 -20.00671 3 -19.24366 4 -18.51622
		 5 -17.81428 6 -17.13019 7 -18.05197 8 -18.946100000000005 9 -19.81166 10 -20.64771
		 11 -21.4533 12 -22.22751 13 -22.96944 14 -23.67818 15 -24.35288 16 -24.99269 17 -25.59681
		 18 -26.16448 19 -26.0494 20 -25.934600000000003 21 -25.82009 22 -25.70586 23 -25.59191
		 24 -25.47823 25 -25.36481 26 -25.25165 27 -25.13874 28 -25.02608 29 -24.91366 30 -24.80148
		 31 -24.80148 32 -24.80148 33 -24.80148 34 -24.80148 35 -24.80148 36 -24.80148 37 -24.80148;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "B22C476D-4288-DEAD-B260-1EA33C462233";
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
	rename -uid "B45E5709-415F-06A7-4CC8-E2B3B5EEFBF0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -35.82849 2 -29.204739999999997 3 -24.63254
		 4 -21.3951 5 -19.08186 6 -17.46169 7 -17.29682 8 -17.14101 9 -16.99412 10 -16.85599
		 11 -16.7265 12 -16.60552 13 -16.49295 14 -16.38869 15 -16.29265 16 -16.20475 17 -16.12494
		 18 -16.05313 19 -16.00451 20 -15.96035 21 -15.920620000000001 22 -15.885329999999998
		 23 -15.854439999999999 24 -15.827959999999997 25 -15.805870000000002 26 -15.78816
		 27 -15.774819999999998 28 -15.76586 29 -15.76127 30 -15.76104 31 -15.76104 32 -15.76104
		 33 -15.76104 34 -15.76104 35 -15.76104 36 -15.76104 37 -15.76104;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "9F4A112D-4316-FF91-33C4-66A9C5023F06";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 56.62718 2 50.56447 3 44.42723 4 38.46679
		 5 32.85848 6 27.72825 7 27.10994 8 26.50109 9 25.90183 10 25.31228 11 24.73256 12 24.16277
		 13 23.60301 14 23.05336 15 22.5139 16 21.984710000000003 17 21.465860000000003 18 20.9574
		 19 20.58291 20 20.21431 21 19.85164 22 19.4949 23 19.1441 24 18.79928 25 18.46042
		 26 18.12756 27 17.8007 28 17.47985 29 17.16501 30 16.8562 31 16.8562 32 16.8562 33 16.8562
		 34 16.8562 35 16.8562 36 16.8562 37 16.8562;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "B9FC1D2E-49CD-00CB-0C5F-EB9A46504500";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 4.58401 2 9.84416 3 12.99916 4 14.809650000000001
		 5 15.75725 6 16.16954 7 16.19676 8 16.21966 9 16.23866 10 16.25419 11 16.26663 12 16.27639
		 13 16.28384 14 16.28936 15 16.29331 16 16.29605 17 16.29791 18 16.29924 19 16.30008
		 20 16.30095 21 16.30197 22 16.303280000000004 23 16.305 24 16.30727 25 16.3102 26 16.31392
		 27 16.31856 28 16.32422 29 16.33104 30 16.33911 31 16.33911 32 16.33911 33 16.33911
		 34 16.33911 35 16.33911 36 16.33911 37 16.33911;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "6F628642-4210-289F-9F5E-CF8D80059A57";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -62.119910000000004 2 -63.55739 3 -63.663040000000009
		 4 -62.37565 5 -59.688579999999995 6 -55.70071 7 -55.10608 8 -54.49453 9 -53.86677
		 10 -53.22358 11 -52.56572 12 -51.89402 13 -51.20931 14 -50.51247 15 -49.80435 16 -49.08587
		 17 -48.35792 18 -47.62139 19 -47.06393 20 -46.50253 21 -45.93758 22 -45.36945 23 -44.79852
		 24 -44.22514 25 -43.64968 26 -43.072480000000006 27 -42.49388 28 -41.91423 29 -41.33383
		 30 -40.753 31 -40.753 32 -40.753 33 -40.753 34 -40.753 35 -40.753 36 -40.753 37 -40.753;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "C1778D3D-4F13-F457-D41B-4288BF6F5071";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 32.39642 2 35.83899 3 38.9428 4 41.56986
		 5 43.5596 6 44.739680000000007 7 44.82377000000001 8 44.89152 9 44.94264 10 44.97682
		 11 44.99381 12 44.99335 13 44.97519 14 44.93912 15 44.88492 16 44.8124 17 44.72141
		 18 44.61178 19 44.51725 20 44.41212 21 44.29634 22 44.16988 23 44.03271 24 43.88481
		 25 43.72616 26 43.55674 27 43.37655 28 43.18559 29 42.98387 30 42.77139 31 42.77139
		 32 42.77139 33 42.77139 34 42.77139 35 42.77139 36 42.77139 37 42.77139;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "79BDD1E5-477E-1D7A-8646-3194815BD757";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 -19.51504 2 -16.95968 3 -13.77865 4 -9.90953
		 5 -5.34616 6 -0.19126 7 0.50126 8 1.19885 9 1.90075 10 2.60617 11 3.31427 12 4.02419
		 13 4.73504 14 5.44589 15 6.15581 16 6.86383 17 7.56897 18 8.27025 19 8.79307 20 9.31275
		 21 9.82885 22 10.34096 23 10.84866 24 11.35153 25 11.84917 26 12.34117 27 12.82713
		 28 13.30666 29 13.77935 30 14.24485 31 14.24485 32 14.24485 33 14.24485 34 14.24485
		 35 14.24485 36 14.24485 37 14.24485;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "6CC255C4-42A0-8EEA-7AC0-24A3BCB1E85D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "8EC9B1A4-498D-EEDC-53DF-DF8E10BCEE19";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "2D74E297-4F40-61D9-D7E3-BCB696314DA7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 37 44;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "B80CF03F-46BA-11A2-E83C-629C9C73CF4B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "FE91B6B2-429C-FDC4-99CB-8E88FDCDFB8B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "101D2BEB-46EB-2F3E-47F8-E18C00037A6C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "EA8F2BDF-495C-093F-6322-5994F0142A7E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "65489B42-4577-E8BB-D601-4FB184236DA3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "7C12CC73-4387-492D-00C2-FABF41362234";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "B26B9B7E-427B-FE82-E001-2F8F44279424";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "A7137D7D-464F-97AC-619B-EC90B2E27361";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "6A319603-4DC7-5558-6650-9282C45469CA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 37 44;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "9F0D0CC8-4640-04C3-0C63-57A00A7B222F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "125A511A-4092-51E4-3C02-AE8D05CC5F3E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "3F345351-4F8D-BFB0-B138-E9BE86C87BC9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "B531028D-4BF9-A546-43F6-82B285E18756";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "592DA41B-40E2-7FD4-DB1D-2B92C53CBF43";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "B9EF5672-434D-29D7-38C7-339277FEB383";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "FC32EFC6-4F1A-766C-0FA6-FF94609DE22D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "FA7784FF-48B8-E694-B4DD-EB9B03C73AA6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "D1815312-4312-70DD-A73D-51B182578A7C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 37 44;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "FD7957D2-40C5-6A50-672F-97BC5FC312C7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "14A28431-4E2B-1049-3C0F-1B9E1E62342E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "C91AD7D2-4672-379A-18B9-3995AB90DC22";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "BED88C87-4611-16A4-02A6-5E9745713E7E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "6BD06932-4D3B-35BF-0320-31BF2D8105FE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "601FB9DE-4AE0-84C2-E1AF-39B28E54B594";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "2CC00FC2-4972-8A7F-3D87-BAAD15B505BC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "5447E4AC-4A6F-86A6-B72D-15B4EB511757";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "F2087936-4AFB-DF2C-A8F1-89BA9A3B5851";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 37 44;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "B65E94CE-42EB-BF08-E48F-73828159970A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "6D4ED006-4B52-E20F-F0C8-05A9B750E758";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "D5F27DAC-4AA8-CDAA-2359-85A9B32B336E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "28DD2FBF-4AB3-E610-01DA-BAABEA6A5F5C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "C618FD6A-4D84-EC1F-899C-8EB3AD2FA483";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "111B2756-4738-409E-19DC-67865F3A345C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 37 59.999999999999993;
createNode animCurveTA -n "CTRL_Knot_rotateX";
	rename -uid "A5E4A721-458D-2D0E-6897-C4BF14EFA03C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 0 2 1.95 3 3.9 4 5.85 5 7.8 6 9.75 7 10
		 8 10.25 9 10.5 10 10.75 11 11 12 11.25 13 11.5 14 11.75 15 12.000000000000002 16 12.25
		 17 12.5 18 12.75 19 12.27083 20 11.79167 21 11.3125 22 10.83333 23 10.35417 24 9.875
		 25 9.39583 26 8.91667 27 8.4375 28 7.958330000000001 29 7.47917 30 7 31 7 32 7 33 7
		 34 7 35 7 36 7 37 7;
createNode animCurveTA -n "CTRL_Knot_rotateY";
	rename -uid "4C39C8B9-4F3C-35AE-4CB4-35B0F43E23C1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Knot_rotateZ";
	rename -uid "B9E202FF-4772-B278-DAD1-E6998A641E1E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Rope_rotateX";
	rename -uid "C4871A90-4FC0-3E04-BCF8-D7A83480BE8C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 0 2 0.52 3 1.04 4 1.5600000000000003 5 2.08
		 6 2.6 7 2.66667 8 2.73333 9 2.8 10 2.86667 11 2.93333 12 3.0000000000000004 13 3.06667
		 14 3.13333 15 3.2 16 3.26667 17 3.33333 18 3.4 19 3.45 20 3.5 21 3.55 22 3.6 23 3.6500000000000004
		 24 3.7000000000000006 25 3.7499999999999996 26 3.8 27 3.8499999999999996 28 3.9 29 3.95
		 30 4 31 4 32 4 33 4 34 4 35 4 36 4 37 4;
createNode animCurveTA -n "CTRL_Rope_rotateY";
	rename -uid "C8AC0118-4914-A61F-CC12-A68D13BC6F1E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 37 0;
createNode animCurveTA -n "CTRL_Rope_rotateZ";
	rename -uid "44B49083-4A00-3FA8-6D70-DBBC0AE2283A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 37 ".ktv[0:36]"  1 0 2 0.44849999999999995 3 0.89699999999999991
		 4 1.3455 5 1.7939999999999998 6 2.2425 7 2.3000000000000003 8 2.3575 9 2.415 10 2.4725
		 11 2.53 12 2.5875 13 2.645 14 2.7025 15 2.76 16 2.8175 17 2.875 18 2.9325 19 2.97562
		 20 3.01875 21 3.06188 22 3.105 23 3.14812 24 3.19125 25 3.23438 26 3.2775000000000003
		 27 3.32062 28 3.36375 29 3.40688 30 3.45 31 3.45 32 3.45 33 3.45 34 3.45 35 3.45
		 36 3.45 37 3.45;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "8A8245A3-40A4-F136-A9A0-82AA115A65B5";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "EF6E9948-4D39-7744-4827-359D0CC973B6";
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

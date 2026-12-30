//Maya ASCII 2025 scene
//Name: FeiZhe.ma
//Last modified: Tue, Dec 29, 2026 07:41:58 PM
//Codeset: 936
file -rdi 1 -ns "F" -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/FeiZhe.ma";
file -r -ns "F" -dr 1 -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/FeiZhe.ma";
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "3951D2B6-4B94-F342-686B-E9BCFAC29FF1";
createNode transform -s -n "persp";
	rename -uid "3325C539-4B81-7B54-1D36-30B710E187B7";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "7E1B47F0-4CBB-4EE1-310A-9EBDD6C387C2";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "3E140720-4C77-28D8-E526-FAB9F29A1242";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "CC61882F-48D4-E2ED-B3F4-27AB0F82D068";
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
	rename -uid "8F3DC68F-46E8-AFCD-FB76-1BA31F6DCDC7";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "9B017830-4624-4636-412B-F5964E9F1ABA";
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
	rename -uid "2D076837-4EDF-1724-6535-51AA1C639AB8";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "DB58FE55-4088-97C4-27A0-9AB8D5496453";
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
	rename -uid "AD43D333-4E82-19EB-E9F2-FA9176748595";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "33E2CD0A-40DF-B48E-5987-BAB0E8FD1902";
createNode displayLayer -n "defaultLayer";
	rename -uid "0DDA6159-46DF-C83A-584B-B6BC72A393C5";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "EA9DA0B5-4321-B9BA-BCE5-F68AC5A5AFE4";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "0AEE875F-48E1-AF15-1E80-D18099A5FCE2";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "B7280680-490E-3555-887D-3FB6F465281C";
	setAttr -s 126 ".phl";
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
	setAttr ".ed" -type "dataReferenceEdits" 
		"FRN"
		"FRN" 0
		"FRN" 127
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
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Fold_L|F:CTRL_Fold_L.rotateX" 
		"FRN.placeHolderList[10]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Fold_L|F:CTRL_Fold_L.rotateY" 
		"FRN.placeHolderList[11]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Fold_L|F:CTRL_Fold_L.rotateZ" 
		"FRN.placeHolderList[12]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L.rotateX" 
		"FRN.placeHolderList[13]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L.rotateY" 
		"FRN.placeHolderList[14]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L.rotateZ" 
		"FRN.placeHolderList[15]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L.rotateX" 
		"FRN.placeHolderList[16]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L.rotateY" 
		"FRN.placeHolderList[17]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L.rotateZ" 
		"FRN.placeHolderList[18]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L.rotateX" 
		"FRN.placeHolderList[19]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L.rotateY" 
		"FRN.placeHolderList[20]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L.rotateZ" 
		"FRN.placeHolderList[21]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L.rotateX" 
		"FRN.placeHolderList[22]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L.rotateY" 
		"FRN.placeHolderList[23]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L.rotateZ" 
		"FRN.placeHolderList[24]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L.rotateX" 
		"FRN.placeHolderList[25]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L.rotateY" 
		"FRN.placeHolderList[26]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L.rotateZ" 
		"FRN.placeHolderList[27]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L|F:Space_Index3_L|F:CTRL_Index3_L.rotateX" 
		"FRN.placeHolderList[28]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L|F:Space_Index3_L|F:CTRL_Index3_L.rotateY" 
		"FRN.placeHolderList[29]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L|F:Space_Index3_L|F:CTRL_Index3_L.rotateZ" 
		"FRN.placeHolderList[30]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L.rotateX" 
		"FRN.placeHolderList[31]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L.rotateY" 
		"FRN.placeHolderList[32]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L.rotateZ" 
		"FRN.placeHolderList[33]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L.rotateX" 
		"FRN.placeHolderList[34]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L.rotateY" 
		"FRN.placeHolderList[35]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L.rotateZ" 
		"FRN.placeHolderList[36]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L|F:Space_Middle3_L|F:CTRL_Middle3_L.rotateX" 
		"FRN.placeHolderList[37]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L|F:Space_Middle3_L|F:CTRL_Middle3_L.rotateY" 
		"FRN.placeHolderList[38]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L|F:Space_Middle3_L|F:CTRL_Middle3_L.rotateZ" 
		"FRN.placeHolderList[39]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L.rotateX" 
		"FRN.placeHolderList[40]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L.rotateY" 
		"FRN.placeHolderList[41]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L.rotateZ" 
		"FRN.placeHolderList[42]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L.rotateX" 
		"FRN.placeHolderList[43]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L.rotateY" 
		"FRN.placeHolderList[44]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L.rotateZ" 
		"FRN.placeHolderList[45]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L|F:Space_Pinky3_L|F:CTRL_Pinky3_L.rotateX" 
		"FRN.placeHolderList[46]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L|F:Space_Pinky3_L|F:CTRL_Pinky3_L.rotateY" 
		"FRN.placeHolderList[47]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L|F:Space_Pinky3_L|F:CTRL_Pinky3_L.rotateZ" 
		"FRN.placeHolderList[48]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L.rotateX" 
		"FRN.placeHolderList[49]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L.rotateY" 
		"FRN.placeHolderList[50]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L.rotateZ" 
		"FRN.placeHolderList[51]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L.rotateX" 
		"FRN.placeHolderList[52]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L.rotateY" 
		"FRN.placeHolderList[53]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L.rotateZ" 
		"FRN.placeHolderList[54]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L|F:Space_Ring3_L|F:CTRL_Ring3_L.rotateX" 
		"FRN.placeHolderList[55]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L|F:Space_Ring3_L|F:CTRL_Ring3_L.rotateY" 
		"FRN.placeHolderList[56]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L|F:Space_Ring3_L|F:CTRL_Ring3_L.rotateZ" 
		"FRN.placeHolderList[57]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Fold_R|F:CTRL_Fold_R.rotateX" 
		"FRN.placeHolderList[58]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Fold_R|F:CTRL_Fold_R.rotateY" 
		"FRN.placeHolderList[59]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Fold_R|F:CTRL_Fold_R.rotateZ" 
		"FRN.placeHolderList[60]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateX" 
		"FRN.placeHolderList[61]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateY" 
		"FRN.placeHolderList[62]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateZ" 
		"FRN.placeHolderList[63]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateX" 
		"FRN.placeHolderList[64]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateY" 
		"FRN.placeHolderList[65]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateZ" 
		"FRN.placeHolderList[66]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R.rotateX" 
		"FRN.placeHolderList[67]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R.rotateY" 
		"FRN.placeHolderList[68]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R.rotateZ" 
		"FRN.placeHolderList[69]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R.rotateX" 
		"FRN.placeHolderList[70]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R.rotateY" 
		"FRN.placeHolderList[71]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R.rotateZ" 
		"FRN.placeHolderList[72]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R.rotateX" 
		"FRN.placeHolderList[73]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R.rotateY" 
		"FRN.placeHolderList[74]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R.rotateZ" 
		"FRN.placeHolderList[75]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R|F:Space_Index3_R|F:CTRL_Index3_R.rotateX" 
		"FRN.placeHolderList[76]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R|F:Space_Index3_R|F:CTRL_Index3_R.rotateY" 
		"FRN.placeHolderList[77]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R|F:Space_Index3_R|F:CTRL_Index3_R.rotateZ" 
		"FRN.placeHolderList[78]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R.rotateX" 
		"FRN.placeHolderList[79]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R.rotateY" 
		"FRN.placeHolderList[80]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R.rotateZ" 
		"FRN.placeHolderList[81]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R.rotateX" 
		"FRN.placeHolderList[82]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R.rotateY" 
		"FRN.placeHolderList[83]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R.rotateZ" 
		"FRN.placeHolderList[84]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R|F:Space_Middle3_R|F:CTRL_Middle3_R.rotateX" 
		"FRN.placeHolderList[85]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R|F:Space_Middle3_R|F:CTRL_Middle3_R.rotateY" 
		"FRN.placeHolderList[86]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R|F:Space_Middle3_R|F:CTRL_Middle3_R.rotateZ" 
		"FRN.placeHolderList[87]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R.rotateX" 
		"FRN.placeHolderList[88]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R.rotateY" 
		"FRN.placeHolderList[89]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R.rotateZ" 
		"FRN.placeHolderList[90]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R.rotateX" 
		"FRN.placeHolderList[91]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R.rotateY" 
		"FRN.placeHolderList[92]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R.rotateZ" 
		"FRN.placeHolderList[93]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R|F:Space_Pinky3_R|F:CTRL_Pinky3_R.rotateX" 
		"FRN.placeHolderList[94]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R|F:Space_Pinky3_R|F:CTRL_Pinky3_R.rotateY" 
		"FRN.placeHolderList[95]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R|F:Space_Pinky3_R|F:CTRL_Pinky3_R.rotateZ" 
		"FRN.placeHolderList[96]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R.rotateX" 
		"FRN.placeHolderList[97]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R.rotateY" 
		"FRN.placeHolderList[98]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R.rotateZ" 
		"FRN.placeHolderList[99]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R.rotateX" 
		"FRN.placeHolderList[100]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R.rotateY" 
		"FRN.placeHolderList[101]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R.rotateZ" 
		"FRN.placeHolderList[102]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R|F:Space_Ring3_R|F:CTRL_Ring3_R.rotateX" 
		"FRN.placeHolderList[103]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R|F:Space_Ring3_R|F:CTRL_Ring3_R.rotateY" 
		"FRN.placeHolderList[104]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R|F:Space_Ring3_R|F:CTRL_Ring3_R.rotateZ" 
		"FRN.placeHolderList[105]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateX" 
		"FRN.placeHolderList[106]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateY" 
		"FRN.placeHolderList[107]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateZ" 
		"FRN.placeHolderList[108]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateX" 
		"FRN.placeHolderList[109]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateY" 
		"FRN.placeHolderList[110]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateZ" 
		"FRN.placeHolderList[111]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateX" 
		"FRN.placeHolderList[112]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateY" 
		"FRN.placeHolderList[113]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateZ" 
		"FRN.placeHolderList[114]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateX" 
		"FRN.placeHolderList[115]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateY" 
		"FRN.placeHolderList[116]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateZ" 
		"FRN.placeHolderList[117]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateX" 
		"FRN.placeHolderList[118]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateY" 
		"FRN.placeHolderList[119]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateZ" 
		"FRN.placeHolderList[120]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateX" 
		"FRN.placeHolderList[121]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateY" 
		"FRN.placeHolderList[122]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateZ" 
		"FRN.placeHolderList[123]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateX" 
		"FRN.placeHolderList[124]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateY" 
		"FRN.placeHolderList[125]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateZ" 
		"FRN.placeHolderList[126]" "";
lockNode -l 1 ;
createNode animCurveTA -n "CTRL_Hip_rotateX";
	rename -uid "D981B5A5-4E0E-0AA6-D8E1-F9A867FA2FD5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 0 6 0 7 -4.37797 8 -8.71946
		 9 -13.03275 10 -17.33008 11 -21.62622 12 -22.132120000000004 13 -22.29663 14 -22.13729
		 15 -21.62866 16 -20.62533 17 -18.65604 18 -13.93765 19 7.37901 20 123.33541000000001
		 21 142.77162 22 147.63763 23 150.20911 24 151.49415 25 153.46242000000004 26 157.9137
		 27 173.50886 28 260.68841 29 301.63742 30 309.36612 31 311.95880999999997 32 312.86978
		 33 312.91716 34 312.31831999999997 35 311.08201 36 307.27165 37 303.47710000000006
		 38 299.69758 39 295.93207 40 292.17932 41 288.43787 42 292.83112 43 297.2403 44 301.66768
		 45 306.1126 46 311.95752 47 317.83642 48 323.75144 49 329.70409 50 335.6949 51 341.72315
		 52 347.78653 53 353.88087 54 360 55 360 56 360 57 360 58 360 59 360 60 360 61 360
		 62 360 63 360 64 360 65 360 66 360 67 360 68 360 69 360 70 360 71 360 72 360 73 360
		 74 360 75 360 76 360 77 360;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "310438DF-49EE-C5BF-4695-CDAE419D337E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -20 2 -19.84544 3 -19.42592 4 -18.80768
		 5 -18.05696 6 -17.24 7 -16.37769 8 -15.49994 9 -14.68327 10 -13.99692 11 -13.49935
		 12 -11.62225 13 -6.32253 14 2.08678 15 13.29059 16 26.96747 17 42.777830000000009
		 18 60.3073 19 78.41471 20 77.27882 21 56.86388 22 34.96842 23 12.6322 24 -9.83237
		 25 -31.930959999999995 26 -53.217970000000008 27 -72.69527 28 -80.34781 29 -66.03231
		 30 -50.60983 31 -36.97472 32 -25.70685 33 -17.17927 34 -11.71795 35 -9.6315 36 -8.8886
		 37 -8.10718 38 -7.29083 39 -6.44323 40 -5.56813 41 -4.66937 42 -5.72213 43 -6.74136
		 44 -7.72089 45 -8.66684 46 -9.8517 47 -10.97113 48 -12.01672 49 -12.97838 50 -13.844540000000002
		 51 -14.602410000000003 52 -15.2384 53 -15.738610000000001 54 -16.08933 55 -16.36644
		 56 -16.65259 57 -16.94479 58 -17.24 59 -17.53521 60 -17.82741 61 -18.11356 62 -18.39067
		 63 -18.65571 64 -18.90566 65 -19.1375 66 -19.34822 67 -19.5348 68 -19.69423 69 -19.82348
		 70 -19.919530000000005 71 -19.97938 72 -20 73 -20 74 -20 75 -20 76 -20 77 -20;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "14EFFDE1-44D7-605A-81B7-C78F8B1D353F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 0 6 0 7 1.23666 8 2.34701
		 9 3.35781 10 4.31612 11 5.28748 12 5.40812 13 5.48562 14 5.61043 15 5.9196 16 6.63812
		 17 8.27759 18 12.62905 19 33.52507 20 148.96909 21 167.73728 22 171.67352 23 172.86371
		 24 172.58151 25 170.97576 26 166.58508 27 150.9121 28 63.60569 29 22.53063 30 14.69702
		 31 12.00924 32 10.96119 33 10.63337 34 10.65989 35 10.86375 36 11.47713 37 12.03808
		 38 12.54461 39 12.995 40 13.38779 41 13.72173 42 13.32368 43 12.84481 44 12.287230000000001
		 45 11.67035 46 10.77499 47 9.77864 48 8.67911 49 7.4753300000000005 50 6.167930000000001
		 51 4.75972 52 3.25615 53 1.6656800000000003 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0
		 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "3F4B1C7E-410D-BC44-CD02-0D8B52E04587";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 7 2 7 3 7 4 7 5 6.61224 6 5.61224 7 4.2449
		 8 2.7551 9 1.38776 10 0.38776 11 0 12 0 13 0 14 0 15 0 16 0 17 0 18 0 19 0 20 0 21 0
		 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 35 0 36 0 37 0 38 0
		 39 0 40 0 41 0 42 0 43 0 44 0.13773 45 0.51852 46 1.09375 47 1.8148100000000003 48 2.6331
		 49 3.5 50 4.3669 51 5.18519 52 5.90625 53 6.48148 54 6.86227 55 7 56 7 57 7 58 7
		 59 7 60 7 61 7 62 7 63 7 64 7 65 7 66 7 67 7 68 7 69 7 70 7 71 7 72 7 73 7 74 7 75 7
		 76 7 77 7;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "8DD45C54-4A37-9A70-4069-BD84C63D66C8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -6.0000000000000009 2 -5.81856 3 -5.32608
		 4 -4.60032 5 -3.71904 6 -2.76 7 -1.80096 8 -0.91968 9 -0.19392 10 0.29856 11 0.48
		 12 0.48 13 0.48 14 0.48 15 0.48 16 0.48 17 0.48 18 0.48 19 0.48 20 0.48 21 0.48 22 0.48
		 23 0.48 24 0.48 25 0.48 26 0.48 27 0.48 28 0.48 29 0.48 30 0.48 31 0.48 32 0.48 33 0.48
		 34 0.48 35 0.48 36 0.48 37 0.48 38 0.48 39 0.48 40 0.48 41 0.48 42 0.48 43 0.48 44 0.48
		 45 0.45579 46 0.38554 47 0.27278 48 0.12105 49 -0.0661 50 -0.28513 51 -0.5325 52 -0.80466
		 53 -1.0980800000000002 54 -1.4092100000000003 55 -1.7345100000000002 56 -2.07044
		 57 -2.41345 58 -2.76 59 -3.10655 60 -3.44956 61 -3.78549 62 -4.11079 63 -4.42192
		 64 -4.71534 65 -4.9875 66 -5.23487 67 -5.4539 68 -5.64105 69 -5.79278 70 -5.90554
		 71 -5.97579 72 -6.0000000000000009 73 -6.0000000000000009 74 -6.0000000000000009
		 75 -6.0000000000000009 76 -6.0000000000000009 77 -6.0000000000000009;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "9264644E-4F54-4ECA-9D9F-5DAF91C5BECF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "1577674A-46DC-9B4F-A962-7EA72307D95E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -7.7790399999999993 2 -7.76202 3 -7.71698
		 4 -7.65365 5 -7.2784999999999993 6 -6.43794 7 -3.4509 8 -0.40121 9 2.53034 10 5.17107
		 11 7.35 12 7.6500000000000012 13 7.95 14 8.25 15 8.55 16 8.85 17 9.15 18 9.45 19 9.75
		 20 10.05 21 10.35 22 10.65 23 10.95 24 11.6625 25 12.375 26 13.0875 27 13.8 28 14.512500000000001
		 29 15.225000000000001 30 15.937500000000002 31 16.65 32 17.3625 33 18.075 34 18.7875
		 35 19.5 36 21.225 37 22.95 38 24.675 39 26.4 40 28.125 41 29.85 42 27.825 43 25.8
		 44 23.67257 45 21.36428 46 18.28577 47 15.09738 48 11.83436 49 8.53203 50 5.22593
		 51 1.95194 52 -1.2536 53 -4.35377 54 -7.3109900000000012 55 -7.43685 56 -7.45965
		 57 -7.48363 58 -7.50857 59 -7.534250000000001 60 -7.5604099999999992 61 -7.5867399999999989
		 62 -7.61293 63 -7.63863 64 -7.66345 65 -7.6869900000000007 66 -7.7088200000000011
		 67 -7.72851 68 -7.74559 69 -7.7596199999999991 70 -7.77015 71 -7.7767599999999995
		 72 -7.7790399999999993 73 -7.7790399999999993 74 -7.7790399999999993 75 -7.7790399999999993
		 76 -7.7790399999999993 77 -7.7790399999999993;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "94DECACB-4D82-0AAB-3529-C8B42DDDB048";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 25.79189 2 25.53221 3 24.82733 4 23.78843
		 5 22.5459 6 21.21285 7 19.87773 8 18.63939 9 17.6081 10 16.90168 11 16.64 12 16.64
		 13 16.64 14 16.64 15 16.64 16 16.64 17 16.64 18 16.64 19 16.64 20 16.64 21 16.64
		 22 16.64 23 16.64 24 16.64 25 16.64 26 16.64 27 16.64 28 16.64 29 16.64 30 16.64
		 31 16.64 32 16.64 33 16.64 34 16.64 35 16.64 36 16.64 37 16.64 38 16.64 39 16.64
		 40 16.64 41 16.64 42 16.64 43 16.64 44 16.63995 45 16.67426 46 16.7733 47 16.93057
		 48 17.13981 49 17.39527 50 17.69197 51 18.02587 52 18.39392 53 18.79398 54 19.22463
		 55 19.68473 56 20.16586 57 20.65712 58 21.15341 59 21.64968 60 22.140850000000004
		 61 22.62184 62 23.08759 63 23.533030000000004 64 23.953080000000003 65 24.34268 66 24.69677
		 67 25.01029 68 25.27815 69 25.49531 70 25.6567 71 25.75724 72 25.79189 73 25.79189
		 74 25.79189 75 25.79189 76 25.79189 77 25.79189;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "52F41205-471A-6132-DFAC-85A150A702E9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -3.4016400000000004 2 -3.36233 3 -3.25647
		 4 -3.10264 5 -2.75841 6 -2.18582 7 -1.53776 8 -0.93006000000000011 9 -0.44053 10 -0.11782
		 11 0 12 0 13 0 14 0 15 0 16 0 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0
		 28 0 29 0 30 0 31 0 32 0 33 0 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0 43 0 44 -0.04116
		 45 -0.15531 46 -0.32971 47 -0.55263 48 -0.81265 49 -1.0979500000000002 50 -1.39582
		 51 -1.69223 52 -1.97143 53 -2.21573 54 -2.40522 55 -2.5176 56 -2.58451 57 -2.65325
		 58 -2.72316 59 -2.79353 60 -2.86367 61 -2.93283 62 -3.00027 63 -3.06521 64 -3.12685
		 65 -3.18439 66 -3.237 67 -3.28383 68 -3.3240300000000005 69 -3.35675 70 -3.38115
		 71 -3.39638 72 -3.4016400000000004 73 -3.4016400000000004 74 -3.4016400000000004
		 75 -3.4016400000000004 76 -3.4016400000000004 77 -3.4016400000000004;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "9C8DFC98-4B99-9405-A9B0-53A71BE89E4D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "FAA4F1F3-477F-D9E0-58A6-CEABD81E2BAB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -15.73333 2 -20.32222 3 -28.84444 4 -33.43333
		 5 -30.14084 6 -21.81859 7 -10.47199 8 2.29138 9 14.15432 10 23.21898 11 27.56747
		 12 27.61653 13 27.0624 14 26.89867 15 27.28267 16 28.43467 17 29.26667 18 28.43467
		 19 27.28267 20 26.89867 21 27.28267 22 28.43467 23 29.26667 24 28.43467 25 27.28267
		 26 26.89867 27 27.28267 28 28.43467 29 29.26667 30 28.43467 31 27.28267 32 26.89867
		 33 27.28267 34 28.43467 35 29.26667 36 28.43467 37 27.28267 38 26.89867 39 27.28267
		 40 28.43467 41 29.26667 42 28.43467 43 26.45067 44 23.29925 45 19.2963 46 15.48542
		 47 11.67407 48 7.34884 49 2.76667 50 -1.81551 51 -6.14074 52 -11.48608 53 -18.18459
		 54 -24.56332 55 -28.94933 56 -30.48333 57 -30.23493 58 -29.54342 59 -28.48936 60 -27.15334
		 61 -25.6159 62 -23.95762 63 -22.25905 64 -20.60077 65 -19.06333 66 -17.7273 67 -16.67325
		 68 -15.98174 69 -15.73333 70 -15.73333 71 -15.73333 72 -15.73333 73 -15.73333 74 -15.73333
		 75 -15.73333 76 -15.73333 77 -15.73333;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "293805B7-4B5B-7B65-2C69-5DA7F4179138";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0.14 3 0.52 4 1.08 5 1.76 6 2.5 7 3.24
		 8 3.92 9 4.48 10 4.86 11 5 12 5 13 5 14 5 15 5 16 5 17 5 18 5 19 5 20 5 21 5 22 5
		 23 5 24 5 25 5 26 5 27 5 28 5 29 5 30 5 31 5 32 5 33 5 34 5 35 5 36 5 37 5 38 5 39 5
		 40 5 41 5 42 5 43 5 44 5 45 4.98132 46 4.92711 47 4.84011 48 4.72303 49 4.57863 50 4.40962
		 51 4.21875 52 4.00875 53 3.78234 54 3.54227 55 3.29127 56 3.03207 57 2.7674 58 2.5
		 59 2.2326 60 1.96793 61 1.70873 62 1.45773 63 1.21766 64 0.99125 65 0.78125 66 0.59038
		 67 0.42137 68 0.27697 69 0.15989 70 0.07289 71 0.01868 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "190F9527-4FC2-7000-2861-1CA7B85AB635";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -41.675360000000005 2 -46.77774 3 -55.46618
		 4 -59.960130000000007 5 -54.51038 6 -39.77852 7 -27.07334 8 -26.3595 9 -38.84181
		 10 -51.38004 11 -61.5057 12 -52.90573 13 -30.11591 14 -1.8397200000000002 15 26.4607
		 16 49.28783 17 57.93958 18 49.28783 19 26.4607 20 -1.8397200000000002 21 -30.11591
		 22 -52.90573 23 -61.5057 24 -52.90573 25 -30.11591 26 -1.8397200000000002 27 26.4607
		 28 49.28783 29 57.93958 30 49.28783 31 26.4607 32 -1.8397200000000002 33 -30.11591
		 34 -52.90573 35 -61.5057 36 -52.90573 37 -30.11591 38 -1.8397200000000002 39 26.4607
		 40 49.28783 41 57.93958 42 49.28783 43 26.4607 44 -2.0294 45 -29.11963 46 -48.23831
		 47 -58.570649999999993 48 -56.22797 49 -41.5162 50 -30.348499999999998 51 -29.148020000000002
		 52 -34.80579 53 -43.01089 54 -50.35395 55 -55.18127 56 -56.73951 57 -56.54032 58 -55.90112
		 59 -54.89803 60 -53.60578 61 -52.09735 62 -50.4446 63 -48.72004 64 -46.99941 65 -45.36487
		 66 -43.907940000000011 67 -42.73097 68 -41.94531 69 -41.6643 70 -41.67039 71 -41.67410000000001
		 72 -41.675360000000005 73 -41.675360000000005 74 -41.675360000000005 75 -41.675360000000005
		 76 -41.675360000000005 77 -41.675360000000005;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "823CF2D6-4E71-D7CC-1B74-CEB0244BA9C1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 25.05393 2 26.26934 3 28.4738 4 29.32573
		 5 27.41041 6 23.62495 7 19.92466 8 18.22514 9 18.23366 10 17.19072 11 17.60229 12 17.10847
		 13 15.83449 14 14.327749999999998 15 12.82032 16 11.55201 17 11.06584 18 11.55201
		 19 12.82032 20 14.327749999999998 21 15.83449 22 17.10847 23 17.60229 24 17.10847
		 25 15.83449 26 14.327749999999998 27 12.82032 28 11.55201 29 11.06584 30 11.55201
		 31 12.82032 32 14.327749999999998 33 15.83449 34 17.10847 35 17.60229 36 17.10847
		 37 15.83449 38 14.327749999999998 39 12.82032 40 11.55201 41 11.06584 42 11.55201
		 43 12.82032 44 14.33771 45 15.80018 46 16.95145 47 19.51035 48 20.99466 49 19.20248
		 50 18.20827 51 18.71037 52 20.1703 53 21.96854 54 23.75997 55 25.33018 56 26.10986
		 57 26.33707 58 26.42704 59 26.403260000000003 60 26.28978 61 26.11035 62 25.88783
		 63 25.64407 64 25.3999 65 25.17549 66 24.99071 67 24.8656 68 24.82062 69 24.87668
		 70 24.97314 71 25.03323 72 25.05393 73 25.05393 74 25.05393 75 25.05393 76 25.05393
		 77 25.05393;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "A4094AFF-4665-D965-36FB-EA9239C210CC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 16.27117 2 18.01421 3 20.640490000000003
		 4 21.73354 5 21.58313 6 21.32898 7 18.51108 8 13.91232 9 10.78957 10 6.16061 11 6.00753
		 12 6.10626 13 6.22876 14 6.18676 15 6.1093 16 5.88768 17 5.74224 18 5.88768 19 6.1093
		 20 6.18676 21 6.22876 22 6.10626 23 6.00753 24 6.10626 25 6.22876 26 6.18676 27 6.1093
		 28 5.88768 29 5.74224 30 5.88768 31 6.1093 32 6.18676 33 6.22876 34 6.10626 35 6.00753
		 36 6.10626 37 6.22876 38 6.18676 39 6.1093 40 5.88768 41 5.74224 42 5.88768 43 6.1093
		 44 6.18562 45 6.22828 46 6.22195 47 9.97583 48 13.46349 49 13.33663 50 14.062200000000002
		 51 16.18019 52 17.83541 53 18.54827 54 19.21017 55 20.13743 56 20.57949 57 20.56591
		 58 20.43658 59 20.20432 60 19.88141 61 19.48113 62 19.01896 63 18.51368 64 17.98836
		 65 17.47137 66 16.99712 67 16.60606 68 16.34308 69 16.25358 70 16.26313 71 16.26911
		 72 16.27117 73 16.27117 74 16.27117 75 16.27117 76 16.27117 77 16.27117;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "C262C891-463E-5297-C8EC-6E87CE2582C0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 62.38158 2 72.18327 3 88.03644 4 96.05268
		 5 98.20445 6 94.86478 7 74.89329 8 49.08052 9 28.94895 10 3.1186300000000005 11 3.00911
		 12 3.10676 13 3.20292 14 3.21961 15 3.17178 16 3.02278 17 2.89349 18 3.02278 19 3.17178
		 20 3.21961 21 3.20292 22 3.10676 23 3.00911 24 3.10676 25 3.20292 26 3.21961 27 3.17178
		 28 3.02278 29 2.89349 30 3.02278 31 3.17178 32 3.21961 33 3.20292 34 3.10676 35 3.00911
		 36 3.10676 37 3.20292 38 3.21961 39 3.17178 40 3.02278 41 2.89349 42 3.02278 43 3.17178
		 44 3.21969 45 3.20471 46 3.13959 47 18.48632 48 39.12477 49 45.66692 50 51.90442
		 51 64.42709 52 75.15065 53 80.52546 54 84.39892 55 89.77867 56 92.28115 57 91.71017
		 58 90.37627 59 88.40626 60 85.92028 61 83.03525 62 79.86897 63 76.54517 64 73.19982
		 65 69.98813 66 67.09094 67 64.71731 68 63.09901 69 62.47199 70 62.42288 71 62.39218
		 72 62.38158 73 62.38158 74 62.38158 75 62.38158 76 62.38158 77 62.38158;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "AC99841C-4405-0A78-E694-2C81A32B6661";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 11.44598 2 14.812709999999997 3 20.49189
		 4 23.21342 5 22.02662 6 19.042670000000005 7 13.693 8 6.92658 9 2.87284 10 0.04929
		 11 0.057760000000000006 12 0.05035 13 0.04037 14 0.0382 15 0.044 16 0.05684 17 0.06438
		 18 0.05684 19 0.044 20 0.0382 21 0.04037 22 0.05035 23 0.057760000000000006 24 0.05035
		 25 0.04037 26 0.0382 27 0.044 28 0.05684 29 0.06438 30 0.05684 31 0.044 32 0.0382
		 33 0.04037 34 0.05035 35 0.057760000000000006 36 0.05035 37 0.04037 38 0.0382 39 0.044
		 40 0.05684 41 0.06438 42 0.05684 43 0.044 44 0.03819 45 0.04014 46 0.04733 47 1.6863700000000001
		 48 6.19744 49 6.7089 50 7.77664 51 11.051 52 14.21034 53 16.35484 54 18.40851 55 20.621190000000002
		 56 21.51384 57 21.37064 58 20.96372 59 20.32787 60 19.49832 61 18.513640000000002
		 62 17.41753 63 16.2596 64 15.095529999999998 65 13.98669 66 12.99927 67 12.20296
		 68 11.66891 69 11.46706 70 11.45562 71 11.44845 72 11.44598 73 11.44598 74 11.44598
		 75 11.44598 76 11.44598 77 11.44598;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "364615FB-4D5F-9098-5D88-D78B405908B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -17.892 2 -19.30998 3 -20.27637 4 -20.02537
		 5 -18.29411 6 -16.74488 7 -17.01929 8 -14.2493 9 -10.15236 10 -0.98790000000000011
		 11 -1.18507 12 -1.01174 13 -0.79278 14 -0.74684 15 -0.87105 16 -1.16288 17 -1.35256
		 18 -1.16288 19 -0.87105 20 -0.74684 21 -0.79278 22 -1.01174 23 -1.18507 24 -1.01174
		 25 -0.79278 26 -0.74684 27 -0.87105 28 -1.16288 29 -1.35256 30 -1.16288 31 -0.87105
		 32 -0.74684 33 -0.79278 34 -1.01174 35 -1.18507 36 -1.01174 37 -0.79278 38 -0.74684
		 39 -0.87105 40 -1.16288 41 -1.35256 42 -1.16288 43 -0.87105 44 -0.7466 45 -0.78798
		 46 -0.94394 47 -9.06354 48 -16.1855 49 -14.91393 50 -15.037770000000002 51 -16.62424
		 52 -17.58011 53 -18.41405 54 -19.38503 55 -19.80451 56 -19.79642 57 -19.85793 58 -19.92936
		 59 -19.9867 60 -20.00396 61 -19.95786 62 -19.83171 63 -19.618710000000004 64 -19.3247
		 65 -18.97051 66 -18.59333 67 -18.24585 68 -17.99153 69 -17.89393 70 -17.8929 71 -17.89223
		 72 -17.892 73 -17.892 74 -17.892 75 -17.892 76 -17.892 77 -17.892;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "59AF34E5-4015-0E1C-A613-F7B300266BE1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -16.01877 2 -20.3903 3 -26.87505 4 -30.06931
		 5 -35.87887 6 -43.75135 7 -37.32355 8 -19.54802 9 0.89968 10 26.35966 11 31.18435
		 12 26.46018 13 14.17915 14 0.15891 15 -13.51822 16 -25.06165 17 -29.396709999999995
		 18 -25.06165 19 -13.51822 20 0.15891 21 14.17915 22 26.46018 23 31.18435 24 26.46018
		 25 14.17915 26 0.15891 27 -13.51822 28 -25.06165 29 -29.396709999999995 30 -25.06165
		 31 -13.51822 32 0.15891 33 14.17915 34 26.46018 35 31.18435 36 26.46018 37 14.17915
		 38 0.15891 39 -13.51822 40 -25.06165 41 -29.396709999999995 42 -25.06165 43 -13.51822
		 44 0.35268 45 14.26898 46 25.79443 47 21.51248 48 4.51218 49 -8.61404 50 -18.58948
		 51 -28.00216 52 -32.45597 53 -31.3341 54 -29.473550000000003 55 -30.18714 56 -30.836900000000004
		 57 -30.369700000000005 58 -29.629350000000002 59 -28.654790000000002 60 -27.47934
		 61 -26.13624 62 -24.66301 63 -23.10517 64 -21.519430000000003 65 -19.97657 66 -18.5635
		 67 -17.38323 68 -16.55045 69 -16.1804 70 -16.09246 71 -16.03765 72 -16.01877 73 -16.01877
		 74 -16.01877 75 -16.01877 76 -16.01877 77 -16.01877;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "DD50F4DF-4C6F-9D4E-4E97-6EA6DBE662A9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 8.81262 2 9.2178 3 9.97721 4 10.49457
		 5 8.76704 6 5.30235 7 5.75951 8 9.76994 9 12.79079 10 10.5329 11 9.38288 12 10.42597
		 13 12.29914 14 12.29188 15 9.33738 16 5.02989 17 3.07215 18 5.02989 19 9.33738 20 12.29188
		 21 12.29914 22 10.42597 23 9.38288 24 10.42597 25 12.29914 26 12.29188 27 9.33738
		 28 5.02989 29 3.07215 30 5.02989 31 9.33738 32 12.29188 33 12.29914 34 10.42597 35 9.38288
		 36 10.42597 37 12.29914 38 12.29188 39 9.33738 40 5.02989 41 3.07215 42 5.02989 43 9.33738
		 44 12.30159 45 12.33159 46 10.90945 47 12.7672 48 14.90529 49 13.04007 50 10.70943
		 51 8.78572 52 8.46447 53 9.72167 54 11.06188 55 11.50099 56 11.39721 57 11.25781
		 58 11.10131 59 10.92521 60 10.72874 61 10.5134 62 10.283170000000002 63 10.04424
		 64 9.80458 65 9.57334 66 9.36033 67 9.17541 68 9.0282 69 8.92793 70 8.86522 71 8.82611
		 72 8.81262 73 8.81262 74 8.81262 75 8.81262 76 8.81262 77 8.81262;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "F8A90162-41FF-F0EB-EBDF-A9BB0EC0E6C2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 3.42672 2 4.2074 3 5.1603 4 5.30715 5 4.1764300000000008
		 6 2.55988 7 0.3971 8 -0.73257 9 2.12156 10 4.53548 11 6.2405 12 4.90695 13 0.75702
		 14 -5.21201 15 -10.92 16 -14.16247 17 -14.89142 18 -14.16247 19 -10.92 20 -5.21201
		 21 0.75702 22 4.90695 23 6.2405 24 4.90695 25 0.75702 26 -5.21201 27 -10.92 28 -14.16247
		 29 -14.89142 30 -14.16247 31 -10.92 32 -5.21201 33 0.75702 34 4.90695 35 6.2405 36 4.90695
		 37 0.75702 38 -5.21201 39 -10.92 40 -14.16247 41 -14.89142 42 -14.16247 43 -10.92
		 44 -5.16966 45 0.55244 46 4.01966 47 7.08677 48 6.49283 49 2.40279 50 0.02561 51 -0.06635
		 52 0.89968 53 2.0815700000000006 54 3.22029 55 3.8932299999999995 56 4.13384 57 4.25001
		 58 4.32961 59 4.37037 60 4.37005 61 4.32764 62 4.24432 63 4.12427 64 3.9754300000000002
		 65 3.8101300000000005 66 3.6455300000000004 67 3.5035 68 3.40937 69 3.3890300000000004
		 70 3.40964 71 3.42236 72 3.42672 73 3.42672 74 3.42672 75 3.42672 76 3.42672 77 3.42672;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "D51C0265-42D7-EC56-DF8A-30966B8D983A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -4.56883 2 -4.29686 3 -3.55409 4 -2.44639
		 5 -3.11349 6 -6.76941 7 -12.50811 8 -18.17045 9 -16.67983 10 -11.00417 11 -6.4864500000000005
		 12 -6.4864500000000005 13 -6.4864500000000005 14 -6.4864500000000005 15 -6.4864500000000005
		 16 -6.4864500000000005 17 -6.4864500000000005 18 -6.4864500000000005 19 -6.4864500000000005
		 20 -6.4864500000000005 21 -6.4864500000000005 22 -6.4864500000000005 23 -6.4864500000000005
		 24 -6.4864500000000005 25 -6.4864500000000005 26 -6.4864500000000005 27 -6.4864500000000005
		 28 -6.4864500000000005 29 -6.4864500000000005 30 -6.4864500000000005 31 -6.4864500000000005
		 32 -6.4864500000000005 33 -6.4864500000000005 34 -6.4864500000000005 35 -6.4864500000000005
		 36 -6.4864500000000005 37 -6.4864500000000005 38 -6.4864500000000005 39 -6.4864500000000005
		 40 -6.4864500000000005 41 -6.4864500000000005 42 -6.4864500000000005 43 -6.4864500000000005
		 44 -8.31272 45 -11.88781 46 -14.99973 47 -16.82451 48 -16.84649 49 -14.18839 50 -9.90146
		 51 -6.08141 52 -2.7523400000000002 53 0.05007 54 1.82758 55 2.1159 56 1.56279 57 1.00361
		 58 0.44411 59 -0.11021 60 -0.65403 61 -1.18218 62 -1.6896600000000002 63 -2.17155
		 64 -2.62304 65 -3.03935 66 -3.41576 67 -3.74753 68 -4.02992 69 -4.25814 70 -4.42735
		 71 -4.5326 72 -4.56883 73 -4.56883 74 -4.56883 75 -4.56883 76 -4.56883 77 -4.56883;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "CF755C1F-433C-EC77-C720-13BE2E14F442";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -35.92377 2 -36.35124 3 -37.50971 4 -39.21234
		 5 -34.11275 6 -17.20675 7 8.03452 8 23.88391 9 30.972730000000002 10 37.60645 11 40.3863
		 12 40.3863 13 40.3863 14 40.3863 15 40.3863 16 40.3863 17 40.3863 18 40.3863 19 40.3863
		 20 40.3863 21 40.3863 22 40.3863 23 40.3863 24 40.3863 25 40.3863 26 40.3863 27 40.3863
		 28 40.3863 29 40.3863 30 40.3863 31 40.3863 32 40.3863 33 40.3863 34 40.3863 35 40.3863
		 36 40.3863 37 40.3863 38 40.3863 39 40.3863 40 40.3863 41 40.3863 42 40.3863 43 40.3863
		 44 39.30151 45 36.29292 46 32.07987 47 27.60784 48 23.09383 49 15.959550000000002
		 50 2.61914 51 -13.44468 52 -27.24443 53 -37.54273 54 -44.01792 55 -45.88755 56 -45.10868
		 57 -44.312460000000009 58 -43.50706 59 -42.70064 60 -41.90144 61 -41.11773 62 -40.35781
		 63 -39.63006 64 -38.94287 65 -38.30469 66 -37.72399 67 -37.20929 68 -36.7691 69 -36.41195
		 70 -36.14636 71 -35.98082 72 -35.92377 73 -35.92377 74 -35.92377 75 -35.92377 76 -35.92377
		 77 -35.92377;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "6F0BFC0F-4EC2-5CDF-58A1-6383628018E5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -33.87855 2 -33.89897 3 -33.96191 4 -34.07523
		 5 -34.33691 6 -33.47751 7 -35.71489 8 -43.1905 9 -37.69847 10 -23.55094 11 -13.76731
		 12 -13.76731 13 -13.76731 14 -13.76731 15 -13.76731 16 -13.76731 17 -13.76731 18 -13.76731
		 19 -13.76731 20 -13.76731 21 -13.76731 22 -13.76731 23 -13.76731 24 -13.76731 25 -13.76731
		 26 -13.76731 27 -13.76731 28 -13.76731 29 -13.76731 30 -13.76731 31 -13.76731 32 -13.76731
		 33 -13.76731 34 -13.76731 35 -13.76731 36 -13.76731 37 -13.76731 38 -13.76731 39 -13.76731
		 40 -13.76731 41 -13.76731 42 -13.76731 43 -13.76731 44 -17.69699 45 -25.96331 46 -34.29966
		 47 -40.45271 48 -42.50206 49 -39.1705 50 -34.41356 51 -33.0999 52 -33.96226 53 -34.80681
		 54 -34.95435 55 -34.78911 56 -34.68119 57 -34.57812 58 -34.48105 59 -34.39083 60 -34.30805
		 61 -34.23308 62 -34.16606 63 -34.10696 64 -34.0556 65 -34.01167 66 -33.97479 67 -33.94451
		 68 -33.92039 69 -33.902 70 -33.88900000000001 71 -33.88119 72 -33.87855 73 -33.87855
		 74 -33.87855 75 -33.87855 76 -33.87855 77 -33.87855;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "0F5C450E-445B-1C12-2942-D2BF3957AC0B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -65.03615 2 -64.39182 3 -62.64105 4 -60.06268
		 5 -74.21075 6 -93.2894 7 -76.13159 8 -30.53132 9 -4.18158 10 0.49856000000000006
		 11 0.33199 12 0.33199 13 0.33199 14 0.33199 15 0.33199 16 0.33199 17 0.33199 18 0.33199
		 19 0.33199 20 0.33199 21 0.33199 22 0.33199 23 0.33199 24 0.33199 25 0.33199 26 0.33199
		 27 0.33199 28 0.33199 29 0.33199 30 0.33199 31 0.33199 32 0.33199 33 0.33199 34 0.33199
		 35 0.33199 36 0.33199 37 0.33199 38 0.33199 39 0.33199 40 0.33199 41 0.33199 42 0.33199
		 43 0.33199 44 0.45875 45 0.37463 46 -1.8206600000000002 47 -9.81771 48 -27.71201
		 49 -54.680640000000004 50 -79.56139 51 -91.24583 52 -87.27365 53 -71.36339 54 -55.53711
		 55 -50.11135 56 -51.24662 57 -52.41637 58 -53.60815 59 -54.80897 60 -56.00543 61 -57.18378
		 62 -58.3301 63 -59.4304 64 -60.470740000000006 65 -61.43735 66 -62.31671 67 -63.09558
		 68 -63.760980000000011 69 -64.30022 70 -64.70078 71 -64.95023 72 -65.03615 73 -65.03615
		 74 -65.03615 75 -65.03615 76 -65.03615 77 -65.03615;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "C19BB760-4551-D262-4782-0593FBE0F813";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -60.94797 2 -60.89655 3 -60.736880000000006
		 4 -60.447799999999994 5 -59.85526 6 -49.81265 7 -33.06687 8 -17.11971 9 -3.83521
		 10 0.78313 11 0.74309 12 0.74309 13 0.74309 14 0.74309 15 0.74309 16 0.74309 17 0.74309
		 18 0.74309 19 0.74309 20 0.74309 21 0.74309 22 0.74309 23 0.74309 24 0.74309 25 0.74309
		 26 0.74309 27 0.74309 28 0.74309 29 0.74309 30 0.74309 31 0.74309 32 0.74309 33 0.74309
		 34 0.74309 35 0.74309 36 0.74309 37 0.74309 38 0.74309 39 0.74309 40 0.74309 41 0.74309
		 42 0.74309 43 0.74309 44 0.88648 45 0.53779 46 -1.9051000000000002 47 -7.57384 48 -16.12895
		 49 -25.697790000000005 50 -35.29897 51 -45.51619 52 -54.63711 53 -59.367650000000005
		 54 -59.36651 55 -58.68393 56 -58.94122 57 -59.19033 58 -59.427899999999994 59 -59.651180000000004
		 60 -59.858 61 -60.04678 62 -60.216560000000008 63 -60.36690999999999 64 -60.497890000000005
		 65 -60.609999999999992 66 -60.70407 67 -60.781150000000004 68 -60.842380000000006
		 69 -60.88892 70 -60.921690000000005 71 -60.94134 72 -60.94797 73 -60.94797 74 -60.94797
		 75 -60.94797 76 -60.94797 77 -60.94797;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "1973EA59-419D-419D-A3DB-A59BBE68B997";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 94.5852 2 93.93324 3 92.16255 4 89.55647
		 5 105.45628 6 132.65486 7 138.48156 8 122.24629000000002 9 94.95261 10 64.96058 11 48.14519
		 12 48.14519 13 48.14519 14 48.14519 15 48.14519 16 48.14519 17 48.14519 18 48.14519
		 19 48.14519 20 48.14519 21 48.14519 22 48.14519 23 48.14519 24 48.14519 25 48.14519
		 26 48.14519 27 48.14519 28 48.14519 29 48.14519 30 48.14519 31 48.14519 32 48.14519
		 33 48.14519 34 48.14519 35 48.14519 36 48.14519 37 48.14519 38 48.14519 39 48.14519
		 40 48.14519 41 48.14519 42 48.14519 43 48.14519 44 54.72031 45 69.71841 46 87.40417
		 47 104.75874 48 120.25161 49 132.38993 50 138.17226 51 135.36597 52 123.10838000000001
		 53 103.11521 54 85.46033 55 79.49599 56 80.64529 57 81.82879 58 83.03399 59 84.24787000000002
		 60 85.45701 61 86.64765 62 87.80585 63 88.91757 64 89.96882 65 90.94573 66 91.83464
		 67 92.62214 68 93.29509 69 93.84056 70 94.24583 71 94.49825 72 94.5852 73 94.5852
		 74 94.5852 75 94.5852 76 94.5852 77 94.5852;
createNode animCurveTA -n "CTRL_Wrist_L_rotateX";
	rename -uid "CF5CF17D-48E5-DEBA-8DD2-309D483BB74D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 0 6 0 7 -0.624 8 -2.112
		 9 -3.8880000000000003 10 -5.376 11 -6.0000000000000009 12 -5.376 13 -3.8880000000000003
		 14 -2.112 15 -0.624 16 0 17 0 18 0 19 -0.624 20 -2.112 21 -3.8880000000000003 22 -5.376
		 23 -6.0000000000000009 24 -5.376 25 -3.8880000000000003 26 -2.112 27 -0.624 28 0
		 29 0 30 0 31 -0.624 32 -2.112 33 -3.8880000000000003 34 -5.376 35 -6.0000000000000009
		 36 -5.376 37 -3.8880000000000003 38 -2.112 39 -0.624 40 0 41 0 42 0 43 0 44 0 45 0
		 46 0 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0
		 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Wrist_L_rotateY";
	rename -uid "8F23832A-420E-BB3A-64CB-E88620AEF7F5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 1.8148100000000003 3 5.18519 4 7 5 6.8040000000000012
		 6 6.272 7 5.488 8 4.536 9 3.5 10 2.464 11 1.512 12 0.728 13 0.196 14 0 15 0 16 0
		 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0
		 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0 43 0 44 0 45 0 46 0 47 0 48 0 49 0 50 0
		 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Wrist_L_rotateZ";
	rename -uid "1825329B-4FDD-8177-A0D6-769928332273";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0.832 8 2.816
		 9 5.184 10 7.168 11 8 12 7.168 13 6.016 14 5.632 15 6.016 16 7.168 17 8 18 7.168
		 19 6.016 20 5.632 21 6.016 22 7.168 23 8 24 7.168 25 6.016 26 5.632 27 6.016 28 7.168
		 29 8 30 7.168 31 6.016 32 5.632 33 6.016 34 7.168 35 8 36 7.168 37 6.016 38 5.632
		 39 6.016 40 7.168 41 8 42 7.168 43 5.184 44 2.816 45 0.832 46 0 47 0 48 0 49 0 50 0
		 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "57EDEED5-4635-B746-87C4-54A1784BE31C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "B5ED5B5E-40C0-8E97-ABB9-A5AF9E927066";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "7AAEEEEE-4C5C-52C5-09FC-16ACC021A0CE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -26.4 77 -26.4;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "74186393-417C-5C3F-2EFA-53BBC025680A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "E43236ED-4CE5-B0B9-35EB-D7824F69E30A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "20B5D050-4EC6-CB97-9C20-7AA3810EF5F3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 77 -34.8;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "B92FDA37-40E4-C7F8-F694-E993021A9D1F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "158A6783-487A-A443-B7D1-16829739CD8E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "089E8FF7-469B-6159-F324-7094FEE128E5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 77 -34.8;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "80988C48-4B12-BD27-A901-06B849472E6D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "844A5181-4C91-3DC0-ACC1-5C91B51320A2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "8BF7C059-4D9E-70F7-F863-55950BAD24C9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -26.4 77 -26.4;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "8FD250B0-460E-37E5-7C4F-5994F501A07C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "D12FFEF7-4B09-86FF-CE09-6D8D6CDF24D2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "E2C389A2-42F9-06E8-65C6-07AE65B64631";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 77 -34.8;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "F97A1F49-4A6B-C865-5A85-9A9871AFE8BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "BD3B7DE2-411A-2914-405D-4DBE8CE3F8F8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "EA4361B2-4075-D1E8-048E-3B9D311CF82E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 77 -34.8;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "C954A6E5-4D85-2223-8B5F-2798BE6E7E89";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "754B36CF-47B4-9B6D-74D1-8BB79E3CD01A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "B82E74F6-4374-86BA-B1C3-21B84FF5A815";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -26.4 77 -26.4;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "653CB9B1-467D-3B8D-E58B-458EFAE0FDE2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "B25E0F1D-41C0-090B-6D3B-E390CA375CC1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "C047B4EF-4EBF-7E09-1EA4-95B4CA563AAC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 77 -34.8;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "EA33C798-45A4-B13B-F3B8-298A382AAEE4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "B72D17D0-4413-DE3E-E846-DD9E614482FD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "DEC829D5-4466-4DDC-50D9-4DA046591D23";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 77 -34.8;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "B9240DCF-48F9-3F0B-EF59-22BF41E56913";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "40A545DA-460A-B20C-C3FE-768D70CF4FEC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "2B399546-4D7B-37C4-701B-E0B29427B0EC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -26.4 77 -26.4;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "4156D115-426B-CD23-C643-61A622A90D5A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "FDDC7B41-4ADE-F1D8-D88E-3EB9022B63A5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "84A18C80-441B-7F1A-0647-0C9AAE563AD3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 77 -34.8;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "5E88411E-4391-389A-2D67-62BEF291C387";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "407B304C-489A-5F9B-8AB3-CEACE1AD395A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "4C7E8F15-42EF-2D02-1F15-9D8C6E2E383B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 77 -34.8;
createNode animCurveTA -n "CTRL_Fold_L_rotateX";
	rename -uid "45C0494A-4A90-7CA7-F525-288AC13C6695";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 -0.66472 6 -2.37901 7 -4.7230300000000005
		 8 -7.2769700000000013 9 -9.62099 10 -11.33528 11 -12.000000000000002 12 -12.000000000000002
		 13 -12.000000000000002 14 -12.000000000000002 15 -12.000000000000002 16 -12.000000000000002
		 17 -12.000000000000002 18 -12.000000000000002 19 -12.000000000000002 20 -12.000000000000002
		 21 -12.000000000000002 22 -12.000000000000002 23 -12.000000000000002 24 -12.000000000000002
		 25 -12.000000000000002 26 -12.000000000000002 27 -12.000000000000002 28 -12.000000000000002
		 29 -12.000000000000002 30 -12.000000000000002 31 -12.000000000000002 32 -12.000000000000002
		 33 -12.000000000000002 34 -12.000000000000002 35 -12.000000000000002 36 -12.000000000000002
		 37 -12.000000000000002 38 -12.000000000000002 39 -12.000000000000002 40 -12.000000000000002
		 41 -12.000000000000002 42 -12.000000000000002 43 -12.000000000000002 44 -11.76389
		 45 -11.11111 46 -10.125 47 -8.88889 48 -7.48611 49 -6.0000000000000009 50 -4.51389
		 51 -3.11111 52 -1.8749999999999998 53 -0.88889 54 -0.23610999999999996 55 0 56 0
		 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0
		 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Fold_L_rotateY";
	rename -uid "393B3360-4584-7288-1CCE-3C9E99DFB7D1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Fold_L_rotateZ";
	rename -uid "D98A713C-4F85-1E30-D5C5-23B4C3FAE07D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 10 2 10 3 10 4 10 5 10.66472 6 12.37901
		 7 14.72303 8 17.27697 9 19.62099 10 21.33528 11 22 12 22 13 22 14 22 15 22 16 22
		 17 22 18 22 19 22 20 22 21 22 22 22 23 22 24 22 25 22 26 22 27 22 28 22 29 22 30 22
		 31 22 32 22 33 22 34 22 35 22 36 22 37 22 38 22 39 22 40 22 41 22 42 22 43 22 44 21.76389
		 45 21.11111 46 20.125 47 18.88889 48 17.48611 49 16 50 14.51389 51 13.11111 52 11.875
		 53 10.88889 54 10.23611 55 10 56 10 57 10 58 10 59 10 60 10 61 10 62 10 63 10 64 10
		 65 10 66 10 67 10 68 10 69 10 70 10 71 10 72 10 73 10 74 10 75 10 76 10 77 10;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "5F93675E-4E81-A29D-CD4D-3B9973147E3B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -16.92562 2 -20.94541 3 -25.89741 4 -26.85321
		 5 -32.51265 6 -44.66096000000001 7 -42.26351 8 -20.048290000000005 9 12.708200000000001
		 10 45.13712 11 55.02385000000001 12 46.30655 13 23.38805 14 -4.92896 15 -33.20615
		 16 -55.92075 17 -64.46699 18 -55.92075 19 -33.20615 20 -4.92896 21 23.38805 22 46.30655
		 23 55.02385000000001 24 46.30655 25 23.38805 26 -4.92896 27 -33.20615 28 -55.92075
		 29 -64.46699 30 -55.92075 31 -33.20615 32 -4.92896 33 23.38805 34 46.30655 35 55.02385000000001
		 36 46.30655 37 23.38805 38 -4.92896 39 -33.20615 40 -55.92075 41 -64.46699 42 -55.92075
		 43 -33.20615 44 -4.52857 45 23.09891 46 42.74416 47 47.33889 48 25.64066 49 3.62227
		 50 -14.58507 51 -27.40749 52 -30.064899999999998 53 -25.14955 54 -20.53302 55 -20.58534
		 56 -21.78616 57 -22.19744 58 -22.405410000000003 59 -22.41129 60 -22.21356 61 -21.81546
		 62 -21.23046 63 -20.48639 64 -19.62872 65 -18.72321 66 -17.85749 67 -17.14013 68 -16.69418
		 69 -16.6424 70 -16.79658 71 -16.89256 72 -16.92562 73 -16.92562 74 -16.92562 75 -16.92562
		 76 -16.92562 77 -16.92562;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "10D20B21-4C92-AE23-CE76-27B33BC5E527";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 18.33178 2 17.3407 3 15.530959999999999
		 4 14.391340000000001 5 12.63714 6 9.98877 7 10.618380000000002 8 13.8761 9 16.55414
		 10 17.34614 11 17.75065 12 17.25779 13 15.9798 14 14.47051 15 12.963780000000002
		 16 11.69786 17 11.20963 18 11.69786 19 12.963780000000002 20 14.47051 21 15.9798
		 22 17.25779 23 17.75065 24 17.25779 25 15.9798 26 14.47051 27 12.963780000000002
		 28 11.69786 29 11.20963 30 11.69786 31 12.963780000000002 32 14.47051 33 15.9798
		 34 17.25779 35 17.75065 36 17.25779 37 15.9798 38 14.47051 39 12.963780000000002
		 40 11.69786 41 11.20963 42 11.69786 43 12.963780000000002 44 14.49148 45 15.97595
		 46 17.12481 47 17.486010000000004 48 17.79736 49 15.8368 50 13.98186 51 12.24013
		 52 11.71746 53 12.535130000000002 54 13.39799 55 13.47029 56 13.44041 57 13.66799
		 58 13.96482 59 14.32178 60 14.72894 61 15.174820000000002 62 15.64613 63 16.12769
		 64 16.60253 65 17.05219 66 17.457 67 17.79651 68 18.04993 69 18.19663 70 18.27018
		 71 18.316 72 18.33178 73 18.33178 74 18.33178 75 18.33178 76 18.33178 77 18.33178;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "BAE8E280-4B8F-8F96-3995-37AACF8AFD43";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -16.44186 2 -18.40962 3 -21.6091 4 -23.26153
		 5 -22.44042 6 -20.31765 7 -17.43616 8 -13.76272 9 -10.12809 10 -6.05873 11 -5.9178
		 12 -6.0409200000000007 13 -6.19678 14 -6.19073 15 -6.14882 16 -5.9593 17 -5.83701
		 18 -5.9593 19 -6.14882 20 -6.19073 21 -6.19678 22 -6.0409200000000007 23 -5.9178
		 24 -6.0409200000000007 25 -6.19678 26 -6.19073 27 -6.14882 28 -5.9593 29 -5.83701
		 30 -5.9593 31 -6.14882 32 -6.19073 33 -6.19678 34 -6.0409200000000007 35 -5.9178
		 36 -6.0409200000000007 37 -6.19678 38 -6.19073 39 -6.14882 40 -5.9593 41 -5.83701
		 42 -5.9593 43 -6.14882 44 -6.18906 45 -6.16186 46 -6.05303 47 -6.01952 48 -11.51258
		 49 -12.58714 50 -13.73893 51 -15.839910000000001 52 -17.5297 53 -18.68331 54 -19.87133
		 55 -21.29665 56 -21.93079 57 -21.86509 58 -21.62945 59 -21.25741 60 -20.78017 61 -20.22602
		 62 -19.62082 63 -18.98939 64 -18.35755 65 -17.75443 66 -17.21449 67 -16.77853 68 -16.492630000000002
		 69 -16.40388 70 -16.42456 71 -16.43743 72 -16.44186 73 -16.44186 74 -16.44186 75 -16.44186
		 76 -16.44186 77 -16.44186;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "EE940812-4B38-2CF3-B972-95A76CE7751C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 59.260480000000008 2 69.5093 3 85.71178
		 4 93.151780000000016 5 95.29418 6 94.18179 7 75.41335 8 47.36481 9 21.52856 10 3.03549
		 11 2.8935200000000005 12 3.0228 13 3.17179 14 3.21962 15 3.20293 16 3.10678 17 3.00913
		 18 3.10678 19 3.20293 20 3.21962 21 3.17179 22 3.0228 23 2.8935200000000005 24 3.0228
		 25 3.17179 26 3.21962 27 3.20293 28 3.10678 29 3.00913 30 3.10678 31 3.20293 32 3.21962
		 33 3.17179 34 3.0228 35 2.8935200000000005 36 3.0228 37 3.17179 38 3.21962 39 3.20293
		 40 3.10678 41 3.00913 42 3.10678 43 3.20293 44 3.21943 45 3.17288 46 3.05965 47 3.01064
		 48 23.63182 49 35.491520000000008 50 47.24897 51 62.56746 52 72.6883 53 75.71243
		 54 77.72487 55 82.96997 56 85.9693 57 85.83041 58 84.90529 59 83.3087 60 81.15107
		 61 78.54396 62 75.60472 63 72.46116 64 69.25709 65 66.15851 66 63.35942 67 61.083990000000007
		 68 59.579860000000004 69 59.097150000000006 70 59.18623 71 59.241490000000006 72 59.260480000000008
		 73 59.260480000000008 74 59.260480000000008 75 59.260480000000008 76 59.260480000000008
		 77 59.260480000000008;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "385EDE55-40E5-16ED-BEAE-A6919E5E6F4D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -9.59698 2 -12.36383 3 -16.54207 4 -18.25306
		 5 -18.45044 6 -18.36133 7 -13.9972 8 -6.36549 9 -1.64902 10 -0.05224 11 -0.0608 12 -0.05313
		 13 -0.04015 14 -0.03431 15 -0.03649 16 -0.04656 17 -0.05407 18 -0.04656 19 -0.03649
		 20 -0.03431 21 -0.04015 22 -0.05313 23 -0.0608 24 -0.05313 25 -0.04015 26 -0.03431
		 27 -0.03649 28 -0.04656 29 -0.05407 30 -0.04656 31 -0.03649 32 -0.03431 33 -0.04015
		 34 -0.05313 35 -0.0608 36 -0.05313 37 -0.04015 38 -0.03431 39 -0.03649 40 -0.04656
		 41 -0.05407 42 -0.04656 43 -0.03649 44 -0.03433 45 -0.04003 46 -0.05044 47 -0.05397
		 48 -2.32948 49 -4.08454 50 -6.41174 51 -10.313920000000001 52 -13.05608 53 -13.92668
		 54 -14.656650000000003 55 -16.0949 56 -16.81108 57 -16.75289 58 -16.50456 59 -16.08977
		 60 -15.52898 61 -14.84369 62 -14.05989 63 -13.21045 64 -12.33652 65 -11.48776 66 -10.72157
		 67 -10.10113 68 -9.69228 69 -9.55908 70 -9.57975 71 -9.59257 72 -9.59698 73 -9.59698
		 74 -9.59698 75 -9.59698 76 -9.59698 77 -9.59698;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "FF39F28B-45A0-77C0-F424-81AF7590E958";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 16.02347 2 16.99839 3 17.101420000000005
		 4 16.60324 5 16.172440000000005 6 16.40727 7 17.30908 8 13.68413 9 7.77757 10 1.10509
		 11 1.31588 12 1.12621 13 0.8344 14 0.71019 15 0.75613 16 0.97508000000000006 17 1.1484
		 18 0.97508000000000006 19 0.75613 20 0.71019 21 0.8344 22 1.12621 23 1.31588 24 1.12621
		 25 0.8344 26 0.71019 27 0.75613 28 0.97508000000000006 29 1.1484 30 0.97508000000000006
		 31 0.75613 32 0.71019 33 0.8344 34 1.12621 35 1.31588 36 1.12621 37 0.8344 38 0.71019
		 39 0.75613 40 0.97508000000000006 41 1.1484 42 0.97508000000000006 43 0.75613 44 0.71072
		 45 0.8318 46 1.0633 47 1.14597 48 10.05522 49 11.86986 50 13.81865 51 16.147790000000004
		 52 16.94962 53 17.13241 54 17.40166 55 17.44352 56 17.30206 57 17.28348 58 17.30067
		 59 17.33668 60 17.3689 61 17.37316 62 17.327790000000004 63 17.21772 64 17.0386 65 16.8005
		 66 16.53035 67 16.27185 68 16.08054 69 16.01186 70 16.01821 71 16.02213 72 16.02347
		 73 16.02347 74 16.02347 75 16.02347 76 16.02347 77 16.02347;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "2FD3D977-4AF6-5D25-39EB-8B8C2BF4578A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -51.47328 2 -57.71667 3 -67.95244 4 -73.26491
		 5 -71.56224 6 -63.053139999999992 7 -47.690840000000009 8 -33.97868 9 -27.37817 10 -27.60936
		 11 -31.06181 12 -27.21123 13 -15.763869999999999 14 0.17549 15 16.93191 16 29.873960000000004
		 17 34.40022 18 29.873960000000004 19 16.93191 20 0.17549 21 -15.763869999999999 22 -27.21123
		 23 -31.06181 24 -27.21123 25 -15.763869999999999 26 0.17549 27 16.93191 28 29.873960000000004
		 29 34.40022 30 29.873960000000004 31 16.93191 32 0.17549 33 -15.763869999999999 34 -27.21123
		 35 -31.06181 36 -27.21123 37 -15.763869999999999 38 0.17549 39 16.93191 40 29.873960000000004
		 41 34.40022 42 29.873960000000004 43 16.93191 44 -0.27679 45 -16.57378 46 -27.97402
		 47 -31.964400000000005 48 -37.60931 49 -37.29992 50 -39.15159 51 -46.48943 52 -54.44411
		 53 -60.19808 54 -64.64643 55 -68.94002 56 -70.64657 57 -70.27907 58 -69.40067 59 -68.10249
		 60 -66.47067 61 -64.58757 62 -62.533830000000009 63 -60.391550000000009 64 -58.248540000000006
		 65 -56.20317 66 -54.36881 67 -52.87591 68 -51.86879 69 -51.494 70 -51.48283 71 -51.47574
		 72 -51.47328 73 -51.47328 74 -51.47328 75 -51.47328 76 -51.47328 77 -51.47328;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "E06F414E-43EA-75B6-9B06-CFB4575EF33D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -17.63751 2 -14.328539999999998 3 -8.03542
		 4 -4.25544 5 -6.70709 6 -14.38528 7 -21.26446 8 -22.04401 9 -19.24943 10 -15.202500000000002
		 11 -10.85668 12 -14.649370000000001 13 -22.92078 14 -27.89364 15 -25.75997 16 -19.60587
		 17 -16.55505 18 -19.60587 19 -25.75997 20 -27.89364 21 -22.92078 22 -14.649370000000001
		 23 -10.85668 24 -14.649370000000001 25 -22.92078 26 -27.89364 27 -25.75997 28 -19.60587
		 29 -16.55505 30 -19.60587 31 -25.75997 32 -27.89364 33 -22.92078 34 -14.649370000000001
		 35 -10.85668 36 -14.649370000000001 37 -22.92078 38 -27.89364 39 -25.75997 40 -19.60587
		 41 -16.55505 42 -19.60587 43 -25.75997 44 -27.87254 45 -23.02783 46 -16.16698 47 -14.29215
		 48 -12.28966 49 -16.88389 50 -19.8582 51 -19.44015 52 -16.55605 53 -12.68025 54 -9.08485
		 55 -6.26254 56 -5.31706 57 -5.64726 58 -6.3006700000000011 59 -7.21499 60 -8.32664
		 61 -9.57321 62 -10.89478 63 -12.23427 64 -13.53666 65 -14.747520000000002 66 -15.8112
		 67 -16.66926 68 -17.26016 69 -17.52076 70 -17.58422 71 -17.62385 72 -17.63751 73 -17.63751
		 74 -17.63751 75 -17.63751 76 -17.63751 77 -17.63751;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "61BC98C9-4DE7-CD69-36E7-DA990B766D84";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 17.86602 2 17.90773 3 17.14316 4 16.01437
		 5 15.57525 6 14.2712 7 11.58292 8 12.38139 9 18.46097 10 26.48427 11 28.56009 12 26.68191
		 13 18.97003 14 5.20055 15 -9.0909 16 -17.94951 17 -20.43349 18 -17.94951 19 -9.0909
		 20 5.20055 21 18.97003 22 26.68191 23 28.56009 24 26.68191 25 18.97003 26 5.20055
		 27 -9.0909 28 -17.94951 29 -20.43349 30 -17.94951 31 -9.0909 32 5.20055 33 18.97003
		 34 26.68191 35 28.56009 36 26.68191 37 18.97003 38 5.20055 39 -9.0909 40 -17.94951
		 41 -20.43349 42 -17.94951 43 -9.0909 44 5.40932 45 18.821 46 25.764140000000005 47 27.03888
		 48 21.53771 49 17.19018 50 13.65879 51 12.62254 52 13.53249 53 14.712300000000003
		 54 15.24633 55 15.066969999999998 56 15.002060000000002 57 15.248260000000002 58 15.5645
		 59 15.919640000000001 60 16.28318 61 16.62873 62 16.93607 63 17.19207 64 17.390870000000003
		 65 17.53384 66 17.62911 67 17.69069 68 17.73636 69 17.78369 70 17.82849 71 17.8564
		 72 17.86602 73 17.86602 74 17.86602 75 17.86602 76 17.86602 77 17.86602;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "97995F1B-488F-CD7D-C325-8DB08C3B48AB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 59.37856 2 58.51391 3 56.21966 4 52.97792
		 5 41.21785 6 26.57594 7 17.32055 8 12.61274 9 10.87747 10 10.56648 11 10.54233 12 10.54233
		 13 10.54233 14 10.54233 15 10.54233 16 10.54233 17 10.54233 18 10.54233 19 10.54233
		 20 10.54233 21 10.54233 22 10.54233 23 10.54233 24 10.54233 25 10.54233 26 10.54233
		 27 10.54233 28 10.54233 29 10.54233 30 10.54233 31 10.54233 32 10.54233 33 10.54233
		 34 10.54233 35 10.54233 36 10.54233 37 10.54233 38 10.54233 39 10.54233 40 10.54233
		 41 10.54233 42 10.54233 43 10.54233 44 10.47767 45 10.31307 46 10.17012 47 10.28497
		 48 10.96858 49 12.52476 50 15.20231 51 19.204 52 24.66608 53 31.367370000000005 54 37.99425
		 55 41.69801 56 42.90377 57 44.16496 58 45.47093 59 46.80977 60 48.16819 61 49.53145
		 62 50.88332 63 52.2061 64 53.48071 65 54.68683 66 55.80318 67 56.807730000000006
		 68 57.678100000000008 69 58.39189 70 58.92711 71 59.26261 72 59.37856 73 59.37856
		 74 59.37856 75 59.37856 76 59.37856 77 59.37856;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "D34EB7EF-4258-605D-2AD3-BFBB6040B357";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 69.19431 2 69.03504 3 68.58521 4 67.87815
		 5 62.83407 6 50.12597 7 34.45909 8 22.72684 9 18.06623 10 18.64759 11 20.0441 12 20.0441
		 13 20.0441 14 20.0441 15 20.0441 16 20.0441 17 20.0441 18 20.0441 19 20.0441 20 20.0441
		 21 20.0441 22 20.0441 23 20.0441 24 20.0441 25 20.0441 26 20.0441 27 20.0441 28 20.0441
		 29 20.0441 30 20.0441 31 20.0441 32 20.0441 33 20.0441 34 20.0441 35 20.0441 36 20.0441
		 37 20.0441 38 20.0441 39 20.0441 40 20.0441 41 20.0441 42 20.0441 43 20.0441 44 19.35284
		 45 18.00699 46 17.16625 47 17.73033 48 20.36957 49 25.46102 50 32.83916 51 41.61471
		 52 50.38442 53 57.739530000000009 54 62.668760000000006 55 64.65089 56 65.06043 57 65.47084
		 58 65.87715 59 66.27471 60 66.65919 61 67.02664 62 67.37353 63 67.69674 64 67.99356
		 65 68.26168 66 68.49917 67 68.70437 68 68.87581 69 69.01212 70 69.11184 71 69.17327
		 72 69.19431 73 69.19431 74 69.19431 75 69.19431 76 69.19431 77 69.19431;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "C59FE3A7-4409-D9B8-F63B-A6B0C60C30EB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 76.43699 2 75.72726 3 73.85607 4 71.2445
		 5 61.37118000000001 6 50.278680000000008 7 45.11773 8 43.15752 9 40.86769 10 37.24343
		 11 34.93975 12 34.93975 13 34.93975 14 34.93975 15 34.93975 16 34.93975 17 34.93975
		 18 34.93975 19 34.93975 20 34.93975 21 34.93975 22 34.93975 23 34.93975 24 34.93975
		 25 34.93975 26 34.93975 27 34.93975 28 34.93975 29 34.93975 30 34.93975 31 34.93975
		 32 34.93975 33 34.93975 34 34.93975 35 34.93975 36 34.93975 37 34.93975 38 34.93975
		 39 34.93975 40 34.93975 41 34.93975 42 34.93975 43 34.93975 44 35.82025 45 37.80806
		 46 39.94089 47 41.64522 48 42.76555 49 43.52088 50 44.44842 51 46.245720000000006
		 52 49.50483 53 54.30507 54 59.53409 55 62.52938000000001 56 63.428329999999995 57 64.3779
		 58 65.37075 59 66.39821000000002 60 67.45017 61 68.51499 62 69.57944 63 70.6288 64 71.64689
		 65 72.61623 66 73.51834 67 74.33398 68 75.04351 69 75.6273 70 76.06613 71 76.34168
		 72 76.43699 73 76.43699 74 76.43699 75 76.43699 76 76.43699 77 76.43699;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "10D623FF-4FBE-622F-6D14-09A512CEEC7D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -56.95042 2 -57.419100000000007 3 -58.703450000000004
		 4 -60.6272 5 -67.46671 6 -76.59946 7 -75.25104 8 -57.56503 9 -33.49459 10 -16.97375
		 11 -11.32853 12 -11.32853 13 -11.32853 14 -11.32853 15 -11.32853 16 -11.32853 17 -11.32853
		 18 -11.32853 19 -11.32853 20 -11.32853 21 -11.32853 22 -11.32853 23 -11.32853 24 -11.32853
		 25 -11.32853 26 -11.32853 27 -11.32853 28 -11.32853 29 -11.32853 30 -11.32853 31 -11.32853
		 32 -11.32853 33 -11.32853 34 -11.32853 35 -11.32853 36 -11.32853 37 -11.32853 38 -11.32853
		 39 -11.32853 40 -11.32853 41 -11.32853 42 -11.32853 43 -11.32853 44 -13.28328 45 -19.00654
		 46 -28.515490000000003 47 -41.58071 48 -56.61801 49 -70.22713 50 -79.12915 51 -82.23506
		 52 -80.45909 53 -75.87683 54 -71.106950000000012 55 -68.52037 56 -67.57552 57 -66.61513
		 58 -65.64982 59 -64.69004 60 -63.745979999999996 61 -62.82752 62 -61.94426 63 -61.10544
		 64 -60.31997 65 -59.596460000000008 66 -58.94324000000001 67 -58.368420000000008
		 68 -57.88 69 -57.485899999999994 70 -57.19411 71 -57.0128 72 -56.95042 73 -56.95042
		 74 -56.95042 75 -56.95042 76 -56.95042 77 -56.95042;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "793E9DC8-4E9E-C1C7-C454-C69436FBB0B6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 56.61601 2 56.68898 3 56.87785 4 57.13095
		 5 57.91084 6 58.312370000000008 7 58.15168 8 56.45296 9 49.32402 10 38.307810000000011
		 11 32.1153 12 32.1153 13 32.1153 14 32.1153 15 32.1153 16 32.1153 17 32.1153 18 32.1153
		 19 32.1153 20 32.1153 21 32.1153 22 32.1153 23 32.1153 24 32.1153 25 32.1153 26 32.1153
		 27 32.1153 28 32.1153 29 32.1153 30 32.1153 31 32.1153 32 32.1153 33 32.1153 34 32.1153
		 35 32.1153 36 32.1153 37 32.1153 38 32.1153 39 32.1153 40 32.1153 41 32.1153 42 32.1153
		 43 32.1153 44 34.48094 45 40.12817 46 46.75109 47 52.50334 48 56.21497 49 57.75828
		 50 58.02694 51 58.02941 52 58.126659999999994 53 58.150269999999992 54 57.975650000000009
		 55 57.81293 56 57.76061 57 57.69939 58 57.629630000000006 59 57.552030000000009 60 57.46764000000001
		 61 57.377780000000008 62 57.28408 63 57.18842 64 57.092890000000004 65 56.99973 66 56.91133
		 67 56.830130000000004 68 56.75861 69 56.6992 70 56.65422 71 56.62585 72 56.61601
		 73 56.61601 74 56.61601 75 56.61601 76 56.61601 77 56.61601;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "48024A62-4C90-92F1-86C7-CC815BBA04D2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -90.39972 2 -90.87001 3 -92.15731 4 -94.08167
		 5 -100.71097 6 -109.52501 7 -108.38900000000001 8 -91.32579 9 -66.47998 10 -46.49719
		 11 -38.02633 12 -38.02633 13 -38.02633 14 -38.02633 15 -38.02633 16 -38.02633 17 -38.02633
		 18 -38.02633 19 -38.02633 20 -38.02633 21 -38.02633 22 -38.02633 23 -38.02633 24 -38.02633
		 25 -38.02633 26 -38.02633 27 -38.02633 28 -38.02633 29 -38.02633 30 -38.02633 31 -38.02633
		 32 -38.02633 33 -38.02633 34 -38.02633 35 -38.02633 36 -38.02633 37 -38.02633 38 -38.02633
		 39 -38.02633 40 -38.02633 41 -38.02633 42 -38.02633 43 -38.02633 44 -41.13418 45 -49.24733
		 46 -60.903009999999995 47 -75.18115 48 -90.483790000000013 49 -103.77956000000002
		 50 -112.25618 51 -115.13555 52 -113.39341 53 -109.00266 54 -104.43489 55 -101.93867
		 56 -101.0009 57 -100.04703 58 -99.087550000000007 59 -98.1328 60 -97.19288 61 -96.27767
		 62 -95.39675 63 -94.55941 64 -93.77464 65 -93.05115 66 -92.39741 67 -91.82172 68 -91.33222
		 69 -90.93702 70 -90.64429 71 -90.46233 72 -90.39972 73 -90.39972 74 -90.39972 75 -90.39972
		 76 -90.39972 77 -90.39972;
createNode animCurveTA -n "CTRL_Wrist_R_rotateX";
	rename -uid "D1DE12AA-4F5E-9ED9-06E5-D893B462638B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9 0 10 0
		 11 0 12 0 13 -0.624 14 -2.112 15 -3.8880000000000003 16 -5.376 17 -6.0000000000000009
		 18 -5.376 19 -3.8880000000000003 20 -2.112 21 -0.624 22 0 23 0 24 0 25 -0.624 26 -2.112
		 27 -3.8880000000000003 28 -5.376 29 -6.0000000000000009 30 -5.376 31 -3.8880000000000003
		 32 -2.112 33 -0.624 34 0 35 0 36 0 37 -0.624 38 -2.112 39 -3.8880000000000003 40 -5.376
		 41 -6.0000000000000009 42 -5.376 43 -3.8880000000000003 44 -2.112 45 -0.624 46 0
		 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0
		 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Wrist_R_rotateY";
	rename -uid "5B3C64EB-4E92-45F2-AAA0-CAA4602C9A99";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 1.8148100000000003 3 5.18519 4 7 5 6.8040000000000012
		 6 6.272 7 5.488 8 4.536 9 3.5 10 2.464 11 1.512 12 0.728 13 0.196 14 0 15 0 16 0
		 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0
		 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0 43 0 44 0 45 0 46 0 47 0 48 0 49 0 50 0
		 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Wrist_R_rotateZ";
	rename -uid "6581DE10-4161-C402-9167-8FAC99CED47E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 0 6 0 7 -0.832 8 -2.816
		 9 -5.184 10 -7.168 11 -8 12 -7.168 13 -6.016 14 -5.632 15 -6.016 16 -7.168 17 -8
		 18 -7.168 19 -6.016 20 -5.632 21 -6.016 22 -7.168 23 -8 24 -7.168 25 -6.016 26 -5.632
		 27 -6.016 28 -7.168 29 -8 30 -7.168 31 -6.016 32 -5.632 33 -6.016 34 -7.168 35 -8
		 36 -7.168 37 -6.016 38 -5.632 39 -6.016 40 -7.168 41 -8 42 -7.168 43 -5.184 44 -2.816
		 45 -0.832 46 0 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0
		 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "CE9F4E9A-49A1-044B-D5C7-92A034206A30";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "7D38B31F-4DA3-3943-E6EB-48B8E1875BCE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "B094D561-4CF1-C015-834B-BDAA559AF857";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 26.4 77 26.4;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "A149A51A-4FF6-966B-8AB0-3192A94E7564";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "4DC4CA4B-4C27-E203-E340-0D8810F147D4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "76F57CDF-47B2-73D4-1FCA-D28948A14343";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 77 34.8;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "A5B673F4-43DA-B5E7-2A0A-A1A76A271F2B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "9E3EB284-4D63-7E61-B50B-1E9D8F2F96DD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "820182C1-4BAE-A892-949F-B189F160E1D8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 77 34.8;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "52FF8057-45D0-B0A0-2F17-B5BCC58CFEC6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "1FFEB9F4-4890-E3EF-EA36-24BC19B0C812";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "75023849-49B6-7183-A723-1B8F5F217F1B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 26.4 77 26.4;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "0AA5E11F-4DB1-1D43-061A-BDBD4DF26DDF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "D0BA7836-4949-6208-5211-FD988DE4A6EE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "F668971E-43BE-7587-2FC8-C286EA7E3E9C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 77 34.8;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "2488C96C-4554-66FF-B872-628B019991FB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "63FA21E2-42BF-A8ED-989E-CD817C9B3195";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "330C7DD9-4FB1-BEE4-56E1-F8AF63F877BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 77 34.8;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "3869D895-4E4F-BB6E-32CB-21B20FE03D47";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "93EB64FF-4BA1-41F0-2786-CDB7AF316DFF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "EF3B736C-4F1E-B647-FE0B-A6A4FF8A2E2D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 26.4 77 26.4;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "6883E3FC-453C-6F07-3DDF-DBABC3728D9B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "633BEA50-4D9C-4BC5-FA07-F989E9767C25";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "36471850-472D-8115-7852-A89FDF5E584D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 77 34.8;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "EC2E404A-4B8E-0F05-C241-1CB076D61BED";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "08605C0C-46F9-BCBF-CA7B-33B54A00F294";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "DB17ED94-42DF-B066-C844-F0BB7F30426C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 77 34.8;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "9C220228-4210-AFC1-4A7A-C091022E654E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "0109DE67-4123-8E8A-398F-09956C22B9C9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "B3BAD7FE-48E3-5140-632C-ABBFC29FDDB4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 26.4 77 26.4;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "BF0037FA-4C63-A5C1-5913-FF988CC4E62A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "2D8F3453-4CB9-9DC7-6E49-088C1A208A29";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "53EE28C3-499A-9418-B70F-0796F0CFD972";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 77 34.8;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "D411EA0B-4366-0A49-032B-05A0D4D6B4B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "4C1BD100-4F97-B29A-C05B-C6B5AF0A7C38";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "7F8C575C-4848-BD94-6BB8-20B59C9EC7D1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 77 34.8;
createNode animCurveTA -n "CTRL_Fold_R_rotateX";
	rename -uid "4748007A-40FE-62CF-F922-18AA8B331553";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 -0.66472 6 -2.37901 7 -4.7230300000000005
		 8 -7.2769700000000013 9 -9.62099 10 -11.33528 11 -12.000000000000002 12 -12.000000000000002
		 13 -12.000000000000002 14 -12.000000000000002 15 -12.000000000000002 16 -12.000000000000002
		 17 -12.000000000000002 18 -12.000000000000002 19 -12.000000000000002 20 -12.000000000000002
		 21 -12.000000000000002 22 -12.000000000000002 23 -12.000000000000002 24 -12.000000000000002
		 25 -12.000000000000002 26 -12.000000000000002 27 -12.000000000000002 28 -12.000000000000002
		 29 -12.000000000000002 30 -12.000000000000002 31 -12.000000000000002 32 -12.000000000000002
		 33 -12.000000000000002 34 -12.000000000000002 35 -12.000000000000002 36 -12.000000000000002
		 37 -12.000000000000002 38 -12.000000000000002 39 -12.000000000000002 40 -12.000000000000002
		 41 -12.000000000000002 42 -12.000000000000002 43 -12.000000000000002 44 -11.76389
		 45 -11.11111 46 -10.125 47 -8.88889 48 -7.48611 49 -6.0000000000000009 50 -4.51389
		 51 -3.11111 52 -1.8749999999999998 53 -0.88889 54 -0.23610999999999996 55 0 56 0
		 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0
		 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Fold_R_rotateY";
	rename -uid "A93F6B1F-4602-C94B-68AF-F78AF4A93486";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Fold_R_rotateZ";
	rename -uid "E858FF33-4789-430E-86DB-E2907C143384";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -10 2 -10 3 -10 4 -10 5 -10.66472 6 -12.37901
		 7 -14.72303 8 -17.27697 9 -19.62099 10 -21.33528 11 -22 12 -22 13 -22 14 -22 15 -22
		 16 -22 17 -22 18 -22 19 -22 20 -22 21 -22 22 -22 23 -22 24 -22 25 -22 26 -22 27 -22
		 28 -22 29 -22 30 -22 31 -22 32 -22 33 -22 34 -22 35 -22 36 -22 37 -22 38 -22 39 -22
		 40 -22 41 -22 42 -22 43 -22 44 -21.76389 45 -21.11111 46 -20.125 47 -18.88889 48 -17.48611
		 49 -16 50 -14.51389 51 -13.11111 52 -11.875 53 -10.88889 54 -10.23611 55 -10 56 -10
		 57 -10 58 -10 59 -10 60 -10 61 -10 62 -10 63 -10 64 -10 65 -10 66 -10 67 -10 68 -10
		 69 -10 70 -10 71 -10 72 -10 73 -10 74 -10 75 -10 76 -10 77 -10;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "2F7331D7-4B0F-9BB6-BD2E-45B151EF0BEF";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "19A6B836-4762-F0EA-55AD-CF84BD655320";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 77 -ast 1 -aet 77 ";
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
connectAttr "CTRL_Fold_L_rotateX.o" "FRN.phl[10]";
connectAttr "CTRL_Fold_L_rotateY.o" "FRN.phl[11]";
connectAttr "CTRL_Fold_L_rotateZ.o" "FRN.phl[12]";
connectAttr "CTRL_Shoulder_L_rotateX.o" "FRN.phl[13]";
connectAttr "CTRL_Shoulder_L_rotateY.o" "FRN.phl[14]";
connectAttr "CTRL_Shoulder_L_rotateZ.o" "FRN.phl[15]";
connectAttr "CTRL_Elbow_L_rotateX.o" "FRN.phl[16]";
connectAttr "CTRL_Elbow_L_rotateY.o" "FRN.phl[17]";
connectAttr "CTRL_Elbow_L_rotateZ.o" "FRN.phl[18]";
connectAttr "CTRL_Wrist_L_rotateX.o" "FRN.phl[19]";
connectAttr "CTRL_Wrist_L_rotateY.o" "FRN.phl[20]";
connectAttr "CTRL_Wrist_L_rotateZ.o" "FRN.phl[21]";
connectAttr "CTRL_Index1_L_rotateX.o" "FRN.phl[22]";
connectAttr "CTRL_Index1_L_rotateY.o" "FRN.phl[23]";
connectAttr "CTRL_Index1_L_rotateZ.o" "FRN.phl[24]";
connectAttr "CTRL_Index2_L_rotateX.o" "FRN.phl[25]";
connectAttr "CTRL_Index2_L_rotateY.o" "FRN.phl[26]";
connectAttr "CTRL_Index2_L_rotateZ.o" "FRN.phl[27]";
connectAttr "CTRL_Index3_L_rotateX.o" "FRN.phl[28]";
connectAttr "CTRL_Index3_L_rotateY.o" "FRN.phl[29]";
connectAttr "CTRL_Index3_L_rotateZ.o" "FRN.phl[30]";
connectAttr "CTRL_Middle1_L_rotateX.o" "FRN.phl[31]";
connectAttr "CTRL_Middle1_L_rotateY.o" "FRN.phl[32]";
connectAttr "CTRL_Middle1_L_rotateZ.o" "FRN.phl[33]";
connectAttr "CTRL_Middle2_L_rotateX.o" "FRN.phl[34]";
connectAttr "CTRL_Middle2_L_rotateY.o" "FRN.phl[35]";
connectAttr "CTRL_Middle2_L_rotateZ.o" "FRN.phl[36]";
connectAttr "CTRL_Middle3_L_rotateX.o" "FRN.phl[37]";
connectAttr "CTRL_Middle3_L_rotateY.o" "FRN.phl[38]";
connectAttr "CTRL_Middle3_L_rotateZ.o" "FRN.phl[39]";
connectAttr "CTRL_Pinky1_L_rotateX.o" "FRN.phl[40]";
connectAttr "CTRL_Pinky1_L_rotateY.o" "FRN.phl[41]";
connectAttr "CTRL_Pinky1_L_rotateZ.o" "FRN.phl[42]";
connectAttr "CTRL_Pinky2_L_rotateX.o" "FRN.phl[43]";
connectAttr "CTRL_Pinky2_L_rotateY.o" "FRN.phl[44]";
connectAttr "CTRL_Pinky2_L_rotateZ.o" "FRN.phl[45]";
connectAttr "CTRL_Pinky3_L_rotateX.o" "FRN.phl[46]";
connectAttr "CTRL_Pinky3_L_rotateY.o" "FRN.phl[47]";
connectAttr "CTRL_Pinky3_L_rotateZ.o" "FRN.phl[48]";
connectAttr "CTRL_Ring1_L_rotateX.o" "FRN.phl[49]";
connectAttr "CTRL_Ring1_L_rotateY.o" "FRN.phl[50]";
connectAttr "CTRL_Ring1_L_rotateZ.o" "FRN.phl[51]";
connectAttr "CTRL_Ring2_L_rotateX.o" "FRN.phl[52]";
connectAttr "CTRL_Ring2_L_rotateY.o" "FRN.phl[53]";
connectAttr "CTRL_Ring2_L_rotateZ.o" "FRN.phl[54]";
connectAttr "CTRL_Ring3_L_rotateX.o" "FRN.phl[55]";
connectAttr "CTRL_Ring3_L_rotateY.o" "FRN.phl[56]";
connectAttr "CTRL_Ring3_L_rotateZ.o" "FRN.phl[57]";
connectAttr "CTRL_Fold_R_rotateX.o" "FRN.phl[58]";
connectAttr "CTRL_Fold_R_rotateY.o" "FRN.phl[59]";
connectAttr "CTRL_Fold_R_rotateZ.o" "FRN.phl[60]";
connectAttr "CTRL_Shoulder_R_rotateX.o" "FRN.phl[61]";
connectAttr "CTRL_Shoulder_R_rotateY.o" "FRN.phl[62]";
connectAttr "CTRL_Shoulder_R_rotateZ.o" "FRN.phl[63]";
connectAttr "CTRL_Elbow_R_rotateX.o" "FRN.phl[64]";
connectAttr "CTRL_Elbow_R_rotateY.o" "FRN.phl[65]";
connectAttr "CTRL_Elbow_R_rotateZ.o" "FRN.phl[66]";
connectAttr "CTRL_Wrist_R_rotateX.o" "FRN.phl[67]";
connectAttr "CTRL_Wrist_R_rotateY.o" "FRN.phl[68]";
connectAttr "CTRL_Wrist_R_rotateZ.o" "FRN.phl[69]";
connectAttr "CTRL_Index1_R_rotateX.o" "FRN.phl[70]";
connectAttr "CTRL_Index1_R_rotateY.o" "FRN.phl[71]";
connectAttr "CTRL_Index1_R_rotateZ.o" "FRN.phl[72]";
connectAttr "CTRL_Index2_R_rotateX.o" "FRN.phl[73]";
connectAttr "CTRL_Index2_R_rotateY.o" "FRN.phl[74]";
connectAttr "CTRL_Index2_R_rotateZ.o" "FRN.phl[75]";
connectAttr "CTRL_Index3_R_rotateX.o" "FRN.phl[76]";
connectAttr "CTRL_Index3_R_rotateY.o" "FRN.phl[77]";
connectAttr "CTRL_Index3_R_rotateZ.o" "FRN.phl[78]";
connectAttr "CTRL_Middle1_R_rotateX.o" "FRN.phl[79]";
connectAttr "CTRL_Middle1_R_rotateY.o" "FRN.phl[80]";
connectAttr "CTRL_Middle1_R_rotateZ.o" "FRN.phl[81]";
connectAttr "CTRL_Middle2_R_rotateX.o" "FRN.phl[82]";
connectAttr "CTRL_Middle2_R_rotateY.o" "FRN.phl[83]";
connectAttr "CTRL_Middle2_R_rotateZ.o" "FRN.phl[84]";
connectAttr "CTRL_Middle3_R_rotateX.o" "FRN.phl[85]";
connectAttr "CTRL_Middle3_R_rotateY.o" "FRN.phl[86]";
connectAttr "CTRL_Middle3_R_rotateZ.o" "FRN.phl[87]";
connectAttr "CTRL_Pinky1_R_rotateX.o" "FRN.phl[88]";
connectAttr "CTRL_Pinky1_R_rotateY.o" "FRN.phl[89]";
connectAttr "CTRL_Pinky1_R_rotateZ.o" "FRN.phl[90]";
connectAttr "CTRL_Pinky2_R_rotateX.o" "FRN.phl[91]";
connectAttr "CTRL_Pinky2_R_rotateY.o" "FRN.phl[92]";
connectAttr "CTRL_Pinky2_R_rotateZ.o" "FRN.phl[93]";
connectAttr "CTRL_Pinky3_R_rotateX.o" "FRN.phl[94]";
connectAttr "CTRL_Pinky3_R_rotateY.o" "FRN.phl[95]";
connectAttr "CTRL_Pinky3_R_rotateZ.o" "FRN.phl[96]";
connectAttr "CTRL_Ring1_R_rotateX.o" "FRN.phl[97]";
connectAttr "CTRL_Ring1_R_rotateY.o" "FRN.phl[98]";
connectAttr "CTRL_Ring1_R_rotateZ.o" "FRN.phl[99]";
connectAttr "CTRL_Ring2_R_rotateX.o" "FRN.phl[100]";
connectAttr "CTRL_Ring2_R_rotateY.o" "FRN.phl[101]";
connectAttr "CTRL_Ring2_R_rotateZ.o" "FRN.phl[102]";
connectAttr "CTRL_Ring3_R_rotateX.o" "FRN.phl[103]";
connectAttr "CTRL_Ring3_R_rotateY.o" "FRN.phl[104]";
connectAttr "CTRL_Ring3_R_rotateZ.o" "FRN.phl[105]";
connectAttr "CTRL_Head_rotateX.o" "FRN.phl[106]";
connectAttr "CTRL_Head_rotateY.o" "FRN.phl[107]";
connectAttr "CTRL_Head_rotateZ.o" "FRN.phl[108]";
connectAttr "CTRL_Thigh_L_rotateX.o" "FRN.phl[109]";
connectAttr "CTRL_Thigh_L_rotateY.o" "FRN.phl[110]";
connectAttr "CTRL_Thigh_L_rotateZ.o" "FRN.phl[111]";
connectAttr "CTRL_Knee_L_rotateX.o" "FRN.phl[112]";
connectAttr "CTRL_Knee_L_rotateY.o" "FRN.phl[113]";
connectAttr "CTRL_Knee_L_rotateZ.o" "FRN.phl[114]";
connectAttr "CTRL_Foot_L_rotateX.o" "FRN.phl[115]";
connectAttr "CTRL_Foot_L_rotateY.o" "FRN.phl[116]";
connectAttr "CTRL_Foot_L_rotateZ.o" "FRN.phl[117]";
connectAttr "CTRL_Thigh_R_rotateX.o" "FRN.phl[118]";
connectAttr "CTRL_Thigh_R_rotateY.o" "FRN.phl[119]";
connectAttr "CTRL_Thigh_R_rotateZ.o" "FRN.phl[120]";
connectAttr "CTRL_Knee_R_rotateX.o" "FRN.phl[121]";
connectAttr "CTRL_Knee_R_rotateY.o" "FRN.phl[122]";
connectAttr "CTRL_Knee_R_rotateZ.o" "FRN.phl[123]";
connectAttr "CTRL_Foot_R_rotateX.o" "FRN.phl[124]";
connectAttr "CTRL_Foot_R_rotateY.o" "FRN.phl[125]";
connectAttr "CTRL_Foot_R_rotateZ.o" "FRN.phl[126]";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"FRN\" \"\" \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/FeiZhe.ma\" 3753886271 \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/FeiZhe.ma\" \"FileRef\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of FeiZhe.ma

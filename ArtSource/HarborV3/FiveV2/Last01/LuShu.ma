//Maya ASCII 2025 scene
//Name: LuShu.ma
//Last modified: Tue, Dec 29, 2026 07:41:57 PM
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
fileInfo "UUID" "7AC14EEC-4E18-7328-DA92-1CB06220F546";
createNode transform -s -n "persp";
	rename -uid "E4FE2C02-45E6-0D10-3B83-65984F54E539";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "FFD1CB5B-41BC-09D2-EBC7-36978749E093";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "1079303D-4DDF-B40C-8DA5-E3BF6528FCF2";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "546F51D9-4324-A31C-04D0-618E5846ACBF";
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
	rename -uid "FBA060DA-420F-1697-0509-A6B07F09B4FB";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "73968659-4838-296A-D6A9-018945DE229F";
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
	rename -uid "0557E574-40D0-2846-B7E3-718FF8806B20";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "E023CF70-4DD2-2C6B-14E2-81827D2C4D92";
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
	rename -uid "21674096-4690-E976-1E01-71A7E865D62C";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "83F02E92-402E-3A61-1541-96AEC98CA37F";
createNode displayLayer -n "defaultLayer";
	rename -uid "9CD461FF-4CEB-8C5D-9A47-4FB36A948309";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "F9176F2A-4DC1-2424-8AFE-F788827B9BE3";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "3AFB86A0-44A8-FAF3-97CB-7796E58D2067";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "C6D48F68-4325-50CC-607F-069D5B4CDAA9";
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
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L.rotateX" 
		"FRN.placeHolderList[16]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L.rotateY" 
		"FRN.placeHolderList[17]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L.rotateZ" 
		"FRN.placeHolderList[18]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L.rotateX" 
		"FRN.placeHolderList[19]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L.rotateY" 
		"FRN.placeHolderList[20]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L.rotateZ" 
		"FRN.placeHolderList[21]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L.rotateX" 
		"FRN.placeHolderList[22]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L.rotateY" 
		"FRN.placeHolderList[23]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L.rotateZ" 
		"FRN.placeHolderList[24]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L|F:Space_Index3_L|F:CTRL_Index3_L.rotateX" 
		"FRN.placeHolderList[25]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L|F:Space_Index3_L|F:CTRL_Index3_L.rotateY" 
		"FRN.placeHolderList[26]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Index1_L|F:CTRL_Index1_L|F:Space_Index2_L|F:CTRL_Index2_L|F:Space_Index3_L|F:CTRL_Index3_L.rotateZ" 
		"FRN.placeHolderList[27]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L.rotateX" 
		"FRN.placeHolderList[28]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L.rotateY" 
		"FRN.placeHolderList[29]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L.rotateZ" 
		"FRN.placeHolderList[30]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L.rotateX" 
		"FRN.placeHolderList[31]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L.rotateY" 
		"FRN.placeHolderList[32]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L.rotateZ" 
		"FRN.placeHolderList[33]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L|F:Space_Middle3_L|F:CTRL_Middle3_L.rotateX" 
		"FRN.placeHolderList[34]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L|F:Space_Middle3_L|F:CTRL_Middle3_L.rotateY" 
		"FRN.placeHolderList[35]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Middle1_L|F:CTRL_Middle1_L|F:Space_Middle2_L|F:CTRL_Middle2_L|F:Space_Middle3_L|F:CTRL_Middle3_L.rotateZ" 
		"FRN.placeHolderList[36]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L.rotateX" 
		"FRN.placeHolderList[37]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L.rotateY" 
		"FRN.placeHolderList[38]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L.rotateZ" 
		"FRN.placeHolderList[39]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L.rotateX" 
		"FRN.placeHolderList[40]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L.rotateY" 
		"FRN.placeHolderList[41]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L.rotateZ" 
		"FRN.placeHolderList[42]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L|F:Space_Pinky3_L|F:CTRL_Pinky3_L.rotateX" 
		"FRN.placeHolderList[43]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L|F:Space_Pinky3_L|F:CTRL_Pinky3_L.rotateY" 
		"FRN.placeHolderList[44]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Pinky1_L|F:CTRL_Pinky1_L|F:Space_Pinky2_L|F:CTRL_Pinky2_L|F:Space_Pinky3_L|F:CTRL_Pinky3_L.rotateZ" 
		"FRN.placeHolderList[45]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L.rotateX" 
		"FRN.placeHolderList[46]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L.rotateY" 
		"FRN.placeHolderList[47]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L.rotateZ" 
		"FRN.placeHolderList[48]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L.rotateX" 
		"FRN.placeHolderList[49]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L.rotateY" 
		"FRN.placeHolderList[50]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L.rotateZ" 
		"FRN.placeHolderList[51]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L|F:Space_Ring3_L|F:CTRL_Ring3_L.rotateX" 
		"FRN.placeHolderList[52]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L|F:Space_Ring3_L|F:CTRL_Ring3_L.rotateY" 
		"FRN.placeHolderList[53]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_L|F:CTRL_Clavicle_L|F:Space_Shoulder_L|F:CTRL_Shoulder_L|F:Space_Elbow_L|F:CTRL_Elbow_L|F:Space_Wrist_L|F:CTRL_Wrist_L|F:Space_Ring1_L|F:CTRL_Ring1_L|F:Space_Ring2_L|F:CTRL_Ring2_L|F:Space_Ring3_L|F:CTRL_Ring3_L.rotateZ" 
		"FRN.placeHolderList[54]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateX" 
		"FRN.placeHolderList[55]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateY" 
		"FRN.placeHolderList[56]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateZ" 
		"FRN.placeHolderList[57]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateX" 
		"FRN.placeHolderList[58]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateY" 
		"FRN.placeHolderList[59]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateZ" 
		"FRN.placeHolderList[60]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R.rotateX" 
		"FRN.placeHolderList[61]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R.rotateY" 
		"FRN.placeHolderList[62]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R.rotateZ" 
		"FRN.placeHolderList[63]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R.rotateX" 
		"FRN.placeHolderList[64]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R.rotateY" 
		"FRN.placeHolderList[65]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R.rotateZ" 
		"FRN.placeHolderList[66]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R.rotateX" 
		"FRN.placeHolderList[67]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R.rotateY" 
		"FRN.placeHolderList[68]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R.rotateZ" 
		"FRN.placeHolderList[69]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R|F:Space_Index3_R|F:CTRL_Index3_R.rotateX" 
		"FRN.placeHolderList[70]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R|F:Space_Index3_R|F:CTRL_Index3_R.rotateY" 
		"FRN.placeHolderList[71]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Index1_R|F:CTRL_Index1_R|F:Space_Index2_R|F:CTRL_Index2_R|F:Space_Index3_R|F:CTRL_Index3_R.rotateZ" 
		"FRN.placeHolderList[72]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R.rotateX" 
		"FRN.placeHolderList[73]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R.rotateY" 
		"FRN.placeHolderList[74]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R.rotateZ" 
		"FRN.placeHolderList[75]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R.rotateX" 
		"FRN.placeHolderList[76]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R.rotateY" 
		"FRN.placeHolderList[77]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R.rotateZ" 
		"FRN.placeHolderList[78]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R|F:Space_Middle3_R|F:CTRL_Middle3_R.rotateX" 
		"FRN.placeHolderList[79]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R|F:Space_Middle3_R|F:CTRL_Middle3_R.rotateY" 
		"FRN.placeHolderList[80]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Middle1_R|F:CTRL_Middle1_R|F:Space_Middle2_R|F:CTRL_Middle2_R|F:Space_Middle3_R|F:CTRL_Middle3_R.rotateZ" 
		"FRN.placeHolderList[81]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R.rotateX" 
		"FRN.placeHolderList[82]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R.rotateY" 
		"FRN.placeHolderList[83]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R.rotateZ" 
		"FRN.placeHolderList[84]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R.rotateX" 
		"FRN.placeHolderList[85]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R.rotateY" 
		"FRN.placeHolderList[86]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R.rotateZ" 
		"FRN.placeHolderList[87]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R|F:Space_Pinky3_R|F:CTRL_Pinky3_R.rotateX" 
		"FRN.placeHolderList[88]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R|F:Space_Pinky3_R|F:CTRL_Pinky3_R.rotateY" 
		"FRN.placeHolderList[89]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Pinky1_R|F:CTRL_Pinky1_R|F:Space_Pinky2_R|F:CTRL_Pinky2_R|F:Space_Pinky3_R|F:CTRL_Pinky3_R.rotateZ" 
		"FRN.placeHolderList[90]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R.rotateX" 
		"FRN.placeHolderList[91]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R.rotateY" 
		"FRN.placeHolderList[92]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R.rotateZ" 
		"FRN.placeHolderList[93]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R.rotateX" 
		"FRN.placeHolderList[94]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R.rotateY" 
		"FRN.placeHolderList[95]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R.rotateZ" 
		"FRN.placeHolderList[96]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R|F:Space_Ring3_R|F:CTRL_Ring3_R.rotateX" 
		"FRN.placeHolderList[97]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R|F:Space_Ring3_R|F:CTRL_Ring3_R.rotateY" 
		"FRN.placeHolderList[98]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R|F:Space_Ring1_R|F:CTRL_Ring1_R|F:Space_Ring2_R|F:CTRL_Ring2_R|F:Space_Ring3_R|F:CTRL_Ring3_R.rotateZ" 
		"FRN.placeHolderList[99]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateX" 
		"FRN.placeHolderList[100]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateY" 
		"FRN.placeHolderList[101]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateZ" 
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
	rename -uid "6BED9A70-4DF3-A088-808F-748E573DEED8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "5D8E64DB-45E9-E9F6-52D7-35834163EAB0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -20 2 -20 3 -20 4 -20 5 -20 6 -20 7 -20
		 8 -21.4352 9 -24.8576 10 -28.9424 11 -32.3648 12 -33.8 13 -32.3648 14 -27.5072 15 -20
		 16 -12.4928 17 -7.6352000000000011 18 -6.2 19 -7.6352000000000011 20 -12.4928 21 -20
		 22 -27.5072 23 -32.3648 24 -33.8 25 -32.3648 26 -27.5072 27 -20 28 -12.4928 29 -7.6352000000000011
		 30 -6.2 31 -7.6352000000000011 32 -12.4928 33 -20 34 -27.5072 35 -32.3648 36 -33.8
		 37 -32.3648 38 -27.5072 39 -20 40 -12.4928 41 -7.6352000000000011 42 -6.2 43 -7.6352000000000011
		 44 -11.0576 45 -15.142400000000002 46 -18.5648 47 -20 48 -20 49 -20 50 -20 51 -20
		 52 -20 53 -20 54 -20 55 -20 56 -20 57 -20 58 -20 59 -20 60 -20 61 -20 62 -20 63 -20
		 64 -20 65 -20 66 -20 67 -20 68 -20 69 -20 70 -20 71 -20 72 -20 73 -20 74 -20 75 -20
		 76 -20 77 -20 78 -20;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "EC445534-4609-A187-A02C-33A57265C66A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "A11B62D3-4D56-56C4-69C6-DE8661ADA191";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 7 2 7 3 7 4 7 5 7 6 7 7 7 8 7.8320000000000007
		 9 9.816 10 12.184 11 14.168 12 14.999999999999998 13 14.168 14 13.016 15 12.632 16 13.016
		 17 14.168 18 14.999999999999998 19 14.168 20 13.016 21 12.632 22 13.016 23 14.168
		 24 14.999999999999998 25 14.168 26 13.016 27 12.632 28 13.016 29 14.168 30 14.999999999999998
		 31 14.168 32 13.016 33 12.632 34 13.016 35 14.168 36 14.999999999999998 37 14.168
		 38 13.016 39 12.632 40 13.016 41 14.168 42 14.999999999999998 43 14.72194 44 14.16651
		 45 13.75186 46 13.89614 47 15.01749 48 16.44606 49 17 50 16.96265 51 16.85423 52 16.68021
		 53 16.44606 54 16.15725 55 15.819239999999999 56 15.4375 57 15.01749 58 14.564689999999999
		 59 14.08455 60 13.58254 61 13.06414 62 12.5348 63 12.000000000000002 64 11.4652 65 10.935860000000002
		 66 10.41746 67 9.91545 68 9.43531 69 8.98251 70 8.5625 71 8.18076 72 7.84275 73 7.55394
		 74 7.3197900000000011 75 7.14577 76 7.0373500000000009 77 7 78 7;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "40EEFD7E-4FCF-1037-B1B4-2ABDEB0E5CCF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -6.0000000000000009 2 -6.0000000000000009
		 3 -6.0000000000000009 4 -6.0000000000000009 5 -6.0000000000000009 6 -6.0000000000000009
		 7 -6.0000000000000009 8 -7.6848 9 -11.7024 10 -16.4976 11 -20.5152 12 -22.2 13 -20.5152
		 14 -14.812800000000001 15 -6.0000000000000009 16 2.8128 17 8.5152 18 10.2 19 8.5152
		 20 2.8128 21 -6.0000000000000009 22 -14.812800000000001 23 -20.5152 24 -22.2 25 -20.5152
		 26 -14.812800000000001 27 -6.0000000000000009 28 2.8128 29 8.5152 30 10.2 31 8.5152
		 32 2.8128 33 -6.0000000000000009 34 -14.812800000000001 35 -20.5152 36 -22.2 37 -20.5152
		 38 -14.812800000000001 39 -6.0000000000000009 40 2.8128 41 8.5152 42 10.2 43 8.5152
		 44 4.4976 45 -0.2976 46 -4.3152 47 -6.0000000000000009 48 -6.0000000000000009 49 -6.0000000000000009
		 50 -6.0000000000000009 51 -6.0000000000000009 52 -6.0000000000000009 53 -6.0000000000000009
		 54 -6.0000000000000009 55 -6.0000000000000009 56 -6.0000000000000009 57 -6.0000000000000009
		 58 -6.0000000000000009 59 -6.0000000000000009 60 -6.0000000000000009 61 -6.0000000000000009
		 62 -6.0000000000000009 63 -6.0000000000000009 64 -6.0000000000000009 65 -6.0000000000000009
		 66 -6.0000000000000009 67 -6.0000000000000009 68 -6.0000000000000009 69 -6.0000000000000009
		 70 -6.0000000000000009 71 -6.0000000000000009 72 -6.0000000000000009 73 -6.0000000000000009
		 74 -6.0000000000000009 75 -6.0000000000000009 76 -6.0000000000000009 77 -6.0000000000000009
		 78 -6.0000000000000009;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "06AE7782-4EF9-D486-97E8-B0888095E0E4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "6DDBC9A9-46C2-3215-62B0-FABF1EB29538";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -7.7790399999999993 2 -7.7790399999999993
		 3 -7.7790399999999993 4 -7.7790399999999993 5 -7.7790399999999993 6 -7.7790399999999993
		 7 -7.7790399999999993 8 -8.6406300000000016 9 -10.97558 10 -14.4478 11 -18.15014
		 12 -19.97888 13 -18.15014 14 -14.70087 15 -12.31151 16 -11.55565 17 -12.07023 18 -12.614760000000002
		 19 -12.07023 20 -11.55565 21 -12.31151 22 -14.70087 23 -18.15014 24 -19.97888 25 -18.15014
		 26 -14.70087 27 -12.31151 28 -11.55565 29 -12.07023 30 -12.614760000000002 31 -12.07023
		 32 -11.55565 33 -12.31151 34 -14.70087 35 -18.15014 36 -19.97888 37 -18.15014 38 -14.70087
		 39 -12.31151 40 -11.55565 41 -12.07023 42 -12.614760000000002 43 -12.45986 44 -12.26315
		 45 -12.3867 46 -13.0362 47 -14.21432 48 -15.34785 49 -15.786070000000002 50 -15.756550000000002
		 51 -15.670819999999999 52 -15.533179999999998 53 -15.34785 54 -15.11907 55 -14.85107
		 56 -14.548080000000002 57 -14.21432 58 -13.854060000000002 59 -13.47157 60 -13.07113
		 61 -12.65707 62 -12.23373 63 -11.80547 64 -11.37669 65 -10.95179 66 -10.5352 67 -10.13138
		 68 -9.74479 69 -9.37989 70 -9.04116 71 -8.73309 72 -8.46015 73 -8.22683 74 -8.03759
		 75 -7.89691 76 -7.80925 77 -7.7790399999999993 78 -7.7790399999999993;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "A04D0FC3-4500-E415-3060-CBB3852C9708";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 25.79189 2 25.79189 3 25.79189 4 25.79189
		 5 25.79189 6 25.79189 7 25.79189 8 28.14461 9 33.66788 10 40.04431 11 45.13084 12 47.17217
		 13 45.13084 14 37.5585 15 25.32551 16 12.92346 17 4.88011 18 2.51135 19 4.88011 20 12.92346
		 21 25.32551 22 37.5585 23 45.13084 24 47.17217 25 45.13084 26 37.5585 27 25.32551
		 28 12.92346 29 4.88011 30 2.51135 31 4.88011 32 12.92346 33 25.32551 34 37.5585 35 45.13084
		 36 47.17217 37 45.13084 38 37.5585 39 25.32551 40 12.92346 41 4.88011 42 2.51135
		 43 4.86794 44 10.50343 45 17.2378 46 22.83696 47 25.04939 48 24.86211 49 24.78513
		 50 24.79039 51 24.80562 52 24.82987 53 24.86211 54 24.90129 55 24.94629 56 24.99602
		 57 25.04939 58 25.10534 59 25.16286 60 25.22101 61 25.278910000000003 62 25.33578
		 63 25.3909 64 25.44368 65 25.49361 66 25.54026 67 25.58332 68 25.62254 69 25.65778
		 70 25.68894 71 25.71598 72 25.7389 73 25.757730000000002 74 25.772480000000005 75 25.78315
		 76 25.78966 77 25.79189 78 25.79189;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "FD955C61-484A-61D8-FA90-84A0F5A85BC5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -3.4016400000000004 2 -3.4016400000000004
		 3 -3.4016400000000004 4 -3.4016400000000004 5 -3.4016400000000004 6 -3.4016400000000004
		 7 -3.4016400000000004 8 -4.21984 9 -6.61795 10 -10.45477 11 -14.690660000000001 12 -16.80271
		 13 -14.690660000000001 14 -10.23887 15 -6.0882300000000011 16 -3.04056 17 -1.23504
		 18 -0.67336 19 -1.23504 20 -3.04056 21 -6.0882300000000011 22 -10.23887 23 -14.690660000000001
		 24 -16.80271 25 -14.690660000000001 26 -10.23887 27 -6.0882300000000011 28 -3.04056
		 29 -1.23504 30 -0.67336 31 -1.23504 32 -3.04056 33 -6.0882300000000011 34 -10.23887
		 35 -14.690660000000001 36 -16.80271 37 -14.690660000000001 38 -10.23887 39 -6.0882300000000011
		 40 -3.04056 41 -1.23504 42 -0.67336 43 -1.28227 44 -2.68233 45 -4.35492 46 -5.98031
		 47 -7.20276 48 -7.86187 49 -8.11562 50 -8.09854 51 -8.04895 52 -7.96926 53 -7.86187
		 54 -7.72916 55 -7.5734900000000005 56 -7.39723 57 -7.20276 58 -6.99249 59 -6.76885
		 60 -6.5343 61 -6.29133 62 -6.04248 63 -5.7903000000000011 64 -5.5374 65 -5.2864 66 -5.03995
		 67 -4.80072 68 -4.57141 69 -4.35473 70 -4.15339 71 -3.9701100000000005 72 -3.80761
		 73 -3.6686099999999997 74 -3.55582 75 -3.47194 76 -3.41966 77 -3.4016400000000004
		 78 -3.4016400000000004;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "C060233D-49D9-8F5C-39FD-6E80957E7156";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "1B90E03E-4CE8-00CA-0796-AE909084A679";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -16.88889 2 -19.25028 3 -23.78799 4 -26.68232
		 5 -27.35721 6 -27.78942 7 -27.98848 8 -27.9639 9 -27.72519 10 -27.28187 11 -26.64346
		 12 -25.81948 13 -25.01373 14 -24.47446 15 -24.27778 16 -24.27778 17 -24.27778 18 -24.27778
		 19 -24.27778 20 -24.27778 21 -24.27778 22 -24.27778 23 -24.27778 24 -24.27778 25 -24.27778
		 26 -24.27778 27 -24.27778 28 -24.27778 29 -24.27778 30 -24.27778 31 -24.27778 32 -24.27778
		 33 -24.27778 34 -24.27778 35 -24.27778 36 -24.27778 37 -24.27778 38 -25.37556 39 -27.99333
		 40 -31.11778 41 -33.73556 42 -34.83333 43 -33.73556 44 -31.11778 45 -27.99333 46 -25.34795
		 47 -24.17007 48 -24.04149 49 -23.86848 50 -23.65508 51 -23.40533 52 -23.12326 53 -22.81293
		 54 -22.47835 55 -22.12358 56 -21.75266 57 -21.36961 58 -20.97849 59 -20.58333 60 -20.18817
		 61 -19.79705 62 -19.41401 63 -19.04308 64 -18.68831 65 -18.35374 66 -18.0434 67 -17.76134
		 68 -17.51159 69 -17.29819 70 -17.12518 71 -16.9966 72 -16.91649 73 -16.88889 74 -16.88889
		 75 -16.88889 76 -16.88889 77 -16.88889 78 -16.88889;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "84D15836-4025-41EC-D69E-C19A38B1E111";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0.23291 3 0.87153 4 1.82569 5 3.00526
		 6 4.32006 7 5.67994 8 6.99474 9 8.17431 10 9.12847 11 9.76709 12 10 13 10 14 10 15 10
		 16 10 17 10 18 10 19 10 20 10 21 10 22 10 23 10 24 10 25 10 26 10 27 10 28 10 29 10
		 30 10 31 10 32 10 33 10 34 10 35 10 36 10 37 10 38 10 39 10 40 10 41 10 42 10 43 10.38776
		 44 11.38776 45 12.7551 46 14.20754 47 15.46647 48 16.29246 49 16.44606 50 16.1311
		 51 15.7172 52 15.21365 53 14.62974 54 13.97476 55 13.25802 56 12.48879 57 11.67638
		 58 10.83008 59 9.95918 60 9.07298 61 8.18076 62 7.29182 63 6.41545 64 5.56095 65 4.73761
		 66 3.95472 67 3.22157 68 2.54747 69 1.94169 70 1.41354 71 0.9723 72 0.62728 73 0.38776
		 74 0.22385 75 0.10204 76 0.02615 77 0 78 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "17669127-4E89-D1E6-D4AF-0C9F826A0D61";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -33.62172 2 -35.75088 3 -39.46088 4 -41.29132
		 5 -40.97258 6 -40.29818 7 -39.352 8 -37.4401 9 -34.27664 10 -30.61156 11 -27.3639
		 12 -25.6495 13 -26.11471 14 -28.80546 15 -32.84493 16 -36.58665 17 -38.84774 18 -39.49771
		 19 -38.84774 20 -36.58665 21 -32.84493 22 -28.668429999999997 23 -25.63873 24 -24.68138
		 25 -25.63873 26 -28.668429999999997 27 -32.84493 28 -36.58665 29 -38.84774 30 -39.49771
		 31 -38.84774 32 -36.58665 33 -32.84493 34 -28.668429999999997 35 -25.63873 36 -24.68138
		 37 -25.63873 38 -29.428359999999998 39 -35.613350000000004 40 -41.99243 41 -46.56612
		 42 -48.18235 43 -46.19393 44 -41.44318 45 -35.70656 46 -30.65913 47 -27.90932 48 -27.05329
		 49 -26.79263 50 -26.94039 51 -27.15011 52 -27.41258 53 -27.71848 54 -28.05862 55 -28.42408
		 56 -28.80637 57 -29.197600000000005 58 -29.59056 59 -29.978820000000002 60 -30.35684
		 61 -30.719959999999997 62 -31.064460000000004 63 -31.387570000000004 64 -31.687450000000002
		 65 -31.963110000000004 66 -32.214390000000009 67 -32.44185 68 -32.64664 69 -32.83036
		 70 -32.99486 71 -33.142050000000005 72 -33.2736 73 -33.3907 74 -33.48868 75 -33.56119
		 76 -33.60623 77 -33.62172 78 -33.62172;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "0ADDC00F-4D69-2B05-F61A-48AFCA46BBA1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 23.93891 2 24.45505 3 25.44445 4 26.034700000000004
		 5 26.08635 6 26.06209 7 25.97431 8 27.17065 9 30.16679 10 33.73414 11 36.6701 12 37.8083
		 13 36.37264 14 31.818560000000005 15 24.79466 16 17.74877 17 13.17747 18 11.82652
		 19 13.17747 20 17.74877 21 24.79466 22 31.783580000000004 23 36.25112 24 37.55952
		 25 36.25112 26 31.783580000000004 27 24.79466 28 17.74877 29 13.17747 30 11.82652
		 31 13.17747 32 17.74877 33 24.79466 34 31.783580000000004 35 36.25112 36 37.55952
		 37 36.25112 38 31.979320000000005 39 25.52759 40 19.21699 41 15.311619999999998 42 14.24379
		 43 15.263580000000001 44 17.725030000000004 45 20.71298 46 23.23564 47 24.229510000000005
		 48 24.12012 49 24.07425 50 24.07074 51 24.07046 52 24.07253 53 24.07605 54 24.08017
		 55 24.08405 56 24.08696 57 24.08827 58 24.08744 59 24.0841 60 24.07801 61 24.0691
		 62 24.05744 63 24.04329 64 24.02706 65 24.00932 66 23.99081 67 23.97237 68 23.95499
		 69 23.93974 70 23.92773 71 23.920110000000005 72 23.91798 73 23.92236 74 23.92941
		 75 23.9346 76 23.9378 77 23.93891 78 23.93891;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "94272962-45D6-9FDA-E4BD-EBA27A7A7200";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 16.9447 2 17.81256 3 19.33652 4 20.24161
		 5 20.48143 6 20.65597 7 20.76704 8 21.13283 9 21.96773 10 23.08377 11 24.09246 12 24.355390000000003
		 13 23.5065 14 21.72514 15 19.83942 16 18.61267 17 18.07656 18 17.95271 19 18.07656
		 20 18.61267 21 19.83942 22 21.65728 23 23.2322 24 23.76939 25 23.2322 26 21.65728
		 27 19.83942 28 18.61267 29 18.07656 30 17.95271 31 18.07656 32 18.61267 33 19.83942
		 34 21.65728 35 23.2322 36 23.76939 37 23.2322 38 22.03294 39 20.9497 40 20.41246
		 41 20.36287 42 20.43175 43 20.38428 44 20.27376 45 20.14874 46 20.04377 47 19.9957
		 48 19.98081 49 19.929280000000002 50 19.849780000000003 51 19.75534 52 19.64756 53 19.52799
		 54 19.39815 55 19.2595 56 19.113440000000004 57 18.96135 58 18.80456 59 18.64442
		 60 18.482250000000004 61 18.31945 62 18.15745 63 17.99779 64 17.84212 65 17.69224
		 66 17.55009 67 17.41777 68 17.29756 69 17.19184 70 17.10313 71 17.03399 72 16.98698
		 73 16.96457 74 16.95622 75 16.94997 76 16.94605 77 16.9447 78 16.9447;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "B339E57D-4632-BDA4-271A-6096D85978C4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 47.88055 2 52.84834 3 61.93821 4 67.69528
		 5 69.39321 6 70.65132 7 71.44525 8 71.80961 9 71.71917 10 71.11967 11 70.03138 12 68.52024
		 13 67.01838 14 65.99875 15 65.55183 16 65.39368 17 65.24949 18 65.2009 19 65.24949
		 20 65.39368 21 65.55183 22 65.62698 23 65.62975 24 65.62357 25 65.62975 26 65.62698
		 27 65.55183 28 65.39368 29 65.24949 30 65.2009 31 65.24949 32 65.39368 33 65.55183
		 34 65.62698 35 65.62975 36 65.62357 37 65.62975 38 67.69135 39 72.42882 40 77.84306
		 41 82.24718 42 84.07775 43 82.33551 44 78.05733 45 72.69955 46 67.91277 47 65.67887
		 48 65.40114 49 65.0635 50 64.67387 51 64.2142 52 63.687570000000008 53 63.09681 54 62.444890000000008
		 55 61.73506 56 60.971140000000005 57 60.15765 58 59.29999 59 58.404520000000005 60 57.478670000000008
		 61 56.531 62 55.57123 63 54.610240000000005 64 53.66009 65 52.733950000000007 66 51.84607
		 67 51.01163 68 50.24666 69 49.56784 70 48.99224 71 48.53709 72 48.21938 73 48.05551
		 74 47.98214 75 47.92706 76 47.8925 77 47.88055 78 47.88055;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "7AF8B125-42CF-1BB4-E238-07BFC887F771";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 14.07111 2 15.31897 3 17.32196 4 18.29332
		 5 18.42846 6 18.46289 7 18.42079 8 18.2622 9 17.97372 10 17.61994 11 17.27308 12 17.00336
		 13 16.87578 14 16.94293 15 17.16144 16 17.37412 17 17.47553 18 17.49975 19 17.47553
		 20 17.37412 21 17.16144 22 16.88686 23 16.67966 24 16.61437 25 16.67966 26 16.88686
		 27 17.16144 28 17.37412 29 17.47553 30 17.49975 31 17.47553 32 17.37412 33 17.16144
		 34 16.88686 35 16.67966 36 16.61437 37 16.67966 38 17.18705 39 18.11552 40 18.96245
		 41 19.43592 42 19.56158 43 19.39049 44 18.88296 45 18.09614 46 17.26944 47 16.82506
		 48 16.73868 49 16.67947 50 16.63566 51 16.58498 52 16.5269 53 16.46087 54 16.38626
		 55 16.3025 56 16.20907 57 16.10558 58 15.991850000000001 59 15.86792 60 15.734210000000001
		 61 15.59146 62 15.4409 63 15.28421 64 15.1236 65 14.961790000000002 66 14.802009999999997
		 67 14.647959999999998 68 14.503780000000003 69 14.373909999999999 70 14.263 71 14.17576
		 72 14.11679 73 14.09038 74 14.08238 75 14.0763 76 14.07245 77 14.07111 78 14.07111;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "53E3C252-4CE2-E777-588C-CA88E1BAF0A3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -13.47463 2 -13.29776 3 -12.50001 4 -11.64908
		 5 -11.26813 6 -10.93563 7 -10.67708 8 -10.44845 9 -10.24313 10 -10.12249 11 -10.13462
		 12 -10.31983 13 -10.62251 14 -10.96526 15 -11.28515 16 -11.51961 17 -11.65191 18 -11.687730000000002
		 19 -11.65191 20 -11.51961 21 -11.28515 22 -11.02044 23 -10.83615 24 -10.78005 25 -10.83615
		 26 -11.02044 27 -11.28515 28 -11.51961 29 -11.65191 30 -11.687730000000002 31 -11.65191
		 32 -11.51961 33 -11.28515 34 -11.02044 35 -10.83615 36 -10.78005 37 -10.83615 38 -10.70382
		 39 -10.16159 40 -9.33974 41 -8.51041 42 -8.12148 43 -8.45747 44 -9.22593 45 -10.07253
		 46 -10.71257 47 -10.95112 48 -10.95248 49 -10.99455 50 -11.065010000000001 51 -11.1492
		 52 -11.2459 53 -11.35386 54 -11.47179 55 -11.59824 56 -11.73166 57 -11.87036 58 -12.012510000000002
		 59 -12.15618 60 -12.29938 61 -12.440120000000002 62 -12.57645 63 -12.70654 64 -12.82877
		 65 -12.94174 66 -13.04434 67 -13.135810000000001 68 -13.21568 69 -13.2838 70 -13.3402
		 71 -13.38506 72 -13.41851 73 -13.44049 74 -13.4549 75 -13.46563 76 -13.472320000000002
		 77 -13.47463 78 -13.47463;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "4531C61F-469B-3CB7-A751-649EFE3DA961";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -8.64662 2 -11.04326 3 -15.465600000000002
		 4 -18.67446 5 -20.44568 6 -22.17949 7 -23.77593 8 -25.3679 9 -26.96622 10 -28.28331
		 11 -28.99364 12 -28.736969999999996 13 -27.71168 14 -26.36519 15 -25.02725 16 -24.0124
		 17 -23.42542 18 -23.262080000000005 19 -23.42542 20 -24.0124 21 -25.02725 22 -26.18416
		 23 -27.017360000000004 24 -27.27748 25 -27.017360000000004 26 -26.18416 27 -25.02725
		 28 -24.0124 29 -23.42542 30 -23.262080000000005 31 -23.42542 32 -24.0124 33 -25.02725
		 34 -26.18416 35 -27.017360000000004 36 -27.27748 37 -27.017360000000004 38 -27.18734
		 39 -28.22067 40 -29.530760000000004 41 -30.70537 42 -31.245320000000003 43 -31.12956
		 44 -30.76143 45 -30.176570000000005 46 -29.66316 47 -29.85653 48 -30.432970000000005
		 49 -30.39247 50 -29.919620000000002 51 -29.32735 52 -28.62657 53 -27.82803 54 -26.94251
		 55 -25.98079 56 -24.95373 57 -23.87233 58 -22.74776 59 -21.59137 60 -20.41472 61 -19.22963
		 62 -18.04817 63 -16.88268 64 -15.74583 65 -14.65055 66 -13.61014 67 -12.63817 68 -11.7485
		 69 -10.95527 70 -10.27275 71 -9.71537 72 -9.29747 73 -9.03327 74 -8.87008 75 -8.74857
		 76 -8.67276 77 -8.64662 78 -8.64662;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "E0E5B370-400A-88D7-C863-9582E2410EAC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 1.53697 2 0.91335 3 -0.33353 4 -1.30055
		 5 -1.78851 6 -2.25743 7 -2.67843 8 -4.12526 9 -6.96271 10 -10.13956 11 -12.65818
		 12 -13.54923 13 -12.24716 14 -8.41918 15 -2.6582100000000004 16 3.05198 17 6.74516
		 18 7.83563 19 6.74516 20 3.05198 21 -2.6582100000000004 22 -8.36258 23 -12.04521
		 24 -13.13137 25 -12.04521 26 -8.36258 27 -2.6582100000000004 28 3.05198 29 6.74516
		 30 7.83563 31 6.74516 32 3.05198 33 -2.6582100000000004 34 -8.36258 35 -12.04521
		 36 -13.13137 37 -12.04521 38 -8.6798 39 -3.82451 40 0.72425 41 3.34672 42 3.97238
		 43 3.19238 44 1.3125700000000002 45 -0.97224 46 -2.9407000000000005 47 -3.88011 48 -4.01856
		 49 -3.99213 50 -3.8496500000000005 51 -3.67392 52 -3.46878 53 -3.23807 54 -2.9856300000000005
		 55 -2.7152300000000005 56 -2.43061 57 -2.13542 58 -1.83325 59 -1.52755 60 -1.22171
		 61 -0.91894 62 -0.62236 63 -0.33493 64 -0.059480000000000005 65 0.20126 66 0.44469
		 67 0.66833 68 0.86972 69 1.04651 70 1.19631 71 1.31678 72 1.40549 73 1.45995 74 1.4925
		 75 1.5167 76 1.53177 77 1.53697 78 1.53697;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "2BFB6171-42D6-0AEA-EDF0-AA8EC8757BC3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 3.634 2 3.77917 3 3.9254000000000002 4 3.8891700000000005
		 5 3.78152 6 3.66498 7 3.55196 8 3.81832 9 4.6899 10 5.84165 11 6.82626 12 7.1493
		 13 6.59355 14 5.16493 15 3.16637 16 1.25818 17 0.04757 18 -0.30767 19 0.04757 20 1.25818
		 21 3.16637 22 5.14255 23 6.47112 24 6.87277 25 6.47112 26 5.14255 27 3.16637 28 1.25818
		 29 0.04757 30 -0.30767 31 0.04757 32 1.25818 33 3.16637 34 5.14255 35 6.47112 36 6.87277
		 37 6.47112 38 5.26365 39 3.24985 40 0.85785 41 -0.97389 42 -1.60127 43 -1.05722 44 0.1759
		 45 1.51251 46 2.49389 47 2.83359 48 2.7847 49 2.76761 50 2.77214 51 2.78053 52 2.79304
		 53 2.8099 54 2.83128 55 2.85728 56 2.88786 57 2.92287 58 2.962 59 3.00482 60 3.0508
		 61 3.09927 62 3.14949 63 3.20067 64 3.25199 65 3.30262 66 3.35176 67 3.39866 68 3.4426
		 69 3.48295 70 3.51912 71 3.55057 72 3.57678 73 3.59723 74 3.6127500000000006 75 3.6243100000000004
		 76 3.6315200000000005 77 3.634 78 3.634;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "9D8EC3BA-4074-FA9B-2200-529B54FAB15C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -42.24383 2 -45.10221 3 -51.3132 4 -55.56115
		 5 -55.13502 6 -54.01993 7 -52.47341 8 -52.36312 9 -57.934609999999992 10 -59.90709
		 11 -59.08849 12 -59.149300000000004 13 -59.142020000000009 14 -62.19168 15 -58.69816
		 16 -63.289770000000004 17 -73.27144 18 -78.87498 19 -73.27144 20 -63.289770000000004
		 21 -58.69816 22 -62.15639 23 -59.15121 24 -59.253510000000006 25 -59.15121 26 -62.15639
		 27 -58.69816 28 -63.289770000000004 29 -73.27144 30 -78.87498 31 -73.27144 32 -63.289770000000004
		 33 -58.69816 34 -62.15639 35 -59.15121 36 -59.253510000000006 37 -59.15121 38 -61.902770000000004
		 39 -69.99721 40 -82.04173 41 -92.92072 42 -96.90394 43 -93.480350000000016 44 -86.62974
		 45 -65.01102 46 -51.16677 47 -49.14624 48 -50.36457 49 -50.83605 50 -50.80427 51 -50.71203
		 52 -50.56392 53 -50.36457 54 -50.11854 55 -49.83042 56 -49.50479 57 -49.14624 58 -48.75935
		 59 -48.34873 60 -47.91899 61 -47.47477 62 -47.0207 63 -46.56145 64 -46.101710000000004
		 65 -45.64619 66 -45.199610000000007 67 -44.76671 68 -44.35225 69 -43.96102 70 -43.59781
		 71 -43.26741 72 -42.97465 73 -42.72434 74 -42.5213 75 -42.37033 76 -42.27625 77 -42.24383
		 78 -42.24383;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "083FB6B1-4FB7-8632-4443-A6AA5760CFA6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -19.554 2 -20.6642 3 -22.12036 4 -22.4756
		 5 -22.46172 6 -22.40272 7 -22.26587 8 -21.11749 9 -19.02542 10 -13.87833 11 -7.53951
		 12 -4.78087 13 -7.8485699999999987 14 -17.68206 15 -28.1641 16 -39.26519 17 -45.6117
		 18 -47.34148 19 -45.6117 20 -39.26519 21 -28.1641 22 -17.7384 23 -7.97012 24 -5.01364
		 25 -7.97012 26 -17.7384 27 -28.1641 28 -39.26519 29 -45.6117 30 -47.34148 31 -45.6117
		 32 -39.26519 33 -28.1641 34 -17.7384 35 -7.97012 36 -5.01364 37 -7.97012 38 -18.05501
		 39 -32.55761 40 -44.95688 41 -51.82317 42 -53.79458 43 -51.38953 44 -44.76371 45 -35.59957
		 46 -22.35507 47 -16.31612 48 -15.710500000000001 49 -15.473150000000002 50 -15.489200000000002
		 51 -15.535750000000002 52 -15.610349999999999 53 -15.710500000000001 54 -15.833690000000002
		 55 -15.97737 56 -16.13902 57 -16.31612 58 -16.50617 59 -16.70669 60 -16.91527 61 -17.12953
		 62 -17.34711 63 -17.56574 64 -17.78318 65 -17.99724 66 -18.20577 67 -18.40667 68 -18.59789
		 69 -18.77739 70 -18.94317 71 -19.09326 72 -19.22569 73 -19.33851 74 -19.42974 75 -19.49741
		 76 -19.53951 77 -19.554 78 -19.554;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "D7F26CAA-4A2E-ACCF-736A-6CABC06ED514";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 12.84912 2 18.46824 3 30.155059999999995
		 4 37.84949 5 37.08539 6 35.07863 7 32.27552 8 28.17138 9 29.49298 10 26.18596 11 18.41446
		 12 14.91024 13 16.21412 14 22.95902 15 18.37899 16 26.49942 17 38.10546 18 43.43224
		 19 38.10546 20 26.49942 21 18.37899 22 22.68117 23 15.28297 24 13.059830000000002
		 25 15.28297 26 22.68117 27 18.37899 28 26.49942 29 38.10546 30 43.43224 31 38.10546
		 32 26.49942 33 18.37899 34 22.68117 35 15.28297 36 13.059830000000002 37 15.28297
		 38 20.96315 39 29.679240000000004 40 41.31162 41 51.18758 42 54.49243 43 51.627 44 46.9252
		 45 27.01284 46 15.32823 47 14.99901 48 15.36 49 15.49813 50 15.488849999999998 51 15.461879999999999
		 52 15.41852 53 15.36 54 15.28757 55 15.202450000000002 56 15.10585 57 14.99901 58 14.883160000000002
		 59 14.75959 60 14.629570000000001 61 14.494449999999999 62 14.35556 63 14.21432 64 14.07215
		 65 13.93053 66 13.79095 67 13.65496 68 13.52414 69 13.40008 70 13.28442 71 13.1788
		 72 13.08488 73 13.00435 74 12.93885 75 12.89007 76 12.85962 77 12.84912 78 12.84912;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "2CD184E8-4C38-0E82-D368-458587FBA021";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -58.277169999999991 2 -49.16326 3 -30.66285
		 4 -18.718130000000002 5 -19.90029 6 -23.00768 7 -27.35905 8 -23.76414 9 0.44737 10 14.00617
		 11 14.0087 12 14.01193 13 14.01122 14 14.00775 15 -16.03997 16 -31.731669999999998
		 17 -33.11451 18 -29.857150000000004 19 -33.11451 20 -31.731669999999998 21 -16.03997
		 22 14.00796 23 14.012540000000001 24 14.01491 25 14.012540000000001 26 14.00796 27 -16.03997
		 28 -31.731669999999998 29 -33.11451 30 -29.857150000000004 31 -33.11451 32 -31.731669999999998
		 33 -16.03997 34 14.00796 35 14.012540000000001 36 14.01491 37 14.012540000000001
		 38 14.00952 39 14.008110000000002 40 14.00769 41 14.00864 42 14.00984 43 14.00864
		 44 14.00645 45 -12.93156 46 -48.9512 47 -62.337500000000006 48 -63.03111 49 -63.297150000000009
		 50 -63.279260000000008 51 -63.2273 52 -63.143769999999996 53 -63.03111 54 -62.891740000000006
		 55 -62.728079999999991 56 -62.54252 57 -62.337500000000006 58 -62.115490000000008
		 59 -61.878980000000006 60 -61.630530000000007 61 -61.372740000000007 62 -61.10827
		 63 -60.83983 64 -60.57018 65 -60.30214999999999 66 -60.03858 67 -59.78238 68 -59.536469999999994
		 69 -59.303810000000006 70 -59.087369999999993 71 -58.890140000000009 72 -58.71511
		 73 -58.56527 74 -58.44361 75 -58.35308 76 -58.296630000000007 77 -58.277169999999991
		 78 -58.277169999999991;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "460A2C0B-45DE-E128-B265-B09E816D976A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -28.01458 2 -23.10525 3 -12.0923 4 -4.23294
		 5 -5.03551 6 -7.11992 7 -9.97535 8 -9.46388 9 7.54635 10 19.33995 11 19.27893 12 19.25251
		 13 19.25745 14 19.290160000000004 15 -8.9295700000000018 16 -18.65429 17 -17.98195
		 18 -15.935879999999997 19 -17.98195 20 -18.65429 21 -8.9295700000000018 22 19.28744
		 23 19.24855 24 19.23498 25 19.24855 26 19.28744 27 -8.9295700000000018 28 -18.65429
		 29 -17.98195 30 -15.935879999999997 31 -17.98195 32 -18.65429 33 -8.9295700000000018
		 34 19.28744 35 19.24855 36 19.23498 37 19.24855 38 19.271 39 19.28554 40 19.29091
		 41 19.27957 42 19.26821 43 19.279590000000002 44 19.31519 45 -5.32446 46 -26.342910000000003
		 47 -28.40609 48 -28.42067 49 -28.42184 50 -28.42184 51 -28.42177 52 -28.42147 53 -28.42067
		 54 -28.419070000000005 55 -28.41633 56 -28.41211 57 -28.40609 58 -28.39799 59 -28.38757
		 60 -28.37465 61 -28.35914 62 -28.34103 63 -28.320400000000003 64 -28.29743 65 -28.27239
		 66 -28.24564 67 -28.21765 68 -28.18896 69 -28.16018 70 -28.13199 71 -28.10513 72 -28.08036
		 73 -28.05846 74 -28.04022 75 -28.02637 76 -28.01762 77 -28.01458 78 -28.01458;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "98C2E78D-493B-F8F7-331C-19A6CB98EA1C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 38.18621 2 33.49985 3 24.61212 4 19.30724
		 5 19.81779 6 21.17464 7 23.11175 8 19.92943 9 8.74459 10 5.43822 11 5.29696 12 5.2314
		 13 5.24388 14 5.32396 15 11.98986 16 20.7838 17 22.588930000000005 18 20.92326 19 22.588930000000005
		 20 20.7838 21 11.98986 22 5.31747 23 5.22131 24 5.18614 25 5.22131 26 5.31747 27 11.98986
		 28 20.7838 29 22.588930000000005 30 20.92326 31 22.588930000000005 32 20.7838 33 11.98986
		 34 5.31747 35 5.22131 36 5.18614 37 5.22131 38 5.27761 39 5.31293 40 5.32576 41 5.29853
		 42 5.27073 43 5.29856 44 5.38246 45 11.68446 46 31.446430000000003 47 41.16557 48 41.69203
		 49 41.8954 50 41.8817 51 41.84193 52 41.77805 53 41.69203 54 41.58581 55 41.46136
		 56 41.32062 57 41.16557 58 40.99818 59 40.82045 60 40.6344 61 40.44206 62 40.24547
		 63 40.04668 64 39.84775 65 39.65076 66 39.45778 67 39.27087 68 39.0921 69 38.92353
		 70 38.76721 71 38.62517 72 38.49944 73 38.39206 74 38.30502 75 38.24036 76 38.20009
		 77 38.18621 78 38.18621;
createNode animCurveTA -n "CTRL_Wrist_L_rotateX";
	rename -uid "BFF7B256-4900-1C88-1A7F-C7AE32E312BD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 -0.624 9 -2.112
		 10 -3.8880000000000003 11 -5.376 12 -6.0000000000000009 13 -5.376 14 -3.8880000000000003
		 15 -2.112 16 -0.624 17 0 18 0 19 0 20 -0.624 21 -2.112 22 -3.8880000000000003 23 -5.376
		 24 -6.0000000000000009 25 -5.376 26 -3.8880000000000003 27 -2.112 28 -0.624 29 0
		 30 0 31 0 32 -0.624 33 -2.112 34 -3.8880000000000003 35 -5.376 36 -6.0000000000000009
		 37 -5.376 38 -3.8880000000000003 39 -2.112 40 -0.624 41 0 42 0 43 0 44 0 45 0 46 0
		 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0
		 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Wrist_L_rotateY";
	rename -uid "0349DDD5-490B-D6A4-E6A9-AEB21AC7ABBA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 1.8148100000000003 3 5.18519 4 7 5 6.83696
		 6 6.38993 7 5.72201 8 4.89632 9 3.9759599999999997 10 3.02404 11 2.10368 12 1.27799
		 13 0.61007 14 0.16304 15 0 16 0 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0
		 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0 43 0
		 44 0 45 0 46 0 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0
		 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0
		 78 0;
createNode animCurveTA -n "CTRL_Wrist_L_rotateZ";
	rename -uid "9A1A33EA-44C0-E30D-DE21-4FAE9761095E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0.832 9 2.816
		 10 5.184 11 7.168 12 8 13 7.168 14 6.016 15 5.632 16 6.016 17 7.168 18 8 19 7.168
		 20 6.016 21 5.632 22 6.016 23 7.168 24 8 25 7.168 26 6.016 27 5.632 28 6.016 29 7.168
		 30 8 31 7.168 32 6.016 33 5.632 34 6.016 35 7.168 36 8 37 7.168 38 6.016 39 5.632
		 40 6.016 41 7.168 42 8 43 7.168 44 5.184 45 2.816 46 0.832 47 0 48 0 49 0 50 0 51 0
		 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0
		 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "5FC7EB98-40EC-97C7-2665-A59E8D94299B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "6DE3FEFB-46D5-425E-F99D-FF8809FBE6AA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "40483557-4677-EA22-5478-3BADD4472C57";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 78 -44;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "A1E93EEE-4227-7B6A-3924-89B891A25659";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "92ACD4A4-42C2-7BC7-3ABD-62A5BCAF9F11";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "AF82D0E8-4CD1-BD2C-1DAB-A2B88B83730A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 78 -58.000000000000007;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "9E9C34ED-4925-FF94-CEAD-828C95387E64";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "09232D5F-48D1-7F7D-2581-BC959ACBDB31";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "49AA5F7A-4424-2770-6F73-919515B46975";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 78 -58.000000000000007;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "1488F326-4D8C-DC0E-9124-47A1813932D7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "03190E83-46D3-43D6-A994-0A8BAB248785";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "0A022DA3-4B8E-39A4-C462-DC82D932FA94";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 78 -44;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "38C3C2D9-40D9-61BF-B7D9-889D408F6AC0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "3AA82940-4A05-9281-6F98-F9A948FD734A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "776CC8C8-4613-0F4B-189C-F2BDC4C07E35";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 78 -58.000000000000007;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "FC8CABC3-4887-5794-D58B-31B52C40DC65";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "B973B8CE-4257-D2C0-AA47-9CA3CED5B1ED";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "7D92056A-4771-3C60-5FA8-B4806F8440B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 78 -58.000000000000007;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "849D463C-430B-EA54-6C19-B3BBFF3438A6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "1D1CD47E-45E5-BE65-DF0A-CDBB809D1A71";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "D12B63FA-4B5B-1B4B-FDDA-DBBDBA5AC493";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 78 -44;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "F40569A5-402B-1C30-3B42-93852B4BEF43";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "45490BE7-4E5E-4A5A-87D8-3DAA82C5003B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "51F2E379-429F-EE21-C746-93A6C9E8DB23";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 78 -58.000000000000007;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "08175936-43CC-00D2-2642-DFAFD9E831A3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "9B23F335-4979-0E52-6D58-419FCF96088B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "6C7FB34C-4C04-EB36-E408-7499A6F44897";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 78 -58.000000000000007;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "5D0EF6E1-432C-32E9-F631-FA925A616E7E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "4CE38281-4FD8-44B2-CCD6-3B8916BD09E2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "30F37731-4F8F-8972-A945-AAAFAAA93FA7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 78 -44;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "F1FFF980-4ECD-7059-042B-8E90E080E1D9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "CA00D004-43C7-B353-9916-3DB629238E09";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "2519D2CC-4B6F-DF28-93C9-4F9E0D71A2D3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 78 -58.000000000000007;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "ED68B9C3-4CA2-6F81-F0B8-D58406F8E12D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "5C8221DA-4855-468D-5385-74BABF6EB950";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "AD1A7F98-4FFA-EE85-1D0D-57946EA21CC7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 78 -58.000000000000007;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "4D5AE3D7-4E78-C2D6-F059-F296C9A3D13A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -5.21087 2 -7.03393 3 -9.64513 4 -10.27894
		 5 -9.2397600000000022 6 -7.8826000000000009 7 -6.32828 8 -5.5346 9 -5.98332 10 -7.05956
		 11 -8.052 12 -8.1260900000000014 13 -6.58328 14 -3.15106 15 1.3235500000000002 16 5.38066
		 17 7.91357 18 8.65276 19 7.91357 20 5.38066 21 1.3235500000000002 22 -3.00581 23 -6.01793
		 24 -6.94804 25 -6.01793 26 -3.00581 27 1.3235500000000002 28 5.38066 29 7.91357 30 8.65276
		 31 7.91357 32 5.38066 33 1.3235500000000002 34 -3.00581 35 -6.01793 36 -6.94804 37 -6.01793
		 38 -3.79575 39 -0.93678000000000006 40 1.9921999999999997 41 3.9852900000000004 42 4.56913
		 43 4.4745 44 4.58487 45 5.41822 46 7.02072 47 8.8322 48 10.12428 49 10.48854 50 10.20218
		 51 9.80449 52 9.30816 53 8.72602 54 8.07082 55 7.3550500000000012 56 6.59088 57 5.78997
		 58 4.96347 59 4.12193 60 3.27529 61 2.4328400000000006 62 1.60323 63 0.79448 64 0.013990000000000002
		 65 -0.73141 66 -1.43541 67 -2.09216 68 -2.69619 69 -3.24229 70 -3.72539 71 -4.14043
		 72 -4.48215 73 -4.74494 74 -4.94221 75 -5.08851 76 -5.17953 77 -5.21087 78 -5.21087;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "D5059D93-4EA2-2912-4217-C898EC705448";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 18.23934 2 17.92417 3 17.34406 4 17.06483
		 5 17.15446 6 17.30655 7 17.50263 8 19.01338 9 22.30801 10 26.16835 11 29.40155 12 30.843849999999996
		 13 29.71243 14 25.44613 15 18.6327 16 11.70049 17 7.1818600000000012 18 5.84324 19 7.1818600000000012
		 20 11.70049 21 18.6327 22 25.47405 23 29.8337 24 31.10931 25 29.8337 26 25.47405
		 27 18.6327 28 11.70049 29 7.1818600000000012 30 5.84324 31 7.1818600000000012 32 11.70049
		 33 18.6327 34 25.47405 35 29.8337 36 31.10931 37 29.8337 38 25.31785 39 18.22028
		 40 11.1448 41 6.5992 42 5.25824 43 6.67047 44 10.09002 45 14.26006 46 17.84281 47 19.45276
		 48 19.58059 49 19.61514 50 19.58731 51 19.54909 52 19.50182 53 19.44684 54 19.38546
		 55 19.319 56 19.248700000000003 57 19.17576 58 19.10133 59 19.02645 60 18.95208 61 18.879080000000002
		 62 18.8082 63 18.74006 64 18.67521 65 18.61406 66 18.55695 67 18.50411 68 18.45573
		 69 18.41193 70 18.37283 71 18.33851 72 18.30913 73 18.28489 74 18.26563 75 18.25132
		 76 18.24241 77 18.23934 78 18.23934;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "871228B9-4631-F866-0361-3488EEDDA8D8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -16.32367 2 -17.41375 3 -19.37664 4 -20.5809
		 5 -20.84365 6 -20.99607 7 -21.03532 8 -21.21572 9 -21.73191 10 -22.4536 11 -23.07437
		 12 -23.08533 13 -22.20808 14 -20.58639 15 -18.90885 16 -17.82692 17 -17.35404 18 -17.24596
		 19 -17.35404 20 -17.82692 21 -18.90885 22 -20.48406 23 -21.8183 24 -22.26718 25 -21.8183
		 26 -20.48406 27 -18.90885 28 -17.82692 29 -17.35404 30 -17.24596 31 -17.35404 32 -17.82692
		 33 -18.90885 34 -20.48406 35 -21.8183 36 -22.26718 37 -21.8183 38 -21.051810000000003
		 39 -20.76292 40 -21.18244 41 -21.99497 42 -22.43735 43 -21.965430000000005 44 -20.89735
		 45 -19.67635 46 -18.59135 47 -17.93945 48 -17.67805 49 -17.53811 50 -17.48572 51 -17.43419
		 52 -17.38273 53 -17.33051 54 -17.27672 55 -17.22071 56 -17.16199 57 -17.10031 58 -17.03564
		 59 -16.96824 60 -16.89855 61 -16.82726 62 -16.75525 63 -16.68356 64 -16.61338 65 -16.54602
		 66 -16.4829 67 -16.42548 68 -16.37529 69 -16.33391 70 -16.3029 71 -16.28384 72 -16.27828
		 73 -16.28769 74 -16.30308 75 -16.31434 76 -16.32129 77 -16.32367 78 -16.32367;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "0EC469E5-4D95-4A44-B3E5-129BB44C7034";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 36.51305 2 41.53286 3 50.10984 4 54.57299
		 5 54.580080000000009 6 53.9478 7 52.78658 8 51.4561 9 50.18427 10 48.86972 11 47.42603
		 12 45.80209 13 44.05435 14 42.24275 15 40.513880000000007 16 38.99097 17 37.91687
		 18 37.5871 19 37.91687 20 38.99097 21 40.513880000000007 22 41.85502 23 42.61846
		 24 42.8276 25 42.61846 26 41.85502 27 40.513880000000007 28 38.99097 29 37.91687
		 30 37.5871 31 37.91687 32 38.99097 33 40.513880000000007 34 41.85502 35 42.61846
		 36 42.8276 37 42.61846 38 43.99253 39 47.54273 40 51.5165 41 54.78128000000001 42 56.198330000000006
		 43 54.25735 44 49.33796 45 42.80071 46 36.32861 47 32.23741 48 30.595720000000004
		 49 29.958409999999997 50 30.0228 51 30.166969999999996 52 30.3787 53 30.64551 54 30.955050000000004
		 55 31.29548 56 31.65574 57 32.0258 58 32.39683 59 32.7613 60 33.1131 61 33.44756
		 62 33.76141 63 34.05284 64 34.32133 65 34.56763 66 34.79359 67 35.00205 68 35.19659
		 69 35.38136 70 35.56079 71 35.73933 72 35.92109 73 36.10955 74 36.28091 75 36.40751
		 76 36.48605 77 36.51305 78 36.51305;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "88875BA9-4730-06D9-3B3E-AE9A14774379";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -10.6444 2 -11.88807 3 -13.875040000000002
		 4 -14.83829 5 -14.89982 6 -14.84702 7 -14.691480000000002 8 -14.47032 9 -14.21255
		 10 -13.911660000000001 11 -13.56617 12 -13.18176 13 -12.793830000000002 14 -12.4303
		 15 -12.1048 16 -11.81177 17 -11.59056 18 -11.52071 19 -11.59056 20 -11.81177 21 -12.1048
		 22 -12.33458 23 -12.44798 24 -12.47606 25 -12.44798 26 -12.33458 27 -12.1048 28 -11.81177
		 29 -11.59056 30 -11.52071 31 -11.59056 32 -11.81177 33 -12.1048 34 -12.33458 35 -12.44798
		 36 -12.47606 37 -12.44798 38 -12.857570000000003 39 -13.83044 40 -14.885319999999998
		 41 -15.70637 42 -16.04156 43 -15.633710000000002 44 -14.53885 45 -12.9689 46 -11.32443
		 47 -10.28063 48 -9.88485 49 -9.7181900000000017 50 -9.71401 51 -9.72551 52 -9.75011
		 53 -9.78516 54 -9.82805 55 -9.87632 56 -9.92775 57 -9.98036 58 -10.03252 59 -10.08291
		 60 -10.13053 61 -10.17473 62 -10.21518 63 -10.25182 64 -10.2849 65 -10.31489 66 -10.34248
		 67 -10.36857 68 -10.39418 69 -10.42042 70 -10.44847 71 -10.47949 72 -10.51459 73 -10.55471
		 74 -10.59283 75 -10.62097 76 -10.63841 77 -10.6444 78 -10.6444;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "80AD6F70-455D-DD75-6C5C-5CB38D19CF8B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 12.692430000000002 2 12.78362 3 12.5364
		 4 12.24239 5 12.30585 6 12.44118 7 12.62802 8 12.79514 9 12.90107 10 12.96711 11 13.015910000000002
		 12 13.06773 13 13.14669 14 13.27053 15 13.41234 16 13.52543 17 13.58253 18 13.5968
		 19 13.58253 20 13.52543 21 13.41234 22 13.2725 23 13.16976 24 13.13779 25 13.16976
		 26 13.2725 27 13.41234 28 13.52543 29 13.58253 30 13.5968 31 13.58253 32 13.52543
		 33 13.41234 34 13.2725 35 13.16976 36 13.13779 37 13.16976 38 13.24832 39 13.29614
		 40 13.24207 41 13.10188 42 13.00806 43 13.19011 44 13.54975 45 13.78959 46 13.75186
		 47 13.62076 48 13.58095 49 13.54048 50 13.50992 51 13.47612 52 13.43935 53 13.39982
		 54 13.357770000000002 55 13.31347 56 13.26731 57 13.21972 58 13.17123 59 13.12243
		 60 13.07392 61 13.02631 62 12.98021 63 12.93617 64 12.89469 65 12.85623 66 12.82119
		 67 12.78991 68 12.76267 69 12.73972 70 12.72129 71 12.70758 72 12.69879 73 12.69511
		 74 12.69409 75 12.693220000000002 76 12.69264 77 12.692430000000002 78 12.692430000000002;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "47AC5B81-41E2-9061-F29F-3D8EC53FFEDE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -37.39798 2 -40.41497 3 -45.73803 4 -48.97464
		 5 -49.850940000000008 6 -50.46051 7 -50.79586 8 -50.85902 9 -50.7083 10 -50.4114
		 11 -49.96803 12 -49.28208 13 -48.40799 14 -47.524910000000006 15 -46.87 16 -46.54738
		 17 -46.403720000000007 18 -46.3712 19 -46.403720000000007 20 -46.54738 21 -46.87
		 22 -47.31648 23 -47.67518 24 -47.79233 25 -47.67518 26 -47.31648 27 -46.87 28 -46.54738
		 29 -46.403720000000007 30 -46.3712 31 -46.403720000000007 32 -46.54738 33 -46.87
		 34 -47.31648 35 -47.67518 36 -47.79233 37 -47.67518 38 -48.4647 39 -50.93289 40 -54.34716
		 41 -57.4626 42 -58.78839 43 -57.440619999999996 44 -54.31688 45 -50.69289 46 -47.60534
		 47 -46.08018 48 -45.74471 49 -45.49412 50 -45.30182 51 -45.08323 52 -44.83837 53 -44.56711
		 54 -44.26936 55 -43.94527 56 -43.59537 57 -43.22072 58 -42.82297 59 -42.4045 60 -41.96843
		 61 -41.51866 62 -41.0599 63 -40.59764 64 -40.13815 65 -39.68841 66 -39.25607 67 -38.84933
		 68 -38.47686 69 -38.14768 70 -37.87099 71 -37.656000000000006 72 -37.51179 73 -37.44702
		 74 -37.42677 75 -37.41127 76 -37.40141 77 -37.39798 78 -37.39798;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "1646DAD0-4392-7544-660F-BBB9150ADD33";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -14.71557 2 -12.62302 3 -8.61065 4 -5.9509
		 5 -5.21013 6 -4.68743 7 -4.39866 8 -5.01114 9 -6.76767 10 -9.06609 11 -11.31165 12 -12.8817
		 13 -13.09328 14 -11.34896 15 -7.90563 16 -4.21466 17 -1.8005999999999998 18 -1.08314
		 19 -1.8005999999999998 20 -4.21466 21 -7.90563 22 -11.556 23 -13.90123 24 -14.59216
		 25 -13.90123 26 -11.556 27 -7.90563 28 -4.21466 29 -1.8005999999999998 30 -1.08314
		 31 -1.8005999999999998 32 -4.21466 33 -7.90563 34 -11.556 35 -13.90123 36 -14.59216
		 37 -13.90123 38 -10.40281 39 -4.2947700000000006 40 1.88966 41 6.15356 42 7.63744
		 43 6.15023 44 2.45337 45 -2.27737 46 -6.62798 47 -8.77714 48 -9.11239 49 -9.3414
		 50 -9.49336 51 -9.66171 52 -9.84641 53 -10.04751 54 -10.265 55 -10.49863 56 -10.74778
		 57 -11.01141 58 -11.28799 59 -11.57549 60 -11.87141 61 -12.17275 62 -12.47612 63 -12.77771
		 64 -13.07342 65 -13.35888 66 -13.629500000000002 67 -13.88054 68 -14.107160000000002
		 69 -14.30447 70 -14.467550000000001 71 -14.591520000000001 72 -14.67153 73 -14.702820000000001
		 74 -14.707870000000002 75 -14.711950000000002 76 -14.71462 77 -14.71557 78 -14.71557;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "47F3AC4D-48E2-3EE3-C74C-F78896F80E08";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 14.38461 2 14.910930000000002 3 15.739869999999998
		 4 16.20584 5 16.41273 6 16.60365 7 16.7771 8 17.80374 9 20.01968 10 22.60508 11 24.71604
		 12 25.495900000000002 13 24.464090000000002 14 21.44434 15 17.04192 16 12.81986 17 10.16538
		 18 9.39245 19 10.16538 20 12.81986 21 17.04192 22 21.41353 23 24.3241 24 25.19663
		 25 24.3241 26 21.41353 27 17.04192 28 12.81986 29 10.16538 30 9.39245 31 10.16538
		 32 12.81986 33 17.04192 34 21.41353 35 24.3241 36 25.19663 37 24.3241 38 21.5785
		 39 17.29519 40 12.67305 41 9.36701 42 8.28671 43 9.4107 44 11.95035 45 14.73681 46 16.89167
		 47 17.82566 48 17.94431 49 17.95551 50 17.88921 51 17.80383 52 17.70094 53 17.58207
		 54 17.44873 55 17.30238 56 17.14447 57 16.9764 58 16.79963 59 16.61562 60 16.42594
		 61 16.232250000000004 62 16.03638 63 15.840330000000002 64 15.6463 65 15.45671 66 15.27419
		 67 15.101570000000002 68 14.94189 69 14.79832 70 14.67412 71 14.572600000000001 72 14.496990000000002
		 73 14.45042 74 14.42265 75 14.401970000000002 76 14.38906 77 14.38461 78 14.38461;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "6141FF96-414A-97F9-4924-D6BAC3EC0E3B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -80.84556 2 -90.31813 3 -104.49213 4 -110.96261
		 5 -110.39512 6 -108.83169000000001 7 -106.45542 8 -109.65414 9 -120.73769 10 -132.77834
		 11 -140.84455 12 -143.26181 13 -138.86988 14 -129.80231 15 -114.18464 16 -117.13285000000002
		 17 -99.95544 18 -95.60163 19 -99.95544 20 -117.13285000000002 21 -114.18464 22 -129.36208
		 23 -138.00466 24 -141.82301 25 -138.00466 26 -129.36208 27 -114.18464 28 -117.13285000000002
		 29 -99.95544 30 -95.60163 31 -99.95544 32 -117.13285000000002 33 -114.18464 34 -129.36208
		 35 -138.00466 36 -141.82301 37 -138.00466 38 -135.49885 39 -138.59938 40 -106.73275
		 41 -85.95841 42 -81.97689 43 -86.85259 44 -102.33326 45 -121.62369 46 -88.740250000000017
		 47 -90.42495 48 -91.85136 49 -92.38536 50 -92.34968 51 -92.24584 52 -92.07835 53 -91.85136
		 54 -91.56879 55 -91.2344 56 -90.851880000000008 57 -90.42495 58 -89.95739 59 -89.45317
		 60 -88.91646 61 -88.351720000000014 62 -87.76376 63 -87.15782 64 -86.53954 65 -85.9151
		 66 -85.29116 67 -84.67496 68 -84.07425 69 -83.49729 70 -82.95285 71 -82.4501 72 -81.99851
		 73 -81.60778000000002 74 -81.28766 75 -81.04779 76 -80.89749 77 -80.84556 78 -80.84556;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "EF0F1C9B-484D-CC1D-2C3B-3C9E60F80584";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 64.34277 2 61.59583 3 54.32302 4 48.87968
		 5 49.43442000000001 6 50.87862 7 52.85912 8 54.33403 9 54.05865 10 51.69192 11 49.12827
		 12 49.45364 13 54.33008 14 61.85495 15 66.35292 16 57.877170000000007 17 57.24119
		 18 56.11413 19 57.24119 20 57.877170000000007 21 66.35292 22 62.37917 23 56.31642
		 24 53.831740000000011 25 56.31642 26 62.37917 27 66.35292 28 57.877170000000007 29 57.24119
		 30 56.11413 31 57.24119 32 57.877170000000007 33 66.35292 34 62.37917 35 56.31642
		 36 53.831740000000011 37 56.31642 38 61.63992 39 58.2861 40 64.73149 41 60.720349999999996
		 42 58.539980000000007 43 60.397120000000008 44 62.406479999999995 45 57.388780000000004
		 46 62.92264 47 58.10569 48 56.90164 49 56.42774 50 56.45982 51 56.55283 52 56.701800000000006
		 53 56.90164 54 57.14718 55 57.43319000000001 56 57.754430000000006 57 58.10569 58 58.48178999999999
		 59 58.87765000000001 60 59.288250000000005 61 59.708720000000007 62 60.13427 63 60.56031
		 64 60.982350000000004 65 61.39611 66 61.79744 67 62.182350000000007 68 62.54703 69 62.88781
		 70 63.20113 71 63.48357 72 63.73177 73 63.942419999999991 74 64.11224 75 64.23789
		 76 64.31592 77 64.34277 78 64.34277;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "6DF7EAC0-4B92-CC7C-8AD9-F6B3422B1EA2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -50.88162 2 -60.588760000000008 3 -75.15693
		 4 -81.81258 5 -81.22923 6 -79.62154 7 -77.177 8 -79.72962 9 -89.8038 10 -101.28544
		 11 -109.47423 12 -112.45422 13 -108.54386 14 -97.09708 15 -75.43958 16 -72.29854
		 17 -52.04863 18 -46.42156 19 -52.04863 20 -72.29854 21 -75.43958 22 -96.72032 23 -108.07001
		 24 -111.99457 25 -108.07001 26 -96.72032 27 -75.43958 28 -72.29854 29 -52.04863 30 -46.42156
		 31 -52.04863 32 -72.29854 33 -75.43958 34 -96.72032 35 -108.07001 36 -111.99457 37 -108.07001
		 38 -101.33816 39 -95.94137 40 -60.163740000000004 41 -36.40884 42 -31.252860000000002
		 43 -37.17978 44 -55.32147 45 -78.59776 46 -53.62376 47 -59.08689 48 -60.27315999999999
		 49 -60.714570000000009 50 -60.68512 51 -60.599380000000004 52 -60.460969999999996
		 53 -60.27315999999999 54 -60.038989999999991 55 -59.76133 56 -59.44303 57 -59.08689
		 58 -58.695840000000004 59 -58.27291 60 -57.82139999999999 61 -57.34484 62 -56.84712
		 63 -56.33253 64 -55.8058 65 -55.27213 66 -54.73724 67 -54.2074 68 -53.6894 69 -53.19054
		 70 -52.71862 71 -52.28182000000001 72 -51.88868 73 -51.54793 74 -51.26834 75 -51.05861
		 76 -50.92708 77 -50.88162 78 -50.88162;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "47EC588D-4965-4082-D041-7AB582F98D05";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -61.11366000000001 2 -51.70491 3 -32.81611
		 4 -20.85434 5 -22.02572 6 -25.11973 7 -29.4832 8 -31.675420000000003 9 -30.463719999999995
		 10 -28.347500000000004 11 -27.56997 12 -29.94939 13 -36.20306 14 -35.87729 15 -20.97919
		 16 14.00922 17 14.01961 18 14.02472 19 14.01961 20 14.00922 21 -20.97919 22 -36.72375
		 23 -39.49935 24 -37.12792 25 -39.49935 26 -36.72375 27 -20.97919 28 14.00922 29 14.01961
		 30 14.02472 31 14.01961 32 14.00922 33 -20.97919 34 -36.72375 35 -39.49935 36 -37.12792
		 37 -39.49935 38 -25.86684 39 14.00691 40 14.024000000000001 41 14.04143 42 14.04783
		 43 14.041470000000002 44 14.02487 45 14.00763 46 -46.46943 47 -65.16104 48 -65.85381
		 49 -66.1197 50 -66.10182 51 -66.04988 52 -65.96639 53 -65.85381 54 -65.71456 55 -65.55106
		 56 -65.36574 57 -65.16104 58 -64.93943 59 -64.70341 60 -64.45554 61 -64.19841 62 -63.93469
		 63 -63.66706 64 -63.398269999999989 65 -63.131140000000009 66 -62.86849 67 -62.613210000000009
		 68 -62.36821 69 -62.136420000000008 70 -61.92079 71 -61.72431000000001 72 -61.549940000000007
		 73 -61.40067 74 -61.279470000000011 75 -61.189280000000004 76 -61.13304 77 -61.11366000000001
		 78 -61.11366000000001;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "7DA29127-45BA-39E1-A0DD-3B9584D97462";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 26.74195 2 22.22072 3 11.99143 4 4.68961
		 5 5.43221 6 7.36536 7 10.0205 8 11.5082 9 11.13973 10 10.11068 11 9.73182 12 11.2236
		 13 14.979610000000001 14 17.97324 15 12.660240000000002 16 -19.27303 17 -19.21317
		 18 -19.1946 19 -19.21317 20 -19.27303 21 12.660240000000002 22 18.55153 23 16.89671
		 24 15.53075 25 16.89671 26 18.55153 27 12.660240000000002 28 -19.27303 29 -19.21317
		 30 -19.1946 31 -19.21317 32 -19.27303 33 12.660240000000002 34 18.55153 35 16.89671
		 36 15.53075 37 16.89671 38 13.06321 39 -19.30228 40 -19.19699 41 -19.15074 42 -19.1379
		 43 -19.15064 44 -19.194090000000003 45 -19.29075 46 26.57326 47 27.88034 48 28.03912
		 49 28.09698 50 28.09314 51 28.08195 52 28.06383 53 28.03912 54 28.00813 55 27.97114
		 56 27.92845 57 27.88034 58 27.82716 59 27.76928 60 27.70714 61 27.64122 62 27.57209
		 63 27.50039 64 27.426840000000002 65 27.35222 66 27.27741 67 27.20333 68 27.13099
		 69 27.061440000000005 70 26.99578 71 26.93515 72 26.88072 73 26.83365 74 26.79512
		 75 26.76626 76 26.74819 77 26.74195 78 26.74195;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "76095379-4423-B0AD-AE30-DD9C8C84D7E3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -41.04848 2 -36.09058 3 -26.7037 4 -21.14581
		 5 -21.67736 6 -23.09435 7 -25.12563 8 -26.01706 9 -25.16635 10 -23.96362 11 -23.51716
		 12 -24.61217 13 -27.58617 14 -25.18378 15 -14.32684 16 -5.28271 17 -5.12775 18 -5.07573
		 19 -5.12775 20 -5.28271 21 -14.32684 22 -25.56412 23 -29.18349 24 -28.02596 25 -29.18349
		 26 -25.56412 27 -14.32684 28 -5.28271 29 -5.12775 30 -5.07573 31 -5.12775 32 -5.28271
		 33 -14.32684 34 -25.56412 35 -29.18349 36 -28.02596 37 -29.18349 38 -19.13878 39 -5.35268
		 40 -5.08254 41 -4.94315 42 -4.90114 43 -4.94281 44 -5.07427 45 -5.32549 46 -29.181230000000003
		 47 -43.56954 48 -44.01465 49 -44.18661 50 -44.17503 51 -44.1414 52 -44.08738 53 -44.01465
		 54 -43.92485 55 -43.81962 56 -43.70063 57 -43.56954 58 -43.42803 59 -43.27778 60 -43.12048
		 61 -42.95786 62 -42.79163 63 -42.62352 64 -42.455280000000009 65 -42.28865 66 -42.12538
		 67 -41.96722 68 -41.81591 69 -41.67319 70 -41.54081 71 -41.4205 72 -41.31398 73 -41.22298
		 74 -41.14921 75 -41.0944 76 -41.06025 77 -41.04848 78 -41.04848;
createNode animCurveTA -n "CTRL_Wrist_R_rotateX";
	rename -uid "7A546646-4385-81CD-6EC1-9D98DCC10319";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9 0 10 0
		 11 0 12 0 13 0 14 -0.624 15 -2.112 16 -3.8880000000000003 17 -5.376 18 -6.0000000000000009
		 19 -5.376 20 -3.8880000000000003 21 -2.112 22 -0.624 23 0 24 0 25 0 26 -0.624 27 -2.112
		 28 -3.8880000000000003 29 -5.376 30 -6.0000000000000009 31 -5.376 32 -3.8880000000000003
		 33 -2.112 34 -0.624 35 0 36 0 37 0 38 -0.624 39 -2.112 40 -3.8880000000000003 41 -5.376
		 42 -6.0000000000000009 43 -5.376 44 -3.8880000000000003 45 -2.112 46 -0.624 47 0
		 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0
		 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Wrist_R_rotateY";
	rename -uid "635768CA-4BE4-E026-B622-E489E96AD569";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 1.8148100000000003 3 5.18519 4 7 5 6.83696
		 6 6.38993 7 5.72201 8 4.89632 9 3.9759599999999997 10 3.02404 11 2.10368 12 1.27799
		 13 0.61007 14 0.16304 15 0 16 0 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0
		 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0 43 0
		 44 0 45 0 46 0 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0
		 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0
		 78 0;
createNode animCurveTA -n "CTRL_Wrist_R_rotateZ";
	rename -uid "2FAAFB27-4A9E-43B2-DA80-DF935BB4C906";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 -0.832 9 -2.816
		 10 -5.184 11 -7.168 12 -8 13 -7.168 14 -6.016 15 -5.632 16 -6.016 17 -7.168 18 -8
		 19 -7.168 20 -6.016 21 -5.632 22 -6.016 23 -7.168 24 -8 25 -7.168 26 -6.016 27 -5.632
		 28 -6.016 29 -7.168 30 -8 31 -7.168 32 -6.016 33 -5.632 34 -6.016 35 -7.168 36 -8
		 37 -7.168 38 -6.016 39 -5.632 40 -6.016 41 -7.168 42 -8 43 -7.168 44 -5.184 45 -2.816
		 46 -0.832 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0
		 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "DEA63F56-48C7-6A9C-2BDF-5B91ED10723A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "C8CAC170-41EE-4737-D4E6-DFB632087F7F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "23879EDA-4F44-722C-FE51-2DBAC4F796FA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 78 44;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "DFFBD4BE-4A74-DDBD-B7EF-0D94ECE290FE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "D6DB4BBB-4E5D-A1A2-B2B4-A1A13F0A0350";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "5C3EF3C0-44EF-C126-B10C-A5B3409633D9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 78 58.000000000000007;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "EB7974E9-490B-6FEF-C8E5-2ABF80ADE869";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "822F082C-4461-E0BD-F571-A99C2BBA7520";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "07C13566-438C-0459-2277-33A618E94B5A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 78 58.000000000000007;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "B11CA49E-41A4-9993-4F23-829C01BD9FBC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "758D126B-4D92-960B-4E26-198208717A54";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "C15A69FF-4F1F-1B5B-2791-6B9E4A7D6F17";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 78 44;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "EE943B4A-40F7-7234-0D61-25993BD9FB99";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "E82811FD-4D5C-7EC2-82D1-96B547A0A8E8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "7C055928-43C4-2204-975E-26BFDA7F1A9D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 78 58.000000000000007;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "734EC73D-4EDD-52FC-1036-FE8D5861C1F0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "8912CA6E-41C5-1021-4F2F-7F8896FB6048";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "B7CF7AF2-4442-2D0A-F4E9-069F06E8AE65";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 78 58.000000000000007;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "E716E8ED-447A-E1D7-912A-DE87DDA58492";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "4F83C7E9-4856-35F3-FA5F-98937C9F5FC1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "0AF3E1A1-41EE-5759-0831-B89462487F4D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 78 44;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "A3F78212-4114-E170-8BAF-B1A320BC4EFC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "8570DAA2-4302-B71A-E9B9-0E87F739643D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "1CCE47D9-4E4C-60C0-E100-BEBF455F5A21";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 78 58.000000000000007;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "C4DFB21F-4EB7-F04C-3005-FCAD66EDFD5D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "F55DA76B-40EE-0088-514F-87B492E8F3BE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "732B8D7B-4CF5-4667-0631-E29A55087F0E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 78 58.000000000000007;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "8CA6A44C-4D00-CD9E-1695-229329647D66";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "4223D807-455C-E625-3747-F2AB9C02D505";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "B61A10B0-4199-DDEF-CF53-538E189B9746";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 78 44;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "8A3DA658-414C-A5F4-4FA0-40AFAF217F0E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "45B20432-4736-F0D7-B9BD-9B8FEE73A5F4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "481E58B1-4E97-411F-EACA-2CA1CA598B21";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 78 58.000000000000007;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "9BA817A3-41DD-4B69-6846-87BAE8BD736B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "8466BC63-4B36-7570-E1FB-C0B8DFAFE575";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "042CF30D-4F56-DA7A-F846-CF810F7C1F24";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 78 58.000000000000007;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "F62F3423-4EF4-E150-1B23-D184980F812E";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "6FFFB63C-40BB-D29A-F907-25AD55301536";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 78 -ast 1 -aet 78 ";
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
connectAttr "CTRL_Wrist_L_rotateX.o" "FRN.phl[16]";
connectAttr "CTRL_Wrist_L_rotateY.o" "FRN.phl[17]";
connectAttr "CTRL_Wrist_L_rotateZ.o" "FRN.phl[18]";
connectAttr "CTRL_Index1_L_rotateX.o" "FRN.phl[19]";
connectAttr "CTRL_Index1_L_rotateY.o" "FRN.phl[20]";
connectAttr "CTRL_Index1_L_rotateZ.o" "FRN.phl[21]";
connectAttr "CTRL_Index2_L_rotateX.o" "FRN.phl[22]";
connectAttr "CTRL_Index2_L_rotateY.o" "FRN.phl[23]";
connectAttr "CTRL_Index2_L_rotateZ.o" "FRN.phl[24]";
connectAttr "CTRL_Index3_L_rotateX.o" "FRN.phl[25]";
connectAttr "CTRL_Index3_L_rotateY.o" "FRN.phl[26]";
connectAttr "CTRL_Index3_L_rotateZ.o" "FRN.phl[27]";
connectAttr "CTRL_Middle1_L_rotateX.o" "FRN.phl[28]";
connectAttr "CTRL_Middle1_L_rotateY.o" "FRN.phl[29]";
connectAttr "CTRL_Middle1_L_rotateZ.o" "FRN.phl[30]";
connectAttr "CTRL_Middle2_L_rotateX.o" "FRN.phl[31]";
connectAttr "CTRL_Middle2_L_rotateY.o" "FRN.phl[32]";
connectAttr "CTRL_Middle2_L_rotateZ.o" "FRN.phl[33]";
connectAttr "CTRL_Middle3_L_rotateX.o" "FRN.phl[34]";
connectAttr "CTRL_Middle3_L_rotateY.o" "FRN.phl[35]";
connectAttr "CTRL_Middle3_L_rotateZ.o" "FRN.phl[36]";
connectAttr "CTRL_Pinky1_L_rotateX.o" "FRN.phl[37]";
connectAttr "CTRL_Pinky1_L_rotateY.o" "FRN.phl[38]";
connectAttr "CTRL_Pinky1_L_rotateZ.o" "FRN.phl[39]";
connectAttr "CTRL_Pinky2_L_rotateX.o" "FRN.phl[40]";
connectAttr "CTRL_Pinky2_L_rotateY.o" "FRN.phl[41]";
connectAttr "CTRL_Pinky2_L_rotateZ.o" "FRN.phl[42]";
connectAttr "CTRL_Pinky3_L_rotateX.o" "FRN.phl[43]";
connectAttr "CTRL_Pinky3_L_rotateY.o" "FRN.phl[44]";
connectAttr "CTRL_Pinky3_L_rotateZ.o" "FRN.phl[45]";
connectAttr "CTRL_Ring1_L_rotateX.o" "FRN.phl[46]";
connectAttr "CTRL_Ring1_L_rotateY.o" "FRN.phl[47]";
connectAttr "CTRL_Ring1_L_rotateZ.o" "FRN.phl[48]";
connectAttr "CTRL_Ring2_L_rotateX.o" "FRN.phl[49]";
connectAttr "CTRL_Ring2_L_rotateY.o" "FRN.phl[50]";
connectAttr "CTRL_Ring2_L_rotateZ.o" "FRN.phl[51]";
connectAttr "CTRL_Ring3_L_rotateX.o" "FRN.phl[52]";
connectAttr "CTRL_Ring3_L_rotateY.o" "FRN.phl[53]";
connectAttr "CTRL_Ring3_L_rotateZ.o" "FRN.phl[54]";
connectAttr "CTRL_Shoulder_R_rotateX.o" "FRN.phl[55]";
connectAttr "CTRL_Shoulder_R_rotateY.o" "FRN.phl[56]";
connectAttr "CTRL_Shoulder_R_rotateZ.o" "FRN.phl[57]";
connectAttr "CTRL_Elbow_R_rotateX.o" "FRN.phl[58]";
connectAttr "CTRL_Elbow_R_rotateY.o" "FRN.phl[59]";
connectAttr "CTRL_Elbow_R_rotateZ.o" "FRN.phl[60]";
connectAttr "CTRL_Wrist_R_rotateX.o" "FRN.phl[61]";
connectAttr "CTRL_Wrist_R_rotateY.o" "FRN.phl[62]";
connectAttr "CTRL_Wrist_R_rotateZ.o" "FRN.phl[63]";
connectAttr "CTRL_Index1_R_rotateX.o" "FRN.phl[64]";
connectAttr "CTRL_Index1_R_rotateY.o" "FRN.phl[65]";
connectAttr "CTRL_Index1_R_rotateZ.o" "FRN.phl[66]";
connectAttr "CTRL_Index2_R_rotateX.o" "FRN.phl[67]";
connectAttr "CTRL_Index2_R_rotateY.o" "FRN.phl[68]";
connectAttr "CTRL_Index2_R_rotateZ.o" "FRN.phl[69]";
connectAttr "CTRL_Index3_R_rotateX.o" "FRN.phl[70]";
connectAttr "CTRL_Index3_R_rotateY.o" "FRN.phl[71]";
connectAttr "CTRL_Index3_R_rotateZ.o" "FRN.phl[72]";
connectAttr "CTRL_Middle1_R_rotateX.o" "FRN.phl[73]";
connectAttr "CTRL_Middle1_R_rotateY.o" "FRN.phl[74]";
connectAttr "CTRL_Middle1_R_rotateZ.o" "FRN.phl[75]";
connectAttr "CTRL_Middle2_R_rotateX.o" "FRN.phl[76]";
connectAttr "CTRL_Middle2_R_rotateY.o" "FRN.phl[77]";
connectAttr "CTRL_Middle2_R_rotateZ.o" "FRN.phl[78]";
connectAttr "CTRL_Middle3_R_rotateX.o" "FRN.phl[79]";
connectAttr "CTRL_Middle3_R_rotateY.o" "FRN.phl[80]";
connectAttr "CTRL_Middle3_R_rotateZ.o" "FRN.phl[81]";
connectAttr "CTRL_Pinky1_R_rotateX.o" "FRN.phl[82]";
connectAttr "CTRL_Pinky1_R_rotateY.o" "FRN.phl[83]";
connectAttr "CTRL_Pinky1_R_rotateZ.o" "FRN.phl[84]";
connectAttr "CTRL_Pinky2_R_rotateX.o" "FRN.phl[85]";
connectAttr "CTRL_Pinky2_R_rotateY.o" "FRN.phl[86]";
connectAttr "CTRL_Pinky2_R_rotateZ.o" "FRN.phl[87]";
connectAttr "CTRL_Pinky3_R_rotateX.o" "FRN.phl[88]";
connectAttr "CTRL_Pinky3_R_rotateY.o" "FRN.phl[89]";
connectAttr "CTRL_Pinky3_R_rotateZ.o" "FRN.phl[90]";
connectAttr "CTRL_Ring1_R_rotateX.o" "FRN.phl[91]";
connectAttr "CTRL_Ring1_R_rotateY.o" "FRN.phl[92]";
connectAttr "CTRL_Ring1_R_rotateZ.o" "FRN.phl[93]";
connectAttr "CTRL_Ring2_R_rotateX.o" "FRN.phl[94]";
connectAttr "CTRL_Ring2_R_rotateY.o" "FRN.phl[95]";
connectAttr "CTRL_Ring2_R_rotateZ.o" "FRN.phl[96]";
connectAttr "CTRL_Ring3_R_rotateX.o" "FRN.phl[97]";
connectAttr "CTRL_Ring3_R_rotateY.o" "FRN.phl[98]";
connectAttr "CTRL_Ring3_R_rotateZ.o" "FRN.phl[99]";
connectAttr "CTRL_Head_rotateX.o" "FRN.phl[100]";
connectAttr "CTRL_Head_rotateY.o" "FRN.phl[101]";
connectAttr "CTRL_Head_rotateZ.o" "FRN.phl[102]";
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
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"FRN\" \"\" \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/LuShu.ma\" 1409777230 \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/LuShu.ma\" \"FileRef\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of LuShu.ma

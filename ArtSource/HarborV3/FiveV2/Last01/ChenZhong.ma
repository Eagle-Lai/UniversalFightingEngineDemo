//Maya ASCII 2025 scene
//Name: ChenZhong.ma
//Last modified: Tue, Dec 29, 2026 07:41:56 PM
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
fileInfo "UUID" "FCF44BA8-4FD9-DCA8-7E08-A8A5E1C97DB0";
createNode transform -s -n "persp";
	rename -uid "9AB6B506-4EA9-1971-2838-0493F35BE7F4";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "2CCB05B7-4C9C-C597-843F-16949159AC20";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "095614DF-4EF2-4A4F-08B6-C7AF73480886";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "17A9B7C9-4361-7486-15BF-89932861B598";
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
	rename -uid "0C2AE7BB-4B6C-4507-4AEE-16AE51BFA0A2";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "52A14A7B-4640-64F5-2B5F-33A4EAB4573F";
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
	rename -uid "7236261D-4A19-ADC9-594E-3787971B1AA1";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "061E3983-415C-2FBA-480F-DE979DFEE7A7";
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
	rename -uid "157D7359-44EE-CE10-9763-7A8B498BF05E";
	setAttr -s 6 ".lnk";
	setAttr -s 6 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "917DBB6A-44DC-024E-2992-29AFDD801DE2";
createNode displayLayer -n "defaultLayer";
	rename -uid "92F33E97-4A94-7216-39BD-53AA0D97CDB7";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "9022A4BA-4E2E-D81E-CB18-968640C858DC";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "2817FFC7-4A39-E898-27A4-EA92A71F3A90";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "B8E544AD-4C9D-3894-5C37-65AC5328A8D5";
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
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope.rotateX" 
		"FRN.placeHolderList[103]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope.rotateY" 
		"FRN.placeHolderList[104]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope.rotateZ" 
		"FRN.placeHolderList[105]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope|F:Space_Knot|F:CTRL_Knot.rotateX" 
		"FRN.placeHolderList[106]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope|F:Space_Knot|F:CTRL_Knot.rotateY" 
		"FRN.placeHolderList[107]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Rope|F:CTRL_Rope|F:Space_Knot|F:CTRL_Knot.rotateZ" 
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
	rename -uid "8AEC8A56-41B3-32DA-0BE3-0094780F8D56";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "B466B5A9-42DE-F674-4F52-4AA0AB0E390B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -20 2 -22.6237 3 -27.4963 4 -30.120000000000005
		 5 -29.920880000000004 6 -29.370369999999998 7 -28.53875 8 -27.4963 9 -24.78241 10 -19.87856
		 11 -14.26815 12 -9.43458 13 -6.86125 14 -7.5605100000000007 15 -12.19144 16 -20 17 -28.00768
		 18 -33.18912 19 -34.72 20 -33.18912 21 -28.00768 22 -20 23 -11.99232 24 -6.81088
		 25 -5.28 26 -6.81088 27 -11.99232 28 -20 29 -28.00768 30 -33.18912 31 -34.72 32 -33.18912
		 33 -28.00768 34 -20 35 -11.99232 36 -6.81088 37 -5.28 38 -6.81088 39 -11.99232 40 -20
		 41 -28.00768 42 -33.18912 43 -34.72 44 -33.18912 45 -29.53856 46 -25.18144 47 -21.53088
		 48 -20 49 -20 50 -20 51 -20 52 -20 53 -20 54 -20 55 -20 56 -20 57 -20 58 -20 59 -20
		 60 -20 61 -20 62 -20 63 -20 64 -20 65 -20 66 -20 67 -20 68 -20 69 -20 70 -20 71 -20
		 72 -20 73 -20 74 -20 75 -20 76 -20 77 -20 78 -20 79 -20;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "943ABA6D-401E-E1D5-E150-22B7D1577355";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "DC24FCE1-401E-289C-F1AE-1396F5182506";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 7 2 10.88889 3 18.11111 4 22 5 21.70486
		 6 20.88889 7 19.656250000000004 8 18.11111 9 17.29364 10 17.668 11 18.47436 12 18.95289
		 13 18.34375 14 16.17511 15 14.06314 16 13.336000000000002 17 13.768 18 15.064 19 16
		 20 15.064 21 13.768 22 13.336000000000002 23 13.768 24 15.064 25 16 26 15.064 27 13.768
		 28 13.336000000000002 29 13.768 30 15.064 31 16 32 15.064 33 13.768 34 13.336000000000002
		 35 13.768 36 15.064 37 16 38 15.064 39 15.120000000000001 40 17.912 41 22.192 42 26.712
		 43 29.000000000000004 44 27.26594 45 23.23851 46 18.67986 47 15.35214 48 15.01749
		 49 16.44606 50 17 51 16.96265 52 16.85423 53 16.68021 54 16.44606 55 16.15725 56 15.819239999999999
		 57 15.4375 58 15.01749 59 14.564689999999999 60 14.08455 61 13.58254 62 13.06414
		 63 12.5348 64 12.000000000000002 65 11.4652 66 10.935860000000002 67 10.41746 68 9.91545
		 69 9.43531 70 8.98251 71 8.5625 72 8.18076 73 7.84275 74 7.55394 75 7.3197900000000011
		 76 7.14577 77 7.0373500000000009 78 7 79 7;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "8C8D9ECF-4BF6-64F0-8C11-69A34C3EF81E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -6.0000000000000009 2 -9.08 3 -14.800000000000002
		 4 -17.88 5 -17.64625 6 -17 7 -16.02375 8 -14.800000000000002 9 -11.61413 10 -5.85744
		 11 0.72869 12 6.40288 13 9.42375 14 8.60288 15 3.16657 16 -6.0000000000000009 17 -15.400320000000002
		 18 -21.48288 19 -23.28 20 -21.48288 21 -15.400320000000002 22 -6.0000000000000009
		 23 3.40032 24 9.48288 25 11.28 26 9.48288 27 3.40032 28 -6.0000000000000009 29 -15.400320000000002
		 30 -21.48288 31 -23.28 32 -21.48288 33 -15.400320000000002 34 -6.0000000000000009
		 35 3.40032 36 9.48288 37 11.28 38 9.48288 39 3.40032 40 -6.0000000000000009 41 -15.400320000000002
		 42 -21.48288 43 -23.28 44 -21.48288 45 -17.19744 46 -12.08256 47 -7.7971200000000005
		 48 -6.0000000000000009 49 -6.0000000000000009 50 -6.0000000000000009 51 -6.0000000000000009
		 52 -6.0000000000000009 53 -6.0000000000000009 54 -6.0000000000000009 55 -6.0000000000000009
		 56 -6.0000000000000009 57 -6.0000000000000009 58 -6.0000000000000009 59 -6.0000000000000009
		 60 -6.0000000000000009 61 -6.0000000000000009 62 -6.0000000000000009 63 -6.0000000000000009
		 64 -6.0000000000000009 65 -6.0000000000000009 66 -6.0000000000000009 67 -6.0000000000000009
		 68 -6.0000000000000009 69 -6.0000000000000009 70 -6.0000000000000009 71 -6.0000000000000009
		 72 -6.0000000000000009 73 -6.0000000000000009 74 -6.0000000000000009 75 -6.0000000000000009
		 76 -6.0000000000000009 77 -6.0000000000000009 78 -6.0000000000000009 79 -6.0000000000000009;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "56D77E04-4C3D-2F64-5067-1B9CB3BCE188";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "CE9FFA84-426F-B3FC-938F-AB861EDA242A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -7.7790399999999993 2 -11.41247 3 -19.40757
		 4 -24.48122 5 -24.07695 6 -22.97546 7 -21.35731 8 -19.40757 9 -17.51981 10 -16.28206
		 11 -15.7484 12 -15.543520000000001 13 -14.97678 14 -13.47895 15 -12.28562 16 -12.87428
		 17 -15.605620000000002 18 -19.63373 19 -21.77743 20 -19.63373 21 -15.605620000000002
		 22 -12.87428 23 -12.05463 24 -12.673800000000002 25 -13.3025 26 -12.673800000000002
		 27 -12.05463 28 -12.87428 29 -15.605620000000002 30 -19.63373 31 -21.77743 32 -19.63373
		 33 -15.605620000000002 34 -12.87428 35 -12.05463 36 -12.673800000000002 37 -13.3025
		 38 -12.673800000000002 39 -13.02927 40 -16.5059 41 -23.33286 42 -31.22659 43 -34.7493
		 44 -31.721789999999995 45 -25.21634 46 -18.8709 47 -14.8583 48 -14.21432 49 -15.34785
		 50 -15.786070000000002 51 -15.756550000000002 52 -15.670819999999999 53 -15.533179999999998
		 54 -15.34785 55 -15.11907 56 -14.85107 57 -14.548080000000002 58 -14.21432 59 -13.854060000000002
		 60 -13.47157 61 -13.07113 62 -12.65707 63 -12.23373 64 -11.80547 65 -11.37669 66 -10.95179
		 67 -10.5352 68 -10.13138 69 -9.74479 70 -9.37989 71 -9.04116 72 -8.73309 73 -8.46015
		 74 -8.22683 75 -8.03759 76 -7.89691 77 -7.80925 78 -7.7790399999999993 79 -7.7790399999999993;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "598D5FED-4187-EA1E-7E3B-369EC6301B20";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 25.79189 2 29.84434 3 36.47052 4 39.36283
		 5 39.16352 6 38.59442 7 37.68628 8 36.47052 9 32.3726 10 24.49495 11 15.420280000000002
		 12 7.6437300000000006 13 3.53191 14 4.71226 15 12.37083 16 25.24882 17 38.23037 18 46.19499
		 19 48.29827 20 46.19499 21 38.23037 22 25.24882 23 12.0594 24 3.51074 25 0.99971
		 26 3.51074 27 12.0594 28 25.24882 29 38.23037 30 46.19499 31 48.29827 32 46.19499
		 33 38.23037 34 25.24882 35 12.0594 36 3.51074 37 0.99971 38 3.51074 39 11.98523 40 24.6531
		 41 36.15238 42 41.88363 43 42.79074 44 41.63177 45 38.09128 46 32.71488 47 27.48712
		 48 25.04939 49 24.86211 50 24.78513 51 24.79039 52 24.80562 53 24.82987 54 24.86211
		 55 24.90129 56 24.94629 57 24.99602 58 25.04939 59 25.10534 60 25.16286 61 25.22101
		 62 25.278910000000003 63 25.33578 64 25.3909 65 25.44368 66 25.49361 67 25.54026
		 68 25.58332 69 25.62254 70 25.65778 71 25.68894 72 25.71598 73 25.7389 74 25.757730000000002
		 75 25.772480000000005 76 25.78315 77 25.78966 78 25.79189 79 25.79189;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "F1165F0A-4BFD-892D-B39B-559379B22B71";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -3.4016400000000004 2 -6.33655 3 -13.99015
		 4 -19.35572 5 -18.91815 6 -17.73403 7 -16.01754 8 -13.99015 9 -11.38355 10 -8.34461
		 11 -5.2874900000000009 12 -2.64154 13 -1.17263 14 -1.37004 15 -3.14953 16 -6.41884
		 17 -11.12973 18 -16.29688 19 -18.77281 20 -16.29688 21 -11.12973 22 -6.41884 23 -3.00073
		 24 -0.94613 25 -0.28669 26 -0.94613 27 -3.00073 28 -6.41884 29 -11.12973 30 -16.29688
		 31 -18.77281 32 -16.29688 33 -11.12973 34 -6.41884 35 -3.00073 36 -0.94613 37 -0.28669
		 38 -0.94613 39 -3.28823 40 -8.53105 41 -17.33986 42 -26.8236 43 -30.872509999999995
		 44 -27.26407 45 -19.668900000000004 46 -12.543080000000002 47 -8.21233 48 -7.20276
		 49 -7.86187 50 -8.11562 51 -8.09854 52 -8.04895 53 -7.96926 54 -7.86187 55 -7.72916
		 56 -7.5734900000000005 57 -7.39723 58 -7.20276 59 -6.99249 60 -6.76885 61 -6.5343
		 62 -6.29133 63 -6.04248 64 -5.7903000000000011 65 -5.5374 66 -5.2864 67 -5.03995
		 68 -4.80072 69 -4.57141 70 -4.35473 71 -4.15339 72 -3.9701100000000005 73 -3.80761
		 74 -3.6686099999999997 75 -3.55582 76 -3.47194 77 -3.41966 78 -3.4016400000000004
		 79 -3.4016400000000004;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "2DB4C582-4085-12D2-4007-D9BB65BA5576";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "8A84A4A3-43AA-FDA2-378B-AB94E2DC98EC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -17.95556 2 -20.50394 3 -25.43704 4 -28.68681
		 5 -29.66615 6 -30.48963 7 -31.14167 8 -31.60666 9 -31.86903 10 -31.91319 11 -31.72356
		 12 -31.28454 13 -30.58056 14 -29.8428 15 -29.35442 16 -29.17778 17 -29.17778 18 -29.17778
		 19 -29.17778 20 -29.17778 21 -29.17778 22 -29.17778 23 -29.17778 24 -29.17778 25 -29.17778
		 26 -29.17778 27 -29.17778 28 -29.17778 29 -29.17778 30 -29.17778 31 -29.17778 32 -29.17778
		 33 -29.17778 34 -29.17778 35 -29.17778 36 -29.17778 37 -29.17778 38 -29.17778 39 -29.99476
		 40 -31.94293 41 -34.26818 42 -36.21636 43 -37.03333 44 -36.21636 45 -34.26818 46 -31.94293
		 47 -29.95284 48 -29.01419 49 -28.8189 50 -28.55614 51 -28.23203 52 -27.8527 53 -27.42431
		 54 -26.95296 55 -26.44481 56 -25.90599 57 -25.34263 58 -24.76087 59 -24.16683 60 -23.56667
		 61 -22.9665 62 -22.37247 63 -21.7907 64 -21.22734 65 -20.68852 66 -20.18037 67 -19.70903
		 68 -19.28063 69 -18.90131 70 -18.57719 71 -18.31443 72 -18.11914 73 -17.99748 74 -17.95556
		 75 -17.95556 76 -17.95556 77 -17.95556 78 -17.95556 79 -17.95556;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "2FD4C8FF-412F-476C-6F1C-52A5C09CFA45";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 0.17708 3 0.66667 4 1.40625 5 2.33333
		 6 3.38542 7 4.5 8 5.61458 9 7.08267 10 9.00175 11 10.92533 12 12.40692 13 13 14 12.584
		 15 12.008 16 11.816 17 12.008 18 12.584 19 13 20 12.584 21 12.008 22 11.816 23 12.008
		 24 12.584 25 13 26 12.584 27 12.008 28 11.816 29 12.008 30 12.584 31 13 32 12.584
		 33 12.008 34 11.816 35 12.008 36 12.584 37 13 38 12.584 39 12.008 40 11.816 41 12.008
		 42 12.584 43 13 44 12.584 45 11.592 46 10.408 47 9.38238 48 8.8688 49 8.71219 50 8.50146
		 51 8.24153 52 7.93732 53 7.59375 54 7.21574 55 6.80822 56 6.37609 57 5.92429 58 5.45773
		 59 4.98132 60 4.5 61 4.01868 62 3.54227 63 3.07571 64 2.62391 65 2.19178 66 1.78426
		 67 1.40625 68 1.06268 69 0.75847 70 0.49854 71 0.28781 72 0.1312 73 0.03362 74 0
		 75 0 76 0 77 0 78 0 79 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "2D7F3AF7-4B29-2C2C-2D8A-87BD453C42D7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -48.26492 2 -49.46699 3 -51.003930000000004
		 4 -51.60586 5 -51.88451 6 -52.15021 7 -52.38538 8 -52.57448 9 -53.31561 10 -54.6974
		 11 -56.0772 12 -57.03175 13 -57.25145 14 -56.59668 15 -54.25739 16 -50.11567 17 -45.41687
		 18 -41.7665 19 -40.43457 20 -41.7665 21 -45.41687 22 -50.11567 23 -54.20987 24 -56.38672
		 25 -56.80766 26 -56.38672 27 -54.20987 28 -50.11567 29 -45.41687 30 -41.7665 31 -40.43457
		 32 -41.7665 33 -45.41687 34 -50.11567 35 -54.20987 36 -56.38672 37 -56.80766 38 -56.38672
		 39 -54.90923 40 -52.25131 41 -48.88719 42 -46.09648 43 -45.08129000000001 44 -46.09648
		 45 -48.26522 46 -50.42101 47 -51.88577 48 -52.39268 49 -52.35658 50 -52.30594 51 -52.24025
		 52 -52.15883 53 -52.06101 54 -51.946230000000007 55 -51.81408 56 -51.664450000000009
		 57 -51.49751 58 -51.31382 59 -51.11436 60 -50.90053 61 -50.6742 62 -50.43772 63 -50.1939
		 64 -49.94609 65 -49.69807 66 -49.45411 67 -49.2189 68 -48.9975 69 -48.79528 70 -48.61779
		 71 -48.47065 72 -48.35939 73 -48.28924 74 -48.26492 75 -48.26492 76 -48.26492 77 -48.26492
		 78 -48.26492 79 -48.26492;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "A71D006A-4B3D-62EB-886C-4C8D342E5AA2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 14.45399 2 17.23929 3 22.38589 4 25.16783
		 5 25.08477 6 24.66027 7 23.95675 8 23.036210000000004 9 20.57533 10 16.06835 11 10.83653
		 12 6.25636 13 3.73134 14 4.26044 15 8.45613 16 15.594 17 22.87217 18 27.51606 19 28.871899999999997
		 20 27.51606 21 22.87217 22 15.594 23 8.24374 24 3.44834 25 2.01425 26 3.44834 27 8.24374
		 28 15.594 29 22.87217 30 27.51606 31 28.871899999999997 32 27.51606 33 22.87217 34 15.594
		 35 8.24374 36 3.44834 37 2.01425 38 3.44834 39 8.38303 40 15.984629999999997 41 23.4209
		 42 28.095570000000002 43 29.449609999999996 44 28.095570000000002 45 24.7913 46 20.72475
		 47 17.22444 48 15.723449999999998 49 15.70246 50 15.67407 51 15.63881 52 15.597230000000001
		 53 15.54987 54 15.497300000000001 55 15.44012 56 15.378970000000002 57 15.31451 58 15.247440000000001
		 59 15.17851 60 15.1085 61 15.038189999999998 62 14.968410000000002 63 14.899970000000001
		 64 14.833699999999999 65 14.770400000000002 66 14.710860000000002 67 14.65583 68 14.60605
		 69 14.56219 70 14.524900000000002 71 14.494820000000002 72 14.472559999999998 73 14.458739999999999
		 74 14.45399 75 14.45399 76 14.45399 77 14.45399 78 14.45399 79 14.45399;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "F3A9D3F5-41B9-3E86-F4E8-D2A69E2B0CFA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 18.84311 2 20.92295 3 24.99744 4 27.59357
		 5 28.02094 6 28.22388 7 28.2296 8 28.06987 9 27.39416 10 26.25554 11 25.16382 12 24.34254
		 13 23.78123 14 23.49036 15 23.55563 16 24.266400000000004 17 25.60868 18 26.765580000000003
		 19 27.12572 20 26.765580000000003 21 25.60868 22 24.266400000000004 23 23.44805 24 23.12146
		 25 23.02328 26 23.12146 27 23.44805 28 24.266400000000004 29 25.60868 30 26.765580000000003
		 31 27.12572 32 26.765580000000003 33 25.60868 34 24.266400000000004 35 23.44805 36 23.12146
		 37 23.02328 38 23.12146 39 23.88333 40 25.77701 41 28.49471 42 30.870429999999995
		 43 31.74127 44 30.870429999999995 45 28.94838 46 26.90136 47 25.34048 48 24.68041
		 49 24.59596 50 24.48147 51 24.33886 52 24.17 53 23.97668 54 23.760700000000003 55 23.52392
		 56 23.26825 57 22.99573 58 22.708550000000002 59 22.40909 60 22.09994 61 21.78395
		 62 21.46421 63 21.14413 64 20.8274 65 20.518 66 20.22024 67 19.93869 68 19.67818
		 69 19.44374 70 19.24054 71 19.073800000000002 72 18.9487 73 18.87024 74 18.84311
		 75 18.84311 76 18.84311 77 18.84311 78 18.84311 79 18.84311;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "979D3BEE-420B-BCDF-1EED-F5B7F58F3CE1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 64.53875 2 68.79919 3 76.47009 4 81.41219
		 5 83.12147 6 84.63291 7 85.89999 8 86.87871 9 87.5819 10 87.97325 11 87.97029000000002
		 12 87.52374 13 86.59261 14 85.51219 15 84.87206 16 84.82838 17 85.0527 18 85.20665
		 19 85.26116 20 85.20665 21 85.0527 22 84.82838 23 84.6194 24 84.56712 25 84.60378
		 26 84.56712 27 84.6194 28 84.82838 29 85.0527 30 85.20665 31 85.26116 32 85.20665
		 33 85.0527 34 84.82838 35 84.6194 36 84.56712 37 84.60378 38 84.56712 39 85.75419
		 40 88.70353 41 92.28384 42 95.32211 43 96.59931 44 95.32211 45 92.26731 46 88.60367
		 47 85.44681 48 83.94754 49 83.63413 50 83.2114 51 82.68833 52 82.07374 53 81.37637
		 54 80.60487 55 79.76789 56 78.87405 57 77.93206 58 76.95071 59 75.93897 60 74.90607
		 61 73.86152 62 72.81527 63 71.77775 64 70.75996 65 69.77354 66 68.83083 67 67.94485
		 68 67.129350000000017 69 66.39866 70 65.76758 71 65.25119 72 64.86456 73 64.62241
		 74 64.53875 75 64.53875 76 64.53875 77 64.53875 78 64.53875 79 64.53875;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "0A7DC870-4476-5345-365A-26B4B0337D7C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 13.54812 2 15.900770000000001 3 20.27103
		 4 22.99322 5 23.82718 6 24.51986 7 25.05957 8 25.43792 9 25.722180000000005 10 25.8987
		 11 25.86496 12 25.5774 13 25.041840000000004 14 24.44779 15 23.88662 16 23.33173
		 17 22.79068 18 22.34407 19 22.17247 20 22.34407 21 22.79068 22 23.33173 23 23.74868
		 24 23.92051 25 23.9344 26 23.92051 27 23.74868 28 23.33173 29 22.79068 30 22.34407
		 31 22.17247 32 22.34407 33 22.79068 34 23.33173 35 23.74868 36 23.92051 37 23.9344
		 38 23.92051 39 24.43069 40 25.55373 41 26.66448 42 27.43518 43 27.73416 44 27.43518
		 45 26.59672 46 25.3764 47 24.15173 48 23.51336 49 23.363070000000004 50 23.15919
		 51 22.90513 52 22.60421 53 22.25975 54 21.87521 55 21.45423 56 21.00069 57 20.51879
		 58 20.01305 59 19.48832 60 18.94985 61 18.40321 62 17.8543 63 17.30935 64 16.77486
		 65 16.25757 66 15.76443 67 15.30253 68 14.87905 69 14.50126 70 14.17639 71 13.91164
		 72 13.71411 73 13.5907 74 13.54812 75 13.54812 76 13.54812 77 13.54812 78 13.54812
		 79 13.54812;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "24CE57D1-4306-9D5F-D499-60A8D22A3162";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -16.67516 2 -18.15609 3 -20.27741 4 -21.14216
		 5 -21.28007 6 -21.34094 7 -21.3428 8 -21.30407 9 -21.28323 10 -21.28554 11 -21.25859
		 12 -21.18356 13 -21.07342 14 -20.95737 15 -20.70022 16 -20.23122 17 -19.6824 18 -19.24276
		 19 -19.07598 20 -19.24276 21 -19.6824 22 -20.23122 23 -20.66974 24 -20.83914 25 -20.83815
		 26 -20.83914 27 -20.66974 28 -20.23122 29 -19.6824 30 -19.24276 31 -19.07598 32 -19.24276
		 33 -19.6824 34 -20.23122 35 -20.66974 36 -20.83914 37 -20.83815 38 -20.83914 39 -20.85515
		 40 -20.73312 41 -20.32413 42 -19.81351 43 -19.57457 44 -19.81351 45 -20.27763 46 -20.62356
		 47 -20.724950000000003 48 -20.70191 49 -20.68005 50 -20.64815 51 -20.60484 52 -20.54855
		 53 -20.47762 54 -20.39045 55 -20.285620000000005 56 -20.16196 57 -20.01868 58 -19.85546
		 59 -19.67249 60 -19.47056 61 -19.25113 62 -19.01631 63 -18.768970000000003 64 -18.51268
		 65 -18.25174 66 -17.99115 67 -17.73654 68 -17.49411 69 -17.2705 70 -17.07264 71 -16.90754
		 72 -16.78209 73 -16.70272 74 -16.67516 75 -16.67516 76 -16.67516 77 -16.67516 78 -16.67516
		 79 -16.67516;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "54F4FCDF-4A44-2EC4-1074-058765F9482F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -14.745130000000001 2 -16.86796 3 -20.64844
		 4 -23.29179 5 -24.73349 6 -26.208690000000004 7 -27.65395 8 -29.001670000000004 9 -30.573770000000003
		 10 -32.52167 11 -34.47821 12 -35.94246 13 -36.26698 14 -35.3118 15 -34.11437 16 -33.54416
		 17 -33.74218 18 -34.4279 19 -34.87191 20 -34.4279 21 -33.74218 22 -33.54416 23 -34.0078
		 24 -34.92441 25 -35.46147 26 -34.92441 27 -34.0078 28 -33.54416 29 -33.74218 30 -34.4279
		 31 -34.87191 32 -34.4279 33 -33.74218 34 -33.54416 35 -34.0078 36 -34.92441 37 -35.46147
		 38 -34.92441 39 -34.548440000000006 40 -35.30398 41 -36.91713 42 -38.82838 43 -39.81422
		 44 -38.82838 45 -36.54689 46 -33.92154 47 -31.714700000000004 48 -30.65064 49 -30.378519999999998
		 50 -30.01219 51 -29.56005 52 -29.03041 53 -28.43156 54 -27.77171 55 -27.05904 56 -26.30168
		 57 -25.50776 58 -24.68539 59 -23.8427 60 -22.9879 61 -22.12927 62 -21.27523 63 -20.43437
		 64 -19.61547 65 -18.82759 66 -18.08001 67 -17.3823 68 -16.74434 69 -16.1762 70 -15.68819
		 71 -15.290730000000002 72 -14.994249999999997 73 -14.80904 74 -14.745130000000001
		 75 -14.745130000000001 76 -14.745130000000001 77 -14.745130000000001 78 -14.745130000000001
		 79 -14.745130000000001;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "71539EF8-4F72-3A13-419C-98889B9198CC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 17.60455 2 16.00928 3 12.92169 4 11.13128
		 5 11.15087 6 11.36597 7 11.73619 8 12.2253 9 13.84352 10 16.87299 11 20.25784 12 23.10309
		 13 24.66148 14 24.34583 15 21.20544 16 15.47707 17 9.409 18 5.34156 19 4.07397 20 5.34156
		 21 9.409 22 15.47707 23 21.34457 24 24.8728 25 25.77852 26 24.8728 27 21.34457 28 15.47707
		 29 9.409 30 5.34156 31 4.07397 32 5.34156 33 9.409 34 15.47707 35 21.34457 36 24.8728
		 37 25.77852 38 24.8728 39 21.37872 40 15.60783 41 9.62572 42 5.56605 43 4.27452 44 5.56605
		 45 8.63684 46 12.27961 47 15.318080000000002 48 16.60756 49 16.649810000000002 50 16.70519
		 51 16.77117 52 16.84515 53 16.92454 54 17.00682 55 17.08962 56 17.17079 57 17.24843
		 58 17.32091 59 17.38692 60 17.44546 61 17.49589 62 17.53784 63 17.57131 64 17.59655
		 65 17.61413 66 17.62483 67 17.62966 68 17.6298 69 17.62654 70 17.62124 71 17.61523
		 72 17.60977 73 17.60594 74 17.60455 75 17.60455 76 17.60455 77 17.60455 78 17.60455
		 79 17.60455;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "C1D21190-4A39-F581-6ABA-EFADB853F3C1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -1.8501 2 -1.22994 3 0.07391 4 0.89489
		 5 0.98013000000000006 6 0.96839000000000008 7 0.85926 8 0.65731 9 -0.08793 10 -1.70464
		 11 -3.8619500000000007 12 -5.94204 13 -7.07305 14 -6.65938 15 -4.67454 16 -1.69348
		 17 1.19803 18 3.09393 19 3.69851 20 3.09393 21 1.19803 22 -1.69348 23 -4.74694 24 -6.92725
		 25 -7.645179999999999 26 -6.92725 27 -4.74694 28 -1.69348 29 1.19803 30 3.09393 31 3.69851
		 32 3.09393 33 1.19803 34 -1.69348 35 -4.74694 36 -6.92725 37 -7.645179999999999 38 -6.92725
		 39 -4.77774 40 -1.65508 41 1.49588 42 3.6941400000000004 43 4.43295 44 3.6941400000000004
		 45 2.0323 46 0.22834 47 -1.13489 48 -1.66411 49 -1.66416 50 -1.66422 51 -1.66435
		 52 -1.66459 53 -1.66503 54 -1.6658 55 -1.66707 56 -1.66901 57 -1.67184 58 -1.67577
		 59 -1.68098 60 -1.68765 61 -1.69591 62 -1.7058 63 -1.7173 64 -1.73032 65 -1.74462
		 66 -1.75989 67 -1.7757100000000001 68 -1.79154 69 -1.8067800000000003 70 -1.82074
		 71 -1.83273 72 -1.84203 73 -1.8480100000000002 74 -1.8501 75 -1.8501 76 -1.8501 77 -1.8501
		 78 -1.8501 79 -1.8501;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "CAE6EEEA-4FAF-1FE5-C0BF-FA8887CA2ECD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -41.21974 2 -38.70499 3 -39.25274 4 -43.38285
		 5 -42.96979 6 -41.90957 7 -40.54581 8 -39.25274 9 -37.60768 10 -48.64727 11 -81.95167
		 12 -98.6135 13 -104.30203 14 -102.76268 15 -90.99494 16 -48.33002 17 -35.93687 18 -41.12532
		 19 -43.35354 20 -41.12532 21 -42.00819 22 -55.30081 23 -96.55284 24 -106.12269 25 -110.35964000000001
		 26 -106.12269 27 -96.55284 28 -55.30081 29 -42.00819 30 -41.12532 31 -43.35354 32 -41.12532
		 33 -42.00819 34 -55.30081 35 -96.55284 36 -106.12269 37 -110.35964000000001 38 -106.12269
		 39 -96.73193 40 -67.16239 41 -56.94909 42 -60.985749999999996 43 -64.94706 44 -61.46495
		 45 -54.08226 46 -47.31376 47 -43.32845 48 -42.1583 49 -42.461220000000004 50 -42.58971
		 51 -42.58086 52 -42.5553 53 -42.51478 54 -42.461220000000004 55 -42.39667 56 -42.32325
		 57 -42.2431 58 -42.1583 59 -42.07084 60 -41.98259 61 -41.89528 62 -41.81042 63 -41.729340000000008
		 64 -41.65313 65 -41.58266 66 -41.51857 67 -41.46127 68 -41.41095 69 -41.36758 70 -41.33095
		 71 -41.30069000000001 72 -41.276300000000006 73 -41.25719 74 -41.24271 75 -41.23223
		 76 -41.22517 77 -41.22109 78 -41.21974 79 -41.21974;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "ADF792B2-45D7-E3C0-E85B-C4ADDC12481C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -3.9156700000000004 2 8.67531 3 28.250130000000002
		 4 35.15125 5 34.73981 6 33.50351 7 31.366080000000004 8 28.250130000000002 9 18.93764
		 10 -1.4759700000000002 11 -28.23426 12 -50.46592 13 -55.94879 14 -54.7891 15 -39.423930000000006
		 16 -4.53482 17 24.88874 18 40.55531 19 44.61064 20 40.55531 21 21.8955 22 -11.9834
		 23 -45.6815 24 -55.77039 25 -58.363050000000008 26 -55.77039 27 -45.6815 28 -11.9834
		 29 21.8955 30 40.55531 31 44.61064 32 40.55531 33 21.8955 34 -11.9834 35 -45.6815
		 36 -55.77039 37 -58.363050000000008 38 -55.77039 39 -45.331450000000004 40 -17.73837
		 41 12.08868 42 24.37023 43 25.54509 44 24.22751 45 19.94708 46 12.47429 47 4.67988
		 48 1.71751 49 2.51626 50 2.8087400000000002 51 2.78932 52 2.73271 53 2.64107 54 2.51626
		 55 2.35994 56 2.17366 57 1.9589700000000003 58 1.71751 59 1.45104 60 1.16154 61 0.85126
		 62 0.52272 63 0.17879 64 -0.17733 65 -0.54206 66 -0.91151 67 -1.2814 68 -1.64715
		 69 -2.00388 70 -2.34647 71 -2.66953 72 -2.96757 73 -3.23494 74 -3.46597 75 -3.6550000000000002
		 76 -3.7964900000000004 77 -3.88508 78 -3.9156700000000004 79 -3.9156700000000004;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "86535712-48E6-6735-2C0B-F6B33B58B8DA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -8.85462 2 -13.59785 3 -24.55432 4 -32.22155
		 5 -31.607499999999998 6 -29.929599999999997 7 -27.470380000000002 8 -24.55432 9 -11.83439
		 10 11.35271 11 23.91377 12 23.24192 13 29.28451 14 28.65214 15 26.84359 16 15.01763
		 17 -10.47065 18 -27.7869 19 -31.97633 20 -27.7869 21 -18.26828 22 -7.40344 23 23.99026
		 24 32.90124 25 36.86279 26 32.90124 27 23.99026 28 -7.40344 29 -18.26828 30 -27.7869
		 31 -31.97633 32 -27.7869 33 -18.26828 34 -7.40344 35 23.99026 36 32.90124 37 36.86279
		 38 32.90124 39 23.52208 40 -2.37025 41 -17.06943 42 -24.879200000000004 43 -25.86542
		 44 -25.28221 45 -22.33786 46 -18.00109 47 -14.95751 48 -14.503550000000002 49 -15.3815
		 50 -15.71237 51 -15.690219999999998 52 -15.625810000000001 53 -15.522 54 -15.3815
		 55 -15.206890000000001 56 -15.0007 57 -14.76541 58 -14.503550000000002 59 -14.21771
		 60 -13.91054 61 -13.58485 62 -13.24361 63 -12.88992 64 -12.52714 65 -12.15879 66 -11.78866
		 67 -11.42073 68 -11.05923 69 -10.70863 70 -10.37356 71 -10.05889 72 -9.7696 73 -9.51081
		 74 -9.28771 75 -9.10548 76 -8.96925 77 -8.88404 78 -8.85462 79 -8.85462;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "C07100C2-42D1-83E8-5840-99812CF99EAC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -58.56019 2 -64.32976 3 -67.7457 4 -64.93636
		 5 -65.26905 6 -66.08639 7 -67.03641 8 -67.7457 9 -55.43944 10 -23.04935 11 7.96567
		 12 18.40419 13 18.57473 14 18.34346 15 12.524710000000002 16 -29.90487 17 -73.32111
		 18 -90.76868 19 -92.48782 20 -90.76868 21 -72.900230000000008 22 -34.68834 23 16.11448
		 24 16.12204 25 16.12564 26 16.12204 27 16.11448 28 -34.68834 29 -72.900230000000008
		 30 -90.76868 31 -92.48782 32 -90.76868 33 -72.900230000000008 34 -34.68834 35 16.11448
		 36 16.12204 37 16.12564 38 16.12204 39 16.11799 40 -16.06505 41 -39.06381 42 -39.58325
		 43 -33.83321 44 -39.13138 45 -48.19008 46 -54.5502 47 -57.510809999999992 48 -58.136279999999992
		 49 -57.67572 50 -57.468750000000007 51 -57.4832 52 -57.524720000000009 53 -57.590129999999995
		 54 -57.67572 55 -57.777419999999992 56 -57.89097 57 -58.01202 58 -58.136279999999992
		 59 -58.25961 60 -58.37818 61 -58.488499999999995 62 -58.58758 63 -58.67297 64 -58.74281
		 65 -58.795929999999991 66 -58.831830000000004 67 -58.85072 68 -58.853500000000004
		 69 -58.84173 70 -58.81759 71 -58.78379 72 -58.74346 73 -58.70007 74 -58.657249999999991
		 75 -58.618620000000007 76 -58.58764 77 -58.56735 78 -58.56019 79 -58.56019;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "2493A133-4B24-FF7C-7E71-C383589BC1F2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -36.04288 2 -39.24748 3 -39.36156 4 -36.20582
		 5 -36.52039 6 -37.32767 7 -38.36887 8 -39.36156 9 -41.07134 10 -30.27543 11 4.38697
		 12 12.25153 13 12.34773 14 12.217000000000002 15 8.75578 16 -34.25651 17 -44.38784
		 18 -38.95117 19 -37.24042 20 -38.95117 21 -40.93007 22 -25.00028 23 10.84976 24 10.85602
		 25 10.85892 26 10.85602 27 10.84976 28 -25.00028 29 -40.93007 30 -38.95117 31 -37.24042
		 32 -38.95117 33 -40.93007 34 -25.00028 35 10.84976 36 10.85602 37 10.85892 38 10.85602
		 39 10.8527 40 -11.13805 41 -26.30619 42 -23.90676 43 -19.88754 44 -23.6959 45 -30.78107
		 46 -36.30981 47 -38.98226 48 -40.05054 49 -40.55548 50 -40.73352 51 -40.72183 52 -40.68764
		 53 -40.63196 54 -40.55548 55 -40.45871 56 -40.34202 57 -40.20581 58 -40.05054 59 -39.876840000000009
		 60 -39.68554 61 -39.47775 62 -39.25488 63 -39.01868 64 -38.77124 65 -38.51503000000001
		 66 -38.25287 67 -37.98792 68 -37.72369 69 -37.46395 70 -37.21276 71 -36.9744 72 -36.75331
		 73 -36.55402 74 -36.38114 75 -36.23922 76 -36.13274 77 -36.06596 78 -36.04288 79 -36.04288;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "44A19CD6-4218-C706-FB0E-0EACA98FCE14";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 12.46677 2 14.029340000000001 3 16.74838
		 4 17.69691 5 17.63814 6 17.46492 7 17.17199 8 16.74838 9 3.9388900000000002 10 -23.16732
		 11 -17.16007 12 8.50311 13 8.55015 14 8.48995 15 -5.3575400000000011 16 -18.02754
		 17 16.41701 18 33.30665 19 35.60372 20 33.30665 21 19.31296 22 2.24641 23 10.28695
		 24 10.23309 25 10.209790000000002 26 10.23309 27 10.28695 28 2.24641 29 19.31296
		 30 33.30665 31 35.60372 32 33.30665 33 19.31296 34 2.24641 35 10.28695 36 10.23309
		 37 10.209790000000002 38 10.23309 39 10.26097 40 1.6222800000000002 41 5.48968 42 9.68487
		 43 9.63649 44 9.5111 45 9.03641 46 8.47423 47 8.24015 48 7.650599999999999 49 6.66503
		 50 6.27387 51 6.3004 52 6.37727 53 6.50028 54 6.66503 55 6.86703 56 7.10169 57 7.36442
		 58 7.650599999999999 59 7.95566 60 8.27513 61 8.60463 62 8.93996 63 9.2771 64 9.61221
		 65 9.94172 66 10.26227 67 10.57074 68 10.86427 69 11.14022 70 11.39612 71 11.62972
		 72 11.83889 73 12.02157 74 12.1758 75 12.29957 76 12.39081 77 12.44735 78 12.46677
		 79 12.46677;
createNode animCurveTA -n "CTRL_Wrist_L_rotateX";
	rename -uid "04E0DE74-4B6F-8547-9EC7-33B26ECF046A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9 -0.624
		 10 -2.112 11 -3.8880000000000003 12 -5.376 13 -6.0000000000000009 14 -5.376 15 -3.8880000000000003
		 16 -2.112 17 -0.624 18 0 19 0 20 0 21 -0.624 22 -2.112 23 -3.8880000000000003 24 -5.376
		 25 -6.0000000000000009 26 -5.376 27 -3.8880000000000003 28 -2.112 29 -0.624 30 0
		 31 0 32 0 33 -0.624 34 -2.112 35 -3.8880000000000003 36 -5.376 37 -6.0000000000000009
		 38 -5.376 39 -3.8880000000000003 40 -2.112 41 -0.624 42 0 43 0 44 0 45 0 46 0 47 0
		 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0
		 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0 79 0;
createNode animCurveTA -n "CTRL_Wrist_L_rotateY";
	rename -uid "C99315C3-4E3C-395A-66EF-868D9CA5EBDB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 1.8148100000000003 3 5.18519 4 7 5 6.86227
		 6 6.48148 7 5.90625 8 5.18519 9 4.3669 10 3.5 11 2.6331 12 1.8148100000000003 13 1.09375
		 14 0.51852 15 0.13773 16 0 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0
		 28 0 29 0 30 0 31 0 32 0 33 0 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0 43 0 44 0
		 45 0 46 0 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0
		 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0
		 79 0;
createNode animCurveTA -n "CTRL_Wrist_L_rotateZ";
	rename -uid "46677102-434A-A8A5-1393-C9854A4A167F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9 0.832
		 10 2.816 11 5.184 12 7.168 13 8 14 7.168 15 6.016 16 5.632 17 6.016 18 7.168 19 8
		 20 7.168 21 6.016 22 5.632 23 6.016 24 7.168 25 8 26 7.168 27 6.016 28 5.632 29 6.016
		 30 7.168 31 8 32 7.168 33 6.016 34 5.632 35 6.016 36 7.168 37 8 38 7.168 39 6.016
		 40 5.632 41 6.016 42 7.168 43 8 44 7.168 45 5.184 46 2.816 47 0.832 48 0 49 0 50 0
		 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0 79 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "DF1C7553-4B2B-9362-3B7B-5F9FF2905642";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "0CBC0178-473A-1E89-0876-DBBA04A94B62";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "636314F1-4303-A12D-8E11-E58ED43D4E18";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 79 -44;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "381AA7F2-4277-DAA4-696F-B29A97057E78";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "B5F10763-4951-F00B-E067-60A13225C97F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "5FF39EBE-4032-89E3-9585-BFAC7A4215AF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 79 -58.000000000000007;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "F7163628-407E-7782-9027-87A51165BB29";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "79A056C7-4901-A0D9-268C-E89A9A47E2C5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "6C0A9482-420D-3C95-88B1-798D8C67F4DC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 79 -58.000000000000007;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "DBD38785-4A27-470A-F485-15B09424E39F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "587714FB-4066-217D-93E9-AD9932D6A6AC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "DC6B9B88-4197-25C3-8B33-DEB1CA2D9DBB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 79 -44;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "494D6A4E-42C9-917A-54D2-5D9FDDBC9043";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "F7BF985F-44E7-A0CA-5BA4-E2B62D8B6BBA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "AB44213F-43C0-6E0C-15A6-659F52934B2D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 79 -58.000000000000007;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "B632830D-42B1-678B-C76D-468C20219852";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "766F1C6A-4952-3EFC-61A2-EDA6E68BFE5F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "E8CCEC98-4D73-665F-866A-1FAA0885B32B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 79 -58.000000000000007;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "A3B2D922-46E4-6526-EE59-BDADD251E507";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "BF4BAAB1-45A4-BB08-6D6A-1796A74224BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "B8A1BEFF-4F81-4C9A-5D20-F4A47422E05B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 79 -44;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "91773AA3-47ED-8BAF-E96A-EDB7DC595DDB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "56C2C946-46B1-18D5-F823-52AEE7A83D0F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "E64BB628-4F4B-FE31-ABEA-65AB3B181AEB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 79 -58.000000000000007;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "15D4CA4C-421F-BFA0-43C5-DA9F2D7F515B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "AB09D385-4D53-F16A-E2FF-B48F15E4BB3F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "10F48009-4729-6374-30A2-48BA5906AA51";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 79 -58.000000000000007;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "DDC98A08-45FD-9C8A-6CB9-20B416218132";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "26A3A7AF-4D3C-D044-72A7-B5A8959DCE78";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "8D837F86-417F-7DE0-1ED2-77987C8B0819";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 79 -44;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "C3838DE3-4635-E918-5991-4CB1A8DF5D59";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "65F23C1D-4512-6054-A1F6-50A60BAA9004";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "FD641D33-4B98-4515-2641-FA94FB11F141";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 79 -58.000000000000007;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "8A4430C2-4DC2-6B06-415F-F6A44B9C228F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "B67319B0-4B65-1280-3F9D-61B27B599AB5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "38B1B06B-429C-96B2-E4C9-31AA594BD4A6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -58.000000000000007 79 -58.000000000000007;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "19D78E70-4A05-3F04-856A-CC889F884675";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -12.12376 2 -16.05564 3 -23.19115 4 -27.40152
		 5 -27.95348 6 -28.11823 7 -27.9467 8 -27.49487 9 -25.35359 10 -21.14607 11 -16.37245
		 12 -12.31943 13 -10.13297 14 -10.62566 15 -13.28008 16 -17.21769 17 -21.19054 18 -23.39568
		 19 -23.74174 20 -23.39568 21 -21.19054 22 -17.21769 23 -13.07672 24 -9.90658 25 -8.64679
		 26 -9.90658 27 -13.07672 28 -17.21769 29 -21.19054 30 -23.39568 31 -23.74174 32 -23.39568
		 33 -21.19054 34 -17.21769 35 -13.07672 36 -9.90658 37 -8.64679 38 -9.90658 39 -13.5764
		 40 -19.0584 41 -24.88025 42 -28.766830000000002 43 -29.80752 44 -28.766830000000002
		 45 -26.43854 46 -23.8917 47 -21.88159 48 -21.00754 49 -20.89107 50 -20.73246 51 -20.53379
		 52 -20.29699 53 -20.02389 54 -19.71635 55 -19.37633 56 -19.00597 57 -18.60764 58 -18.18404
		 59 -17.73826 60 -17.27378 61 -16.79462 62 -16.30533 63 -15.81105 64 -15.317550000000002
		 65 -14.83125 66 -14.359270000000002 67 -13.90935 68 -13.48985 69 -13.10966 70 -12.77805
		 71 -12.50448 72 -12.29834 73 -12.16866 74 -12.12376 75 -12.12376 76 -12.12376 77 -12.12376
		 78 -12.12376 79 -12.12376;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "DF94445B-4B14-76F9-1E40-C98C6E8DAAEF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 22.07159 2 24.8812 3 29.67728 4 32.00059
		 5 31.73678 6 31.153280000000002 7 30.32157 8 29.309640000000005 9 26.74161 10 22.07908
		 11 16.67248 12 11.94791 13 9.39445 14 10.07343 15 14.604520000000003 16 22.17528
		 17 29.835570000000004 18 34.710820000000005 19 36.132070000000006 20 34.710820000000005
		 21 29.835570000000004 22 22.17528 23 14.405770000000002 24 9.30869 25 7.77495 26 9.30869
		 27 14.405770000000002 28 22.17528 29 29.835570000000004 30 34.710820000000005 31 36.132070000000006
		 32 34.710820000000005 33 29.835570000000004 34 22.17528 35 14.405770000000002 36 9.30869
		 37 7.77495 38 9.30869 39 14.42815 40 22.13466 41 29.530149999999995 42 34.06515 43 35.33767
		 44 34.06515 45 30.94468 46 27.08334 47 23.75259 48 22.33482 49 22.34011 50 22.3468
		 51 22.35436 52 22.36224 53 22.36983 54 22.37655 55 22.3818 56 22.38504 57 22.38575
		 58 22.38349 59 22.37791 60 22.36876 61 22.35588 62 22.33928 63 22.31911 64 22.29568
		 65 22.2695 66 22.24124 67 22.21176 68 22.1821 69 22.15345 70 22.12712 71 22.104480000000002
		 72 22.08687 73 22.07555 74 22.07159 75 22.07159 76 22.07159 77 22.07159 78 22.07159
		 79 22.07159;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "2015123D-4333-D275-C51B-B48648983EB4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -10.67827 2 -12.7629 3 -16.89137 4 -19.61693
		 5 -20.16544 6 -20.51095 7 -20.67029 8 -20.66263 9 -20.06595 10 -18.90413 11 -17.71832
		 12 -16.75792 13 -16.06808 14 -15.76904 15 -15.990470000000002 16 -16.94357 17 -18.51416
		 18 -19.80411 19 -20.19027 20 -19.80411 21 -18.51416 22 -16.94357 23 -15.866380000000001
		 24 -15.33122 25 -15.1555 26 -15.33122 27 -15.866380000000001 28 -16.94357 29 -18.51416
		 30 -19.80411 31 -20.19027 32 -19.80411 33 -18.51416 34 -16.94357 35 -15.866380000000001
		 36 -15.33122 37 -15.1555 38 -15.33122 39 -16.34834 40 -18.62912 41 -21.79215 42 -24.56345
		 43 -25.5997 44 -24.56345 45 -22.30456 46 -19.94896 47 -18.18921 48 -17.4466 49 -17.33325
		 50 -17.18058 51 -16.99202 52 -16.77095 53 -16.52073 54 -16.24466 55 -15.946049999999998
		 56 -15.62816 57 -15.29426 58 -14.94763 59 -14.591590000000002 60 -14.22947 61 -13.86473
		 62 -13.50088 63 -13.141550000000002 64 -12.79054 65 -12.45177 66 -12.12934 67 -11.82753
		 68 -11.55076 69 -11.30363 70 -11.09085 71 -10.91719 72 -10.78743 73 -10.70628 74 -10.67827
		 75 -10.67827 76 -10.67827 77 -10.67827 78 -10.67827 79 -10.67827;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "26E4FEF6-419D-4C3D-5029-08992085D40D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 51.00841 2 56.63226 3 65.97478 4 71.29958
		 5 72.64883 6 73.69084 7 74.42895 8 74.8641 9 74.42876 10 72.82029 11 70.47565 12 67.96882
		 13 66.01949 14 65.50188 15 66.12956 16 67.19661 17 68.04228 18 68.06292 19 67.80294
		 20 68.06292 21 68.04228 22 67.19661 23 65.82817 24 64.35742 25 63.61387 26 64.35742
		 27 65.82817 28 67.19661 29 68.04228 30 68.06292 31 67.80294 32 68.06292 33 68.04228
		 34 67.19661 35 65.82817 36 64.35742 37 63.61387 38 64.35742 39 67.07188 40 71.26885
		 41 75.31879 42 77.92474 43 78.72659 44 77.92474 45 75.92456 46 73.37042 47 71.02541
		 48 69.85033 49 69.57175 50 69.19465 51 68.72589 52 68.17208 53 67.5397 54 66.83519
		 55 66.06501 56 65.23581 57 64.35443 58 63.428090000000005 59 62.46439 60 61.47149000000001
		 61 60.45817000000001 62 59.43395 63 58.40917 64 57.39512 65 56.40407 66 55.44935
		 67 54.54534 68 53.70743 69 52.95192 70 52.29578 71 51.75636 72 51.351000000000006
		 73 51.09646 74 51.00841 75 51.00841 76 51.00841 77 51.00841 78 51.00841 79 51.00841;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "369895BF-4BCE-0CAA-41D5-E4921BE4BED7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -5.56416 2 -7.5502999999999991 3 -11.292700000000002
		 4 -13.6223 5 -14.236840000000003 6 -14.719549999999998 7 -15.06819 8 -15.28036 9 -15.11372
		 10 -14.444330000000003 11 -13.46914 12 -12.43394 13 -11.618790000000002 14 -11.36339
		 15 -11.573430000000002 16 -11.976790000000001 17 -12.29462 18 -12.28101 19 -12.16959
		 20 -12.28101 21 -12.29462 22 -11.976790000000001 23 -11.44383 24 -10.8758 25 -10.59378
		 26 -10.8758 27 -11.44383 28 -11.976790000000001 29 -12.29462 30 -12.28101 31 -12.16959
		 32 -12.28101 33 -12.29462 34 -11.976790000000001 35 -11.44383 36 -10.8758 37 -10.59378
		 38 -10.8758 39 -11.98717 40 -13.80039 41 -15.60181 42 -16.78253 43 -17.15807 44 -16.78253
		 45 -15.8473 46 -14.66097 47 -13.58535 48 -13.05312 49 -12.92796 50 -12.75908 51 -12.55003
		 52 -12.304320000000002 53 -12.02551 54 -11.71715 55 -11.38287 56 -11.02638 57 -10.65148
		 58 -10.26204 59 -9.86209 60 -9.4557100000000016 61 -9.04712 62 -8.64061 63 -8.24059
		 64 -7.8515200000000007 65 -7.4779 66 -7.12431 67 -6.79532 68 -6.49552 69 -6.22949
		 70 -6.00179 71 -5.81694 72 -5.67943 73 -5.5937 74 -5.56416 75 -5.56416 76 -5.56416
		 77 -5.56416 78 -5.56416 79 -5.56416;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "C1A5935E-4C94-F815-F2BE-67BD48347B83";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 8.80482 2 10.73824 3 13.56176 4 14.9015
		 5 15.21318 6 15.447720000000002 7 15.613120000000002 8 15.71441 9 15.6603 10 15.388899999999998
		 11 14.94631 12 14.415680000000002 13 13.94123 14 13.76043 15 13.86015 16 14.075880000000002
		 17 14.23632 18 14.21548 19 14.15097 20 14.21548 21 14.23632 22 14.075880000000002
		 23 13.77821 24 13.440530000000003 25 13.26672 26 13.440530000000003 27 13.77821 28 14.075880000000002
		 29 14.23632 30 14.21548 31 14.15097 32 14.21548 33 14.23632 34 14.075880000000002
		 35 13.77821 36 13.440530000000003 37 13.26672 38 13.440530000000003 39 14.11885 40 15.10399
		 41 15.919530000000002 42 16.37272 43 16.50983 44 16.37272 45 16.00202 46 15.471669999999998
		 47 14.93195 48 14.643819999999998 49 14.574150000000001 50 14.478900000000001 51 14.35902
		 52 14.21527 53 14.048380000000002 54 13.85906 55 13.64807 56 13.41631 57 13.16486
		 58 12.89505 59 12.608500000000001 60 12.30721 61 11.99357 62 11.67043 63 11.34117
		 64 11.00969 65 10.68048 66 10.35859 67 10.04966 68 9.75984 69 9.49575 70 9.26431
		 71 9.07264 72 8.92778 73 8.83647 74 8.80482 75 8.80482 76 8.80482 77 8.80482 78 8.80482
		 79 8.80482;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "46A8A5B7-4FE7-4751-37BD-959B03166B3D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -47.03299 2 -50.79154 3 -57.1951 4 -60.7972
		 5 -61.62364 6 -62.23519000000001 7 -62.64704 8 -62.868510000000008 9 -62.68887 10 -62.080330000000004
		 11 -61.258680000000005 12 -60.34187 13 -59.391280000000009 14 -58.7043 15 -58.712520000000005
		 16 -59.60514 17 -60.955079999999995 18 -61.94675 19 -62.24727 20 -61.94675 21 -60.955079999999995
		 22 -59.60514 23 -58.50998 24 -57.94083 25 -57.78892 26 -57.94083 27 -58.50998 28 -59.60514
		 29 -60.955079999999995 30 -61.94675 31 -62.24727 32 -61.94675 33 -60.955079999999995
		 34 -59.60514 35 -58.50998 36 -57.94083 37 -57.78892 38 -57.94083 39 -59.330410000000008
		 40 -62.18593 41 -65.28236 42 -67.47683 43 -68.24438 44 -67.47683 45 -65.49694 46 -62.88709
		 47 -60.4848 48 -59.33484 49 -59.147360000000006 50 -58.89381 51 -58.57903 52 -58.20768
		 53 -57.78439 54 -57.31376 55 -56.80043 56 -56.24913 57 -55.664750000000005 58 -55.05235
		 59 -54.41724 60 -53.76506 61 -53.10176 62 -52.43372 63 -51.76776 64 -51.1112 65 -50.47189
		 66 -49.85824 67 -49.27922 68 -48.74431 69 -48.26347 70 -47.84701 71 -47.50543 72 -47.24921
		 73 -47.08854 74 -47.03299 75 -47.03299 76 -47.03299 77 -47.03299 78 -47.03299 79 -47.03299;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "3876CCDC-40F1-8429-BA33-338FB970B65E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -21.3039 2 -21.34709 3 -20.82664 4 -19.8619
		 5 -19.10364 6 -18.30336 7 -17.50769 8 -16.7582 9 -15.340689999999999 10 -12.9876
		 11 -10.39847 12 -8.28358 13 -7.3901800000000009 14 -8.1624500000000015 15 -10.605210000000001
		 16 -14.099470000000002 17 -17.29059 18 -19.09922 19 -19.53645 20 -19.09922 21 -17.29059
		 22 -14.099470000000002 23 -10.607170000000002 24 -8.13401 25 -7.3254199999999994
		 26 -8.13401 27 -10.607170000000002 28 -14.099470000000002 29 -17.29059 30 -19.09922
		 31 -19.53645 32 -19.09922 33 -17.29059 34 -14.099470000000002 35 -10.607170000000002
		 36 -8.13401 37 -7.3254199999999994 38 -8.13401 39 -10.19408 40 -12.45907 41 -13.81578
		 42 -13.86736 43 -13.53833 44 -13.86736 45 -14.50035 46 -14.96062 47 -15.112690000000002
		 48 -15.16424 49 -15.2794 50 -15.433849999999998 51 -15.623570000000003 52 -15.84454
		 53 -16.09274 54 -16.36419 55 -16.65501 56 -16.96137 57 -17.27957 58 -17.60599 59 -17.93714
		 60 -18.26962 61 -18.60014 62 -18.92548 63 -19.24251 64 -19.54813 65 -19.8393 66 -20.11298
		 67 -20.366160000000004 68 -20.59577 69 -20.79876 70 -20.972 71 -21.11234 72 -21.21659
		 73 -21.28153 74 -21.3039 75 -21.3039 76 -21.3039 77 -21.3039 78 -21.3039 79 -21.3039;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "C9747E37-4707-1F8C-C7CA-6182298AE320";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 21.84764 2 23.51844 3 26.79493 4 28.58584
		 5 28.41329 6 27.983880000000003 7 27.35385 8 26.581020000000002 9 24.67072 10 21.3456
		 11 17.70735 12 14.74135 13 13.2991 14 13.8356 15 16.79572 16 21.924 17 27.43646 18 31.178679999999996
		 19 32.32668 20 31.178679999999996 21 27.43646 22 21.924 23 16.69665 24 13.5008 25 12.61336
		 26 13.5008 27 16.69665 28 21.924 29 27.43646 30 31.178679999999996 31 32.32668 32 31.178679999999996
		 33 27.43646 34 21.924 35 16.69665 36 13.5008 37 12.61336 38 13.5008 39 16.56072 40 21.57871
		 41 26.91857 42 30.47722 43 31.517449999999997 44 30.47722 45 27.9952 46 25.0484 47 22.618630000000003
		 48 21.62349 49 21.639460000000003 50 21.6603 51 21.68498 52 21.71243 53 21.74155
		 54 21.77129 55 21.80064 56 21.82867 57 21.85455 58 21.877570000000002 59 21.89715
		 60 21.91286 61 21.92442 62 21.93171 63 21.93479 64 21.93386 65 21.92929 66 21.921630000000004
		 67 21.91155 68 21.89983 69 21.8874 70 21.8752 71 21.86422 72 21.85543 73 21.84968
		 74 21.84764 75 21.84764 76 21.84764 77 21.84764 78 21.84764 79 21.84764;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "A0209973-4E2F-5114-704A-B3B3E1127D04";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -37.91714 2 -40.880100000000006 3 -55.6236
		 4 -71.84537 5 -70.34288 6 -66.43005 7 -61.17509 8 -55.6236 9 -52.11055 10 -53.58579000000001
		 11 -48.92052 12 -37.07743 13 -27.94244 14 -29.87962 15 -50.03099 16 -76.63779 17 -177.76084
		 18 -195.20208 19 -199.13702 20 -195.20208 21 -178.07775 22 -57.877260000000007 23 -34.98875
		 24 -28.813069999999996 25 -27.9 26 -28.813069999999996 27 -34.98875 28 -57.877260000000007
		 29 -178.07775 30 -195.20208 31 -199.13702 32 -195.20208 33 -178.07775 34 -57.877260000000007
		 35 -34.98875 36 -28.813069999999996 37 -27.9 38 -28.813069999999996 39 -36.81353
		 40 -82.52475 41 -176.83335 42 -191.00595 43 -193.30483 44 -190.77218 45 -181.38667
		 46 -162.51497 47 -47.32569 48 -36.35943 49 -36.49444 50 -36.57523 51 -36.5693 52 -36.55247
		 53 -36.5267 54 -36.49444 55 -36.45851 56 -36.42195000000001 57 -36.38789 58 -36.35943
		 59 -36.33951 60 -36.33087 61 -36.33587 62 -36.35647 63 -36.3941 64 -36.44959 65 -36.52313
		 66 -36.6142 67 -36.72151 68 -36.843 69 -36.97584 70 -37.11642 71 -37.26044 72 -37.40301
		 73 -37.53873 74 -37.6619 75 -37.7667 76 -37.84751 77 -37.89913 78 -37.91714 79 -37.91714;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "FF689CD6-4860-14FF-B17D-4A92D9AAACC6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 55.30891 2 58.812999999999995 3 66.13605
		 4 69.4428 5 69.24287 6 68.63534 7 67.59257 8 66.13605 9 56.26745 10 34.97851 11 14.57723
		 12 4.12977 13 1.60114 14 4.68462 15 18.00324 16 49.34976 17 63.427710000000005 18 57.709770000000006
		 19 55.44886000000001 20 57.709770000000006 21 63.30437 22 63.11527 23 31.56456 24 11.38639
		 25 5.69362 26 11.38639 27 31.56456 28 63.11527 29 63.30437 30 57.709770000000006
		 31 55.44886000000001 32 57.709770000000006 33 63.30437 34 63.11527 35 31.56456 36 11.38639
		 37 5.69362 38 11.38639 39 32.24592 40 67.45454 41 63.19816 42 56.05775 43 53.161690000000007
		 44 55.94548 45 61.772750000000009 46 65.86812 47 59.537390000000009 48 49.55514 49 48.62759
		 50 48.27735 51 48.30080000000001 52 48.369 53 48.47889 54 48.62759 55 48.81232 56 49.03033
		 57 49.27887 58 49.55514 59 49.85624 60 50.17912 61 50.52059 62 50.87727 63 51.24562
		 64 51.62188 65 52.00213 66 52.38226 67 52.75802 68 53.12502 69 53.47877 70 53.81472
		 71 54.12824 72 54.4147 73 54.66947 74 54.88795 75 55.06559 76 55.1979 77 55.28044
		 78 55.30891 79 55.30891;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "46F2743E-40B6-3B8F-1827-80BDEFA863C9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0.21393 2 -3.8724 3 -20.06895 4 -36.68147
		 5 -35.15952 6 -31.184000000000005 7 -25.81003 8 -20.06895 9 -21.01184 10 -37.95677
		 11 -56.98655 12 -67.7626 13 -71.22887 14 -66.7011 15 -54.7013 16 -43.58752 17 -112.36302
		 18 -130.92313 19 -135.27865 20 -130.92313 21 -112.52562 22 -8.32201 23 7.624950000000001
		 24 11.41634 25 12.56032 26 11.41634 27 7.624950000000001 28 -8.32201 29 -112.52562
		 30 -130.92313 31 -135.27865 32 -130.92313 33 -112.52562 34 -8.32201 35 7.624950000000001
		 36 11.41634 37 12.56032 38 11.41634 39 7.34842 40 -25.69375 41 -111.64699 42 -128.96318
		 43 -132.5454 44 -128.83005 45 -117.29444000000001 46 -97.20666 47 -3.78207 48 2.30375
		 49 2.2949 50 2.26753 51 2.26977 52 2.27597 53 2.28489 54 2.2949 55 2.30402 56 2.3100700000000005
		 57 2.31075 58 2.30375 59 2.28681 60 2.25783 61 2.21497 62 2.15672 63 2.082 64 1.9902599999999997
		 65 1.88154 66 1.75655 67 1.61673 68 1.46428 69 1.3022 70 1.13426 71 0.96496 72 0.79944
		 73 0.64339 74 0.5028 75 0.38382 76 0.29244 77 0.23422 78 0.21393 79 0.21393;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "ECF0D418-4317-1EF6-4F5F-DABDE7BF47B1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -61.22102000000001 2 -57.22918 3 -47.11113
		 4 -40.36856 5 -40.91238 6 -42.38758 7 -44.53965 8 -47.11113 9 -52.99867 10 -58.186110000000006
		 11 -63.937169999999995 12 -90.59406 13 -120.98778999999999 14 -115.24964000000001
		 15 -69.18896 16 -32.75012 17 16.15 18 16.0965 19 16.09813 20 16.0965 21 16.09519
		 22 -36.31694 23 -72.60495 24 -96.208310000000012 25 -101.37204 26 -96.208310000000012
		 27 -72.60495 28 -36.31694 29 16.09519 30 16.0965 31 16.09813 32 16.0965 33 16.09519
		 34 -36.31694 35 -72.60495 36 -96.208310000000012 37 -101.37204 38 -96.208310000000012
		 39 -67.30029 40 -17.55682 41 16.11931 42 16.1284 43 16.13372 44 16.13045 45 16.12127
		 46 16.10815 47 -44.96027 48 -60.233 49 -59.447040000000008 50 -59.0948 51 -59.119380000000007
		 52 -59.19003 53 -59.30134 54 -59.447040000000008 55 -59.62026 56 -59.81382 57 -60.02044999999999
		 58 -60.233 59 -60.44466 60 -60.64913 61 -60.84079 62 -61.014819999999993 63 -61.167350000000006
		 64 -61.29551 65 -61.3975 66 -61.47258999999999 67 -61.52115 68 -61.544580000000011
		 69 -61.545239999999993 70 -61.52638 71 -61.491970000000009 72 -61.446570000000008
		 73 -61.395140000000005 74 -61.34285 75 -61.2948 76 -61.255820000000007 77 -61.23013
		 78 -61.22102000000001 79 -61.22102000000001;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "CBDB7751-4254-EF5E-2684-38AD17F460B0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 33.15989 2 32.33485 3 28.67436 4 25.34127
		 5 25.63236 6 26.40327 7 27.47663 8 28.67436 9 36.27393 10 52.11052 11 67.38777 12 76.46578
		 13 75.45638 14 70.24574 15 63.27936 16 35.02793 17 -10.87769 18 -10.83292 19 -10.8347
		 20 -10.83292 21 -10.8314 22 25.23282 23 46.341290000000008 24 53.81712 25 55.475770000000004
		 26 53.81712 27 46.341290000000008 28 25.23282 29 -10.8314 30 -10.83292 31 -10.8347
		 32 -10.83292 33 -10.8314 34 25.23282 35 46.341290000000008 36 53.81712 37 55.475770000000004
		 38 53.81712 39 45.37926 40 12.36873 41 -10.85387 42 -10.86118 43 -10.86534 44 -10.86279
		 45 -10.85547 46 -10.84434 47 31.45857 48 40.14645 49 41.17088 50 41.54564 51 41.52078
		 52 41.44828 53 41.33087 54 41.17088 55 40.97039 56 40.73142 57 40.45603 58 40.14645
		 59 39.80517 60 39.435020000000009 61 39.03919 62 38.62129 63 38.18537 64 37.73587
		 65 37.27761 66 36.81579 67 36.3559 68 35.90372 69 35.46521 70 35.0465 71 34.65385
		 72 34.29355 73 33.97192 74 33.69522 75 33.46967 76 33.30134 77 33.19618 78 33.15989
		 79 33.15989;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "999DCCCF-4A50-D781-E78D-F4A93151AE0F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 -17.94653 2 -15.52253 3 -10.72573 4 -8.38659
		 5 -8.55059 6 -9.01725 7 -9.75512 8 -10.72573 9 -7.02147 10 4.9592 11 13.65061 12 -4.37987
		 13 -32.13292 14 -30.268860000000004 15 4.6720700000000006 16 15.00123 17 -10.07654
		 18 -10.46987 19 -10.446350000000002 20 -10.46987 21 -10.49129 22 -3.8868600000000004
		 23 -14.017490000000002 24 -26.1628 25 -28.77654 26 -26.1628 27 -14.017490000000002
		 28 -3.8868600000000004 29 -10.49129 30 -10.46987 31 -10.446350000000002 32 -10.46987
		 33 -10.49129 34 -3.8868600000000004 35 -14.017490000000002 36 -26.1628 37 -28.77654
		 38 -26.1628 39 -10.415840000000001 40 -1.28749 41 -10.25023 42 -10.19147 43 -10.16046
		 44 -10.17924 45 -10.23682 46 -10.33772 47 -4.80981 48 -9.48122 49 -7.66024 50 -6.92947
		 51 -6.97918 52 -7.12309 53 -7.353 54 -7.66024 55 -8.03584 56 -8.47065 57 -8.95549
		 58 -9.48122 59 -10.0389 60 -10.61984 61 -11.21574 62 -11.81872 63 -12.42141 64 -13.01698
		 65 -13.59916 66 -14.16224 67 -14.70107 68 -15.21101 69 -15.68791 70 -16.12802 71 -16.52795
		 72 -16.88456 73 -17.194870000000005 74 -17.456 75 -17.66499 76 -17.81875 77 -17.91388
		 78 -17.94653 79 -17.94653;
createNode animCurveTA -n "CTRL_Wrist_R_rotateX";
	rename -uid "0E2B6BAF-4414-91FB-5265-DD81AFA7A223";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9 0 10 0
		 11 0 12 0 13 0 14 0 15 -0.624 16 -2.112 17 -3.8880000000000003 18 -5.376 19 -6.0000000000000009
		 20 -5.376 21 -3.8880000000000003 22 -2.112 23 -0.624 24 0 25 0 26 0 27 -0.624 28 -2.112
		 29 -3.8880000000000003 30 -5.376 31 -6.0000000000000009 32 -5.376 33 -3.8880000000000003
		 34 -2.112 35 -0.624 36 0 37 0 38 0 39 -0.624 40 -2.112 41 -3.8880000000000003 42 -5.376
		 43 -6.0000000000000009 44 -5.376 45 -3.8880000000000003 46 -2.112 47 -0.624 48 0
		 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0
		 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0 79 0;
createNode animCurveTA -n "CTRL_Wrist_R_rotateY";
	rename -uid "2E726ABC-4560-4AED-C768-7FB1BFD833F8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 1.8148100000000003 3 5.18519 4 7 5 6.86227
		 6 6.48148 7 5.90625 8 5.18519 9 4.3669 10 3.5 11 2.6331 12 1.8148100000000003 13 1.09375
		 14 0.51852 15 0.13773 16 0 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0
		 28 0 29 0 30 0 31 0 32 0 33 0 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0 43 0 44 0
		 45 0 46 0 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0
		 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0
		 79 0;
createNode animCurveTA -n "CTRL_Wrist_R_rotateZ";
	rename -uid "6B7212DD-44D5-943C-FE13-70996E28C540";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9 -0.832
		 10 -2.816 11 -5.184 12 -7.168 13 -8 14 -7.168 15 -6.016 16 -5.632 17 -6.016 18 -7.168
		 19 -8 20 -7.168 21 -6.016 22 -5.632 23 -6.016 24 -7.168 25 -8 26 -7.168 27 -6.016
		 28 -5.632 29 -6.016 30 -7.168 31 -8 32 -7.168 33 -6.016 34 -5.632 35 -6.016 36 -7.168
		 37 -8 38 -7.168 39 -6.016 40 -5.632 41 -6.016 42 -7.168 43 -8 44 -7.168 45 -5.184
		 46 -2.816 47 -0.832 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0
		 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0
		 78 0 79 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "197DFF14-463F-A057-CAC5-AFB6B59971FD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "075CD517-4BEC-C2E2-D44A-85834E454F26";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "BF84176E-46ED-E9D7-EEC0-CE9C6E679DAA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 79 44;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "84862CE4-4055-08E6-4335-638349862094";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "CAF16BBB-400D-E5E9-54A7-AB8CF4F3D1CC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "B0B90794-4B5D-5FD8-C412-A5B4D820A78D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 79 58.000000000000007;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "DF40EA4C-48E8-C51D-920E-04A9221D4120";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "B11A0369-4806-C318-3BAD-13B6098FBE79";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "99D8E5C8-457D-2E3C-B180-6CB40BCBEFC3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 79 58.000000000000007;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "FBE63895-41D5-1A96-45EC-33ACCB380B21";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "97E5D515-4DCB-A5F6-561A-F485AE110A74";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "99637983-49C6-6CC8-56CA-C88B7026841A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 79 44;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "1D22AFD9-4F6D-B952-85E1-CD8E8A35F4E2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "0919E62F-4372-BDDF-6E44-DDB82BB1A6AC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "ADCFD932-4B81-D725-CEC0-52B789497F79";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 79 58.000000000000007;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "51147B18-4D2F-CD10-0AF1-77862734AC4F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "AEC5769F-47D9-8278-7DD3-B28DEADAC670";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "524B8BDE-434C-66C2-CC21-538B11BC2158";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 79 58.000000000000007;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "C4056D1D-4118-0E4B-7E9F-9F91212731CC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "6EABC709-438C-7814-2151-D58CE27C6C22";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "C00F0475-40E1-0E8C-23ED-4295592F8A77";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 79 44;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "F745503B-45E4-D835-D032-35BB3A5FA141";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "E8715F3D-4402-8659-F7DA-E3B957E81505";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "7EB109C0-45AE-BF52-02FE-7A94A66A1D0D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 79 58.000000000000007;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "5F795A7F-4329-77EA-6731-36B660E9FA52";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "F0E3CE8E-4B10-DE1C-1929-2CA8402BD62E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "795C4F56-423F-9D38-5C4E-F1A8BAED0992";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 79 58.000000000000007;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "8547D537-4391-6B19-1858-7E8A15D00404";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "0DADA498-4CCD-2392-4125-079E8D93FBE7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "E76E8478-4A7A-9D0B-8B1E-47B867CB43DE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 79 44;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "A005C3F3-4EA2-7E3E-F451-C1A126CD468C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "618CE901-4738-9473-92A4-C38370006487";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "08EA0A1D-4528-F36C-EAD5-34B6AF67F8C8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 79 58.000000000000007;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "2C46F42B-47BE-113A-12C8-C78201F3800E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "56645D83-467D-9528-684D-51B90D2A24C6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "2D4F6553-45A4-6F51-4CA3-B9AD77E70E9D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 58.000000000000007 79 58.000000000000007;
createNode animCurveTA -n "CTRL_Knot_rotateX";
	rename -uid "28255414-4852-9015-F05E-F5BC8B583A76";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 2.33333 3 6.66667 4 9 5 8.82292 6 8.33333
		 7 7.59375 8 6.66667 9 6.17618 10 6.4008 11 6.88462 12 7.17173 13 6.80625 14 5.5050700000000008
		 15 4.2378800000000005 16 3.8016 17 4.0608 18 4.8384 19 5.4 20 4.8384 21 4.0608 22 3.8016
		 23 4.0608 24 4.8384 25 5.4 26 4.8384 27 4.0608 28 3.8016 29 4.0608 30 4.8384 31 5.4
		 32 4.8384 33 4.0608 34 3.8016 35 4.0608 36 4.8384 37 5.4 38 4.8384 39 4.872 40 6.5472
		 41 9.1152 42 11.8272 43 13.2 44 12.15956 45 9.7431 46 7.00792 47 5.01128 48 4.8105
		 49 5.66764 50 6.0000000000000009 51 5.97759 52 5.91254 53 5.80813 54 5.66764 55 5.49435
		 56 5.29155 57 5.0625 58 4.8105 59 4.5388100000000007 60 4.25073 61 3.9495300000000007
		 62 3.63848 63 3.32088 64 3.0000000000000004 65 2.67912 66 2.36152 67 2.05047 68 1.74927
		 69 1.46119 70 1.1895 71 0.93749999999999989 72 0.70845 73 0.50565 74 0.33236 75 0.19187
		 76 0.08746 77 0.02241 78 0 79 0;
createNode animCurveTA -n "CTRL_Knot_rotateY";
	rename -uid "A0AC361C-4F0B-9228-EAD2-1DA40840BC88";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Knot_rotateZ";
	rename -uid "75A59D90-4259-7CE7-C88B-2CB0C324F9CE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 -1.54 3 -4.4 4 -5.94 5 -5.82312 6 -5.5
		 7 -5.01188 8 -4.4 9 -2.80706 10 0.07128 11 3.36435 12 6.20144 13 7.71188 14 7.3014399999999995
		 15 4.58328 16 0 17 -4.70016 18 -7.741439999999999 19 -8.64 20 -7.741439999999999
		 21 -4.70016 22 0 23 4.70016 24 7.741439999999999 25 8.64 26 7.741439999999999 27 4.70016
		 28 0 29 -4.70016 30 -7.741439999999999 31 -8.64 32 -7.741439999999999 33 -4.70016
		 34 0 35 4.70016 36 7.741439999999999 37 8.64 38 7.741439999999999 39 4.70016 40 0
		 41 -4.70016 42 -7.741439999999999 43 -8.64 44 -7.741439999999999 45 -5.59872 46 -3.0412800000000004
		 47 -0.89856000000000014 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0
		 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0
		 77 0 78 0 79 0;
createNode animCurveTA -n "CTRL_Rope_rotateX";
	rename -uid "EF9D0A45-440D-526C-B8DC-E28E6E60F7E5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 1.02187 3 3.0000000000000004 4 4.30313
		 5 4.69583 6 5.02604 7 5.2875 8 5.47396 9 5.5791700000000013 10 5.59688 11 5.52083
		 12 5.34479 13 5.0625 14 4.76667 15 4.57083 16 4.5 17 4.5 18 4.5 19 4.5 20 4.5 21 4.5
		 22 4.5 23 4.5 24 4.5 25 4.5 26 4.5 27 4.5 28 4.5 29 4.5 30 4.5 31 4.5 32 4.5 33 4.5
		 34 4.5 35 4.5 36 4.5 37 4.5 38 4.5 39 4.8276 40 5.6088 41 6.5412 42 7.3224 43 7.6500000000000012
		 44 7.3224 45 6.5412 46 5.6088 47 4.81079 48 4.4344 49 4.3561 50 4.25073 51 4.12076
		 52 3.96866 53 3.79688 54 3.6078700000000006 55 3.40411 56 3.18805 57 2.9621400000000007
		 58 2.72886 59 2.49066 60 2.25 61 2.00934 62 1.77114 63 1.5378600000000002 64 1.3119500000000002
		 65 1.09589 66 0.89213 67 0.70312 68 0.53134 69 0.37924 70 0.24927 71 0.1439 72 0.0656
		 73 0.01681 74 0 75 0 76 0 77 0 78 0 79 0;
createNode animCurveTA -n "CTRL_Rope_rotateY";
	rename -uid "E95152AA-46A7-9F8D-6711-3D8C27F7F5FB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 79 0;
createNode animCurveTA -n "CTRL_Rope_rotateZ";
	rename -uid "B58D56FF-4730-1142-06A8-F19448574285";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 79 ".ktv[0:78]"  1 0 2 -0.4563 3 -1.3037 4 -1.76 5 -1.72537
		 6 -1.62963 7 -1.485 8 -1.3037 9 -0.83172 10 0.02112 11 0.99684 12 1.8374600000000003
		 13 2.285 14 2.16339 15 1.35801 16 0 17 -1.39264 18 -2.29376 19 -2.56 20 -2.29376
		 21 -1.39264 22 0 23 1.39264 24 2.29376 25 2.56 26 2.29376 27 1.39264 28 0 29 -1.39264
		 30 -2.29376 31 -2.56 32 -2.29376 33 -1.39264 34 0 35 1.39264 36 2.29376 37 2.56 38 2.29376
		 39 1.39264 40 0 41 -1.39264 42 -2.29376 43 -2.56 44 -2.29376 45 -1.65888 46 -0.90112
		 47 -0.26624000000000003 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0
		 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0
		 77 0 78 0 79 0;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "17F27B4A-4F28-D3BE-0AB4-B4A9C3545EDC";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "A56A7B34-4C55-035D-FA4D-FFBCB76F1462";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 79 -ast 1 -aet 79 ";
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
connectAttr "CTRL_Rope_rotateX.o" "FRN.phl[103]";
connectAttr "CTRL_Rope_rotateY.o" "FRN.phl[104]";
connectAttr "CTRL_Rope_rotateZ.o" "FRN.phl[105]";
connectAttr "CTRL_Knot_rotateX.o" "FRN.phl[106]";
connectAttr "CTRL_Knot_rotateY.o" "FRN.phl[107]";
connectAttr "CTRL_Knot_rotateZ.o" "FRN.phl[108]";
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
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"FRN\" \"\" \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ChenZhong.ma\" 2423770429 \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ChenZhong.ma\" \"FileRef\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of ChenZhong.ma

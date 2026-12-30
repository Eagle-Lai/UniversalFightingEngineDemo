//Maya ASCII 2025 scene
//Name: FeiZhe.ma
//Last modified: Tue, Dec 29, 2026 07:18:18 PM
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
fileInfo "UUID" "4BAB0DD3-44A9-06F7-4993-5BBCA07917E1";
createNode transform -s -n "persp";
	rename -uid "C0BDFE91-48D6-0A96-87E4-7B9EA1805B21";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "40C4BFAB-4D0A-C41B-31E8-1A9E40F52133";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "93064A33-498F-B18A-6FAF-FBA1E661EE61";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "FB7EB6D1-42BB-72D0-8B44-E0B0F451DD5B";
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
	rename -uid "7E3A4747-4533-D717-5DEA-57B5942A40C3";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "BE278221-414D-C2F8-933E-39A54F56E62F";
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
	rename -uid "F4DD3F1E-4D8B-342B-1633-2A8C38923211";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "DFD92490-46CD-5ADF-D49F-CBADAD70CB08";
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
	rename -uid "E78AE3E4-4AB3-31BA-596F-6D84AF43CADC";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "B66D4FA2-4BCE-994B-81FB-2990B0A913A8";
createNode displayLayer -n "defaultLayer";
	rename -uid "F799EB7D-486B-10E3-5B04-09B78E13E3E0";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "A4813EDD-4F82-4AEE-B6D6-57A55C5A67E5";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "C1887A07-4078-ED41-7480-C2A433AD4D0E";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "E8BB99B7-4106-60E2-60E3-81BE29CCB97A";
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
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Fold_R|F:CTRL_Fold_R.rotateX" 
		"FRN.placeHolderList[55]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Fold_R|F:CTRL_Fold_R.rotateY" 
		"FRN.placeHolderList[56]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Fold_R|F:CTRL_Fold_R.rotateZ" 
		"FRN.placeHolderList[57]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateX" 
		"FRN.placeHolderList[58]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateY" 
		"FRN.placeHolderList[59]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateZ" 
		"FRN.placeHolderList[60]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateX" 
		"FRN.placeHolderList[61]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateY" 
		"FRN.placeHolderList[62]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateZ" 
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
	rename -uid "4655D8FA-4427-32C8-84E2-F4A736866EBF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "E664E643-41AD-844F-2124-EB9E02FD0AA4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -23 2 -18.079250000000002 3 -13.1585 4 -12.00425
		 5 -10.85 6 -10.85 7 -10.85 8 -10.85 9 -10.85 10 -10.85 11 -10.85 12 -10.85 13 -10.85
		 14 -11.2145 15 -11.579 16 -11.9435 17 -12.308 18 -12.6725 19 -13.037 20 -13.4015
		 21 -13.766 22 -15.08514 23 -16.40429 24 -17.72343 25 -19.04257 26 -20.36171 27 -21.68086
		 28 -23 29 -23 30 -23 31 -23 32 -23 33 -23;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "5AB6BB19-4E3B-82F6-1C97-35B6F0CA08B6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "401BDF93-4D66-F2B9-5101-7CB6C4DA273B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 8 2 1.52 3 -4.96 4 -6.48 5 -8 6 -8 7 -8
		 8 -8 9 -8 10 -8 11 -8 12 -8 13 -8 14 -7.52 15 -7.04 16 -6.56 17 -6.08 18 -5.6 19 -5.12
		 20 -4.64 21 -4.16 22 -2.42286 23 -0.68571 24 1.05143 25 2.78857 26 4.52571 27 6.26286
		 28 8 29 8 30 8 31 8 32 8 33 8;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "FBC9A468-4941-152B-3A53-6D8657FA5292";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -4 2 2.01425 3 8.0285 4 9.43925 5 10.85
		 6 10.85 7 10.85 8 10.85 9 10.85 10 10.85 11 10.85 12 10.85 13 10.85 14 10.4045 15 9.959
		 16 9.5135 17 9.068 18 8.6225 19 8.177 20 7.7315000000000005 21 7.2859999999999987
		 22 5.67371 23 4.06143 24 2.44914 25 0.83686 26 -0.77543000000000006 27 -2.38771 28 -4
		 29 -4 30 -4 31 -4 32 -4 33 -4;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "413214F5-46CC-3942-8268-0197BB010A35";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "BC2B4031-4713-59E9-FCF0-078BC2B7535E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -8.96357 2 -1.59266 3 5.00554 4 6.50968
		 5 8.01264 6 8.01264 7 8.01264 8 8.01264 9 8.01264 10 8.01264 11 8.01264 12 8.01264
		 13 8.01264 14 7.53773 15 7.06317 16 6.58875 17 6.11426 18 5.63946 19 5.16414 20 4.68806
		 21 4.211 22 2.47263 23 0.70702 24 -1.09761 25 -2.95363 26 -4.87406 27 -6.87258 28 -8.96357
		 29 -8.96357 30 -8.96357 31 -8.96357 32 -8.96357 33 -8.96357;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "C31A1A6A-4FA1-EA5E-7192-A1854EAF7C21";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 26.71625 2 17.37089 3 7.7251800000000008
		 4 5.46197 5 3.20844 6 3.20844 7 3.20844 8 3.20844 9 3.20844 10 3.20844 11 3.20844
		 12 3.20844 13 3.20844 14 3.91875 15 4.63035 16 5.34308 17 6.05681 18 6.77137 19 7.4866399999999995
		 20 8.20244 21 8.91865 22 11.51162 23 14.10068 24 16.67848 25 19.23732 26 21.7691
		 27 24.26518 28 26.71625 29 26.71625 30 26.71625 31 26.71625 32 26.71625 33 26.71625;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "026A5F24-42B4-30A3-2D75-F4AD5EE9BF7D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -4.05618 2 -0.47561 3 0.67454 4 0.62228
		 5 0.45139 6 0.45139 7 0.45139 8 0.45139 9 0.45139 10 0.45139 11 0.45139 12 0.45139
		 13 0.45139 14 0.51812000000000014 15 0.57307 16 0.61624 17 0.64758 18 0.66706 19 0.67466
		 20 0.67032000000000014 21 0.65399 22 0.49375 23 0.17226 24 -0.31505 25 -0.97394000000000014
		 26 -1.8113999999999997 27 -2.83566 28 -4.05618 29 -4.05618 30 -4.05618 31 -4.05618
		 32 -4.05618 33 -4.05618;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "E36DFB15-4A1B-8057-9901-D99D35841CA7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 0 2 -5.265 3 -10.53 4 -11.765 5 -13 6 -13
		 7 -13 8 -13 9 -13 10 -13 11 -13 12 -13 13 -13 14 -12.61 15 -12.22 16 -11.83 17 -11.44
		 18 -11.05 19 -10.66 20 -10.27 21 -9.88 22 -8.46857 23 -7.05714 24 -5.64571 25 -4.23429
		 26 -2.82286 27 -1.41143 28 0 29 0 30 0 31 0 32 0 33 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "A6457170-4224-755E-5DC4-7DB68DD77C45";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -15.73333 2 -13.34383 3 -10.95433 4 -10.39383
		 5 -9.83333 6 -9.83333 7 -9.83333 8 -9.83333 9 -9.83333 10 -9.83333 11 -9.83333 12 -9.83333
		 13 -9.83333 14 -10.01033 15 -10.18733 16 -10.36433 17 -10.54133 18 -10.71833 19 -10.89533
		 20 -11.07233 21 -11.24933 22 -11.8899 23 -12.53048 24 -13.17105 25 -13.81162 26 -14.45219
		 27 -15.09276 28 -15.73333 29 -15.73333 30 -15.73333 31 -15.73333 32 -15.73333 33 -15.73333;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "7D10A198-4640-69E1-5B11-459DC8C5998F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "699828E1-422F-42B0-DBA6-CB9113E1D38E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -41.66461 2 -61.385780000000004 3 -85.48282
		 4 -68.61816 5 -91.47112 6 -60.149989999999995 7 -75.92378 8 -64.02911 9 -84.43285
		 10 -62.37728 11 -77.49517 12 -55.924870000000006 13 -98.62522 14 -63.200980000000008
		 15 -53.71664 16 -69.41768 17 -86.53076 18 -87.05618 19 -85.63933 20 -83.985330000000019
		 21 -82.16908 22 -75.69788 23 -69.0525 24 -62.66363 25 -56.697210000000005 26 -51.20736
		 27 -46.20071 28 -41.66461 29 -41.66461 30 -41.66461 31 -41.66461 32 -41.66461 33 -41.66461;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "CF82DB7E-482E-2983-98C8-3FB364767287";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 27.960420000000003 2 28.439390000000003
		 3 33.36932 4 44.1336 5 19.65892 6 37.92484 7 44.147960000000005 8 38.90478 9 23.9696
		 10 39.29209 11 44.46014 12 37.24984 13 15.130380000000002 14 33.39636 15 39.65037
		 16 45.76377 17 41.603 18 34.28414 19 33.23548 20 32.348090000000006 21 31.59866 22 30.00112
		 23 29.054489999999998 24 28.46787 25 28.10704 26 27.91488 27 27.86888 28 27.960420000000003
		 29 27.960420000000003 30 27.960420000000003 31 27.960420000000003 32 27.960420000000003
		 33 27.960420000000003;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "F4BC9D86-477B-5F03-61E4-BBBFDF5EBC4B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 16.34529 2 20.67071 3 25.32457 4 53.41796
		 5 9.63602 6 52.16481 7 48.58524 8 50.30395 9 16.33032 10 52.49037 11 47.80127 12 55.14507
		 13 4.10244 14 40.77344 15 61.13241 16 55.36496 17 36.27778 18 26.32585 19 25.21874
		 20 24.35434 21 23.67556 22 22.31207 23 21.51896 24 20.84506 25 20.071080000000002
		 26 19.09118 27 17.85632 28 16.34529 29 16.34529 30 16.34529 31 16.34529 32 16.34529
		 33 16.34529;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "5830943A-4273-F166-09FA-8AA0AE144667";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 61.5913 2 82.49017 3 86.45541 4 7.2110599999999989
		 5 -4.77217 6 -21.35759 7 18.28539 8 -11.99371 9 -4.81734 10 -13.55791 11 21.40881
		 12 -29.701949999999997 13 -0.06061 14 -35.73177 15 -23.62247 16 10.2726 17 52.001470000000005
		 18 85.34601 19 88.35908000000002 20 90.31413000000002 21 91.47468 22 91.35299 23 88.36124
		 24 83.9659 25 78.82479 26 73.27331 27 67.49521 28 61.5913 29 61.5913 30 61.5913 31 61.5913
		 32 61.5913 33 61.5913;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "3B562F2B-4B15-C29B-7D01-A6B67E559720";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 10.88266 2 18.473910000000004 3 35.131670000000007
		 4 9.23194 5 -0.22715999999999997 6 -12.46249 7 21.83717 8 -6.84407 9 -0.47329 10 -8.23686
		 11 25.50183 12 -17.09965 13 0.03957 14 -12.91623 15 -15.85479 16 13.553000000000003
		 17 39.53431 18 37.91872 19 35.59215 20 33.38426 21 31.352129999999995 22 25.88481
		 23 22.00549 24 19.08643 25 16.706 26 14.62069 27 12.70047 28 10.88266 29 10.88266
		 30 10.88266 31 10.88266 32 10.88266 33 10.88266;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "89E49D91-4D00-B253-C98B-B68523C0C5DB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -17.27636 2 -20.10256 3 -35.71386 4 -87.18604
		 5 -11.23324 6 -66.54729 7 -92.91973 8 -71.3482 9 -22.80011 10 -73.13697 11 -93.82838
		 12 -63.63063 13 -1.8760700000000001 14 -41.48018 15 -73.41207 16 -93.49075000000002
		 17 -69.79976 18 -39.24005 19 -35.07149 20 -31.84199 21 -29.31753 22 -24.22444 23 -21.65695
		 24 -20.24861 25 -19.37116 26 -18.69567 27 -18.03473 28 -17.27636 29 -17.27636 30 -17.27636
		 31 -17.27636 32 -17.27636 33 -17.27636;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "ACB9FDE2-40AD-A095-F4FE-F387F4396011";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -14.16775 2 -18.22152 3 -6.49378 4 47.24545
		 5 67.15203 6 77.62248000000001 7 38.24664 8 68.75409 9 62.1519 10 70.67965 11 34.99404
		 12 85.56747 13 68.46504 14 87.73343 15 79.59126 16 44.27184 17 12.61313 18 -4.6805
		 19 -7.15582 20 -9.23842 21 -10.99282 22 -14.95519 23 -17.11046 24 -18.00604 25 -17.97073
		 26 -17.22403 27 -15.91991 28 -14.16775 29 -14.16775 30 -14.16775 31 -14.16775 32 -14.16775
		 33 -14.16775;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "EC31F40A-43E2-2C13-3D95-86961B289E08";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 1.02712 2 1.79445 3 13.02159 4 37.15932
		 5 9.6380400000000019 6 33.48635 7 36.549110000000006 8 33.75724 9 14.42766 10 34.56731
		 11 36.41033 12 33.63354 13 4.58309 14 27.76363 15 36.9254 16 38.62345 17 26.76539
		 18 15.05508 19 12.86983 20 10.986560000000003 21 9.36802 22 5.51306 23 3.22725 24 1.92043
		 25 1.23449 26 0.9464300000000001 27 0.91081 28 1.02712 29 1.02712 30 1.02712 31 1.02712
		 32 1.02712 33 1.02712;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "32BFCCC1-4CCE-917C-8E34-CBB6ACA76536";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 5.03325 2 5.8937 3 12.15286 4 35.65919
		 5 3.6442200000000002 6 41.31588 7 34.72183 8 39.11029 9 9.91138 10 41.01392 11 33.777830000000009
		 12 44.44411 13 -1.72014 14 31.2372 15 46.77021 16 36.34373 17 20.58857 18 13.52035
		 19 12.25095 20 11.20146 21 10.32504 22 8.18917 23 6.88726 24 6.06108 25 5.53286 26 5.21214
		 27 5.05313 28 5.03325 29 5.03325 30 5.03325 31 5.03325 32 5.03325 33 5.03325;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "8E5FB833-4F9D-21CE-4CE3-62B6CF41F9DB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -5.54206 2 8.50417 3 22.65406 4 26.027900000000002
		 5 29.440240000000003 6 29.440240000000003 7 29.440240000000003 8 29.440240000000003
		 9 29.440240000000003 10 29.440240000000003 11 29.440240000000003 12 29.440240000000003
		 13 29.440240000000003 14 28.35783 15 27.28003 16 26.20645 17 25.13675 18 24.0706
		 19 23.00769 20 21.94773 21 20.89043 22 17.08236 23 13.29529 24 9.52092 25 5.7531500000000007
		 26 1.9879299999999998 27 -1.77698 28 -5.54206 29 -5.54206 30 -5.54206 31 -5.54206
		 32 -5.54206 33 -5.54206;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "A7CEF9FF-4D78-F0DF-7999-84AD749A643D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -36.70402 2 -42.12399 3 -47.54322 4 -48.81826
		 5 -50.09676000000001 6 -50.09676000000001 7 -50.09676000000001 8 -50.09676000000001
		 9 -50.09676000000001 10 -50.09676000000001 11 -50.09676000000001 12 -50.09676000000001
		 13 -50.09676000000001 14 -49.69257 15 -49.28881 16 -48.88545 17 -48.48244 18 -48.07973
		 19 -47.67731 20 -47.27513 21 -46.87315 22 -45.41972 23 -43.96752 24 -42.51565 25 -41.063490000000009
		 26 -39.61072 27 -38.1574 28 -36.70402 29 -36.70402 30 -36.70402 31 -36.70402 32 -36.70402
		 33 -36.70402;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "10C76EF7-4F39-624D-84E6-E5AA2BF6C33B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -36.599540000000005 2 -38.19435 3 -41.67369
		 4 -42.81748 5 -44.105240000000009 6 -44.105240000000009 7 -44.105240000000009 8 -44.105240000000009
		 9 -44.105240000000009 10 -44.105240000000009 11 -44.105240000000009 12 -44.105240000000009
		 13 -44.105240000000009 14 -43.68233 15 -43.27457 16 -42.88157 17 -42.50297 18 -42.13843
		 19 -41.78763 20 -41.45024 21 -41.12597 22 -40.05765 23 -39.14509 24 -38.37769 25 -37.74643
		 26 -37.2437 27 -36.86314 28 -36.599540000000005 29 -36.599540000000005 30 -36.599540000000005
		 31 -36.599540000000005 32 -36.599540000000005 33 -36.599540000000005;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "D79B7273-4CEA-CC28-C57C-42BD8724334B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -65.49026 2 -49.98261 3 -36.20949 4 -33.25869
		 5 -30.41112 6 -30.41112 7 -30.41112 8 -30.41112 9 -30.41112 10 -30.41112 11 -30.41112
		 12 -30.41112 13 -30.41112 14 -31.299379999999996 15 -32.19773 16 -33.10627 17 -34.0251
		 18 -34.9543 19 -35.89394 20 -36.84411 21 -37.80486 22 -41.37104 23 -45.07746 24 -48.92239
		 25 -52.90018 26 -57.0001 27 -61.20502 28 -65.49026 29 -65.49026 30 -65.49026 31 -65.49026
		 32 -65.49026 33 -65.49026;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "BFAA8796-4865-305C-C46F-6C98BD38AB91";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -59.222570000000005 2 -54.35799 3 -48.14819
		 4 -46.50885 5 -44.79866 6 -44.79866 7 -44.79866 8 -44.79866 9 -44.79866 10 -44.79866
		 11 -44.79866 12 -44.79866 13 -44.79866 14 -45.34652 15 -45.88714 16 -46.42062 17 -46.94704
		 18 -47.46645 19 -47.97891 20 -48.48445000000001 21 -48.98311 22 -50.73037 23 -52.387270000000008
		 24 -53.95205 25 -55.42177 26 -56.79273 27 -58.0609 28 -59.222570000000005 29 -59.222570000000005
		 30 -59.222570000000005 31 -59.222570000000005 32 -59.222570000000005 33 -59.222570000000005;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "7835DE4A-4A32-4AD4-6ECF-C88FED388BB3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 97.06287 2 84.46608 3 72.39155 4 69.60073
		 5 66.80606 6 66.80606 7 66.80606 8 66.80606 9 66.80606 10 66.80606 11 66.80606 12 66.80606
		 13 66.80606 14 67.68971 15 68.57217 16 69.45384 17 70.33507 18 71.21622 19 72.09763
		 20 72.97963 21 73.86253 22 77.06973 23 80.30463 24 83.57643 25 86.89053 26 90.24758
		 27 93.6424 28 97.06287 29 97.06287 30 97.06287 31 97.06287 32 97.06287 33 97.06287;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "CB48D835-49D5-4F96-CC4E-7BB2E7525D14";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "BED5DEA8-4792-1E27-25B9-2B942B62BC7D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "45A50197-44FF-5BA2-A50C-99BC10763701";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 33 -44;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "6FFA77E6-4EDB-35FA-B2FD-C390C857A07F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "35CE2E0C-4F2E-2A2F-9C0F-8080A905316C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "9BB2F99B-4F74-798E-E499-B5A0BC910906";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "38D64754-4FE6-CED8-A5A4-2B8CA64EEBCD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "822873A9-4974-7510-19B6-BBBD3B7338AB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "AE229F44-4E00-0F92-5395-20AD9B72ABA5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "CAAA21BC-440C-263D-F4BC-5B87A55B1C48";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "F236E110-4C28-89E1-7379-AC9D58A6F853";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "F13BC38E-43CE-A012-ADF5-358F3AFC28B2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 33 -44;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "CA1F545A-4806-BB4C-ABEE-C6BA743F6609";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "67116E5E-4DA4-155C-7E20-3F9979010AEB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "D11F4713-49C2-32EA-8C00-A489AB0CDA51";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "08260261-46B0-23DE-D804-7A9B50255A2C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "BCE1C09D-4087-C1B1-7D56-36938B059C47";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "9EB7AF83-4CE7-484E-7884-E69331D7E84D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "1BDD1C49-4AF5-AF64-B9AA-03967BBBCBE4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "589E5055-4338-8EBF-CDAE-F6922A770AEF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "933C036D-42DE-C286-B57D-2881775BA9E3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 33 -44;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "3A497DC8-49CB-6D27-BB86-E2BF05D69FED";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "BE7BF9E7-43F4-B318-16DD-C78789ECD009";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "E906EBFF-475D-1C99-CEA7-6A8832729A9C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "F31C55B7-4B98-3A2C-5789-2BBFC665919E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "88766BD0-4E2F-DA31-FDEE-0685A2E17EE0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "3AED25A7-409C-8096-8C34-3D9C09C4B006";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "6229D53A-4B41-8466-4A5D-27A26753ED62";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "4DCE5E5F-4EE9-0A3F-1108-FD9FA4225710";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "16F5677D-47EC-D0F2-A86E-F9A8BF021ED9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 33 -44;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "AADB6586-49CA-F0A2-EEC3-34A0B41D8C7E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "8555651F-4EE5-694A-CA95-9BADBC9CBE2B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "3785159A-4DAF-6200-5B85-28A1A4D8F397";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "DF661DFA-4146-68DA-65EC-66ABAAFBD3C4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "21F61901-4A82-FA00-EC73-5CB419EC058A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "8471025C-48E0-FAE7-5C01-4593E71FEBE1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Fold_L_rotateX";
	rename -uid "1E8CDF72-4FFF-3258-06A9-F4976703CBFD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 0 2 -3.24 3 -6.48 4 -7.2399999999999993
		 5 -8 6 -8 7 -8 8 -8 9 -8 10 -8 11 -8 12 -8 13 -8 14 -7.7599999999999989 15 -7.52
		 16 -7.28 17 -7.04 18 -6.8 19 -6.56 20 -6.32 21 -6.08 22 -5.21143 23 -4.34286 24 -3.47429
		 25 -2.60571 26 -1.73714 27 -0.86857 28 0 29 0 30 0 31 0 32 0 33 0;
createNode animCurveTA -n "CTRL_Fold_L_rotateY";
	rename -uid "426EA3D0-478C-8403-FA33-178C8DDE1677";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Fold_L_rotateZ";
	rename -uid "80556FED-419B-71CD-43C4-B7A6B7976C9C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 8 2 13.67 3 19.34 4 20.67 5 22 6 22 7 22
		 8 22 9 22 10 22 11 22 12 22 13 22 14 21.58 15 21.16 16 20.74 17 20.32 18 19.9 19 19.48
		 20 19.06 21 18.64 22 17.12 23 15.6 24 14.08 25 12.56 26 11.04 27 9.52 28 8 29 8 30 8
		 31 8 32 8 33 8;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "4487A4A8-4DC3-3C7E-3B7B-E08CC470595E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -16.00691 2 -9.76671 3 -3.56367 4 -2.05479
		 5 -0.49694999999999995 6 -0.49694999999999995 7 -0.49694999999999995 8 -0.49694999999999995
		 9 -0.49694999999999995 10 -0.49694999999999995 11 -0.49694999999999995 12 -0.49694999999999995
		 13 -0.49694999999999995 14 -0.99545 15 -1.48762 16 -1.9741900000000001 17 -2.45583
		 18 -2.93313 19 -3.4066 20 -3.87675 21 -4.34401 22 -6.01676 23 -7.6720800000000011
		 24 -9.32158 25 -10.97402 26 -12.636000000000001 27 -14.31244 28 -16.00691 29 -16.00691
		 30 -16.00691 31 -16.00691 32 -16.00691 33 -16.00691;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "522A825A-41BC-3D18-9C43-68A5CF18B81F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 21.49239 2 17.65826 3 13.19769 4 12.06066
		 5 10.88672 6 10.88672 7 10.88672 8 10.88672 9 10.88672 10 10.88672 11 10.88672 12 10.88672
		 13 10.88672 14 11.26158 15 11.63257 16 11.99981 17 12.36337 18 12.72331 19 13.07968
		 20 13.43254 21 13.78193 22 15.017719999999999 23 16.20917 24 17.35641 25 18.45911
		 26 19.5166 27 20.52802 28 21.49239 29 21.49239 30 21.49239 31 21.49239 32 21.49239
		 33 21.49239;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "2306464A-4232-69B9-94BF-B5A95AB079FF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -16.41101 2 -10.06666 3 -3.8935700000000004
		 4 -2.45339 5 -1.00752 6 -1.00752 7 -1.00752 8 -1.00752 9 -1.00752 10 -1.00752 11 -1.00752
		 12 -1.00752 13 -1.00752 14 -1.46511 15 -1.9216899999999997 16 -2.37749 17 -2.8327
		 18 -3.28751 19 -3.7420799999999996 20 -4.19655 21 -4.65106 22 -6.29807 23 -7.9518200000000006
		 24 -9.61575 25 -11.29232 26 -12.98318 27 -14.68929 28 -16.41101 29 -16.41101 30 -16.41101
		 31 -16.41101 32 -16.41101 33 -16.41101;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "3793EF0C-4387-B4BD-DA3B-809552B4A117";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 58.150250000000007 2 51.86715 3 43.53422
		 4 41.16233 5 38.573130000000006 6 38.573130000000006 7 38.573130000000006 8 38.573130000000006
		 9 38.573130000000006 10 38.573130000000006 11 38.573130000000006 12 38.573130000000006
		 13 38.573130000000006 14 39.41687 15 40.23592 16 41.03183 17 41.80596 18 42.55954
		 19 43.29366 20 44.00933 21 44.70745 22 47.099420000000009 23 49.30337 24 51.342810000000007
		 25 53.23539 26 54.99446 27 56.63018 28 58.150250000000007 29 58.150250000000007 30 58.150250000000007
		 31 58.150250000000007 32 58.150250000000007 33 58.150250000000007;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "C4742667-45E2-2D1B-95A8-8B89ECE11B88";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -8.93705 2 -7.57899 3 -5.57737 4 -5.02252
		 5 -4.4376800000000012 6 -4.4376800000000012 7 -4.4376800000000012 8 -4.4376800000000012
		 9 -4.4376800000000012 10 -4.4376800000000012 11 -4.4376800000000012 12 -4.4376800000000012
		 13 -4.4376800000000012 14 -4.62553 15 -4.81048 16 -4.99248 17 -5.17149 18 -5.34749
		 19 -5.52041 20 -5.69024 21 -5.85693 22 -6.43339 23 -6.96661 24 -7.4550800000000006
		 25 -7.89743 26 -8.29249 27 -8.63928 28 -8.93705 29 -8.93705 30 -8.93705 31 -8.93705
		 32 -8.93705 33 -8.93705;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "12FDB02C-446D-235E-B903-2491B249A2CC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 15.26152 2 14.74005 3 13.12364 4 12.53738
		 5 11.8515 6 11.8515 7 11.8515 8 11.8515 9 11.8515 10 11.8515 11 11.8515 12 11.8515
		 13 11.8515 14 12.079760000000002 15 12.29705 16 12.50389 17 12.70076 18 12.88808
		 19 13.06623 20 13.23556 21 13.39639 22 13.91182 23 14.331330000000001 24 14.664129999999998
		 25 14.917690000000002 26 15.098259999999998 27 15.21126 28 15.26152 29 15.26152 30 15.26152
		 31 15.26152 32 15.26152 33 15.26152;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "641EBD26-43C0-E4AF-552B-F884666EA8EC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -51.85255 2 -54.43057000000001 3 -58.201460000000004
		 4 -59.24664 5 -60.338319999999996 6 -60.338319999999996 7 -60.338319999999996 8 -60.338319999999996
		 9 -60.338319999999996 10 -60.338319999999996 11 -60.338319999999996 12 -60.338319999999996
		 13 -60.338319999999996 14 -59.989429999999992 15 -59.644160000000007 16 -59.30305
		 17 -58.96657 18 -58.635090000000005 19 -58.308940000000007 20 -57.98838 21 -57.673640000000006
		 22 -56.58565 23 -55.58141 24 -54.663350000000008 25 -53.83205 26 -53.08711 27 -52.42764
		 28 -51.85255 29 -51.85255 30 -51.85255 31 -51.85255 32 -51.85255 33 -51.85255;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "C97DB46B-4FDB-6518-27D9-6BA70F687C31";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -17.14332 2 -28.4426 3 -39.39801 4 -41.95226
		 5 -44.5213 6 -44.5213 7 -44.5213 8 -44.5213 9 -44.5213 10 -44.5213 11 -44.5213 12 -44.5213
		 13 -44.5213 14 -43.707440000000005 15 -42.89619 16 -42.08697 17 -41.27926 18 -40.47261
		 19 -39.6666 20 -38.86088 21 -38.05514 22 -35.13471 23 -32.20004 24 -29.24417 25 -26.26261
		 26 -23.25268 27 -20.21302 28 -17.14332 29 -17.14332 30 -17.14332 31 -17.14332 32 -17.14332
		 33 -17.14332;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "A65476E9-494F-C3CC-51B1-AEA62F580B86";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 18.63405 2 25.2333 3 32.97968 4 34.97614
		 5 37.03662 6 37.03662 7 37.03662 8 37.03662 9 37.03662 10 37.03662 11 37.03662 12 37.03662
		 13 37.03662 14 36.37944 15 35.72816 16 35.08304 17 34.44432 18 33.81215 19 33.18667
		 20 32.56797 21 31.956109999999995 22 29.799319999999998 23 27.73224 24 25.75269 25 23.8573
		 26 22.042050000000003 27 20.30252 28 18.63405 29 18.63405 30 18.63405 31 18.63405
		 32 18.63405 33 18.63405;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "6B551225-4FA1-389E-2AF0-B38A79B35349";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 67.07898 2 31.25229 3 15.320160000000001
		 4 12.38906 5 9.57302 6 9.57302 7 9.57302 8 9.57302 9 9.57302 10 9.57302 11 9.57302
		 12 9.57302 13 9.57302 14 10.45668 15 11.34387 16 12.23887 17 13.145200000000003 18 14.06583
		 19 15.00343 20 15.96047 21 16.93938 22 20.70401 23 24.92323 24 29.79155 25 35.62213
		 26 42.95808 27 52.80406 28 67.07898 29 67.07898 30 67.07898 31 67.07898 32 67.07898
		 33 67.07898;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "705AE56D-4716-39A4-412B-81945BE79179";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 68.96601 2 45.99291 3 19.21134 4 11.98687
		 5 4.04078 6 4.04078 7 4.04078 8 4.04078 9 4.04078 10 4.04078 11 4.04078 12 4.04078
		 13 4.04078 14 6.64424 15 9.15731 16 11.58891 17 13.94761 18 16.24141 19 18.47759
		 20 20.66273 21 22.80264 22 30.24352 23 37.33424 24 44.18059 25 50.83039 26 57.27394
		 27 63.41379 28 68.96601 29 68.96601 30 68.96601 31 68.96601 32 68.96601 33 68.96601;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "D0A31A0C-4E14-2975-471E-9DB2BE6CE575";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 85.01289 2 57.38141000000001 3 46.61884
		 4 44.49909 5 42.52699 6 42.52699 7 42.52699 8 42.52699 9 42.52699 10 42.52699 11 42.52699
		 12 42.52699 13 42.52699 14 43.123 15 43.74688 16 44.39037 17 45.04784 18 45.71567
		 19 46.39179 20 47.07538 21 47.76656 22 50.35214 23 53.16331 24 56.39845 25 60.38036000000001
		 26 65.6578 27 73.23321 28 85.01289 29 85.01289 30 85.01289 31 85.01289 32 85.01289
		 33 85.01289;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "BB2A9AE6-4EA8-1D55-D7DB-7AA5526E8AD7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -54.44633 2 -96.97462 3 -109.89611 4 -108.01487
		 5 -103.67882 6 -103.67882 7 -103.67882 8 -103.67882 9 -103.67882 10 -103.67882 11 -103.67882
		 12 -103.67882 13 -103.67882 14 -105.35021 15 -106.734 16 -107.85277 17 -108.72593
		 18 -109.37 19 -109.7989 20 -110.02419 21 -110.05532 22 -108.64571 23 -104.9587 24 -98.98743
		 25 -90.65629 26 -80.03374 27 -67.61638 28 -54.44633 29 -54.44633 30 -54.44633 31 -54.44633
		 32 -54.44633 33 -54.44633;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "E8CFF8D2-4ACF-09EF-2C1A-2E88F8A4785D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 54.5345 2 50.16313 3 33.16401 4 28.67151
		 5 24.1779 6 24.1779 7 24.1779 8 24.1779 9 24.1779 10 24.1779 11 24.1779 12 24.1779
		 13 24.1779 14 25.59201 15 27.01171 16 28.43431 17 29.8572 18 31.27781 19 32.69359
		 20 34.10199 21 35.50041 22 40.43473 23 45.05593 24 49.17163 25 52.51949 26 54.762090000000008
		 27 55.53113 28 54.5345 29 54.5345 30 54.5345 31 54.5345 32 54.5345 33 54.5345;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "E21617B4-4688-689F-7939-139790384E1A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -89.89169 2 -134.99416 3 -156.40075 4 -158.96826
		 5 -160.89281 6 -160.89281 7 -160.89281 8 -160.89281 9 -160.89281 10 -160.89281 11 -160.89281
		 12 -160.89281 13 -160.89281 14 -160.35038 15 -159.74824000000004 16 -159.0849 17 -158.35827
		 18 -157.56568 19 -156.70397 20 -155.76947 21 -154.75806 22 -150.37895 23 -144.66522
		 24 -137.30294 25 -127.99951 26 -116.66102000000001 27 -103.65171 28 -89.89169 29 -89.89169
		 30 -89.89169 31 -89.89169 32 -89.89169 33 -89.89169;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "801EBAB8-409A-E991-C67A-E7BB580ED3E5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "DA350308-4EC7-B580-285D-B994E4A9FE95";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "844E9E9A-47C3-5323-7050-FD95EC1D3865";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 33 44;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "D488072C-4F14-39FD-FBEE-60B3AFE6A535";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "F6308F79-4A2E-6D91-57FA-00BBA744CFD0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "45B412EB-4ED8-E696-944D-CDA346559246";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "6A73EBD6-4845-7849-2BB4-09B77FA34504";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "C7177488-4F41-925A-DF07-E788A9F8B357";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "FE5827C0-40A0-1858-F384-92B1E76C6A60";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "5293DA46-47DA-6936-C194-40B74709F7CD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "80D14764-41AE-A3D3-04C8-E7BEC8A3F6FE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "0AFEC389-420F-1984-ABC3-0B9BCE3EC2FF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 33 44;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "491B160F-40C3-4C5D-6F98-9A8AF12B2270";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "C9FA0900-43C3-2DD5-F84B-4CA56E216150";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "FAB78CC5-4737-D6B5-993C-FE8A84E9855A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "B568B33F-43B1-C7BB-5E0F-C69608467304";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "41DA4D61-4EE5-EAF3-2C5F-AB84BC0EA10E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "34CB5F69-47AE-7DAB-AB7F-439D6785635D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "2FA23A07-48B0-058F-892E-35A8ED169A2C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "10B18515-498F-0A95-BD9B-CF86465139EA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "B36E86A6-4524-A8F4-F5E4-779F90E4B83D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 33 44;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "EAF3C2DA-4D11-37EB-6A5C-EEB35AE0E4DB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "6A70B6FF-4D43-D6CE-EC01-B0AECB3B0B41";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "24C7C934-4D91-0504-9906-3FB864503B58";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "B2542F6A-44CC-9527-4720-B98633357E56";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "4FF0DCB0-4812-69CA-5723-D09FB751FC07";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "670E32F9-4D97-4A93-98CE-C4B28E0051D8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "6D576409-4F80-6C04-E4CD-C1933E83B056";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "B2A4FE81-4E99-5A5E-D558-4BBC22CDAC37";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "56EB0012-4338-733D-D471-1EAE5E7AF21A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 33 44;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "190D7513-4401-A7CB-46FC-DC8EB1DC1BD0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "2117E565-4475-C392-1DA0-898D7A3A8282";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "C91FE808-4605-B9C3-BBFB-ADB7254C713B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "599D3EDC-4087-A626-E4D1-8FA368933CA3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "0FEE158C-4B2A-15A2-DDFA-5F86894DB489";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "43728B11-41F0-EDEB-2541-D38D9A287D6E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Fold_R_rotateX";
	rename -uid "84EBFF03-409B-D2F3-1D7C-019D0B34568F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 0 2 -3.24 3 -6.48 4 -7.2399999999999993
		 5 -8 6 -8 7 -8 8 -8 9 -8 10 -8 11 -8 12 -8 13 -8 14 -7.7599999999999989 15 -7.52
		 16 -7.28 17 -7.04 18 -6.8 19 -6.56 20 -6.32 21 -6.08 22 -5.21143 23 -4.34286 24 -3.47429
		 25 -2.60571 26 -1.73714 27 -0.86857 28 0 29 0 30 0 31 0 32 0 33 0;
createNode animCurveTA -n "CTRL_Fold_R_rotateY";
	rename -uid "BFBCB192-4BE5-08E2-46DE-4781054DDC1A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Fold_R_rotateZ";
	rename -uid "6AB24941-42D0-5D23-C2E9-DF9A41B00A9F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -8 2 -13.67 3 -19.34 4 -20.67 5 -22 6 -22
		 7 -22 8 -22 9 -22 10 -22 11 -22 12 -22 13 -22 14 -21.58 15 -21.16 16 -20.74 17 -20.32
		 18 -19.9 19 -19.48 20 -19.06 21 -18.64 22 -17.12 23 -15.6 24 -14.08 25 -12.56 26 -11.04
		 27 -9.52 28 -8 29 -8 30 -8 31 -8 32 -8 33 -8;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "EF5AF496-4253-2296-53C3-839AE601B620";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "DF531C50-42A0-FFC6-F8F9-62A75981F564";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 33 -ast 1 -aet 33 ";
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
connectAttr "CTRL_Fold_R_rotateX.o" "FRN.phl[55]";
connectAttr "CTRL_Fold_R_rotateY.o" "FRN.phl[56]";
connectAttr "CTRL_Fold_R_rotateZ.o" "FRN.phl[57]";
connectAttr "CTRL_Shoulder_R_rotateX.o" "FRN.phl[58]";
connectAttr "CTRL_Shoulder_R_rotateY.o" "FRN.phl[59]";
connectAttr "CTRL_Shoulder_R_rotateZ.o" "FRN.phl[60]";
connectAttr "CTRL_Elbow_R_rotateX.o" "FRN.phl[61]";
connectAttr "CTRL_Elbow_R_rotateY.o" "FRN.phl[62]";
connectAttr "CTRL_Elbow_R_rotateZ.o" "FRN.phl[63]";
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
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"FRN\" \"\" \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/FeiZhe.ma\" 3753886271 \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/FeiZhe.ma\" \"FileRef\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of FeiZhe.ma

//Maya ASCII 2025 scene
//Name: FeiZhe.ma
//Last modified: Tue, Dec 29, 2026 07:17:12 PM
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
fileInfo "UUID" "DDEA3B69-4530-3C6B-84AD-B2A66CF23126";
createNode transform -s -n "persp";
	rename -uid "DCB0CB9B-4FCA-DD12-9499-6CAE18DEB94D";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "1B75CE6B-4651-4511-D615-02AE7FA2F8C8";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "97B68FAF-4C8E-E115-F7F2-98910450CB69";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "F93EAB3A-4626-9D95-9331-F88C318823E8";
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
	rename -uid "F775642E-4650-336B-6317-A0B8B4CCB509";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "842D2457-45F1-2663-FFEE-6EACA6480447";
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
	rename -uid "D2647C20-470B-B05F-30EB-B1BF285F35DB";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "BD014937-4229-5603-1920-43906C5B5F2F";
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
	rename -uid "4D3131E1-431B-FFAC-693F-6A9877E62AED";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "08ACB389-49D2-7277-EBBC-1CBF09A15119";
createNode displayLayer -n "defaultLayer";
	rename -uid "F265094A-4D06-573D-698D-E1A223D6D0F8";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "7AA47B63-4F0C-54B3-0F35-4FACC6DB48E5";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "AA98AB22-45ED-977D-32EA-928C07DE7271";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "3A43B03A-45ED-4D18-FD8A-459026B6586B";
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
	rename -uid "2175C166-47B8-5DB1-480A-E1AB25C53563";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "1E713B70-444C-03EF-E66E-B9B757A0C7EF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -23 2 -18.079250000000002 3 -13.1585 4 -12.00425
		 5 -10.85 6 -10.85 7 -10.85 8 -10.85 9 -10.85 10 -10.85 11 -10.85 12 -10.85 13 -10.85
		 14 -11.2145 15 -11.579 16 -11.9435 17 -12.308 18 -12.6725 19 -13.037 20 -13.4015
		 21 -13.766 22 -15.08514 23 -16.40429 24 -17.72343 25 -19.04257 26 -20.36171 27 -21.68086
		 28 -23 29 -23 30 -23 31 -23 32 -23 33 -23;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "252AECEC-4111-8206-72CC-8BA426FB1963";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "CFA7D18D-450E-E078-EC0F-CEAE73CAAB81";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 8 2 1.52 3 -4.96 4 -6.48 5 -8 6 -8 7 -8
		 8 -8 9 -8 10 -8 11 -8 12 -8 13 -8 14 -7.52 15 -7.04 16 -6.56 17 -6.08 18 -5.6 19 -5.12
		 20 -4.64 21 -4.16 22 -2.42286 23 -0.68571 24 1.05143 25 2.78857 26 4.52571 27 6.26286
		 28 8 29 8 30 8 31 8 32 8 33 8;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "25879A8D-47BC-DFFF-C846-4E8041825BBF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -4 2 2.01425 3 8.0285 4 9.43925 5 10.85
		 6 10.85 7 10.85 8 10.85 9 10.85 10 10.85 11 10.85 12 10.85 13 10.85 14 10.4045 15 9.959
		 16 9.5135 17 9.068 18 8.6225 19 8.177 20 7.7315000000000005 21 7.2859999999999987
		 22 5.67371 23 4.06143 24 2.44914 25 0.83686 26 -0.77543000000000006 27 -2.38771 28 -4
		 29 -4 30 -4 31 -4 32 -4 33 -4;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "FACF1CD8-40E9-C40A-D015-6AA88C6E5522";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "ECB88024-4D27-1558-3A04-2DA4673782A2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -8.96357 2 -1.59266 3 5.00554 4 6.50968
		 5 8.01264 6 8.01264 7 8.01264 8 8.01264 9 8.01264 10 8.01264 11 8.01264 12 8.01264
		 13 8.01264 14 7.53773 15 7.06317 16 6.58875 17 6.11426 18 5.63946 19 5.16414 20 4.68806
		 21 4.211 22 2.47263 23 0.70702 24 -1.09761 25 -2.95363 26 -4.87406 27 -6.87258 28 -8.96357
		 29 -8.96357 30 -8.96357 31 -8.96357 32 -8.96357 33 -8.96357;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "DAE6ACEF-4F93-1C55-96EC-6D81774D81A6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 26.71625 2 17.37089 3 7.7251800000000008
		 4 5.46197 5 3.20844 6 3.20844 7 3.20844 8 3.20844 9 3.20844 10 3.20844 11 3.20844
		 12 3.20844 13 3.20844 14 3.91875 15 4.63035 16 5.34308 17 6.05681 18 6.77137 19 7.4866399999999995
		 20 8.20244 21 8.91865 22 11.51162 23 14.10068 24 16.67848 25 19.23732 26 21.7691
		 27 24.26518 28 26.71625 29 26.71625 30 26.71625 31 26.71625 32 26.71625 33 26.71625;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "923682EB-4AF2-EC76-E1F8-C6A9D7A4E93F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -4.05618 2 -0.47561 3 0.67454 4 0.62228
		 5 0.45139 6 0.45139 7 0.45139 8 0.45139 9 0.45139 10 0.45139 11 0.45139 12 0.45139
		 13 0.45139 14 0.51812000000000014 15 0.57307 16 0.61624 17 0.64758 18 0.66706 19 0.67466
		 20 0.67032000000000014 21 0.65399 22 0.49375 23 0.17226 24 -0.31505 25 -0.97394000000000014
		 26 -1.8113999999999997 27 -2.83566 28 -4.05618 29 -4.05618 30 -4.05618 31 -4.05618
		 32 -4.05618 33 -4.05618;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "976506A8-451E-FB27-1E0D-DAAB06835025";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 0 2 -5.265 3 -10.53 4 -11.765 5 -13 6 -13
		 7 -13 8 -13 9 -13 10 -13 11 -13 12 -13 13 -13 14 -12.61 15 -12.22 16 -11.83 17 -11.44
		 18 -11.05 19 -10.66 20 -10.27 21 -9.88 22 -8.46857 23 -7.05714 24 -5.64571 25 -4.23429
		 26 -2.82286 27 -1.41143 28 0 29 0 30 0 31 0 32 0 33 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "051162FF-4401-C6C8-EBA2-2B825F458056";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -15.73333 2 -13.34383 3 -10.95433 4 -10.39383
		 5 -9.83333 6 -9.83333 7 -9.83333 8 -9.83333 9 -9.83333 10 -9.83333 11 -9.83333 12 -9.83333
		 13 -9.83333 14 -10.01033 15 -10.18733 16 -10.36433 17 -10.54133 18 -10.71833 19 -10.89533
		 20 -11.07233 21 -11.24933 22 -11.8899 23 -12.53048 24 -13.17105 25 -13.81162 26 -14.45219
		 27 -15.09276 28 -15.73333 29 -15.73333 30 -15.73333 31 -15.73333 32 -15.73333 33 -15.73333;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "EC634D48-4BB7-EB7D-11A7-9A876DB60246";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "4D5E2ED6-459C-4E57-C5DA-48A6F43CEF05";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -41.66461 2 -61.329110000000007 3 -85.07512
		 4 -72.90463 5 -93.18236 6 -65.69643 7 -75.2843 8 -65.35732 9 -92.75436 10 -64.8179
		 11 -78.39166 12 -65.06437 13 -93.18236 14 -72.63267 15 -67.35134 16 -77.4131 17 -86.59594
		 18 -86.12355 19 -84.73591 20 -83.14243 21 -81.403120000000015 22 -75.13952 23 -68.6808
		 24 -62.43502 25 -56.57153 26 -51.15151 27 -46.1864 28 -41.66461 29 -41.66461 30 -41.66461
		 31 -41.66461 32 -41.66461 33 -41.66461;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "51DD84DF-4560-0BA7-1FD4-9EBE0FB8D58E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 27.960420000000003 2 28.40822 3 33.12859
		 4 42.40704 5 14.71822 6 37.02974 7 43.69465 8 37.3584 9 14.72991 10 37.99829 11 43.44812
		 12 37.68103 13 14.71822 14 33.08012 15 40.31167 16 42.81968 17 39.12575 18 33.53304
		 19 32.62476 20 31.84975 21 31.19047 22 29.75756 23 28.90605 24 28.3808 25 28.06114
		 26 27.89553 27 27.864260000000005 28 27.960420000000003 29 27.960420000000003 30 27.960420000000003
		 31 27.960420000000003 32 27.960420000000003 33 27.960420000000003;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "59BA2B4E-46D5-0AB7-0011-DFB986E9A2E6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 16.34529 2 20.63156 3 25.188990000000004
		 4 47.09658 5 4.07394 6 45.6726 7 48.43247 8 46.51116 9 4.11696 10 48.05881 11 45.68839
		 12 47.30695 13 4.07394 14 33.84339 15 48.81671 16 44.35351 17 33.0714 18 25.78867
		 19 24.81499 20 24.04328 21 23.42975 22 22.16193 23 21.412290000000002 24 20.7693
		 25 20.0229 26 19.06699 27 17.84952 28 16.34529 29 16.34529 30 16.34529 31 16.34529
		 32 16.34529 33 16.34529;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "CB07732F-4D0C-32FA-9CA7-FF94F1C18D73";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 61.5913 2 82.15884 3 85.22897 4 12.65779
		 5 0.56656 6 -14.809030000000002 7 16.84705 8 -14.37375 9 0.62014 10 -13.33296 11 23.10689
		 12 -13.88108 13 0.56656 14 -12.95376 15 -2.25146 16 22.84792 17 56.57045 18 84.41653
		 19 87.17919000000002 20 89.03978 21 90.20129 22 90.24406 23 87.53378 24 83.41062
		 25 78.49855 26 73.1212 27 67.45496 28 61.5913 29 61.5913 30 61.5913 31 61.5913 32 61.5913
		 33 61.5913;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "BB439D3D-4FB9-4033-F152-DE8FA0A2D3B4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 10.88266 2 18.39254 3 34.54966 4 12.79349
		 5 0.0574 6 -7.5536100000000008 7 19.7825 8 -7.4973399999999994 9 0.05879 10 -7.22971
		 11 25.650110000000005 12 -7.3900500000000005 13 0.0574 14 -4.47557 15 0.17047 16 21.95359
		 17 37.68148 18 36.54387 19 34.45491 20 32.45655 21 30.59919 22 25.44983 23 21.73551
		 24 18.91645 25 16.60699 26 14.574150000000001 27 12.68809 28 10.88266 29 10.88266
		 30 10.88266 31 10.88266 32 10.88266 33 10.88266;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "E34B8243-4180-90F6-B12C-339DD517F00B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -17.27636 2 -20.12852 3 -35.8357 4 -80.28339
		 5 -2.15265 6 -62.81612 7 -91.33135 8 -64.28916 9 -2.16615 10 -67.19982 11 -90.11509
		 12 -65.75081 13 -2.15265 14 -46.129740000000005 15 -74.0839 16 -81.57067 17 -62.10278
		 18 -38.39812 19 -34.61302 20 -31.61468 21 -29.225790000000003 22 -24.26825 23 -21.69496
		 24 -20.26057 25 -19.3661 26 -18.68678 27 -18.03055 28 -17.27636 29 -17.27636 30 -17.27636
		 31 -17.27636 32 -17.27636 33 -17.27636;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "7D308CAB-40EA-BF42-378C-7DB4307621B6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -14.16775 2 -10.23036 3 9.75456 4 93.89023
		 5 148.38553 6 131.50725 7 73.48369 8 130.36736 9 146.81186 10 127.92985 11 63.92968
		 12 129.17508 13 148.38553 14 140.16921 15 115.82715 16 76.57521 17 39.23708 18 9.37792
		 19 6.14175 20 3.25424 21 0.66377 22 -4.89183 23 -8.7247 24 -11.32691 25 -12.99874
		 26 -13.94226 27 -14.29905 28 -14.16775 29 -14.16775 30 -14.16775 31 -14.16775 32 -14.16775
		 33 -14.16775;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "367270D9-4583-508F-A64D-2D8A8780AAD5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 1.02712 2 1.8195 3 12.99185 4 33.99739
		 5 4.1359 6 31.29967 7 36.25687 8 31.73492 9 4.14846 10 32.56376 11 35.09857 12 32.15622
		 13 4.1359 14 25.4517 15 33.94527 16 32.91639 17 23.97197 18 14.520269999999998 19 12.50147
		 20 10.73986 21 9.20854 22 5.48626 23 3.23558 24 1.9311 25 1.23989 26 0.94763000000000008
		 27 0.91066 28 1.02712 29 1.02712 30 1.02712 31 1.02712 32 1.02712 33 1.02712;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "2ADE8CD6-42C9-DEAB-BE5C-B49CBB8F2250";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 5.03325 2 5.86694 3 12.10991 4 31.04134
		 5 -1.50172 6 35.47098 7 34.85155 8 36.14408 9 -1.53264 10 37.36157 11 32.36437 12 36.77464
		 13 -1.50172 14 24.55189 15 34.97049 16 28.36822 17 18.80403 18 13.26431 19 12.06662
		 20 11.0636 21 10.21748 22 8.11864 23 6.82931 24 6.01448 25 5.50039 26 5.1946900000000005
		 27 5.04795 28 5.03325 29 5.03325 30 5.03325 31 5.03325 32 5.03325 33 5.03325;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "DCBA999C-4CA7-5856-4428-92955575B418";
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
	rename -uid "6DBBEBB8-4BDD-46AE-1AAE-CAB16B521C79";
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
	rename -uid "F2B552C6-4F00-C6C3-49EE-52B46FDBF3F8";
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
	rename -uid "6E4EB7CE-49AD-3206-F36B-B68F0808E048";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -65.49026 2 -49.98261 3 -36.20949 4 -33.25869
		 5 -30.41112 6 -30.41112 7 -30.41112 8 -30.41112 9 -30.41112 10 -30.41112 11 -30.41112
		 12 -30.41112 13 -30.41112 14 -31.299379999999996 15 -32.19773 16 -33.10627 17 -34.0251
		 18 -34.9543 19 -35.89394 20 -36.84411 21 -37.80486 22 -41.37104 23 -45.07746 24 -48.92239
		 25 -52.90018 26 -57.0001 27 -61.20502 28 -65.49026 29 -65.49026 30 -65.49026 31 -65.49026
		 32 -65.49026 33 -65.49026;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "6A37B8C2-43D0-1C18-9E02-1EBBF0A81EE7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -59.222570000000005 2 -54.35799 3 -48.14819
		 4 -46.50885 5 -44.79866 6 -44.79866 7 -44.79866 8 -44.79866 9 -44.79866 10 -44.79866
		 11 -44.79866 12 -44.79866 13 -44.79866 14 -45.34652 15 -45.88714 16 -46.42062 17 -46.94704
		 18 -47.46645 19 -47.97891 20 -48.48445000000001 21 -48.98311 22 -50.73037 23 -52.387270000000008
		 24 -53.95205 25 -55.42177 26 -56.79273 27 -58.0609 28 -59.222570000000005 29 -59.222570000000005
		 30 -59.222570000000005 31 -59.222570000000005 32 -59.222570000000005 33 -59.222570000000005;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "D483359D-47EE-1CC0-753D-B09BF03185D9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 97.06287 2 84.46608 3 72.39155 4 69.60073
		 5 66.80606 6 66.80606 7 66.80606 8 66.80606 9 66.80606 10 66.80606 11 66.80606 12 66.80606
		 13 66.80606 14 67.68971 15 68.57217 16 69.45384 17 70.33507 18 71.21622 19 72.09763
		 20 72.97963 21 73.86253 22 77.06973 23 80.30463 24 83.57643 25 86.89053 26 90.24758
		 27 93.6424 28 97.06287 29 97.06287 30 97.06287 31 97.06287 32 97.06287 33 97.06287;
createNode animCurveTA -n "CTRL_Index1_L_rotateX";
	rename -uid "B82A96A4-4CC0-0EA4-3D1C-34B01A53BF70";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "51264E61-4023-48C5-6AD3-A08D4841253F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "DF3A2D88-4D83-B3A2-209F-01BC82EE7A49";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 33 -44;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "14A3A805-47E2-ACFF-B3CF-A78E9A413399";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "738AF733-42F8-7718-659D-23941622D7B6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "D256AD58-4FE0-5185-60E9-5C9A3B75ED26";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "07D55689-4C50-304F-E8AE-808402131928";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "305B19F7-4A2B-E0D6-6191-C6ADC262BE6A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "8ACC7864-4859-A590-B9DE-E7A7BFF0DA64";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "0F85E8F1-44BF-7E1A-AD12-6C81C5FBDC06";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "387F0B17-4AF9-F6B6-7517-EF8FFDD8F3F9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "847F7850-49CA-2FBC-6693-95A2F980F90D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 33 -44;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "1E7CB27E-4FBB-B880-A103-1181A35FFF08";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "5337D845-4E88-C481-23EE-BAA587991067";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "CBAA72B7-440D-7CB7-D2DF-F18088DB5468";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "83101B47-40A9-7C31-05EE-C6A8A37A7771";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "B1D70F2D-4AC0-D7CA-B41B-6BBBF6CD3D08";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "23456795-4153-09D5-B5CE-77AEED35214A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "7BBE439D-4503-617A-D0DC-3D9BD11F9767";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "33D28E3C-41CD-28BE-5ED2-E78D798CA025";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "2FB4325A-4BB3-F812-E4A0-26A73BB9A09E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 33 -44;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "CA13B0F6-4A07-FEA7-3A12-12A9865CDBF2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "67CE7E29-4C08-50D4-D37E-1589324A42B5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "8BA9BC71-4439-7188-B5D6-32BA6081E156";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "89F6828B-47F9-DCE6-DDE5-E59F418D46FC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "6505E888-4F61-FDAF-736B-AFB6920781A8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "9B00E7F1-4E9C-B835-E834-8DA2611C7FAE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "753C7081-4BFB-E042-83F8-949E7B67CD1C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "BA3FC8FA-41DA-BA18-FDDF-16ADF7E7BD4C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "C818CDEC-4FFC-B024-EE28-C08FB1195813";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -44 33 -44;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "841566FD-4009-4E6F-B797-21B1965AC3DE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "B5B1C977-4D52-2064-CC78-F3A46AFCC892";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "B6F0E138-4759-3689-4216-25BB5228FC19";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "43A08597-4D07-06A9-D81C-9BA2B7EDA7B9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "61F5F436-4D8B-72F8-7C38-A3BD0F739294";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "4511C2EC-4659-5734-D4F2-B8AE475D7D34";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -59.999999999999993 33 -59.999999999999993;
createNode animCurveTA -n "CTRL_Fold_L_rotateX";
	rename -uid "A2525B9C-4293-886A-D261-EBA24EC8A513";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 0 2 -3.24 3 -6.48 4 -7.2399999999999993
		 5 -8 6 -8 7 -8 8 -8 9 -8 10 -8 11 -8 12 -8 13 -8 14 -7.7599999999999989 15 -7.52
		 16 -7.28 17 -7.04 18 -6.8 19 -6.56 20 -6.32 21 -6.08 22 -5.21143 23 -4.34286 24 -3.47429
		 25 -2.60571 26 -1.73714 27 -0.86857 28 0 29 0 30 0 31 0 32 0 33 0;
createNode animCurveTA -n "CTRL_Fold_L_rotateY";
	rename -uid "1619C79E-4E6F-B39A-76C5-37A3EABED307";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Fold_L_rotateZ";
	rename -uid "7D15B857-4E8B-9D0A-FE92-E4B7587B5F32";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 8 2 13.67 3 19.34 4 20.67 5 22 6 22 7 22
		 8 22 9 22 10 22 11 22 12 22 13 22 14 21.58 15 21.16 16 20.74 17 20.32 18 19.9 19 19.48
		 20 19.06 21 18.64 22 17.12 23 15.6 24 14.08 25 12.56 26 11.04 27 9.52 28 8 29 8 30 8
		 31 8 32 8 33 8;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "30565660-4636-C485-D133-A8B35F642004";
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
	rename -uid "E7181886-49CB-3ABC-A0ED-B5937DE7C8D6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 21.49239 2 17.65826 3 13.19769 4 12.06066
		 5 10.88672 6 10.88672 7 10.88672 8 10.88672 9 10.88672 10 10.88672 11 10.88672 12 10.88672
		 13 10.88672 14 11.26158 15 11.63257 16 11.99981 17 12.36337 18 12.72331 19 13.07968
		 20 13.43254 21 13.78193 22 15.017719999999999 23 16.20917 24 17.35641 25 18.45911
		 26 19.5166 27 20.52802 28 21.49239 29 21.49239 30 21.49239 31 21.49239 32 21.49239
		 33 21.49239;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "186D3EF0-4DB8-11B1-7FEA-AF9C8CCA91FF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -16.41101 2 -10.06666 3 -3.8935700000000004
		 4 -2.45339 5 -1.00752 6 -1.00752 7 -1.00752 8 -1.00752 9 -1.00752 10 -1.00752 11 -1.00752
		 12 -1.00752 13 -1.00752 14 -1.46511 15 -1.9216899999999997 16 -2.37749 17 -2.8327
		 18 -3.28751 19 -3.7420799999999996 20 -4.19655 21 -4.65106 22 -6.29807 23 -7.9518200000000006
		 24 -9.61575 25 -11.29232 26 -12.98318 27 -14.68929 28 -16.41101 29 -16.41101 30 -16.41101
		 31 -16.41101 32 -16.41101 33 -16.41101;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "900F2E49-402C-3BAA-3E9D-94A8B352924F";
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
	rename -uid "BD7B9C4A-4C48-A92F-9B2C-0BAA5F1F39D1";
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
	rename -uid "32B7C44E-428D-A867-198F-C2B141A58573";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 15.26152 2 14.74005 3 13.12364 4 12.53738
		 5 11.8515 6 11.8515 7 11.8515 8 11.8515 9 11.8515 10 11.8515 11 11.8515 12 11.8515
		 13 11.8515 14 12.079760000000002 15 12.29705 16 12.50389 17 12.70076 18 12.88808
		 19 13.06623 20 13.23556 21 13.39639 22 13.91182 23 14.331330000000001 24 14.664129999999998
		 25 14.917690000000002 26 15.098259999999998 27 15.21126 28 15.26152 29 15.26152 30 15.26152
		 31 15.26152 32 15.26152 33 15.26152;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "6EB83ED7-48E9-7BF2-BD8D-97960D3C2233";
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
	rename -uid "188A480A-47A2-627B-2859-03850DB38A51";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -17.14332 2 -28.4426 3 -39.39801 4 -41.95226
		 5 -44.5213 6 -44.5213 7 -44.5213 8 -44.5213 9 -44.5213 10 -44.5213 11 -44.5213 12 -44.5213
		 13 -44.5213 14 -43.707440000000005 15 -42.89619 16 -42.08697 17 -41.27926 18 -40.47261
		 19 -39.6666 20 -38.86088 21 -38.05514 22 -35.13471 23 -32.20004 24 -29.24417 25 -26.26261
		 26 -23.25268 27 -20.21302 28 -17.14332 29 -17.14332 30 -17.14332 31 -17.14332 32 -17.14332
		 33 -17.14332;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "D6B86E91-4702-6E03-4674-B6AEF2C0D8C7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 18.63405 2 25.2333 3 32.97968 4 34.97614
		 5 37.03662 6 37.03662 7 37.03662 8 37.03662 9 37.03662 10 37.03662 11 37.03662 12 37.03662
		 13 37.03662 14 36.37944 15 35.72816 16 35.08304 17 34.44432 18 33.81215 19 33.18667
		 20 32.56797 21 31.956109999999995 22 29.799319999999998 23 27.73224 24 25.75269 25 23.8573
		 26 22.042050000000003 27 20.30252 28 18.63405 29 18.63405 30 18.63405 31 18.63405
		 32 18.63405 33 18.63405;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "EE82AE77-473D-C589-C8D9-288B61FA7409";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 67.07898 2 31.25229 3 15.320160000000001
		 4 12.38906 5 9.57302 6 9.57302 7 9.57302 8 9.57302 9 9.57302 10 9.57302 11 9.57302
		 12 9.57302 13 9.57302 14 10.45668 15 11.34387 16 12.23887 17 13.145200000000003 18 14.06583
		 19 15.00343 20 15.96047 21 16.93938 22 20.70401 23 24.92323 24 29.79155 25 35.62213
		 26 42.95808 27 52.80406 28 67.07898 29 67.07898 30 67.07898 31 67.07898 32 67.07898
		 33 67.07898;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "D4B5D23E-4D5F-FA20-9822-CEAD2EC1BF79";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 68.96601 2 45.99291 3 19.21134 4 11.98687
		 5 4.04078 6 4.04078 7 4.04078 8 4.04078 9 4.04078 10 4.04078 11 4.04078 12 4.04078
		 13 4.04078 14 6.64424 15 9.15731 16 11.58891 17 13.94761 18 16.24141 19 18.47759
		 20 20.66273 21 22.80264 22 30.24352 23 37.33424 24 44.18059 25 50.83039 26 57.27394
		 27 63.41379 28 68.96601 29 68.96601 30 68.96601 31 68.96601 32 68.96601 33 68.96601;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "C791DC71-4300-A423-EF4D-E1ACF44123D1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 85.01289 2 57.38141000000001 3 46.61884
		 4 44.49909 5 42.52699 6 42.52699 7 42.52699 8 42.52699 9 42.52699 10 42.52699 11 42.52699
		 12 42.52699 13 42.52699 14 43.123 15 43.74688 16 44.39037 17 45.04784 18 45.71567
		 19 46.39179 20 47.07538 21 47.76656 22 50.35214 23 53.16331 24 56.39845 25 60.38036000000001
		 26 65.6578 27 73.23321 28 85.01289 29 85.01289 30 85.01289 31 85.01289 32 85.01289
		 33 85.01289;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "9EEF03D6-4F21-C603-6BA4-7781F8DA7EA6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -54.44633 2 -96.97462 3 -109.89611 4 -108.01487
		 5 -103.67882 6 -103.67882 7 -103.67882 8 -103.67882 9 -103.67882 10 -103.67882 11 -103.67882
		 12 -103.67882 13 -103.67882 14 -105.35021 15 -106.734 16 -107.85277 17 -108.72593
		 18 -109.37 19 -109.7989 20 -110.02419 21 -110.05532 22 -108.64571 23 -104.9587 24 -98.98743
		 25 -90.65629 26 -80.03374 27 -67.61638 28 -54.44633 29 -54.44633 30 -54.44633 31 -54.44633
		 32 -54.44633 33 -54.44633;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "C07E355B-431C-3BDE-8DD5-FCA3999EE807";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 54.5345 2 50.16313 3 33.16401 4 28.67151
		 5 24.1779 6 24.1779 7 24.1779 8 24.1779 9 24.1779 10 24.1779 11 24.1779 12 24.1779
		 13 24.1779 14 25.59201 15 27.01171 16 28.43431 17 29.8572 18 31.27781 19 32.69359
		 20 34.10199 21 35.50041 22 40.43473 23 45.05593 24 49.17163 25 52.51949 26 54.762090000000008
		 27 55.53113 28 54.5345 29 54.5345 30 54.5345 31 54.5345 32 54.5345 33 54.5345;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "EC7B51A1-443D-6CAB-1AFB-0C947FBA481F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -89.89169 2 -134.99416 3 -156.40075 4 -158.96826
		 5 -160.89281 6 -160.89281 7 -160.89281 8 -160.89281 9 -160.89281 10 -160.89281 11 -160.89281
		 12 -160.89281 13 -160.89281 14 -160.35038 15 -159.74824000000004 16 -159.0849 17 -158.35827
		 18 -157.56568 19 -156.70397 20 -155.76947 21 -154.75806 22 -150.37895 23 -144.66522
		 24 -137.30294 25 -127.99951 26 -116.66102000000001 27 -103.65171 28 -89.89169 29 -89.89169
		 30 -89.89169 31 -89.89169 32 -89.89169 33 -89.89169;
createNode animCurveTA -n "CTRL_Index1_R_rotateX";
	rename -uid "F11E7FD5-46C9-CB1E-0467-989313C59496";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "FCB959E4-44FB-096B-F857-B0BDD7F9FC14";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "7945D78F-4B7A-5F42-48FA-62B4D675226F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 33 44;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "51F0B1EE-4ACD-56E0-3422-E6BC4994033A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "8C04C26D-4944-B73A-8552-37AFBF339D2F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "3E7DD7F8-435D-C51B-A68C-F885452B76A4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "577E12ED-4F51-3E9F-3363-06B9FB822ABE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "B1C9CF4E-4AE8-9FC3-9BAA-6DB51655D9BE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "6532C3C2-4A3E-47DC-C712-B3BC69717B00";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "7BE97179-4A52-110F-C100-CA8DF871ABEA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "D18EA411-491D-4D09-7044-9AB552F8FA57";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "59ECC46D-43DF-8BF6-60E3-A3868FE3C63B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 33 44;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "90244765-4AE9-697A-90FA-31AB8283DCAF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "C5961013-4D4D-8029-51BB-1F8D89CF7D7C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "D6699C04-4064-510B-C2CA-D5B128783B94";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "AF304B73-4C66-D162-FC17-A09F85851C2B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "22B80593-4BA7-64B7-DDFA-B2A8A17325CC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "4C2859DE-4B78-2E5C-CEEA-6AAD85F59363";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "76B4AA75-453B-785D-6672-8D8A0A409538";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "026EDEA0-49AF-0AA1-19FF-7DB1F3858F19";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "598C6B2C-4881-4B4B-A850-DFB2AE793ADB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 33 44;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "28D160EC-4852-EE80-2BAA-DC8829799103";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "D6B0AA92-405A-4719-A000-0D84B6161FC7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "4B850E69-429D-A48F-F432-58A23988053B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "47A577FA-459A-F3DE-EE0E-9FA0437F3F53";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "C3FBF771-4419-DBB2-BCDA-3E8AA5C34242";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "FAEBF45F-478D-ADCC-7ED0-CCB7B7A0EFBF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "00789DD2-4AB4-04B7-35CB-16A05A3269CE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "FA2A39EE-4AB5-E590-A52A-69BD250AA45C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "6EB88A6B-48AA-A0E4-AB9A-5D98E45CD64C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 44 33 44;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "0C97F74B-42E2-ECA9-538F-CA8763422913";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "154AEA9C-46C2-81F3-21AA-798ECB526A92";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "0E78F4F7-46FB-4FB8-B5E4-A3B14F8506B9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "8F29F509-493F-A191-5D41-98B6801CADFE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "888253ED-4F3D-FADB-C12B-E3A28921A9D9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "83E5515E-4206-46C9-906D-CC97B70A6C9F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 59.999999999999993 33 59.999999999999993;
createNode animCurveTA -n "CTRL_Fold_R_rotateX";
	rename -uid "F4A17434-4991-C74E-DFF3-309CE59FD43A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 0 2 -3.24 3 -6.48 4 -7.2399999999999993
		 5 -8 6 -8 7 -8 8 -8 9 -8 10 -8 11 -8 12 -8 13 -8 14 -7.7599999999999989 15 -7.52
		 16 -7.28 17 -7.04 18 -6.8 19 -6.56 20 -6.32 21 -6.08 22 -5.21143 23 -4.34286 24 -3.47429
		 25 -2.60571 26 -1.73714 27 -0.86857 28 0 29 0 30 0 31 0 32 0 33 0;
createNode animCurveTA -n "CTRL_Fold_R_rotateY";
	rename -uid "D915AF95-4C89-3BD5-3E12-10BD305A6331";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 33 0;
createNode animCurveTA -n "CTRL_Fold_R_rotateZ";
	rename -uid "6DCE9E9D-4D35-9F21-62B8-9CB90B9F688B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 33 ".ktv[0:32]"  1 -8 2 -13.67 3 -19.34 4 -20.67 5 -22 6 -22
		 7 -22 8 -22 9 -22 10 -22 11 -22 12 -22 13 -22 14 -21.58 15 -21.16 16 -20.74 17 -20.32
		 18 -19.9 19 -19.48 20 -19.06 21 -18.64 22 -17.12 23 -15.6 24 -14.08 25 -12.56 26 -11.04
		 27 -9.52 28 -8 29 -8 30 -8 31 -8 32 -8 33 -8;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "2CDE6E6F-4602-A369-D2CB-8F92530232B4";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "BC42A4E2-4A3F-DE9C-629E-A9A1DE3A7BD8";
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

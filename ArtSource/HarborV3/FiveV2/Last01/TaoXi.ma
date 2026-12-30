//Maya ASCII 2025 scene
//Name: TaoXi.ma
//Last modified: Tue, Dec 29, 2026 07:41:59 PM
//Codeset: 936
file -rdi 1 -ns "F" -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/TaoXi.ma";
file -r -ns "F" -dr 1 -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/TaoXi.ma";
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "59A7FBAE-4AE0-E322-AADC-91AD310BB0F7";
createNode transform -s -n "persp";
	rename -uid "BA1B19E0-4840-B7F3-F9BA-1BA9C7E2DD21";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "FE435BE8-4D49-8ECE-F74E-689CFD1C6C85";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "A9CE8E23-40CD-8C1F-342A-4896F28FD814";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "309825D8-4410-7B3E-057A-32A27D125C36";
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
	rename -uid "1094DB0F-4ECC-C0D5-FDE8-A9BD16977163";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "867EE015-4F69-4A57-B50D-CC9C86A71445";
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
	rename -uid "5A2FB82E-4AC9-FB8E-E742-84A04A111CFA";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "61C7ACF8-4CD7-93B6-C2DD-EB83C87529D3";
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
	rename -uid "1DCC10E6-4629-E437-70A1-B9A12CA2420B";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "58513486-4DC9-7D22-874B-4691B6D697A6";
createNode displayLayer -n "defaultLayer";
	rename -uid "49BDCE0B-4D5C-EFDE-76F1-AE8D86111CED";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "554E9FFB-4BB3-2F5C-3798-868180C87F91";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "A01AEEB0-47C7-4348-2286-8C829719DB8E";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "2479EB7C-4262-6104-45BA-EB925DF6B864";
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
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_L|F:CTRL_Curl_L.rotateX" 
		"FRN.placeHolderList[103]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_L|F:CTRL_Curl_L.rotateY" 
		"FRN.placeHolderList[104]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_L|F:CTRL_Curl_L.rotateZ" 
		"FRN.placeHolderList[105]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_R|F:CTRL_Curl_R.rotateX" 
		"FRN.placeHolderList[106]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_R|F:CTRL_Curl_R.rotateY" 
		"FRN.placeHolderList[107]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_R|F:CTRL_Curl_R.rotateZ" 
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
	rename -uid "D87F8E22-4C89-EE31-88A4-92B4150B0C8D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "345F6D56-46B7-CC97-42B5-A299879D5182";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -20 2 -19.2916 3 -17.3688 4 -14.535200000000001
		 5 -11.0944 6 -7.35 7 -4.70592 8 -3.88896 9 -4.18704 10 -4.88808 11 -5.28 12 -4.17968
		 13 -0.45552 14 5.3000000000000007 15 11.05552 16 14.77968 17 15.88 18 14.77968 19 11.05552
		 20 5.3000000000000007 21 -0.45552 22 -4.17968 23 -5.28 24 -4.17968 25 -0.45552 26 5.3000000000000007
		 27 11.05552 28 14.77968 29 15.88 30 14.77968 31 11.05552 32 5.3000000000000007 33 -0.45552
		 34 -4.17968 35 -5.28 36 -4.17968 37 -0.45552 38 5.3000000000000007 39 11.05552 40 14.77968
		 41 15.88 42 14.77968 43 12.15584 44 9.02416 45 6.30581 46 4.9312 47 4.49093 48 3.8985399999999997
		 49 3.16785 50 2.31268 51 1.3468800000000003 52 0.28426 53 -0.86134 54 -2.07609 55 -3.34616
		 56 -4.65773 57 -5.99695 58 -7.35 59 -8.7030500000000011 60 -10.04227 61 -11.35384
		 62 -12.62391 63 -13.83866 64 -14.98426 65 -16.04688 66 -17.01268 67 -17.86785 68 -18.59854
		 69 -19.19093 70 -19.6312 71 -19.90549 72 -20 73 -20 74 -20 75 -20 76 -20 77 -20;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "AADCFD99-47A0-4BF4-7993-8FA2253DB076";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "D9660DC0-4186-25AB-DCC7-2997813C70CF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 7 2 7.168 3 7.6239999999999988 4 8.296
		 5 9.112 6 10 7 10.888 8 11.704 9 12.376 10 12.832 11 13 12 13 13 13 14 13 15 13 16 13
		 17 13 18 13 19 13 20 13 21 13 22 13 23 13 24 13 25 13 26 13 27 13 28 13 29 13 30 13
		 31 13 32 13 33 13 34 13 35 13 36 13 37 13 38 13 39 13 40 13 41 13 42 13.27697 43 13.99125
		 44 14.967929999999999 45 16.00966 46 16.92128 47 17.53116 48 17.66764 49 17.47567
		 50 17.21866 51 16.90261 52 16.53353 53 16.11744 54 15.66035 55 15.16828 56 14.64723
		 57 14.10323 58 13.54227 59 12.97039 60 12.393590000000001 61 11.81788 62 11.24927
		 63 10.69379 64 10.15743 65 9.64623 66 9.16618 67 8.72331 68 8.32362 69 7.97312 70 7.67784
		 71 7.4437900000000008 72 7.2769700000000013 73 7.15989 74 7.07289 75 7.01868 76 7
		 77 7;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "9A73C8A9-48D0-B659-0B32-EABC85D4429E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -6.0000000000000009 2 -5.1684 3 -2.9112
		 4 0.4152 5 4.4544 6 8.85 7 11.95392 8 12.91296 9 12.56304 10 11.74008 11 11.28 12 12.57168
		 13 16.94352 14 23.7 15 30.456480000000003 16 34.82832 17 36.12 18 34.82832 19 30.456480000000003
		 20 23.7 21 16.94352 22 12.57168 23 11.28 24 12.57168 25 16.94352 26 23.7 27 30.456480000000003
		 28 34.82832 29 36.12 30 34.82832 31 30.456480000000003 32 23.7 33 16.94352 34 12.57168
		 35 11.28 36 12.57168 37 16.94352 38 23.7 39 30.456480000000003 40 34.82832 41 36.12
		 42 34.82832 43 31.74816 44 28.07184 45 24.880740000000003 46 23.26706 47 22.75023
		 48 22.05481 49 21.19704 50 20.19315 51 19.05938 52 17.81195 53 16.46712 54 15.04111
		 55 13.55015 56 12.0105 57 10.43837 58 8.85 59 7.2616299999999994 60 5.6895 61 4.14985
		 62 2.65889 63 1.23288 64 -0.11194999999999998 65 -1.35937 66 -2.49315 67 -3.49704
		 68 -4.35481 69 -5.05023 70 -5.56706 71 -5.88906 72 -6.0000000000000009 73 -6.0000000000000009
		 74 -6.0000000000000009 75 -6.0000000000000009 76 -6.0000000000000009 77 -6.0000000000000009;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "B1DA0563-452B-4351-D97F-6C8F40FBE49E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "CDA04642-4315-C186-982D-4EA0BB33AC04";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -7.7790399999999993 2 -7.83698 3 -8.00164
		 4 -8.26859 5 -8.6429 6 -9.13097 7 -9.72161 8 -10.295820000000003 9 -10.76441 10 -11.08267
		 11 -11.20207 12 -11.2013 13 -11.29813 14 -11.76552 15 -12.68463 16 -13.58682 17 -13.91071
		 18 -13.58682 19 -12.68463 20 -11.76552 21 -11.29813 22 -11.2013 23 -11.20207 24 -11.2013
		 25 -11.29813 26 -11.76552 27 -12.68463 28 -13.58682 29 -13.91071 30 -13.58682 31 -12.68463
		 32 -11.76552 33 -11.29813 34 -11.2013 35 -11.20207 36 -11.2013 37 -11.29813 38 -11.76552
		 39 -12.68463 40 -13.58682 41 -13.91071 42 -13.82685 43 -13.73552 44 -13.82949 45 -14.1408
		 46 -14.608509999999999 47 -14.99311 48 -15.012620000000002 49 -14.783090000000001
		 50 -14.50423 51 -14.18727 52 -13.84262 53 -13.47957 54 -13.10611 55 -12.72885 56 -12.35306
		 57 -11.98276 58 -11.62082 59 -11.26919 60 -10.92903 61 -10.60097 62 -10.28531 63 -9.98218
		 64 -9.69185 65 -9.41481 66 -9.15199 67 -8.90492 68 -8.67573 69 -8.46725 70 -8.28293
		 71 -8.12673 72 -8.00298 73 -7.90833 74 -7.83798 75 -7.7941499999999992 76 -7.7790399999999993
		 77 -7.7790399999999993;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "A089CA98-4B36-114D-73BE-29802FB683D9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 25.79189 2 24.592070000000003 3 21.33863
		 4 16.55343 5 10.76001 6 4.48073 7 0.06536 8 -1.2913 9 -0.79438 10 0.36606000000000005
		 11 1.01334 12 -0.80459 13 -6.95671 14 -16.45436 15 -25.924440000000004 16 -32.02657
		 17 -33.82407 18 -32.02657 19 -25.924440000000004 20 -16.45436 21 -6.95671 22 -0.80459
		 23 1.01334 24 -0.80459 25 -6.95671 26 -16.45436 27 -25.924440000000004 28 -32.02657
		 29 -33.82407 30 -32.02657 31 -25.924440000000004 32 -16.45436 33 -6.95671 34 -0.80459
		 35 1.01334 36 -0.80459 37 -6.95671 38 -16.45436 39 -25.924440000000004 40 -32.02657
		 41 -33.82407 42 -31.986170000000005 43 -27.60521 44 -22.38363 45 -17.85903 46 -15.55176
		 47 -14.78998 48 -13.82461 49 -12.66101 50 -11.296990000000001 51 -9.75197 52 -8.04559
		 53 -6.19787 54 -4.22935 55 -2.1610700000000005 56 -0.01467 57 2.18767 58 4.42324
		 59 6.66888 60 8.901 61 11.09568 62 13.22873 63 15.275750000000002 64 17.21221 65 19.01348
		 66 20.65492 67 22.11191 68 23.3599 69 24.37446 70 25.13125 71 25.60614 72 25.77513
		 73 25.78229 74 25.78754 75 25.79078 76 25.79189 77 25.79189;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "C2BF61D2-4C01-B462-9BC7-ACB9B3E04D11";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -3.4016400000000004 2 -3.29961 3 -2.99747
		 4 -2.48396 5 -1.7466300000000001 6 -0.79171 7 -0.01257 8 0.26756000000000008 9 0.17432
		 10 -0.08338 11 -0.23397 12 0.18577 13 1.61424 14 3.90982 15 6.44361 16 8.3032 17 8.89901
		 18 8.3032 19 6.44361 20 3.90982 21 1.61424 22 0.18577 23 -0.23397 24 0.18577 25 1.61424
		 26 3.90982 27 6.44361 28 8.3032 29 8.89901 30 8.3032 31 6.44361 32 3.90982 33 1.61424
		 34 0.18577 35 -0.23397 36 0.18577 37 1.61424 38 3.90982 39 6.44361 40 8.3032 41 8.89901
		 42 8.47445 43 7.48633 44 6.32132 45 5.30449 46 4.85683 47 4.78428 48 4.4955 49 4.05565
		 50 3.54939 51 2.99367 52 2.40486 53 1.79828 54 1.1879 55 0.58615 56 0.00383 57 -0.54991
		 58 -1.06756 59 -1.54316 60 -1.9722399999999998 61 -2.35175 62 -2.67993 63 -2.95633
		 64 -3.18164 65 -3.35769 66 -3.48731 67 -3.57424 68 -3.62296 69 -3.63843 70 -3.6258100000000004
		 71 -3.5900000000000003 72 -3.53519 73 -3.47875 74 -3.43679 75 -3.41065 76 -3.4016400000000004
		 77 -3.4016400000000004;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "D7514CA8-404A-AE4F-7A31-A799BFD2165C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 -0.364 3 -1.352 4 -2.808 5 -4.576
		 6 -6.5 7 -8.424 8 -10.192 9 -11.648 10 -12.636 11 -13 12 -13 13 -13 14 -13 15 -13
		 16 -13 17 -13 18 -13 19 -13 20 -13 21 -13 22 -13 23 -13 24 -13 25 -13 26 -13 27 -13
		 28 -13 29 -13 30 -13 31 -13 32 -13 33 -13 34 -13 35 -13 36 -13 37 -13 38 -13 39 -13
		 40 -13 41 -13 42 -13 43 -13 44 -13 45 -12.95144 46 -12.8105 47 -12.58427 48 -12.27988
		 49 -11.90443 50 -11.46501 51 -10.96875 52 -10.42274 53 -9.83409 54 -9.20991 55 -8.55731
		 56 -7.88338 57 -7.19524 58 -6.5 59 -5.80476 60 -5.11662 61 -4.44269 62 -3.79009 63 -3.16591
		 64 -2.57726 65 -2.03125 66 -1.53499 67 -1.09557 68 -0.72012 69 -0.41573 70 -0.1895
		 71 -0.04856 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "A02B48BE-4675-05DE-BD9D-3FB1D16632D6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -14.93333 2 -18.32099 3 -24.61235 4 -28
		 5 -27.63413 6 -26.64107 7 -25.1776 8 -23.40053 9 -21.46667 10 -19.5328 11 -17.75573
		 12 -16.29227 13 -15.2992 14 -14.93333 15 -14.93333 16 -14.93333 17 -14.93333 18 -14.93333
		 19 -14.93333 20 -14.93333 21 -14.93333 22 -14.93333 23 -14.93333 24 -14.93333 25 -14.93333
		 26 -14.93333 27 -15.37448 28 -16.5375 29 -18.18177 30 -20.06667 31 -21.95156 32 -23.59583
		 33 -24.75885 34 -25.2 35 -24.63129 36 -23.16463 37 -21.15918 38 -18.97415 39 -16.96871
		 40 -15.50204 41 -14.93333 42 -14.93333 43 -14.93333 44 -14.93333 45 -14.93333 46 -14.93333
		 47 -14.93333 48 -14.93333 49 -14.93333 50 -14.93333 51 -14.93333 52 -14.93333 53 -14.93333
		 54 -14.93333 55 -14.93333 56 -14.93333 57 -14.93333 58 -14.93333 59 -14.93333 60 -14.93333
		 61 -14.93333 62 -14.93333 63 -14.93333 64 -14.93333 65 -14.93333 66 -14.93333 67 -14.93333
		 68 -14.93333 69 -14.93333 70 -14.93333 71 -14.93333 72 -14.93333 73 -14.93333 74 -14.93333
		 75 -14.93333 76 -14.93333 77 -14.93333;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "5A7B8108-4245-646C-8466-4A9B1FB6F9B0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0.252 3 0.936 4 1.944 5 3.168 6 4.5
		 7 5.832 8 7.056 9 8.064 10 8.748 11 9 12 9 13 9 14 9 15 9 16 9 17 9 18 9 19 9 20 9
		 21 9 22 9 23 9 24 9 25 9 26 9 27 9 28 9 29 9 30 9 31 9 32 9 33 9 34 9 35 9 36 9 37 9
		 38 9 39 9 40 9 41 9 42 8.50146 43 7.21574 44 5.45773 45 3.50866 46 1.65306 47 0.21073
		 48 -0.49854 49 -0.72485 50 -0.93149 51 -1.11844 52 -1.28571 53 -1.43331 54 -1.56122
		 55 -1.66946 56 -1.75802 57 -1.8269 58 -1.87609 59 -1.90561 60 -1.91545 61 -1.90561
		 62 -1.87609 63 -1.8269 64 -1.75802 65 -1.66946 66 -1.56122 67 -1.43331 68 -1.28571
		 69 -1.11844 70 -0.93149 71 -0.72485 72 -0.49854 73 -0.28781 74 -0.1312 75 -0.03362
		 76 0 77 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "AB7A89F2-4855-5990-D9A3-5D9319A2E86F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -40.42293 2 -45.06945 3 -54.02746 4 -60.602830000000004
		 5 -63.43102 6 -65.85209 7 -67.20164 8 -67.19336 9 -66.1804 10 -64.49536 11 -62.459559999999996
		 12 -60.81506 13 -60.381209999999996 14 -61.090360000000004 15 -61.89627 16 -61.696000000000005
		 17 -60.419459999999994 18 -58.350920000000009 19 -55.49545 20 -52.18744 21 -49.17041
		 22 -47.18771 23 -46.5503 24 -46.92509 25 -48.16458 26 -50.01199 27 -52.52368 28 -55.57197
		 29 -58.51136000000001 30 -60.98432 31 -62.39779 32 -62.557259999999992 33 -61.873610000000006
		 34 -60.92486000000001 35 -59.729290000000006 36 -58.27631 37 -57.05734 38 -56.08594
		 39 -55.03629 40 -53.9015 41 -53.30511 42 -52.99825 43 -52.27991 44 -51.44734 45 -50.75626
		 46 -50.46295 47 -50.41721 48 -50.26559 49 -50.0305 50 -49.74905 51 -49.42474 52 -49.06098
		 53 -48.661130000000007 54 -48.22859 55 -47.76685 56 -47.27958 57 -46.77066 58 -46.24429
		 59 -45.70504 60 -45.15791 61 -44.60837 62 -44.06245 63 -43.52669 64 -43.00824 65 -42.51478
		 66 -42.05449 67 -41.63601 68 -41.26828 69 -40.9604 70 -40.72146 71 -40.56028 72 -40.48521
		 73 -40.45892 74 -40.43935 75 -40.42714 76 -40.42293 77 -40.42293;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "349BD662-472B-FEF7-F313-7DB79335842C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 25.57433 2 26.0773 3 26.66147 4 25.67286
		 5 22.85702 6 19.60382 7 17.19731 8 16.30517 9 16.27612 10 16.46229 11 16.21338 12 14.50627
		 13 10.40044 14 4.52657 15 -1.282 16 -5.2433 17 -6.77373 18 -6.2319 19 -3.16573 20 1.92199
		 21 7.12798 22 10.50882 23 11.49726 24 10.43945 25 6.86018 26 1.33538 27 -3.9841900000000003
		 28 -7.01981 29 -7.33141 30 -5.45718 31 -1.12788 32 4.98443 33 10.87172 34 14.54128
		 35 15.337910000000003 36 13.70785 37 9.37876 38 3.02381 39 -3.29461 40 -7.4781500000000012
		 41 -8.77874 42 -7.7313999999999989 43 -5.22915 44 -2.23432 45 0.37186000000000008
		 46 1.69139 47 2.11349 48 2.68324 49 3.38706 50 4.2109000000000005 51 5.14135 52 6.165
		 53 7.268390000000001 54 8.43807 55 9.66054 56 10.92234 57 12.20997 58 13.50998 59 14.808920000000002
		 60 16.09338 61 17.35001 62 18.5655 63 19.72662 64 20.8202 65 21.83316 66 22.75248
		 67 23.565220000000004 68 24.25851 69 24.8195 70 25.23536 71 25.49323 72 25.58022
		 73 25.577740000000002 74 25.57589 75 25.57473 76 25.57433 77 25.57433;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "6143CA09-4054-4C98-F658-3FA6DD032242";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 17.22537 2 18.48508 3 20.33413 4 20.9083
		 5 20.49044 6 20.02962 7 19.71088 8 19.54632 9 19.42073 10 19.25022 11 18.94954 12 18.437800000000003
		 13 17.77393 14 17.24602 15 16.97981 16 16.79943 17 16.54248 18 16.17293 19 15.731139999999998
		 20 15.391580000000001 21 15.280619999999999 22 15.29593 23 15.30174 24 15.22675 25 15.028510000000002
		 26 14.883410000000001 27 15.087170000000002 28 15.612380000000002 29 16.18064 30 16.67066
		 31 17.06929 32 17.51457 33 18.05854 34 18.45923 35 18.41747 36 17.92385 37 17.09847
		 38 16.24962 39 15.63421 40 15.258559999999997 41 15.107560000000001 42 15.041680000000001
		 43 14.911180000000002 44 14.802530000000003 45 14.74489 46 14.71312 47 14.68842 48 14.68827
		 49 14.70737 50 14.734960000000001 51 14.77218 52 14.820130000000002 53 14.879780000000002
		 54 14.95195 55 15.03722 56 15.135920000000002 57 15.248029999999998 58 15.37318 59 15.510600000000002
		 60 15.65906 61 15.816850000000002 62 15.98179 63 16.15115 64 16.3217 65 16.48972
		 66 16.65102 67 16.80109 68 16.935120000000005 69 17.04822 70 17.13558 71 17.19269
		 72 17.21558 73 17.21973 74 17.2228 75 17.22471 76 17.22537 77 17.22537;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "0BCF187D-4792-C741-4869-9B801A617692";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 56.75657 2 64.42701 3 77.71873 4 85.24131
		 5 86.19856 6 86.33295 7 85.89274 8 85.02675 9 83.65951 10 81.69733 11 79.03569 12 75.81969
		 13 72.49954 14 69.59598 15 67.0024 16 64.37454 17 61.898700000000005 18 59.643860000000004
		 19 57.80758 20 56.45768 21 55.47516000000001 22 54.77661 23 54.48576 24 54.350770000000004
		 25 53.88261 26 53.12817 27 53.41019 28 55.63869 29 59.19597 30 63.37654 31 67.70618
		 32 71.6814 33 74.65911 34 75.98028 35 75.04076 36 72.06413 37 67.5959 38 62.30942
		 39 57.13333 40 53.19929 41 51.66344 42 51.72032 43 51.83825 44 51.93745 45 51.95219
		 46 51.81201 47 51.63501 48 51.64281 49 51.78205 50 51.95522 51 52.15791 52 52.385670000000005
		 53 52.63408 54 52.89878 55 53.17554 56 53.46029 57 53.74914 58 54.03844 59 54.32479
		 60 54.60505 61 54.87635 62 55.1361 63 55.38198 64 55.611940000000004 65 55.82413
		 66 56.01692 67 56.18885 68 56.33855 69 56.4647 70 56.56597 71 56.64095 72 56.68805
		 73 56.71708 74 56.73859 75 56.751970000000007 76 56.75657 77 56.75657;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "56892489-4006-2A39-675F-799EF8B96231";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 11.81937 2 14.10994 3 18.06555 4 20.32503
		 5 20.87389 6 21.21767 7 21.30889 8 21.1497 9 20.76267 10 20.1548 11 19.32442 12 18.36349
		 13 17.42501 14 16.60563 15 15.8144 16 14.953979999999998 17 14.13181 18 13.3869 19 12.77417
		 20 12.29464 21 11.91395 22 11.64018 23 11.53233 24 11.5079 25 11.41472 26 11.23973
		 27 11.36519 28 12.08586 29 13.24121 30 14.62128 31 16.05013 32 17.2982 33 18.12634
		 34 18.41439 35 18.07254 36 17.16505 37 15.824280000000002 38 14.19438 39 12.5557
		 40 11.30882 41 10.82741 42 10.85474 43 10.91276 44 10.96691 45 10.99332 46 10.97377
		 47 10.93937 48 10.94457 49 10.97791 50 11.0184 51 11.06468 52 11.11542 53 11.16929
		 54 11.22504 55 11.28147 56 11.33751 57 11.3922 58 11.44471 59 11.49436 60 11.54062
		 61 11.58311 62 11.62159 63 11.65598 64 11.68628 65 11.712630000000003 66 11.73525
		 67 11.75441 68 11.77043 69 11.78361 70 11.79426 71 11.80259 72 11.80874 73 11.81325
		 74 11.81659 75 11.81866 76 11.81937 77 11.81937;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "84F28B5E-4FA0-16A2-1D00-EBA2647B07B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -16.21159 2 -16.85424 3 -17.11797 4 -16.90157
		 5 -17.08078 6 -17.33412 7 -17.55274 8 -17.69149 9 -17.78754 10 -17.86464 11 -17.93523
		 12 -18.01799 13 -18.11106 14 -18.15532 15 -18.09262 16 -17.91737 17 -17.69296 18 -17.45259
		 19 -17.21771 20 -16.98454 21 -16.75693 22 -16.58317 23 -16.51803 24 -16.52553 25 -16.5386
		 26 -16.52074 27 -16.61847 28 -16.95301 29 -17.40307 30 -17.83079 31 -18.13792 32 -18.241150000000005
		 33 -18.15042 34 -18.01795 35 -17.97069 36 -17.97093 37 -17.90951 38 -17.63851 39 -17.13325
		 40 -16.60236 41 -16.36525 42 -16.38925 43 -16.44094 44 -16.49252 45 -16.52869 46 -16.54463
		 47 -16.5496 48 -16.55514 49 -16.56101 50 -16.56664 51 -16.571350000000002 52 -16.57447
		 53 -16.57539 54 -16.57358 55 -16.56863 56 -16.56026 57 -16.548300000000005 58 -16.53278
		 59 -16.51382 60 -16.49173 61 -16.46692 62 -16.43993 63 -16.4114 64 -16.38206 65 -16.35272
		 66 -16.3242 67 -16.29737 68 -16.2731 69 -16.25224 70 -16.23561 71 -16.22396 72 -16.21794
		 73 -16.21526 74 -16.21327 75 -16.21202 76 -16.21159 77 -16.21159;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "650EC064-4800-595C-DC01-8D8A739E642D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -10.81265 2 -13.61208 3 -17.75012 4 -19.31186
		 5 -18.91125 6 -18.26918 7 -17.654800000000005 8 -17.19676 9 -16.78802 10 -16.31191
		 11 -15.63752 12 -14.60721 13 -13.18621 14 -11.62914 15 -10.13363 16 -8.78203 17 -7.7121099999999991
		 18 -6.94195 19 -6.64006 20 -6.78371 21 -7.07937 22 -7.2468600000000007 23 -7.26293
		 24 -7.07718 25 -6.43956 26 -5.4216 27 -4.81075 28 -5.28401 29 -6.6308600000000011
		 30 -8.40533 31 -10.37977 32 -12.30494 33 -13.84333 34 -14.65384 35 -14.50606 36 -13.46852
		 37 -11.58428 38 -9.05594 39 -6.36559 40 -4.23405 41 -3.40749 42 -3.46596 43 -3.57711
		 44 -3.6460500000000002 45 -3.59903 46 -3.35253 47 -3.07541 48 -3.07555 49 -3.27034
		 50 -3.5134 51 -3.7985099999999994 52 -4.11954 53 -4.47055 54 -4.84586 55 -5.24004
		 56 -5.64798 57 -6.06486 58 -6.48613 59 -6.9075 60 -7.3248999999999995 61 -7.73444
		 62 -8.13238 63 -8.51509 64 -8.8790000000000013 65 -9.22058 66 -9.53629 67 -9.82262
		 68 -10.07598 69 -10.29277 70 -10.46931 71 -10.6019 72 -10.68673 73 -10.73998 74 -10.77953
		 75 -10.80416 76 -10.81265 77 -10.81265;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "1A658EDA-4080-C0C3-004D-5D80E9E674C5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 5.87575 2 6.15933 3 7.13926 4 9.04548
		 5 11.78711 6 14.81079 7 16.97973 8 17.71544 9 17.58172 10 17.13789 11 16.94488 12 17.93394
		 13 20.97075 14 25.5399 15 30.05147 16 32.98049000000001 17 33.90023 18 33.13652 19 30.346300000000003
		 20 25.95137 21 21.50692 22 18.61439 23 17.75963 24 18.6264 25 21.55101 26 26.04227
		 27 30.469280000000005 28 33.2567 29 33.98784 30 33.01454 31 30.02717 32 25.46792
		 33 20.89412 34 17.92798 35 17.09692 36 18.06962 37 21.13747 38 25.777830000000005
		 39 30.365990000000004 40 33.32376 41 34.20204 42 33.38083 43 31.42085 44 29.07988
		 45 27.05305 46 26.05403 47 25.7589 48 25.313440000000003 49 24.73845 50 24.06234
		 51 23.29571 52 22.44924 53 21.53364 54 20.55973 55 19.53842 56 18.48071 57 17.39774
		 58 16.30073 59 15.201010000000002 60 14.10998 61 13.03912 62 11.99996 63 11.00406
		 64 10.06301 65 9.1884000000000015 66 8.39182 67 7.68482 68 7.07893 69 6.58567 70 6.21649
		 71 5.9828 72 5.896 73 5.88744 74 5.88108 75 5.87711 76 5.87575 77 5.87575;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "BB233718-4F39-2C36-6A3D-DF8CA5D4EAF9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 3.07 2 3.46546 3 3.76755 4 3.45373 5 2.8828000000000005
		 6 2.27635 7 1.88644 8 1.81867 9 1.9310200000000002 10 2.09134 11 2.1812 12 2.05179
		 13 1.62168 14 1.04614 15 0.59885 16 0.48732000000000003 17 0.66563 18 0.9893 19 1.37841
		 20 1.7607 21 2.07162 22 2.25486 23 2.30624 24 2.25896 25 2.11811 26 1.96311 27 1.79037
		 28 1.44434 29 0.97715000000000007 30 0.58978 31 0.54439 32 0.94737000000000016 33 1.57198
		 34 2.05023 35 2.20639 36 2.08826 37 1.74134 38 1.42438 39 1.44008 40 1.73357 41 1.9116399999999998
		 42 1.9826400000000002 43 2.15987 44 2.38682 45 2.61212 46 2.80462 47 2.93948 48 2.97516
		 49 2.9465 50 2.91021 51 2.8694 52 2.82706 53 2.786 54 2.7486900000000003 55 2.7172500000000004
		 56 2.69333 57 2.67817 58 2.6725 59 2.6766 60 2.69032 61 2.71306 62 2.74382 63 2.78126
		 64 2.8237 65 2.86921 66 2.91562 67 2.96061 68 3.00176 69 3.03662 70 3.06278 71 3.07799
		 72 3.08023 73 3.07591 74 3.0726900000000006 75 3.07069 76 3.07 77 3.07;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "F1996266-436D-358F-DB1A-978A7E088FB4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -3.43141 2 -2.6453 3 -3.49971 4 -7.54534
		 5 -16.40176 6 -105.72178 7 -130.5561 8 -133.1068 9 -128.07086 10 -122.55294 11 -121.79343999999999
		 12 -134.26538 13 -158.90517 14 -177.62563 15 -186.39500999999998 16 -188.38521999999995
		 17 -187.86417999999995 18 -188.38521999999995 19 -186.39500999999998 20 -177.62562999999994
		 21 -159.89236999999994 22 -137.81805999999995 23 -128.32676999999995 24 -137.81805999999995
		 25 -159.89236999999994 26 -177.62562999999994 27 -186.3950099999999 28 -188.38521999999989
		 29 -187.86417999999992 30 -188.38521999999989 31 -186.3950099999999 32 -177.62562999999989
		 33 -159.89236999999989 34 -137.81805999999989 35 -128.3267699999999 36 -137.81805999999989
		 37 -150.60448999999988 38 -151.89663999999988 39 -147.12309999999988 40 -140.66580999999988
		 41 -137.24978999999988 42 -140.83381999999989 43 -150.4599199999999 44 -163.58361999999988
		 45 -175.11137999999988 46 -178.19865999999988 47 -175.39630999999989 48 -173.89382999999989
		 49 -173.18255999999988 50 -172.33739999999989 51 -171.29087999999987 52 -169.9458599999999
		 53 -168.15436999999989 54 -165.67612999999989 55 -162.09170999999989 56 -156.6074899999999
		 57 -147.6014799999999 58 -131.74461999999988 59 -104.76658999999988 60 -72.718029999999885
		 61 -50.146179999999887 62 -37.315209999999887 63 -29.770429999999887 64 -24.954529999999885
		 65 -12.539189999999886 66 -2.0128899999998864 67 -1.0311099999998863 68 -1.4396699999998863
		 69 -2.1322999999998866 70 -2.7711799999998865 71 -3.2134399999998862 72 -3.3798899999998864
		 73 -3.3937599999998862 74 -3.4117399999998863 75 -3.4259899999998864 76 -3.4314099999998864
		 77 -3.4314099999998864;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "EFF647F2-4DFE-0583-C7D5-DBA0F87673E8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -38.01726 2 -42.36226 3 -52.09621 4 -63.41055
		 5 -76.08306 6 -75.70911000000001 7 -73.46236 8 -70.91121 9 -69.60437 10 -69.33064
		 11 -69.94662 12 -70.42406 13 -66.71035 14 -57.718210000000006 15 -48.17715 16 -42.09731
		 17 -40.28708 18 -42.09731 19 -48.17715 20 -57.718210000000006 21 -66.83704 22 -71.18901
		 23 -71.74404 24 -71.18901 25 -66.83704 26 -57.718210000000006 27 -48.17715 28 -42.09731
		 29 -40.28708 30 -42.09731 31 -48.17715 32 -57.718210000000006 33 -66.83704 34 -71.18901
		 35 -71.74404 36 -71.18901 37 -65.47645 38 -54.4379 39 -42.88498 40 -34.68067 41 -31.7921
		 42 -34.65437 43 -41.543 44 -49.58199 45 -56.11164 46 -59.17795000000001 47 -59.98901
		 48 -61.14331 49 -62.62633 50 -64.3711 51 -66.35025 52 -68.535 53 -70.89392 54 -73.39073
		 55 -75.97956 56 -78.5937 57 -81.11603 58 -83.29536 59 -84.5696 60 -84.24023 61 -82.52109
		 62 -80.15447 63 -77.56818 64 -74.9557 65 -70.66266 66 -61.6772 67 -55.31216 68 -50.30977
		 69 -46.34901 70 -43.30545 71 -41.13274 72 -39.82406 73 -39.05185 74 -38.48607 75 -38.13696
		 76 -38.01726 77 -38.01726;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "9344E686-4EFD-9E72-A373-858B65255AB1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -34.43637 2 -28.81001 3 -15.52039 4 -3.51901
		 5 8.76527 6 109.83013 7 133.10365 8 136.33277 9 132.53249 10 127.79454 11 126.59492
		 12 136.74887 13 158.31268 14 175.18362 15 183.97556 16 187.08941 17 187.24097 18 187.08941
		 19 183.97556 20 175.18361999999993 21 159.02450999999994 22 139.21929999999995 23 130.86987999999994
		 24 139.21929999999995 25 159.02450999999994 26 175.18361999999993 27 183.97555999999994
		 28 187.08940999999993 29 187.24096999999995 30 187.08940999999993 31 183.97555999999994
		 32 175.18361999999988 33 159.02450999999988 34 139.21929999999989 35 130.86987999999988
		 36 139.21929999999989 37 152.4141699999999 38 157.41883999999988 39 156.95070999999987
		 40 153.68514999999988 41 151.53261999999989 42 153.8445899999999 43 159.61577999999989
		 44 166.98496999999989 45 173.17981999999989 46 174.22046999999989 47 171.7108099999999
		 48 170.13491999999988 49 169.11293999999992 50 167.9038599999999 51 166.45733999999987
		 52 164.6932699999999 53 162.48018999999988 54 159.59355999999988 55 155.6286099999999
		 56 149.8050999999999 57 140.51299999999989 58 124.43356999999989 59 97.304909999999893
		 60 65.184049999999885 61 42.622129999999885 62 29.884439999999891 63 22.514179999999886
		 64 17.948089999999887 65 1.3361499999998863 66 -18.673680000000115 67 -24.531210000000115
		 68 -27.583120000000115 69 -29.512020000000113 70 -30.87858000000011 71 -31.932830000000113
		 72 -32.808070000000114 73 -33.518430000000116 74 -34.025050000000114 75 -34.332070000000115
		 76 -34.43637000000011 77 -34.43637000000011;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "717D1761-4F38-297E-B780-FDB5059D1354";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -44.91212 2 -39.41849 3 -26.4173 4 -15.42534
		 5 -7.4335000000000013 6 -0.04091 7 -0.0415 8 -0.04131 9 -0.04084 10 -0.040470000000000006
		 11 -0.04061 12 -0.0415 13 -0.04255 14 -0.04285 15 -0.04235 16 -0.04192 17 -0.04192
		 18 -0.04192 19 -0.04235 20 -0.04285 21 -0.0426 22 -0.04182 23 -0.04139 24 -0.04182
		 25 -0.0426 26 -0.04285 27 -0.04235 28 -0.04192 29 -0.04192 30 -0.04192 31 -0.04235
		 32 -0.04285 33 -0.0426 34 -0.04182 35 -0.04139 36 -0.04182 37 -0.04202 38 -0.04135
		 39 -0.03987 40 -0.03789 41 -0.03681 42 -0.038 43 -0.04063 44 -0.0426 45 -0.04278
		 46 -0.04252 47 -0.0426 48 -0.04264 49 -0.04266 50 -0.04269 51 -0.04272 52 -0.04274
		 53 -0.04277 54 -0.042790000000000009 55 -0.04281 56 -0.04283 57 -0.04285 58 -0.04286
		 59 -0.04287 60 -0.04287 61 -0.04287 62 -0.04286 63 -0.04285 64 -0.04283 65 -0.75805
		 66 -5.99249 67 -11.46965 68 -17.1793 69 -22.97862 70 -28.57968 71 -33.58179 72 -37.54005
		 73 -40.552830000000007 74 -42.88997 75 -44.38838 76 -44.91212 77 -44.91212;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "F1BA9711-4DBB-64A0-B011-9EB22305FBF2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -59.49702 2 -54.50588 3 -43.76728 4 -34.02905
		 5 -24.595730000000003 6 -1.38366 7 -1.45112 8 -1.42828 9 -1.37625 10 -1.33987 11 -1.3529400000000003
		 12 -1.45095 13 -1.62081 14 -1.8054800000000002 15 -1.9489600000000002 16 -2.00711
		 17 -2.00692 18 -2.00711 19 -1.9489600000000002 20 -1.8054800000000002 21 -1.63219
		 22 -1.49269 23 -1.43792 24 -1.49269 25 -1.63219 26 -1.8054800000000002 27 -1.9489600000000002
		 28 -2.00711 29 -2.00692 30 -2.00711 31 -1.9489600000000002 32 -1.8054800000000002
		 33 -1.63219 34 -1.49269 35 -1.43792 36 -1.49269 37 -1.52135 38 -1.43358 39 -1.28398
		 40 -1.12743 41 -1.05278 42 -1.13544 43 -1.35514 44 -1.63208 45 -1.84735 46 -1.9175100000000003
		 47 -1.90091 48 -1.8909800000000003 49 -1.8846500000000002 50 -1.87766 51 -1.87 52 -1.8616899999999998
		 53 -1.8527200000000001 54 -1.8431 55 -1.8328399999999998 56 -1.8219200000000002 57 -1.8103700000000003
		 58 -1.79821 59 -1.78546 60 -1.77217 61 -1.75842 62 -1.74432 63 -1.72999 64 -1.71562
		 65 -8.42994 66 -26.01348 67 -36.08673 68 -43.27646 69 -48.54846 70 -52.36359 71 -55.03546
		 72 -56.8138 73 -58.015470000000008 74 -58.844929999999991 75 -59.333680000000008
		 76 -59.49702 77 -59.49702;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "D2F105D7-47D5-2D89-5210-4482E4972ECD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 71.58011 2 69.3961 3 60.205890000000004
		 4 47.23571 5 32.61801 6 2.43759 7 2.39789 8 2.41161 9 2.44179 10 2.46202 11 2.45484
		 12 2.398 13 2.28621 14 2.14289 15 2.01286 16 1.9547 17 1.9549000000000003 18 1.9547
		 19 2.01286 20 2.14289 21 2.27807 22 2.37214 23 2.40586 24 2.37214 25 2.27807 26 2.14289
		 27 2.01286 28 1.9547 29 1.9549000000000003 30 1.9547 31 2.01286 32 2.14289 33 2.27807
		 34 2.37214 35 2.40586 36 2.37214 37 2.3538 38 2.40846 39 2.49175 40 2.56671 41 2.59837
		 42 2.56316 43 2.45362 44 2.27815 45 2.10679 46 2.04293 47 2.05843 48 2.06758 49 2.07337
		 50 2.07973 51 2.08664 52 2.09409 53 2.10205 54 2.11051 55 2.11946 56 2.1288800000000005
		 57 2.13874 58 2.14901 59 2.15965 60 2.1706 61 2.18179 62 2.19312 63 2.20447 64 2.21571
		 65 9.71362 66 25.163690000000003 67 33.96477 68 41.42881 69 48.28929 70 54.55947
		 71 59.960980000000006 72 64.09869 73 67.17032 74 69.53897 75 71.05213 76 71.58011
		 77 71.58011;
createNode animCurveTA -n "CTRL_Wrist_L_rotateX";
	rename -uid "FAEA4E57-407B-C600-8D8A-36A759DB0CD9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 0 6 0 7 -3.016 8 -10.208
		 9 -18.792 10 -25.984 11 -29.000000000000004 12 -25.984 13 -18.792 14 -10.208 15 -3.016
		 16 0 17 0 18 0 19 -3.016 20 -10.208 21 -18.792 22 -25.984 23 -29.000000000000004
		 24 -25.984 25 -18.792 26 -10.208 27 -3.016 28 0 29 0 30 0 31 -3.016 32 -10.208 33 -18.792
		 34 -25.984 35 -29.000000000000004 36 -25.984 37 -18.792 38 -10.208 39 -3.016 40 0
		 41 0 42 0 43 0 44 0 45 0 46 0 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0
		 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0
		 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Wrist_L_rotateY";
	rename -uid "7D83B01B-4E7C-59DD-6647-A3984A302C4E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 1.8148100000000003 3 5.18519 4 7 5 6.8040000000000012
		 6 6.272 7 5.488 8 4.536 9 3.5 10 2.464 11 1.512 12 0.728 13 0.196 14 0 15 0 16 0
		 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0
		 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0 43 0 44 0 45 0 46 0 47 0 48 0 49 0 50 0
		 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Wrist_L_rotateZ";
	rename -uid "1419A02B-42C2-8B42-9F7D-848E2B129051";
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
	rename -uid "30547828-4C4C-A405-54B0-40A3B1C7025A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "CAE85500-431B-3099-4C98-1099A3BBAEC9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "033A44F2-4E36-D93E-B402-19B686D8D563";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -6.16 77 -6.16;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "D56869D6-49F6-936B-653B-DD9A7A4C0CF1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "CC0EE4BD-4B8E-DA79-4942-BEA627AFAA4E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "5FF9D23F-423F-8D60-848B-9294E09AFFD4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -8.12 77 -8.12;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "C315C8C1-46C4-6C10-68A6-9EBDD1BB4A23";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "BF67B156-43B8-2CC2-C764-C69B44C59BD7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "5589E9DB-4206-1961-0D74-95B826AA6E2F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -8.12 77 -8.12;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "6467F868-4431-C9C1-5440-4ABF0A86B2FA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "F2CF206B-4A36-2BA6-C2AF-D3885AF28A68";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "D40DDA8A-4C15-1B8A-1114-FFAD10309FE9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -6.16 77 -6.16;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "21D94102-4834-B4CD-FB6C-729A04C1C638";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "AFA87A36-4503-F151-DF98-5F90C356F360";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "7CDC5B30-40BF-3C05-95F3-C5B49E43A2C5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -8.12 77 -8.12;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "0C001869-4AFE-C0DD-3AED-5BAFA69B89DC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "FE78272A-47F4-F05D-3A9B-D7AF3882E760";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "11AE3C4C-401C-160B-3B91-0EA5A0323DB2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -8.12 77 -8.12;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "B81715D2-488E-D3D1-F60F-0DA0387E76EA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "430F55D0-4202-7132-6369-46B6F711C5E3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "60F8E715-46C8-7636-F97D-2DB72B1D47E3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -6.16 77 -6.16;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "81434F0F-4995-7CA6-9155-0BB28C12D8B1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "BC7F0C7F-4934-BABA-3FF4-0BB9DCA3ED00";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "5A18EE3A-44A4-5841-9429-AEAC8BC50804";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -8.12 77 -8.12;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "40B4B342-4E32-6B51-BF9D-BA819C888F95";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "2B12503D-47E4-EEA5-089E-9CB4AF1F87FB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "2089E6B9-46D7-CE4F-2AAA-8E98DC4FA754";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -8.12 77 -8.12;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "AA544714-4DCC-1AD1-C5EC-9B8D619E301F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "F0423A68-41CE-8CC2-1A5C-73904BA88A5F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "99F618F1-4278-1BB2-4ED0-AD8C002715FF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -6.16 77 -6.16;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "F9698715-42ED-EFB6-5EA2-21AC21BFA6E1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "376B9077-4B84-92F7-98A3-868B41059D4D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "577DCE3C-41A6-66A6-729D-ACBB45980F4C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -8.12 77 -8.12;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "D08DB215-4480-9BD7-9B57-B981BDF1785C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "B210C16A-4E3B-DC08-6832-C89216ABAAB7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "DC52CD95-4D48-B23E-00FD-E3BEE9A45497";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -8.12 77 -8.12;
createNode animCurveTA -n "CTRL_Curl_L_rotateX";
	rename -uid "3CAFFBCE-48C0-767A-7B19-9E927CCFBAA1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9 0 10 0
		 11 0 12 0 13 0 14 0 15 0 16 0 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0
		 28 0 29 0 30 0 31 0 32 0 33 0 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0.55394
		 43 1.9825100000000002 44 3.93586 45 6.06414 46 8.01749 47 9.446060000000001 48 10
		 49 9.96265 50 9.85423 51 9.68021 52 9.446060000000001 53 9.1572500000000012 54 8.81924
		 55 8.4375 56 8.01749 57 7.5646900000000006 58 7.08455 59 6.58254 60 6.06414 61 5.5348
		 62 5 63 4.4652 64 3.93586 65 3.41746 66 2.91545 67 2.43531 68 1.9825100000000002
		 69 1.5625 70 1.18076 71 0.84275 72 0.55394 73 0.31979 74 0.14577 75 0.03735 76 0
		 77 0;
createNode animCurveTA -n "CTRL_Curl_L_rotateY";
	rename -uid "518E2BE0-4A17-D6F6-8BB5-909DD881EB17";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0.46200000000000008 3 1.716 4 3.5640000000000005
		 5 5.808 6 8.25 7 9.9744 8 10.507200000000001 9 10.3128 10 9.8556 11 9.6 12 10.3176
		 13 12.7464 14 16.5 15 20.2536 16 22.6824 17 23.4 18 22.6824 19 20.2536 20 16.5 21 12.7464
		 22 10.3176 23 9.6 24 10.3176 25 12.7464 26 16.5 27 20.2536 28 22.6824 29 23.4 30 22.6824
		 31 20.2536 32 16.5 33 12.7464 34 10.3176 35 9.6 36 10.3176 37 12.7464 38 16.5 39 20.2536
		 40 22.6824 41 23.4 42 22.6824 43 20.9712 44 18.9288 45 17.15597 46 16.259480000000003
		 47 15.97235 48 15.58601 49 15.109469999999998 50 14.55175 51 13.92188 52 13.228860000000001
		 53 12.48173 54 11.6895 55 10.8612 56 10.00583 57 9.13243 58 8.25 59 7.36757 60 6.49417
		 61 5.6388 62 4.8105 63 4.01827 64 3.27114 65 2.57812 66 1.9482500000000003 67 1.39053
		 68 0.91399 69 0.52765 70 0.24052000000000004 71 0.06163 72 0 73 0 74 0 75 0 76 0
		 77 0;
createNode animCurveTA -n "CTRL_Curl_L_rotateZ";
	rename -uid "0812E99C-4687-8BFE-2896-51BA1EF68ADF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0.364 4 1.30943 5 2.464 6 3.03109
		 7 2.268 8 0 9 -3.136 10 -5.89244 11 -7 12 -6.06218 13 -3.5 14 0 15 3.5 16 6.06218
		 17 7 18 6.06218 19 3.5 20 0 21 -3.5 22 -6.06218 23 -7 24 -6.06218 25 -3.5 26 0 27 3.5
		 28 6.06218 29 7 30 6.06218 31 3.5 32 0 33 -3.5 34 -6.06218 35 -7 36 -6.06218 37 -3.5
		 38 0 39 3.5 40 6.06218 41 7 42 6.06218 43 3.5 44 0 45 -3.48693 46 -5.97381 47 -6.77615
		 48 -5.72637 49 -3.20504 50 0 51 2.95312 52 4.86035 53 5.29528 54 4.29478 55 2.30389
		 56 0 57 -1.9371800000000001 58 -3.03109 59 -3.12564 60 -2.38599 61 -1.19611 62 0
		 63 0.85236 64 1.20183 65 1.09375 66 0.7158 67 0.29496 68 0 69 -0.11193 70 -0.08837
		 71 -0.02615 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "ADA58F7A-4CA6-8B7E-3D7B-DCB40AC218FA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -15.15632 2 -17.96042 3 -20.52907 4 -18.10834
		 5 -12.044050000000002 6 -5.06515 7 1.64327 8 7.453170000000001 9 12.6034 10 17.18955
		 11 20.95046 12 24.90369 13 31.62938 14 35.92954 15 36.98691 16 37.6824 17 37.89091
		 18 37.82183 19 37.498560000000005 20 28.3782 21 22.08282 22 17.80257 23 15.486070000000002
		 24 14.880060000000002 25 16.24584 26 19.25348 27 22.29494 28 23.90634 29 23.93194
		 30 22.7192 31 20.06494 32 16.34867 33 12.83486 34 10.88838 35 11.14885 36 13.47535
		 37 18.062590000000004 38 24.65808 39 33.45074 40 37.93998 41 37.89091 42 37.61966
		 43 36.96392 44 36.15532 45 34.15187 46 29.427839999999996 47 26.92801 48 24.88913
		 49 23.00267 50 20.99066 51 18.88577 52 16.71267 53 14.491660000000001 54 12.24064
		 55 9.97627 56 7.71454 57 5.4711200000000009 58 3.26157 59 1.10141 60 -0.99382 61 -3.00854
		 62 -4.92711 63 -6.73385 64 -8.41299 65 -9.94869 66 -11.32498 67 -12.52568 68 -13.53438
		 69 -14.33429 70 -14.90815 71 -15.23808 72 -15.30536 73 -15.242399999999998 74 -15.195570000000002
		 75 -15.16638 76 -15.15632 77 -15.15632;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "A1A82C69-496B-53FA-6255-F997DBA617EE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 17.84529 2 16.48283 3 13.66157 4 11.04889
		 5 8.82221 6 6.42697 7 4.957 8 4.98636 9 5.83549 10 6.8253 11 7.28243 12 6.13379 13 2.13404
		 14 -3.9113000000000007 15 -9.61371 16 -13.29054 17 -14.3748 18 -13.27883 19 -9.57102
		 20 -3.11545 21 2.64441 22 6.21923 23 7.2219200000000008 24 6.1518 25 2.65858 26 -2.71248
		 27 -8.08182 28 -11.50964 29 -12.45414 30 -11.35959 31 -7.8916499999999994 32 -2.62809
		 33 2.58914 34 5.96885 35 7.02193 36 6.09845 37 2.67667 38 -2.89587 39 -9.01915 40 -13.26887
		 41 -14.3748 42 -13.2921 43 -10.70686 44 -7.61544 45 -4.79609 46 -3.12373 47 -2.61717
		 48 -2.0162 49 -1.31009 50 -0.51084 51 0.36695 52 1.31025 53 2.30713 54 3.3464 55 4.41738
		 56 5.50977 57 6.61352 58 7.7187300000000008 59 8.81561 60 9.8944 61 10.94535 62 11.95867
		 63 12.92454 64 13.83306 65 14.67426 66 15.438080000000001 67 16.11441 68 16.69301
		 69 17.1636 70 17.51578 71 17.73909 72 17.82295 73 17.83239 74 17.83941 75 17.84378
		 76 17.84529 77 17.84529;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "93474EA7-49F5-1516-7CD5-43BE9C4497B0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -17.43325 2 -18.9881 3 -21.50404 4 -22.63503
		 5 -22.02822 6 -20.959010000000003 7 -19.52323 8 -17.78672 9 -15.80044 10 -13.69157
		 11 -11.70056 12 -9.67803 13 -6.70084 14 -5.06131 15 -5.14589 16 -5.26605 17 -5.31178
		 18 -5.28331 19 -5.20914 20 -9.40903 21 -11.98266 22 -13.87067 23 -15.18023 24 -15.95702
		 25 -16.16976 26 -15.953369999999998 27 -15.92091 28 -16.44607 29 -17.22728 30 -18.01104
		 31 -18.66768 32 -19.226670000000002 33 -19.65582 34 -19.63585 35 -18.77637 36 -17.09974
		 37 -14.722370000000002 38 -11.75249 39 -7.63049 40 -5.29791 41 -5.31178 42 -5.26936
		 43 -5.18748 44 -5.1247100000000012 45 -5.69979 46 -7.65621 47 -8.59441 48 -9.29233
		 49 -9.88828 50 -10.48228 51 -11.06239 52 -11.62174 53 -12.15657 54 -12.66504 55 -13.14659
		 56 -13.60137 57 -14.02999 58 -14.43329 59 -14.81209 60 -15.167160000000003 61 -15.499049999999999
		 62 -15.80802 63 -16.09403 64 -16.35665 65 -16.59508 66 -16.80813 67 -16.99424 68 -17.15148
		 69 -17.27759 70 -17.37003 71 -17.426 72 -17.44248 73 -17.4386 74 -17.4357 75 -17.43388
		 76 -17.43325 77 -17.43325;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "0E32DD4F-4340-F620-E91A-2D868DAF3D9F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 50.13036 2 57.90008000000001 3 69.87684
		 4 73.79637 5 69.40619 6 62.9804 7 55.20455 8 46.72563 9 37.88214 10 29.107700000000005
		 11 21.25226 12 13.52208 13 1.97132 14 -4.40501 15 -4.40781 16 -4.40976 17 -4.41035
		 18 -4.41053 19 -4.41064 20 12.471910000000001 21 22.6319 22 29.55217 23 34.23534
		 24 37.1068 25 37.92959 26 36.606730000000006 27 35.13343 28 35.57958 29 37.64647
		 30 40.57292 31 43.99883 32 47.28344 33 49.40145 34 49.411070000000009 35 46.60983
		 36 41.08323 37 32.79754 38 21.42865 39 4.82483 40 -4.41119 41 -4.41035 42 -4.40944
		 43 -4.40725 44 -4.40459 45 -2.00662 46 6.02364 47 9.97132 48 12.97926 49 15.600730000000002
		 50 18.2623 51 20.91039 52 23.50965 53 26.03572 54 28.471 55 30.80241 56 33.01994
		 57 35.11585 58 37.08421 59 38.92053 60 40.62157 61 42.18521 62 43.61024 63 44.89627
		 64 46.04351 65 47.05259 66 47.92429 67 48.65924 68 49.25756 69 49.71839 70 50.03946
		 71 50.21644 72 50.24231 73 50.19507 74 50.15988 75 50.13793 76 50.13036 77 50.13036;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "607AC3D4-4905-8255-2D95-A7991E95EBC4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -9.24326 2 -11.08274 3 -13.75418 4 -14.675650000000001
		 5 -14.05626 6 -12.927550000000002 7 -11.31208 8 -9.34562 9 -7.20227 10 -5.12595 11 -3.4239900000000003
		 12 -2.00286 13 -0.49916000000000005 14 -0.039070000000000008 15 -0.03947 16 -0.03975
		 17 -0.03984 18 -0.03986 19 -0.03988 20 -1.86348 21 -3.73833 22 -5.26589 23 -6.4022
		 24 -7.15083 25 -7.4154700000000009 26 -7.14491 27 -6.83639 28 -7.00897 29 -7.58602
		 30 -8.37953 31 -9.27915 32 -10.09963 33 -10.57964 34 -10.50279 35 -9.69883 36 -8.20458
		 37 -6.09358 38 -3.52355 39 -0.81394 40 -0.03996 41 -0.03984 42 -0.03971 43 -0.03939
		 44 -0.03901 45 -0.17727 46 -0.92624000000000006 47 -1.43668 48 -1.8795700000000002
		 49 -2.29941 50 -2.7544 51 -3.23242 52 -3.7229100000000006 53 -4.21673 54 -4.70609
		 55 -5.18442 56 -5.64629 57 -6.08735 58 -6.50421 59 -6.89431 60 -7.2558700000000007
		 61 -7.58772 62 -7.88925 63 -8.16025 64 -8.40084 65 -8.61134 66 -8.79219 67 -8.94386
		 68 -9.0667 69 -9.16085 70 -9.22613 71 -9.26188 72 -9.2668 73 -9.25687 74 -9.24947
		 75 -9.24485 76 -9.24326 77 -9.24326;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "801C3C58-4350-66B6-6B30-98980B3B397A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 14.32674 2 14.831359999999998 3 14.842740000000001
		 4 14.78621 5 15.315970000000002 6 15.808839999999998 7 15.965209999999999 8 15.55455
		 9 14.459840000000002 10 12.70293 11 10.58193 12 8.08252 13 3.7192900000000004 14 0.98245
		 15 0.98853999999999986 16 0.99276 17 0.99404 18 0.99442 19 0.99466 20 7.8482700000000012
		 21 11.08551 22 12.90494 23 13.98461 24 14.619429999999998 25 14.88641 26 14.78274
		 27 14.637800000000002 28 14.85675 29 15.342210000000001 30 15.89043 31 16.36534 32 16.65664
		 33 16.72675 34 16.59815 35 16.20202 36 15.370240000000003 37 13.77942 38 10.83965
		 39 4.99187 40 0.99584 41 0.99404 42 0.99208000000000007 43 0.98733000000000015 44 0.98152
		 45 2.02808 46 5.28832 47 6.72562 48 7.74184 49 8.56991 50 9.35459 51 10.07838 52 10.73312
		 53 11.3163 54 11.82898 55 12.27443 56 12.657240000000002 57 12.98282 58 13.2569 59 13.4853
		 60 13.673690000000002 61 13.827470000000002 62 13.95164 63 14.05078 64 14.12896 65 14.18978
		 66 14.23635 67 14.2713 68 14.296780000000002 69 14.31453 70 14.325809999999999 71 14.331450000000002
		 72 14.33177 73 14.329650000000003 74 14.328070000000002 75 14.327080000000002 76 14.32674
		 77 14.32674;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "7DFDBFA9-4C3B-5558-6824-489CEA66813C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -42.9741 2 -47.48798 3 -55.149580000000007
		 4 -59.5328 5 -59.87887 6 -59.20974 7 -57.456710000000008 8 -54.76155 9 -51.37946
		 10 -47.58547 11 -43.74943 12 -39.79705 13 -34.35466 14 -31.49975 15 -31.73373 16 -31.9563
		 17 -32.03262 18 -32.08987 19 -32.2275 20 -39.99357 21 -44.86043 22 -48.37876 23 -50.95539
		 24 -52.76043 25 -53.74251 26 -53.82613 27 -53.96078 28 -55.05337 29 -56.71097 30 -58.471530000000008
		 31 -59.96632 32 -60.921040000000005 33 -61.14027 34 -60.431769999999993 35 -58.444580000000009
		 36 -55.16241 37 -50.64817 38 -44.81107 39 -36.75996 40 -32.20304 41 -32.03262 42 -31.89322
		 43 -31.56595 44 -31.178170000000005 45 -31.83974 46 -35.01038 47 -36.39018 48 -37.38013
		 49 -38.19888 50 -38.98098 51 -39.70749 52 -40.36781 53 -40.95652 54 -41.47154 55 -41.91311
		 56 -42.28319 57 -42.58502 58 -42.82287 59 -43.00182 60 -43.12766 61 -43.20667 62 -43.24557
		 63 -43.25135 64 -43.23117 65 -43.19222 66 -43.14162 67 -43.08623 68 -43.03256 69 -42.98658
		 70 -42.953510000000009 71 -42.93765 72 -42.94209 73 -42.95566 74 -42.96571 75 -42.97195
		 76 -42.9741 77 -42.9741;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "F9A49D0A-482D-D203-E40A-7E8D042FABAD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -17.34314 2 -14.15049 3 -7.90705 4 -3.5375100000000006
		 5 -2.10367 6 -1.19376 7 -1.21608 8 -2.40144 9 -4.45446 10 -6.98221 11 -9.37261 12 -10.90162
		 13 -11.551930000000002 14 -9.36039 15 -5.54448 16 -3.08451 17 -2.35931 18 -3.06596
		 19 -5.46328 20 -5.2354 21 -6.11003 22 -6.21736 23 -5.31061 24 -3.75608 25 -1.5377300000000003
		 26 1.04446 27 3.6322100000000006 28 5.6561 29 6.69509 30 6.86858 31 6.02158 32 4.37699
		 33 2.5087 34 0.80737 35 -0.82982 36 -2.36778 37 -3.1535 38 -3.02905 39 -3.35137 40 -3.05018
		 41 -2.35931 42 -3.0904 43 -4.84218 44 -6.94993 45 -8.2516 46 -7.42007 47 -6.93062
		 48 -6.74883 49 -6.7424 50 -6.82443 51 -6.99549 52 -7.25229 53 -7.58935 54 -7.99996
		 55 -8.47668 56 -9.01155 57 -9.5962000000000014 58 -10.22189 59 -10.87946 60 -11.55929
		 61 -12.25128 62 -12.94483 63 -13.62881 64 -14.29161 65 -14.921210000000002 66 -15.505250000000002
		 67 -16.03118 68 -16.48642 69 -16.85856 70 -17.1356 71 -17.30616 72 -17.35983 73 -17.35275
		 74 -17.34751 75 -17.34426 76 -17.34314 77 -17.34314;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "4937BFAC-489C-2F52-058C-FF8BC2BC2265";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 16.73722 2 16.87446 3 16.27628 4 14.576660000000002
		 5 12.55202 6 10.52284 7 9.48139 8 9.82212 9 10.93361 10 12.21012 11 13.07936 12 13.07453
		 13 12.35259 14 10.68013 15 8.46566 16 7.04805 17 6.63061 18 7.0743000000000009 19 8.58351
		 20 8.67513 21 10.4252 22 11.83881 23 12.07926 24 11.15337 25 8.7803 26 5.42114 27 2.14015
		 28 -0.24813000000000002 29 -1.38832 30 -1.32716 31 0.40206 32 3.6447899999999995
		 33 7.2147300000000012 34 9.75526 35 10.84464 36 10.74782 37 9.37207 38 7.53637 39 7.1638400000000013
		 40 7.09651 41 6.63061 42 7.04704 43 8.03515 44 9.2047000000000025 45 9.8888 46 9.37654
		 47 9.0347500000000025 48 8.89752 49 8.88741 50 8.94333 51 9.06853 52 9.26245 53 9.52187
		 54 9.8416200000000025 55 10.2151 56 10.63465 57 11.09185 58 11.57786 59 12.08354
		 60 12.59975 61 13.11745 62 13.62789 63 14.12267 64 14.59388 65 15.034090000000003
		 66 15.436359999999999 67 15.794229999999999 68 16.101650000000003 69 16.35286 70 16.542300000000004
		 71 16.66449 72 16.71386 73 16.72374 74 16.73107 75 16.73564 76 16.73722 77 16.73722;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "D8411659-4957-9024-02C4-DB8A592EE84F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 56.47255 2 52.87275 3 44.66179 4 36.3789
		 5 27.96439 6 18.83754 7 13.312810000000002 8 13.65593 9 17.67274 10 22.80203 11 25.58004
		 12 21.31923 13 9.73815 14 -5.48732 15 -16.77617 16 -20.21292 17 -20.17099 18 -20.21292
		 19 -16.77617 20 -5.48732 21 9.81119 22 21.6808 23 26.26055 24 21.6808 25 9.81119
		 26 -5.48732 27 -16.77617 28 -20.21292 29 -20.17099 30 -20.21292 31 -16.77617 32 -5.48732
		 33 9.81119 34 21.6808 35 26.26055 36 21.6808 37 10.3938 38 -9.76711 39 -16.34762
		 40 -0.44706 41 4.58791 42 -1.23966 43 -16.72389 44 -19.33089 45 -13.75663 46 -25.1284
		 47 -28.60428 48 -30.40334 49 -31.354139999999997 50 -32.65489 51 -34.52101 52 -37.29232
		 53 -41.53205 54 -48.20177 55 -58.8751 56 -75.40785 57 -97.16626 58 -118.11603000000001
		 59 -143.61888 60 -276.71617000000003 61 -286.2507 62 -288.53155 63 -289.61082 64 -290.39492
		 65 -291.15224 66 -291.98904 67 -292.95335 68 -294.06667 69 -295.33609 70 -296.76035
		 71 -298.33417 72 -300.05228999999997 73 -301.59187 74 -302.66734 75 -303.31042 76 -303.52745
		 77 -303.52745;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "B728F850-4B39-7769-EACB-B9BCE65C4295";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 66.5524 2 60.80346 3 51.13963 4 45.51886
		 5 42.82771 6 40.22669 7 39.69772 8 42.29682 9 46.399560000000008 10 50.33369 11 52.61349
		 12 51.81151 13 50.02136 14 46.81198 15 39.85718 16 33.38244 17 31.375810000000005
		 18 33.38244 19 39.85718 20 46.81198 21 50.31925 22 52.84463 23 54.62439 24 52.84463
		 25 50.31925 26 46.81198 27 39.85718 28 33.38244 29 31.375810000000005 30 33.38244
		 31 39.85718 32 46.81198 33 50.31925 34 52.84463 35 54.62439 36 52.84463 37 53.52096
		 38 54.61581 39 38.31315 40 25.13463 41 20.83965 42 25.34505 43 37.37437 44 50.69804
		 45 60.173670000000008 46 71.10777 47 71.03727 48 71.72159 49 72.96922 50 74.43591
		 51 76.07617 52 77.83712 53 79.65236 54 81.42867 55 83.01798 56 84.17372 57 84.5715
		 58 84.073280000000011 59 87.26583 60 86.80129 61 83.62537 62 81.14022 63 79.08657
		 64 77.33842 65 75.82326 66 74.49127 67 73.30324 68 72.22542 69 71.2276 70 70.28248
		 71 69.36577 72 68.45652 73 67.6466 74 67.04943 75 66.67948 76 66.5524 77 66.5524;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "9D8E9A3D-4694-6F9E-1AB0-A4814742F307";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 74.68406 2 75.280200000000008 3 75.46197
		 4 74.75741 5 72.94554 6 71.08725 7 70.43935 8 71.3167 9 73.13701 10 75.17887 11 75.74882
		 12 72.662890000000019 13 63.76433 14 48.39692 15 32.36478 16 20.70458 17 15.890770000000002
		 18 20.70458 19 32.36478 20 48.39692 21 63.428190000000008 22 71.79835 23 74.09151
		 24 71.79835 25 63.428190000000008 26 48.39692 27 32.36478 28 20.70458 29 15.890770000000002
		 30 20.70458 31 32.36478 32 48.39692 33 63.428190000000008 34 71.79835 35 74.09151
		 36 71.79835 37 59.63168000000001 38 22.22819 39 -19.78431 40 -54.96544 41 -55.95803
		 42 -54.12811 43 -26.3208 44 4.78476 45 21.179 46 -2.42364 47 -7.41096 48 -10.32223
		 49 -12.23516 50 -14.610230000000001 51 -17.64211 52 -21.65007 53 -27.17722 54 -35.16567
		 55 -47.17042 56 -65.02968 57 -88.09329 58 -110.31188 59 -133.26545 60 -262.60832
		 61 -270.52442 62 -271.94917 63 -272.58965 64 -273.19004 65 -273.92036 66 -274.81776
		 67 -275.877 68 -277.07585 69 -278.38378 70 -279.76583 71 -281.18531000000007 72 -282.60645
		 73 -283.81438 74 -284.65103999999997 75 -285.14852 76 -285.31594000000007 77 -285.31594000000007;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "91B1C292-4E0B-32C6-5AF0-BA88BE6C3CCE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -52.43404 2 -56.54877 3 -52.359590000000004
		 4 -32.51829 5 -21.81849 6 -9.08525 7 -0.90238 8 -2.57416 9 -6.49798 10 -9.73222 11 -13.17893
		 12 -18.03387 13 -31.473680000000005 14 -46.50407 15 -43.62177 16 -32.82262 17 -27.20503
		 18 -32.82262 19 -43.62177 20 -46.50407 21 -33.22047 22 -23.2316 23 -21.77235 24 -23.2316
		 25 -33.22047 26 -46.50407 27 -43.62177 28 -32.82262 29 -27.20503 30 -32.82262 31 -43.62177
		 32 -46.50407 33 -33.22047 34 -23.2316 35 -21.77235 36 -23.2316 37 -47.13693 38 -43.62363
		 39 -13.62763 40 -0.02353 41 -0.0239 42 -0.02391 43 -5.70206 44 -15.493230000000002
		 45 -6.82673 46 -0.04175 47 -0.04205 48 -0.0422 49 -0.04229 50 -0.04238 51 -0.04247
		 52 -0.04256 53 -0.04263 54 -0.0427 55 -0.04276 56 -0.0428 57 -0.04283 58 -0.04285
		 59 -0.69535 60 -3.12713 61 -5.75657 62 -8.61354 63 -11.717830000000001 64 -15.074770000000001
		 65 -18.66983 66 -22.46488 67 -26.3982 68 -30.38985 69 -34.35174 70 -38.19964 71 -41.86283
		 72 -45.28795 73 -48.26333 74 -50.51918 75 -51.94137 76 -52.43404 77 -52.43404;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "9FB1A56B-476F-FEC1-4EB6-78B037F5704C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 57.90974 2 63.154900000000005 3 72.31549
		 4 75.97574 5 77.91482 6 79.46158 7 78.76103 8 75.57487 9 71.49285 10 68.22614 11 67.87415
		 12 71.6807 13 74.98101 14 71.35974 15 62.25271 16 52.17182 17 47.10407 18 52.17182
		 19 62.25271 20 71.35974 21 74.96316 22 72.4746 23 70.05623 24 72.4746 25 74.96316
		 26 71.35974 27 62.25271 28 52.17182 29 47.10407 30 52.17182 31 62.25271 32 71.35974
		 33 74.96316 34 72.4746 35 70.05623 36 72.4746 37 73.11443 38 54.0257 39 25.3503 40 0.35046
		 41 0.36776 42 0.36795 43 16.33125 44 36.51893 45 31.120780000000003 46 2.03085 47 1.9961399999999998
		 48 1.97559 49 1.9619599999999997 50 1.94699 51 1.9307799999999997 52 1.9134499999999999
		 53 1.8951499999999997 54 1.87604 55 1.8563100000000001 56 1.8361500000000002 57 1.8157799999999997
		 58 1.79541 59 8.33694 60 18.91571 61 26.07528 62 31.843310000000002 63 36.68819 64 40.8016
		 65 44.28406 66 47.20222 67 49.61315 68 51.57615 69 53.15779 70 54.43244 71 55.47978
		 72 56.38071 73 57.0941 74 57.56075 75 57.82396 76 57.90974 77 57.90974;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "6A8AFE3F-445C-AD18-A7B0-409405238CF3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 -83.1337 2 -82.2475 3 -67.86524 4 -41.04384
		 5 -26.94509 6 -11.09024 7 -1.28855 8 -3.5018 9 -9.17651 10 -14.455310000000003 11 -19.58683
		 12 -24.88499 13 -40.42248 14 -61.794650000000004 15 -66.94874 16 -61.815550000000009
		 17 -57.760479999999994 18 -61.815550000000009 19 -66.94874 20 -61.794650000000004
		 21 -42.58994 22 -31.42188 23 -30.75923 24 -31.42188 25 -42.58994 26 -61.794650000000004
		 27 -66.94874 28 -61.815550000000009 29 -57.760479999999994 30 -61.815550000000009
		 31 -66.94874 32 -61.794650000000004 33 -42.58994 34 -31.42188 35 -30.75923 36 -31.42188
		 37 -60.95953 38 -76.00742 39 -55.04903 40 -2.78363 41 -2.7814 42 -2.78138 43 -37.15472
		 44 -44.40091 45 -23.9414 46 -1.9361700000000002 47 -1.9719300000000002 48 -1.99252
		 49 -2.00594 50 -2.02047 51 -2.03597 52 -2.05226 53 -2.06917 54 -2.08651 55 -2.10408
		 56 -2.12169 57 -2.13915 58 -2.15627 59 -9.02464 60 -18.21862 61 -24.15706 62 -29.26511
		 63 -34.10299 64 -38.89496 65 -43.73345 66 -48.63487 67 -53.56262 68 -58.44295 69 -63.18074
		 70 -67.67512 71 -71.83174 72 -75.56893 73 -78.72757 74 -81.11346 75 -82.61431 76 -83.1337
		 77 -83.1337;
createNode animCurveTA -n "CTRL_Wrist_R_rotateX";
	rename -uid "36F384B9-4537-E054-0D17-699BC5B502C6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9 0 10 0
		 11 0 12 0 13 -3.016 14 -10.208 15 -18.792 16 -25.984 17 -29.000000000000004 18 -25.984
		 19 -18.792 20 -10.208 21 -3.016 22 0 23 0 24 0 25 -3.016 26 -10.208 27 -18.792 28 -25.984
		 29 -29.000000000000004 30 -25.984 31 -18.792 32 -10.208 33 -3.016 34 0 35 0 36 0
		 37 -3.016 38 -10.208 39 -18.792 40 -25.984 41 -29.000000000000004 42 -25.984 43 -18.792
		 44 -10.208 45 -3.016 46 0 47 0 48 0 49 0 50 0 51 0 52 0 53 0 54 0 55 0 56 0 57 0
		 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0
		 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Wrist_R_rotateY";
	rename -uid "82F5E947-4248-DDDE-45DA-13A50426298A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 1.8148100000000003 3 5.18519 4 7 5 6.8040000000000012
		 6 6.272 7 5.488 8 4.536 9 3.5 10 2.464 11 1.512 12 0.728 13 0.196 14 0 15 0 16 0
		 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0
		 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0 43 0 44 0 45 0 46 0 47 0 48 0 49 0 50 0
		 51 0 52 0 53 0 54 0 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0;
createNode animCurveTA -n "CTRL_Wrist_R_rotateZ";
	rename -uid "D97B46C3-474A-3295-3F57-90A629E26482";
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
	rename -uid "F2514D1C-4DCB-A74E-76E8-8A8161F756B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "E9930A8A-4D70-7E25-D3AF-B8B945CD1B98";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "620CA490-4A28-283E-59CE-3DB09CCEA468";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 6.16 77 6.16;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "8CFFCD48-4611-0CB3-E839-16BA6EEB97C6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "93BDF826-401A-02BB-9DCC-8891A8614D4C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "AA512CB5-40F3-5299-8F00-02B968D5C2A9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 8.12 77 8.12;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "6D30C68E-4FBC-8D4E-B5C6-B981A49D1DBC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "4F9EC9C2-4A0B-5A43-7BC7-429CD47897C9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "1865A16A-4612-D337-F579-9288397BB20D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 8.12 77 8.12;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "22E924BC-4915-DD9E-F64B-E3B815C7E7E0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "528543F4-407B-538F-F2C4-60B0D4A99D21";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "E081B726-424C-DF62-52D4-4FBA88A36790";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 6.16 77 6.16;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "D754817D-42F3-CA51-C9FF-629FEAA45DB9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "7C904DE1-47A5-B43C-46B1-E9BEBA94809F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "E6EE2587-41AF-7731-DD5A-6AA2C27B5A2C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 8.12 77 8.12;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "5E3944AE-4908-B387-2B60-FF939766C257";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "9699AF92-4BE2-FBED-7B66-B1B6AEC73449";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "EBCA78DF-442B-E365-E0C7-0987A85D6111";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 8.12 77 8.12;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "5DC1A8F2-4B3E-6111-D3E9-E0B8C37CCF49";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "8F78A2DF-40A5-3E1B-BD9C-2C8A16199AF8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "97221131-4643-B10D-2E3B-6287B391D6A9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 6.16 77 6.16;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "3BF15809-49E1-81AF-79E4-528C5A23AA0D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "69FFFDC8-48EC-BDE5-4634-A392B241C0BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "1400ED66-4400-F805-269E-56B6F0861978";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 8.12 77 8.12;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "9178BEFF-4A6B-CBCB-8481-798C3798AF5D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "7F4D38C1-4821-45A6-CFF8-6CB6ACC318A9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "CE820DCF-4D63-94C9-1D21-DA9441777D4A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 8.12 77 8.12;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "D0D5BAC7-43BA-3B66-3079-66BA24F46E84";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "CD7EB05A-45FD-F465-DF21-D6950436754B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "4A62A5B4-47E1-5F0A-53FF-DE8570276DBB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 6.16 77 6.16;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "34D8AB4B-4252-85C1-9FB8-908F9253597C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "462E846B-48E0-8F3D-88A1-4D8B45A7BEE9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "0A330B86-4564-F605-64B7-3899CE612C2D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 8.12 77 8.12;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "350F7179-43AD-6255-2D2F-D0AEAF364BA1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "3CD0AB12-42F0-287E-7D21-629D1234784A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 77 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "397402E7-47CE-7093-76DC-66A33625F6CC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 8.12 77 8.12;
createNode animCurveTA -n "CTRL_Curl_R_rotateX";
	rename -uid "005A1452-4D9E-1B83-633F-4383BBA25615";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9 0 10 0
		 11 0 12 0 13 0 14 0 15 0 16 0 17 0 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0
		 28 0 29 0 30 0 31 0 32 0 33 0 34 0 35 0 36 0 37 0 38 0 39 0 40 0 41 0 42 0.55394
		 43 1.9825100000000002 44 3.93586 45 6.06414 46 8.01749 47 9.446060000000001 48 10
		 49 9.96265 50 9.85423 51 9.68021 52 9.446060000000001 53 9.1572500000000012 54 8.81924
		 55 8.4375 56 8.01749 57 7.5646900000000006 58 7.08455 59 6.58254 60 6.06414 61 5.5348
		 62 5 63 4.4652 64 3.93586 65 3.41746 66 2.91545 67 2.43531 68 1.9825100000000002
		 69 1.5625 70 1.18076 71 0.84275 72 0.55394 73 0.31979 74 0.14577 75 0.03735 76 0
		 77 0;
createNode animCurveTA -n "CTRL_Curl_R_rotateY";
	rename -uid "57BC4A93-4BE2-93EE-0EC3-CFA1F7D84AC8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0.46200000000000008 3 1.716 4 3.5640000000000005
		 5 5.808 6 8.25 7 9.9744 8 10.507200000000001 9 10.3128 10 9.8556 11 9.6 12 10.3176
		 13 12.7464 14 16.5 15 20.2536 16 22.6824 17 23.4 18 22.6824 19 20.2536 20 16.5 21 12.7464
		 22 10.3176 23 9.6 24 10.3176 25 12.7464 26 16.5 27 20.2536 28 22.6824 29 23.4 30 22.6824
		 31 20.2536 32 16.5 33 12.7464 34 10.3176 35 9.6 36 10.3176 37 12.7464 38 16.5 39 20.2536
		 40 22.6824 41 23.4 42 22.6824 43 20.9712 44 18.9288 45 17.15597 46 16.259480000000003
		 47 15.97235 48 15.58601 49 15.109469999999998 50 14.55175 51 13.92188 52 13.228860000000001
		 53 12.48173 54 11.6895 55 10.8612 56 10.00583 57 9.13243 58 8.25 59 7.36757 60 6.49417
		 61 5.6388 62 4.8105 63 4.01827 64 3.27114 65 2.57812 66 1.9482500000000003 67 1.39053
		 68 0.91399 69 0.52765 70 0.24052000000000004 71 0.06163 72 0 73 0 74 0 75 0 76 0
		 77 0;
createNode animCurveTA -n "CTRL_Curl_R_rotateZ";
	rename -uid "FC79589A-44B0-40C0-AD24-3C9CB3462D7F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 77 ".ktv[0:76]"  1 0 2 0 3 -0.364 4 -1.30943 5 -2.464 6 -3.03109
		 7 -2.268 8 0 9 3.136 10 5.89244 11 7 12 6.06218 13 3.5 14 0 15 -3.5 16 -6.06218 17 -7
		 18 -6.06218 19 -3.5 20 0 21 3.5 22 6.06218 23 7 24 6.06218 25 3.5 26 0 27 -3.5 28 -6.06218
		 29 -7 30 -6.06218 31 -3.5 32 0 33 3.5 34 6.06218 35 7 36 6.06218 37 3.5 38 0 39 -3.5
		 40 -6.06218 41 -7 42 -6.06218 43 -3.5 44 0 45 3.48693 46 5.97381 47 6.77615 48 5.72637
		 49 3.20504 50 0 51 -2.95312 52 -4.86035 53 -5.29528 54 -4.29478 55 -2.30389 56 0
		 57 1.9371800000000001 58 3.03109 59 3.12564 60 2.38599 61 1.19611 62 0 63 -0.85236
		 64 -1.20183 65 -1.09375 66 -0.7158 67 -0.29496 68 0 69 0.11193 70 0.08837 71 0.02615
		 72 0 73 0 74 0 75 0 76 0 77 0;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "AB0163A0-4E13-2CB2-0817-279290BB4CB8";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "67446FF4-40F2-A2DE-A385-C293ACCA8506";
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
connectAttr "CTRL_Curl_L_rotateX.o" "FRN.phl[103]";
connectAttr "CTRL_Curl_L_rotateY.o" "FRN.phl[104]";
connectAttr "CTRL_Curl_L_rotateZ.o" "FRN.phl[105]";
connectAttr "CTRL_Curl_R_rotateX.o" "FRN.phl[106]";
connectAttr "CTRL_Curl_R_rotateY.o" "FRN.phl[107]";
connectAttr "CTRL_Curl_R_rotateZ.o" "FRN.phl[108]";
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
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"FRN\" \"\" \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/TaoXi.ma\" 2694740858 \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/TaoXi.ma\" \"FileRef\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of TaoXi.ma

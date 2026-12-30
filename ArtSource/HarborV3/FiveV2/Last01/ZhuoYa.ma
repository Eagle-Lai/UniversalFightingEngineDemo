//Maya ASCII 2025 scene
//Name: ZhuoYa.ma
//Last modified: Tue, Dec 29, 2026 07:41:59 PM
//Codeset: 936
file -rdi 1 -ns "F" -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ZhuoYa.ma";
file -r -ns "F" -dr 1 -rfn "FRN" -typ "mayaAscii" "D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ZhuoYa.ma";
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "D2890102-4985-C33D-2F33-59BFFEA76CF7";
createNode transform -s -n "persp";
	rename -uid "0BAF37EA-4EDC-54B4-F1A5-31A9461E6131";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "1FE5A8F9-4BB1-772A-07C0-7DAC893AFCC9";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "81874E07-47E6-6D8E-F815-18B63C850D29";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "E75F4EF7-4D8E-795A-1D19-8EBE62F5EDC5";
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
	rename -uid "E54EAD28-4CCE-05A7-52A6-77832F0CF894";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "CC095EF1-40D8-089E-8843-C8947F7D2192";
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
	rename -uid "6DEC6D77-4057-6BD6-0514-BFA069B28A54";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "2D33CF77-441F-686E-F219-618599E31B1F";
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
	rename -uid "8D73D4E7-4FC0-640E-5254-DA979B62FD67";
	setAttr -s 12 ".lnk";
	setAttr -s 12 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "935B2F2A-44D9-EB07-ABDC-4A8175326049";
createNode displayLayer -n "defaultLayer";
	rename -uid "15E9A200-4916-0CEB-E103-8CBC4B35FEE7";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "48371608-49CA-3429-ADC4-B29C5658ED83";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "70C704DF-4A09-5A67-29A2-E58F998AB6CA";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "455FCA3B-48A4-678A-3E54-BDBC9D51FAFB";
	setAttr -s 147 ".phl";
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
	setAttr ".phl[127]" 0;
	setAttr ".phl[128]" 0;
	setAttr ".phl[129]" 0;
	setAttr ".phl[130]" 0;
	setAttr ".phl[131]" 0;
	setAttr ".phl[132]" 0;
	setAttr ".phl[133]" 0;
	setAttr ".phl[134]" 0;
	setAttr ".phl[135]" 0;
	setAttr ".phl[136]" 0;
	setAttr ".phl[137]" 0;
	setAttr ".phl[138]" 0;
	setAttr ".phl[139]" 0;
	setAttr ".phl[140]" 0;
	setAttr ".phl[141]" 0;
	setAttr ".phl[142]" 0;
	setAttr ".phl[143]" 0;
	setAttr ".phl[144]" 0;
	setAttr ".phl[145]" 0;
	setAttr ".phl[146]" 0;
	setAttr ".phl[147]" 0;
	setAttr ".ed" -type "dataReferenceEdits" 
		"FRN"
		"FRN" 0
		"FRN" 148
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
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Jaw|F:CTRL_Jaw.rotateX" 
		"FRN.placeHolderList[103]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Jaw|F:CTRL_Jaw.rotateY" 
		"FRN.placeHolderList[104]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Jaw|F:CTRL_Jaw.rotateZ" 
		"FRN.placeHolderList[105]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0.rotateX" 
		"FRN.placeHolderList[106]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0.rotateY" 
		"FRN.placeHolderList[107]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0.rotateZ" 
		"FRN.placeHolderList[108]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1.rotateX" 
		"FRN.placeHolderList[109]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1.rotateY" 
		"FRN.placeHolderList[110]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1.rotateZ" 
		"FRN.placeHolderList[111]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2.rotateX" 
		"FRN.placeHolderList[112]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2.rotateY" 
		"FRN.placeHolderList[113]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2.rotateZ" 
		"FRN.placeHolderList[114]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3.rotateX" 
		"FRN.placeHolderList[115]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3.rotateY" 
		"FRN.placeHolderList[116]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3.rotateZ" 
		"FRN.placeHolderList[117]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4.rotateX" 
		"FRN.placeHolderList[118]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4.rotateY" 
		"FRN.placeHolderList[119]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4.rotateZ" 
		"FRN.placeHolderList[120]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5.rotateX" 
		"FRN.placeHolderList[121]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5.rotateY" 
		"FRN.placeHolderList[122]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5.rotateZ" 
		"FRN.placeHolderList[123]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6.rotateX" 
		"FRN.placeHolderList[124]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6.rotateY" 
		"FRN.placeHolderList[125]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6.rotateZ" 
		"FRN.placeHolderList[126]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6|F:Space_Tail7|F:CTRL_Tail7.rotateX" 
		"FRN.placeHolderList[127]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6|F:Space_Tail7|F:CTRL_Tail7.rotateY" 
		"FRN.placeHolderList[128]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Tail0|F:CTRL_Tail0|F:Space_Tail1|F:CTRL_Tail1|F:Space_Tail2|F:CTRL_Tail2|F:Space_Tail3|F:CTRL_Tail3|F:Space_Tail4|F:CTRL_Tail4|F:Space_Tail5|F:CTRL_Tail5|F:Space_Tail6|F:CTRL_Tail6|F:Space_Tail7|F:CTRL_Tail7.rotateZ" 
		"FRN.placeHolderList[129]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateX" 
		"FRN.placeHolderList[130]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateY" 
		"FRN.placeHolderList[131]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateZ" 
		"FRN.placeHolderList[132]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateX" 
		"FRN.placeHolderList[133]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateY" 
		"FRN.placeHolderList[134]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateZ" 
		"FRN.placeHolderList[135]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateX" 
		"FRN.placeHolderList[136]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateY" 
		"FRN.placeHolderList[137]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateZ" 
		"FRN.placeHolderList[138]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateX" 
		"FRN.placeHolderList[139]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateY" 
		"FRN.placeHolderList[140]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateZ" 
		"FRN.placeHolderList[141]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateX" 
		"FRN.placeHolderList[142]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateY" 
		"FRN.placeHolderList[143]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateZ" 
		"FRN.placeHolderList[144]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateX" 
		"FRN.placeHolderList[145]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateY" 
		"FRN.placeHolderList[146]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateZ" 
		"FRN.placeHolderList[147]" "";
lockNode -l 1 ;
createNode animCurveTA -n "CTRL_Hip_rotateX";
	rename -uid "B59B9EB4-41F1-F569-E01B-CD9108F27FE3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "67E8E116-472D-DF08-309E-9E9B9BC729F7";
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
	rename -uid "4416971A-4C5B-BB3D-B797-3DA5E6AABC7E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "6E262EA6-4964-5C48-1E33-E3AF4E1CAA9E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 7 2 7 3 7 4 7 5 6.72565 6 5.9904 7 4.92593
		 8 3.6639199999999996 9 2.33608 10 1.07407 11 0.0096000000000000009 12 -0.72565 13 -1
		 14 -0.65625 15 0.25 16 1.53125 17 3.0000000000000004 18 4.46875 19 5.75 20 6.65625
		 21 7 22 6.40741 23 4.92593 24 3.0000000000000004 25 1.07407 26 -0.40741 27 -1 28 -0.40741
		 29 1.07407 30 3.0000000000000004 31 4.92593 32 6.40741 33 7 34 6.72565 35 5.9904
		 36 4.92593 37 3.6639199999999996 38 2.33608 39 1.07407 40 0.0096000000000000009 41 -0.72565
		 42 -1 43 -0.86527 44 -0.49021 45 0.08147 46 0.8061 47 1.63996 48 2.53937 49 3.46063
		 50 4.36004 51 5.1939 52 5.91853 53 6.49021 54 6.86527 55 7 56 7 57 7 58 7 59 7 60 7
		 61 7 62 7 63 7 64 7 65 7 66 7 67 7 68 7 69 7 70 7 71 7 72 7 73 7 74 7 75 7 76 7 77 7
		 78 7;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "4F02AA9F-45DB-D49C-76EE-CD855707977D";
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
	rename -uid "2343283A-4365-E7BB-DA61-C4910E5540CD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "EFC0FB1A-4393-8DB5-CC31-10B25BB98D61";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -7.7790399999999993 2 -7.7790399999999993
		 3 -7.7790399999999993 4 -7.7790399999999993 5 -7.90008 6 -8.22406 7 -8.69221 8 -9.33579
		 9 -10.05408 10 -10.61176 11 -10.849190000000002 12 -10.85978 13 -10.93481 14 -11.02598
		 15 -10.74065 16 -10.0498 17 -9.21159 18 -8.39677 19 -7.70961 20 -7.36997 21 -7.7790399999999993
		 22 -9.11015 23 -10.41279 24 -10.80418 25 -10.75888 26 -10.95924 27 -11.28742 28 -11.0629
		 29 -10.26342 30 -9.20309 31 -8.15972 32 -7.50019 33 -7.7790399999999993 34 -9.02142
		 35 -10.30662 36 -10.75895 37 -10.53151 38 -10.22257 39 -10.38017 40 -10.84498 41 -11.246300000000002
		 42 -11.39897 43 -11.32255 44 -11.11072 45 -10.80927 46 -10.47998 47 -10.13256 48 -9.73884
		 49 -9.33522 50 -8.94071 51 -8.57444 52 -8.2557 53 -8.00388 54 -7.83849 55 -7.7790399999999993
		 56 -7.7790399999999993 57 -7.7790399999999993 58 -7.7790399999999993 59 -7.7790399999999993
		 60 -7.7790399999999993 61 -7.7790399999999993 62 -7.7790399999999993 63 -7.7790399999999993
		 64 -7.7790399999999993 65 -7.7790399999999993 66 -7.7790399999999993 67 -7.7790399999999993
		 68 -7.7790399999999993 69 -7.7790399999999993 70 -7.7790399999999993 71 -7.7790399999999993
		 72 -7.7790399999999993 73 -7.7790399999999993 74 -7.7790399999999993 75 -7.7790399999999993
		 76 -7.7790399999999993 77 -7.7790399999999993 78 -7.7790399999999993;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "7942C9B0-43DD-C52C-9056-6595EF21F3EF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 25.79189 2 25.79189 3 25.79189 4 25.79189
		 5 25.80785 6 25.8475 7 25.89683 8 28.37021 9 34.2044 10 41.1544 11 46.9664 12 49.39464
		 13 46.95705 14 38.72659 15 25.99973 16 13.26557 17 5.02668 18 2.59209 19 5.00821
		 20 13.17933 21 25.79189 22 38.44314 23 46.74021 24 49.30847 25 46.95562 26 38.72844
		 27 25.99574 28 13.270060000000003 29 5.03271 30 2.59643 31 5.01496 32 13.18601 33 25.79189
		 34 38.41407 35 46.63232 36 49.15372 37 46.84111 38 38.69142 39 25.99509 40 13.2704
		 41 5.0332 42 2.5996 43 5.03302 44 10.8364 45 17.76318 46 23.56393 47 25.98855 48 25.97256
		 49 25.949050000000003 50 25.91916 51 25.88531 52 25.85113 53 25.82104 54 25.7998
		 55 25.79189 56 25.79189 57 25.79189 58 25.79189 59 25.79189 60 25.79189 61 25.79189
		 62 25.79189 63 25.79189 64 25.79189 65 25.79189 66 25.79189 67 25.79189 68 25.79189
		 69 25.79189 70 25.79189 71 25.79189 72 25.79189 73 25.79189 74 25.79189 75 25.79189
		 76 25.79189 77 25.79189 78 25.79189;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "96C078AF-4004-68D6-F33A-78B7F3D70073";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -3.4016400000000004 2 -3.4016400000000004
		 3 -3.4016400000000004 4 -3.4016400000000004 5 -3.26924 6 -2.91388 7 -2.3981700000000004
		 8 -1.9817099999999999 9 -1.58894 10 -0.93892 11 -0.01028 12 0.84655 13 1.07093 14 0.52629000000000015
		 15 -0.12193 16 -0.36109 17 -0.26412 18 -0.20272000000000004 19 -0.50559 20 -1.56592
		 21 -3.4016400000000004 22 -5.11441 23 -5.25492 24 -3.49422 25 -1.15023 26 0.32673
		 27 0.4877 28 0.09608 29 -0.0946 30 -0.13617 31 -0.43333 32 -1.50766 33 -3.4016400000000004
		 34 -5.36585 35 -6.37821 36 -5.72101 37 -3.91568 38 -1.8723500000000002 39 -0.52382
		 40 -0.00226 41 0.06391 42 0.04541 43 0.07621 44 0.09384 45 -0.0261 46 -0.3516 47 -0.7997
		 48 -1.2379400000000003 49 -1.68635 50 -2.12351 51 -2.52812 52 -2.8791 53 -3.15553
		 54 -3.33663 55 -3.4016400000000004 56 -3.4016400000000004 57 -3.4016400000000004
		 58 -3.4016400000000004 59 -3.4016400000000004 60 -3.4016400000000004 61 -3.4016400000000004
		 62 -3.4016400000000004 63 -3.4016400000000004 64 -3.4016400000000004 65 -3.4016400000000004
		 66 -3.4016400000000004 67 -3.4016400000000004 68 -3.4016400000000004 69 -3.4016400000000004
		 70 -3.4016400000000004 71 -3.4016400000000004 72 -3.4016400000000004 73 -3.4016400000000004
		 74 -3.4016400000000004 75 -3.4016400000000004 76 -3.4016400000000004 77 -3.4016400000000004
		 78 -3.4016400000000004;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "9866B830-4DDD-D360-988A-C7A5F95F20D2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "3DC9A1F9-4436-FFC1-EE46-9AB669303127";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -17.42222 2 -19.68066 3 -23.8749 4 -26.13333
		 5 -25.72468 6 -24.61694 7 -22.98739 8 -21.01336 9 -18.87214 10 -16.74103 11 -14.79734
		 12 -13.21837 13 -12.18142 14 -11.88292 15 -12.35972 16 -14.67959 17 -19.02169 18 -23.99098
		 19 -28.19246 20 -30.23108 21 -28.44722 22 -22.54815 23 -14.53796 24 -7.92222 25 -3.34815
		 26 0.17037 27 1.57778 28 -1.18856 29 -7.94761 30 -16.38942 31 -24.20403 32 -29.08148
		 33 -28.44722 34 -22.6524 35 -14.66828 36 -7.57037 37 -1.57586 38 4.73141 39 10.72593
		 40 15.78217 41 19.27462 42 20.57778 43 19.93781 44 18.15629 45 15.44077 46 11.99881
		 47 7.44048 48 1.56707 49 -5.12708 50 -12.14763 51 -19.00024 52 -25.19057 53 -30.22427
		 54 -33.60701 55 -34.84444 56 -34.55103 57 -33.73424 58 -32.48923 59 -30.91116 60 -29.09519
		 61 -27.13648 62 -25.13019 63 -23.17148 64 -21.3555 65 -19.77743 66 -18.53242 67 -17.71563
		 68 -17.42222 69 -17.42222 70 -17.42222 71 -17.42222 72 -17.42222 73 -17.42222 74 -17.42222
		 75 -17.42222 76 -17.42222 77 -17.42222 78 -17.42222;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "CED7E92B-4B61-9CD2-458F-8C8E640E4895";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 0.30864 6 1.1358 7 2.33333
		 8 3.75309 9 5.24691 10 6.66667 11 7.8642 12 8.69136 13 9 14 8.61328 15 7.59375 16 6.15234
		 17 4.5 18 2.84766 19 1.40625 20 0.38672 21 0 22 0.66667 23 2.33333 24 4.5 25 6.66667
		 26 8.33333 27 9 28 8.33333 29 6.66667 30 4.5 31 2.33333 32 0.66667 33 0 34 0.30864
		 35 1.1358 36 2.33333 37 3.75309 38 5.24691 39 6.66667 40 7.8642 41 8.69136 42 9 43 8.84843
		 44 8.42649 45 7.78334 46 6.96814 47 6.03004 48 5.01821 49 3.98179 50 2.96996 51 2.03186
		 52 1.21666 53 0.57351 54 0.15157 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0
		 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "26756C59-4CB1-7E56-1F77-BCB75CB94C02";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -39.462230000000005 2 -41.70852 3 -45.645980000000009
		 4 -47.67746 5 -47.32722 6 -46.37243 7 -44.95486 8 -42.48348 9 -38.77096 10 -34.58445
		 11 -30.830320000000004 12 -28.5899 13 -28.63401 14 -31.2095 15 -35.41868 16 -40.90052
		 17 -47.08121 18 -52.386060000000008 19 -55.63231 20 -55.15288 21 -49.71526 22 -42.25519
		 23 -36.89216 24 -35.82696 25 -38.10342 26 -42.26476 27 -47.16535 28 -51.83876 29 -55.7934
		 30 -58.17155 31 -58.56394 32 -55.95829 33 -49.71526 34 -42.44622 35 -37.69511 36 -37.73093
		 37 -41.64547 38 -48.01391 39 -55.8356 40 -63.01556 41 -67.77363 42 -69.35209 43 -68.17973
		 44 -65.21729 45 -61.31664 46 -57.38588 47 -54.87469 48 -53.89718 49 -53.46854 50 -53.46159
		 51 -53.74805 52 -54.19833 53 -54.682110000000009 54 -55.06858 55 -55.22656 56 -54.97537
		 57 -54.27601 58 -53.20887 59 -51.85187 60 -50.27989 61 -48.5655 62 -46.78114 63 -45.0024
		 64 -43.31181 65 -41.80248 66 -40.57998 67 -39.76039 68 -39.462230000000005 69 -39.462230000000005
		 70 -39.462230000000005 71 -39.462230000000005 72 -39.462230000000005 73 -39.462230000000005
		 74 -39.462230000000005 75 -39.462230000000005 76 -39.462230000000005 77 -39.462230000000005
		 78 -39.462230000000005;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "A5767ABD-4F66-DADB-39F1-F0817F9571FA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 22.93786 2 23.44359 3 24.4101 4 24.94637
		 5 24.87979 6 24.69968 7 24.43655 8 25.47368 9 28.35866 10 31.8624 11 34.76584 12 35.87318
		 13 34.38789 14 29.76073 15 22.64532 16 15.814200000000001 17 12.00519 18 11.70897
		 19 14.01291 20 18.99494 21 25.50817 22 31.65804 23 35.64696 24 37.04407 25 36.174050000000008
		 26 32.0856 27 25.31753 28 18.48568 29 14.30647 30 13.34273 31 14.87726 32 19.23425
		 33 25.50817 34 31.676689999999997 35 35.74194 36 37.31902 37 36.79798 38 33.28526
		 39 27.417 40 21.50605 41 17.80204 42 16.77901 43 17.93881 44 20.66855 45 23.84587
		 46 26.33159 47 27.11245 48 26.80083 49 26.6568 50 26.64003 51 26.71248 52 26.83658
		 53 26.97419 54 27.08611 55 27.13234 56 27.05541 57 26.84256 58 26.52166 59 26.12093
		 60 25.66783 61 25.18835 62 24.70674 63 24.2454 64 23.82513 65 23.46548 66 23.18524
		 67 23.00302 68 22.93786 69 22.93786 70 22.93786 71 22.93786 72 22.93786 73 22.93786
		 74 22.93786 75 22.93786 76 22.93786 77 22.93786 78 22.93786;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "537914FB-4BA5-7E30-318B-49AAEEFF8F30";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 16.622840000000004 2 17.55469 3 19.14349
		 4 19.93646 5 19.87838 6 19.71746 7 19.47268 8 19.45703 9 19.872200000000003 10 20.55609
		 11 21.18767 12 21.24592 13 20.38607 14 18.71968 15 16.99645 16 16.38491 17 16.96526
		 18 18.00322 19 19.03746 20 19.99943 21 20.71025 22 21.35348 23 22.04949 24 22.99283
		 25 23.66899 26 22.8446 27 21.16618 28 19.94381 29 19.598130000000005 30 19.68265
		 31 19.89237 32 20.25503 33 20.71025 34 21.33377 35 22.04051 36 23.15876 37 24.238370000000003
		 38 24.01513 39 23.09718 40 22.42041 41 22.20785 42 22.20482 43 22.2992 44 22.54444
		 45 22.85151 46 22.99115 47 22.75842 48 22.39227 49 22.20806 50 22.17008 51 22.23656
		 52 22.36335 53 22.50635 54 22.62269 55 22.67067 56 22.58615 57 22.3482 58 21.97788
		 59 21.49509 60 20.92042 61 20.27649 62 19.58909 63 18.88819 64 18.20911 65 17.5933
		 66 17.08857 67 16.74745 68 16.622840000000004 69 16.622840000000004 70 16.622840000000004
		 71 16.622840000000004 72 16.622840000000004 73 16.622840000000004 74 16.622840000000004
		 75 16.622840000000004 76 16.622840000000004 77 16.622840000000004 78 16.622840000000004;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "A6B75078-4347-7899-3B7C-3A8A0CA50471";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 59.955419999999989 2 64.46745 3 72.2428
		 4 76.18711 5 76.02128 6 75.53341 7 74.725220000000007 8 73.73918 9 72.58312 10 71.14207
		 11 69.45284 12 67.68628 13 66.05884 14 64.67485 15 63.54928 16 65.10694 17 69.95116
		 18 75.68014 19 80.37762 20 82.622 21 80.09549 22 75.01637 23 71.83993 24 74.08584
		 25 79.71929 26 83.62827 27 84.63607 28 84.40628 29 84.89499 30 85.44688 31 85.34872
		 32 84.05191 33 80.09549 34 74.79984 35 71.43659 36 74.11132 37 81.158770000000018
		 38 87.82226 39 93.34905 40 97.43775 41 100.11637 42 101.1528 43 100.78818 44 99.62392
		 45 97.54591 46 94.485560000000021 47 91.39781 48 89.303030000000021 49 88.22218 50 87.93677
		 51 88.21773 52 88.83256 53 89.55064 54 90.14539 55 90.39326 56 89.93362 57 88.64864
		 58 86.67344 59 84.1379 60 81.16946 61 77.89641 62 74.45259 63 70.98354 64 67.65397
		 65 64.65496 66 62.20757 67 60.55754 68 59.955419999999989 69 59.955419999999989 70 59.955419999999989
		 71 59.955419999999989 72 59.955419999999989 73 59.955419999999989 74 59.955419999999989
		 75 59.955419999999989 76 59.955419999999989 77 59.955419999999989 78 59.955419999999989;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "D1A913A7-406D-8EE1-E447-B9B95F681D4A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 13.14106 2 14.657879999999999 3 17.28322
		 4 18.59493 5 18.49854 6 18.23146 7 17.82551 8 17.28403 9 16.62079 10 15.8915 11 15.17536
		 12 14.565450000000002 13 14.13197 14 13.90113 15 13.83113 16 14.630590000000002 17 16.53301
		 18 18.74374 19 20.51608 20 21.15496 21 19.86382 22 17.70158 23 16.34177 24 16.81032
		 25 18.35521 26 19.6329 27 20.39668 28 20.89088 29 21.50872 30 22.02617 31 22.17936
		 32 21.62152 33 19.86382 34 17.67422 35 16.3283 36 17.03367 37 19.14098 38 21.33729
		 39 23.50446 40 25.34015 41 26.525760000000002 42 26.9279 43 26.68226 44 26.01826
		 45 25.05797 46 23.94046 47 23.02324 48 22.48912 49 22.21839 50 22.16815 51 22.2775
		 52 22.47822 53 22.70154 54 22.88152 55 22.95532 56 22.8277 57 22.46497 58 21.89128
		 59 21.12914 60 20.20529 61 19.15446 62 18.02114 63 16.86009 64 15.735790000000001
		 65 14.72125 66 13.89591 67 13.34231 68 13.14106 69 13.14106 70 13.14106 71 13.14106
		 72 13.14106 73 13.14106 74 13.14106 75 13.14106 76 13.14106 77 13.14106 78 13.14106;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "FDD9E93E-404A-55C8-846E-FBA7D710E866";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -16.03097 2 -16.50761 3 -16.98721 4 -17.05748
		 5 -17.00754 6 -16.87775 7 -16.69935 8 -16.41348 9 -16.02376 10 -15.631670000000002
		 11 -15.317450000000001 12 -15.14422 13 -15.143210000000002 14 -15.332250000000002
		 15 -15.660600000000002 16 -16.21518 17 -16.91956 18 -17.43087 19 -17.61852 20 -17.4362
		 21 -17.00841 22 -16.43944 23 -15.948730000000001 24 -15.70325 25 -15.473850000000002
		 26 -15.462919999999999 27 -15.89298 28 -16.48506 29 -16.93597 30 -17.25239 31 -17.445330000000002
		 32 -17.37349 33 -17.00841 34 -16.48815 35 -16.08274 36 -15.96713 37 -15.82186 38 -15.689270000000002
		 39 -15.724210000000001 40 -15.820450000000001 41 -15.80224 42 -15.737139999999998
		 43 -15.678400000000002 44 -15.576280000000002 45 -15.545910000000001 46 -15.69886
		 47 -15.995449999999998 48 -16.26149 49 -16.39962 50 -16.45635 51 -16.45849 52 -16.42442
		 53 -16.37199 54 -16.32237 55 -16.300160000000005 56 -16.34985 57 -16.47977 58 -16.65367
		 59 -16.83117 60 -16.973940000000002 61 -17.0507 62 -17.04126 63 -16.93986 64 -16.75772
		 65 -16.52434 66 -16.2865 67 -16.10268 68 -16.03097 69 -16.03097 70 -16.03097 71 -16.03097
		 72 -16.03097 73 -16.03097 74 -16.03097 75 -16.03097 76 -16.03097 77 -16.03097 78 -16.03097;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "047DFC51-4189-9BB6-AEF6-CAAB632E2497";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -15.96968 2 -17.9981 3 -21.34424 4 -22.9564
		 5 -23.1501 6 -23.64503 7 -24.30185 8 -25.22321 9 -26.36905 10 -27.423070000000003
		 11 -28.09646 12 -28.11639 13 -27.32256 14 -25.63017 15 -23.35943 16 -22.19285 17 -22.65967
		 18 -23.64232 19 -24.39827 20 -24.84176 21 -24.4883 22 -23.85544 23 -24.06004 24 -26.33966
		 25 -29.64502 26 -31.35928 27 -31.016640000000002 28 -29.66398 29 -28.46414 30 -27.33777
		 31 -26.22844 32 -25.37148 33 -24.4883 34 -23.4722 35 -22.890250000000005 36 -24.415610000000004
		 37 -27.272820000000003 38 -29.20233 39 -30.09839 40 -30.40839 41 -30.57977 42 -30.686220000000002
		 43 -30.76615 44 -30.879849999999998 45 -30.805959999999995 46 -30.283449999999995
		 47 -29.368230000000004 48 -28.5169 49 -27.99765 50 -27.75584 51 -27.720100000000002
		 52 -27.81384 53 -27.96293 54 -28.09901 55 -28.15837 56 -28.00721 57 -27.577910000000003
		 58 -26.89932 59 -25.9965 60 -24.89687 61 -23.63481 62 -22.25522 63 -20.81669 64 -19.39417
		 65 -18.08113 66 -16.98927 67 -16.2436 68 -15.96968 69 -15.96968 70 -15.96968 71 -15.96968
		 72 -15.96968 73 -15.96968 74 -15.96968 75 -15.96968 76 -15.96968 77 -15.96968 78 -15.96968;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "C9FA35B3-4685-7A81-44F5-069952288E70";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 7.44521 2 7.37013 3 7.2152999999999992
		 4 7.11696 5 7.05043 6 6.87649 7 6.63591 8 5.22942 9 2.28389 10 -1.10398 11 -3.8844999999999996
		 12 -5.0446 13 -3.9152899999999997 14 -0.03887 15 6.02058 16 12.08796 17 16.03708
		 18 17.35208 19 16.47307 20 12.84939 21 7.00077 22 0.98892 23 -3.0226 24 -4.44023
		 25 -3.71545 26 -0.27206 27 5.42681 28 11.36075 29 15.396650000000001 30 16.92605
		 31 16.26533 32 12.79218 33 7.00077 34 1.06155 35 -2.8215 36 -4.08583 37 -3.19207
		 38 0.39245 39 6.08497 40 11.79053 41 15.42751 42 16.46986 43 15.36427 44 12.74212
		 45 9.6526 46 7.15408 47 6.23905 48 6.40473 49 6.50653 50 6.56409 51 6.59021 52 6.59458
		 53 6.58595 54 6.57347 55 6.56703 56 6.5913700000000013 57 6.6566 58 6.74922 59 6.85575
		 60 6.96493 61 7.06871 62 7.16228 63 7.24343 64 7.31162 65 7.36683 66 7.40863 67 7.43557
		 68 7.44521 69 7.44521 70 7.44521 71 7.44521 72 7.44521 73 7.44521 74 7.44521 75 7.44521
		 76 7.44521 77 7.44521 78 7.44521;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "B2A7CC59-4B37-95B8-3814-388303A180EA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 3.32436 2 3.65763 3 4.17123 4 4.39775
		 5 4.36155 6 4.26364 7 4.11963 8 4.30644 9 5.0284600000000008 10 5.97746 11 6.76558
		 12 6.97452 13 6.36103 14 4.8885 15 2.98711 16 1.51205 17 0.7585 18 0.7458 19 1.40201
		 20 2.82566 21 4.59641 22 5.93089 23 6.69717 24 7.40168 25 7.76991 26 6.71269 27 4.40119
		 28 2.08368 29 0.77526 30 0.64091 31 1.35915 32 2.83911 33 4.59641 34 5.91142 35 6.58359
		 36 7.2330700000000006 37 7.6841200000000009 38 6.91551 39 4.96544 40 2.69166 41 1.09196
		 42 0.58954 43 1.06546 44 2.19248 45 3.5081200000000003 46 4.55255 47 4.93035 48 4.88676
		 49 4.86671 50 4.86996 51 4.89014 52 4.91861 53 4.94692 54 4.96806 55 4.97631 56 4.96433
		 57 4.92818 58 4.86525 59 4.77201 60 4.64615 61 4.48795 62 4.30121 63 4.09381 64 3.8780799999999997
		 65 3.6709599999999996 66 3.49364 67 3.37017 68 3.32436 69 3.32436 70 3.32436 71 3.32436
		 72 3.32436 73 3.32436 74 3.32436 75 3.32436 76 3.32436 77 3.32436 78 3.32436;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "1AC73C74-4BE9-2A6D-629C-0F8AE15808DE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -32.16156 2 -29.87444 3 -27.63526 4 -27.32214
		 5 -27.01777 6 -26.23504 7 -25.18486 8 -26.38046 9 -31.11651 10 -36.28604 11 -37.68283
		 12 -36.29971 13 -36.73626 14 -37.77006 15 -33.49743 16 -27.03814 17 -26.43661 18 -31.59407
		 19 -33.53668 20 -36.80085 21 -42.65556 22 -44.4218 23 -40.88998 24 -37.94105 25 -37.97197
		 26 -38.16281 27 -31.94507 28 -23.80207 29 -22.104480000000002 30 -27.330270000000002
		 31 -31.28546 32 -36.28256 33 -42.65556 34 -44.98973 35 -40.77051 36 -35.04659 37 -34.90345
		 38 -43.423320000000004 39 -43.98478 40 -28.12107 41 -18.45896 42 -17.66719 43 -18.19075
		 44 -19.76692 45 -22.087540000000004 46 -24.42426 47 -25.97471 48 -26.96173 49 -27.99351
		 50 -29.021530000000002 51 -29.993320000000004 52 -30.852680000000003 53 -31.540609999999997
		 54 -31.996760000000002 55 -32.16156 56 -32.16156 57 -32.16156 58 -32.16156 59 -32.16156
		 60 -32.16156 61 -32.16156 62 -32.16156 63 -32.16156 64 -32.16156 65 -32.16156 66 -32.16156
		 67 -32.16156 68 -32.16156 69 -32.16156 70 -32.16156 71 -32.16156 72 -32.16156 73 -32.16156
		 74 -32.16156 75 -32.16156 76 -32.16156 77 -32.16156 78 -32.16156;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "0A6C1E40-4D35-9A34-AF2D-E5ADBAC20FB3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -15.98198 2 -12.39315 3 -7.94093 4 -7.4303700000000008
		 5 -7.02531 6 -6.0398 7 -4.87986 8 -3.18324 9 -2.55183 10 -2.65532 11 -1.05897 12 -0.32752
		 13 -3.37505 14 -12.81923 15 -26.1949 16 -39.67407 17 -51.67518 18 -57.62435 19 -54.28312
		 20 -43.39954 21 -28.05083 22 -11.78294 23 -1.53314 24 0.24685999999999997 25 -3.05913
		 26 -13.02249 27 -25.8089 28 -38.11621 29 -49.69632 30 -56.15538 31 -53.53496 32 -43.236590000000007
		 33 -28.05083 34 -11.89632 35 -1.53542 36 -0.08152 37 -3.2797200000000006 38 -13.8752
		 39 -31.401059999999998 40 -41.22513 41 -47.772810000000007 42 -51.77541 43 -47.62136
		 44 -37.737490000000008 45 -25.92268 46 -16.02899 47 -12.18717 48 -12.83569 49 -13.4966
		 50 -14.13742 51 -14.72662 52 -15.234040000000002 53 -15.63092 54 -15.889470000000001
		 55 -15.98198 56 -15.98198 57 -15.98198 58 -15.98198 59 -15.98198 60 -15.98198 61 -15.98198
		 62 -15.98198 63 -15.98198 64 -15.98198 65 -15.98198 66 -15.98198 67 -15.98198 68 -15.98198
		 69 -15.98198 70 -15.98198 71 -15.98198 72 -15.98198 73 -15.98198 74 -15.98198 75 -15.98198
		 76 -15.98198 77 -15.98198 78 -15.98198;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "B6186DF9-4991-EFCA-37CE-B8A8296F732D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -20.71284 2 -26.02906 3 -32.40029 4 -34.61458
		 5 -34.61002 6 -34.55192 7 -34.36141 8 -32.8947 9 -27.570610000000002 10 -15.773450000000002
		 11 -0.69296 12 9.08837 13 7.70137 14 -1.97452 15 -12.72115 16 -18.52534 17 -17.50894
		 18 -12.30551 19 -11.41837 20 -10.37819 21 -5.07421 22 3.67443 23 13.29991 24 17.67936
		 25 12.02406 26 -0.86849 27 -13.99624 28 -21.09587 29 -21.08011 30 -16.01108 31 -13.37695
		 32 -10.8236 33 -5.07421 34 5.46977 35 22.21998 36 38.53376 37 42.67679 38 31.44048
		 39 8.12755 40 -15.29635 41 -23.97677 42 -24.02009 43 -24.18543 44 -24.51009 45 -24.89715
		 46 -25.20599 47 -25.02415 48 -24.35615 49 -23.65033 50 -22.93895 51 -22.25872 52 -21.65072
		 53 -21.159580000000002 54 -20.83172 55 -20.71284 56 -20.71284 57 -20.71284 58 -20.71284
		 59 -20.71284 60 -20.71284 61 -20.71284 62 -20.71284 63 -20.71284 64 -20.71284 65 -20.71284
		 66 -20.71284 67 -20.71284 68 -20.71284 69 -20.71284 70 -20.71284 71 -20.71284 72 -20.71284
		 73 -20.71284 74 -20.71284 75 -20.71284 76 -20.71284 77 -20.71284 78 -20.71284;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "EDA2C275-4BE3-CA1E-89F1-59B07FE86318";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -93.794 2 -83.4821 3 -49.30034 4 -34.10353
		 5 -35.34399 6 -39.04463 7 -45.62746 8 -65.1292 9 -95.00004 10 -101.40444000000001
		 11 -92.83204 12 -85.62475 13 -88.76598 14 -94.41197 15 -88.31284 16 -69.01158 17 -51.83573
		 18 -43.5621 19 -45.60926 20 -56.71868 21 -71.63488 22 -77.74553 23 -73.37563 24 -71.68102
		 25 -81.6149 26 -93.27135 27 -91.4477 28 -73.97276 29 -56.38214 30 -46.89182 31 -47.44716
		 32 -57.29093 33 -71.63488 34 -76.2215 35 -64.29847 36 -49.03919 37 -48.86024 38 -63.617280000000008
		 39 -79.02724 40 -75.24747 41 -60.79865 42 -56.38289000000001 43 -61.148640000000007
		 44 -73.54728 45 -90.4854 46 -105.46568 47 -110.06286 48 -107.2376 49 -104.38184 50 -101.63262
		 51 -99.11904 52 -96.96285 53 -95.28038 54 -94.18555 55 -93.794 56 -93.794 57 -93.794
		 58 -93.794 59 -93.794 60 -93.794 61 -93.794 62 -93.794 63 -93.794 64 -93.794 65 -93.794
		 66 -93.794 67 -93.794 68 -93.794 69 -93.794 70 -93.794 71 -93.794 72 -93.794 73 -93.794
		 74 -93.794 75 -93.794 76 -93.794 77 -93.794 78 -93.794;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "D749EF7F-4699-9832-060A-B3B958F97A9B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -59.4265 2 -64.10361 3 -63.29469 4 -56.51403
		 5 -57.677150000000005 6 -60.676750000000006 7 -64.64255 8 -69.16128 9 -66.03141 10 -54.71529
		 11 -44.02103 12 -38.41656 13 -38.93248 14 -45.19579 15 -52.79371 16 -53.37358 17 -47.35557
		 18 -42.45187 19 -43.91916 20 -48.59693 21 -49.05366 22 -42.91328 23 -36.52865 24 -34.3263
		 25 -36.93547 26 -44.56983 27 -53.28609 28 -54.85514 29 -49.507510000000011 30 -44.41907
		 31 -44.99506 32 -48.85762 33 -49.05366 34 -41.92495 35 -32.26193 36 -25.21001 37 -23.92426
		 38 -29.26343 39 -41.32986 40 -51.78273 41 -51.33285 42 -49.09525 43 -51.46695 44 -56.40448
		 45 -60.59623 46 -62.16228000000001 47 -62.04749 48 -61.68665 49 -61.283559999999994
		 50 -60.857689999999991 51 -60.43462 52 -60.045139999999996 53 -59.72366000000001
		 54 -59.50599 55 -59.4265 56 -59.4265 57 -59.4265 58 -59.4265 59 -59.4265 60 -59.4265
		 61 -59.4265 62 -59.4265 63 -59.4265 64 -59.4265 65 -59.4265 66 -59.4265 67 -59.4265
		 68 -59.4265 69 -59.4265 70 -59.4265 71 -59.4265 72 -59.4265 73 -59.4265 74 -59.4265
		 75 -59.4265 76 -59.4265 77 -59.4265 78 -59.4265;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "BA3900B3-48FA-083D-BDDC-80B488514917";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 55.48655 2 42.919890000000009 3 8.52865
		 4 -4.41501 5 -3.75287 6 -1.51965 7 3.15441 8 20.7922 9 51.7817 10 64.7565 11 65.82237
		 12 64.98945 13 66.77043 14 66.10087 15 55.87472 16 38.2974 17 26.09257 18 21.33091
		 19 22.3025 20 30.24999 21 44.60824 22 55.28284 23 57.46418 24 58.18539 25 63.342459999999996
		 26 65.7383 27 58.03124 28 41.71135 29 29.00739 30 23.328780000000002 31 23.39562
		 32 30.609900000000003 33 44.60824 34 54.9005 35 54.172880000000006 36 48.10387 37 49.59677
		 38 56.76195 39 57.66655 40 45.51122 41 31.94588 42 29.40615 43 32.18292 44 39.9887
		 45 51.83476 46 63.14738 47 66.84754 48 64.84917 49 62.838570000000004 50 60.912990000000008
		 51 59.16201 52 57.667920000000009 53 56.50752 54 55.75511 55 55.48655 56 55.48655
		 57 55.48655 58 55.48655 59 55.48655 60 55.48655 61 55.48655 62 55.48655 63 55.48655
		 64 55.48655 65 55.48655 66 55.48655 67 55.48655 68 55.48655 69 55.48655 70 55.48655
		 71 55.48655 72 55.48655 73 55.48655 74 55.48655 75 55.48655 76 55.48655 77 55.48655
		 78 55.48655;
createNode animCurveTA -n "CTRL_Wrist_L_rotateX";
	rename -uid "F9D7BA2D-404C-0F03-6ECE-66A2214832BE";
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
	rename -uid "B56A0B4A-41FF-6CE1-5E53-AF96B6E8B1C8";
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
	rename -uid "9A7EECC7-432B-73A5-0604-DFA2163E386C";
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
	rename -uid "34916E81-4DE2-D376-DF8C-DA8D7C34A848";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateY";
	rename -uid "989CE3BB-444C-D3A1-D00E-F9AEA35B9C25";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index1_L_rotateZ";
	rename -uid "2617885D-4E0D-7F15-FA95-EBBF70A132F4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -26.4 78 -26.4;
createNode animCurveTA -n "CTRL_Index2_L_rotateX";
	rename -uid "F3FC0BF6-4F9F-850B-CA03-ED98E5ED0822";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateY";
	rename -uid "DA3A42EB-4241-4E5C-F1E3-E1B1E30CCAD4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index2_L_rotateZ";
	rename -uid "9FD84C97-434B-7B27-571B-87BF7B7A9A47";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 78 -34.8;
createNode animCurveTA -n "CTRL_Index3_L_rotateX";
	rename -uid "44B3BADA-4DEE-D6B7-61F1-D4B486C5E20F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateY";
	rename -uid "E504F2A8-41FD-1205-E71B-A68EF1AA2622";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index3_L_rotateZ";
	rename -uid "CBC3429F-4016-051F-6079-36A2AC4146B1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 78 -34.8;
createNode animCurveTA -n "CTRL_Middle1_L_rotateX";
	rename -uid "33FD6BC4-4807-2771-2086-FB9961C6F669";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateY";
	rename -uid "D5D8E412-4455-81FE-91BA-05B6A8A81F8A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle1_L_rotateZ";
	rename -uid "382C7EE2-4630-1D0A-0EED-DEB5D7B149C9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -26.4 78 -26.4;
createNode animCurveTA -n "CTRL_Middle2_L_rotateX";
	rename -uid "5E8CFA64-4007-E3E7-360F-B28305DF9A7E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateY";
	rename -uid "335B8C81-4509-B110-F7FE-F18AD3C369C3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle2_L_rotateZ";
	rename -uid "61EF7D50-42CC-48DD-D984-3FA8F4A39AE9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 78 -34.8;
createNode animCurveTA -n "CTRL_Middle3_L_rotateX";
	rename -uid "4A4C19A7-4743-3AF0-4296-DB913D4840E8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateY";
	rename -uid "AAAE0C0C-4855-2138-D00E-08B3966203FD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle3_L_rotateZ";
	rename -uid "AD6211F9-47B1-A868-5F98-46B5C8904311";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 78 -34.8;
createNode animCurveTA -n "CTRL_Ring1_L_rotateX";
	rename -uid "4B1276B6-4E3D-1EFB-C607-32BADDB481D0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateY";
	rename -uid "1E5E61C2-4AE3-77CC-222C-30B54B8F8780";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring1_L_rotateZ";
	rename -uid "E01FB1FA-4BEB-CDDF-A821-9BAE401FD1B2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -26.4 78 -26.4;
createNode animCurveTA -n "CTRL_Ring2_L_rotateX";
	rename -uid "29245B53-43DB-ABED-93DF-AFA004878A87";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateY";
	rename -uid "1AAAB31C-4185-6910-082C-C2B7D842AEED";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring2_L_rotateZ";
	rename -uid "3D94DA12-4B09-6E69-B818-1E99C63115DC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 78 -34.8;
createNode animCurveTA -n "CTRL_Ring3_L_rotateX";
	rename -uid "2C703B03-4C2D-CA64-4BA1-5D8446D33360";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateY";
	rename -uid "1B0E071E-42F1-6C23-2734-DB99C0CC406D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring3_L_rotateZ";
	rename -uid "E6BF7CD2-4294-1AE5-F5BE-D187EBF9FB97";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 78 -34.8;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateX";
	rename -uid "D713F28C-4C29-0B8B-0AB1-20938D6F2F73";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateY";
	rename -uid "7DC4EEAB-415B-BB04-E23B-9A98D7EBF643";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky1_L_rotateZ";
	rename -uid "2403A0CD-4740-227C-15A0-DBAA9F4E13BE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -26.4 78 -26.4;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateX";
	rename -uid "4CBE525F-459C-0C61-F6D1-89A68EC1A385";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateY";
	rename -uid "29063061-4E27-439C-B793-CD8892E4A309";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky2_L_rotateZ";
	rename -uid "DB1816BD-4131-714D-6263-41B2371A7234";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 78 -34.8;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateX";
	rename -uid "E635F163-4BBB-06A3-EEE5-628720FCD424";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateY";
	rename -uid "95F61018-4FFC-4153-9E2E-9D905A9BE3BF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky3_L_rotateZ";
	rename -uid "9B287BED-45B1-384C-B0EA-FCBB1F7E9E8A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 -34.8 78 -34.8;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "F090A791-46D7-B496-5459-6385017291E2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -16.89892 2 -18.89976 3 -22.10685 4 -23.60488
		 5 -23.14572 6 -21.900250000000003 7 -20.05956 8 -18.63243 9 -18.14026 10 -18.05931
		 11 -17.82716 12 -16.80654 13 -14.688550000000001 14 -11.639250000000002 15 -8.44798
		 16 -7.42124 17 -9.21745 18 -12.61166 19 -16.62654 20 -21.19788 21 -24.99493 22 -25.829170000000005
		 23 -23.46535 24 -20.28505 25 -17.01642 26 -12.00108 27 -6.69669 28 -4.33006 29 -5.85325
		 30 -9.90699 31 -15.084520000000001 32 -20.75244 33 -24.99493 34 -26.20592 35 -24.73226
		 36 -22.67127 37 -20.3216 38 -15.496169999999998 39 -9.0072400000000012 40 -2.79678
		 41 1.3457700000000001 42 2.69095 43 1.6137 44 -1.05514 45 -4.4596 46 -7.71509 47 -10.31778
		 48 -12.79243 49 -15.69247 50 -18.726860000000002 51 -21.643120000000003 52 -24.22705
		 53 -26.2906 54 -27.65824 55 -28.15472 56 -28.03053 57 -27.67458 58 -27.10276 59 -26.32637
		 60 -25.35953 61 -24.22477 62 -22.957490000000004 63 -21.60958 64 -20.25272 65 -18.98079
		 66 -17.9097 67 -17.17146 68 -16.89892 69 -16.89892 70 -16.89892 71 -16.89892 72 -16.89892
		 73 -16.89892 74 -16.89892 75 -16.89892 76 -16.89892 77 -16.89892 78 -16.89892;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "3A92406A-4AE0-1A2D-AEAF-438DD1A23580";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 18.22187 2 17.84407 3 17.15368 4 16.78892
		 5 16.8732 6 17.09989 7 17.42896 8 19.11914 9 22.63812 10 26.75029 11 30.22568 12 31.843960000000003
		 13 30.75975 14 26.36983 15 19.30927 16 11.92851 17 6.79156 18 4.77841 19 5.47222
		 20 9.49408 21 16.42088 22 23.95609 23 29.34059 24 31.288710000000002 25 30.301950000000005
		 26 26.19244 27 19.45788 28 12.2799 29 7.2056400000000007 30 5.12676 31 5.67168 32 9.54831
		 33 16.42088 34 23.89732 35 29.14523 36 30.914740000000002 37 29.76311 38 25.61788
		 39 19.08369 40 12.47916 41 8.2092 42 6.96371 43 8.24775 44 11.29175 45 14.886560000000001
		 46 17.837520000000005 47 18.8928 48 18.50795 49 18.01783 50 17.46114 51 16.88362
		 52 16.33643 53 15.87465 54 15.55563 55 15.43685 56 15.48082 57 15.60384 58 15.79306
		 59 16.03578 60 16.31891 61 16.62864 62 16.95029 63 17.26834 64 17.5665 65 17.82797
		 66 18.03568 67 18.17258 68 18.22187 69 18.22187 70 18.22187 71 18.22187 72 18.22187
		 73 18.22187 74 18.22187 75 18.22187 76 18.22187 77 18.22187 78 18.22187;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "72344EFB-41F6-E10A-7558-60B6431127D6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -15.86883 2 -16.75612 3 -18.26733 4 -19.02902
		 5 -18.96221 6 -18.77157 7 -18.46644 8 -18.30347 9 -18.48449 10 -18.90294 11 -19.292240000000003
		 12 -19.19989 13 -18.3225 14 -16.76812 15 -15.228940000000001 16 -14.94228 17 -15.989290000000002
		 18 -17.44805 19 -18.69253 20 -19.50755 21 -19.78375 22 -19.86694 23 -19.7665 24 -19.7234
		 25 -19.62139 26 -18.466 27 -16.85943 28 -16.25204 29 -16.9863 30 -18.14983 31 -19.08564
		 32 -19.62792 33 -19.78375 34 -19.86222 35 -19.80288 36 -19.90523 37 -20.055960000000002
		 38 -19.28537 39 -18.10715 40 -17.24952 41 -16.88997 42 -16.8218 43 -16.92513 44 -17.20844
		 45 -17.60532 46 -17.93624 47 -18.158770000000004 48 -18.48113 49 -19.02352 50 -19.66393
		 51 -20.30974 52 -20.8937 53 -21.3655 54 -21.68244 55 -21.799760000000003 56 -21.70809
		 57 -21.45296 58 -21.06365 59 -20.56792 60 -19.99156 61 -19.35892 62 -18.69424 63 -18.02371
		 64 -17.3777 65 -16.7928 66 -16.31286 67 -15.98778 68 -15.86883 69 -15.86883 70 -15.86883
		 71 -15.86883 72 -15.86883 73 -15.86883 74 -15.86883 75 -15.86883 76 -15.86883 77 -15.86883
		 78 -15.86883;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "A77F1E6E-4C25-5E7B-DC92-689DADC0C373";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 58.29832 2 63.02978 3 71.12548 4 75.20316
		 5 74.63384 6 73.06426 7 70.68638 8 67.90957 9 65.04696 10 62.13655 11 59.25255 12 56.53181
		 13 54.20426 14 52.53354 15 51.70215 16 54.69034 17 61.99781 18 70.41232 19 77.45471
		 20 81.28881 21 79.22187 22 72.23864 23 64.31729 24 60.33845 25 59.84302 26 58.541670000000011
		 27 56.736460000000008 28 58.08636 29 63.98525 30 71.5044 31 78.00089 32 81.46865
		 33 79.22187 34 72.46627 35 65.22613 36 62.41242 37 63.35685 38 63.442530000000005
		 39 62.40892 40 60.67166 41 59.20077 42 58.68871 43 59.150250000000007 44 60.201080000000005
		 45 61.33488 46 62.13018 47 63.41987000000001 48 66.13263 49 69.97998 50 74.39713
		 51 78.89488 52 83.05016 53 86.48002 54 88.81598 55 89.6822 56 89.21998 57 87.92521
		 58 85.92792 59 83.3524 60 80.32198 61 76.96355 62 73.41258 63 69.81936 64 66.35643
		 65 63.22587 66 60.663140000000006 67 58.93118 68 58.29832 69 58.29832 70 58.29832
		 71 58.29832 72 58.29832 73 58.29832 74 58.29832 75 58.29832 76 58.29832 77 58.29832
		 78 58.29832;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "2A1822B0-4D5C-9277-5002-E7BD0A984B17";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -9.86263 2 -11.12297 3 -13.26853 4 -14.3202
		 5 -14.18254 6 -13.800240000000002 7 -13.213880000000001 8 -12.50207 9 -11.73832 10 -10.95204
		 11 -10.18092 12 -9.47395 13 -8.8912 14 -8.49221 15 -8.31145 16 -9.12122 17 -11.0918
		 18 -13.33741 19 -15.11865 20 -15.96989 21 -15.322689999999998 22 -13.4535 23 -11.37591
		 24 -10.39756 25 -10.38959 26 -10.20149 27 -9.84793 28 -10.26908 29 -11.85939 30 -13.79495
		 31 -15.338739999999998 32 -16.03214 33 -15.322689999999998 34 -13.50341 35 -11.58462
		 36 -10.88393 37 -11.23396 38 -11.44038 39 -11.40282 40 -11.1641 41 -10.92615 42 -10.84399
		 43 -10.93295 44 -11.12333 45 -11.30084 46 -11.37882 47 -11.61953 48 -12.26945 49 -13.21828
		 50 -14.298210000000001 51 -15.36538 52 -16.307830000000003 53 -17.04581 54 -17.52439
		 55 -17.69651 56 -17.60053 57 -17.32676 58 -16.89092 59 -16.30646 60 -15.58979 61 -14.764140000000001
		 62 -13.862 63 -12.9262 64 -12.00989 65 -11.17532 66 -10.49151 67 -10.0306 68 -9.86263
		 69 -9.86263 70 -9.86263 71 -9.86263 72 -9.86263 73 -9.86263 74 -9.86263 75 -9.86263
		 76 -9.86263 77 -9.86263 78 -9.86263;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "EC1B20E9-4B96-675E-7E02-C4BDEE7D12BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 15.65072 2 16.12524 3 16.5875 4 16.65112
		 5 16.65804 6 16.66718 7 16.65277 8 16.56732 9 16.39396 10 16.15051 11 15.863510000000002
		 12 15.569789999999998 13 15.31165 14 15.1357 15 15.07384 16 15.56114 17 16.4097 18 16.90118
		 19 16.908 20 16.69829 21 16.60326 22 16.48232 23 16.09507 24 15.86176 25 16.00852
		 26 16.12913 27 16.13962 28 16.39226 29 16.91508 30 17.15034 31 16.99458 32 16.7118
		 33 16.60326 34 16.47606 35 16.11477 36 15.95861 37 16.18799 38 16.46933 39 16.75045
		 40 16.96283 41 17.08717 42 17.13141 43 17.11568 44 17.0588 45 16.95225 46 16.80622
		 47 16.74446 48 16.80883 49 16.88077 50 16.87289 51 16.75078 52 16.53276 53 16.27707
		 54 16.06441 55 15.977800000000002 56 16.02022 57 16.13195 58 16.28358 59 16.44129
		 60 16.5712 61 16.6436 62 16.63715 63 16.54312 64 16.369090000000003 65 16.14169 66 15.90647
		 67 15.72277 68 15.65072 69 15.65072 70 15.65072 71 15.65072 72 15.65072 73 15.65072
		 74 15.65072 75 15.65072 76 15.65072 77 15.65072 78 15.65072;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "FDD090EF-4BA9-65B3-A805-B187D8E4504B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -50.27557 2 -53.10014 3 -57.95136999999999
		 4 -60.40625 5 -60.2883 6 -59.941729999999993 7 -59.366440000000004 8 -58.661420000000007
		 9 -57.963600000000007 10 -57.297299999999993 11 -56.60199 12 -55.71946 13 -54.519690000000004
		 14 -53.01041 15 -51.58689 16 -52.480330000000009 17 -56.16662 18 -60.543589999999995
		 19 -63.93569 20 -65.08666 21 -62.83623 22 -59.188870000000009 23 -56.45317 24 -56.29618
		 25 -57.866780000000006 26 -58.503350000000005 27 -58.1198 28 -58.656970000000008
		 29 -61.193499999999993 30 -64.06187 31 -65.84159 32 -65.64597 33 -62.83623 34 -59.070869999999992
		 35 -56.19973 36 -56.17135 37 -58.28628 38 -60.041329999999995 39 -61.43731 40 -62.52498
		 41 -63.27620000000001 42 -63.5713 43 -63.474620000000009 44 -63.164569999999991 45 -62.604290000000006
		 46 -61.74687 47 -61.223219999999991 48 -61.56651 49 -62.571790000000007 50 -63.94746
		 51 -65.45093 52 -66.8869 53 -68.09407 54 -68.92808 55 -69.2421 56 -68.95553 57 -68.15494
		 58 -66.92553 59 -65.34878 60 -63.50374 61 -61.46921 62 -59.32711 63 -57.16687 64 -55.09051
		 65 -53.21735 66 -51.68642 67 -50.65297 68 -50.27557 69 -50.27557 70 -50.27557 71 -50.27557
		 72 -50.27557 73 -50.27557 74 -50.27557 75 -50.27557 76 -50.27557 77 -50.27557 78 -50.27557;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "DECBAC1D-4296-C8DB-8B2B-99B7B2D3E3C0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -17.87206 2 -16.47121 3 -13.8885 4 -12.49002
		 5 -12.53094 6 -12.65835 7 -12.88547 8 -13.78891 9 -15.61105 10 -17.83982 11 -19.92815
		 12 -21.27524 13 -21.38472 14 -19.83285 15 -16.73505 16 -12.54303 17 -8.81674 18 -6.62475
		 19 -5.90911 20 -7.139660000000001 21 -11.04105 22 -16.31771 23 -20.34415 24 -20.98198
		 25 -18.87587 26 -15.98321 27 -12.808040000000002 28 -9.33272 29 -6.37153 30 -4.88838
		 31 -4.89872 32 -6.80075 33 -11.04105 34 -16.42896 35 -20.61078 36 -21.20433 37 -18.71274
		 38 -15.02648 39 -10.82558 40 -7.1717900000000006 41 -4.90211 42 -4.20682 43 -4.78784
		 44 -6.23443 45 -8.12453 46 -10.03519 47 -11.05099 48 -10.99383 49 -10.54077 50 -9.8528
		 51 -9.05934 52 -8.26791 53 -7.576109999999999 54 -7.0822 55 -6.89218 56 -7.0884 57 -7.63122
		 58 -8.44946 59 -9.47211 60 -10.63138 61 -11.86428 62 -13.11268 63 -14.32206 64 -15.439550000000002
		 65 -16.41149 66 -17.18138 67 -17.68904 68 -17.87206 69 -17.87206 70 -17.87206 71 -17.87206
		 72 -17.87206 73 -17.87206 74 -17.87206 75 -17.87206 76 -17.87206 77 -17.87206 78 -17.87206;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "AF4F33A0-4479-1DDC-2428-9388D16E181F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 17.01414 2 17.14092 3 17.2335 4 17.21284
		 5 17.24955 6 17.34991 7 17.50033 8 18.65745 9 21.16797 10 24.11552 11 26.57351 12 27.5966
		 13 26.569040000000005 14 23.19907 15 18.21482 16 13.34314 17 9.823 18 8.21646 19 8.60799
		 20 11.74422 21 17.14247 22 22.49421 23 25.94256 24 27.31254 25 26.85401 26 23.83794
		 27 18.87417 28 13.70927 29 9.87775 30 8.13372 31 8.53901 32 11.737250000000001 33 17.14247
		 34 22.44731 35 25.76632 36 27.03171 37 26.55904 38 23.574600000000004 39 18.62939
		 40 13.63708 41 10.42495 42 9.4807400000000026 43 10.42792 44 12.69953 45 15.422669999999998
		 46 17.68202 47 18.49544 48 18.24055 49 17.94901 50 17.64866 51 17.35917 52 17.0982
		 53 16.88431 54 16.73835 55 16.68397 56 16.71387 57 16.79242 58 16.8992 59 17.01268
		 60 17.11386 61 17.18843 62 17.22791 63 17.23009 64 17.19907 65 17.14509 66 17.08372
		 67 17.03394 68 17.01414 69 17.01414 70 17.01414 71 17.01414 72 17.01414 73 17.01414
		 74 17.01414 75 17.01414 76 17.01414 77 17.01414 78 17.01414;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "7FED7294-40C4-520F-3ED6-02A468049AA2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -15.172640000000001 2 -4.67589 3 4.40568
		 4 7.29446 5 7.36999 6 7.5812 7 7.8983 8 11.004010000000001 9 19.34761 10 35.14438
		 11 60.74599 12 78.7094 13 61.598850000000006 14 19.96733 15 -29.201850000000004 16 -62.42996
		 17 -79.30786 18 -86.4029 19 -85.25281 20 -81.66207 21 -83.84328 22 -136.53078 23 -191.8418
		 24 -204.92884 25 -262.97436 26 -342.08599 27 -382.2416 28 -415.13216 29 -435.01317
		 30 -443.78542 31 -443.49913 32 -440.76688 33 -443.84328 34 -499.00609000000003 35 -544.34319
		 36 -549.91236 37 -566.70765000000006 38 -409.36355 39 -458.1617 40 -462.96464000000003
		 41 -448.06145 42 -438.81657 43 -447.40359 44 -458.27661 45 -435.45812 46 -372.95671
		 47 -361.04489 48 -362.91793 49 -365.00528000000008 50 -367.23394 51 -369.49477 52 -371.63333
		 53 -373.4487 54 -374.70689000000004 55 -375.17264 56 -375.17264 57 -375.17264 58 -375.17264
		 59 -375.17264 60 -375.17264 61 -375.17264 62 -375.17264 63 -375.17264 64 -375.17264
		 65 -375.17264 66 -375.17264 67 -375.17264 68 -375.17264 69 -375.17264 70 -375.17264
		 71 -375.17264 72 -375.17264 73 -375.17264 74 -375.17264 75 -375.17264 76 -375.17264
		 77 -375.17264 78 -375.17264;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "5EC604B3-4149-4336-E81A-F5A4401BA6A6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 69.59467 2 65.00773 3 58.433569999999996
		 4 56.79688 5 56.3504 6 55.27378 7 54.01548 8 56.80926 9 64.667670000000015 10 73.23651000000001
		 11 78.83331 12 80.89314 13 81.5132 14 80.88666 15 77.48354 16 69.11199 17 59.525870000000005
		 18 54.44136 19 57.390000000000008 20 66.88511 21 78.43509 22 85.85612 23 82.81656
		 24 82.32681 25 85.555660000000017 26 81.85842 27 76.47773 28 69.37328 29 60.792230000000011
		 30 55.71992 31 58.072320000000005 32 67.04875 33 78.43509 34 85.11499 35 81.00239
		 36 79.4383 37 84.60705 38 87.81067 39 72.04649 40 38.09168 41 6.16274 42 3.6824100000000004
		 43 5.90597 44 35.35237 45 67.06648 46 67.13807 47 62.80104 48 63.96571 49 65.15473
		 50 66.30762 51 67.36523 52 68.27178 53 68.97627 54 69.43223 55 69.59467 56 69.59467
		 57 69.59467 58 69.59467 59 69.59467 60 69.59467 61 69.59467 62 69.59467 63 69.59467
		 64 69.59467 65 69.59467 66 69.59467 67 69.59467 68 69.59467 69 69.59467 70 69.59467
		 71 69.59467 72 69.59467 73 69.59467 74 69.59467 75 69.59467 76 69.59467 77 69.59467
		 78 69.59467;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "23083BDC-4A52-FDC6-6FC6-CD8F5618D7B6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 21.33092 2 32.08818 3 41.751 4 45.43577
		 5 45.22194 6 44.68399 7 43.98724 8 45.16579 9 50.64255 10 63.684530000000009 11 87.33048
		 12 104.47146 13 87.81899 14 49.98492 15 7.1826900000000009 16 -22.10384 17 -39.75712
		 18 -48.24532 19 -45.28909 20 -40.08292 21 -44.77017 22 -102.54757 23 -161.59641 24 -176.28035
		 25 -235.19038 26 -311.89926 27 -346.40443 28 -375.338 29 -395.79567 30 -405.80948
		 31 -403.65074 32 -399.24291 33 -404.77017 34 -464.85927 35 -513.43592 36 -520.0069
		 37 -537.25576 38 -377.56082 39 -423.98664 40 -442.56113 41 -464.37207000000006 42 -467.57863
		 43 -464.6883 44 -441.82631000000003 45 -401.83549 46 -337.94053 47 -327.31759 48 -328.69893
		 49 -330.29342 50 -332.05145 51 -333.88527 52 -335.66006 53 -337.19322999999997 54 -338.26857
		 55 -338.66908 56 -338.66908 57 -338.66908 58 -338.66908 59 -338.66908 60 -338.66908
		 61 -338.66908 62 -338.66908 63 -338.66908 64 -338.66908 65 -338.66908 66 -338.66908
		 67 -338.66908 68 -338.66908 69 -338.66908 70 -338.66908 71 -338.66908 72 -338.66908
		 73 -338.66908 74 -338.66908 75 -338.66908 76 -338.66908 77 -338.66908 78 -338.66908;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "A4257B11-42C2-66E4-7D74-2E9A7B1B2357";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -74.55116 2 -67.7822 3 -45.96673 4 -33.81417
		 5 -35.24656 6 -39.35894 7 -46.10001 8 -52.73961 9 -55.68866 10 -55.77387 11 -55.49214
		 12 -57.22472 13 -62.57582 14 -68.6164 15 -70.3665 16 -65.92804 17 -55.61927 18 -47.36533
		 19 -50.16548 20 -54.44208 21 -52.88972 22 -49.06899 23 -46.88216 24 -49.29069 25 -57.84864
		 26 -68.076420000000013 27 -73.54851 28 -70.16904 29 -59.33449 30 -50.15121 31 -51.81763
		 32 -55.00634 33 -52.88972 34 -48.2341 35 -43.8122 36 -43.72681 37 -50.50236 38 -61.01870000000001
		 39 -60.735400000000006 40 -30.32465 41 2.82287 42 2.82916 43 2.8238 44 -30.62039
		 45 -73.10559 46 -90.25655 47 -89.70057 48 -87.16932 49 -84.56396 50 -82.01441 51 -79.65055
		 52 -77.59983 53 -75.98605 54 -74.92995 55 -74.55116 56 -74.55116 57 -74.55116 58 -74.55116
		 59 -74.55116 60 -74.55116 61 -74.55116 62 -74.55116 63 -74.55116 64 -74.55116 65 -74.55116
		 66 -74.55116 67 -74.55116 68 -74.55116 69 -74.55116 70 -74.55116 71 -74.55116 72 -74.55116
		 73 -74.55116 74 -74.55116 75 -74.55116 76 -74.55116 77 -74.55116 78 -74.55116;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "046982B6-4C38-5946-0AC9-18B8430DA0F0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 51.5601 2 54.69473 3 53.42924 4 47.58862
		 5 48.736210000000007 6 51.611900000000006 7 55.198930000000004 8 55.78382 9 52.25028
		 10 47.40416 11 43.38618 12 41.50363 13 42.30714 14 43.99625 15 44.27548 16 41.73611
		 17 36.6077 18 32.85316 19 35.02269 20 39.03119 21 40.42885 22 39.20151 23 37.35716
		 24 37.44696 25 40.41917 26 43.58721 27 44.55557 28 42.31011 29 37.45703 30 33.73937
		 31 35.545460000000006 32 39.20398 33 40.42885 34 38.81614 35 36.15628 36 35.48319
		 37 38.5753 38 41.00839 39 35.1533 40 18.97508 41 -4.507340000000001 42 -4.5177 43 -4.50887
		 44 18.42418 45 35.94247 46 48.31561 47 52.96261 48 52.88567 49 52.74076 50 52.53456
		 51 52.28622 52 52.0258 53 51.791090000000004 54 51.62314 55 51.5601 56 51.5601 57 51.5601
		 58 51.5601 59 51.5601 60 51.5601 61 51.5601 62 51.5601 63 51.5601 64 51.5601 65 51.5601
		 66 51.5601 67 51.5601 68 51.5601 69 51.5601 70 51.5601 71 51.5601 72 51.5601 73 51.5601
		 74 51.5601 75 51.5601 76 51.5601 77 51.5601 78 51.5601;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "0B8D0557-4FC2-1DD8-2D0B-67A02684E74B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -45.07233 2 -35.9265 3 -13.35171 4 -3.15613
		 5 -4.03919 6 -6.79902 7 -11.88054 8 -19.07202 9 -25.63872 10 -30.39767 11 -34.120830000000005
		 12 -37.86931 13 -42.40738 14 -46.45472 15 -47.77601 16 -46.13423 17 -41.39124 18 -36.77397
		 19 -37.3736 20 -37.55466 21 -34.39662 22 -31.45544 23 -30.974150000000005 24 -33.65225
		 25 -39.62697 26 -46.34495 27 -50.32182 28 -49.41532 29 -44.19113 30 -38.83747 31 -38.57917
		 32 -37.96498 33 -34.39662 34 -30.918550000000003 35 -28.662729999999996 36 -29.345010000000002
		 37 -33.76515 38 -42.18701 39 -47.95096 40 -34.18704 41 -2.60459 42 -2.61539 43 -2.6062
		 44 -35.5602 45 -57.79290000000001 46 -60.775880000000008 47 -56.87053 48 -54.86964
		 49 -52.82068 50 -50.82727 51 -48.99064 52 -47.40726 53 -46.16833 54 -45.36112 55 -45.07233
		 56 -45.07233 57 -45.07233 58 -45.07233 59 -45.07233 60 -45.07233 61 -45.07233 62 -45.07233
		 63 -45.07233 64 -45.07233 65 -45.07233 66 -45.07233 67 -45.07233 68 -45.07233 69 -45.07233
		 70 -45.07233 71 -45.07233 72 -45.07233 73 -45.07233 74 -45.07233 75 -45.07233 76 -45.07233
		 77 -45.07233 78 -45.07233;
createNode animCurveTA -n "CTRL_Wrist_R_rotateX";
	rename -uid "8444BC4D-49CA-ED45-FB96-BFB9209FBE66";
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
	rename -uid "3CE9D76F-4185-6C50-C770-BFA5C67FDE13";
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
	rename -uid "5D5681AD-4384-B85A-1185-22B7DBCBB7F7";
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
	rename -uid "A515EE3B-4E4D-0CAB-45AB-E8BD443163B6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateY";
	rename -uid "9955DCAC-490F-CFC1-5F10-28A52758F858";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index1_R_rotateZ";
	rename -uid "AD505F55-4432-D46D-C52B-E3B1FD1239AD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 26.4 78 26.4;
createNode animCurveTA -n "CTRL_Index2_R_rotateX";
	rename -uid "5AB444E2-457E-5756-F492-F7AB67F05943";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateY";
	rename -uid "911F0896-4FAB-18D4-E163-52AEADCE8ADB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index2_R_rotateZ";
	rename -uid "70A706B5-4E00-73F9-FE16-9C9AB80EE692";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 78 34.8;
createNode animCurveTA -n "CTRL_Index3_R_rotateX";
	rename -uid "BE372830-4744-78F8-8593-E4A429195A50";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateY";
	rename -uid "60EC27AF-4ED7-507D-35DA-549AC6F0E676";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Index3_R_rotateZ";
	rename -uid "FF94F723-4B4C-2A74-61A6-EA977B73C221";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 78 34.8;
createNode animCurveTA -n "CTRL_Middle1_R_rotateX";
	rename -uid "C62DA057-4928-9C2C-3463-77B0A4C6DC10";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateY";
	rename -uid "4446C250-4D3B-A968-1E0D-48A9A1904AD1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle1_R_rotateZ";
	rename -uid "6DACF2F2-4297-071F-F8DC-6C9BA9E28257";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 26.4 78 26.4;
createNode animCurveTA -n "CTRL_Middle2_R_rotateX";
	rename -uid "BED758D4-44FB-62A6-07ED-AAA4C4783A3F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateY";
	rename -uid "8726F9BF-4BDC-7915-8692-CF916A13CF9D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle2_R_rotateZ";
	rename -uid "6582E9ED-4C56-2B5D-17D5-AEB3BFEF1E76";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 78 34.8;
createNode animCurveTA -n "CTRL_Middle3_R_rotateX";
	rename -uid "3C19533D-44F9-E713-19DB-399BDCA906BF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateY";
	rename -uid "ACB7A9DC-4684-3F04-B9D8-6E8943EC8C7B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Middle3_R_rotateZ";
	rename -uid "5347FDEB-4443-A48D-FCDE-79A976411712";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 78 34.8;
createNode animCurveTA -n "CTRL_Ring1_R_rotateX";
	rename -uid "D8439056-4E26-29EF-64EE-AC8A899F5D7B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateY";
	rename -uid "83A85BB2-40C9-9283-3835-609D68A91A3E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring1_R_rotateZ";
	rename -uid "F1E64CB0-472B-EB3B-C1F0-A790E103499D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 26.4 78 26.4;
createNode animCurveTA -n "CTRL_Ring2_R_rotateX";
	rename -uid "92A95E0D-4C13-8EB8-BB86-A4BD661980E6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateY";
	rename -uid "CDB9E907-4548-AAFE-353A-03815D9DA269";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring2_R_rotateZ";
	rename -uid "D9BC5AE9-4AF4-615B-1042-BCBF0EDA64CC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 78 34.8;
createNode animCurveTA -n "CTRL_Ring3_R_rotateX";
	rename -uid "4BCDA640-46A8-85A9-8D5D-5F880D4304CD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateY";
	rename -uid "FD79DE14-49FC-7D78-5432-6BA2A77B735C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Ring3_R_rotateZ";
	rename -uid "6BF54FFF-48C3-E4B6-95E0-FC8A2F28F1D8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 78 34.8;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateX";
	rename -uid "78DC35AC-4807-CE74-928F-3D86700C5D88";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateY";
	rename -uid "B6EFD886-4554-3D86-DAAC-05A1AA570F2E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky1_R_rotateZ";
	rename -uid "DB93D62F-4937-383F-37A7-9BA3215AA769";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 26.4 78 26.4;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateX";
	rename -uid "8EF1CFF0-40B9-959E-13E8-08A5AD696C1F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateY";
	rename -uid "75D45313-4839-5283-79CD-7ABBC0DBDFA2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky2_R_rotateZ";
	rename -uid "AF1DCEC4-40EA-A12C-A473-A9BDFC027384";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 78 34.8;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateX";
	rename -uid "1D79A957-45FE-6790-B5F1-2898C4F9C158";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateY";
	rename -uid "E8F65CDD-4305-0BBD-E0F2-58B19C6A0950";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Pinky3_R_rotateZ";
	rename -uid "58DE661D-4195-AE4F-DE31-8288C1626344";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 34.8 78 34.8;
createNode animCurveTA -n "CTRL_Jaw_rotateX";
	rename -uid "27D05E64-48FC-EA77-3666-F89697CB9765";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 0.37723 6 1.3882 7 2.8518500000000007
		 8 4.58711 9 6.41289 10 8.14815 11 9.6118 12 10.62277 13 11 14 10.52734 15 9.28125
		 16 7.5195300000000005 17 5.5 18 3.48047 19 1.71875 20 0.47266 21 0 22 0.81481 23 2.8518500000000007
		 24 5.5 25 8.14815 26 10.18519 27 11 28 10.18519 29 8.14815 30 5.5 31 2.8518500000000007
		 32 0.81481 33 0 34 0.37723 35 1.3882 36 2.8518500000000007 37 4.58711 38 6.41289
		 39 8.14815 40 9.6118 41 10.62277 42 11 43 10.81475 44 10.29904 45 9.51297 46 8.51661
		 47 7.37005 48 6.13336 49 4.86664 50 3.6299500000000005 51 2.48339 52 1.48703 53 0.70096
		 54 0.18525 55 0 56 0 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0
		 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Jaw_rotateY";
	rename -uid "EC3D531F-4689-45BB-C85F-4A8DCA38DBFA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Jaw_rotateZ";
	rename -uid "D865CF92-4A43-5560-28CA-4A9F474A391E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Tail0_rotateX";
	rename -uid "0900392B-415F-0690-5B78-3285F523E8BF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 -0.06859 6 -0.2524 7 -0.51852
		 8 -0.83402 9 -1.16598 10 -1.48148 11 -1.7476 12 -1.93141 13 -2 14 -1.9140600000000003
		 15 -1.6875 16 -1.36719 17 -1 18 -0.63281 19 -0.3125 20 -0.08594 21 0 22 -0.14815
		 23 -0.51852 24 -1 25 -1.48148 26 -1.8518499999999998 27 -2 28 -1.8518499999999998
		 29 -1.48148 30 -1 31 -0.51852 32 -0.14815 33 0 34 -0.06859 35 -0.2524 36 -0.51852
		 37 -0.83402 38 -1.16598 39 -1.48148 40 -1.7476 41 -1.93141 42 -2 43 -1.9663200000000003
		 44 -1.8725500000000002 45 -1.72963 46 -1.54848 47 -1.34001 48 -1.11516 49 -0.88484
		 50 -0.65999 51 -0.45152 52 -0.27037000000000005 53 -0.12745 54 -0.03368 55 0 56 0
		 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0
		 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Tail0_rotateY";
	rename -uid "0348A75B-4151-D1B8-4D1B-1BA43E8409C2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 1.18851 2 2.3089 3 3.29692 4 4.09596 5 4.6602
		 6 4.95729 7 4.97022 8 4.91663 9 4.89612 10 4.73812 11 4.28571 12 3.3931 13 1.9895500000000002
		 14 0.05902 15 -2.2126 16 -4.3573900000000005 17 -5.91469 18 -6.71999 19 -6.82366
		 20 -6.12322 21 -4.73407 22 -3.07354 23 -1.57453 24 -0.39821 25 0.48452 26 0.92654000000000014
		 27 0.97773 28 0.97288000000000008 29 1.24997 30 1.86834 31 2.69603 32 3.7821200000000004
		 33 4.98911 34 5.9101 35 6.15459 36 5.63334 37 4.47274 38 2.64281 39 0.32366 40 -2.01403
		 41 -3.89857 42 -5.14668 43 -5.78334 44 -5.89394 45 -5.64388 46 -5.21347 47 -4.79911
		 48 -4.32806 49 -3.6089000000000007 50 -2.68286 51 -1.60304 52 -0.43132 53 0.76513
		 54 1.9177100000000002 55 2.96037 56 3.83332 57 4.48653 58 4.88256 59 4.9987 60 4.82829
		 61 4.3811 62 3.68278 63 2.77334 64 1.70492 65 0.53877 66 -0.65827 67 -1.81757 68 -2.87268
		 69 -3.76312 70 -4.43784 71 -4.85816 72 -5 73 -4.85521 74 -4.43211 75 -3.75494 76 -2.86252
		 77 -1.80601 78 -1.80601;
createNode animCurveTA -n "CTRL_Tail0_rotateZ";
	rename -uid "0DA91EEB-4B95-4FB6-5E89-ACB23E0DB679";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Tail1_rotateX";
	rename -uid "1100C14C-484E-6AF8-498B-BBA3A2C8A973";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 -0.06859 6 -0.2524 7 -0.51852
		 8 -0.83402 9 -1.16598 10 -1.48148 11 -1.7476 12 -1.93141 13 -2 14 -1.9140600000000003
		 15 -1.6875 16 -1.36719 17 -1 18 -0.63281 19 -0.3125 20 -0.08594 21 0 22 -0.14815
		 23 -0.51852 24 -1 25 -1.48148 26 -1.8518499999999998 27 -2 28 -1.8518499999999998
		 29 -1.48148 30 -1 31 -0.51852 32 -0.14815 33 0 34 -0.06859 35 -0.2524 36 -0.51852
		 37 -0.83402 38 -1.16598 39 -1.48148 40 -1.7476 41 -1.93141 42 -2 43 -1.9663200000000003
		 44 -1.8725500000000002 45 -1.72963 46 -1.54848 47 -1.34001 48 -1.11516 49 -0.88484
		 50 -0.65999 51 -0.45152 52 -0.27037000000000005 53 -0.12745 54 -0.03368 55 0 56 0
		 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0
		 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Tail1_rotateY";
	rename -uid "CD31B60F-4C72-CF3C-477D-0FA024D3664A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -1.0423000000000002 2 0.14998 3 1.33366
		 4 2.44089 5 3.40819 6 4.18013 7 4.71244 8 5.19302 9 5.69083 10 6.0056 11 5.9533 12 5.3652
		 13 4.15313 14 2.29004 15 -0.04204 16 -2.3717 17 -4.2277 18 -5.42841 19 -6.00152 20 -5.81766
		 21 -4.9626 22 -3.82306 23 -2.80208 24 -2.03341 25 -1.4646 26 -1.22477 27 -1.25244
		 28 -1.20832 29 -0.75723 30 0.15022 31 1.36547 32 2.91539 33 4.6359 34 6.09066 35 6.85857
		 36 6.82038 37 6.07479 38 4.56803 39 2.46171 40 0.21427 41 -1.70775 42 -3.11892 43 -4.03489
		 44 -4.52502 45 -4.73297 46 -4.81278 47 -4.9316200000000006 48 -4.98616 49 -4.75487
		 50 -4.25101 51 -3.50347 52 -2.5551 53 -1.46025 54 -0.2817 55 0.913 56 2.05536 57 3.0799
		 58 3.92789 59 4.55072 60 4.91268 61 4.99302 62 4.7871500000000005 63 4.30686 64 3.57968
		 65 2.6473 66 1.56316 67 0.38942 68 -0.80664 69 -1.95647 70 -2.99414 71 -3.86017 72 -4.50493
		 73 -4.89144 74 -4.99756 75 -4.8172 76 -4.36069 77 -3.6542099999999995 78 -3.6542099999999995;
createNode animCurveTA -n "CTRL_Tail1_rotateZ";
	rename -uid "78FB60FB-4146-C1D6-159B-6086ADCFCBA7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Tail2_rotateX";
	rename -uid "CD291CE9-40FF-078A-D64B-35815F9DA751";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 -0.06859 6 -0.2524 7 -0.51852
		 8 -0.83402 9 -1.16598 10 -1.48148 11 -1.7476 12 -1.93141 13 -2 14 -1.9140600000000003
		 15 -1.6875 16 -1.36719 17 -1 18 -0.63281 19 -0.3125 20 -0.08594 21 0 22 -0.14815
		 23 -0.51852 24 -1 25 -1.48148 26 -1.8518499999999998 27 -2 28 -1.8518499999999998
		 29 -1.48148 30 -1 31 -0.51852 32 -0.14815 33 0 34 -0.06859 35 -0.2524 36 -0.51852
		 37 -0.83402 38 -1.16598 39 -1.48148 40 -1.7476 41 -1.93141 42 -2 43 -1.9663200000000003
		 44 -1.8725500000000002 45 -1.72963 46 -1.54848 47 -1.34001 48 -1.11516 49 -0.88484
		 50 -0.65999 51 -0.45152 52 -0.27037000000000005 53 -0.12745 54 -0.03368 55 0 56 0
		 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0
		 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Tail2_rotateY";
	rename -uid "0D6017E5-4BF0-F00B-DD2B-75B28F34C9DA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -3.06558 2 -2.0388 3 -0.89515 4 0.29982000000000003
		 5 1.4776 6 2.57068 7 3.5164 8 4.47894 9 5.49965 10 6.34827 11 6.8102 12 6.68719 13 5.86443
		 14 4.29255 15 2.1369 16 -0.14125 17 -2.07359 18 -3.47412 19 -4.359090000000001 20 -4.58123
		 21 -4.20305 22 -3.5839299999999996 23 -3.09708 24 -2.84563 25 -2.74747 26 -2.9047600000000005
		 27 -3.23325 28 -3.3764 29 -2.98829 30 -2.01593 31 -0.61159000000000008 32 1.24074
		 33 3.35966 34 5.2859900000000009 35 6.5716 36 7.06756 37 6.84195 38 5.8112 39 4.10961
		 40 2.17245 41 0.44846 42 -0.8883 43 -1.85771 44 -2.52609 45 -3.02688 46 -3.49733
		 47 -4.08221 48 -4.65149 49 -4.95412 50 -4.97276 51 -4.70635 52 -4.17015 53 -3.39489
		 54 -2.42503 55 -1.31616 56 -0.13184 57 1.06004 58 2.19115 59 3.19666 60 4.01892 61 4.6108
		 62 4.93837 63 4.98286 64 4.7417 65 4.22873 66 3.47336 67 2.51887 68 1.42 69 0.23972
		 70 -0.95429 71 -2.09361 72 -3.11291 73 -3.9537600000000004 74 -4.56797 75 -4.92033
		 76 -4.99063 77 -4.77485 78 -4.77485;
createNode animCurveTA -n "CTRL_Tail2_rotateZ";
	rename -uid "A55A841D-45DF-535A-79AD-CF9D891A8F28";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Tail3_rotateX";
	rename -uid "9879E617-4E99-5A9E-9A03-4C93C6B85B4A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 -0.06859 6 -0.2524 7 -0.51852
		 8 -0.83402 9 -1.16598 10 -1.48148 11 -1.7476 12 -1.93141 13 -2 14 -1.9140600000000003
		 15 -1.6875 16 -1.36719 17 -1 18 -0.63281 19 -0.3125 20 -0.08594 21 0 22 -0.14815
		 23 -0.51852 24 -1 25 -1.48148 26 -1.8518499999999998 27 -2 28 -1.8518499999999998
		 29 -1.48148 30 -1 31 -0.51852 32 -0.14815 33 0 34 -0.06859 35 -0.2524 36 -0.51852
		 37 -0.83402 38 -1.16598 39 -1.48148 40 -1.7476 41 -1.93141 42 -2 43 -1.9663200000000003
		 44 -1.8725500000000002 45 -1.72963 46 -1.54848 47 -1.34001 48 -1.11516 49 -0.88484
		 50 -0.65999 51 -0.45152 52 -0.27037000000000005 53 -0.12745 54 -0.03368 55 0 56 0
		 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0
		 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Tail3_rotateY";
	rename -uid "11E96910-480C-9CB4-EFCA-09A967224FCB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -4.47849 2 -3.8216400000000004 3 -2.94572
		 4 -1.90094 5 -0.74719 6 0.44939000000000007 7 1.62022 8 2.91656 9 4.36064 10 5.69792
		 11 6.68578 12 7.09584 13 6.78272 14 5.6678500000000005 15 3.89037 16 1.8898700000000002
		 17 0.11875 18 -1.24624 19 -2.22337 20 -2.66011 21 -2.60664 22 -2.40376 23 -2.40079
		 24 -2.67314 25 -3.10867 26 -3.77894 27 -4.5703 28 -5.09967 29 -4.9990000000000006
		 30 -4.19882 31 -2.84153 32 -0.90841000000000016 33 1.41449 34 3.6563100000000004
		 35 5.35082 36 6.32567 37 6.62148 38 6.12478 39 4.93927 40 3.47062 41 2.1407400000000005
		 42 1.10107 43 0.31471 44 -0.29515 45 -0.86530000000000007 46 -1.52902 47 -2.42001
		 48 -3.39068 49 -4.16697 50 -4.70441 51 -4.97216 52 -4.95489 53 -4.65359 54 -4.08552
		 55 -3.28326 56 -2.29278 57 -1.17088 58 0.01815 59 1.20613 60 2.32498 61 3.3105400000000005
		 62 4.10634 63 4.66674 64 4.95963 65 4.96821 66 4.69199 67 4.14681 68 3.36391 69 2.38819
		 70 1.27556 71 0.08981 72 -1.10108 73 -2.22886 74 -3.22887 75 -4.04379 76 -4.6269
		 77 -4.94478 78 -4.94478;
createNode animCurveTA -n "CTRL_Tail3_rotateZ";
	rename -uid "58A3B622-46E9-D546-D5AF-AB8FF913395C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Tail4_rotateX";
	rename -uid "FC326922-4EB7-00B6-C18D-16B02D5923AE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 -0.06859 6 -0.2524 7 -0.51852
		 8 -0.83402 9 -1.16598 10 -1.48148 11 -1.7476 12 -1.93141 13 -2 14 -1.9140600000000003
		 15 -1.6875 16 -1.36719 17 -1 18 -0.63281 19 -0.3125 20 -0.08594 21 0 22 -0.14815
		 23 -0.51852 24 -1 25 -1.48148 26 -1.8518499999999998 27 -2 28 -1.8518499999999998
		 29 -1.48148 30 -1 31 -0.51852 32 -0.14815 33 0 34 -0.06859 35 -0.2524 36 -0.51852
		 37 -0.83402 38 -1.16598 39 -1.48148 40 -1.7476 41 -1.93141 42 -2 43 -1.9663200000000003
		 44 -1.8725500000000002 45 -1.72963 46 -1.54848 47 -1.34001 48 -1.11516 49 -0.88484
		 50 -0.65999 51 -0.45152 52 -0.27037000000000005 53 -0.12745 54 -0.03368 55 0 56 0
		 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0
		 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Tail4_rotateY";
	rename -uid "1AE592C9-4F43-8A55-B7E8-18B5DCEE792E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -4.99971 2 -4.84358 3 -4.40979 4 -3.72322
		 5 -2.82321 6 -1.76137 7 -0.59856 8 0.81696 9 2.50057 10 4.18401 11 5.60482 12 6.50979
		 13 6.72518 14 6.14211 15 4.86924 16 3.31724 17 1.9128 18 0.81165 19 -0.0196 20 -0.4368
		 21 -0.49123999999999995 22 -0.51753 23 -0.85186000000000006 24 -1.5502900000000002
		 25 -2.47628 26 -3.6732500000000003 27 -4.99738 28 -6.03503 29 -6.38902 30 -5.96382
		 31 -4.88034 32 -3.10415 33 -0.81231 34 1.5261 35 3.43931 36 4.74242 37 5.45727 38 5.44634
		 39 4.78549 40 3.85032 41 3.03214 42 2.45309 43 2.04984 44 1.72362 45 1.32139 46 0.70024
		 47 -0.27597000000000005 48 -1.45476 49 -2.55016 50 -3.49937 51 -4.24799 52 -4.75309
		 53 -4.98573 54 -4.93256 55 -4.59664 56 -3.99722 57 -3.16867 58 -2.15847 59 -1.02454
		 60 0.16812 61 1.35114 62 2.45671 63 3.4214500000000005 64 4.19006 65 4.71848 66 4.97642
		 67 4.94908 68 4.63805 69 4.06115 70 3.25144 71 2.25535 72 1.12997 73 -0.060180000000000004
		 74 -1.24688 75 -2.36211 76 -3.34193 77 -4.13018 78 -4.13018;
createNode animCurveTA -n "CTRL_Tail4_rotateZ";
	rename -uid "C2E1FF4F-435C-FD32-2C37-A1963781CE92";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Tail5_rotateX";
	rename -uid "7BF38A24-437D-DD24-EE9B-B88A69769938";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 -0.06859 6 -0.2524 7 -0.51852
		 8 -0.83402 9 -1.16598 10 -1.48148 11 -1.7476 12 -1.93141 13 -2 14 -1.9140600000000003
		 15 -1.6875 16 -1.36719 17 -1 18 -0.63281 19 -0.3125 20 -0.08594 21 0 22 -0.14815
		 23 -0.51852 24 -1 25 -1.48148 26 -1.8518499999999998 27 -2 28 -1.8518499999999998
		 29 -1.48148 30 -1 31 -0.51852 32 -0.14815 33 0 34 -0.06859 35 -0.2524 36 -0.51852
		 37 -0.83402 38 -1.16598 39 -1.48148 40 -1.7476 41 -1.93141 42 -2 43 -1.9663200000000003
		 44 -1.8725500000000002 45 -1.72963 46 -1.54848 47 -1.34001 48 -1.11516 49 -0.88484
		 50 -0.65999 51 -0.45152 52 -0.27037000000000005 53 -0.12745 54 -0.03368 55 0 56 0
		 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0
		 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Tail5_rotateY";
	rename -uid "2085A41C-49D1-DB34-9DAA-08AF335F5081";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -4.52545 2 -4.90112 3 -4.99584 4 -4.80418
		 5 -4.33712 6 -3.62144 7 -2.69816 8 -1.40182 9 0.28981 10 2.10799 11 3.78254 12 5.04572
		 13 5.703240000000001 14 5.62089 15 4.87862 16 3.85668 17 2.95137 18 2.28982 19 1.8134300000000003
		 20 1.64602 21 1.72197 22 1.69921 23 1.24133 24 0.29935 25 -0.97621 26 -2.60874 27 -4.42945
		 28 -5.99624 29 -6.88159 30 -6.95952 31 -6.32208 32 -4.90929 33 -2.87738 34 -0.68052
		 35 1.21764 36 2.63306 37 3.5811200000000003 38 3.9109599999999998 39 3.6788900000000004
		 40 3.2359300000000006 41 2.94519 42 2.89856 43 3.00219 44 3.12827 45 3.0978100000000004
		 46 2.74659 47 1.92302 48 0.7708 49 -0.42559 50 -1.5976 51 -2.67802 52 -3.6049200000000003
		 53 -4.32518 54 -4.7975 55 -4.99481 56 -4.90579 57 -4.53556 58 -3.9053300000000006
		 59 -3.05123 60 -2.02222 61 -0.87729 62 0.31793 63 1.49493 64 2.58623 65 3.52927 66 4.270010000000001
		 67 4.76597 68 4.98873 69 4.92551 70 4.57994 71 3.97183 72 3.13604 73 2.12048 74 0.9833599999999999
		 75 -0.21012 76 -1.39156 77 -2.49323 78 -2.49323;
createNode animCurveTA -n "CTRL_Tail5_rotateZ";
	rename -uid "E1A9D591-44DA-48CE-0FAB-E4A3CAE7352F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Tail6_rotateX";
	rename -uid "32748AB5-42B2-E224-E6BA-558EBA984976";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 -0.06859 6 -0.2524 7 -0.51852
		 8 -0.83402 9 -1.16598 10 -1.48148 11 -1.7476 12 -1.93141 13 -2 14 -1.9140600000000003
		 15 -1.6875 16 -1.36719 17 -1 18 -0.63281 19 -0.3125 20 -0.08594 21 0 22 -0.14815
		 23 -0.51852 24 -1 25 -1.48148 26 -1.8518499999999998 27 -2 28 -1.8518499999999998
		 29 -1.48148 30 -1 31 -0.51852 32 -0.14815 33 0 34 -0.06859 35 -0.2524 36 -0.51852
		 37 -0.83402 38 -1.16598 39 -1.48148 40 -1.7476 41 -1.93141 42 -2 43 -1.9663200000000003
		 44 -1.8725500000000002 45 -1.72963 46 -1.54848 47 -1.34001 48 -1.11516 49 -0.88484
		 50 -0.65999 51 -0.45152 52 -0.27037000000000005 53 -0.12745 54 -0.03368 55 0 56 0
		 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0
		 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Tail6_rotateY";
	rename -uid "1B66D004-4187-E95C-C87B-C89D4396F0BA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -3.15015 2 -3.9828299999999994 3 -4.58719
		 4 -4.9286 5 -4.987470000000001 6 -4.76045 7 -4.26054 8 -3.298 9 -1.83148 10 -0.1168
		 11 1.5817800000000002 12 2.99515 13 3.9204000000000003 14 4.20798 15 3.91663 16 3.40077
		 17 3.02767 18 2.89395 19 2.91076 20 3.17365 21 3.59232 22 3.80507 23 3.46199 24 2.50751
		 25 1.09287 26 -0.79735000000000011 27 -2.97959 28 -4.99102 29 -6.37863 30 -6.98765
		 31 -6.87969 32 -5.96443 33 -4.36954 34 -2.52418 35 -0.87183 36 0.41756 37 1.36659
		 38 1.8243400000000003 39 1.8398 40 1.7498 41 1.8972000000000002 42 2.34879 43 2.98215
		 44 3.6391100000000005 45 4.11025 46 4.2026 47 3.73912 48 2.8429 49 1.78371 50 0.62227
		 51 -0.57484 52 -1.7389900000000003 53 -2.8034600000000003 54 -3.7072300000000005
		 55 -4.39848 56 -4.8375900000000005 57 -4.99939 58 -4.87461 59 -4.470390000000001
		 60 -3.80992 61 -2.93104 62 -1.8841500000000002 63 -0.72924 64 0.46746000000000004
		 65 1.63737 66 2.71342 67 3.6339200000000003 68 4.3461200000000009 69 4.80917 70 4.99655
		 71 4.8975 72 4.51771 73 3.8789400000000005 74 3.0178200000000004 75 1.9837000000000002
		 76 0.83587000000000011 77 -0.35987 78 -0.35987;
createNode animCurveTA -n "CTRL_Tail6_rotateZ";
	rename -uid "337E2396-48FC-CD7B-6279-C99DBC0F0EB2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode animCurveTA -n "CTRL_Tail7_rotateX";
	rename -uid "E1C3C13F-4169-3D41-B608-E5A69B5C11D0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 0 2 0 3 0 4 0 5 -0.06859 6 -0.2524 7 -0.51852
		 8 -0.83402 9 -1.16598 10 -1.48148 11 -1.7476 12 -1.93141 13 -2 14 -1.9140600000000003
		 15 -1.6875 16 -1.36719 17 -1 18 -0.63281 19 -0.3125 20 -0.08594 21 0 22 -0.14815
		 23 -0.51852 24 -1 25 -1.48148 26 -1.8518499999999998 27 -2 28 -1.8518499999999998
		 29 -1.48148 30 -1 31 -0.51852 32 -0.14815 33 0 34 -0.06859 35 -0.2524 36 -0.51852
		 37 -0.83402 38 -1.16598 39 -1.48148 40 -1.7476 41 -1.93141 42 -2 43 -1.9663200000000003
		 44 -1.8725500000000002 45 -1.72963 46 -1.54848 47 -1.34001 48 -1.11516 49 -0.88484
		 50 -0.65999 51 -0.45152 52 -0.27037000000000005 53 -0.12745 54 -0.03368 55 0 56 0
		 57 0 58 0 59 0 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0
		 74 0 75 0 76 0 77 0 78 0;
createNode animCurveTA -n "CTRL_Tail7_rotateY";
	rename -uid "1E6AB8E8-4DF7-14F7-2A54-6BA717207A12";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 78 ".ktv[0:77]"  1 -1.14764 2 -2.27153 3 -3.2652 4 -4.0717
		 5 -4.6448 6 -4.95163 7 -4.97462 8 -4.49404 9 -3.44093 10 -2.04739 11 -0.55929 12 0.76634000000000013
		 13 1.73162 14 2.1847 15 2.17483 16 2.04029 17 2.1265 18 2.50375 19 3.0539 20 3.84193
		 21 4.74743 22 5.38079 23 5.36799 24 4.63453 25 3.31899 26 1.40025 27 -0.93647 28 -3.21951
		 29 -4.98028 30 -6.04263 31 -6.44216 32 -6.05947 33 -4.9917 34 -3.6378000000000004
		 35 -2.41307 36 -1.46296 37 -0.7454 38 -0.39805 39 -0.3656 40 -0.31219 41 0.096830000000000013
		 42 0.91324000000000016 43 1.99371 44 3.1544400000000006 45 4.15714 46 4.7783600000000011
		 47 4.81074 48 4.34895 49 3.6378700000000004 50 2.71824 51 1.6428 52 0.47318 53 -0.72356
		 54 -1.8788200000000002 55 -2.92639 56 -3.8062000000000005 57 -4.46782 58 -4.87333
		 59 -4.99948 60 -4.83904 61 -4.40121 62 -3.7110800000000004 63 -2.80822 64 -1.74438
		 65 -0.58054 66 0.61657 67 1.77834 68 2.83817 69 3.7353000000000005 70 4.41831 71 4.84805
		 72 4.99987 73 4.86508 74 4.45141 75 3.7825600000000006 76 2.89688 77 1.8451399999999998
		 78 1.8451399999999998;
createNode animCurveTA -n "CTRL_Tail7_rotateZ";
	rename -uid "CF9B30E8-4442-6AC1-D38A-83AF6E0E1228";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 78 0;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "14316F52-4A8E-5426-D9D9-5E84B5EFA4EF";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "28BCEE34-4E23-C0AD-6D16-30A39476991D";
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
	setAttr -s 12 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 15 ".s";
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
connectAttr "CTRL_Jaw_rotateX.o" "FRN.phl[103]";
connectAttr "CTRL_Jaw_rotateY.o" "FRN.phl[104]";
connectAttr "CTRL_Jaw_rotateZ.o" "FRN.phl[105]";
connectAttr "CTRL_Tail0_rotateX.o" "FRN.phl[106]";
connectAttr "CTRL_Tail0_rotateY.o" "FRN.phl[107]";
connectAttr "CTRL_Tail0_rotateZ.o" "FRN.phl[108]";
connectAttr "CTRL_Tail1_rotateX.o" "FRN.phl[109]";
connectAttr "CTRL_Tail1_rotateY.o" "FRN.phl[110]";
connectAttr "CTRL_Tail1_rotateZ.o" "FRN.phl[111]";
connectAttr "CTRL_Tail2_rotateX.o" "FRN.phl[112]";
connectAttr "CTRL_Tail2_rotateY.o" "FRN.phl[113]";
connectAttr "CTRL_Tail2_rotateZ.o" "FRN.phl[114]";
connectAttr "CTRL_Tail3_rotateX.o" "FRN.phl[115]";
connectAttr "CTRL_Tail3_rotateY.o" "FRN.phl[116]";
connectAttr "CTRL_Tail3_rotateZ.o" "FRN.phl[117]";
connectAttr "CTRL_Tail4_rotateX.o" "FRN.phl[118]";
connectAttr "CTRL_Tail4_rotateY.o" "FRN.phl[119]";
connectAttr "CTRL_Tail4_rotateZ.o" "FRN.phl[120]";
connectAttr "CTRL_Tail5_rotateX.o" "FRN.phl[121]";
connectAttr "CTRL_Tail5_rotateY.o" "FRN.phl[122]";
connectAttr "CTRL_Tail5_rotateZ.o" "FRN.phl[123]";
connectAttr "CTRL_Tail6_rotateX.o" "FRN.phl[124]";
connectAttr "CTRL_Tail6_rotateY.o" "FRN.phl[125]";
connectAttr "CTRL_Tail6_rotateZ.o" "FRN.phl[126]";
connectAttr "CTRL_Tail7_rotateX.o" "FRN.phl[127]";
connectAttr "CTRL_Tail7_rotateY.o" "FRN.phl[128]";
connectAttr "CTRL_Tail7_rotateZ.o" "FRN.phl[129]";
connectAttr "CTRL_Thigh_L_rotateX.o" "FRN.phl[130]";
connectAttr "CTRL_Thigh_L_rotateY.o" "FRN.phl[131]";
connectAttr "CTRL_Thigh_L_rotateZ.o" "FRN.phl[132]";
connectAttr "CTRL_Knee_L_rotateX.o" "FRN.phl[133]";
connectAttr "CTRL_Knee_L_rotateY.o" "FRN.phl[134]";
connectAttr "CTRL_Knee_L_rotateZ.o" "FRN.phl[135]";
connectAttr "CTRL_Foot_L_rotateX.o" "FRN.phl[136]";
connectAttr "CTRL_Foot_L_rotateY.o" "FRN.phl[137]";
connectAttr "CTRL_Foot_L_rotateZ.o" "FRN.phl[138]";
connectAttr "CTRL_Thigh_R_rotateX.o" "FRN.phl[139]";
connectAttr "CTRL_Thigh_R_rotateY.o" "FRN.phl[140]";
connectAttr "CTRL_Thigh_R_rotateZ.o" "FRN.phl[141]";
connectAttr "CTRL_Knee_R_rotateX.o" "FRN.phl[142]";
connectAttr "CTRL_Knee_R_rotateY.o" "FRN.phl[143]";
connectAttr "CTRL_Knee_R_rotateZ.o" "FRN.phl[144]";
connectAttr "CTRL_Foot_R_rotateX.o" "FRN.phl[145]";
connectAttr "CTRL_Foot_R_rotateY.o" "FRN.phl[146]";
connectAttr "CTRL_Foot_R_rotateZ.o" "FRN.phl[147]";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
dataStructure -fmt "raw" -as "name=externalContentTable:string=node:string=key:string=upath:uint32=upathcrc:string=rpath:string=roles";
applyMetadata -fmt "raw" -v "channel\nname externalContentTable\nstream\nname v1.0\nindexType numeric\nstructure externalContentTable\n0\n\"FRN\" \"\" \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ZhuoYa.ma\" 3919839310 \"D:/UniversalFightingEngineDemo/ArtSource/HarborV3/FiveV2/Rig04/ZhuoYa.ma\" \"FileRef\"\nendStream\nendChannel\nendAssociations\n" 
		-scn;
// End of ZhuoYa.ma

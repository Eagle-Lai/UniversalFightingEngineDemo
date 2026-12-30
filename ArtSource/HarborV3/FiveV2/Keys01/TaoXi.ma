//Maya ASCII 2025 scene
//Name: TaoXi.ma
//Last modified: Tue, Dec 29, 2026 07:17:13 PM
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
fileInfo "UUID" "2AD1CA1A-40AE-4EB7-1462-5D96304587A4";
createNode transform -s -n "persp";
	rename -uid "80AE71C3-48C9-629E-A9B6-C58EFE25E076";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "363CA4FE-45C0-8D98-5E90-17A99311DD74";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "0342D48C-4994-DA2B-10AD-76A84FE04ECF";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "09E76463-4EC0-1FEE-0647-3D8234A99451";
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
	rename -uid "2B323F3D-4FBC-95E4-6ADA-5CACA90ACF4D";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "7D70F3C3-43C2-D8A4-83FF-A2BACACDC138";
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
	rename -uid "CA3BCB2B-43C9-DBF3-FF93-648711FDC2E5";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "6397A76B-479D-A6A8-039E-EC998CCDA254";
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
	rename -uid "47303974-4AFB-4F76-323A-568BF9991757";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "F4D0297D-4347-1B58-4B64-00BA9868B95F";
createNode displayLayer -n "defaultLayer";
	rename -uid "FDFA452B-4667-2B4E-D6AC-B0AE0476DAE0";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "AA9411C9-41C7-67C0-CB82-39A8101D5724";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "1D3EB23D-458A-3CBF-E272-7A99AC2161F8";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "D861962A-4686-58ED-5ACD-16BD09F31F35";
	setAttr -s 48 ".phl";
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
	setAttr ".ed" -type "dataReferenceEdits" 
		"FRN"
		"FRN" 0
		"FRN" 49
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
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateX" 
		"FRN.placeHolderList[16]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateY" 
		"FRN.placeHolderList[17]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateZ" 
		"FRN.placeHolderList[18]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateX" 
		"FRN.placeHolderList[19]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateY" 
		"FRN.placeHolderList[20]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateZ" 
		"FRN.placeHolderList[21]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateX" 
		"FRN.placeHolderList[22]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateY" 
		"FRN.placeHolderList[23]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateZ" 
		"FRN.placeHolderList[24]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_L|F:CTRL_Curl_L.rotateX" 
		"FRN.placeHolderList[25]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_L|F:CTRL_Curl_L.rotateY" 
		"FRN.placeHolderList[26]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_L|F:CTRL_Curl_L.rotateZ" 
		"FRN.placeHolderList[27]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_R|F:CTRL_Curl_R.rotateX" 
		"FRN.placeHolderList[28]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_R|F:CTRL_Curl_R.rotateY" 
		"FRN.placeHolderList[29]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_R|F:CTRL_Curl_R.rotateZ" 
		"FRN.placeHolderList[30]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateX" 
		"FRN.placeHolderList[31]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateY" 
		"FRN.placeHolderList[32]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateZ" 
		"FRN.placeHolderList[33]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateX" 
		"FRN.placeHolderList[34]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateY" 
		"FRN.placeHolderList[35]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateZ" 
		"FRN.placeHolderList[36]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateX" 
		"FRN.placeHolderList[37]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateY" 
		"FRN.placeHolderList[38]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateZ" 
		"FRN.placeHolderList[39]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateX" 
		"FRN.placeHolderList[40]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateY" 
		"FRN.placeHolderList[41]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateZ" 
		"FRN.placeHolderList[42]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateX" 
		"FRN.placeHolderList[43]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateY" 
		"FRN.placeHolderList[44]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateZ" 
		"FRN.placeHolderList[45]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateX" 
		"FRN.placeHolderList[46]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateY" 
		"FRN.placeHolderList[47]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateZ" 
		"FRN.placeHolderList[48]" "";
lockNode -l 1 ;
createNode animCurveTA -n "CTRL_Hip_rotateX";
	rename -uid "753A5008-4580-3A34-3A70-1496D54E8DC5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 26 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "471E3A3C-4E53-8B2A-F765-559177A2DC49";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -23 2 -18.842 3 -16.0205 4 -13.199 5 -10.3775
		 6 -9.26375 7 -8.15 8 -9.11525 9 -10.0805 10 -11.18364 11 -12.28679 12 -13.38993 13 -14.493070000000001
		 14 -15.596210000000001 15 -16.69936 16 -17.8025 17 -18.38 18 -18.9575 19 -19.535
		 20 -20.1125 21 -20.69 22 -21.267500000000002 23 -21.845 24 -22.4225 25 -23 26 -23;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "078F1577-4B68-1CF9-ECD7-CD95E8E52289";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 26 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "9AA82A8D-40A1-CD00-9D6F-F79D586A05FE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 8 2 9.4 3 10.35 4 11.300000000000002 5 12.25
		 6 12.625 7 13 8 12.675 9 12.35 10 11.97857 11 11.60714 12 11.23571 13 10.86429 14 10.49286
		 15 10.121430000000002 16 9.75 17 9.55556 18 9.36111 19 9.16667 20 8.97222 21 8.77778
		 22 8.58333 23 8.38889 24 8.19444 25 8 26 8;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "2B4015EB-4377-B433-BD6B-A2953CBA3587";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -4 2 1.082 3 4.5305 4 7.979000000000001
		 5 11.4275 6 12.788750000000002 7 14.15 8 12.97025 9 11.7905 10 10.44221 11 9.09393
		 12 7.7456400000000007 13 6.39736 14 5.04907 15 3.70079 16 2.3525 17 1.64667 18 0.94083
		 19 0.235 20 -0.47083000000000008 21 -1.1766700000000003 22 -1.8825000000000003 23 -2.58833
		 24 -3.29417 25 -4 26 -4;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "81FCF786-4681-5184-F4B1-7B8B0FCB57FD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 26 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "2B65B04A-4AAA-4EEA-9FCE-209814F8A9B0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -8.96357 2 -9.92349 3 -10.63103 4 -11.40367
		 5 -12.25971 6 -12.62504 7 -13.00796 8 -12.67504 9 -12.35549 10 -12.005460000000001
		 11 -11.67037 12 -11.34897 13 -11.0401 14 -10.74263 15 -10.45551 16 -10.17768 17 -10.03561
		 18 -9.89567 19 -9.75771 20 -9.62159 21 -9.48717 22 -9.3543 23 -9.22285 24 -9.09265
		 25 -8.96357 26 -8.96357;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "0AF7AF01-4D01-AE1D-2D9B-0EBD267C321A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 26.71625 2 18.60606 3 13.13004 4 7.6808200000000006
		 5 2.26324 6 0.13466 7 -1.98769 8 -0.14869 9 1.69503 10 3.80757 11 5.92555 12 8.04862
		 13 10.17647 14 12.30879 15 14.445299999999998 16 16.58574 17 17.70775 18 18.83074
		 19 19.95466 20 21.0795 21 22.20522 22 23.33178 23 24.45916 24 25.58732 25 26.71625
		 26 26.71625;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "042624EF-4DCE-C909-E2E4-928FA82406B4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -4.05618 2 -3.19491 3 -2.44159 4 -1.5442300000000002
		 5 -0.49166 6 -0.03016 7 0.45908 8 0.03344 9 -0.37124 10 -0.80905 11 -1.22156 12 -1.6097
		 13 -1.9742900000000003 14 -2.31607 15 -2.63567 16 -2.9336 17 -3.08108 18 -3.2228
		 19 -3.3588 20 -3.48911 21 -3.6137700000000006 22 -3.7327999999999997 23 -3.84621
		 24 -3.9539999999999997 25 -4.05618 26 -4.05618;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "714C1CC9-450C-DEEA-3A00-D782AD3AA9AA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 26 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "062B5AB0-4792-41E1-7668-5AA4DEDBC992";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -14.93333 2 -16.24 3 -17.12667 4 -18.01333
		 5 -18.9 6 -19.25 7 -19.6 8 -19.29667 9 -18.99333 10 -18.64667 11 -18.3 12 -17.95333
		 13 -17.60667 14 -17.26 15 -16.91333 16 -16.56667 17 -16.38519 18 -16.2037 19 -16.02222
		 20 -15.84074 21 -15.65926 22 -15.47778 23 -15.2963 24 -15.11481 25 -14.93333 26 -14.93333;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "F7AB71EE-4565-34F7-0127-AAA05683036E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 -3.36 3 -5.64 4 -7.92 5 -10.2 6 -11.1
		 7 -12 8 -11.22 9 -10.44 10 -9.54857 11 -8.65714 12 -7.76571 13 -6.87429 14 -5.98286
		 15 -5.09143 16 -4.2 17 -3.73333 18 -3.26667 19 -2.8 20 -2.33333 21 -1.86667 22 -1.4
		 23 -0.93333 24 -0.46667 25 0 26 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "ECEA2F49-46FC-EE8D-A55F-10BEF0BD11FD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -40.41201 2 -42.73809 3 -43.09898 4 -46.86198
		 5 -50.448080000000004 6 -51.81287 7 -53.14803 8 -51.99261 9 -50.81489 10 -49.44208
		 11 -48.041200000000011 12 -46.61281 13 -45.67712 14 -44.73805 15 -43.79529 16 -42.84849
		 17 -42.59584 18 -42.3388 19 -42.07731 20 -41.81133 21 -41.54081 22 -41.26567 23 -40.98587
		 24 -40.70134 25 -40.41201 26 -40.41201;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "121F117D-49D8-7399-4441-3FB193EB46F6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 28.44922 2 24.80835 3 22.20026 4 19.98894
		 5 17.76168 6 16.87768 7 15.990700000000002 8 16.75959 9 17.52623 10 18.39978 11 19.27068
		 12 20.13906 13 21.06401 14 21.99052 15 22.9185 16 23.847890000000003 17 24.36156
		 18 24.87464 19 25.38713 20 25.89903 21 26.41032 22 26.92099 23 27.43103 24 27.94045
		 25 28.44922 26 28.44922;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "4470308D-43F7-71FA-15C1-1CB4573D21F7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 17.27537 2 17.20915 3 17.31068 4 17.06845
		 5 16.85606 6 16.78054 7 16.70969 8 16.77082 9 16.83546 10 16.91366 11 16.99648 12 17.08391
		 13 17.11788 14 17.15749 15 17.20284 16 17.25405 17 17.25387 18 17.25444 19 17.25571
		 20 17.25764 21 17.26018 22 17.26328 23 17.26688 24 17.27093 25 17.27537 26 17.27537;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "554CDEF9-40D2-9FBD-C10B-CBBCA156D385";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 56.11181 2 60.183840000000004 3 63.763099999999994
		 4 64.23476 5 64.35646 6 64.30868 7 64.20693 8 64.29823 9 64.34901 10 64.35726 11 64.31227
		 12 64.2139 13 63.57398 14 62.92437000000001 15 62.264800000000008 16 61.594979999999993
		 17 61.010430000000007 18 60.420090000000009 19 59.82382 20 59.22144 21 58.612799999999993
		 22 57.99771 23 57.37599 24 56.747420000000005 25 56.11181 26 56.11181;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "B698E3CF-485A-8358-4804-679474D6740B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 11.30926 2 12.38946 3 13.14476 4 13.607600000000001
		 5 14.02193 6 14.17046 7 14.30963 8 14.18957 9 14.06242 10 13.90892 11 13.7472 12 13.57774
		 13 13.35833 14 13.13731 15 12.91469 16 12.6905 17 12.54773 18 12.40228 19 12.25415
		 20 12.103350000000002 21 11.94987 22 11.79373 23 11.63491 24 11.47342 25 11.30926
		 26 11.30926;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "DD9F7EFB-4FFB-AC18-32FD-88B874D229D6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -15.681160000000002 2 -15.943179999999998
		 3 -15.8519 4 -16.28934 5 -16.76702 6 -16.96638 7 -17.17151 8 -16.9934 9 -16.8196
		 10 -16.62648 11 -16.4394 12 -16.25847 13 -16.17688 14 -16.09262 15 -16.00567 16 -15.91598
		 17 -15.904200000000001 18 -15.88902 19 -15.870390000000002 20 -15.84821 21 -15.82241
		 22 -15.79289 23 -15.75958 24 -15.72237 25 -15.681160000000002 26 -15.681160000000002;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "60014B18-4220-D122-BBC6-B9BD550BC77B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -9.27623 2 -12.21077 3 -16.144650000000002
		 4 -13.79559 5 -11.26146 6 -10.21303 7 -9.13856 8 -10.071250000000001 9 -10.984470000000002
		 10 -12.00364 11 -12.99591 12 -13.96053 13 -13.92572 14 -13.88283 15 -13.83171 16 -13.772220000000003
		 17 -13.28104 18 -12.78799 19 -12.29297 20 -11.79589 21 -11.29667 22 -10.79519 23 -10.29137
		 24 -9.78508 25 -9.27623 26 -9.27623;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "A74C9683-40F3-1EDA-0C4A-6894D41452F4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 5.99997 2 5.7141 3 5.1367000000000012
		 4 5.66797 5 6.20947 6 6.42455 7 6.63977 8 6.45325 9 6.26679 10 6.0541 11 5.84224
		 12 5.6316200000000007 13 5.59646 14 5.56116 15 5.5258600000000007 16 5.49069 17 5.55156
		 18 5.61129 19 5.6699 20 5.72742 21 5.7839 22 5.83935 23 5.89383 24 5.94736 25 5.99997
		 26 5.99997;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "789A80C5-496C-32EF-7FA6-12A7A62C6484";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 2.763 2 2.9929 3 2.92806 4 3.40346 5 3.87719
		 6 4.0637 7 4.24981 8 4.08854 9 3.92696 10 3.742 11 3.55679 12 3.3713400000000004
		 13 3.27467 14 3.17457 15 3.07107 16 2.96421 17 2.94758 18 2.92955 19 2.91012 20 2.88927
		 21 2.86697 22 2.84321 23 2.81798 24 2.79125 25 2.763 26 2.763;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "B978E0A8-4F5A-6BAB-40F5-12BB46D85A0A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -4.56567 2 3.82244 3 2.40422 4 -96.15626
		 5 -119.00652000000001 6 -124.50705 7 -128.71954 8 -125.13443 9 -120.62325 10 -113.9662
		 11 -105.23299 12 -94.03893 13 -33.63058 14 -1.00176 15 4.72378 16 5.04034 17 4.46683
		 18 3.64269 19 2.66038 20 1.57483 21 0.41988 22 -0.78304 23 -2.02021 24 -3.2829 25 -4.56567
		 26 -4.56567;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "84A8E478-4949-EFB7-40DB-BEB34E010DCE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -38.31263 2 -59.37088 3 -74.98312 4 -76.66349
		 5 -72.12772 6 -69.84394 7 -67.42872 8 -69.52815 9 -71.53545 10 -73.65468 11 -75.4826
		 12 -76.86177 13 -82.89315 14 -77.45151 15 -71.07506 16 -64.93664 17 -61.82188 18 -58.763200000000005
		 19 -55.75179 20 -52.77993 21 -49.84099 22 -46.92929 23 -44.03998 24 -41.16894 25 -38.31263
		 26 -38.31263;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "D0215A35-4336-880C-7574-DA93428B6E6F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -36.69007 2 -31.70657 3 -19.494520000000005
		 4 98.6575 5 123.25913000000001 6 129.42361 7 134.28835 8 130.13858000000002 9 125.0542
		 10 117.72957000000001 11 108.31307 12 96.41727 13 24.81997 14 -14.10779 15 -24.70949
		 16 -29.26274 17 -30.75346 18 -31.91992 19 -32.8717 20 -33.67722 21 -34.38148 22 -35.015430000000009
		 23 -35.60118 24 -36.15518 25 -36.69007 26 -36.69007;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "9D9D555E-4573-3AB1-57CF-3FAC6D5DFEC6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -46.76476 2 -20.655610000000003 3 -8.264
		 4 -0.0387 5 -0.03782 6 -0.03749 7 -0.03716 8 -0.03745 9 -0.03773 10 -0.03807 11 -0.03841
		 12 -0.03876 13 -2.79062 14 -6.66375 15 -10.95402 16 -15.69775 17 -18.38832 18 -21.23937
		 19 -24.26577 20 -27.48232 21 -30.90259 22 -34.53765 23 -38.39423 24 -42.47268 25 -46.76476
		 26 -46.76476;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "CDA17418-4FDD-FAE9-A255-889F927885F2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -58.020779999999995 2 -43.12337 3 -26.90685
		 4 -1.18754 5 -1.12251 6 -1.09895 7 -1.07651 8 -1.0959 9 -1.11611 10 -1.14028 11 -1.1656400000000002
		 12 -1.19223 13 -14.467390000000002 14 -23.8499 15 -31.385890000000003 16 -37.82423
		 17 -40.852070000000005 18 -43.6711 19 -46.29265 20 -48.72316 21 -50.96532 22 -53.01902
		 23 -54.88202 24 -56.5507 25 -58.020779999999995 26 -58.020779999999995;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "62971FA9-42DF-5684-E361-4A97FA6587C3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 75.68818 2 49.18549 3 33.10433 4 2.53933
		 5 2.5688700000000004 6 2.57909 7 2.58858 8 2.58039 9 2.57167 10 2.561 11 2.5495 12 2.53712
		 13 21.01903 14 30.278540000000003 15 37.23866 16 43.45522 17 46.6311 18 49.82911
		 19 53.09352 20 56.46119 21 59.96282 22 63.62297 23 67.45933 24 71.48129 25 75.68818
		 26 75.68818;
createNode animCurveTA -n "CTRL_Curl_L_rotateX";
	rename -uid "6059E10A-4B26-F216-4B87-3F968E70D619";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 2.24 3 3.76 4 5.28 5 6.8 6 7.4000000000000012
		 7 8 8 7.48 9 6.9600000000000009 10 6.36571 11 5.77143 12 5.17714 13 4.58286 14 3.9885699999999997
		 15 3.39429 16 2.8 17 2.48889 18 2.17778 19 1.86667 20 1.55556 21 1.2444400000000002
		 22 0.93332999999999988 23 0.62222000000000011 24 0.31111000000000005 25 0 26 0;
createNode animCurveTA -n "CTRL_Curl_L_rotateY";
	rename -uid "CCF11A56-4B4D-C8B8-7B05-ADBF7FFC737D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 1.386 3 2.3265 4 3.267 5 4.2075 6 4.57875
		 7 4.95 8 4.62825 9 4.3065 10 3.93879 11 3.5710700000000006 12 3.20336 13 2.83564
		 14 2.4679300000000004 15 2.10021 16 1.7325 17 1.54 18 1.3475 19 1.155 20 0.96249999999999991
		 21 0.77 22 0.5775 23 0.385 24 0.1925 25 0 26 0;
createNode animCurveTA -n "CTRL_Curl_L_rotateZ";
	rename -uid "76203EAF-40E5-6435-4482-C496B355842D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 0 3 0 4 0 5 0 6 1.25 7 2.5 8 3.7499999999999996
		 9 5 10 4.16667 11 3.33333 12 2.5 13 1.66667 14 0.83333 15 0 16 0 17 0 18 0 19 0 20 0
		 21 0 22 0 23 0 24 0 25 0 26 0;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "A8708570-4A33-9055-A642-97966E37515C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -14.17952 2 -18.11487 3 -20.59861 4 -22.97277
		 5 -25.2611 6 -26.14462 7 -27.01822 8 -26.26166 9 -25.49772 10 -24.61497 11 -23.72107
		 12 -22.815040000000003 13 -21.89577 14 -20.96195 15 -20.01211 16 -19.04456 17 -18.53033
		 18 -18.01041 19 -17.48446 20 -16.95211 21 -16.41298 22 -15.86663 23 -15.312620000000003
		 24 -14.75043 25 -14.17952 26 -14.17952;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "0AFC688E-4817-3C3B-A87E-E1B02D8B7041";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 21.02407 2 16.22611 3 12.9825 4 9.74548
		 5 6.5127800000000011 6 5.23746 7 3.9624000000000006 8 5.06744 9 6.17266 10 7.43609
		 11 8.69995 12 9.96437 13 11.22946 14 12.495370000000001 15 13.76222 16 15.03016 17 15.69443
		 18 16.35907 19 17.0241 20 17.68955 21 18.35544 22 19.02181 23 19.68869 24 20.35609
		 25 21.02407 26 21.02407;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "BD32C2E4-4C86-D526-3479-3BA65CB44003";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -17.3841 2 -17.58731 3 -17.70164 4 -17.81592
		 5 -17.94171 6 -17.99657 7 -18.05511 8 -18.00415 9 -17.95601 10 -17.90404 11 -17.85486
		 12 -17.80794 13 -17.76271 14 -17.71851 15 -17.67465 16 -17.63032 17 -17.60663 18 -17.58242
		 19 -17.55755 20 -17.53185 21 -17.50513 22 -17.47721 23 -17.44789 24 -17.41694 25 -17.3841
		 26 -17.3841;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "46D222BF-4379-CC2F-88D5-33B138672EAC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 48.8347 2 55.03406 3 58.85008 4 62.404130000000009
		 5 65.72804 6 66.98209 7 68.20511 8 67.14693 9 66.06555 10 64.80035 11 63.502690000000008
		 12 62.1712 13 60.804330000000007 14 59.400360000000006 15 57.9573 16 56.47291 17 55.67851
		 18 54.87168 19 54.05199 20 53.21897 21 52.372110000000006 22 51.510870000000004 23 50.63466
		 24 49.74284 25 48.8347 26 48.8347;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "9A86C8CE-4533-957B-D960-B5A69D3B3482";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -8.58906 2 -9.93793 3 -10.76468 4 -11.52945
		 5 -12.23905 6 -12.50527 7 -12.76413 8 -12.5402 9 -12.31078 10 -12.04158 11 -11.7646
		 12 -11.47951 13 -11.18592 14 -10.883460000000001 15 -10.571710000000001 16 -10.25021
		 17 -10.07787 18 -9.90265 19 -9.72449 20 -9.54331 21 -9.35902 22 -9.17154 23 -8.98079
		 24 -8.78666 25 -8.58906 26 -8.58906;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "D4F66F94-438A-336A-BDFF-C985228AA87E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 13.63162 2 13.99881 3 14.12584 4 14.18156
		 5 14.183 6 14.17162 7 14.15454 8 14.16965 9 14.18056 10 14.1873 11 14.18727 12 14.17967
		 13 14.16367 14 14.138300000000001 15 14.10254 16 14.05519 17 14.02536 18 13.99179
		 19 13.95426 20 13.91254 21 13.86638 22 13.81551 23 13.75964 24 13.69845 25 13.63162
		 26 13.63162;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "C0C32FDC-4691-65D6-0D52-80912C8DD1A7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -43.37454 2 -44.45759 3 -44.96299 4 -45.30121
		 5 -45.48186 6 -45.51119 7 -45.51717 8 -45.51333 9 -45.49198 10 -45.44593 11 -45.37651
		 12 -45.28338 13 -45.16613 14 -45.02424 15 -44.85712 16 -44.66404 17 -44.55234 18 -44.43315
		 19 -44.30633 20 -44.171700000000008 21 -44.0291 22 -43.878310000000006 23 -43.71911
		 24 -43.55128 25 -43.37454 26 -43.37454;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "35182C65-41BD-A2FF-E187-20ACF73A210D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -17.07354 2 -16.58125 3 -16.39101 4 -16.29826
		 5 -16.29127 6 -16.31006 7 -16.3403 8 -16.313440000000003 9 -16.29514 10 -16.28509
		 11 -16.287100000000002 12 -16.30171 13 -16.32952 14 -16.37116 15 -16.42737 16 -16.49894
		 17 -16.54283 18 -16.59133 19 -16.64457 20 -16.70271 21 -16.76594 22 -16.83443 23 -16.90839
		 24 -16.98801 25 -17.07354 26 -17.07354;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "6B89275D-42A3-E918-A3B8-5C9578B43692";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 17.54472 2 17.02322 3 16.67848 4 16.33915
		 5 16.0031 6 15.87084 7 15.738569999999998 8 15.853210000000002 9 15.96783 10 16.09891
		 11 16.23025 12 16.36198 13 16.49424 14 16.62716 15 16.76086 16 16.89546 17 16.96632
		 18 17.03747 19 17.10893 20 17.1807 21 17.2528 22 17.32524 23 17.39804 24 17.47119
		 25 17.54472 26 17.54472;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "095C19CD-4A02-316D-8C9A-2CB9599D4F37";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 62.32113 2 64.88209 3 66.44196 4 68.68591
		 5 74.02252 6 187.89895 7 219.74085 8 216.87495000000004 9 214.12545 10 208.13317
		 11 161.65195 12 94.425510000000017 13 77.39869 14 70.05676 15 66.04286 16 65.43713
		 17 65.12892 18 64.82004 19 64.50606 20 64.18299 21 63.847279999999991 22 63.4958
		 23 63.12578 24 62.73487 25 62.32113 26 62.32113;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "FBC29BC3-4B65-C4D7-891A-1C83CE50D9F2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 66.49875 2 68.46417 3 70.77516 4 74.17931
		 5 79.17458 6 83.92359 7 82.122 8 81.29175 9 80.40671 10 79.04979 11 82.67775 12 79.80339
		 13 75.64808 14 72.48366 15 70.13094 16 69.20711 17 68.77987 18 68.38873 19 68.03174
		 20 67.70697 21 67.41251 22 67.14642 23 66.90676 24 66.69154 25 66.49875 26 66.49875;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "9153B45D-4CDF-E7A5-8C94-CF8EB511614B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 81.31408 2 87.25158 3 90.38885 4 93.15004
		 5 97.12112 6 198.8407 7 227.21691 8 223.4116 9 219.81051 10 213.19446 11 173.09061
		 12 112.96219 13 98.96974 14 93.12105 15 89.68734 16 88.47961 17 87.8089 18 87.10926
		 19 86.37924 20 85.61766 21 84.82363 22 83.99649 23 83.13586 24 82.24165 25 81.31408
		 26 81.31408;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "25A44F30-4A97-463A-A992-8592DBB1954D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -50.75168 2 -36.26579 3 -25.6231 4 -16.23392
		 5 -8.40847 6 -0.57726 7 -0.04195 8 -0.041870000000000004 9 -0.04181 10 -0.04178 11 -1.67698
		 12 -7.8393 13 -14.31397 14 -21.11943 15 -28.10639 16 -32.27021 17 -34.48758 18 -36.70973
		 19 -38.91805 20 -41.09254 21 -43.21254 22 -45.257450000000006 23 -47.20749 24 -49.044330000000009
		 25 -50.75168 26 -50.75168;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "37900647-4756-67D4-6E77-0F9AFBAE3ED5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 55.65805 2 54.22458 3 49.73592 4 42.09703
		 5 30.813460000000003 6 6.76458 7 1.51933 8 1.5086500000000003 9 1.49976 10 1.49609
		 11 12.15171 12 28.75491 13 38.98731 14 46.14217 15 51.09668 16 52.92592 17 53.69762
		 18 54.34392 19 54.86729 20 55.27095 21 55.55885 22 55.73573 23 55.80707 24 55.77896
		 25 55.65805 26 55.65805;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "A800CFFA-41E4-CD92-DDF7-22B9CFE1E0D5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -83.63898 2 -64.98265 3 -52.03231 4 -40.40321
		 5 -29.53496 6 -9.08243 7 -2.3589 8 -2.36574 9 -2.37138 10 -2.3737 11 -15.0755 12 -29.54675
		 13 -38.757780000000004 14 -47.01665 15 -55.04736 16 -60.102260000000008 17 -62.80491
		 18 -65.52818 19 -68.25527 20 -70.96769 21 -73.64603 22 -76.27068 23 -78.82261 24 -81.28403
		 25 -83.63898 26 -83.63898;
createNode animCurveTA -n "CTRL_Curl_R_rotateX";
	rename -uid "A6B6C7F3-4EB6-2FE7-4117-54A163E4E4DC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 2.24 3 3.76 4 5.28 5 6.8 6 7.4000000000000012
		 7 8 8 7.48 9 6.9600000000000009 10 6.36571 11 5.77143 12 5.17714 13 4.58286 14 3.9885699999999997
		 15 3.39429 16 2.8 17 2.48889 18 2.17778 19 1.86667 20 1.55556 21 1.2444400000000002
		 22 0.93332999999999988 23 0.62222000000000011 24 0.31111000000000005 25 0 26 0;
createNode animCurveTA -n "CTRL_Curl_R_rotateY";
	rename -uid "21D86B3A-4FA6-B30F-5618-EDA2955D7A7C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 1.386 3 2.3265 4 3.267 5 4.2075 6 4.57875
		 7 4.95 8 4.62825 9 4.3065 10 3.93879 11 3.5710700000000006 12 3.20336 13 2.83564
		 14 2.4679300000000004 15 2.10021 16 1.7325 17 1.54 18 1.3475 19 1.155 20 0.96249999999999991
		 21 0.77 22 0.5775 23 0.385 24 0.1925 25 0 26 0;
createNode animCurveTA -n "CTRL_Curl_R_rotateZ";
	rename -uid "6DAA99F2-483C-3D9A-0AE0-E09920072A92";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 0 3 0 4 0 5 0 6 -1.25 7 -2.5 8 -3.7499999999999996
		 9 -5 10 -4.16667 11 -3.33333 12 -2.5 13 -1.66667 14 -0.83333 15 0 16 0 17 0 18 0
		 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "A40D2C27-4339-F7B0-34E5-8288FC670E21";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "83A61FBE-4947-CA85-D8A9-8BBA08D04A6E";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 26 -ast 1 -aet 26 ";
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
connectAttr "CTRL_Shoulder_R_rotateX.o" "FRN.phl[16]";
connectAttr "CTRL_Shoulder_R_rotateY.o" "FRN.phl[17]";
connectAttr "CTRL_Shoulder_R_rotateZ.o" "FRN.phl[18]";
connectAttr "CTRL_Elbow_R_rotateX.o" "FRN.phl[19]";
connectAttr "CTRL_Elbow_R_rotateY.o" "FRN.phl[20]";
connectAttr "CTRL_Elbow_R_rotateZ.o" "FRN.phl[21]";
connectAttr "CTRL_Head_rotateX.o" "FRN.phl[22]";
connectAttr "CTRL_Head_rotateY.o" "FRN.phl[23]";
connectAttr "CTRL_Head_rotateZ.o" "FRN.phl[24]";
connectAttr "CTRL_Curl_L_rotateX.o" "FRN.phl[25]";
connectAttr "CTRL_Curl_L_rotateY.o" "FRN.phl[26]";
connectAttr "CTRL_Curl_L_rotateZ.o" "FRN.phl[27]";
connectAttr "CTRL_Curl_R_rotateX.o" "FRN.phl[28]";
connectAttr "CTRL_Curl_R_rotateY.o" "FRN.phl[29]";
connectAttr "CTRL_Curl_R_rotateZ.o" "FRN.phl[30]";
connectAttr "CTRL_Thigh_L_rotateX.o" "FRN.phl[31]";
connectAttr "CTRL_Thigh_L_rotateY.o" "FRN.phl[32]";
connectAttr "CTRL_Thigh_L_rotateZ.o" "FRN.phl[33]";
connectAttr "CTRL_Knee_L_rotateX.o" "FRN.phl[34]";
connectAttr "CTRL_Knee_L_rotateY.o" "FRN.phl[35]";
connectAttr "CTRL_Knee_L_rotateZ.o" "FRN.phl[36]";
connectAttr "CTRL_Foot_L_rotateX.o" "FRN.phl[37]";
connectAttr "CTRL_Foot_L_rotateY.o" "FRN.phl[38]";
connectAttr "CTRL_Foot_L_rotateZ.o" "FRN.phl[39]";
connectAttr "CTRL_Thigh_R_rotateX.o" "FRN.phl[40]";
connectAttr "CTRL_Thigh_R_rotateY.o" "FRN.phl[41]";
connectAttr "CTRL_Thigh_R_rotateZ.o" "FRN.phl[42]";
connectAttr "CTRL_Knee_R_rotateX.o" "FRN.phl[43]";
connectAttr "CTRL_Knee_R_rotateY.o" "FRN.phl[44]";
connectAttr "CTRL_Knee_R_rotateZ.o" "FRN.phl[45]";
connectAttr "CTRL_Foot_R_rotateX.o" "FRN.phl[46]";
connectAttr "CTRL_Foot_R_rotateY.o" "FRN.phl[47]";
connectAttr "CTRL_Foot_R_rotateZ.o" "FRN.phl[48]";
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

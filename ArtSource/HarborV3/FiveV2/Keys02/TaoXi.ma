//Maya ASCII 2025 scene
//Name: TaoXi.ma
//Last modified: Tue, Dec 29, 2026 07:18:19 PM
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
fileInfo "UUID" "36E35229-4383-D30E-D768-D4A4976BBFE3";
createNode transform -s -n "persp";
	rename -uid "82F72522-478F-6E54-F5DF-3DA09744041D";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "FD84722F-42EF-CD3B-C893-EDB207F6ADAC";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "37925ED4-482C-8571-31BF-F6802FE0E29D";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "BF9AE115-4E3B-04BF-B858-12AFEA09439F";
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
	rename -uid "94F1879E-4579-9454-814F-0185134E2BE5";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "8C1BBCFA-40B0-D4E1-8B4E-EC9DF2156888";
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
	rename -uid "636073D5-404D-81B4-018C-00A3DB9F16C6";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "A7E157FB-4238-72F3-F896-F5B9A54B3B0B";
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
	rename -uid "52D1ECB8-48F2-E086-C637-CCBFAACF6655";
	setAttr -s 3 ".lnk";
	setAttr -s 3 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "A6CCDB51-4243-333E-2D3D-50A01A740B60";
createNode displayLayer -n "defaultLayer";
	rename -uid "5BAE6A55-4816-216F-8AB9-43A0C3CD3A3F";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "F6B1B701-46D9-A138-6F1C-2694B25F2034";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "22981D2E-4FE0-C109-6521-9484AD99F206";
	setAttr ".g" yes;
createNode reference -n "FRN";
	rename -uid "82905D44-4B51-0669-2260-77B86D103DFC";
	setAttr -s 54 ".phl";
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
	setAttr ".ed" -type "dataReferenceEdits" 
		"FRN"
		"FRN" 0
		"FRN" 55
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
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateX" 
		"FRN.placeHolderList[19]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateY" 
		"FRN.placeHolderList[20]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R.rotateZ" 
		"FRN.placeHolderList[21]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateX" 
		"FRN.placeHolderList[22]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateY" 
		"FRN.placeHolderList[23]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R.rotateZ" 
		"FRN.placeHolderList[24]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R.rotateX" 
		"FRN.placeHolderList[25]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R.rotateY" 
		"FRN.placeHolderList[26]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Clavicle_R|F:CTRL_Clavicle_R|F:Space_Shoulder_R|F:CTRL_Shoulder_R|F:Space_Elbow_R|F:CTRL_Elbow_R|F:Space_Wrist_R|F:CTRL_Wrist_R.rotateZ" 
		"FRN.placeHolderList[27]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateX" 
		"FRN.placeHolderList[28]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateY" 
		"FRN.placeHolderList[29]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head.rotateZ" 
		"FRN.placeHolderList[30]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_L|F:CTRL_Curl_L.rotateX" 
		"FRN.placeHolderList[31]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_L|F:CTRL_Curl_L.rotateY" 
		"FRN.placeHolderList[32]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_L|F:CTRL_Curl_L.rotateZ" 
		"FRN.placeHolderList[33]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_R|F:CTRL_Curl_R.rotateX" 
		"FRN.placeHolderList[34]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_R|F:CTRL_Curl_R.rotateY" 
		"FRN.placeHolderList[35]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Spine|F:CTRL_Spine|F:Space_Chest|F:CTRL_Chest|F:Space_Neck|F:CTRL_Neck|F:Space_Head|F:CTRL_Head|F:Space_Curl_R|F:CTRL_Curl_R.rotateZ" 
		"FRN.placeHolderList[36]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateX" 
		"FRN.placeHolderList[37]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateY" 
		"FRN.placeHolderList[38]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L.rotateZ" 
		"FRN.placeHolderList[39]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateX" 
		"FRN.placeHolderList[40]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateY" 
		"FRN.placeHolderList[41]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L.rotateZ" 
		"FRN.placeHolderList[42]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateX" 
		"FRN.placeHolderList[43]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateY" 
		"FRN.placeHolderList[44]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_L|F:CTRL_Thigh_L|F:Space_Knee_L|F:CTRL_Knee_L|F:Space_Foot_L|F:CTRL_Foot_L.rotateZ" 
		"FRN.placeHolderList[45]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateX" 
		"FRN.placeHolderList[46]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateY" 
		"FRN.placeHolderList[47]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R.rotateZ" 
		"FRN.placeHolderList[48]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateX" 
		"FRN.placeHolderList[49]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateY" 
		"FRN.placeHolderList[50]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R.rotateZ" 
		"FRN.placeHolderList[51]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateX" 
		"FRN.placeHolderList[52]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateY" 
		"FRN.placeHolderList[53]" ""
		5 4 "FRN" "|F:Controls|F:Space_Root|F:CTRL_Root|F:Space_Hip|F:CTRL_Hip|F:Space_Thigh_R|F:CTRL_Thigh_R|F:Space_Knee_R|F:CTRL_Knee_R|F:Space_Foot_R|F:CTRL_Foot_R.rotateZ" 
		"FRN.placeHolderList[54]" "";
lockNode -l 1 ;
createNode animCurveTA -n "CTRL_Hip_rotateX";
	rename -uid "491C3B30-4DAC-A4B0-DD6A-37989175CB3D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 26 0;
createNode animCurveTA -n "CTRL_Hip_rotateY";
	rename -uid "B592CC1B-4CE5-1900-5F20-76A2C15BD504";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -23 2 -18.842 3 -16.0205 4 -13.199 5 -10.3775
		 6 -9.26375 7 -8.15 8 -9.11525 9 -10.0805 10 -11.18364 11 -12.28679 12 -13.38993 13 -14.493070000000001
		 14 -15.596210000000001 15 -16.69936 16 -17.8025 17 -18.38 18 -18.9575 19 -19.535
		 20 -20.1125 21 -20.69 22 -21.267500000000002 23 -21.845 24 -22.4225 25 -23 26 -23;
createNode animCurveTA -n "CTRL_Hip_rotateZ";
	rename -uid "6D3605E5-44CE-A18A-0BF1-32A478BF6D5F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 26 0;
createNode animCurveTA -n "CTRL_Spine_rotateX";
	rename -uid "A39F7DCC-4C70-2F3F-B603-E7BE64A13DF0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 8 2 9.4 3 10.35 4 11.300000000000002 5 12.25
		 6 12.625 7 13 8 12.675 9 12.35 10 11.97857 11 11.60714 12 11.23571 13 10.86429 14 10.49286
		 15 10.121430000000002 16 9.75 17 9.55556 18 9.36111 19 9.16667 20 8.97222 21 8.77778
		 22 8.58333 23 8.38889 24 8.19444 25 8 26 8;
createNode animCurveTA -n "CTRL_Spine_rotateY";
	rename -uid "BBF0F744-4CFB-74DD-516C-508C4DB94BBD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -4 2 1.082 3 4.5305 4 7.979000000000001
		 5 11.4275 6 12.788750000000002 7 14.15 8 12.97025 9 11.7905 10 10.44221 11 9.09393
		 12 7.7456400000000007 13 6.39736 14 5.04907 15 3.70079 16 2.3525 17 1.64667 18 0.94083
		 19 0.235 20 -0.47083000000000008 21 -1.1766700000000003 22 -1.8825000000000003 23 -2.58833
		 24 -3.29417 25 -4 26 -4;
createNode animCurveTA -n "CTRL_Spine_rotateZ";
	rename -uid "3B47A6E7-482E-9F6B-703B-F8ACC04D7D78";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 26 0;
createNode animCurveTA -n "CTRL_Head_rotateX";
	rename -uid "76986411-4AB3-72A6-FAE6-6F9DD327A462";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -8.96357 2 -9.92349 3 -10.63103 4 -11.40367
		 5 -12.25971 6 -12.62504 7 -13.00796 8 -12.67504 9 -12.35549 10 -12.005460000000001
		 11 -11.67037 12 -11.34897 13 -11.0401 14 -10.74263 15 -10.45551 16 -10.17768 17 -10.03561
		 18 -9.89567 19 -9.75771 20 -9.62159 21 -9.48717 22 -9.3543 23 -9.22285 24 -9.09265
		 25 -8.96357 26 -8.96357;
createNode animCurveTA -n "CTRL_Head_rotateY";
	rename -uid "F3605649-4245-523F-3822-638B363B27D8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 26.71625 2 18.60606 3 13.13004 4 7.6808200000000006
		 5 2.26324 6 0.13466 7 -1.98769 8 -0.14869 9 1.69503 10 3.80757 11 5.92555 12 8.04862
		 13 10.17647 14 12.30879 15 14.445299999999998 16 16.58574 17 17.70775 18 18.83074
		 19 19.95466 20 21.0795 21 22.20522 22 23.33178 23 24.45916 24 25.58732 25 26.71625
		 26 26.71625;
createNode animCurveTA -n "CTRL_Head_rotateZ";
	rename -uid "A850E3A3-4F83-E87D-E967-A68624D6FA73";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -4.05618 2 -3.19491 3 -2.44159 4 -1.5442300000000002
		 5 -0.49166 6 -0.03016 7 0.45908 8 0.03344 9 -0.37124 10 -0.80905 11 -1.22156 12 -1.6097
		 13 -1.9742900000000003 14 -2.31607 15 -2.63567 16 -2.9336 17 -3.08108 18 -3.2228
		 19 -3.3588 20 -3.48911 21 -3.6137700000000006 22 -3.7327999999999997 23 -3.84621
		 24 -3.9539999999999997 25 -4.05618 26 -4.05618;
createNode animCurveTL -n "CTRL_Hip_translateX";
	rename -uid "CB5EFB14-48DE-940A-1E19-B0BFDD67B052";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 26 0;
createNode animCurveTL -n "CTRL_Hip_translateY";
	rename -uid "1606461F-4659-21A2-1570-F28876BC7D25";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -14.93333 2 -16.24 3 -17.12667 4 -18.01333
		 5 -18.9 6 -19.25 7 -19.6 8 -19.29667 9 -18.99333 10 -18.64667 11 -18.3 12 -17.95333
		 13 -17.60667 14 -17.26 15 -16.91333 16 -16.56667 17 -16.38519 18 -16.2037 19 -16.02222
		 20 -15.84074 21 -15.65926 22 -15.47778 23 -15.2963 24 -15.11481 25 -14.93333 26 -14.93333;
createNode animCurveTL -n "CTRL_Hip_translateZ";
	rename -uid "D7EC4676-421F-6571-B809-08947563124F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 -3.36 3 -5.64 4 -7.92 5 -10.2 6 -11.1
		 7 -12 8 -11.22 9 -10.44 10 -9.54857 11 -8.65714 12 -7.76571 13 -6.87429 14 -5.98286
		 15 -5.09143 16 -4.2 17 -3.73333 18 -3.26667 19 -2.8 20 -2.33333 21 -1.86667 22 -1.4
		 23 -0.93333 24 -0.46667 25 0 26 0;
createNode animCurveTA -n "CTRL_Thigh_L_rotateX";
	rename -uid "08D28D5D-463D-950F-20AB-6BB97BC9AFC2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -40.41201 2 -47.76643 3 -43.09898 4 -46.86198
		 5 -50.448080000000004 6 -51.81287 7 -53.14803 8 -51.99261 9 -50.81489 10 -49.44208
		 11 -48.041200000000011 12 -46.61281 13 -46.86939 14 -47.11192 15 -47.33999 16 -47.55318
		 17 -46.76419 18 -45.94619 19 -45.09775 20 -44.21711 21 -43.30201 22 -42.59211 23 -41.87376
		 24 -41.14705 25 -40.41201 26 -40.41201;
createNode animCurveTA -n "CTRL_Thigh_L_rotateY";
	rename -uid "581CA810-43C8-BE2C-ABE4-89BED550D4CD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 28.44922 2 26.17937 3 22.20026 4 19.98894
		 5 17.76168 6 16.87768 7 15.990700000000002 8 16.75959 9 17.52623 10 18.39978 11 19.27068
		 12 20.13906 13 21.35096 14 22.56202 15 23.77213 16 24.98119 17 25.307980000000004
		 18 25.629620000000003 19 25.94607 20 26.25723 21 26.56295 22 27.03612 23 27.50821
		 24 27.97924 25 28.44922 26 28.44922;
createNode animCurveTA -n "CTRL_Thigh_L_rotateZ";
	rename -uid "9CA7DCB1-45B7-1F9B-B80D-B69FE027F297";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 17.27537 2 18.68199 3 17.31068 4 17.06845
		 5 16.85606 6 16.78054 7 16.70969 8 16.77082 9 16.83546 10 16.91366 11 16.99648 12 17.08391
		 13 17.35511 14 17.63816 15 17.93367 16 18.24227 17 18.01774 18 17.77837 19 17.522770000000005
		 20 17.24941 21 16.95647 22 17.03411 23 17.11313 24 17.19355 25 17.27537 26 17.27537;
createNode animCurveTA -n "CTRL_Knee_L_rotateX";
	rename -uid "196393B2-4843-BD05-C5AA-478CE74A0C01";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 56.11181 2 69.02154 3 63.763099999999994
		 4 64.23476 5 64.35646 6 64.30868 7 64.20693 8 64.29823 9 64.34901 10 64.35726 11 64.31227
		 12 64.2139 13 65.01016 14 65.79705 15 66.57487 16 67.34389 17 65.23141 18 63.072690000000009
		 19 60.862510000000007 20 58.594720000000009 21 56.26202 22 56.24684 23 56.21677 24 56.171770000000009
		 25 56.11181 26 56.11181;
createNode animCurveTA -n "CTRL_Knee_L_rotateY";
	rename -uid "7049725F-4A48-63F1-215D-4C96CAEA91E7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 11.30926 2 14.883349999999998 3 13.14476
		 4 13.607600000000001 5 14.02193 6 14.17046 7 14.30963 8 14.18957 9 14.06242 10 13.90892
		 11 13.7472 12 13.57774 13 13.81087 14 14.04011 15 14.26534 16 14.486430000000002
		 17 13.96129 18 13.40912 19 12.83029 20 12.22512 21 11.5939 22 11.52672 23 11.45684
		 24 11.38433 25 11.30926 26 11.30926;
createNode animCurveTA -n "CTRL_Knee_L_rotateZ";
	rename -uid "AC8C53CD-4011-36CA-BCF2-FB9E3DF91540";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -15.681160000000002 2 -16.37272 3 -15.8519
		 4 -16.28934 5 -16.76702 6 -16.96638 7 -17.17151 8 -16.9934 9 -16.8196 10 -16.62648
		 11 -16.4394 12 -16.25847 13 -16.30625 14 -16.34827 15 -16.38456 16 -16.41516 17 -16.42359
		 18 -16.39331 19 -16.32188 20 -16.20649 21 -16.04399 22 -15.95227 23 -15.86121 24 -15.770830000000002
		 25 -15.681160000000002 26 -15.681160000000002;
createNode animCurveTA -n "CTRL_Foot_L_rotateX";
	rename -uid "0BF1FACA-492B-7BE2-8586-1C9A275CDE05";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -9.27623 2 -15.44927 3 -16.144650000000002
		 4 -13.79559 5 -11.26146 6 -10.21303 7 -9.13856 8 -10.071250000000001 9 -10.984470000000002
		 10 -12.00364 11 -12.99591 12 -13.96053 13 -14.10485 14 -14.24053 15 -14.367580000000002
		 16 -14.485999999999999 17 -13.09766 18 -11.692 19 -10.26616 20 -8.81693 21 -7.34055
		 22 -7.8362000000000007 23 -8.3241 24 -8.80414 25 -9.27623 26 -9.27623;
createNode animCurveTA -n "CTRL_Foot_L_rotateY";
	rename -uid "020E6392-4178-D8F8-7BF9-3CA335A09F02";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 5.99997 2 5.35248 3 5.1367000000000012
		 4 5.66797 5 6.20947 6 6.42455 7 6.63977 8 6.45325 9 6.26679 10 6.0541 11 5.84224
		 12 5.6316200000000007 13 5.60935 14 5.585160000000001 15 5.55895 16 5.53059 17 5.7243
		 18 5.90771 19 6.08137 20 6.24585 21 6.40175 22 6.30096 23 6.20035 24 6.1 25 5.99997
		 26 5.99997;
createNode animCurveTA -n "CTRL_Foot_L_rotateZ";
	rename -uid "EA52FEC4-4E67-3931-E926-FD94CD2ACE44";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 2.763 2 3.4595400000000005 3 2.92806 4 3.40346
		 5 3.87719 6 4.0637 7 4.24981 8 4.08854 9 3.92696 10 3.742 11 3.55679 12 3.3713400000000004
		 13 3.4049300000000002 14 3.4338000000000006 15 3.45792 16 3.47727 17 3.44082 18 3.39546
		 19 3.3406 20 3.27557 21 3.1996000000000007 22 3.09086 23 2.98184 24 2.87255 25 2.763
		 26 2.763;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateX";
	rename -uid "054FB1C4-4022-7DE1-ADAA-E9B203EF7A9A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -4.56567 2 7.4486 3 23.445690000000003
		 4 72.70343 5 148.79978 6 119.30557 7 96.42494 8 67.67643 9 47.00175 10 52.36664 11 53.83777
		 12 50.20978 13 41.26419 14 29.290980000000005 15 18.30602 16 11.98548 17 9.33705
		 18 7.00342 19 4.91536 20 3.02234 21 1.2867 22 -0.32016 23 -1.8202900000000002 24 -3.23093
		 25 -4.56567 26 -4.56567;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateY";
	rename -uid "71BA1215-40EC-272A-57FA-288353D1BC78";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -38.31263 2 -57.54622 3 -70.5874 4 -80.51302
		 5 -75.463110000000015 6 -67.15975 7 -56.63058 8 -50.94402 9 -44.58194 10 -52.64027
		 11 -59.67101 12 -65.10919 13 -68.37959 14 -69.11311 15 -67.52673 16 -62.420770000000005
		 17 -59.715969999999992 18 -57.003510000000006 19 -54.29111000000001 20 -51.58498
		 21 -48.89037 22 -46.21186 23 -43.55357 24 -40.91931 25 -38.31263 26 -38.31263;
createNode animCurveTA -n "CTRL_Shoulder_L_rotateZ";
	rename -uid "E3081455-41A2-85C9-1F37-57897F7E84F2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -36.69007 2 -40.97566 3 -51.55806 4 -95.037340000000015
		 5 -164.63877 6 -145.04972000000004 7 -133.93313 8 -117.08673000000002 9 -105.74341
		 10 -103.57687 11 -98.3379 12 -89.12586 13 -75.81075 14 -60.683600000000006 15 -47.74424
		 16 -43.543760000000006 17 -41.99194 18 -40.74791 19 -39.74377 20 -38.930080000000004
		 21 -38.27003 22 -37.73561 23 -37.30507 24 -36.96119 25 -36.69007 26 -36.69007;
createNode animCurveTA -n "CTRL_Elbow_L_rotateX";
	rename -uid "E0863F26-438F-62E9-807C-719954962821";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -46.76476 2 -42.86737 3 -36.86976 4 -29.44588
		 5 -21.46384 6 -34.16907 7 -52.82622 8 -94.9825 9 -203.38287 10 -109.7605 11 -75.96575
		 12 -59.72029 13 -49.50981 14 -42.76139 15 -38.48271 16 -40.89147 17 -42.02829 18 -43.06668
		 19 -43.99654000000001 20 -44.80785 21 -45.49089 22 -46.03637 23 -46.435610000000004
		 24 -46.68071 25 -46.76476 26 -46.76476;
createNode animCurveTA -n "CTRL_Elbow_L_rotateY";
	rename -uid "DC596085-4545-FB83-38E7-52A589D6AF7D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -58.020779999999995 2 -54.77225 3 -50.76669
		 4 -45.029260000000008 5 -37.28656 6 -50.41702 7 -66.65192 8 -81.32861 9 -82.19821
		 10 -80.33503 11 -72.22357 12 -64.92185 13 -59.10037 14 -54.776300000000006 15 -51.87824
		 16 -53.4807 17 -54.22355 18 -54.90323 19 -55.5217 20 -56.08071 21 -56.58172 22 -57.0258
		 23 -57.413640000000008 24 -57.74542 25 -58.020779999999995 26 -58.020779999999995;
createNode animCurveTA -n "CTRL_Elbow_L_rotateZ";
	rename -uid "337B0A87-4844-9889-DD81-19AD923E976A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 75.68818 2 74.063910000000021 3 69.87532
		 4 64.35495 5 58.1244 6 65.98501 7 74.05856 8 103.66152 9 200.68832 10 118.70276 11 93.87479
		 12 84.02535 13 78.06055 14 73.90947 15 71.03871 16 72.73462 17 73.50889 18 74.19309
		 19 74.77774 20 75.25342000000002 21 75.610850000000013 22 75.8411 23 75.93576 24 75.88708
		 25 75.68818 26 75.68818;
createNode animCurveTA -n "CTRL_Wrist_L_rotateX";
	rename -uid "02758909-4E13-777F-9592-8FA4CA53935D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 6.16 3 10.34 4 14.52 5 18.7 6 20.350000000000005
		 7 22 8 20.57 9 19.14 10 17.50571 11 15.871430000000002 12 14.23714 13 12.60286 14 10.968570000000001
		 15 9.33429 16 7.6999999999999993 17 6.84444 18 5.98889 19 5.13333 20 4.27778 21 3.42222
		 22 2.56667 23 1.71111 24 0.85556 25 0 26 0;
createNode animCurveTA -n "CTRL_Wrist_L_rotateY";
	rename -uid "A8E3B201-4649-2D3A-2A20-568B13DE1A57";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 26 0;
createNode animCurveTA -n "CTRL_Wrist_L_rotateZ";
	rename -uid "51C78E4A-4FA2-99E8-FFEF-D49138C01446";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 7.28 3 12.220000000000002 4 17.16
		 5 22.1 6 24.05 7 26 8 24.31 9 22.62 10 20.68857 11 18.75714 12 16.82571 13 14.89429
		 14 12.962860000000001 15 11.03143 16 9.1 17 8.08889 18 7.07778 19 6.06667 20 5.05556
		 21 4.04444 22 3.0333300000000003 23 2.02222 24 1.01111 25 0 26 0;
createNode animCurveTA -n "CTRL_Curl_L_rotateX";
	rename -uid "520E889D-4F62-3984-312B-62851C7BEF0F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 2.24 3 3.76 4 5.28 5 6.8 6 7.4000000000000012
		 7 8 8 7.48 9 6.9600000000000009 10 6.36571 11 5.77143 12 5.17714 13 4.58286 14 3.9885699999999997
		 15 3.39429 16 2.8 17 2.48889 18 2.17778 19 1.86667 20 1.55556 21 1.2444400000000002
		 22 0.93332999999999988 23 0.62222000000000011 24 0.31111000000000005 25 0 26 0;
createNode animCurveTA -n "CTRL_Curl_L_rotateY";
	rename -uid "A9436ED3-40C6-2406-08C1-AD8A99DF289D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 1.386 3 2.3265 4 3.267 5 4.2075 6 4.57875
		 7 4.95 8 4.62825 9 4.3065 10 3.93879 11 3.5710700000000006 12 3.20336 13 2.83564
		 14 2.4679300000000004 15 2.10021 16 1.7325 17 1.54 18 1.3475 19 1.155 20 0.96249999999999991
		 21 0.77 22 0.5775 23 0.385 24 0.1925 25 0 26 0;
createNode animCurveTA -n "CTRL_Curl_L_rotateZ";
	rename -uid "F57C7D26-4825-DB4B-7D66-A2BB10D1B44D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 0 3 0 4 0 5 0 6 1.25 7 2.5 8 3.7499999999999996
		 9 5 10 4.16667 11 3.33333 12 2.5 13 1.66667 14 0.83333 15 0 16 0 17 0 18 0 19 0 20 0
		 21 0 22 0 23 0 24 0 25 0 26 0;
createNode animCurveTA -n "CTRL_Thigh_R_rotateX";
	rename -uid "DEC5160F-4A29-5B67-42F6-BC8DEDA19D38";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -14.17952 2 -18.11487 3 -20.59861 4 -22.97277
		 5 -25.2611 6 -26.14462 7 -27.01822 8 -26.26166 9 -25.49772 10 -24.61497 11 -23.72107
		 12 -22.815040000000003 13 -21.89577 14 -20.96195 15 -20.01211 16 -19.04456 17 -18.53033
		 18 -18.01041 19 -17.48446 20 -16.95211 21 -16.41298 22 -15.86663 23 -15.312620000000003
		 24 -14.75043 25 -14.17952 26 -14.17952;
createNode animCurveTA -n "CTRL_Thigh_R_rotateY";
	rename -uid "ED4E8230-40D0-2646-C983-65B9F321B281";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 21.02407 2 16.22611 3 12.9825 4 9.74548
		 5 6.5127800000000011 6 5.23746 7 3.9624000000000006 8 5.06744 9 6.17266 10 7.43609
		 11 8.69995 12 9.96437 13 11.22946 14 12.495370000000001 15 13.76222 16 15.03016 17 15.69443
		 18 16.35907 19 17.0241 20 17.68955 21 18.35544 22 19.02181 23 19.68869 24 20.35609
		 25 21.02407 26 21.02407;
createNode animCurveTA -n "CTRL_Thigh_R_rotateZ";
	rename -uid "717C4AD6-4F73-6B5D-2984-D58B59538EDE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -17.3841 2 -17.58731 3 -17.70164 4 -17.81592
		 5 -17.94171 6 -17.99657 7 -18.05511 8 -18.00415 9 -17.95601 10 -17.90404 11 -17.85486
		 12 -17.80794 13 -17.76271 14 -17.71851 15 -17.67465 16 -17.63032 17 -17.60663 18 -17.58242
		 19 -17.55755 20 -17.53185 21 -17.50513 22 -17.47721 23 -17.44789 24 -17.41694 25 -17.3841
		 26 -17.3841;
createNode animCurveTA -n "CTRL_Knee_R_rotateX";
	rename -uid "93B800B8-44B5-0124-8BEF-FD8B3D93ADFB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 48.8347 2 55.03406 3 58.85008 4 62.404130000000009
		 5 65.72804 6 66.98209 7 68.20511 8 67.14693 9 66.06555 10 64.80035 11 63.502690000000008
		 12 62.1712 13 60.804330000000007 14 59.400360000000006 15 57.9573 16 56.47291 17 55.67851
		 18 54.87168 19 54.05199 20 53.21897 21 52.372110000000006 22 51.510870000000004 23 50.63466
		 24 49.74284 25 48.8347 26 48.8347;
createNode animCurveTA -n "CTRL_Knee_R_rotateY";
	rename -uid "2347E5A6-449D-9EB1-9C4C-BA8BE1E79FC5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -8.58906 2 -9.93793 3 -10.76468 4 -11.52945
		 5 -12.23905 6 -12.50527 7 -12.76413 8 -12.5402 9 -12.31078 10 -12.04158 11 -11.7646
		 12 -11.47951 13 -11.18592 14 -10.883460000000001 15 -10.571710000000001 16 -10.25021
		 17 -10.07787 18 -9.90265 19 -9.72449 20 -9.54331 21 -9.35902 22 -9.17154 23 -8.98079
		 24 -8.78666 25 -8.58906 26 -8.58906;
createNode animCurveTA -n "CTRL_Knee_R_rotateZ";
	rename -uid "F4E797D2-4E85-1192-5699-DDAFB98AE576";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 13.63162 2 13.99881 3 14.12584 4 14.18156
		 5 14.183 6 14.17162 7 14.15454 8 14.16965 9 14.18056 10 14.1873 11 14.18727 12 14.17967
		 13 14.16367 14 14.138300000000001 15 14.10254 16 14.05519 17 14.02536 18 13.99179
		 19 13.95426 20 13.91254 21 13.86638 22 13.81551 23 13.75964 24 13.69845 25 13.63162
		 26 13.63162;
createNode animCurveTA -n "CTRL_Foot_R_rotateX";
	rename -uid "E1497779-4FA9-1BE0-29DB-E99AC015AB67";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -43.37454 2 -44.45759 3 -44.96299 4 -45.30121
		 5 -45.48186 6 -45.51119 7 -45.51717 8 -45.51333 9 -45.49198 10 -45.44593 11 -45.37651
		 12 -45.28338 13 -45.16613 14 -45.02424 15 -44.85712 16 -44.66404 17 -44.55234 18 -44.43315
		 19 -44.30633 20 -44.171700000000008 21 -44.0291 22 -43.878310000000006 23 -43.71911
		 24 -43.55128 25 -43.37454 26 -43.37454;
createNode animCurveTA -n "CTRL_Foot_R_rotateY";
	rename -uid "1EFDF8D0-4058-107D-499B-2C905DC99A5F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -17.07354 2 -16.58125 3 -16.39101 4 -16.29826
		 5 -16.29127 6 -16.31006 7 -16.3403 8 -16.313440000000003 9 -16.29514 10 -16.28509
		 11 -16.287100000000002 12 -16.30171 13 -16.32952 14 -16.37116 15 -16.42737 16 -16.49894
		 17 -16.54283 18 -16.59133 19 -16.64457 20 -16.70271 21 -16.76594 22 -16.83443 23 -16.90839
		 24 -16.98801 25 -17.07354 26 -17.07354;
createNode animCurveTA -n "CTRL_Foot_R_rotateZ";
	rename -uid "7B6FFBDB-4550-17FD-0C77-4D9DC29DA6A8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 17.54472 2 17.02322 3 16.67848 4 16.33915
		 5 16.0031 6 15.87084 7 15.738569999999998 8 15.853210000000002 9 15.96783 10 16.09891
		 11 16.23025 12 16.36198 13 16.49424 14 16.62716 15 16.76086 16 16.89546 17 16.96632
		 18 17.03747 19 17.10893 20 17.1807 21 17.2528 22 17.32524 23 17.39804 24 17.47119
		 25 17.54472 26 17.54472;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateX";
	rename -uid "3FC30461-4693-06FB-B573-B98924F2E94D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 62.32113 2 49.88605 3 41.67623 4 33.21067
		 5 24.49664 6 39.23442 7 68.09952 8 221.79958 9 260.1108 10 217.92685 11 102.80130000000001
		 12 66.89256 13 54.23805 14 47.39316 15 43.67004 16 46.88092 17 48.55172 18 50.21957
		 19 51.88866 20 53.56418 21 55.25259 22 56.96176 23 58.701330000000006 24 60.483019999999996
		 25 62.32113 26 62.32113;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateY";
	rename -uid "92C23847-4A7B-8AFC-52FA-FCA1F2D62151";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 66.49875 2 58.1433 3 52.79805 4 47.86932
		 5 43.49657 6 58.598430000000008 7 77.47203 8 78.8593 9 59.11011 10 78.0303 11 81.58867
		 12 72.21698 13 64.2443 14 58.19568000000001 15 54.05135 16 56.13432 17 57.24533 18 58.36899
		 19 59.504210000000008 20 60.649890000000006 21 61.805 22 62.968489999999996 23 64.13933
		 24 65.31646 25 66.49875 26 66.49875;
createNode animCurveTA -n "CTRL_Shoulder_R_rotateZ";
	rename -uid "BA513D21-432B-07E8-3A1F-1A988612980F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 81.31408 2 79.11712 3 78.9672 4 79.30428
		 5 79.9129 6 84.0443 7 95.97156 8 225.94635000000002 9 240.70977 10 221.02456 11 120.46372
		 12 92.91843 13 85.45193 14 81.53334 15 78.94695 16 78.98385 17 79.04447 18 79.13895
		 19 79.27237 20 79.4507 21 79.68097 22 79.9715 23 80.33221 24 80.77497 25 81.31408
		 26 81.31408;
createNode animCurveTA -n "CTRL_Elbow_R_rotateX";
	rename -uid "1E019950-46B4-89D2-6C70-2F801BD5A1CB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -50.75168 2 -68.73643 3 -82.664030000000011
		 4 -99.60271 5 -133.4138 6 -51.05589 7 -22.31379 8 -4.63964 9 -0.02384 10 -5.25134
		 11 -19.22022 12 -34.45441 13 -50.46763 14 -66.21039 15 -79.13879 16 -73.66362 17 -70.90128
		 18 -68.20112 19 -65.55827 20 -62.969110000000008 21 -60.430890000000005 22 -57.9415
		 23 -55.49932 24 -53.10305 25 -50.75168 26 -50.75168;
createNode animCurveTA -n "CTRL_Elbow_R_rotateY";
	rename -uid "492BEEA5-426D-815F-72C2-BEAC04D016ED";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 55.65805 2 65.21526 3 72.02622 4 79.05605
		 5 85.90089 6 71.41709 7 45.64813 8 16.32347 9 0.36481000000000008 10 17.43137 11 38.92651
		 12 53.15023 13 62.42975 14 67.86457 15 70.36292 16 67.69249 17 66.31149 18 64.94239
		 19 63.58509 20 62.23929 21 60.90447 22 59.57992 23 58.26474 24 56.95787 25 55.65805
		 26 55.65805;
createNode animCurveTA -n "CTRL_Elbow_R_rotateZ";
	rename -uid "56B50A5F-4B39-7D7C-1D2B-299648138DAF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 -83.63898 2 -93.72152 3 -100.84277 4 -110.30146
		 5 -136.48089 6 -67.19447 7 -49.9315 8 -30.624470000000002 9 -2.78179 10 -32.40771
		 11 -50.77846 12 -63.351050000000008 13 -75.61524 14 -88.13584 15 -99.03505 16 -96.249640000000014
		 17 -94.83776 18 -93.44372 19 -92.05931 20 -90.67773 21 -89.29329 22 -87.90114 23 -86.49708
		 24 -85.077450000000013 25 -83.63898 26 -83.63898;
createNode animCurveTA -n "CTRL_Wrist_R_rotateX";
	rename -uid "2B76258F-4B34-7A7A-C68B-7AB712BF1F97";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 -8.96 3 -15.04 4 -21.12 5 -27.2 6 -29.600000000000005
		 7 -32 8 -29.92 9 -27.840000000000003 10 -25.46286 11 -23.08571 12 -20.70857 13 -18.33143
		 14 -15.95429 15 -13.57714 16 -11.2 17 -9.95556 18 -8.71111 19 -7.4666700000000006
		 20 -6.22222 21 -4.97778 22 -3.7333300000000005 23 -2.48889 24 -1.2444400000000002
		 25 0 26 0;
createNode animCurveTA -n "CTRL_Wrist_R_rotateY";
	rename -uid "502A9A5D-43B3-C5AB-7BA3-3782701CCD3A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 2 ".ktv[0:1]"  1 0 26 0;
createNode animCurveTA -n "CTRL_Wrist_R_rotateZ";
	rename -uid "50D881BF-4275-699E-DC6B-A4B0AE483942";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 -7.28 3 -12.220000000000002 4 -17.16
		 5 -22.1 6 -24.05 7 -26 8 -24.31 9 -22.62 10 -20.68857 11 -18.75714 12 -16.82571 13 -14.89429
		 14 -12.962860000000001 15 -11.03143 16 -9.1 17 -8.08889 18 -7.07778 19 -6.06667 20 -5.05556
		 21 -4.04444 22 -3.0333300000000003 23 -2.02222 24 -1.01111 25 0 26 0;
createNode animCurveTA -n "CTRL_Curl_R_rotateX";
	rename -uid "E521A68B-4CB3-8EB8-3FC5-11A14933F4F9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 2.24 3 3.76 4 5.28 5 6.8 6 7.4000000000000012
		 7 8 8 7.48 9 6.9600000000000009 10 6.36571 11 5.77143 12 5.17714 13 4.58286 14 3.9885699999999997
		 15 3.39429 16 2.8 17 2.48889 18 2.17778 19 1.86667 20 1.55556 21 1.2444400000000002
		 22 0.93332999999999988 23 0.62222000000000011 24 0.31111000000000005 25 0 26 0;
createNode animCurveTA -n "CTRL_Curl_R_rotateY";
	rename -uid "CB886FC7-4DAA-1BAE-4DC1-3F98D313BAAC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 1.386 3 2.3265 4 3.267 5 4.2075 6 4.57875
		 7 4.95 8 4.62825 9 4.3065 10 3.93879 11 3.5710700000000006 12 3.20336 13 2.83564
		 14 2.4679300000000004 15 2.10021 16 1.7325 17 1.54 18 1.3475 19 1.155 20 0.96249999999999991
		 21 0.77 22 0.5775 23 0.385 24 0.1925 25 0 26 0;
createNode animCurveTA -n "CTRL_Curl_R_rotateZ";
	rename -uid "1EA43C4B-48BE-F38B-C753-78ABC143366A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 26 ".ktv[0:25]"  1 0 2 0 3 0 4 0 5 0 6 -1.25 7 -2.5 8 -3.7499999999999996
		 9 -5 10 -4.16667 11 -3.33333 12 -2.5 13 -1.66667 14 -0.83333 15 0 16 0 17 0 18 0
		 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "85A1DBD6-4F24-102A-61F0-B5B8F01AC2C3";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "775F536A-416B-077A-9902-A980D4AFEA8D";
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
connectAttr "CTRL_Wrist_L_rotateX.o" "FRN.phl[16]";
connectAttr "CTRL_Wrist_L_rotateY.o" "FRN.phl[17]";
connectAttr "CTRL_Wrist_L_rotateZ.o" "FRN.phl[18]";
connectAttr "CTRL_Shoulder_R_rotateX.o" "FRN.phl[19]";
connectAttr "CTRL_Shoulder_R_rotateY.o" "FRN.phl[20]";
connectAttr "CTRL_Shoulder_R_rotateZ.o" "FRN.phl[21]";
connectAttr "CTRL_Elbow_R_rotateX.o" "FRN.phl[22]";
connectAttr "CTRL_Elbow_R_rotateY.o" "FRN.phl[23]";
connectAttr "CTRL_Elbow_R_rotateZ.o" "FRN.phl[24]";
connectAttr "CTRL_Wrist_R_rotateX.o" "FRN.phl[25]";
connectAttr "CTRL_Wrist_R_rotateY.o" "FRN.phl[26]";
connectAttr "CTRL_Wrist_R_rotateZ.o" "FRN.phl[27]";
connectAttr "CTRL_Head_rotateX.o" "FRN.phl[28]";
connectAttr "CTRL_Head_rotateY.o" "FRN.phl[29]";
connectAttr "CTRL_Head_rotateZ.o" "FRN.phl[30]";
connectAttr "CTRL_Curl_L_rotateX.o" "FRN.phl[31]";
connectAttr "CTRL_Curl_L_rotateY.o" "FRN.phl[32]";
connectAttr "CTRL_Curl_L_rotateZ.o" "FRN.phl[33]";
connectAttr "CTRL_Curl_R_rotateX.o" "FRN.phl[34]";
connectAttr "CTRL_Curl_R_rotateY.o" "FRN.phl[35]";
connectAttr "CTRL_Curl_R_rotateZ.o" "FRN.phl[36]";
connectAttr "CTRL_Thigh_L_rotateX.o" "FRN.phl[37]";
connectAttr "CTRL_Thigh_L_rotateY.o" "FRN.phl[38]";
connectAttr "CTRL_Thigh_L_rotateZ.o" "FRN.phl[39]";
connectAttr "CTRL_Knee_L_rotateX.o" "FRN.phl[40]";
connectAttr "CTRL_Knee_L_rotateY.o" "FRN.phl[41]";
connectAttr "CTRL_Knee_L_rotateZ.o" "FRN.phl[42]";
connectAttr "CTRL_Foot_L_rotateX.o" "FRN.phl[43]";
connectAttr "CTRL_Foot_L_rotateY.o" "FRN.phl[44]";
connectAttr "CTRL_Foot_L_rotateZ.o" "FRN.phl[45]";
connectAttr "CTRL_Thigh_R_rotateX.o" "FRN.phl[46]";
connectAttr "CTRL_Thigh_R_rotateY.o" "FRN.phl[47]";
connectAttr "CTRL_Thigh_R_rotateZ.o" "FRN.phl[48]";
connectAttr "CTRL_Knee_R_rotateX.o" "FRN.phl[49]";
connectAttr "CTRL_Knee_R_rotateY.o" "FRN.phl[50]";
connectAttr "CTRL_Knee_R_rotateZ.o" "FRN.phl[51]";
connectAttr "CTRL_Foot_R_rotateX.o" "FRN.phl[52]";
connectAttr "CTRL_Foot_R_rotateY.o" "FRN.phl[53]";
connectAttr "CTRL_Foot_R_rotateZ.o" "FRN.phl[54]";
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

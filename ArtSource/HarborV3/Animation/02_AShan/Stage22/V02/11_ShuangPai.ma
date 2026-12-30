//Maya ASCII 2025 scene
//Name: 11_ShuangPai.ma
//Last modified: Tue, Dec 29, 2026 05:48:57 PM
//Codeset: 936
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "090CBC6A-416C-3978-BD85-0D8F45B4ABA7";
createNode transform -s -n "persp";
	rename -uid "615B25CF-45EE-215B-91C2-EAA679E047B9";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "C184C007-4838-412B-D497-2E92726CE0D0";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "03AA9735-483B-9FF2-721E-609DFAB9C0E5";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "3DE4AE83-466C-82D3-C91C-AB8D798BB754";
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
	rename -uid "45474F63-4373-9C7A-1305-CB9F3EE89BFD";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "BCC7B527-45A5-FE98-AEE3-77BCB1144D38";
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
	rename -uid "62486A73-4207-CA0C-A316-7C8DEDF64691";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "E6225E4A-498E-21DF-C026-F8B2F9A73224";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
createNode joint -n "J_root";
	rename -uid "8A1456F6-49C8-9AFA-E9CD-CFB71D0171EC";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_pelvis" -p "J_root";
	rename -uid "AE61729C-4FFD-654F-B099-909BDEC2FB46";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_spine" -p "J_pelvis";
	rename -uid "8FBE4A54-45D0-A414-FD39-8BA5039228EF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 14.265579223632812 4.4408920985006262e-16 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_chest" -p "J_spine";
	rename -uid "2347863B-4A8B-068D-919D-9AA62E2D5BDE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 20.923515319824219 0.62980484962463379 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_neck" -p "J_chest";
	rename -uid "6D384F81-4503-B59B-1729-5E90C4B00B55";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 15.095321655273438 0.21993184089660645 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_head" -p "J_neck";
	rename -uid "659B6EB3-4A88-A8ED-A8DC-6A86C518075C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 9.5570383071899414 -0.5398327112197876 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_L" -p "J_head";
	rename -uid "048493F3-4D4C-F08F-BEC3-609F87ADC552";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.4000000953674316 7.3000001907348633 11 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_R" -p "J_head";
	rename -uid "F47E6128-48DD-FB61-28B8-A0847D35D568";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.4000000953674316 7.3000001907348633 11 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_jaw" -p "J_head";
	rename -uid "3D3E4AF3-4C1E-AB2A-F9C7-61B637E6129A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 4 7 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hair_ponytail" -p "J_head";
	rename -uid "891F2EE7-43BB-6A4F-6E0C-C2B861FDB5E2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.58463805913925171 15.206916809082031 -10.069972991943359 ;
	setAttr ".r" -type "double3" 12.649999618530273 -9.9392333795734899e-17 -4.9499998092651367 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hair_ponytailEnd" -p "J_hair_ponytail";
	rename -uid "59EC3BDD-47D9-76B5-0CB6-85AB0550FEE2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.7763568394002505e-15 -5 -16 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_L" -p "J_chest";
	rename -uid "1E471559-42BA-16D6-149B-FEB7648168FF";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 5.7294244766235352 13.78372859954834 -0.051983889192342758 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_L" -p "J_clavicle_L";
	rename -uid "0DF66D7C-40E4-99CF-E9A3-9B905218CD15";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 12.175026893615723 -2.7871363162994385 -0.57782095670700073 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_L" -p "J_shoulder_L";
	rename -uid "751B5ED3-495C-9D0A-65BA-4EB294393DD4";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 14.405535697937012 -24.692348480224609 -0.54982960224151611 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_L" -p "J_elbow_L";
	rename -uid "0A91A1D8-432D-EA41-C277-72AC58D4743D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 12.626087188720703 -21.483343124389648 6.2480635643005371 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_L" -p "J_wrist_L";
	rename -uid "5955AD5A-4970-875F-B313-3EACF3370151";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.3818614482879639 -5.7542519569396973 1.6735260486602783 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_L" -p "J_palm_L";
	rename -uid "3931E5D1-4C74-5BFC-7143-F991806AE96A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.8421709430404007e-14 7.1054273576010019e-15 -1.4210854715202004e-14 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_blue_drum_L" -p "J_grip_L";
	rename -uid "3683DE66-4F63-1E3F-D393-C2B6BECDC528";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.2092247009277344 4.620603084564209 7.2397117614746094 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_L" -p "J_palm_L";
	rename -uid "590374FF-49DC-F790-98FE-34BDE7BA3964";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.2004157304763794 1.0270290374755859 2.4628450870513916 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_L" -p "J_index1_L";
	rename -uid "E31EF590-48A3-7C26-C381-4C918632982D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.99442815780639648 -1.7614212036132812 0.64583563804626465 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_L" -p "J_index2_L";
	rename -uid "25EB43BC-4728-4260-56F6-47A3885E36E9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.68912315368652344 -2.0196447372436523 1.1571093797683716 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_L" -p "J_palm_L";
	rename -uid "3BB457A4-41F8-5004-A8EE-74BBE7944F02";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.69566982984542847 -0.22180180251598358 0.99889516830444336 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_L" -p "J_middle1_L";
	rename -uid "740860D3-4F79-10B3-A57F-0092547059AA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.0697951316833496 -2.0511474609375 0.70187234878540039 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_L" -p "J_middle2_L";
	rename -uid "4D866EA4-4C4B-D554-D7C2-7DBA07CE334E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.56999969482421875 -2.4173336029052734 1.2045859098434448 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_L" -p "J_palm_L";
	rename -uid "499D672D-4AFC-C782-450D-28B2EB6436A0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.11917716264724731 -0.92957502603530884 -0.62806969881057739 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_L" -p "J_ringFinger1_L";
	rename -uid "6CC2E27B-4C74-D34F-2255-64B9DE95681A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.96353387832641602 -2.1450824737548828 0.70608866214752197 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_L" -p "J_ringFinger2_L";
	rename -uid "B20FAFB6-4BF2-D83D-BA4F-4B817BA03696";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.12779808044433594 -2.5301408767700195 1.2393319606781006 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_L" -p "J_palm_L";
	rename -uid "D385E606-4E5D-384E-A08B-C5BC152065E2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.139245867729187 -1.2602605819702148 -2.36397385597229 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_L" -p "J_little1_L";
	rename -uid "D9FE0F8A-4FBF-4D8A-503E-348D96283810";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.70688486099243164 -2.0880250930786133 0.64953190088272095 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_L" -p "J_little2_L";
	rename -uid "3C2C0F81-4EC1-90EF-5FDF-2DA519448683";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.46270751953125 -2.3694286346435547 1.1746265888214111 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_L" -p "J_palm_L";
	rename -uid "9EE8C3A9-465D-2319-4C42-E8BBAAF894A7";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.3358123302459717 4.6520786285400391 1.7111667394638062 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_L" -p "J_thumb1_L";
	rename -uid "284D5425-45F1-80E1-D132-FBBB7451D891";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.71889829635620117 -0.61806583404541016 2.0584206581115723 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_L" -p "J_thumb2_L";
	rename -uid "2983A57D-4795-5E5D-8012-2CAB481B90CC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.72067070007324219 -1.4778900146484375 1.6958976984024048 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_L" -p "J_elbow_L";
	rename -uid "0FD62A66-41E8-9173-CDF9-6E9CBEE01DA7";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 7.8281741142272949 -13.319672584533691 3.8737995624542236 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_L" -p "J_shoulder_L";
	rename -uid "63708710-4A8F-77BC-8A1F-3C98ED17E198";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 14.405535697937012 -24.692348480224609 -0.54982960224151611 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_R" -p "J_chest";
	rename -uid "EBCD0F92-44D3-2293-F479-8797B8A14F8D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -5.7294244766235352 13.78372859954834 -0.051983889192342758 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_R" -p "J_clavicle_R";
	rename -uid "607A5DEA-4EC7-D001-F75A-E6895A455481";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -12.175026893615723 -2.7871363162994385 -0.57782095670700073 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_R" -p "J_shoulder_R";
	rename -uid "A6DECD7B-42A4-202B-DC69-37B6153CAF61";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -14.405535697937012 -24.692348480224609 -0.54982960224151611 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_R" -p "J_elbow_R";
	rename -uid "7EF51FFB-42AE-5F1E-257A-D792740CB4CA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -12.626087188720703 -21.483343124389648 6.2480635643005371 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_R" -p "J_wrist_R";
	rename -uid "9E6B6AA8-46C6-DE20-807C-F3B977E9D652";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.3818614482879639 -5.7542519569396973 1.6735260486602783 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_R" -p "J_palm_R";
	rename -uid "03EB3818-466C-DC7C-FD88-15A514AE97CE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 -3.5527136788005009e-15 -7.1054273576010019e-15 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_red_drum_R" -p "J_grip_R";
	rename -uid "0A1D6CCB-4AEA-C8E8-6DE4-A38DA92FA6E1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.2092247009277344 4.620603084564209 7.2397117614746094 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_R" -p "J_palm_R";
	rename -uid "7E237FDE-4C8C-692A-0A35-85B51B86DE8F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.2004157304763794 1.0270290374755859 2.4628450870513916 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_R" -p "J_index1_R";
	rename -uid "FFFECC98-442E-1ED0-2C2F-90A92A54C179";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.99442815780639648 -1.7614212036132812 0.64583563804626465 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_R" -p "J_index2_R";
	rename -uid "757B8911-46CF-C9D1-43D4-F69337A8DE9E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.68912315368652344 -2.0196447372436523 1.1571093797683716 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_R" -p "J_palm_R";
	rename -uid "80920B2B-4455-9B58-5F0F-358CAD40E418";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.69566982984542847 -0.22180180251598358 0.99889516830444336 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_R" -p "J_middle1_R";
	rename -uid "38EF0C46-4CD7-CE61-1F3B-CBB2065EAEC3";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.0697951316833496 -2.0511474609375 0.70187234878540039 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_R" -p "J_middle2_R";
	rename -uid "CA9420F5-4761-F9B4-F21E-468643B83FD0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.56999969482421875 -2.4173336029052734 1.2045859098434448 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_R" -p "J_palm_R";
	rename -uid "90C7AA9F-4E05-188D-579D-AD89641D86B9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.11917716264724731 -0.92957502603530884 -0.62806969881057739 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_R" -p "J_ringFinger1_R";
	rename -uid "0C5252C3-4A4B-1C83-9123-E8861252290F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.96353387832641602 -2.1450824737548828 0.70608866214752197 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_R" -p "J_ringFinger2_R";
	rename -uid "31499047-4CF5-51D5-8BB3-3AA34954DF9F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.12779808044433594 -2.5301408767700195 1.2393320798873901 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_R" -p "J_palm_R";
	rename -uid "749FD53D-4EA9-6A05-FD17-E0955B701C09";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.139245867729187 -1.2602605819702148 -2.36397385597229 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_R" -p "J_little1_R";
	rename -uid "12FF6D27-4A64-A600-3EBD-13A48A5AB1EA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.70688486099243164 -2.0880250930786133 0.64953190088272095 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_R" -p "J_little2_R";
	rename -uid "785D1C8D-479F-B1AE-FF70-3F939AC3B614";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.46270751953125 -2.3694286346435547 1.1746264696121216 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_R" -p "J_palm_R";
	rename -uid "BADECA06-4B18-7DB4-52B7-FFB7896C62B1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.3358123302459717 4.6520786285400391 1.7111667394638062 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_R" -p "J_thumb1_R";
	rename -uid "1747530C-45A7-02CD-C9C9-BB8B2E95EFDB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.71889829635620117 -0.61806583404541016 2.0584206581115723 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_R" -p "J_thumb2_R";
	rename -uid "BA13ABE5-4C59-8CE1-0A6A-7CB36A20B537";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.72067070007324219 -1.4778900146484375 1.6958976984024048 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_R" -p "J_elbow_R";
	rename -uid "7D8A69C5-4D8A-C866-7454-20A393E246B7";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -7.8281741142272949 -13.319672584533691 3.8737995624542236 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_R" -p "J_shoulder_R";
	rename -uid "182BA355-405E-E7FB-725D-A58DC20B99D9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -14.405535697937012 -24.692348480224609 -0.54982960224151611 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_L" -p "J_pelvis";
	rename -uid "EAE72D07-4732-4FB3-357F-129436888E0D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.2071466445922852 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_L" -p "J_hip_L";
	rename -uid "3A47CB8A-4438-CA4D-6CBF-6E81B8BA4428";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 4.2386865615844727 -39.987606048583984 2.2792935371398926 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_L" -p "J_knee_L";
	rename -uid "C1B2A96D-4277-5D68-70BC-9095446CB1C0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.209315299987793 -37.488384246826172 -2.2792935371398926 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_L" -p "J_ankle_L";
	rename -uid "E55600C6-4992-0C28-88AB-A0B855B76988";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 -5.6532478332519531 10.630916595458984 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_L" -p "J_pelvis";
	rename -uid "6216823E-4A88-B6EE-A734-CFAA80CFDBF9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.2071466445922852 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_R" -p "J_pelvis";
	rename -uid "BD2A2C39-46B4-1CE9-F4ED-81B6321153D5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.2071466445922852 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_R" -p "J_hip_R";
	rename -uid "1C536F83-46FC-A807-15C1-35835E1F1207";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -4.2386865615844727 -39.987606048583984 2.2792935371398926 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_R" -p "J_knee_R";
	rename -uid "6536EC56-45D8-C32B-F10F-40810B741944";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.209315299987793 -37.488384246826172 -2.2792935371398926 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_R" -p "J_ankle_R";
	rename -uid "0C0CD5DA-4A53-8BF7-8CF8-22AC3D0C4105";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 -5.6532478332519531 10.630916595458984 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_R" -p "J_pelvis";
	rename -uid "5EE56C89-4CAB-386E-7ABD-00A32F01AF9C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.2071466445922852 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_tassel_L" -p "J_pelvis";
	rename -uid "6EDE0E69-4490-339B-F04C-13974C3D2804";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 10.156852722167969 8.6643152236938477 -9.7779693603515625 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_tassel_LEnd" -p "J_tassel_L";
	rename -uid "56E9916B-41CD-6C1D-0CC0-A6BC64FBAC33";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 12.406655311584473 -23.085346221923828 -12.11374568939209 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_tassel_mid" -p "J_pelvis";
	rename -uid "E7024003-48BF-2BD9-B312-C38E63D2D8D9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 8.6643152236938477 -11.45944881439209 ;
	setAttr ".r" -type "double3" 8.25 -4.9696166897867449e-17 -4.9499998092651367 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_tassel_midEnd" -p "J_tassel_mid";
	rename -uid "66829B38-424D-5621-26EA-6C956176CE5C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -5.0374388694763184 -25.815500259399414 -11.955294609069824 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_tassel_R" -p "J_pelvis";
	rename -uid "3CDCF837-4E94-473A-8C09-4ABB7EE6E4DE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -10.156852722167969 8.6643152236938477 -9.7779693603515625 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_tassel_REnd" -p "J_tassel_R";
	rename -uid "AEEE3A50-49D8-CE1B-F7DE-C5AD16EBEBBC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -12.406655311584473 -18.264839172363281 -12.11374568939209 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "2D6D42E1-4FA8-A22B-147C-BC9DA4CEA01D";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "16C62EBD-4A8E-DCC3-324B-C68459BF1E47";
createNode displayLayer -n "defaultLayer";
	rename -uid "F84E0B6E-47C3-011D-DF63-F993245A23A5";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "F6A58E6A-49EB-8CC3-CE7B-0CBBB2DFC7B5";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "343AF713-49FC-AC69-E548-318FB8D69E02";
	setAttr ".g" yes;
createNode animCurveTA -n "J_ankle_L_rotateX";
	rename -uid "740B971A-41FC-CC59-5E7E-8B83360B8A51";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -16.779058456420898 2 -16.779058456420898
		 3 -16.779058456420898 4 -16.779058456420898 5 -18.031288542960752 6 -22.45230569618095
		 7 -36.193108173294142 8 -86.914358459473178 9 -108.56085205078126 10 -108.56085205078126
		 11 -108.56085205078126 12 -102.68847918473747 13 -29.989325411592432 14 -20.614053678931018
		 15 -21.041730880737305 16 -21.041730880737305 17 -21.041730880737305 18 -21.084749553680421
		 19 -21.617689352317743 20 -22.192739363414091 21 -21.648637545752699 22 -19.648036236888757
		 23 -17.367128377058059 24 -16.779058456420898 25 -16.779058456420898 26 -16.779058456420898
		 27 -16.779058456420898 28 -16.779058456420898 29 -16.779058456420898 30 -16.779058456420898
		 31 -16.779058456420898 32 -16.779058456420898 33 -16.779058456420898 34 -16.779058456420898
		 38 -43.798858642578132 39 -46.811486053713317 40 -53.493460253196425 41 -81.150626831057025
		 42 -116.99359440739975 43 -105.51351152579321 44 -105.88103368494481 45 -121.21591055692276
		 46 -119.78522007317412 47 -117.71598083496131 48 -119.51873103270208 49 -108.88975107924746
		 50 -108.56085205078126 51 -108.56085205078126 52 -108.56085205078126 53 -108.56085205078126
		 54 -92.002677540797762 55 -23.059260838596352 56 -21.041730880737305 57 -19.194323466539398
		 58 -18.592686744174181 59 -17.53589057146284 60 -16.779058456420898 61 -16.779058456420898
		 62 -16.779058456420898 63 -16.779058456420898 64 -16.779058456420898 65 -16.779058456420898
		 66 -16.779058456420898 67 -16.779058456420898 68 -16.779058456420898 69 -16.779058456420898
		 70 -16.779058456420898 71 -16.779058456420898 72 -16.779058456420898 73 -16.779058456420898
		 74 -16.779058456420898 75 -16.779058456420898 76 -16.779058456420898 80 -16.779058456420898
		 81 -21.000660559689756 82 -36.271680403232409 83 -87.858380666818022 84 -80.033248322076403
		 85 -27.597642908823843 86 -18.361772395818345 87 -20.044158022452365 88 -20.936370115886749
		 89 -21.364791508455632 90 -39.878078355858896 91 -105.98660697936971 92 -44.212899802208291
		 93 -4.7479323631783084 94 8.3573963507156588 95 10.931870211445549 96 5.1751583077670436
		 97 -4.6703965817179611 98 -14.608085008261446 99 -21.672631463647679 100 -23.650322704169312
		 101 -20.3481917366529 102 -16.779058456420898 103 -20.055628140799755 104 -21.911641612899547
		 105 -21.083094875873361 106 -21.608792928252914 107 -22.193402494102916 108 -21.675288920644189
		 109 -19.720218369587709 110 -17.428327993295582 111 -16.779058456420898 112 -16.779058456420898
		 113 -16.779058456420898 114 -16.779058456420898 115 -16.779058456420898 116 -16.779058456420898
		 117 -16.779058456420898 118 -16.779058456420898 119 -16.779058456420898 120 -16.779058456420898
		 121 -16.779058456420898 122 -16.779058456420898 123 -16.779058456420898 127 -16.779058456420898
		 128 -17.413235661185556 129 -18.710598558296088 130 -19.682919395010479 131 -19.989001793915715
		 132 -20.323252287292213 133 -21.405380492636173 134 -22.146322002488734 135 -23.758113630922569
		 136 -34.147878565243694 137 -80.776001844700886 138 -108.56085205078126 139 -108.56085205078126
		 140 -108.56085205078126 141 -108.56085205078126 142 -108.56085205078126 143 -103.5653957366945
		 144 -92.111688101658402 145 -79.52592006715814 146 -71.126151713526852 147 -69.95400254496758
		 148 -75.26684091239062 149 -85.235790772642304 150 -98.465971282997586 151 -84.901240705032919
		 152 -22.190254235665041 153 -16.779058456420898 154 -23.28919218208517 155 -23.195983805698575
		 156 -21.102510930417349 157 -21.559400790895715 158 -22.132266403015787 159 -22.056127936661646
		 160 -20.807903849762234 161 -18.773808683169165 162 -17.092960693369122 163 -16.779058456420898
		 164 -16.779058456420898 165 -16.779058456420898 166 -16.779058456420898 167 -16.779058456420898
		 168 -16.779058456420898 169 -16.779058456420898 170 -16.779058456420898 171 -16.779058456420898
		 172 -16.779058456420898 173 -16.779058456420898 174 -16.779058456420898 175 -16.779058456420898;
createNode animCurveTA -n "J_ankle_L_rotateY";
	rename -uid "080420DE-42C9-19B2-45DF-9BA40FC66A17";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 24.168746948242188 2 24.168746948242188
		 3 24.168746948242188 4 24.168746948242188 5 26.420983508950954 6 36.388677604794651
		 7 52.862371051856734 8 52.52365042114225 9 39.292697906494141 10 39.292697906494141
		 11 39.292697906494141 12 40.498380383938567 13 53.233277759211752 14 37.689938124608076
		 15 31.429861068725586 16 31.429861068725586 17 31.429861068725586 18 31.441219993591307
		 19 31.527983208719569 20 31.18787829757872 21 29.678097698709614 22 27.128044581734468
		 23 24.738562476067308 24 24.168746948242188 25 24.168746948242188 26 24.168746948242188
		 27 24.168746948242188 28 24.168746948242188 29 24.168746948242188 30 24.168746948242188
		 31 24.168746948242188 32 24.168746948242188 33 24.168746948242188 34 24.168746948242188
		 38 18.045236587524414 39 24.14063893072132 40 40.633154618198276 41 53.987037124632998
		 42 39.974319789250714 43 37.018666520246889 44 29.780688379601997 45 30.426076656315573
		 46 49.268452169037474 47 50.227307281493786 48 33.945103241769083 49 33.767128490316928
		 50 39.292697906494141 51 39.292697906494141 52 39.292697906494141 53 39.292697906494141
		 54 40.849493291751131 55 45.406237232530522 56 31.429861068725586 57 28.351092205566662
		 58 26.89329405513751 59 25.19065389185532 60 24.168746948242188 61 24.168746948242188
		 62 24.168746948242188 63 24.168746948242188 64 24.168746948242188 65 24.168746948242188
		 66 24.168746948242188 67 24.168746948242188 68 24.168746948242188 69 24.168746948242188
		 70 24.168746948242188 71 24.168746948242188 72 24.168746948242188 73 24.168746948242188
		 74 24.168746948242188 75 24.168746948242188 76 24.168746948242188 80 24.168746948242188
		 81 30.938341955708506 82 47.55286607592442 83 54.37595440222227 84 47.525844478880174
		 85 53.186675321841363 86 41.751798594986909 87 33.705198438897462 88 32.56101161938529
		 89 41.01291374247387 90 56.644409595017024 91 40.352051544189621 92 58.158857828634929
		 93 47.477299532538524 94 37.616287190675514 95 32.322599783610364 96 30.835550200201212
		 97 30.730269413902651 98 31.137521628128439 99 31.317898938217947 100 30.234631180455189
		 101 26.869025194304452 102 24.168746948242188 103 27.72502738853364 104 31.154131858313125
		 105 31.440783081906186 106 31.527026841623446 107 31.208052231606981 108 29.727282482330494
		 109 27.20746791971942 110 24.800281270276884 111 24.168746948242188 112 24.168746948242188
		 113 24.168746948242188 114 24.168746948242188 115 24.168746948242188 116 24.168746948242188
		 117 24.168746948242188 118 24.168746948242188 119 24.168746948242188 120 24.168746948242188
		 121 24.168746948242188 122 24.168746948242188 123 24.168746948242188 127 24.168746948242188
		 128 24.883716354749684 129 26.448401346364705 130 27.929523356877194 131 28.950251720902031
		 132 30.114760811499295 133 32.813516253537188 134 38.142665280711761 135 46.037654277806709
		 136 55.755065550259474 137 57.472465822938119 138 39.292697906494141 139 39.292697906494141
		 140 39.292697906494141 141 39.292697906494141 142 39.292697906494141 143 37.934349595614883
		 144 35.492449630211844 145 34.02262672792812 146 33.838034613453623 147 33.935805415305964
		 148 34.060516781875059 149 34.87045353184913 150 37.050165204539518 151 39.897889667947354
		 152 38.827110194861582 153 24.168746948242188 154 27.969025706670763 155 31.346901057120103
		 156 31.446576581641121 157 31.537283316016197 158 31.343296273329624 159 30.400293738764965
		 160 28.487956241928693 161 26.172939625637905 162 24.471080329797719 163 24.168746948242188
		 164 24.168746948242188 165 24.168746948242188 166 24.168746948242188 167 24.168746948242188
		 168 24.168746948242188 169 24.168746948242188 170 24.168746948242188 171 24.168746948242188
		 172 24.168746948242188 173 24.168746948242188 174 24.168746948242188 175 24.168746948242188;
createNode animCurveTA -n "J_ankle_L_rotateZ";
	rename -uid "6CEE8133-4797-3DB5-AA2D-CDABB5240967";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 3.6957223415374756 2 3.6957223415374756
		 3 3.6957223415374756 4 3.6957223415374756 5 3.041615390289917 6 -1.5670871412967688
		 7 -21.702139006423586 8 -78.722561035156772 9 -100.14183044433594 10 -100.14183044433594
		 11 -100.14183044433594 12 -94.29782119943458 13 -20.673602484043606 14 -1.1123468038659019
		 15 2.6551723480224609 16 2.6551723480224609 17 2.6551723480224609 18 2.6385778183937076
		 19 2.4355337781747952 20 2.2324427891937244 21 2.4425965159909424 22 3.0365467312097603
		 23 3.5783991185175337 24 3.6957223415374756 25 3.6957223415374756 26 3.6957223415374756
		 27 3.6957223415374756 28 3.6957223415374756 29 3.6957223415374756 30 3.6957223415374756
		 31 3.6957223415374756 32 3.6957223415374756 33 3.6957223415374756 34 3.6957223415374756
		 38 3.2728762626647949 39 2.0626466372552517 40 -7.6194806605308436 41 -48.632836303713873
		 42 -99.930707112630202 43 -96.646574997347301 44 -84.498978989762691 45 -68.100255960270047
		 46 -51.554691193846203 47 -49.654685821533683 48 -69.895159215022744 49 -89.588296611961908
		 50 -100.14183044433594 51 -100.14183044433594 52 -100.14183044433594 53 -100.14183044433594
		 54 -82.601284195224395 55 -8.3608477989517116 56 2.6551723480224609 57 3.6085489210762152
		 58 3.5335508786942684 59 3.5663049144008965 60 3.6957223415374756 61 3.6957223415374756
		 62 3.6957223415374756 63 3.6957223415374756 64 3.6957223415374756 65 3.6957223415374756
		 66 3.6957223415374756 67 3.6957223415374756 68 3.6957223415374756 69 3.6957223415374756
		 70 3.6957223415374756 71 3.6957223415374756 72 3.6957223415374756 73 3.6957223415374756
		 74 3.6957223415374756 75 3.6957223415374756 76 3.6957223415374756 80 3.6957223415374756
		 81 1.2292281580288593 82 -16.808276294682507 83 -76.042328869762287 84 -74.436428120501219
		 85 -22.563030532209147 86 -4.5534374206443067 87 1.4728747821887955 88 2.0287507759211398
		 89 -4.1886981892083996 90 -32.436081824404525 91 -97.971616172790178 92 -45.407449210217976
		 93 -11.452248695918696 94 -1.2522588350679913 95 2.2270796242082378 96 3.0326870785978
		 97 3.1402718503915117 98 2.9216386925835471 99 2.588351252216873 100 2.440277425856594
		 101 3.112687437108558 102 3.6957223415374756 103 2.9014197769274812 104 2.3329402916224642
		 105 2.6392161133018663 106 2.4389000699562637 107 2.231691371543878 108 2.4329717995405806
		 109 3.0177990920308599 110 3.5648671882801422 111 3.6957223415374756 112 3.6957223415374756
		 113 3.6957223415374756 114 3.6957223415374756 115 3.6957223415374756 116 3.6957223415374756
		 117 3.6957223415374756 118 3.6957223415374756 119 3.6957223415374756 120 3.6957223415374756
		 121 3.6957223415374756 122 3.6957223415374756 123 3.6957223415374756 127 3.6957223415374756
		 128 3.5695414837343273 129 3.3238655622926983 130 3.2036759518046347 131 3.2601731320472598
		 132 3.1117202738399445 133 1.9209523597693507 134 -1.4464904564447782 135 -8.7560777958209179
		 136 -25.744098460572673 137 -75.371355149115914 138 -100.14183044433594 139 -100.14183044433594
		 140 -100.14183044433594 141 -100.14183044433594 142 -100.14183044433594 143 -99.12666088785447
		 144 -97.928174426844322 145 -98.112417482875628 146 -99.020557907639756 147 -99.267399260520932
		 148 -98.743560464567082 149 -98.29450180857522 150 -98.932078982080682 151 -73.810094688124451
		 152 -3.7577896091518856 153 3.6957223415374756 154 2.8445022990579822 155 2.3301597295610268
		 156 2.6316967033483336 157 2.4568425967501804 158 2.250637989459189 159 2.2970027397355062
		 160 2.7132691733022378 161 3.2603597655937908 162 3.634140377069409 163 3.6957223415374756
		 164 3.6957223415374756 165 3.6957223415374756 166 3.6957223415374756 167 3.6957223415374756
		 168 3.6957223415374756 169 3.6957223415374756 170 3.6957223415374756 171 3.6957223415374756
		 172 3.6957223415374756 173 3.6957223415374756 174 3.6957223415374756 175 3.6957223415374756;
createNode animCurveTA -n "J_ankle_R_rotateX";
	rename -uid "03555008-4785-0F10-4545-0CABEBBA509E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -43.798858642578132 2 -46.410525680022978
		 3 -41.599597850468925 4 -26.802947472123634 5 -23.633866836135027 6 -33.865002589396219
		 7 -46.359122906107693 8 -51.617244293212892 9 -47.304430752809374 10 -28.817820456474813
		 11 -1.389896000728972 12 10.996912002563477 13 10.996912002563477 14 10.996912002563477
		 15 10.996912002563477 16 4.6136332609498076 17 -20.924676157298435 18 -109.18991043090818
		 19 -116.60228228658572 20 -56.002211816696864 21 -30.325776808034128 22 -22.600101822459099
		 23 -17.895659788936161 24 -16.779058456420898 25 -16.779058456420898 26 -16.779058456420898
		 27 -16.779058456420898 28 -16.779058456420898 29 -16.779058456420898 30 -16.779058456420898
		 31 -16.779058456420898 32 -16.779058456420898 33 -16.779058456420898 34 -16.779058456420898
		 38 -43.798858642578132 39 -44.38055221954658 40 -41.781975158269752 41 -32.269454574584501
		 42 -23.066321990648962 43 -21.470709214509743 44 -21.241524366742048 45 -44.98137815742718
		 46 -76.571884040968385 47 -70.659735107422009 48 -80.65890091292755 49 -95.878715674751348
		 50 -108.31455207424824 51 -25.163763238669173 52 -2.155796181633995 53 7.7092858982084564
		 54 10.996912002563477 55 10.996912002563477 56 10.996912002563477 57 6.5911178880546206
		 58 -3.121901478699455 59 -14.114527934060023 60 -21.445808351709587 61 -24.342100190571433
		 62 -24.935979234169938 63 -22.923924913401432 64 -19.745089637101792 65 -17.300479508431607
		 66 -16.779058456420898 67 -16.779058456420898 68 -16.779058456420898 69 -16.779058456420898
		 70 -16.779058456420898 71 -16.779058456420898 72 -16.779058456420898 73 -16.779058456420898
		 74 -16.779058456420898 75 -16.779058456420898 76 -16.779058456420898 80 -43.798858642578132
		 81 -43.658172269232615 82 -29.798489307011973 83 -0.93006979935782985 84 5.4278070054748238
		 85 -21.863484557386087 86 -52.621826243466423 87 -58.468634799062031 88 -56.715552700243776
		 89 -64.5601148986716 90 -116.07448082725152 91 -108.01480522155752 92 -94.510037559655231
		 93 -82.159715254647551 94 -72.988761267298543 95 -68.947782235505656 96 -72.575356505939155
		 97 -83.832828453609011 98 -97.838967095200374 99 -92.346773026226813 100 -25.302371710830965
		 101 -20.63034568741206 102 -21.041730880737305 103 -18.375766538931483 104 -24.940206177738787
		 105 -109.49136609345078 106 -120.58066630697276 107 18.992073534531848 108 -64.697947491551744
		 109 -50.212841462297412 110 -45.167317842087684 111 -43.798858642578132 112 -43.798858642578132
		 113 -43.798858642578132 114 -43.798858642578132 115 -43.798858642578132 116 -43.798858642578132
		 117 -43.798858642578132 118 -43.798858642578132 119 -43.798858642578132 120 -43.798858642578132
		 121 -43.798858642578132 122 -43.798858642578132 123 -43.798858642578132 127 -43.798858642578132
		 128 -43.318965798630984 129 -39.363207448175892 130 -27.570123796104596 131 -9.0757254185358764
		 132 6.2710955315507739 133 10.597500254126597 134 9.2674390061307417 135 5.2521411784945951
		 136 -17.075336619582309 137 -73.208681848535278 138 -69.366327226548051 139 -75.042067146300781
		 140 -86.133431518554204 141 -98.356631652773615 142 -108.24548737721797 143 -35.949689302921769
		 144 -7.5457503025872548 145 5.4012258290985207 146 10.552836186204658 147 7.9090191160126011
		 148 -0.86810301727163375 149 -11.064254156212943 150 -18.321929317583749 151 -17.004607154316936
		 152 -3.7966356316911307 153 10.996912002563477 154 6.0298270295648262 155 -26.916664936814904
		 156 -109.52187086271753 157 -115.76060109524478 158 -81.196601858013665 159 -35.165756648292316
		 160 -25.947914484017215 161 -20.728891264808489 162 -17.383874201674068 163 -16.779058456420898
		 164 -16.779058456420898 165 -16.779058456420898 166 -16.779058456420898 167 -16.779058456420898
		 168 -16.779058456420898 169 -16.779058456420898 170 -16.779058456420898 171 -16.779058456420898
		 172 -16.779058456420898 173 -16.779058456420898 174 -16.779058456420898 175 -16.779058456420898;
createNode animCurveTA -n "J_ankle_R_rotateY";
	rename -uid "C54EA8CC-42DF-6BCA-D71B-A1B50D2800FE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -18.045236587524414 2 -25.462403755499427
		 3 -34.424340665982697 4 -33.327027825010795 5 -32.264292309685615 6 -35.018601573194829
		 7 -36.467013480040443 8 -34.8622876586914 9 -36.009767517122278 10 -38.823819616998868
		 11 -35.212540389323692 12 -31.918041229248047 13 -31.918041229248047 14 -31.918041229248047
		 15 -31.918041229248047 16 -38.6056936253527 17 -54.109707310968666 18 -39.235707450866705
		 19 -40.063024245388689 20 -58.148453658024458 21 -43.847866718741649 22 -32.386504764084307
		 23 -25.513015032625503 24 -24.168746948242188 25 -24.168746948242188 26 -24.168746948242188
		 27 -24.168746948242188 28 -24.168746948242188 29 -24.168746948242188 30 -24.168746948242188
		 31 -24.168746948242188 32 -24.168746948242188 33 -24.168746948242188 34 -24.168746948242188
		 38 -18.045236587524414 39 -22.001691466459601 40 -28.497947082697927 41 -30.747513580322224
		 42 -30.547157619158401 43 -35.665132602697234 44 -48.211565881976277 45 -61.718822463262498
		 46 -35.935008499387074 47 -33.384703521728476 48 -32.973598539371899 49 -35.489275302789792
		 50 -39.343661029407464 51 -54.442226379418294 52 -41.945491389787591 53 -34.464835968017702
		 54 -31.918041229248047 55 -31.918041229248047 56 -31.918041229248047 57 -31.855595315882955
		 58 -31.711412977539766 59 -31.522557386111234 60 -31.424692645327575 61 -31.221006969023712
		 62 -30.317751283123307 63 -28.384432675059902 64 -26.079339962857031 65 -24.492148902026983
		 66 -24.168746948242188 67 -24.168746948242188 68 -24.168746948242188 69 -24.168746948242188
		 70 -24.168746948242188 71 -24.168746948242188 72 -24.168746948242188 73 -24.168746948242188
		 74 -24.168746948242188 75 -24.168746948242188 76 -24.168746948242188 80 -18.045236587524414
		 81 -27.222419413472281 82 -38.491559663329809 83 -35.543622291639387 84 -34.07767872305643
		 85 -42.00967857178243 86 -41.711092665998109 87 -25.366603665060044 88 -20.529772328373266
		 89 -40.409627958627944 90 -42.691653163675177 91 -39.200917243957505 92 -37.008390584644005
		 93 -35.363811063959503 94 -34.37246580821963 95 -33.969819485085353 96 -33.389643384696669
		 97 -33.576069281782438 98 -36.158169893508187 99 -41.626669464889765 100 -48.709452712666014
		 101 -36.317560658568652 102 -31.429861068725586 103 -37.932860296774571 104 -53.024091137201296
		 105 -38.955277356128263 106 -37.672363101652699 107 -123.89153203422806 108 -47.709058036775005
		 109 -29.71477069471301 110 -20.022398680196972 111 -18.045236587524414 112 -18.045236587524414
		 113 -18.045236587524414 114 -18.045236587524414 115 -18.045236587524414 116 -18.045236587524414
		 117 -18.045236587524414 118 -18.045236587524414 119 -18.045236587524414 120 -18.045236587524414
		 121 -18.045236587524414 122 -18.045236587524414 123 -18.045236587524414 127 -18.045236587524414
		 128 -21.585901573716594 129 -29.037038656650406 130 -34.26571813600404 131 -33.952360437316258
		 132 -31.768675603440034 133 -33.737738637624311 134 -40.643835718063904 135 -50.469800542296596
		 136 -60.225321786063319 137 -36.703241672102003 138 -33.552525880734073 139 -32.192212789399299
		 140 -33.085470031738204 141 -35.971797156314459 142 -39.18599846400997 143 -57.837349837030843
		 144 -47.472616908258459 145 -39.152617124726319 146 -33.847489159725058 147 -31.529932213835139
		 148 -31.061282146298158 149 -31.175295743278095 150 -31.353159141594045 151 -31.395371149115004
		 152 -31.399176967505692 153 -31.918041229248047 154 -40.895833471252907 155 -56.933347505018212
		 156 -39.123029745572275 157 -39.67583480226422 158 -54.153431642565089 159 -49.123026322142572
		 160 -37.504308783569591 161 -29.360960636844542 162 -24.870779030034367 163 -24.168746948242188
		 164 -24.168746948242188 165 -24.168746948242188 166 -24.168746948242188 167 -24.168746948242188
		 168 -24.168746948242188 169 -24.168746948242188 170 -24.168746948242188 171 -24.168746948242188
		 172 -24.168746948242188 173 -24.168746948242188 174 -24.168746948242188 175 -24.168746948242188;
createNode animCurveTA -n "J_ankle_R_rotateZ";
	rename -uid "278078B0-41C5-04E4-607E-33A2E74AE189";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.2728762626647949 2 -1.5540494481138509
		 3 1.1507901769124889 4 -1.1767608610827225 5 -2.1069737226933754 6 -0.035634268878795533
		 7 1.4604898789488268 8 0.51786271280048957 9 1.260580005989693 10 2.8951677917139267
		 11 -0.31535398895810107 12 -2.4618101119995117 13 -2.4618101119995117 14 -2.4618101119995117
		 15 -2.4618101119995117 16 2.1552287206222682 17 24.273966254750345 18 99.821133987426762
		 19 98.968244546890276 20 36.849524743320153 21 7.3870654029669458 22 -0.6619659338831394
		 23 -3.3476403057575284 24 -3.6957223415374756 25 -3.6957223415374756 26 -3.6957223415374756
		 27 -3.6957223415374756 28 -3.6957223415374756 29 -3.6957223415374756 30 -3.6957223415374756
		 31 -3.6957223415374756 32 -3.6957223415374756 33 -3.6957223415374756 34 -3.6957223415374756
		 38 -3.2728762626647949 39 -2.4387421309100059 40 -0.86562846338383981 41 -1.292879041433411
		 42 -2.6374484948317205 43 -0.3999533447937485 44 10.232408772170132 45 54.557895931632551
		 46 101.10648305091395 47 98.588449401855414 48 96.667990495078371 49 97.015283464276109
		 50 99.915875056991112 51 23.86395675574547 52 5.0612227569365267 53 -0.91867976009838137
		 54 -2.4618101119995117 55 -2.4618101119995117 56 -2.4618101119995117 57 -2.5241532818685148
		 58 -2.6385360163855713 59 -2.7190352361664494 60 -2.6275364147404519 61 -2.4144535449208
		 62 -2.4087159083469429 63 -2.7882303580097529 64 -3.2995359634456163 65 -3.6318717802437575
		 66 -3.6957223415374756 67 -3.6957223415374756 68 -3.6957223415374756 69 -3.6957223415374756
		 70 -3.6957223415374756 71 -3.6957223415374756 72 -3.6957223415374756 73 -3.6957223415374756
		 74 -3.6957223415374756 75 -3.6957223415374756 76 -3.6957223415374756 80 -3.2728762626647949
		 81 -0.86201421664949862 82 3.9046765043448235 83 0.14028068197157681 84 -0.97629519941765175
		 85 6.485792151913464 86 8.0892578276757572 87 -0.98462835741283106 88 -2.4323992459532868
		 89 10.23379757661044 90 81.172013356539225 91 100.12625846862792 92 99.729057613979393
		 93 99.421790671212349 94 99.390625745640321 95 99.421742328264273 96 98.310638154023337
		 97 96.752073773883637 98 97.504155124424386 99 83.535879641085742 100 13.278065257140289
		 101 0.34019307252210768 102 -2.6551723480224609 103 1.4925867213181783 104 20.786533557496824
		 105 99.364677594924373 106 94.145595573833972 107 -62.572700704818885 108 16.305473358219579
		 109 -0.29737941712796845 110 -3.0467242048881817 111 -3.2728762626647949 112 -3.2728762626647949
		 113 -3.2728762626647949 114 -3.2728762626647949 115 -3.2728762626647949 116 -3.2728762626647949
		 117 -3.2728762626647949 118 -3.2728762626647949 119 -3.2728762626647949 120 -3.2728762626647949
		 121 -3.2728762626647949 122 -3.2728762626647949 123 -3.2728762626647949 127 -3.2728762626647949
		 128 -2.5367058804837579 129 -0.25231314493677048 130 1.4317935035472771 131 -0.099426986817395382
		 132 -2.2132367693642165 133 -1.5175140205039233 134 2.9200004912311432 135 13.571219454594317
		 136 44.373267437867824 137 102.16688654174582 138 98.939043807006954 139 96.734519222804565
		 140 95.875236267089846 141 97.168591737717989 142 100.03917830042914 143 34.708904831137374
		 144 11.242101301231907 145 2.5401374092911624 146 -1.3158156207113925 147 -2.6553772249077996
		 148 -2.884196617054696 149 -2.8111862936327054 150 -2.7031408140683677 151 -2.6852531950884364
		 152 -2.7175154567087199 153 -2.4618101119995117 154 4.1274854421455363 155 31.208225786434959
		 156 99.488727063133609 157 98.449278722535993 158 61.211299566224668 159 12.960877446799824
		 160 2.1769151148774046 161 -2.0172533076697077 162 -3.5213636399041142 163 -3.6957223415374756
		 164 -3.6957223415374756 165 -3.6957223415374756 166 -3.6957223415374756 167 -3.6957223415374756
		 168 -3.6957223415374756 169 -3.6957223415374756 170 -3.6957223415374756 171 -3.6957223415374756
		 172 -3.6957223415374756 173 -3.6957223415374756 174 -3.6957223415374756 175 -3.6957223415374756;
createNode animCurveTA -n "J_blue_drum_L_rotateZ";
	rename -uid "9CECFB35-443B-8A1A-CE00-B09BC611A39A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 14.850000381469725 2 14.850000381469725
		 3 14.850000381469725 4 14.850000381469725 5 14.850000381469725 6 14.850000381469725
		 7 14.850000381469725 8 14.850000381469725 9 14.850000381469725 10 14.850000381469725
		 11 14.850000381469725 12 14.850000381469725 13 14.850000381469725 14 14.850000381469725
		 15 14.850000381469725 16 14.850000381469725 17 14.850000381469725 18 14.850000381469725
		 19 14.850000381469725 20 14.850000381469725 21 14.850000381469725 22 14.850000381469725
		 23 14.850000381469725 24 14.850000381469725 25 14.850000381469725 26 14.850000381469725
		 27 14.850000381469725 28 14.850000381469725 29 14.850000381469725 30 14.850000381469725
		 31 14.850000381469725 32 14.850000381469725 33 14.850000381469725 34 14.850000381469725
		 38 14.850000381469725 39 14.850000381469725 40 14.850000381469725 41 14.850000381469725
		 42 14.850000381469725 43 14.850000381469725 44 14.850000381469725 45 14.850000381469725
		 46 14.850000381469725 47 14.850000381469725 48 14.850000381469725 49 14.850000381469725
		 50 14.850000381469725 51 14.850000381469725 52 14.850000381469725 53 14.850000381469725
		 54 14.850000381469725 55 14.850000381469725 56 14.850000381469725 57 14.850000381469725
		 58 14.850000381469725 59 14.850000381469725 60 14.850000381469725 61 14.850000381469725
		 62 14.850000381469725 63 14.850000381469725 64 14.850000381469725 65 14.850000381469725
		 66 14.850000381469725 67 14.850000381469725 68 14.850000381469725 69 14.850000381469725
		 70 14.850000381469725 71 14.850000381469725 72 14.850000381469725 73 14.850000381469725
		 74 14.850000381469725 75 14.850000381469725 76 14.850000381469725 80 14.850000381469725
		 81 14.850000381469725 82 14.850000381469725 83 14.850000381469725 84 14.850000381469725
		 85 14.850000381469725 86 14.850000381469725 87 14.850000381469725 88 14.850000381469725
		 89 14.850000381469725 90 14.850000381469725 91 14.850000381469725 92 14.850000381469725
		 93 14.850000381469725 94 14.850000381469725 95 14.850000381469725 96 14.850000381469725
		 97 14.850000381469725 98 14.850000381469725 99 14.850000381469725 100 14.850000381469725
		 101 14.850000381469725 102 14.850000381469725 103 14.850000381469725 104 14.850000381469725
		 105 14.850000381469725 106 14.850000381469725 107 14.850000381469725 108 14.850000381469725
		 109 14.850000381469725 110 14.850000381469725 111 14.850000381469725 112 14.850000381469725
		 113 14.850000381469725 114 14.850000381469725 115 14.850000381469725 116 14.850000381469725
		 117 14.850000381469725 118 14.850000381469725 119 14.850000381469725 120 14.850000381469725
		 121 14.850000381469725 122 14.850000381469725 123 14.850000381469725 127 14.850000381469725
		 128 14.850000381469725 129 14.850000381469725 130 14.850000381469725 131 14.850000381469725
		 132 14.850000381469725 133 14.850000381469725 134 14.850000381469725 135 14.850000381469725
		 136 14.850000381469725 137 14.850000381469725 138 14.850000381469725 139 14.850000381469725
		 140 14.850000381469725 141 14.850000381469725 142 14.850000381469725 143 14.850000381469725
		 144 14.850000381469725 145 14.850000381469725 146 14.850000381469725 147 14.850000381469725
		 148 14.850000381469725 149 14.850000381469725 150 14.850000381469725 151 14.850000381469725
		 152 14.850000381469725 153 14.850000381469725 154 14.850000381469725 155 14.850000381469725
		 156 14.850000381469725 157 14.850000381469725 158 14.850000381469725 159 14.850000381469725
		 160 14.850000381469725 161 14.850000381469725 162 14.850000381469725 163 14.850000381469725
		 164 14.850000381469725 165 14.850000381469725 166 14.850000381469725 167 14.850000381469725
		 168 14.850000381469725 169 14.850000381469725 170 14.850000381469725 171 14.850000381469725
		 172 14.850000381469725 173 14.850000381469725 174 14.850000381469725 175 14.850000381469725;
createNode animCurveTA -n "J_chest_rotateX";
	rename -uid "194B2802-488E-0D46-C161-ED8D90966632";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.4800000190734863 2 4.4800000190734863
		 3 4.4800000190734863 4 4.4800000190734863 5 4.4800000190734863 6 4.4800000190734863
		 7 4.4800000190734863 8 4.4800000190734863 9 4.4800000190734863 10 4.4800000190734863
		 11 4.4800000190734863 12 4.4611041399435214 13 4.1779802701303046 14 3.7469727527803318
		 15 3.5199999809265137 16 3.5199999809265137 17 3.5199999809265137 18 3.5199999809265137
		 19 3.5199999809265137 20 3.5199999809265137 21 3.5199999809265137 22 3.5199999809265137
		 23 3.5199999809265137 24 3.5199999809265137 25 3.5199999809265137 26 3.5199999809265137
		 27 3.5199999809265137 28 3.5199999809265137 29 3.5199999809265137 30 3.5199999809265137
		 31 3.5199999809265137 32 3.5199999809265137 33 3.5199999809265137 34 3.5199999809265137
		 38 4.4800000190734863 39 4.4800000190734863 40 4.4800000190734863 41 4.4800000190734863
		 42 4.4800000190734863 43 4.4800000190734863 44 4.4800000190734863 45 4.4800000190734863
		 46 4.4800000190734863 47 4.4139999771118115 48 4.114229641958147 49 3.7213125389205994
		 50 3.5199999809265137 51 3.5199999809265137 52 3.5199999809265137 53 3.5199999809265137
		 54 3.5199999809265137 55 3.5199999809265137 56 3.5199999809265137 57 3.5199999809265137
		 58 3.5199999809265137 59 3.5199999809265137 60 3.5199999809265137 61 3.5199999809265137
		 62 3.5199999809265137 63 3.5199999809265137 64 3.5199999809265137 65 3.5199999809265137
		 66 3.5199999809265137 67 3.5199999809265137 68 3.5199999809265137 69 3.5199999809265137
		 70 3.5199999809265137 71 3.5199999809265137 72 3.5199999809265137 73 3.5199999809265137
		 74 3.5199999809265137 75 3.5199999809265137 76 3.5199999809265137 80 4.4800000190734863
		 81 4.4800000190734863 82 4.4800000190734863 83 4.4800000190734863 84 4.4800000190734863
		 85 4.4800000190734863 86 4.4800000190734863 87 4.4800000190734863 88 4.4800000190734863
		 89 4.4800000190734863 90 4.4800000190734863 91 4.4800000190734863 92 4.4800000190734863
		 93 4.4800000190734863 94 4.4800000190734863 95 4.4800000190734863 96 4.3211283696346472
		 97 3.9587991166682448 98 3.6427070742476495 99 3.5199999809265137 100 3.5199999809265137
		 101 3.5199999809265137 102 3.5199999809265137 103 3.5199999809265137 104 3.5199999809265137
		 105 3.5199999809265137 106 3.5199999809265137 107 3.5199999809265137 108 3.5199999809265137
		 109 3.5199999809265137 110 3.5199999809265137 111 3.5199999809265137 112 3.5199999809265137
		 113 3.5199999809265137 114 3.5199999809265137 115 3.5199999809265137 116 3.5199999809265137
		 117 3.5199999809265137 118 3.5199999809265137 119 3.5199999809265137 120 3.5199999809265137
		 121 3.5199999809265137 122 3.5199999809265137 123 3.5199999809265137 127 4.4800000190734863
		 128 4.4800000190734863 129 4.4800000190734863 130 4.4800000190734863 131 4.4800000190734863
		 132 4.4800000190734863 133 4.4536796527665059 134 4.3171748389289526 135 4.0741409553404866
		 136 3.802094655803264 137 3.5880449660852181 138 3.5199999809265137 139 3.5199999809265137
		 140 3.5199999809265137 141 3.5199999809265137 142 3.5199999809265137 143 3.5199999809265137
		 144 3.5199999809265137 145 3.5199999809265137 146 3.5199999809265137 147 3.5199999809265137
		 148 3.5199999809265137 149 3.5199999809265137 150 3.5199999809265137 151 3.5199999809265137
		 152 3.5199999809265137 153 3.5199999809265137 154 3.5199999809265137 155 3.5199999809265137
		 156 3.5199999809265137 157 3.5199999809265137 158 3.5199999809265137 159 3.5199999809265137
		 160 3.5199999809265137 161 3.5199999809265137 162 3.5199999809265137 163 3.5199999809265137
		 164 3.5199999809265137 165 3.5199999809265137 166 3.5199999809265137 167 3.5199999809265137
		 168 3.5199999809265137 169 3.5199999809265137 170 3.5199999809265137 171 3.5199999809265137
		 172 3.5199999809265137 173 3.5199999809265137 174 3.5199999809265137 175 3.5199999809265137;
createNode animCurveTA -n "J_clavicle_L_rotateY";
	rename -uid "5DDA3758-4854-D47E-1FE3-7DB44A7ECEB7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.59584397077560425 2 -0.54775359755632791
		 3 -0.40554648183446157 4 -0.16979579902117434 5 0.17084579356266752 6 0.63262747572469458
		 7 1.1545572334560559 8 1.6228829936981255 9 1.952174116062114 10 2.1396826183397497
		 11 2.2496380779106606 12 2.346945032467036 13 2.4428072048723681 14 2.5078576023420505
		 15 2.5331668853759766 16 2.0261921751307672 17 1.1391806403489675 18 0.71051515924930486
		 19 1.083888301121041 20 1.8952589618690874 21 2.9428229009069033 22 3.9464540161952475
		 23 4.6584991293699582 24 4.8088111877441406 25 4.8088111877441406 26 4.8088111877441406
		 27 4.8088111877441406 28 4.8088111877441406 29 4.8088111877441406 30 4.8088111877441406
		 31 4.8088111877441406 32 4.8088111877441406 33 4.8088111877441406 34 4.8088111877441406
		 38 -0.88029950857162476 39 -1.8017951054606498 40 -2.5087545660320569 41 -2.9897890615463378
		 42 -3.2365273772080725 43 -3.186634920254555 44 -2.7537999983076906 45 -2.1076330824482272
		 46 -1.6001206668035952 47 -1.449210524559021 48 -1.449210524559021 49 -1.449210524559021
		 50 -1.4473992160487561 51 -0.69833004344891159 52 0.6998746968485734 53 1.8779591321944964
		 54 2.1789169646773132 55 1.4129311229644972 56 0.68420594930648804 57 0.99559404606279123
		 58 1.6962116334643071 59 2.5238583832979367 60 3.1515646375490523 61 3.5867548569635601
		 62 4.0051584710811543 63 4.3632236547853349 64 4.6388004484803176 65 4.7827202983261365
		 66 4.8088111877441406 67 4.8088111877441406 68 4.8088111877441406 69 4.8088111877441406
		 70 4.8088111877441406 71 4.8088111877441406 72 4.8088111877441406 73 4.8088111877441406
		 74 4.8088111877441406 75 4.8088111877441406 76 4.8088111877441406 80 1.3953448534011843
		 81 0.59237233573030368 82 -0.41375540338828887 83 -1.1963985316754508 84 -1.4333504549637934
		 85 -1.3406286080330569 86 -1.1312775634026357 87 -0.79077021167138994 88 -0.23468443856720991
		 89 0.75593195391892443 90 1.851510974608584 91 2.3756340503692615 92 2.2266539874996254
		 93 1.9079457193038341 94 1.5186162067952205 95 1.1509048932371122 96 0.76237102580401594
		 97 0.33221246355124323 98 0.017590626039727247 99 -0.033626095298375402 100 0.33429930438089211
		 101 0.97499465372587968 102 1.588774561882019 103 2.5026590911514655 104 3.4161222714234225
		 105 3.8044937350144794 106 3.677693704815844 107 3.402189618502546 108 3.0437867419716653
		 109 2.6970609821892064 110 2.4487378764339001 111 2.3909392356872559 112 2.3909392356872559
		 113 2.3909392356872559 114 2.3909392356872559 115 2.3909392356872559 116 2.3909392356872559
		 117 2.3909392356872559 118 2.3909392356872559 119 2.3909392356872559 120 2.3909392356872559
		 121 2.3909392356872559 122 2.3909392356872559 123 2.3909392356872559 127 -1.449210524559021
		 128 -1.449210524559021 129 -1.449210524559021 130 -1.449210524559021 131 -1.449210524559021
		 132 -1.449210524559021 133 -1.449210524559021 134 -1.449210524559021 135 -1.449210524559021
		 136 -1.449210524559021 137 -1.449210524559021 138 -1.3555736708559327 139 -0.64483020277699576
		 140 0.59687446784968012 141 1.7874067859048015 142 2.3644976142031275 143 1.8784204122381711
		 144 0.76625625751155402 145 -0.4191919827752818 146 -1.2127664674695462 147 -1.1846723902418923
		 148 -0.26493455391705878 149 1.0040163278167156 150 1.9664960408925274 151 2.1103887437219329
		 152 1.3852425029626048 153 0.68420594930648804 154 1.4052430824997364 155 2.6190201325891103
		 156 3.0957672207706235 157 3.0431042806633903 158 2.9279687640285785 159 2.7796640471130809
		 160 2.6220020946698046 161 2.487441687748142 162 2.4045573796504218 163 2.3909392356872559
		 164 2.3909392356872559 165 2.3909392356872559 166 2.3909392356872559 167 2.3909392356872559
		 168 2.3909392356872559 169 2.3909392356872559 170 2.3909392356872559 171 2.3909392356872559
		 172 2.3909392356872559 173 2.3909392356872559 174 2.3909392356872559 175 2.3909392356872559;
createNode animCurveTA -n "J_clavicle_L_rotateZ";
	rename -uid "6AFD05AB-42ED-9420-D0AE-3FB77B63CABB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.8600000143051147 2 1.8600000143051147
		 3 1.8600000143051147 4 1.8600000143051147 5 1.8600000143051147 6 1.8600000143051147
		 7 1.8600000143051147 8 1.8600000143051147 9 1.8600000143051147 10 1.8600000143051147
		 11 1.8600000143051147 12 1.8708686527704046 13 2.0337174551018591 14 2.2816269060239489
		 15 2.4121782779693604 16 2.2607741578279126 17 1.9958747564091952 18 1.8600000143051147
		 19 1.8600000143051147 20 1.8600000143051147 21 1.8600000143051147 22 1.8600000143051147
		 23 1.8600000143051147 24 1.8600000143051147 25 1.8600000143051147 26 1.8600000143051147
		 27 1.8600000143051147 28 1.8600000143051147 29 1.8600000143051147 30 1.8600000143051147
		 31 1.8600000143051147 32 1.8600000143051147 33 1.8600000143051147 34 1.8600000143051147
		 38 2.0440595149993896 39 2.0234036064384138 40 1.9734576288889463 41 1.9147466588020305
		 42 1.8720563790003462 43 1.8600000143051147 44 1.8600000143051147 45 1.8600000143051147
		 46 1.8600000143051147 47 1.8600000143051147 48 1.8600000143051147 49 1.8600000143051147
		 50 1.8600000143051147 51 1.8600000143051147 52 1.8600000143051147 53 1.8600000143051147
		 54 1.8600000143051147 55 1.8600000143051147 56 1.8600000143051147 57 2.0650039950222885
		 58 2.5002939629939935 59 2.9511798793624942 60 3.1397533441327896 61 3.0130765285467556
		 62 2.747017889904714 63 2.4065243206273452 64 2.0885206145869115 65 1.8973878263598507
		 66 1.8600000143051147 67 1.8600000143051147 68 1.8600000143051147 69 1.8600000143051147
		 70 1.8600000143051147 71 1.8600000143051147 72 1.8600000143051147 73 1.8600000143051147
		 74 1.8600000143051147 75 1.8600000143051147 76 1.8600000143051147 80 1.8600000143051147
		 81 1.8600000143051147 82 1.8600000143051147 83 1.8600000143051147 84 1.8652916409551696
		 85 1.9033465509658989 86 2.0116891870072453 87 2.2285538752711505 88 2.6584633660667043
		 89 3.4913579540833317 90 4.4300986382627503 91 4.870202803611754 92 4.3511791298740157
		 93 3.3563854338136601 94 2.3852011182414401 95 1.894449342951334 96 1.8600000143051147
		 97 1.8600000143051147 98 1.8600000143051147 99 1.8600000143051147 100 1.8600000143051147
		 101 1.8600000143051147 102 1.8600000143051147 103 2.1637754206122053 104 2.6926029178275046
		 105 2.9575836000637126 106 2.8591271422782092 107 2.6452062655459243 108 2.3669168688128797
		 109 2.097694476923972 110 1.9048789545336109 111 1.8600000143051147 112 1.8600000143051147
		 113 1.8600000143051147 114 1.8600000143051147 115 1.8600000143051147 116 1.8600000143051147
		 117 1.8600000143051147 118 1.8600000143051147 119 1.8600000143051147 120 1.8600000143051147
		 121 1.8600000143051147 122 1.8600000143051147 123 1.8600000143051147 127 1.8600000143051147
		 128 1.8600000143051147 129 1.8600000143051147 130 1.8600000143051147 131 1.8600000143051147
		 132 1.8600000143051147 133 1.8600000143051147 134 1.8600000143051147 135 1.8600000143051147
		 136 1.8600000143051147 137 1.8600000143051147 138 1.8600000143051147 139 1.8600000143051147
		 140 1.8600000143051147 141 1.8600000143051147 142 1.8600000143051147 143 1.8600000143051147
		 144 1.8600000143051147 145 1.8600000143051147 146 1.8600000143051147 147 1.8600000143051147
		 148 1.8600000143051147 149 1.8600000143051147 150 1.8600000143051147 151 1.8600000143051147
		 152 1.8600000143051147 153 1.8600000143051147 154 2.2442204650900042 155 2.8910081115758408
		 156 3.1369826402656074 157 3.0415695829810168 158 2.8329713130887217 159 2.5642778982921515
		 160 2.278631643008199 161 2.0348399038894169 162 1.8846729272561427 163 1.8600000143051147
		 164 1.8600000143051147 165 1.8600000143051147 166 1.8600000143051147 167 1.8600000143051147
		 168 1.8600000143051147 169 1.8600000143051147 170 1.8600000143051147 171 1.8600000143051147
		 172 1.8600000143051147 173 1.8600000143051147 174 1.8600000143051147 175 1.8600000143051147;
createNode animCurveTA -n "J_clavicle_R_rotateY";
	rename -uid "8FECEF92-44FE-6DD8-00BF-5E986F23092F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.59584397077560425 2 0.25208999630707218
		 3 -0.4851077478061111 4 -1.125443828067161 5 -1.2109457303539546 6 -0.77825339522744275
		 7 -0.14923484419777508 8 0.30785006439686108 9 0.29816446536023633 10 -0.19819862456819701
		 11 -0.88665608545372854 12 -1.4508244644743897 13 -1.8926841276734987 14 -2.2424592681514963
		 15 -2.3909392356872559 16 -2.3909392356872559 17 -2.3909392356872559 18 -2.3909392356872559
		 19 -2.3909392356872559 20 -2.3909392356872559 21 -2.3909392356872559 22 -2.3909392356872559
		 23 -2.3909392356872559 24 -2.3909392356872559 25 -2.3909392356872559 26 -2.3909392356872559
		 27 -2.3909392356872559 28 -2.3909392356872559 29 -2.3909392356872559 30 -2.3909392356872559
		 31 -2.3909392356872559 32 -2.3909392356872559 33 -2.3909392356872559 34 -2.3909392356872559
		 38 0.59584397077560425 39 0.71479347872277887 40 0.7870501019688082 41 0.82243807554245063
		 42 0.83358265429735179 43 0.7374330433018933 44 0.32551325860452535 45 -0.33578536180816543
		 46 -0.99058844027269344 47 -1.4241174411773754 48 -1.6650994631280154 49 -1.7901902059736343
		 50 -1.8274724135015668 51 -1.7262468262600574 52 -1.5373002918119436 53 -1.3780996441841158
		 54 -1.4339636070071493 55 -1.9972659212824815 56 -2.5331668853759766 57 -2.0353001810267943
		 58 -0.97816750665404628 59 0.11684124644201548 60 0.57576174932475688 61 0.28210208694969824
		 62 -0.33467067461444949 63 -1.1239964299075962 64 -1.861186888288656 65 -2.3042674785821995
		 66 -2.3909392356872559 67 -2.3909392356872559 68 -2.3909392356872559 69 -2.3909392356872559
		 70 -2.3909392356872559 71 -2.3909392356872559 72 -2.3909392356872559 73 -2.3909392356872559
		 74 -2.3909392356872559 75 -2.3909392356872559 76 -2.3909392356872559 80 -1.3953448534011843
		 81 -1.3480473907391235 82 -1.3244375581900989 83 -1.3166182569703277 84 -1.3376762519101721
		 85 -1.4445639250414353 86 -1.6178476791803598 87 -1.7763227127157903 88 -1.7152707950666559
		 89 -0.95518717266507491 90 0.15245126720120517 91 0.71907007694244174 92 0.27994937731138009
		 93 -0.56169767808682369 94 -1.3833698242115826 95 -1.7985712594204384 96 -1.8277171850204468
		 97 -1.8277171850204468 98 -1.8277171850204468 99 -1.8485173597871032 100 -1.972588440870644
		 101 -2.1875241575212612 102 -2.3909392356872559 103 -2.6850231431686069 104 -2.9760856893161884
		 105 -3.0977163874616425 106 -3.0343165493628796 107 -2.8965643078856114 108 -2.7173629586603365
		 109 -2.5440000694949587 110 -2.4198384368512884 111 -2.3909392356872559 112 -2.3909392356872559
		 113 -2.3909392356872559 114 -2.3909392356872559 115 -2.3909392356872559 116 -2.3909392356872559
		 117 -2.3909392356872559 118 -2.3909392356872559 119 -2.3909392356872559 120 -2.3909392356872559
		 121 -2.3909392356872559 122 -2.3909392356872559 123 -2.3909392356872559 127 0.59584397077560425
		 128 1.0153748242329224 129 1.3472508559822374 130 1.5922386393429939 131 1.754113086938905
		 132 1.8377118552174105 133 1.771790576219348 134 1.3203972626413758 135 0.51673369863895902
		 136 -0.38286805415262515 137 -1.0906866708124399 138 -1.315697193145752 139 -1.315697193145752
		 140 -1.315697193145752 141 -1.315697193145752 142 -1.315697193145752 143 -1.0474239040506823
		 144 -0.45257519843037808 145 0.18147001407220378 146 0.60591883086793863 147 0.63101603650083038
		 148 0.23659292717871813 149 -0.43867470175665763 150 -1.2480166013967431 151 -2.3046726453568973
		 152 -3.7419991133892139 153 -4.8088111877441406 154 -4.0877741841339246 155 -2.8739970640661632
		 156 -2.3909392356872559 157 -2.3909392356872559 158 -2.3909392356872559 159 -2.3909392356872559
		 160 -2.3909392356872559 161 -2.3909392356872559 162 -2.3909392356872559 163 -2.3909392356872559
		 164 -2.3909392356872559 165 -2.3909392356872559 166 -2.3909392356872559 167 -2.3909392356872559
		 168 -2.3909392356872559 169 -2.3909392356872559 170 -2.3909392356872559 171 -2.3909392356872559
		 172 -2.3909392356872559 173 -2.3909392356872559 174 -2.3909392356872559 175 -2.3909392356872559;
createNode animCurveTA -n "J_clavicle_R_rotateZ";
	rename -uid "2BD16F39-40E6-C61F-5038-A9890A3544F8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.8600000143051147 2 -1.8600000143051147
		 3 -1.8600000143051147 4 -1.8600000143051147 5 -1.8985417718620217 6 -2.0577445710131124
		 7 -2.2891827342307551 8 -2.4573604717254649 9 -2.4407324809573945 10 -2.2223640527082633
		 11 -1.9662842510052672 12 -1.8600000143051147 13 -1.8600000143051147 14 -1.8600000143051147
		 15 -1.8600000143051147 16 -1.8600000143051147 17 -1.8600000143051147 18 -1.8600000143051147
		 19 -1.8600000143051147 20 -1.8600000143051147 21 -1.8600000143051147 22 -1.8600000143051147
		 23 -1.8600000143051147 24 -1.8600000143051147 25 -1.8600000143051147 26 -1.8600000143051147
		 27 -1.8600000143051147 28 -1.8600000143051147 29 -1.8600000143051147 30 -1.8600000143051147
		 31 -1.8600000143051147 32 -1.8600000143051147 33 -1.8600000143051147 34 -1.8600000143051147
		 38 -1.8600000143051147 39 -1.8600000143051147 40 -1.8600000143051147 41 -1.8600000143051147
		 42 -1.8600000143051147 43 -1.8600000143051147 44 -1.8600000143051147 45 -1.8600000143051147
		 46 -1.8600000143051147 47 -1.8600000143051147 48 -1.8600000143051147 49 -1.8600000143051147
		 50 -1.8600000143051147 51 -1.8600000143051147 52 -1.8600000143051147 53 -1.8600000143051147
		 54 -1.913639237830836 55 -2.169122594840653 56 -2.4121782779693604 57 -2.3243195350545247
		 58 -2.1377667382440602 59 -1.9445299243835732 60 -1.8600000143051147 61 -1.8600000143051147
		 62 -1.8600000143051147 63 -1.8600000143051147 64 -1.8600000143051147 65 -1.8600000143051147
		 66 -1.8600000143051147 67 -1.8600000143051147 68 -1.8600000143051147 69 -1.8600000143051147
		 70 -1.8600000143051147 71 -1.8600000143051147 72 -1.8600000143051147 73 -1.8600000143051147
		 74 -1.8600000143051147 75 -1.8600000143051147 76 -1.8600000143051147 80 -1.8600000143051147
		 81 -1.8600000143051147 82 -1.8600000143051147 83 -1.8600000143051147 84 -1.8600000143051147
		 85 -1.8600000143051147 86 -1.8600000143051147 87 -1.8600000143051147 88 -2.0278317739809788
		 89 -3.1622938244603986 90 -4.8154984769199283 91 -5.6612050294876068 92 -5.0057957573770251
		 93 -3.7495962241881129 94 -2.5232102166639008 95 -1.9035017309974998 96 -1.8600000143051147
		 97 -1.8600000143051147 98 -1.8600000143051147 99 -1.8600000143051147 100 -1.8600000143051147
		 101 -1.8600000143051147 102 -1.8600000143051147 103 -2.2144046503329609 104 -2.8313700796965731
		 105 -3.1405140841356944 106 -3.0256481778302331 107 -2.7760737780044669 108 -2.4514030009299312
		 109 -2.1373103334757704 110 -1.9123587450263408 111 -1.8600000143051147 112 -1.8600000143051147
		 113 -1.8600000143051147 114 -1.8600000143051147 115 -1.8600000143051147 116 -1.8600000143051147
		 117 -1.8600000143051147 118 -1.8600000143051147 119 -1.8600000143051147 120 -1.8600000143051147
		 121 -1.8600000143051147 122 -1.8600000143051147 123 -1.8600000143051147 127 -1.8600000143051147
		 128 -1.8600000143051147 129 -1.8600000143051147 130 -1.8600000143051147 131 -1.8600000143051147
		 132 -1.8600000143051147 133 -1.8600000143051147 134 -1.8600000143051147 135 -1.8600000143051147
		 136 -1.8600000143051147 137 -1.8600000143051147 138 -1.8600000143051147 139 -1.8600000143051147
		 140 -1.8600000143051147 141 -1.8600000143051147 142 -1.8600000143051147 143 -2.3605137705632457
		 144 -3.4703149667870652 145 -4.6532444189166293 146 -5.445132871020216 147 -5.4142933502935042
		 148 -4.4867568417805979 149 -3.207046448461266 150 -2.2364058743945012 151 -1.8600000143051147
		 152 -1.8600000143051147 153 -1.8600000143051147 154 -1.8600000143051147 155 -1.8600000143051147
		 156 -1.8600000143051147 157 -1.8600000143051147 158 -1.8600000143051147 159 -1.8600000143051147
		 160 -1.8600000143051147 161 -1.8600000143051147 162 -1.8600000143051147 163 -1.8600000143051147
		 164 -1.8600000143051147 165 -1.8600000143051147 166 -1.8600000143051147 167 -1.8600000143051147
		 168 -1.8600000143051147 169 -1.8600000143051147 170 -1.8600000143051147 171 -1.8600000143051147
		 172 -1.8600000143051147 173 -1.8600000143051147 174 -1.8600000143051147 175 -1.8600000143051147;
createNode animCurveTA -n "J_elbowCushion_L_rotateX";
	rename -uid "81F96449-4690-BACC-FD4A-329F22AE10AF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -24.935148239135742 2 -25.886271860239457
		 3 -27.287290979764872 4 -29.077319249014515 5 -31.337312630345199 6 -33.977777200937304
		 7 -36.465272629838474 8 -38.327685516357434 9 -38.363446077012696 10 -33.90462774584266
		 11 -26.101502607468799 12 -22.120316083183013 13 -24.552491034030837 14 -28.033765337301741
		 15 -30.672657012939453 16 -31.601638902479301 17 -30.171486304341514 18 -29.245061161041253
		 19 -31.024629847473062 20 -33.419760643981753 21 -34.912713516827331 22 -34.931529411964689
		 23 -34.200971832080754 24 -33.961544036865234 25 -33.961544036865234 26 -33.961544036865234
		 27 -33.961544036865234 28 -33.961544036865234 29 -33.961544036865234 30 -33.961544036865234
		 31 -33.961544036865234 32 -33.961544036865234 33 -33.961544036865234 34 -33.961544036865234
		 38 -26.526294708251953 39 -19.19415358418998 40 -10.761103613616298 41 -0.13800580501518159
		 42 6.5291504859924316 43 6.5291504859924316 44 6.5291504859924316 45 -4.1710404883402621
		 46 -9.9535290354259782 47 -11.078749275207503 48 -10.007062076286349 49 -8.5020846070877685
		 50 -7.6936366958676743 51 -14.361902544965849 52 -20.382479252627018 53 -21.441975708007838
		 54 -21.800009603091691 55 -26.014257946549382 56 -29.079902648925785 57 -33.057745417925652
		 58 -37.491525751814535 59 -40.881820608985727 60 -42.640188120961959 61 -43.635309706434938
		 62 -43.802460929838155 63 -41.752375430666596 64 -37.986459598127524 65 -34.701315636902464
		 66 -33.961544036865234 67 -33.961544036865234 68 -33.961544036865234 69 -33.961544036865234
		 70 -33.961544036865234 71 -33.961544036865234 72 -33.961544036865234 73 -33.961544036865234
		 74 -33.961544036865234 75 -33.961544036865234 76 -33.961544036865234 80 -37.743633270263672
		 81 -33.312655721887587 82 -24.978891504270724 83 -15.500200438774995 84 -12.004675974203657
		 85 -15.111012128815485 86 -19.434913051059617 87 -23.180165859241836 88 -26.286228395848784
		 89 -28.820655246649434 90 -29.329641121298284 91 -28.866932392120368 92 -29.974203591963064
		 93 -31.676256760761831 94 -32.694799102298276 95 -32.747205676171248 96 -31.880078095424711
		 97 -30.150032967896674 98 -28.52664744947878 99 -28.160036126817968 100 -29.744563243916183
		 101 -31.666123072760428 102 -32.139781951904297 103 -28.368911666899482 104 -20.341464433918357
		 105 -15.237601677702441 106 -19.731477339574372 107 -26.968167894852428 108 -32.981168549942325
		 109 -36.166936751060767 110 -37.053250442219436 111 -37.088924407958984 112 -37.088924407958984
		 113 -37.088924407958984 114 -37.088924407958984 115 -37.088924407958984 116 -37.088924407958984
		 117 -37.088924407958984 118 -37.088924407958984 119 -37.088924407958984 120 -37.088924407958984
		 121 -37.088924407958984 122 -37.088924407958984 123 -37.088924407958984 127 -11.306301116943359
		 128 -11.306301116943359 129 -11.306301116943359 130 -11.306301116943359 131 -11.306301116943359
		 132 -11.306301116943359 133 -11.216259699932158 134 -10.741382967293683 135 -9.8645943759496966
		 136 -8.8280867045265996 137 -7.9625921985354671 138 -9.139485919335252 139 -18.148225805588535
		 140 -28.892828857421502 141 -36.17372490164859 142 -38.975887395803475 143 -36.924031534876221
		 144 -30.909383429874492 145 -21.795181235539911 146 -12.25019374614264 147 -9.5549691289060519
		 148 -14.961708495407596 149 -19.663599215969729 150 -20.960791516357542 151 -22.149316107537633
		 152 -26.005740408417299 153 -29.079902648925785 154 -35.426739852636089 155 -41.085417130930949
		 156 -42.525164147151571 157 -42.575634917293272 158 -42.418995067319081 159 -41.743055955690586
		 160 -40.36718337590996 161 -38.641047035771997 162 -37.326997871042117 163 -37.088924407958984
		 164 -37.088924407958984 165 -37.088924407958984 166 -37.088924407958984 167 -37.088924407958984
		 168 -37.088924407958984 169 -37.088924407958984 170 -37.088924407958984 171 -37.088924407958984
		 172 -37.088924407958984 173 -37.088924407958984 174 -37.088924407958984 175 -37.088924407958984;
createNode animCurveTA -n "J_elbowCushion_L_rotateY";
	rename -uid "93CE3D52-4363-1B17-964C-7B8CF05B0228";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -15.186893463134766 2 -15.819496995575577
		 3 -16.764678003330602 4 -17.997646010333209 5 -19.600747118846073 6 -21.549116969619504
		 7 -23.483521346870781 8 -25.019681182861341 9 -25.050515208754412 10 -21.52185781656901
		 11 -15.969586491990221 12 -13.353139257421248 13 -14.939442370091115 14 -17.2763204256661
		 15 -19.118143081665039 16 -19.786080987334259 17 -18.764400887975878 18 -18.111832134246821
		 19 -19.372868627514183 20 -21.125973996896324 21 -22.259786228857877 22 -22.274046065601372
		 23 -21.713550793881318 24 -21.531806945800781 25 -21.531806945800781 26 -21.531806945800781
		 27 -21.531806945800781 28 -21.531806945800781 29 -21.531806945800781 30 -21.531806945800781
		 31 -21.531806945800781 32 -21.531806945800781 33 -21.531806945800781 34 -21.531806945800781
		 38 -16.248456954956055 39 -11.497556394911552 40 -6.3474171929120473 41 -0.066789994239580805
		 42 3.8768978118896484 43 3.8768978118896484 44 3.8768978118896484 45 -2.4390136439004615
		 46 -5.8570688118199072 47 -6.5289648246765042 48 -5.8887863554443367 49 -4.9935588092572436
		 50 -4.5145012024642117 51 -8.5186647517792462 52 -12.244037354430318 53 -12.91749120712282
		 54 -13.157103249929417 55 -15.910049375572813 56 -17.996103286743168 57 -20.871939916471135
		 58 -24.347571254571271 59 -27.299277159535208 60 -29.012696160313176 61 -30.083468074584527
		 62 -30.267852202032689 63 -28.148573407895633 64 -24.741576630047263 65 -22.098421162804797
		 66 -21.531806945800781 67 -21.531806945800781 68 -21.531806945800781 69 -21.531806945800781
		 70 -21.531806945800781 71 -21.531806945800781 72 -21.531806945800781 73 -21.531806945800781
		 74 -21.531806945800781 75 -21.531806945800781 76 -21.531806945800781 80 -24.525228500366211
		 81 -21.06045909513351 82 -15.24789856687616 83 -9.2152677494509394 84 -7.085496460072874
		 85 -8.9720372068728675 86 -11.649695511425938 87 -14.037695132129022 88 -16.092139721422729
		 89 -17.818272942528406 90 -18.170306177815618 91 -17.848174285888678 92 -18.625225181585265
		 93 -19.842265116526953 94 -20.585351889976849 95 -20.623643108460367 96 -19.988160686006324
		 97 -18.74860948891866 98 -17.612873336519492 99 -17.361447704178939 100 -18.464993219781039
		 101 -19.832544711998516 102 -20.17717170715332 103 -17.528137529212721 104 -12.239897567961593
		 105 -9.0451955787199143 106 -11.841927838521409 107 -16.560048555756119 108 -20.810689336877292
		 109 -23.244805043525457 110 -23.956795392662496 111 -23.985843658447266 112 -23.985843658447266
		 113 -23.985843658447266 114 -23.985843658447266 115 -23.985843658447266 116 -23.985843658447266
		 117 -23.985843658447266 118 -23.985843658447266 119 -23.985843658447266 120 -23.985843658447266
		 121 -23.985843658447266 122 -23.985843658447266 123 -23.985843658447266 127 -6.6652340888977051
		 128 -6.6652340888977051 129 -6.6652340888977051 130 -6.6652340888977051 131 -6.6652340888977051
		 132 -6.6652340888977051 133 -6.6112818473283488 134 -6.327084372656695 135 -5.8036509180348519
		 136 -5.1869286738633926 137 -4.6735929936139993 138 -5.3799491648916424 139 -10.895137010301488
		 140 -17.940989440917715 141 -23.287895485004594 142 -25.572331261016757 143 -23.872535923072331
		 144 -19.342797583028659 145 -13.198545192808675 146 -7.2514064670258573 147 -5.6238464783767448
		 148 -8.8956834854324907 149 -11.792318847574737 150 -12.610336026579752 151 -13.383618454106106
		 152 -15.906117084164995 153 -17.996103286743168 154 -22.715006712595663 155 -27.4976614972913
		 156 -28.890936621188303 157 -28.942832763984082 158 -28.78271754751318 159 -28.109350616733234
		 160 -26.810464717125338 161 -25.285985401735037 162 -24.180939694115917 163 -23.985843658447266
		 164 -23.985843658447266 165 -23.985843658447266 166 -23.985843658447266 167 -23.985843658447266
		 168 -23.985843658447266 169 -23.985843658447266 170 -23.985843658447266 171 -23.985843658447266
		 172 -23.985843658447266 173 -23.985843658447266 174 -23.985843658447266 175 -23.985843658447266;
createNode animCurveTA -n "J_elbowCushion_L_rotateZ";
	rename -uid "9B3EE390-424F-E51A-03D6-09954A4194FD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.2869572639465332 2 -3.6044821498312931
		 3 -4.1131963812806074 4 -4.8409164017714801 5 -5.9029607275655369 6 -7.3806417029031879
		 7 -9.0943410289442159 8 -10.677465393066424 9 -10.712640023549806 10 -7.4289895850764109
		 11 -3.697708669086885 12 -2.4665605070469101 13 -3.1809688911480301 14 -4.4089274046737241
		 15 -5.5560083389282227 16 -6.0203478784986943 17 -5.3260181127762225 18 -4.904927104949949
		 19 -5.7370840900443199 20 -7.0320783652602419 21 -7.9705575077014643 22 -7.9822810878257044
		 23 -7.5045965169968243 24 -7.3544049263000488 25 -7.3544049263000488 26 -7.3544049263000488
		 27 -7.3544049263000488 28 -7.3544049263000488 29 -7.3544049263000488 30 -7.3544049263000488
		 31 -7.3544049263000488 32 -7.3544049263000488 33 -7.3544049263000488 34 -7.3544049263000488
		 38 -3.8282134532928467 39 -1.7768259855836253 40 -0.50651226738263921 41 0.032700739186262352
		 42 0.12367136776447296 43 0.12367136776447296 44 0.12367136776447296 45 -0.034393788159296786
		 46 -0.3807498316967376 47 -0.48890273451804955 48 -0.38468643319203422 49 -0.25781291898685366
		 50 -0.19982099346268428 51 -0.93007512492775557 52 -2.033105881525525 53 -2.2886151218414374
		 54 -2.413042252448153 55 -3.6638580844559501 56 -4.8317379951477051 57 -6.8721417732148753
		 58 -10.028767504805602 59 -13.486873181656982 60 -16.000345214467394 61 -17.864921567041101
		 62 -18.198770969231902 63 -14.736338191528596 64 -10.400818654201316 65 -7.8350229972874779
		 66 -7.3544049263000488 67 -7.3544049263000488 68 -7.3544049263000488 69 -7.3544049263000488
		 70 -7.3544049263000488 71 -7.3544049263000488 72 -7.3544049263000488 73 -7.3544049263000488
		 74 -7.3544049263000488 75 -7.3544049263000488 76 -7.3544049263000488 80 -10.135937690734863
		 81 -7.0143446739463657 82 -3.4024842826170665 83 -1.1132783328087703 84 -0.59493318935012829
		 85 -1.0312468484340764 86 -1.8313013427127094 87 -2.7569771971386188 88 -3.7583471934927908
		 89 -4.7286282634972157 90 -4.9399689212078588 91 -4.7413738012313864 92 -5.2356938818279595
		 93 -6.0655894221933009 94 -6.6084553937863424 95 -6.6365645312563508 96 -6.1654027080353258
		 97 -5.3141397507417727 98 -4.6002387032545222 99 -4.4545668726064687 100 -5.1360555015493921
		 101 -6.0528910435948937 102 -6.3023738861083984 103 -4.6095103785639564 104 -2.0938304561600005
		 105 -1.03463498025297 106 -1.9152629145235043 107 -4.0300527752104749 108 -6.8130862531465342
		 109 -8.8662893559559848 110 -9.5530676638074539 111 -9.5820550918579119 112 -9.5820550918579119
		 113 -9.5820550918579119 114 -9.5820550918579119 115 -9.5820550918579119 116 -9.5820550918579119
		 117 -9.5820550918579119 118 -9.5820550918579119 119 -9.5820550918579119 120 -9.5820550918579119
		 121 -9.5820550918579119 122 -9.5820550918579119 123 -9.5820550918579119 127 -0.51268649101257324
		 128 -0.51268649101257324 129 -0.51268649101257324 130 -0.51268649101257324 131 -0.51268649101257324
		 132 -0.51268649101257324 133 -0.50313004537529804 134 -0.45436709156571753 135 -0.37066754012124992
		 136 -0.28232200425543708 137 -0.21752486302308083 138 -0.34727557616926752 139 -1.7360448595135136
		 140 -4.9828077697752411 141 -8.9968438008005851 142 -11.292465364400895 143 -9.5187675808668679
		 144 -5.8428943945565308 145 -2.5581437780728917 146 -0.70592085757410195 147 -0.36715549154151306
		 148 -1.0646203084023789 149 -1.8770133469545676 150 -2.1683612819812743 151 -2.5115463089497378
		 152 -3.66633377975326 153 -4.8317379951477051 154 -8.5116237244942958 155 -13.775502709654781
		 156 -15.79420629838981 157 -15.877789223497819 158 -15.622560118405579 159 -14.596823707273618
		 160 -12.806798998393072 161 -10.971694305016095 162 -9.7798108508213932 163 -9.5820550918579119
		 164 -9.5820550918579119 165 -9.5820550918579119 166 -9.5820550918579119 167 -9.5820550918579119
		 168 -9.5820550918579119 169 -9.5820550918579119 170 -9.5820550918579119 171 -9.5820550918579119
		 172 -9.5820550918579119 173 -9.5820550918579119 174 -9.5820550918579119 175 -9.5820550918579119;
createNode animCurveTA -n "J_elbowCushion_R_rotateX";
	rename -uid "A7541FC4-4897-50B4-FF53-A595911BF63C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -24.935148239135742 2 -26.861095172181432
		 3 -30.359369347173299 4 -32.73092924786102 5 -33.115534751849921 6 -32.507216862440103
		 7 -30.238888480875659 8 -26.922220718383763 9 -25.600975691275529 10 -26.578000587782842
		 11 -28.255420794089641 12 -30.014352690852295 13 -33.512280098846915 14 -36.35378654402129
		 15 -37.088924407958984 16 -37.088924407958984 17 -37.088924407958984 18 -37.088924407958984
		 19 -37.088924407958984 20 -37.088924407958984 21 -37.088924407958984 22 -37.088924407958984
		 23 -37.088924407958984 24 -37.088924407958984 25 -37.088924407958984 26 -37.088924407958984
		 27 -37.088924407958984 28 -37.088924407958984 29 -37.088924407958984 30 -37.088924407958984
		 31 -37.088924407958984 32 -37.088924407958984 33 -37.088924407958984 34 -37.088924407958984
		 38 -24.935148239135742 39 -23.989896315281086 40 -23.14180433175029 41 -22.453914604186991
		 42 -22.003388605753589 43 -22.488959985715184 44 -25.081816793286219 45 -28.784507846961979
		 46 -31.855249835361494 47 -34.080070495605526 48 -36.475027071320355 49 -37.92573434963036
		 50 -38.144193272363559 51 -37.505453742800853 52 -35.579631054300982 53 -33.189667510986382
		 54 -32.310917741567927 55 -33.171443108772948 56 -30.672657012939453 57 -31.065673249736125
		 58 -29.999807561043987 59 -26.042547558132387 60 -23.115745051917543 61 -24.774671117880001
		 62 -28.336008395477467 63 -32.194336918585243 64 -35.239563719447872 65 -36.804727218880934
		 66 -37.088924407958984 67 -37.088924407958984 68 -37.088924407958984 69 -37.088924407958984
		 70 -37.088924407958984 71 -37.088924407958984 72 -37.088924407958984 73 -37.088924407958984
		 74 -37.088924407958984 75 -37.088924407958984 76 -37.088924407958984 80 -37.743633270263672
		 81 -37.046182374824497 82 -35.542006744623187 83 -33.883723614410449 84 -33.531549111671211
		 85 -34.92335881388923 86 -36.98790039042234 87 -38.607963902025801 88 -38.60261952596948
		 89 -34.780052911554193 90 -27.287081549512529 91 -22.380482292175312 92 -26.591506006612271
		 93 -32.903476395385525 94 -37.310725333161997 95 -38.967111148381704 96 -38.922278388535887
		 97 -38.576850204240714 98 -38.267686273678621 99 -38.201179955839294 100 -38.320122131214674
		 101 -37.722066429001977 102 -37.088924407958984 103 -40.077333969758392 104 -42.416233581552682
		 105 -42.521610198069588 106 -42.566685777323592 107 -42.320209102873896 108 -41.262560289292111
		 109 -39.41937412172431 110 -37.584465514883668 111 -37.088924407958984 112 -37.088924407958984
		 113 -37.088924407958984 114 -37.088924407958984 115 -37.088924407958984 116 -37.088924407958984
		 117 -37.088924407958984 118 -37.088924407958984 119 -37.088924407958984 120 -37.088924407958984
		 121 -37.088924407958984 122 -37.088924407958984 123 -37.088924407958984 127 -24.935148239135742
		 128 -22.27406909626341 129 -19.909190478766984 130 -17.953075352931545 131 -16.519808059122727
		 132 -15.71674933631078 133 -16.220116767609667 134 -19.561520513158172 135 -24.445416858488386
		 136 -28.697607794421174 137 -31.317940688449578 138 -32.021530151367188 139 -32.021530151367188
		 140 -32.021530151367188 141 -32.021530151367188 142 -32.021530151367188 143 -32.604793101855691
		 144 -31.720724682950703 145 -27.433088627202309 146 -22.381107792649857 147 -21.464540137602434
		 148 -25.224369112671567 149 -30.576459924301275 150 -35.421231457233333 151 -38.433726825225953
		 152 -38.385850818387532 153 -33.961544036865234 154 -35.678761559457215 155 -37.093141962790988
		 156 -37.088924407958984 157 -37.088924407958984 158 -37.088924407958984 159 -37.088924407958984
		 160 -37.088924407958984 161 -37.088924407958984 162 -37.088924407958984 163 -37.088924407958984
		 164 -37.088924407958984 165 -37.088924407958984 166 -37.088924407958984 167 -37.088924407958984
		 168 -37.088924407958984 169 -37.088924407958984 170 -37.088924407958984 171 -37.088924407958984
		 172 -37.088924407958984 173 -37.088924407958984 174 -37.088924407958984 175 -37.088924407958984;
createNode animCurveTA -n "J_elbowCushion_R_rotateY";
	rename -uid "7CCD7152-4054-A584-7F67-51A885AC1B9E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 15.186893463134766 2 16.477327826156106
		 3 18.901223156218602 4 20.612616960841798 5 20.896900425989614 6 20.447039869427673
		 7 18.813232246361544 8 16.519662216186507 9 15.628778290695074 10 16.284165352048483
		 11 17.425661910553373 12 18.655859342297639 13 21.201431928668654 14 23.392424734037743
		 15 23.985843658447266 16 23.985843658447266 17 23.985843658447266 18 23.985843658447266
		 19 23.985843658447266 20 23.985843658447266 21 23.985843658447266 22 23.985843658447266
		 23 23.985843658447266 24 23.985843658447266 25 23.985843658447266 26 23.985843658447266
		 27 23.985843658447266 28 23.985843658447266 29 23.985843658447266 30 23.985843658447266
		 31 23.985843658447266 32 23.985843658447266 33 23.985843658447266 34 23.985843658447266
		 38 15.186893463134766 39 14.56505090726314 40 14.01221536414964 41 13.567075004577626
		 42 13.277012333710992 43 13.590542523770502 44 15.288756714738238 45 17.791618778981292
		 46 19.973085983591062 47 21.628914489746137 48 23.498519028191726 49 24.678430229926636
		 50 24.860492280369701 51 24.331048798505076 52 22.787656491033189 53 20.954748992919964
		 54 20.304832363031366 55 20.944174037359346 56 19.118143081665039 57 19.399301961683094
		 58 18.646555990426723 59 15.93225000981159 60 13.995339764240626 61 15.084549674579135
		 62 17.481835546485588 63 20.226598841183105 64 22.516099912001238 65 23.755248384001295
		 66 23.985843658447266 67 23.985843658447266 68 23.985843658447266 69 23.985843658447266
		 70 23.985843658447266 71 23.985843658447266 72 23.985843658447266 73 23.985843658447266
		 74 23.985843658447266 75 23.985843658447266 76 23.985843658447266 80 24.525228500366211
		 81 23.951957954929007 82 22.751949135201325 83 21.474074919239982 84 21.20866609049169
		 85 22.272928699785396 86 23.908690067647328 87 25.254140926477856 88 25.257211595845916
		 89 22.209130829173791 90 16.796858244206803 91 13.520762825012222 92 16.318573888032216
		 93 20.779886138484535 94 24.186550911151706 95 25.564289477343451 96 25.524272242995341
		 97 25.227594877708523 98 24.964744016540287 99 24.908694723486089 100 25.009833091059527
		 101 24.507861070519425 102 23.985843658447266 103 26.574717834462842 104 28.784166411524705
		 105 28.887288984814468 106 28.933619494301933 107 28.683105577671608 108 27.647133293079683
		 109 25.963679454959141 110 24.394045274938826 111 23.985843658447266 112 23.985843658447266
		 113 23.985843658447266 114 23.985843658447266 115 23.985843658447266 116 23.985843658447266
		 117 23.985843658447266 118 23.985843658447266 119 23.985843658447266 120 23.985843658447266
		 121 23.985843658447266 122 23.985843658447266 123 23.985843658447266 127 15.186893463134766
		 128 13.451163552001926 129 11.943979184385137 130 10.718651529228222 131 9.8313112386372019
		 132 9.3375848409229292 133 9.6483372576220905 134 11.734948453215452 135 14.877086741058317
		 136 17.736967935732508 137 19.580854807824554 138 20.090826034545898 139 20.090826034545898
		 140 20.090826034545898 141 20.090826034545898 142 20.090826034545898 143 20.518530301366535
		 144 19.882780946536975 145 16.890884672980015 146 13.527975524020379 147 12.935683570262576
		 148 15.404737611013967 149 19.095762711585749 150 22.696944973132979 151 25.108581502504933
		 152 25.106698050862292 153 21.531806945800781 154 22.862194467296419 155 23.989676386284998
		 156 23.985843658447266 157 23.985843658447266 158 23.985843658447266 159 23.985843658447266
		 160 23.985843658447266 161 23.985843658447266 162 23.985843658447266 163 23.985843658447266
		 164 23.985843658447266 165 23.985843658447266 166 23.985843658447266 167 23.985843658447266
		 168 23.985843658447266 169 23.985843658447266 170 23.985843658447266 171 23.985843658447266
		 172 23.985843658447266 173 23.985843658447266 174 23.985843658447266 175 23.985843658447266;
createNode animCurveTA -n "J_elbowCushion_R_rotateZ";
	rename -uid "CA5A1204-477D-17E5-A231-4F8C73D6A6CE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 3.2869572639465332 2 3.9589914979480612
		 3 5.4253713655945992 4 6.6305866692670472 5 6.8472341244413348 6 6.503878063495665
		 7 5.3607885632356354 8 3.984545555114734 9 3.5062681465643601 10 3.849521422779461
		 11 4.4887798549924209 12 5.2613350714724234 13 7.1073152757882641 14 9.0026174237192844
		 15 9.5820550918579119 16 9.5820550918579119 17 9.5820550918579119 18 9.5820550918579119
		 19 9.5820550918579119 20 9.5820550918579119 21 9.5820550918579119 22 9.5820550918579119
		 23 9.5820550918579119 24 9.5820550918579119 25 9.5820550918579119 26 9.5820550918579119
		 27 9.5820550918579119 28 9.5820550918579119 29 9.5820550918579119 30 9.5820550918579119
		 31 9.5820550918579119 32 9.5820550918579119 33 9.5820550918579119 34 9.5820550918579119
		 38 3.2869572639465332 39 2.9925682823238331 40 2.7442770540402059 41 2.5531359434127752
		 42 2.4326195073127757 43 2.5653717185978544 44 3.3492823935033962 45 4.7085294349825952
		 46 6.1617781650128363 47 7.4519760131836303 48 9.1261610310005263 49 10.301233204571611
		 50 10.493426067159277 51 9.9415198120705348 52 8.46022154077877 53 6.8987203693390216
		 54 6.4024694644950761 55 6.8975869169674224 56 5.5560083389282227 57 5.748022852843313
		 58 5.2575080843969291 59 3.6836912422307537 60 2.7369961033132917 61 3.2469651281152743
		 62 4.5235800759481046 63 6.3618942892162655 64 8.2025411913498978 65 9.3539696900637708
		 66 9.5820550918579119 67 9.5820550918579119 68 9.5820550918579119 69 9.5820550918579119
		 70 9.5820550918579119 71 9.5820550918579119 72 9.5820550918579119 73 9.5820550918579119
		 74 9.5820550918579119 75 9.5820550918579119 76 9.5820550918579119 80 10.135937690734863
		 81 9.5504810452197901 82 8.4129582225382382 83 7.309916233580517 84 7.0952100772354996
		 85 7.9939117665846711 86 9.5175226344016739 87 10.927014346025421 88 10.949555182257116
		 89 8.0531953935478082 90 4.2126786989329483 91 2.536516880989081 92 3.9320762563701623
		 93 6.854622497813998 94 9.8319490880695213 95 11.282146295007385 96 11.233045335030873
		 97 10.897431007737202 98 10.60682031209371 99 10.546096600947736 100 10.657932663904583
		 101 10.119101518733187 102 9.5820550918579119 103 12.579073771101978 104 15.636574829069092
		 105 15.788352923873738 106 15.862917981658665 107 15.467516182822433 108 13.936931745409966
		 109 11.762374054321594 110 10.001143056817574 111 9.5820550918579119 112 9.5820550918579119
		 113 9.5820550918579119 114 9.5820550918579119 115 9.5820550918579119 116 9.5820550918579119
		 117 9.5820550918579119 118 9.5820550918579119 119 9.5820550918579119 120 9.5820550918579119
		 121 9.5820550918579119 122 9.5820550918579119 123 9.5820550918579119 127 3.2869572639465332
		 128 2.5046376068251002 129 1.9215362581854232 130 1.5097105825664603 131 1.244165252676531
		 132 1.1078053882039904 133 1.1979317725799636 134 1.8775220132425312 135 3.1729754587366816
		 136 4.6891734259639906 137 5.8746515718650212 138 6.2391161918640137 139 6.2391161918640137
		 140 6.2391161918640137 141 6.2391161918640137 142 6.2391161918640137 143 6.5568253130401901
		 144 6.1144622087969518 145 4.251634134484239 146 2.5583857944878146 147 2.306411345999682
		 148 3.4620993625606564 149 5.6539008796847359 150 8.4614928335279149 151 10.77264607360253
		 152 10.863662838429439 153 7.3544049263000488 154 8.520300587461934 155 9.586861486713909
		 156 9.5820550918579119 157 9.5820550918579119 158 9.5820550918579119 159 9.5820550918579119
		 160 9.5820550918579119 161 9.5820550918579119 162 9.5820550918579119 163 9.5820550918579119
		 164 9.5820550918579119 165 9.5820550918579119 166 9.5820550918579119 167 9.5820550918579119
		 168 9.5820550918579119 169 9.5820550918579119 170 9.5820550918579119 171 9.5820550918579119
		 172 9.5820550918579119 173 9.5820550918579119 174 9.5820550918579119 175 9.5820550918579119;
createNode animCurveTA -n "J_elbow_L_rotateX";
	rename -uid "DE3D5994-4E21-530C-5CFF-F3A7A3ABAD58";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -51.86895751953125 2 -54.335450824395835
		 3 -58.416552910947715 4 -63.873896427050639 5 -70.77803448846565 6 -78.82497920778151
		 7 -86.577232436145749 8 -92.506425598144588 9 -92.3247585070323 10 -78.768563481483625
		 11 -58.225672864636692 12 -47.929102377042909 13 -52.153404715680864 14 -59.347960220325987
		 15 -65.424034118652344 16 -67.932878124755149 17 -64.898886955801771 18 -63.434303581237785
		 19 -68.792322169904295 20 -75.976535417164044 21 -80.974945963986031 22 -81.823577449657037
		 23 -80.350568412106981 24 -79.887382507324219 25 -79.706460369681949 26 -79.185515836681148
		 27 -78.387382507324219 28 -77.408327040325005 29 -76.366437974323432 30 -75.387382507324219
		 31 -74.589249177967289 32 -74.068304644966489 33 -73.887382507324219 34 -73.887382507324219
		 38 -55.511070251464844 39 -39.444566014379788 40 -22.400260411024675 41 -1.7654145622245736
		 42 10.632473883281554 43 9.5905848172799715 44 8.6115293502807617 45 -13.650426942245502
		 46 -25.847128826640336 47 -28.321056289672821 48 -25.955437459627007 49 -22.378278268005765
		 50 -19.94405652535567 51 -32.628065332360435 52 -44.289244954547122 53 -45.608640136718812
		 54 -45.63225675869208 55 -54.533075880003736 56 -61.533542633056634 57 -71.74265895260389
		 58 -84.704736117847261 59 -96.569047551697267 60 -104.36569357277476 61 -109.94290700656407
		 62 -111.70419828290353 63 -103.66211977685406 64 -91.133885263322398 65 -81.861016313373696
		 66 -79.846466417532383 67 -79.525803760943688 68 -78.919227222201442 69 -78.092468781283131
		 70 -77.135120543741209 71 -76.150926045901826 72 -75.246538032956934 73 -74.519960979135035
		 74 -74.049930782222319 75 -73.887382507324219 76 -73.887382507324219 80 -84.671623229980469
		 81 -72.359031564784885 82 -52.565307507101977 83 -32.516783376589757 84 -25.973274015400783
		 85 -33.225600347807571 86 -43.209899351628295 87 -52.182277939718496 88 -59.941663516616785
		 89 -66.444343471078838 90 -68.014653416814625 91 -67.02228546142581 92 -69.592740232916285
		 93 -73.474027221786145 94 -75.51539969451558 95 -74.931104814986782 96 -71.884987152553947
		 97 -66.714623417036549 98 -61.963559927791096 99 -60.378555118040339 100 -63.636290512043168
		 101 -68.03550425525161 102 -69.119026184082031 103 -60.080241768823491 104 -42.374890462222908
		 105 -32.138877924059429 106 -42.512570001906504 107 -59.591151034794748 108 -75.283969928576838
		 109 -84.77412336180916 110 -88.017121937713682 111 -88.54908477105343 112 -88.695915222167969
		 113 -88.54908477105343 114 -88.122966205292812 115 -87.459270979045385 116 -86.622966205292812
		 117 -85.695915222167969 118 -84.768864239043126 119 -83.932559465290552 120 -83.268864239043126
		 121 -82.842745673282508 122 -82.695915222167969 123 -82.695915222167969 127 -22.786005020141602
		 128 -22.873179567863446 129 -23.129636943181971 130 -23.540472775628299 131 -24.081810779948135
		 132 -24.722190359013993 133 -25.24031849380664 134 -24.993815308691651 135 -23.909647346539725
		 136 -22.444667251891445 137 -21.233023949340911 138 -24.053692197223285 139 -43.129381536432909
		 140 -67.396482666014748 141 -86.129809729305919 142 -94.220490583632795 143 -87.558033182111629
		 144 -70.954744525302814 145 -49.145255284638587 146 -28.143527709615377 147 -21.869078065995801
		 148 -32.327923119725398 149 -41.565266949674992 150 -43.814510939295133 151 -46.048472899160579
		 152 -54.426871786854761 153 -61.533542633056634 154 -78.317820078698119 155 -96.525065549587424
		 156 -102.71554645434557 157 -103.70568474654428 158 -103.91464506315305 159 -102.06430152367429
		 160 -97.779856729344971 161 -92.695638768764638 162 -89.111702944078772 163 -88.66240770084336
		 164 -88.66240770084336 165 -88.398821825875231 166 -87.895070837657443 167 -87.195915222167969
		 168 -86.363478024036908 169 -85.471724941408709 170 -84.599892149068779 171 -83.825445816591767
		 172 -83.21719889921998 173 -82.829196804809541 174 -82.695915222167969 175 -82.695915222167969;
createNode animCurveTA -n "J_elbow_L_rotateY";
	rename -uid "A98C2744-4372-480D-435E-8185F5FCAEAC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -30.276308059692383 2 -31.542602774224317
		 3 -33.438874272589743 4 -35.922221333748688 5 -39.172896332212019 6 -43.167811824934873
		 7 -47.206958463117495 8 -50.494460845947295 9 -50.561838814406173 10 -43.13488102528386
		 11 -31.845986605298698 12 -26.615122155204009 13 -29.783024481160201 14 -34.46844265340296
		 15 -38.188510894775391 16 -39.547333773793014 17 -37.472291705540222 18 -36.15152559661864
		 19 -38.707558399190752 20 -42.292883248252942 21 -44.639010464209257 22 -44.668487435305224
		 23 -43.504598805693533 24 -43.128631591796875 25 -43.128631591796875 26 -43.128631591796875
		 27 -43.128631591796875 28 -43.128631591796875 29 -43.128631591796875 30 -43.128631591796875
		 31 -43.128631591796875 32 -43.128631591796875 33 -43.128631591796875 34 -43.128631591796875
		 38 -32.402236938476562 39 -22.918488610745307 40 -12.665517421671781 41 -0.14149105548813579
		 42 7.7143611907958993 43 7.7143611907958993 44 7.7143611907958993 45 -4.8742242423334714
		 46 -11.690525882717374 47 -13.028971214294415 48 -11.753746533999585 49 -9.9698104461722661
		 50 -9.0148135339648263 51 -16.9900490185391 52 -24.404927118035292 53 -25.746549224853549
		 54 -26.226212414748066 55 -31.725766064867344 56 -35.917598724365234 57 -41.781859308742135
		 58 -49.073562425139791 59 -55.574744419273188 60 -59.597807555701337 61 -62.278785720163526
		 62 -62.748051022912342 63 -57.571245197840916 64 -49.904355267115719 65 -44.304540097883809
		 66 -43.128631591796875 67 -43.128631591796875 68 -43.128631591796875 69 -43.128631591796875
		 70 -43.128631591796875 71 -43.128631591796875 72 -43.128631591796875 73 -43.128631591796875
		 74 -43.128631591796875 75 -43.128631591796875 76 -43.128631591796875 80 -49.423473358154297
		 81 -42.165587444540805 82 -30.404785691721141 83 -18.375912709081849 84 -14.137118421019393
		 85 -17.892124341122301 86 -23.221613990494383 87 -27.980629566737537 88 -32.090541455659654
		 89 -35.55980895069662 90 -36.269359975529376 91 -35.619174003601081 92 -37.190500587880209
		 93 -39.663089242798911 94 -41.181050147038761 95 -41.259294345106397 96 -39.959482922310677
		 97 -37.439925513381034 98 -35.144924000577824 99 -34.639042236821169 100 -36.867004103206362
		 101 -39.641909864743518 102 -40.345306396484375 103 -34.983590510787032 104 -24.400113019602845
		 105 -18.037869109207325 106 -23.604914635573241 107 -33.032687629593504 108 -41.65157957563919
		 109 -46.702895906824686 110 -48.208454953550493 111 -48.270236968994141 112 -48.270236968994141
		 113 -48.270236968994141 114 -48.270236968994141 115 -48.270236968994141 116 -48.270236968994141
		 117 -48.270236968994141 118 -48.270236968994141 119 -48.270236968994141 120 -48.270236968994141
		 121 -48.270236968994141 122 -48.270236968994141 123 -48.270236968994141 127 -13.300365447998047
		 128 -13.300365447998047 129 -13.300365447998047 130 -13.300365447998047 131 -13.300365447998047
		 132 -13.300365447998047 133 -13.192918431043209 134 -12.626883240187269 135 -11.584163657205401
		 136 -10.355249521459816 137 -9.3320208806407354 138 -10.738658707085341 139 -21.723588562010974
		 140 -35.837597137450658 141 -46.823265881715159 142 -51.695554775224785 143 -48.046433211326736
		 144 -38.670952299643709 145 -26.314380802080244 146 -14.465394536825823 147 -11.225099332107327
		 148 -17.739889690997536 149 -23.505592436374425 150 -25.134476429895482 151 -26.678265353664461
		 152 -31.718495873950751 153 -35.917598724365234 154 -45.636911677860176 155 -56.038139064990034
		 156 -59.296535670311265 157 -59.422435196320215 158 -59.035512221182266 159 -57.434928960135181
		 160 -54.448165676869337 161 -51.07236445838096 162 -48.686351933057637 163 -48.270236968994141
		 164 -48.270236968994141 165 -48.270236968994141 166 -48.270236968994141 167 -48.270236968994141
		 168 -48.270236968994141 169 -48.270236968994141 170 -48.270236968994141 171 -48.270236968994141
		 172 -48.270236968994141 173 -48.270236968994141 174 -48.270236968994141 175 -48.270236968994141;
createNode animCurveTA -n "J_elbow_L_rotateZ";
	rename -uid "305B9E6C-4D4A-8124-2415-E4B6FC60CEC7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.71473544836044312 2 0.74462899803628735
		 3 0.78939440379428538 4 0.84801902566105269 5 0.92475798178993751 6 1.0190663504174791
		 7 1.1144188701985871 8 1.1920271987915048 9 1.1936177779280512 10 1.0182889548370657
		 11 0.75179097519515781 12 0.62830554210242318 13 0.70309048127169882 14 0.81369955359612123
		 15 0.9015195369720459 16 0.93359738658338198 17 0.88461165282920862 18 0.8534322613477705
		 19 0.91377278637049864 20 0.9984118563834401 21 1.0537971024453432 22 1.0544929160147811
		 23 1.0270169360094328 24 1.0181413888931274 25 1.0181413888931274 26 1.0181413888931274
		 27 1.0181413888931274 28 1.0181413888931274 29 1.0181413888931274 30 1.0181413888931274
		 31 1.0181413888931274 32 1.0181413888931274 33 1.0181413888931274 34 1.0181413888931274
		 38 0.76492244005203247 39 0.54103879439123781 40 0.2989959818670716 41 0.19562585167589652
		 42 0.69191211462020885 43 0.69191211462020885 44 0.69191211462020885 45 0.13043006568701909
		 46 0.27597927989763998 47 0.30757606506347612 48 0.2774717364152311 49 0.23535821096059129
		 50 0.21281351247412617 51 0.40108559700170909 52 0.57612929715753147 53 0.60780108571052638
		 54 0.61912449310203121 55 0.7489529573680106 56 0.84790992736816417 57 0.98634803977886953
		 58 1.1584839220233512 59 1.3119578418196494 60 1.4069307126066284 61 1.4702207632806854
		 62 1.4812988058995626 63 1.3590895108904417 64 1.1780964851668225 65 1.0459011793912076
		 66 1.0181413888931274 67 1.0181413888931274 68 1.0181413888931274 69 1.0181413888931274
		 70 1.0181413888931274 71 1.0181413888931274 72 1.0181413888931274 73 1.0181413888931274
		 74 1.0181413888931274 75 1.0181413888931274 76 1.0181413888931274 80 1.1667442321777344
		 81 0.99540675914779697 82 0.71776847622543671 83 0.43380179423686288 84 0.33373620255321995
		 85 0.42238095253024638 86 0.54819471648894713 87 0.66054120714567022 88 0.75756423201736112
		 89 0.83946354341582863 90 0.85621400391186298 91 0.84086499214172394 92 0.87795941888776674
		 93 0.93633003491890499 94 0.97216471590433762 95 0.97401177966252583 96 0.94332700621285892
		 97 0.88384759127206713 98 0.82966928892790359 99 0.81772693110789541 100 0.87032260622803626
		 101 0.93583010901297758 102 0.95243513584136963 103 0.82586068212499975 104 0.57601562957466135
		 105 0.42582158170089401 106 0.55724328921682376 107 0.77980554400034774 108 0.98327256345490421
		 109 1.1025194111912437 110 1.1380612692741718 111 1.1395196914672852 112 1.1395196914672852
		 113 1.1395196914672852 114 1.1395196914672852 115 1.1395196914672852 116 1.1395196914672852
		 117 1.1395196914672852 118 1.1395196914672852 119 1.1395196914672852 120 1.1395196914672852
		 121 1.1395196914672852 122 1.1395196914672852 123 1.1395196914672852 127 0.31398290395736694
		 128 0.31398290395736694 129 0.31398290395736694 130 0.31398290395736694 131 0.31398290395736694
		 132 0.31398290395736694 133 0.3114463889838327 134 0.29808395395554693 135 0.27346839324247979
		 136 0.24445727585362451 137 0.22030183749967081 138 0.25350846535637633 139 0.5128306577514149
		 140 0.84602130985258794 141 1.1053609915620004 142 1.2203814964747484 143 1.134236414966842
		 144 0.91290857306138384 145 0.6212058891204264 146 0.34148583731900456 147 0.26499192085719359
		 148 0.41878714446130194 149 0.55489860495483934 150 0.59335181035367512 151 0.6297961525791913
		 152 0.74878134274974306 153 0.84790992736816417 154 1.0773545834217368 155 1.322897316237496
		 156 1.3998185700527868 157 1.4027907022748674 158 1.3936565057185735 159 1.3558713686304029
		 160 1.2853626708721793 161 1.2056698270765505 162 1.1493430054331724 163 1.1395196914672852
		 164 1.1395196914672852 165 1.1395196914672852 166 1.1395196914672852 167 1.1395196914672852
		 168 1.1395196914672852 169 1.1395196914672852 170 1.1395196914672852 171 1.1395196914672852
		 172 1.1395196914672852 173 1.1395196914672852 174 1.1395196914672852 175 1.1395196914672852;
createNode animCurveTA -n "J_elbow_R_rotateX";
	rename -uid "036CE52A-45AA-02A9-3D4D-7093812F2F11";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -51.86895751953125 2 -55.854050704988595
		 3 -62.981305254196094 4 -67.148566916264187 5 -66.14461100746388 6 -62.759576150972414
		 7 -55.812847068283489 8 -47.445557098388598 9 -44.829469627078623 10 -48.328547343677712
		 11 -54.062271652507661 12 -60.32424040405359 13 -71.035663624071958 14 -80.096166728123563
		 15 -82.695915222167969 16 -82.424532015704557 17 -81.64311521620337 18 -80.445915222167969
		 19 -78.977332021669156 20 -77.414498422666782 21 -75.945915222167969 22 -74.748715228132568
		 23 -73.967298428631381 24 -73.695915222167969 25 -73.967298428631381 26 -74.748715228132568
		 27 -75.945915222167969 28 -77.414498422666782 29 -78.977332021669156 30 -80.445915222167969
		 31 -81.64311521620337 32 -82.424532015704557 33 -82.695915222167969 34 -82.695915222167969
		 38 -51.86895751953125 39 -49.468265971775544 40 -46.795877242873402 41 -44.077239761352494
		 42 -41.617725812867896 43 -41.126276486640357 44 -45.470146323295182 45 -52.880063238967658
		 46 -59.679863784720681 47 -65.240422058105622 48 -72.210504167477737 49 -77.29104554662257
		 50 -79.158706127984132 51 -78.682164102354918 52 -74.656218017858805 53 -69.602565917968903
		 54 -68.515981079276855 55 -71.546950459384874 56 -65.424034118652344 57 -66.158790311950582
		 58 -62.842054178137502 59 -52.391511821809459 60 -44.395682084405166 61 -46.648365309527897
		 62 -53.450206786247087 63 -61.754375356559365 64 -68.936478604278179 65 -72.918372312624825
		 66 -73.757289356855722 67 -74.238283341738764 68 -75.148148149852133 69 -76.388285811229608
		 70 -77.824308167542469 71 -79.300599914301557 72 -80.657181933718888 73 -81.747047514451737
		 74 -82.452092809820826 75 -82.695915222167969 76 -82.695915222167969 80 -84.671623229980469
		 81 -82.391574313598355 82 -77.524077499992217 83 -72.131255454143329 84 -70.115448960567036
		 85 -72.668716915705375 86 -77.282238749555759 87 -81.001728079377386 88 -79.949487049366795
		 89 -68.078753503187528 90 -48.604457017584672 91 -37.169385337829638 92 -46.951081861522091
		 93 -62.993597644271297 94 -76.012474573279476 95 -82.163862031887973 96 -83.240431862775495
		 97 -83.412642240729099 98 -83.664327619646656 99 -84.534343741704504 100 -85.749134739197075
		 101 -84.426405493256112 102 -82.695915222167969 103 -92.213367604733563 104 -100.29671601646237
		 105 -99.715910678057327 106 -98.653966241516613 107 -96.230050605657141 108 -90.665105774576588
		 109 -82.902472595667362 110 -76.050533337095459 111 -73.916160898839777 112 -73.695915222167969
		 113 -73.916160898839777 114 -74.555338747480718 115 -75.550881586851844 116 -76.805338747480718
		 117 -78.195915222167969 118 -79.586491696855234 119 -80.840948857484094 120 -81.836491696855234
		 121 -82.47566954549616 122 -82.695915222167969 123 -82.695915222167969 127 -51.86895751953125
		 128 -45.800464399404149 129 -40.270817357862228 130 -35.475732451785568 131 -31.638516092421639
		 132 -28.994783151632994 133 -29.000878538904981 134 -35.032430409772367 135 -44.717358697685718
		 136 -53.585879530926888 137 -59.16722235011148 138 -60.332243233681652 139 -59.947557170703867
		 140 -59.816795349121094 141 -59.947557170703867 142 -60.332243233681652 143 -62.447450693997098
		 144 -61.043082006166372 145 -51.641679083519605 146 -41.153582760721953 147 -40.21416942938621
		 148 -49.724452598383429 149 -63.445340590982411 150 -76.968279080292831 151 -86.319301781754106
		 152 -86.758868571536411 153 -73.887382507324219 154 -78.438601813651189 155 -81.92858969873221
		 156 -81.001619330532264 157 -79.839949831816767 158 -78.532200643306879 159 -77.19457101936456
		 160 -75.945915222167969 161 -74.897181798933758 162 -74.141555316607082 163 -73.746176504154889
		 164 -73.746176504154889 165 -74.141555316607082 166 -74.897181798933758 167 -75.945915222167969
		 168 -77.19457101936456 169 -78.532200643306879 170 -79.839949831816739 171 -81.001619330532264
		 172 -81.913989706589945 173 -82.495992848205603 174 -82.695915222167969 175 -82.695915222167969;
createNode animCurveTA -n "J_elbow_R_rotateY";
	rename -uid "FD06ECC0-4FE2-ED31-A480-308D2D0001F4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 30.276308059692383 2 32.862559770129991
		 3 37.751644371645725 4 41.237321531044415 5 41.820289463067546 6 40.89763870375495
		 7 37.571629100942133 8 32.947703704833941 9 31.160549128774885 10 32.474136208139242
		 11 34.767737801788627 12 37.253911067495352 13 42.453031650883709 14 47.012866656653728
		 15 48.270236968994141 16 48.270236968994141 17 48.270236968994141 18 48.270236968994141
		 19 48.270236968994141 20 48.270236968994141 21 48.270236968994141 22 48.270236968994141
		 23 48.270236968994141 24 48.270236968994141 25 48.270236968994141 26 48.270236968994141
		 27 48.270236968994141 28 48.270236968994141 29 48.270236968994141 30 48.270236968994141
		 31 48.270236968994141 32 48.270236968994141 33 48.270236968994141 34 48.270236968994141
		 38 30.276308059692383 39 29.033412992657446 40 27.929639425757792 41 27.041563644409155
		 42 26.463150402069097 43 27.088524913550216 44 30.481298660320675 45 35.505339172778427
		 46 39.930551845631726 47 43.334700317382904 48 47.244781359400193 49 49.754212742328725
		 50 50.145570143517972 51 49.010183344393241 52 45.747970912570281 53 41.940892868042084
		 54 40.607828684437052 55 41.920912855421101 56 38.188510894775391 57 38.759711799443181
		 58 37.235249063692947 59 31.771349433782024 60 27.895971611198075 61 30.072602356249092
		 62 34.881104847496395 63 40.45219122454111 64 45.175534230276185 65 47.780556113038728
		 66 48.270236968994141 67 48.270236968994141 68 48.270236968994141 69 48.270236968994141
		 70 48.270236968994141 71 48.270236968994141 72 48.270236968994141 73 48.270236968994141
		 74 48.270236968994141 75 48.270236968994141 76 48.270236968994141 80 49.423473358154297
		 81 48.198991032449612 82 45.668376152651653 83 43.01013643418846 84 42.462442257005371
		 85 44.670153819483239 86 48.110734688895214 87 50.999175804099245 88 51.013925889002309
		 89 44.574481005921875 90 33.517764299695536 91 26.949423313140898 92 32.552674601138051
		 93 41.606236851419609 94 48.715858428963344 95 51.677525614295668 96 51.588576179977977
		 97 50.941466678324197 98 50.371029535163821 99 50.24991578610738 100 50.469402005348108
		 101 49.386738640467378 102 48.270236968994141 103 53.954206500325697 104 59.04561271855615
		 105 59.287698627734677 106 59.400067208562589 107 58.796902531764935 108 56.360289468247871
		 109 52.561415111904999 110 49.142992615699704 111 48.270236968994141 112 48.270236968994141
		 113 48.270236968994141 114 48.270236968994141 115 48.270236968994141 116 48.270236968994141
		 117 48.270236968994141 118 48.270236968994141 119 48.270236968994141 120 48.270236968994141
		 121 48.270236968994141 122 48.270236968994141 123 48.270236968994141 127 30.276308059692383
		 128 26.810407281622386 129 23.807254561451177 130 21.368039187424085 131 19.602201289725993
		 132 18.619726035901458 133 19.238106962641158 134 23.391992502225374 135 29.659983106715583
		 136 35.397299832480449 137 39.129143234296826 138 40.168888092041016 139 40.168888092041016
		 140 40.168888092041016 141 40.168888092041016 142 40.168888092041016 143 41.04383970165253
		 144 39.750126487089737 145 33.701761011331442 146 26.964957659906151 147 25.783390826567597
		 148 30.719792583217334 149 38.168088895194316 150 45.587557035489802 151 50.686108162135561
		 152 50.718141050773461 153 43.128631591796875 154 45.901905391167652 155 48.27875848945957
		 156 48.270236968994141 157 48.270236968994141 158 48.270236968994141 159 48.270236968994141
		 160 48.270236968994141 161 48.270236968994141 162 48.270236968994141 163 48.270236968994141
		 164 48.270236968994141 165 48.270236968994141 166 48.270236968994141 167 48.270236968994141
		 168 48.270236968994141 169 48.270236968994141 170 48.270236968994141 171 48.270236968994141
		 172 48.270236968994141 173 48.270236968994141 174 48.270236968994141 175 48.270236968994141;
createNode animCurveTA -n "J_elbow_R_rotateZ";
	rename -uid "FBE05359-46A7-94EB-6693-ED97159C3D34";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.71473544836044312 2 -0.77578931574432253
		 3 -0.8912063341441796 4 -0.97349307736985102 5 -0.9872552870053064 6 -0.96547413258680226
		 7 -0.88695673568556554 8 -0.77779929685592541 9 -0.73560980060407699 10 -0.76661982241346271
		 11 -0.8207650503878593 12 -0.8794563994853124 13 -1.0021924916952825 14 -1.1098369173614342
		 15 -1.1395196914672852 16 -1.1395196914672852 17 -1.1395196914672852 18 -1.1395196914672852
		 19 -1.1395196914672852 20 -1.1395196914672852 21 -1.1395196914672852 22 -1.1395196914672852
		 23 -1.1395196914672852 24 -1.1395196914672852 25 -1.1395196914672852 26 -1.1395196914672852
		 27 -1.1395196914672852 28 -1.1395196914672852 29 -1.1395196914672852 30 -1.1395196914672852
		 31 -1.1395196914672852 32 -1.1395196914672852 33 -1.1395196914672852 34 -1.1395196914672852
		 38 -0.71473544836044312 39 -0.68539436806008536 40 -0.6593374649757634 41 -0.63837255716323793
		 42 -0.6247179291645687 43 -0.63948123284979197 44 -0.71957471294620445 45 -0.83817761295993176
		 46 -0.94264403989358847 47 -1.023006072044375 48 -1.1153117199567539 49 -1.1745521467261186
		 50 -1.1837908670391353 51 -1.1569876465777627 52 -1.0799763516187724 53 -0.99010230064392291
		 54 -0.95863254730028424 55 -0.98963063810310303 56 -0.9015195369720459 57 -0.91500397518429222
		 58 -0.87901580890425224 59 -0.7500290658765878 60 -0.65854266666696892 61 -0.70992656512771612
		 62 -0.82344133774207151 63 -0.95495849159998869 64 -1.0664628535851266 65 -1.1279597538846484
		 66 -1.1395196914672852 67 -1.1395196914672852 68 -1.1395196914672852 69 -1.1395196914672852
		 70 -1.1395196914672852 71 -1.1395196914672852 72 -1.1395196914672852 73 -1.1395196914672852
		 74 -1.1395196914672852 75 -1.1395196914672852 76 -1.1395196914672852 80 -1.1667442321777344
		 81 -1.1378377997650693 82 -1.0780973140363184 83 -1.0153441316254275 84 -1.0024146431627734
		 85 -1.054532267507041 86 -1.1357543585961398 87 -1.2039420215876731 88 -1.2042902380652798
		 89 -1.0522736787174174 90 -0.79125676811573464 91 -0.63619736433029239 92 -0.76847383219558707
		 93 -0.98220209337611009 94 -1.1500395739747591 95 -1.2199558886604345 96 -1.2178560818027271
		 97 -1.2025796965296778 98 -1.1891133221382792 99 -1.1862541631642651 100 -1.1914355779667301
		 101 -1.1658769939414106 102 -1.1395196914672852 103 -1.2737016782912627 104 -1.3938949046650906
		 105 -1.3996099546331229 106 -1.4022625988072583 107 -1.3880236186986268 108 -1.330502304542531
		 109 -1.2408219908479916 110 -1.1601229206877079 111 -1.1395196914672852 112 -1.1395196914672852
		 113 -1.1395196914672852 114 -1.1395196914672852 115 -1.1395196914672852 116 -1.1395196914672852
		 117 -1.1395196914672852 118 -1.1395196914672852 119 -1.1395196914672852 120 -1.1395196914672852
		 121 -1.1395196914672852 122 -1.1395196914672852 123 -1.1395196914672852 127 -0.71473544836044312
		 128 -0.63291563983109034 129 -0.56201995162934837 130 -0.5044371869252231 131 -0.46275089520688722
		 132 -0.43955752392906366 133 -0.45415568681972507 134 -0.55221684571188034 135 -0.70018583172613524
		 136 -0.83562713427203406 137 -0.92372515464543936 138 -0.94827044010162365 139 -0.94827044010162365
		 140 -0.94827044010162365 141 -0.94827044010162365 142 -0.94827044010162365 143 -0.96892551928758619
		 144 -0.93838474352759327 145 -0.79560046992780842 146 -0.63656412964101061 147 -0.60867075099755741
		 148 -0.72520481668458081 149 -0.90103740234247121 150 -1.0761894414032562 151 -1.1965513916918327
		 152 -1.1973075876886758 153 -1.0181413888931274 154 -1.0836103634379151 155 -1.1397209213305091
		 156 -1.1395196914672852 157 -1.1395196914672852 158 -1.1395196914672852 159 -1.1395196914672852
		 160 -1.1395196914672852 161 -1.1395196914672852 162 -1.1395196914672852 163 -1.1395196914672852
		 164 -1.1395196914672852 165 -1.1395196914672852 166 -1.1395196914672852 167 -1.1395196914672852
		 168 -1.1395196914672852 169 -1.1395196914672852 170 -1.1395196914672852 171 -1.1395196914672852
		 172 -1.1395196914672852 173 -1.1395196914672852 174 -1.1395196914672852 175 -1.1395196914672852;
createNode animCurveTA -n "J_hair_ponytail_rotateX";
	rename -uid "59274457-4D32-2692-0066-5CB524949E40";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 12.649999618530273 2 12.649999618530273
		 3 12.649999618530273 4 12.649999618530273 5 12.649999618530273 6 12.649999618530273
		 7 12.649999618530273 8 12.649999618530273 9 12.649999618530273 10 12.649999618530273
		 11 12.649999618530273 12 12.649999618530273 13 12.649999618530273 14 12.649999618530273
		 15 12.649999618530273 16 12.649999618530273 17 12.649999618530273 18 12.649999618530273
		 19 12.649999618530273 20 12.649999618530273 21 12.649999618530273 22 12.649999618530273
		 23 12.649999618530273 24 12.649999618530273 25 12.649999618530273 26 12.649999618530273
		 27 12.649999618530273 28 12.649999618530273 29 12.649999618530273 30 12.649999618530273
		 31 12.649999618530273 32 12.649999618530273 33 12.649999618530273 34 12.649999618530273
		 38 12.649999618530273 39 12.649999618530273 40 12.649999618530273 41 12.649999618530273
		 42 12.649999618530273 43 12.649999618530273 44 12.649999618530273 45 12.649999618530273
		 46 12.649999618530273 47 12.649999618530273 48 12.649999618530273 49 12.649999618530273
		 50 12.649999618530273 51 12.649999618530273 52 12.649999618530273 53 12.649999618530273
		 54 12.649999618530273 55 12.649999618530273 56 12.649999618530273 57 12.649999618530273
		 58 12.649999618530273 59 12.649999618530273 60 12.649999618530273 61 12.649999618530273
		 62 12.649999618530273 63 12.649999618530273 64 12.649999618530273 65 12.649999618530273
		 66 12.649999618530273 67 12.649999618530273 68 12.649999618530273 69 12.649999618530273
		 70 12.649999618530273 71 12.649999618530273 72 12.649999618530273 73 12.649999618530273
		 74 12.649999618530273 75 12.649999618530273 76 12.649999618530273 80 12.649999618530273
		 81 12.649999618530273 82 12.649999618530273 83 12.649999618530273 84 12.649999618530273
		 85 12.649999618530273 86 12.649999618530273 87 12.649999618530273 88 12.649999618530273
		 89 12.649999618530273 90 12.649999618530273 91 12.649999618530273 92 12.649999618530273
		 93 12.649999618530273 94 12.649999618530273 95 12.649999618530273 96 12.649999618530273
		 97 12.649999618530273 98 12.649999618530273 99 12.649999618530273 100 12.649999618530273
		 101 12.649999618530273 102 12.649999618530273 103 12.649999618530273 104 12.649999618530273
		 105 12.649999618530273 106 12.649999618530273 107 12.649999618530273 108 12.649999618530273
		 109 12.649999618530273 110 12.649999618530273 111 12.649999618530273 112 12.649999618530273
		 113 12.649999618530273 114 12.649999618530273 115 12.649999618530273 116 12.649999618530273
		 117 12.649999618530273 118 12.649999618530273 119 12.649999618530273 120 12.649999618530273
		 121 12.649999618530273 122 12.649999618530273 123 12.649999618530273 127 12.649999618530273
		 128 12.649999618530273 129 12.649999618530273 130 12.649999618530273 131 12.649999618530273
		 132 12.649999618530273 133 12.649999618530273 134 12.649999618530273 135 12.649999618530273
		 136 12.649999618530273 137 12.649999618530273 138 12.649999618530273 139 12.649999618530273
		 140 12.649999618530273 141 12.649999618530273 142 12.649999618530273 143 12.649999618530273
		 144 12.649999618530273 145 12.649999618530273 146 12.649999618530273 147 12.649999618530273
		 148 12.649999618530273 149 12.649999618530273 150 12.649999618530273 151 12.649999618530273
		 152 12.649999618530273 153 12.649999618530273 154 12.649999618530273 155 12.649999618530273
		 156 12.649999618530273 157 12.649999618530273 158 12.649999618530273 159 12.649999618530273
		 160 12.649999618530273 161 12.649999618530273 162 12.649999618530273 163 12.649999618530273
		 164 12.649999618530273 165 12.649999618530273 166 12.649999618530273 167 12.649999618530273
		 168 12.649999618530273 169 12.649999618530273 170 12.649999618530273 171 12.649999618530273
		 172 12.649999618530273 173 12.649999618530273 174 12.649999618530273 175 12.649999618530273;
createNode animCurveTA -n "J_hair_ponytail_rotateZ";
	rename -uid "C74959F6-40B1-9DC2-8ACA-A2926C68980D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.9499998092651367 2 -4.9499998092651367
		 3 -4.9499998092651367 4 -4.9499998092651367 5 -4.9499998092651367 6 -4.9499998092651367
		 7 -4.9499998092651367 8 -4.9499998092651367 9 -4.9499998092651367 10 -4.9499998092651367
		 11 -4.9499998092651367 12 -4.9499998092651367 13 -4.9499998092651367 14 -4.9499998092651367
		 15 -4.9499998092651367 16 -4.9499998092651367 17 -4.9499998092651367 18 -4.9499998092651367
		 19 -4.9499998092651367 20 -4.9499998092651367 21 -4.9499998092651367 22 -4.9499998092651367
		 23 -4.9499998092651367 24 -4.9499998092651367 25 -4.9499998092651367 26 -4.9499998092651367
		 27 -4.9499998092651367 28 -4.9499998092651367 29 -4.9499998092651367 30 -4.9499998092651367
		 31 -4.9499998092651367 32 -4.9499998092651367 33 -4.9499998092651367 34 -4.9499998092651367
		 38 -4.9499998092651367 39 -4.9499998092651367 40 -4.9499998092651367 41 -4.9499998092651367
		 42 -4.9499998092651367 43 -4.9499998092651367 44 -4.9499998092651367 45 -4.9499998092651367
		 46 -4.9499998092651367 47 -4.9499998092651367 48 -4.9499998092651367 49 -4.9499998092651367
		 50 -4.9499998092651367 51 -4.9499998092651367 52 -4.9499998092651367 53 -4.9499998092651367
		 54 -4.9499998092651367 55 -4.9499998092651367 56 -4.9499998092651367 57 -4.9499998092651367
		 58 -4.9499998092651367 59 -4.9499998092651367 60 -4.9499998092651367 61 -4.9499998092651367
		 62 -4.9499998092651367 63 -4.9499998092651367 64 -4.9499998092651367 65 -4.9499998092651367
		 66 -4.9499998092651367 67 -4.9499998092651367 68 -4.9499998092651367 69 -4.9499998092651367
		 70 -4.9499998092651367 71 -4.9499998092651367 72 -4.9499998092651367 73 -4.9499998092651367
		 74 -4.9499998092651367 75 -4.9499998092651367 76 -4.9499998092651367 80 -4.9499998092651367
		 81 -4.9499998092651367 82 -4.9499998092651367 83 -4.9499998092651367 84 -4.9499998092651367
		 85 -4.9499998092651367 86 -4.9499998092651367 87 -4.9499998092651367 88 -4.9499998092651367
		 89 -4.9499998092651367 90 -4.9499998092651367 91 -4.9499998092651367 92 -4.9499998092651367
		 93 -4.9499998092651367 94 -4.9499998092651367 95 -4.9499998092651367 96 -4.9499998092651367
		 97 -4.9499998092651367 98 -4.9499998092651367 99 -4.9499998092651367 100 -4.9499998092651367
		 101 -4.9499998092651367 102 -4.9499998092651367 103 -4.9499998092651367 104 -4.9499998092651367
		 105 -4.9499998092651367 106 -4.9499998092651367 107 -4.9499998092651367 108 -4.9499998092651367
		 109 -4.9499998092651367 110 -4.9499998092651367 111 -4.9499998092651367 112 -4.9499998092651367
		 113 -4.9499998092651367 114 -4.9499998092651367 115 -4.9499998092651367 116 -4.9499998092651367
		 117 -4.9499998092651367 118 -4.9499998092651367 119 -4.9499998092651367 120 -4.9499998092651367
		 121 -4.9499998092651367 122 -4.9499998092651367 123 -4.9499998092651367 127 -4.9499998092651367
		 128 -4.9499998092651367 129 -4.9499998092651367 130 -4.9499998092651367 131 -4.9499998092651367
		 132 -4.9499998092651367 133 -4.9499998092651367 134 -4.9499998092651367 135 -4.9499998092651367
		 136 -4.9499998092651367 137 -4.9499998092651367 138 -4.9499998092651367 139 -4.9499998092651367
		 140 -4.9499998092651367 141 -4.9499998092651367 142 -4.9499998092651367 143 -4.9499998092651367
		 144 -4.9499998092651367 145 -4.9499998092651367 146 -4.9499998092651367 147 -4.9499998092651367
		 148 -4.9499998092651367 149 -4.9499998092651367 150 -4.9499998092651367 151 -4.9499998092651367
		 152 -4.9499998092651367 153 -4.9499998092651367 154 -4.9499998092651367 155 -4.9499998092651367
		 156 -4.9499998092651367 157 -4.9499998092651367 158 -4.9499998092651367 159 -4.9499998092651367
		 160 -4.9499998092651367 161 -4.9499998092651367 162 -4.9499998092651367 163 -4.9499998092651367
		 164 -4.9499998092651367 165 -4.9499998092651367 166 -4.9499998092651367 167 -4.9499998092651367
		 168 -4.9499998092651367 169 -4.9499998092651367 170 -4.9499998092651367 171 -4.9499998092651367
		 172 -4.9499998092651367 173 -4.9499998092651367 174 -4.9499998092651367 175 -4.9499998092651367;
createNode animCurveTA -n "J_hair_ponytailEnd_rotateX";
	rename -uid "00A81B8D-4EEC-2EE0-DDA1-FC95FBEFC332";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7.6999998092651367 2 7.6999998092651367
		 3 7.6999998092651367 4 7.6999998092651367 5 7.6999998092651367 6 7.6999998092651367
		 7 7.6999998092651367 8 7.6999998092651367 9 7.6999998092651367 10 7.6999998092651367
		 11 7.6999998092651367 12 7.6999998092651367 13 7.6999998092651367 14 7.6999998092651367
		 15 7.6999998092651367 16 7.6999998092651367 17 7.6999998092651367 18 7.6999998092651367
		 19 7.6999998092651367 20 7.6999998092651367 21 7.6999998092651367 22 7.6999998092651367
		 23 7.6999998092651367 24 7.6999998092651367 25 7.6999998092651367 26 7.6999998092651367
		 27 7.6999998092651367 28 7.6999998092651367 29 7.6999998092651367 30 7.6999998092651367
		 31 7.6999998092651367 32 7.6999998092651367 33 7.6999998092651367 34 7.6999998092651367
		 38 7.6999998092651367 39 7.6999998092651367 40 7.6999998092651367 41 7.6999998092651367
		 42 7.6999998092651367 43 7.6999998092651367 44 7.6999998092651367 45 7.6999998092651367
		 46 7.6999998092651367 47 7.6999998092651367 48 7.6999998092651367 49 7.6999998092651367
		 50 7.6999998092651367 51 7.6999998092651367 52 7.6999998092651367 53 7.6999998092651367
		 54 7.6999998092651367 55 7.6999998092651367 56 7.6999998092651367 57 7.6999998092651367
		 58 7.6999998092651367 59 7.6999998092651367 60 7.6999998092651367 61 7.6999998092651367
		 62 7.6999998092651367 63 7.6999998092651367 64 7.6999998092651367 65 7.6999998092651367
		 66 7.6999998092651367 67 7.6999998092651367 68 7.6999998092651367 69 7.6999998092651367
		 70 7.6999998092651367 71 7.6999998092651367 72 7.6999998092651367 73 7.6999998092651367
		 74 7.6999998092651367 75 7.6999998092651367 76 7.6999998092651367 80 7.6999998092651367
		 81 7.6999998092651367 82 7.6999998092651367 83 7.6999998092651367 84 7.6999998092651367
		 85 7.6999998092651367 86 7.6999998092651367 87 7.6999998092651367 88 7.6999998092651367
		 89 7.6999998092651367 90 7.6999998092651367 91 7.6999998092651367 92 7.6999998092651367
		 93 7.6999998092651367 94 7.6999998092651367 95 7.6999998092651367 96 7.6999998092651367
		 97 7.6999998092651367 98 7.6999998092651367 99 7.6999998092651367 100 7.6999998092651367
		 101 7.6999998092651367 102 7.6999998092651367 103 7.6999998092651367 104 7.6999998092651367
		 105 7.6999998092651367 106 7.6999998092651367 107 7.6999998092651367 108 7.6999998092651367
		 109 7.6999998092651367 110 7.6999998092651367 111 7.6999998092651367 112 7.6999998092651367
		 113 7.6999998092651367 114 7.6999998092651367 115 7.6999998092651367 116 7.6999998092651367
		 117 7.6999998092651367 118 7.6999998092651367 119 7.6999998092651367 120 7.6999998092651367
		 121 7.6999998092651367 122 7.6999998092651367 123 7.6999998092651367 127 7.6999998092651367
		 128 7.6999998092651367 129 7.6999998092651367 130 7.6999998092651367 131 7.6999998092651367
		 132 7.6999998092651367 133 7.6999998092651367 134 7.6999998092651367 135 7.6999998092651367
		 136 7.6999998092651367 137 7.6999998092651367 138 7.6999998092651367 139 7.6999998092651367
		 140 7.6999998092651367 141 7.6999998092651367 142 7.6999998092651367 143 7.6999998092651367
		 144 7.6999998092651367 145 7.6999998092651367 146 7.6999998092651367 147 7.6999998092651367
		 148 7.6999998092651367 149 7.6999998092651367 150 7.6999998092651367 151 7.6999998092651367
		 152 7.6999998092651367 153 7.6999998092651367 154 7.6999998092651367 155 7.6999998092651367
		 156 7.6999998092651367 157 7.6999998092651367 158 7.6999998092651367 159 7.6999998092651367
		 160 7.6999998092651367 161 7.6999998092651367 162 7.6999998092651367 163 7.6999998092651367
		 164 7.6999998092651367 165 7.6999998092651367 166 7.6999998092651367 167 7.6999998092651367
		 168 7.6999998092651367 169 7.6999998092651367 170 7.6999998092651367 171 7.6999998092651367
		 172 7.6999998092651367 173 7.6999998092651367 174 7.6999998092651367 175 7.6999998092651367;
createNode animCurveTA -n "J_hair_ponytailEnd_rotateZ";
	rename -uid "30ED2EA5-41E3-972C-7E46-B1A22839390E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.87000000476837158 2 -0.87000000476837158
		 3 -0.87000000476837158 4 -0.87000000476837158 5 -0.87000000476837158 6 -0.87000000476837158
		 7 -0.87000000476837158 8 -0.87000000476837158 9 -0.87000000476837158 10 -0.87000000476837158
		 11 -0.87000000476837158 12 -0.87000000476837158 13 -0.87000000476837158 14 -0.87000000476837158
		 15 -0.87000000476837158 16 -0.87000000476837158 17 -0.87000000476837158 18 -0.87000000476837158
		 19 -0.87000000476837158 20 -0.87000000476837158 21 -0.87000000476837158 22 -0.87000000476837158
		 23 -0.87000000476837158 24 -0.87000000476837158 25 -0.87000000476837158 26 -0.87000000476837158
		 27 -0.87000000476837158 28 -0.87000000476837158 29 -0.87000000476837158 30 -0.87000000476837158
		 31 -0.87000000476837158 32 -0.87000000476837158 33 -0.87000000476837158 34 -0.87000000476837158
		 38 -0.87000000476837158 39 -0.87000000476837158 40 -0.87000000476837158 41 -0.87000000476837158
		 42 -0.87000000476837158 43 -0.87000000476837158 44 -0.87000000476837158 45 -0.87000000476837158
		 46 -0.87000000476837158 47 -0.87000000476837158 48 -0.87000000476837158 49 -0.87000000476837158
		 50 -0.87000000476837158 51 -0.87000000476837158 52 -0.87000000476837158 53 -0.87000000476837158
		 54 -0.87000000476837158 55 -0.87000000476837158 56 -0.87000000476837158 57 -0.87000000476837158
		 58 -0.87000000476837158 59 -0.87000000476837158 60 -0.87000000476837158 61 -0.87000000476837158
		 62 -0.87000000476837158 63 -0.87000000476837158 64 -0.87000000476837158 65 -0.87000000476837158
		 66 -0.87000000476837158 67 -0.87000000476837158 68 -0.87000000476837158 69 -0.87000000476837158
		 70 -0.87000000476837158 71 -0.87000000476837158 72 -0.87000000476837158 73 -0.87000000476837158
		 74 -0.87000000476837158 75 -0.87000000476837158 76 -0.87000000476837158 80 -0.87000000476837158
		 81 -0.87000000476837158 82 -0.87000000476837158 83 -0.87000000476837158 84 -0.87000000476837158
		 85 -0.87000000476837158 86 -0.87000000476837158 87 -0.87000000476837158 88 -0.87000000476837158
		 89 -0.87000000476837158 90 -0.87000000476837158 91 -0.87000000476837158 92 -0.87000000476837158
		 93 -0.87000000476837158 94 -0.87000000476837158 95 -0.87000000476837158 96 -0.87000000476837158
		 97 -0.87000000476837158 98 -0.87000000476837158 99 -0.87000000476837158 100 -0.87000000476837158
		 101 -0.87000000476837158 102 -0.87000000476837158 103 -0.87000000476837158 104 -0.87000000476837158
		 105 -0.87000000476837158 106 -0.87000000476837158 107 -0.87000000476837158 108 -0.87000000476837158
		 109 -0.87000000476837158 110 -0.87000000476837158 111 -0.87000000476837158 112 -0.87000000476837158
		 113 -0.87000000476837158 114 -0.87000000476837158 115 -0.87000000476837158 116 -0.87000000476837158
		 117 -0.87000000476837158 118 -0.87000000476837158 119 -0.87000000476837158 120 -0.87000000476837158
		 121 -0.87000000476837158 122 -0.87000000476837158 123 -0.87000000476837158 127 -0.87000000476837158
		 128 -0.87000000476837158 129 -0.87000000476837158 130 -0.87000000476837158 131 -0.87000000476837158
		 132 -0.87000000476837158 133 -0.87000000476837158 134 -0.87000000476837158 135 -0.87000000476837158
		 136 -0.87000000476837158 137 -0.87000000476837158 138 -0.87000000476837158 139 -0.87000000476837158
		 140 -0.87000000476837158 141 -0.87000000476837158 142 -0.87000000476837158 143 -0.87000000476837158
		 144 -0.87000000476837158 145 -0.87000000476837158 146 -0.87000000476837158 147 -0.87000000476837158
		 148 -0.87000000476837158 149 -0.87000000476837158 150 -0.87000000476837158 151 -0.87000000476837158
		 152 -0.87000000476837158 153 -0.87000000476837158 154 -0.87000000476837158 155 -0.87000000476837158
		 156 -0.87000000476837158 157 -0.87000000476837158 158 -0.87000000476837158 159 -0.87000000476837158
		 160 -0.87000000476837158 161 -0.87000000476837158 162 -0.87000000476837158 163 -0.87000000476837158
		 164 -0.87000000476837158 165 -0.87000000476837158 166 -0.87000000476837158 167 -0.87000000476837158
		 168 -0.87000000476837158 169 -0.87000000476837158 170 -0.87000000476837158 171 -0.87000000476837158
		 172 -0.87000000476837158 173 -0.87000000476837158 174 -0.87000000476837158 175 -0.87000000476837158;
createNode animCurveTA -n "J_head_rotateX";
	rename -uid "E98F90B2-4648-7EA2-07DE-E4B53C4B58E4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.11999999731779099 2 -0.11999999731779099
		 3 -0.11999999731779099 4 -0.11999999731779099 5 -0.11999999731779099 6 -0.11999999731779099
		 7 -0.11999999731779099 8 -0.11999999731779099 9 -0.11999999731779099 10 -0.11999999731779099
		 11 -0.11999999731779099 12 -0.085751228273482943 13 0.42741067201057042 14 1.2086120188515979
		 15 1.6200000047683716 16 1.6200000047683716 17 1.6200000047683716 18 1.6200000047683716
		 19 1.6200000047683716 20 1.6200000047683716 21 1.6200000047683716 22 1.6200000047683716
		 23 1.6200000047683716 24 1.6200000047683716 25 1.6200000047683716 26 1.6200000047683716
		 27 1.6200000047683716 28 1.6200000047683716 29 1.6200000047683716 30 1.6200000047683716
		 31 1.6200000047683716 32 1.6200000047683716 33 1.6200000047683716 34 1.6200000047683716
		 38 -0.11999999731779099 39 -0.11999999731779099 40 -0.11999999731779099 41 -0.11999999731779099
		 42 -0.11999999731779099 43 -0.11999999731779099 44 -0.11999999731779099 45 -0.11999999731779099
		 46 -0.11999999731779099 47 -0.00037499666213179563 48 0.54295872752845831 49 1.2551211238795705
		 50 1.6200000047683716 51 1.6200000047683716 52 1.6200000047683716 53 1.6200000047683716
		 54 1.6200000047683716 55 1.6200000047683716 56 1.6200000047683716 57 1.6200000047683716
		 58 1.6200000047683716 59 1.6200000047683716 60 1.6200000047683716 61 1.6200000047683716
		 62 1.6200000047683716 63 1.6200000047683716 64 1.6200000047683716 65 1.6200000047683716
		 66 1.6200000047683716 67 1.6200000047683716 68 1.6200000047683716 69 1.6200000047683716
		 70 1.6200000047683716 71 1.6200000047683716 72 1.6200000047683716 73 1.6200000047683716
		 74 1.6200000047683716 75 1.6200000047683716 76 1.6200000047683716 80 -0.11999999731779099
		 81 -0.11999999731779099 82 -0.11999999731779099 83 -0.11999999731779099 84 -0.11999999731779099
		 85 -0.11999999731779099 86 -0.11999999731779099 87 -0.11999999731779099 88 -0.11999999731779099
		 89 -0.11999999731779099 90 -0.11999999731779099 91 -0.11999999731779099 92 -0.11999999731779099
		 93 -0.11999999731779099 94 -0.11999999731779099 95 -0.11999999731779099 96 0.16795469953211045
		 97 0.82467661592222763 98 1.3975935200222798 99 1.6200000047683716 100 1.6200000047683716
		 101 1.6200000047683716 102 1.6200000047683716 103 1.6200000047683716 104 1.6200000047683716
		 105 1.6200000047683716 106 1.6200000047683716 107 1.6200000047683716 108 1.6200000047683716
		 109 1.6200000047683716 110 1.6200000047683716 111 1.6200000047683716 112 1.6200000047683716
		 113 1.6200000047683716 114 1.6200000047683716 115 1.6200000047683716 116 1.6200000047683716
		 117 1.6200000047683716 118 1.6200000047683716 119 1.6200000047683716 120 1.6200000047683716
		 121 1.6200000047683716 122 1.6200000047683716 123 1.6200000047683716 127 -0.11999999731779099
		 128 -0.11999999731779099 129 -0.11999999731779099 130 -0.11999999731779099 131 -0.11999999731779099
		 132 -0.11999999731779099 133 -0.072294395434211262 134 0.17512047982164425 135 0.61561948020275303
		 136 1.1087035639584206 137 1.4966686687892314 138 1.6200000047683716 139 1.6200000047683716
		 140 1.6200000047683716 141 1.6200000047683716 142 1.6200000047683716 143 1.6200000047683716
		 144 1.6200000047683716 145 1.6200000047683716 146 1.6200000047683716 147 1.6200000047683716
		 148 1.6200000047683716 149 1.6200000047683716 150 1.6200000047683716 151 1.6200000047683716
		 152 1.6200000047683716 153 1.6200000047683716 154 1.6200000047683716 155 1.6200000047683716
		 156 1.6200000047683716 157 1.6200000047683716 158 1.6200000047683716 159 1.6200000047683716
		 160 1.6200000047683716 161 1.6200000047683716 162 1.6200000047683716 163 1.6200000047683716
		 164 1.6200000047683716 165 1.6200000047683716 166 1.6200000047683716 167 1.6200000047683716
		 168 1.6200000047683716 169 1.6200000047683716 170 1.6200000047683716 171 1.6200000047683716
		 172 1.6200000047683716 173 1.6200000047683716 174 1.6200000047683716 175 1.6200000047683716;
createNode animCurveTA -n "J_hipCushion_L_rotateX";
	rename -uid "960E697F-400C-68A1-3F7C-679F3DC6136C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -22.35056304931641 2 -22.35056304931641
		 3 -22.35056304931641 4 -22.35056304931641 5 -24.228782926432096 6 -31.74330997748045
		 7 -41.918941891180573 8 -43.859349121093672 9 -40.570659637451172 10 -40.570659637451172
		 11 -40.570659637451172 12 -41.16041576641404 13 -47.536991411890448 14 -40.979037333936134
		 15 -36.990806579589844 16 -36.990806579589844 17 -36.990806579589844 18 -36.920656402587895
		 19 -35.886468382679659 20 -33.385654326914931 21 -29.700723698610393 22 -25.753404587716563
		 23 -22.742255198712247 24 -22.082077026367188 25 -22.082077026367188 26 -22.082077026367188
		 27 -22.082077026367188 28 -22.082077026367188 29 -22.082077026367188 30 -22.082077026367188
		 31 -22.082077026367188 32 -22.082077026367188 33 -22.082077026367188 34 -22.082077026367188
		 38 -9.0992946624755859 39 -13.919180033032564 40 -25.2357021100926 41 -35.630923767089868
		 42 -37.708986092885247 43 -39.406794029591069 44 -32.276506514934837 45 -19.59312187630805
		 46 -14.687211114458448 47 -14.650235023498587 48 -21.528250529841834 49 -34.495611015792399
		 50 -40.301464080810547 51 -40.301464080810547 52 -40.301464080810547 53 -40.301464080810547
		 54 -41.403389805099643 55 -44.898510083549517 56 -36.990806579589844 57 -32.359886288531094
		 58 -27.918060495658807 59 -23.864126899923523 60 -22.082077026367188 61 -22.082077026367188
		 62 -22.082077026367188 63 -22.082077026367188 64 -22.082077026367188 65 -22.082077026367188
		 66 -22.082077026367188 67 -22.082077026367188 68 -22.082077026367188 69 -22.082077026367188
		 70 -22.082077026367188 71 -22.082077026367188 72 -22.082077026367188 73 -22.082077026367188
		 74 -22.082077026367188 75 -22.082077026367188 76 -22.082077026367188 80 -22.35056304931641
		 81 -27.569750987862861 82 -37.886961249487719 83 -42.766910565596767 84 -44.520760991479506
		 85 -48.645898328673994 86 -43.964498127341876 87 -38.953895454017513 88 -37.997596427425968
		 89 -42.786535034578534 90 -48.267088392856031 91 -41.017335891723704 92 -49.790766294847543
		 93 -49.270002881311271 94 -45.911689675580796 95 -42.80845273997835 96 -41.032371679520089
		 97 -39.83200207210723 98 -38.482740843753362 99 -36.120471307897269 100 -31.425359560624457
		 101 -25.444365380037556 102 -22.082077026367188 103 -26.789826413057092 104 -33.942347411872461
		 105 -36.923354671342025 106 -35.905237820557161 107 -33.449841631408439 108 -29.800574691301296
		 109 -25.858679248342657 110 -22.816767380957643 111 -22.082077026367188 112 -22.082077026367188
		 113 -22.082077026367188 114 -22.082077026367188 115 -22.082077026367188 116 -22.082077026367188
		 117 -22.082077026367188 118 -22.082077026367188 119 -22.082077026367188 120 -22.082077026367188
		 121 -22.082077026367188 122 -22.082077026367188 123 -22.082077026367188 127 -22.35056304931641
		 128 -23.352778217977466 129 -25.879862124035757 130 -29.121011382661635 131 -32.38040146680175
		 132 -35.366691116625105 133 -38.321813894680673 134 -41.891704735892077 135 -45.767996711886802
		 136 -48.677255660602093 137 -46.783508275503365 138 -40.301464080810547 139 -40.301464080810547
		 140 -40.301464080810547 141 -40.301464080810547 142 -40.301464080810547 143 -42.026292642457086
		 144 -46.399085333444553 145 -51.816886449735875 146 -55.76795805599744 147 -56.366078071097895
		 148 -53.877735483023642 149 -49.443749284987597 150 -44.087001079145878 151 -38.887814948078542
		 152 -33.191094119483999 153 -22.082077026367188 154 -27.165786613697968 155 -34.580043011107492
		 156 -36.893699485689602 157 -36.057648841449222 158 -34.037733411806734 159 -31.13184527596648
		 160 -27.685655328140601 161 -24.495671760926484 162 -22.430155766714204 163 -22.082077026367188
		 164 -22.082077026367188 165 -22.082077026367188 166 -22.082077026367188 167 -22.082077026367188
		 168 -22.082077026367188 169 -22.082077026367188 170 -22.082077026367188 171 -22.082077026367188
		 172 -22.082077026367188 173 -22.082077026367188 174 -22.082077026367188 175 -22.082077026367188;
createNode animCurveTA -n "J_hipCushion_L_rotateY";
	rename -uid "69174ACE-4F5F-EEBE-D36B-0EB0B499F8A2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.174515962600708 2 -2.174515962600708
		 3 -2.174515962600708 4 -2.174515962600708 5 -2.0797654722188015 6 -1.8740008689888861
		 7 -3.7379862112455875 8 -11.6787342529298 9 -16.300937652587891 10 -16.300937652587891
		 11 -16.300937652587891 12 -15.435792832467447 13 -4.6402854080498699 14 -2.6094646010532663
		 15 -2.7336454391479492 16 -2.7336454391479492 17 -2.7336454391479492 18 -2.7370161232948305
		 19 -2.7753997175802998 20 -2.7925866143654807 21 -2.6893306547785509 22 -2.4742444137156472
		 23 -2.2597660287505095 24 -2.2064495086669922 25 -2.2064495086669922 26 -2.2064495086669922
		 27 -2.2064495086669922 28 -2.2064495086669922 29 -2.2064495086669922 30 -2.2064495086669922
		 31 -2.2064495086669922 32 -2.2064495086669922 33 -2.2064495086669922 34 -2.2064495086669922
		 38 -0.92230618000030518 39 -0.79948369164024968 40 -0.71156009154790989 41 -5.2904066133503997
		 42 -14.690763056119234 43 -16.637743741306309 44 -15.00956576412376 45 -4.3081944213142052
		 46 9.8216554859063461 47 10.342869453429941 48 -4.2477175859948488 49 -14.961552983787922
		 50 -16.213531494140625 51 -16.213531494140625 52 -16.213531494140625 53 -16.213531494140625
		 54 -13.703822131595521 55 -3.2284369007556206 56 -2.7336454391479492 57 -2.9976737935747808
		 58 -2.9168291304792686 59 -2.4949308837737254 60 -2.2064495086669922 61 -2.2064495086669922
		 62 -2.2064495086669922 63 -2.2064495086669922 64 -2.2064495086669922 65 -2.2064495086669922
		 66 -2.2064495086669922 67 -2.2064495086669922 68 -2.2064495086669922 69 -2.2064495086669922
		 70 -2.2064495086669922 71 -2.2064495086669922 72 -2.2064495086669922 73 -2.2064495086669922
		 74 -2.2064495086669922 75 -2.2064495086669922 76 -2.2064495086669922 80 -2.174515962600708
		 81 -1.8911535645910333 82 -2.9463481714959441 83 -10.51578305876199 84 -12.400206838158285
		 85 -4.8991809693585919 86 -2.7896809907682871 87 -2.5832191604375825 88 -2.650940461240459
		 89 -2.8299988541940513 90 -5.9861153563658043 91 -15.933579730987489 92 -7.6253707139366282
		 93 -3.4701331422634358 94 -2.1888578754092602 95 -2.0681787375594887 96 -2.2331896265895224
		 97 -2.4143622681853327 98 -2.5961121765227197 99 -2.74837834429011 100 -2.7559304746782782
		 101 -2.4698703711515502 102 -2.2064495086669922 103 -2.5230020341009403 104 -2.7750660118422119
		 105 -2.7368864727065887 106 -2.7747897430445474 107 -2.7936581351513765 108 -2.6931108291192727
		 109 -2.4812220713621866 110 -2.2654010752751672 111 -2.2064495086669922 112 -2.2064495086669922
		 113 -2.2064495086669922 114 -2.2064495086669922 115 -2.2064495086669922 116 -2.2064495086669922
		 117 -2.2064495086669922 118 -2.2064495086669922 119 -2.2064495086669922 120 -2.2064495086669922
		 121 -2.2064495086669922 122 -2.2064495086669922 123 -2.2064495086669922 127 -2.174515962600708
		 128 -2.3138392704323931 129 -2.6028309525247173 130 -2.8430699606158676 131 -2.913461436929349
		 132 -2.8112027447856103 133 -2.6348887201150211 134 -2.6057765966532149 135 -3.2083682197606427
		 136 -5.2778041034426719 137 -10.994082209839426 138 -16.213531494140625 139 -16.213531494140625
		 140 -16.213531494140625 141 -16.213531494140625 142 -16.213531494140625 143 -17.582847648620561
		 144 -20.37871526495125 145 -22.671544787301467 146 -23.628125550853969 147 -23.695150368199055
		 148 -23.155050558523268 149 -21.637791488092791 150 -18.786878383680353 151 -12.252311525418643
		 152 -1.9610391154262874 153 -2.2064495086669922 154 -2.5436127239690784 155 -2.7844962619084903
		 156 -2.7384501226052747 157 -2.7723621927258502 158 -2.7969737222014235 159 -2.7454617980766258
		 160 -2.5915975808955283 161 -2.3900387505031393 162 -2.2348249218930207 163 -2.2064495086669922
		 164 -2.2064495086669922 165 -2.2064495086669922 166 -2.2064495086669922 167 -2.2064495086669922
		 168 -2.2064495086669922 169 -2.2064495086669922 170 -2.2064495086669922 171 -2.2064495086669922
		 172 -2.2064495086669922 173 -2.2064495086669922 174 -2.2064495086669922 175 -2.2064495086669922;
createNode animCurveTA -n "J_hipCushion_L_rotateZ";
	rename -uid "938629E3-4DB3-6254-7D1A-98B6D829612B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.6773085594177246 2 4.6773085594177246
		 3 4.6773085594177246 4 4.6773085594177246 5 4.7521238696317676 6 4.0342908139952449
		 7 -0.28521242491737642 8 -7.5951042366028521 9 -10.3974609375 10 -10.3974609375 11 -10.3974609375
		 12 -9.5321370536576726 13 1.585475932272312 14 6.1503224762288848 15 6.7582292556762695
		 16 6.7582292556762695 17 6.7582292556762695 18 6.7407048377990728 19 6.4948826543810361
		 20 5.9947950304073538 21 5.4447531001750376 22 5.0096704445903075 23 4.7221771865880395
		 24 4.6597247123718262 25 4.6597247123718262 26 4.6597247123718262 27 4.6597247123718262
		 28 4.6597247123718262 29 4.6597247123718262 30 4.6597247123718262 31 4.6597247123718262
		 32 4.6597247123718262 33 4.6597247123718262 34 4.6597247123718262 38 4.2929716110229492
		 39 4.2275990779345181 40 1.424078433698164 41 -6.4520048618320223 42 -11.825875264644669
		 43 -11.21988978101524 44 -14.805885036291919 45 -18.503183920049306 46 -14.356296052156537
		 47 -13.762794113159325 48 -17.357111212239026 49 -13.779367577642564 50 -10.502436637878418
		 51 -10.502436637878418 52 -10.502436637878418 53 -10.502436637878418 54 -7.6782837616422812
		 55 4.3598594059382654 56 6.7582292556762695 57 6.2284942634641123 58 5.475782773636638
		 59 4.8716910915471967 60 4.6597247123718262 61 4.6597247123718262 62 4.6597247123718262
		 63 4.6597247123718262 64 4.6597247123718262 65 4.6597247123718262 66 4.6597247123718262
		 67 4.6597247123718262 68 4.6597247123718262 69 4.6597247123718262 70 4.6597247123718262
		 71 4.6597247123718262 72 4.6597247123718262 73 4.6597247123718262 74 4.6597247123718262
		 75 4.6597247123718262 76 4.6597247123718262 80 4.6773085594177246 81 4.5694347449167569
		 82 0.74049891718586514 83 -7.9018247417893805 84 -6.49440984233095 85 1.8343140692575166
		 86 5.5256785683568035 87 6.7041504650943118 88 6.7037012969733984 89 5.3759740261381319
		 90 -0.30390461542911712 91 -10.047101330757085 92 -1.5025430052663511 93 4.7911292043228411
		 94 7.3794387416083795 95 7.9383964133323426 96 7.8001042912768623 97 7.5320527699731619
		 98 7.1497359277480133 99 6.582562790650095 100 5.7217396000007623 101 4.9789410380806389
		 102 4.6597247123718262 103 5.1335389287739179 104 6.1270016803376333 105 6.7413789000924735
		 106 6.4992480558284633 107 6.0055190725537368 108 5.4581136218978443 109 5.0198985378336687
		 110 4.7291800598506164 111 4.6597247123718262 112 4.6597247123718262 113 4.6597247123718262
		 114 4.6597247123718262 115 4.6597247123718262 116 4.6597247123718262 117 4.6597247123718262
		 118 4.6597247123718262 119 4.6597247123718262 120 4.6597247123718262 121 4.6597247123718262
		 122 4.6597247123718262 123 4.6597247123718262 127 4.6773085594177246 128 4.7827068412620255
		 129 5.0865073733177422 130 5.5628334830437662 131 6.1195645824684792 132 6.5882968229935432
		 133 6.7267240809816435 134 6.187139816816182 135 4.4110549811333772 136 0.73793814641385025
		 137 -6.1480065638926105 138 -10.502436637878418 139 -10.502436637878418 140 -10.502436637878418
		 141 -10.502436637878418 142 -10.502436637878418 143 -9.6531011201824821 144 -6.9067527581494472
		 145 -2.9188940844762792 146 0.13573923684828207 147 0.58722135387636587 148 -1.3657847024959
		 149 -4.7217643956334872 150 -8.3116927077185618 151 -6.6807956388608067 152 3.5002526230353808
		 153 4.6597247123718262 154 5.1748260512623734 155 6.2349460467465203 156 6.7338240327030228
		 157 6.5317791392632971 158 6.1130199426106344 159 5.633120900311436 160 5.2077702943382427
		 161 4.8875603954433222 162 4.6927003412936017 163 4.6597247123718262 164 4.6597247123718262
		 165 4.6597247123718262 166 4.6597247123718262 167 4.6597247123718262 168 4.6597247123718262
		 169 4.6597247123718262 170 4.6597247123718262 171 4.6597247123718262 172 4.6597247123718262
		 173 4.6597247123718262 174 4.6597247123718262 175 4.6597247123718262;
createNode animCurveTA -n "J_hipCushion_R_rotateX";
	rename -uid "412256DB-47B2-56AA-8BD2-28B791C18EBC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -9.0992946624755859 2 -15.931563515098771
		 3 -28.415260424132107 4 -35.918390941871323 5 -37.018619543211805 6 -35.408838297980147
		 7 -31.434098119961025 8 -27.445616363525364 9 -28.614400135728765 10 -35.908759288464786
		 11 -41.526621760154285 12 -42.528802389543884 13 -42.450575231824601 14 -42.331483933351471
		 15 -42.268768310546875 16 -45.576085637316361 17 -49.955726784258502 18 -39.962507774353035
		 19 -36.782167458125471 20 -40.929147840331204 21 -34.897106703615584 22 -28.10934089341713
		 23 -23.163508345480665 24 -22.082077026367188 25 -22.082077026367188 26 -22.082077026367188
		 27 -22.082077026367188 28 -22.082077026367188 29 -22.082077026367188 30 -22.082077026367188
		 31 -22.082077026367188 32 -22.082077026367188 33 -22.082077026367188 34 -22.082077026367188
		 38 -9.0992946624755859 39 -12.883014055728086 40 -21.130134160878672 41 -29.037342033386459
		 42 -34.621936309814373 43 -40.753101157595445 44 -49.901213917194198 45 -58.239094570445275
		 46 -55.44769123139033 47 -56.074166259765541 48 -50.885530417072317 49 -44.376964105304125
		 50 -40.327245900290613 51 -48.455896297493652 52 -45.942246592424517 53 -43.357883300781303
		 54 -42.268768310546875 55 -42.268768310546875 56 -42.268768310546875 57 -41.733365301067359
		 58 -40.432492497145724 59 -38.654089339071348 60 -36.753014931273377 61 -34.39520955268695
		 62 -31.262994789697476 63 -27.684211573860996 64 -24.408517231332901 65 -22.459437699877498
		 66 -22.082077026367188 67 -22.082077026367188 68 -22.082077026367188 69 -22.082077026367188
		 70 -22.082077026367188 71 -22.082077026367188 72 -22.082077026367188 73 -22.082077026367188
		 74 -22.082077026367188 75 -22.082077026367188 76 -22.082077026367188 80 -9.0992946624755859
		 81 -17.207481052336767 82 -32.177694062556505 83 -41.10455199145953 84 -42.315833790123861
		 85 -38.571935103367586 86 -25.915698792978446 87 -10.239207237229143 88 -6.56578707924466
		 89 -19.287879105378998 90 -30.451811116959568 91 -40.791085433959992 92 -46.267656660303786
		 93 -51.422039633762211 94 -55.3825537989254 95 -57.153861115732965 96 -54.951710081311198
		 97 -49.175589228811681 98 -43.49748977320521 99 -41.493913855156897 100 -45.312617366233013
		 101 -39.907168907665202 102 -36.990806579589844 103 -41.535024107601984 104 -48.631784954405042
		 105 -39.703272193572879 106 -33.836803093297029 107 -27.88202202573359 108 -25.983265512615645
		 109 -16.960218611804684 110 -10.381101084091107 111 -8.8307580947875977 112 -8.8307580947875977
		 113 -8.8307580947875977 114 -8.8307580947875977 115 -8.8307580947875977 116 -8.8307580947875977
		 117 -8.8307580947875977 118 -8.8307580947875977 119 -8.8307580947875977 120 -8.8307580947875977
		 121 -8.8307580947875977 122 -8.8307580947875977 123 -8.8307580947875977 127 -9.0992946624755859
		 128 -12.253826312425376 129 -19.901630647123504 130 -28.788927661070851 131 -35.719779516760013
		 132 -40.053788790190502 133 -44.227958438769647 134 -50.069817406271454 135 -56.817081576955822
		 136 -62.062842890875807 137 -56.208378587839626 138 -56.504846410819404 139 -53.226067566871897
		 140 -48.075090911865438 141 -43.355047965074078 142 -40.390661611339858 143 -48.88093537562235
		 144 -47.993635318506357 145 -45.848319630583994 146 -43.504135728193731 147 -41.479684335462032
		 148 -39.755951313826522 149 -38.295971115637812 150 -37.340083774561805 151 -37.572913812536846
		 152 -39.578145409759202 153 -42.268768310546875 154 -47.281886920591646 155 -50.680641540670088
		 156 -39.73865397458335 157 -36.977296210311792 158 -39.29086363016517 159 -37.401533156025152
		 160 -31.329205320262279 161 -26.014058718803049 162 -22.650379600940134 163 -22.082077026367188
		 164 -22.082077026367188 165 -22.082077026367188 166 -22.082077026367188 167 -22.082077026367188
		 168 -22.082077026367188 169 -22.082077026367188 170 -22.082077026367188 171 -22.082077026367188
		 172 -22.082077026367188 173 -22.082077026367188 174 -22.082077026367188 175 -22.082077026367188;
createNode animCurveTA -n "J_hipCushion_R_rotateY";
	rename -uid "432A15C1-429A-28DA-7785-D093244534B5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.92230618000030518 2 1.6133654377217235
		 3 2.6685732948013658 4 2.8527080577063457 5 2.6788371257869157 6 2.5100363887527135
		 7 1.6478878303972613 8 0.4122972532510662 9 0.59929902996534212 10 2.0827238587648322
		 11 2.3404175990140765 12 2.0733754780414153 13 2.0893222025334834 14 2.1135712557179587
		 15 2.1263253688812256 16 2.3998198791824339 17 5.2236323170151389 18 16.075879829406741
		 19 14.212641774819781 20 4.5705054570254999 21 1.8343398805042337 22 1.7705219734550754
		 23 2.1199555370171068 24 2.2064495086669922 25 2.2064495086669922 26 2.2064495086669922
		 27 2.2064495086669922 28 2.2064495086669922 29 2.2064495086669922 30 2.2064495086669922
		 31 2.2064495086669922 32 2.2064495086669922 33 2.2064495086669922 34 2.2064495086669922
		 38 0.92230618000030518 39 1.5109094190127164 40 2.5324075905007546 41 3.0838331890106172
		 42 2.9054553004900674 43 2.6410179146462363 44 3.7622455187521808 45 10.626046518208934
		 46 22.845004314777039 47 23.814551467895509 48 22.773437890792319 49 19.576483175277545
		 50 16.17995355325052 51 4.9381565652750057 52 2.6565845290576866 53 2.1597604703903217
		 54 2.1263253688812256 55 2.1263253688812256 56 2.1263253688812256 57 2.205272470643727
		 58 2.3827670744608853 59 2.5898063846844841 60 2.7444248640952837 61 2.8157975387354295
		 62 2.787954178785788 63 2.6240805635324493 64 2.4034478206172203 65 2.2407425678795101
		 66 2.2064495086669922 67 2.2064495086669922 68 2.2064495086669922 69 2.2064495086669922
		 70 2.2064495086669922 71 2.2064495086669922 72 2.2064495086669922 73 2.2064495086669922
		 74 2.2064495086669922 75 2.2064495086669922 76 2.2064495086669922 80 0.92230618000030518
		 81 1.5788538281864626 82 2.7170517088983739 83 2.5775417819061439 84 2.3538484897086582
		 85 3.22648154572973 86 2.1196002855559106 87 0.89843668159173895 88 0.47979820591117778
		 89 -0.077113878327926155 90 8.9349726756557732 91 16.436945056915302 92 19.670670598261214
		 93 22.019984080598444 94 23.33043416960388 95 23.78375302518387 96 23.631792037916803
		 97 22.085639817090243 98 18.95436607406403 99 13.77365473983814 100 3.6152463087845375
		 101 2.5832892544070809 102 2.7336454391479492 103 2.6491710851618135 104 4.7191246671649649
		 105 16.054953536950791 106 13.447079030598847 107 6.8917857249599779 108 -0.09484992911997342
		 109 0.20215653818166052 110 0.84866370509981548 111 0.95241004228591908 112 0.95241004228591908
		 113 0.95241004228591908 114 0.95241004228591908 115 0.95241004228591908 116 0.95241004228591908
		 117 0.95241004228591908 118 0.95241004228591908 119 0.95241004228591908 120 0.95241004228591908
		 121 0.95241004228591908 122 0.95241004228591908 123 0.95241004228591908 127 0.92230618000030518
		 128 1.3263726786028609 129 2.1282176395592343 130 2.8771615998396221 131 2.9461376595905842
		 132 2.4194960894245803 133 2.0277614485518018 134 2.2508912963412917 135 4.0390140522552143
		 136 9.4249906304054729 137 22.615493800664556 138 23.850794585596955 139 23.688318702152852
		 140 21.905160339355565 141 18.969945916842445 142 16.299522370276989 143 6.2159600720065455
		 144 3.3810112481318146 145 2.3461693279970359 146 2.1038662123862588 147 2.2149795529722822
		 148 2.4208786641906692 149 2.5987948047847151 150 2.7011737421489483 151 2.673758350073574
		 152 2.4576125699557436 153 2.1263253688812256 154 2.5373717634698272 155 6.1413540201183627
		 156 16.014883164257011 157 14.458457755287546 158 7.3403036617822863 159 2.1966484000995017
		 160 1.6365449826834921 161 1.8947859417418993 162 2.1598527953450346 163 2.2064495086669922
		 164 2.2064495086669922 165 2.2064495086669922 166 2.2064495086669922 167 2.2064495086669922
		 168 2.2064495086669922 169 2.2064495086669922 170 2.2064495086669922 171 2.2064495086669922
		 172 2.2064495086669922 173 2.2064495086669922 174 2.2064495086669922 175 2.2064495086669922;
createNode animCurveTA -n "J_hipCushion_R_rotateZ";
	rename -uid "7FFE67A3-4A62-D1FD-9C2F-3EBF52C86546";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.2929716110229492 2 -4.1486617340295489
		 3 -4.4265075895457553 4 -6.1801818024295363 5 -6.5645064398474071 6 -5.5085550715454827
		 7 -4.0195332811934801 8 -3.4871557788848873 9 -3.4058561996500307 10 -4.4571861944298394
		 11 -7.0309747921771883 12 -7.9602457400438738 13 -7.9538040406959398 14 -7.9439532199879084
		 15 -7.9387402534484863 16 -6.9993830370063925 17 -1.8934388221386149 18 10.725986047744744
		 19 12.543155537422848 20 3.8166996118088141 21 -2.1396718151240917 22 -4.3994545217551559
		 23 -4.7262772678517972 24 -4.6597247123718262 25 -4.6597247123718262 26 -4.6597247123718262
		 27 -4.6597247123718262 28 -4.6597247123718262 29 -4.6597247123718262 30 -4.6597247123718262
		 31 -4.6597247123718262 32 -4.6597247123718262 33 -4.6597247123718262 34 -4.6597247123718262
		 38 -4.2929716110229492 39 -4.2120328217854297 40 -4.3660869324742491 41 -5.3800440692902107
		 42 -6.445311038335154 43 -6.5111510413398612 44 -4.5649350963789219 45 -0.050632505204054053
		 46 0.64478990874187425 47 -0.42193738222116589 48 3.4763030243218034 49 8.2652650341758491
		 50 10.468079118037164 51 -1.3382466726151834 52 -6.1003172719883016 53 -7.6721044731140005
		 54 -7.9387402534484863 55 -7.9387402534484863 56 -7.9387402534484863 57 -7.8164431624027397
		 58 -7.5226818602425709 59 -7.1289297096644049 60 -6.7053767019299606 61 -6.209520724252763
		 62 -5.6695193800487944 63 -5.2160996294167479 64 -4.8781087049020684 65 -4.6947717960665427
		 66 -4.6597247123718262 67 -4.6597247123718262 68 -4.6597247123718262 69 -4.6597247123718262
		 70 -4.6597247123718262 71 -4.6597247123718262 72 -4.6597247123718262 73 -4.6597247123718262
		 74 -4.6597247123718262 75 -4.6597247123718262 76 -4.6597247123718262 80 -4.2929716110229492
		 81 -4.0780366350525963 82 -4.1488194028947936 83 -6.9710669744359812 84 -7.532953369883427
		 85 -4.5019991537925108 86 -1.7985085282408284 87 -3.8789778407739037 88 -4.3143519582550915
		 89 -0.1882647835878678 90 12.301591544874638 91 10.273503208160381 92 7.0551507551749122
		 93 3.4284907493073788 94 0.32282465226913265 95 -1.1479748246199066 96 0.46226461661734886
		 97 4.8287405205624694 98 8.8098586661946161 99 7.9537026290780775 100 -3.0863535842906589
		 101 -6.3195822279226013 102 -6.7582292556762695 103 -6.1078864145960621 104 -1.9940009165387005
		 105 10.878092250720629 106 14.212917549720892 107 14.726033934249314 108 1.5471946876459586
		 109 -3.6049342010694541 110 -4.3558896435126186 111 -4.2855772972106934 112 -4.2855772972106934
		 113 -4.2855772972106934 114 -4.2855772972106934 115 -4.2855772972106934 116 -4.2855772972106934
		 117 -4.2855772972106934 118 -4.2855772972106934 119 -4.2855772972106934 120 -4.2855772972106934
		 121 -4.2855772972106934 122 -4.2855772972106934 123 -4.2855772972106934 127 -4.2929716110229492
		 128 -4.2533705408062232 129 -4.1373948812454024 130 -4.689873051596706 131 -6.2728492449478921
		 132 -7.5440698872744161 133 -7.9203116144655485 134 -7.3975290824994149 135 -5.7609239710057709
		 136 -3.0071697802372483 137 0.093666044995830935 138 -0.78324008825142566 139 1.5062261965922172
		 140 5.5302314949034015 141 8.9236961073581398 142 10.461151036817924 143 0.58272079590822878
		 144 -4.5502951648628196 145 -7.0053697353686317 146 -7.8311248538700955 147 -7.8237883767359842
		 148 -7.5003995765836935 149 -7.1268318856577517 150 -6.8593576309516759 151 -6.9071435422273098
		 152 -7.3941408341243102 153 -7.9387402534484863 154 -6.7234867580362492 155 -0.65885740189977771
		 156 10.884499950226882 157 12.519573217672914 158 7.3871997223295889 159 -0.52512602077332438
		 160 -3.6469773948284985 161 -4.6588493466985428 162 -4.7001196519704109 163 -4.6597247123718262
		 164 -4.6597247123718262 165 -4.6597247123718262 166 -4.6597247123718262 167 -4.6597247123718262
		 168 -4.6597247123718262 169 -4.6597247123718262 170 -4.6597247123718262 171 -4.6597247123718262
		 172 -4.6597247123718262 173 -4.6597247123718262 174 -4.6597247123718262 175 -4.6597247123718262;
createNode animCurveTA -n "J_hip_L_rotateX";
	rename -uid "D5999C30-4A80-F8CA-27D6-8AA9DEFCA2E3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -44.818275451660156 2 -44.818275451660156
		 3 -44.818275451660156 4 -44.818275451660156 5 -48.556795794026307 6 -63.545883290427298
		 7 -84.09083328969173 8 -89.523380920410034 9 -84.214637756347656 10 -84.214637756347656
		 11 -84.214637756347656 12 -85.193112960873336 13 -95.454199623380688 14 -81.993141242630685
		 15 -74.040245056152358 16 -74.040245056152358 17 -74.040245056152358 18 -73.90160075378418
		 19 -71.855024527374539 20 -66.888126087856946 21 -59.538468614174484 22 -51.642116998139052
		 23 -45.609284877777085 24 -44.28570556640625 25 -44.28570556640625 26 -44.28570556640625
		 27 -44.28570556640625 28 -44.28570556640625 29 -44.28570556640625 30 -44.28570556640625
		 31 -44.28570556640625 32 -44.28570556640625 33 -44.28570556640625 34 -44.28570556640625
		 38 -18.243440628051758 39 -27.860596238484955 40 -50.462015932407404 41 -71.340793914795
		 42 -76.971910011291286 43 -81.661082907871389 44 -64.451706473686841 45 -37.261784136714091
		 46 -31.823023626565107 47 -31.883644256591822 48 -41.817358956843542 49 -69.822881395691709
		 50 -83.558258056640625 51 -83.558258056640625 52 -83.558258056640625 53 -83.558258056640625
		 54 -85.217838289663177 55 -89.93950822884824 56 -74.040245056152358 57 -64.866425144166612
		 58 -56.012113468176665 59 -47.874926026694475 60 -44.28570556640625 61 -44.28570556640625
		 62 -44.28570556640625 63 -44.28570556640625 64 -44.28570556640625 65 -44.28570556640625
		 66 -44.28570556640625 67 -44.28570556640625 68 -44.28570556640625 69 -44.28570556640625
		 70 -44.28570556640625 71 -44.28570556640625 72 -44.28570556640625 73 -44.28570556640625
		 74 -44.28570556640625 75 -44.28570556640625 76 -44.28570556640625 80 -44.818275451660156
		 81 -55.207850838677025 82 -75.940903473513416 83 -86.870723270299365 84 -91.190318474205597
		 85 -97.74190514132421 86 -87.987207249280942 87 -77.932983661573829 88 -76.037131487015813
		 89 -85.647755572367402 90 -97.180550706752811 91 -85.022618103027469 92 -100.64004748428111
		 93 -98.677395186583283 94 -91.716529141033419 95 -85.489970518297127 96 -81.978598503028408
		 97 -79.623821593466246 98 -76.977498050151084 99 -72.313179162161745 100 -62.980175102600818
		 101 -51.025129206748552 102 -44.28570556640625 103 -53.713859233310856 104 -67.990460141366611
		 105 -73.906933592630878 106 -71.892187791688045 107 -67.01597544813481 108 -59.737857280998824
		 109 -51.852953167960642 110 -45.75862111473073 111 -44.28570556640625 112 -44.28570556640625
		 113 -44.28570556640625 114 -44.28570556640625 115 -44.28570556640625 116 -44.28570556640625
		 117 -44.28570556640625 118 -44.28570556640625 119 -44.28570556640625 120 -44.28570556640625
		 121 -44.28570556640625 122 -44.28570556640625 123 -44.28570556640625 127 -44.818275451660156
		 128 -46.833804891566963 129 -51.909549968821253 130 -58.401067396313003 131 -64.898488602852098
		 132 -70.821660135892273 133 -76.680003956678149 134 -83.809810578845656 135 -91.669105876952102
		 136 -97.852409401212569 137 -95.376391347183286 138 -83.558258056640625 139 -83.558258056640625
		 140 -83.558258056640625 141 -83.558258056640625 142 -83.558258056640625 143 -88.351228437968501
		 144 -100.49348153673527 145 -114.43174436420621 146 -123.37230569609829 147 -124.58958839736981
		 148 -119.1369214180928 149 -108.35463813888795 150 -94.066737125630638 151 -79.928997288615861
		 152 -66.452359088722687 153 -44.28570556640625 154 -54.46596864500512 155 -69.260331951433443
		 156 -73.848353496901836 157 -72.194552907376149 158 -68.185366859744093 159 -62.396676579908423
		 160 -55.509894290132237 161 -49.123101096712901 162 -44.983597512880991 163 -44.28570556640625
		 164 -44.28570556640625 165 -44.28570556640625 166 -44.28570556640625 167 -44.28570556640625
		 168 -44.28570556640625 169 -44.28570556640625 170 -44.28570556640625 171 -44.28570556640625
		 172 -44.28570556640625 173 -44.28570556640625 174 -44.28570556640625 175 -44.28570556640625;
createNode animCurveTA -n "J_hip_L_rotateY";
	rename -uid "762AE879-409A-F961-BF98-59908B8155FE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.4010009765625 2 -2.4010009765625 3 -2.4010009765625
		 4 -2.4010009765625 5 -2.0200542876325169 6 -1.3593933312648039 7 -6.7060924416615686
		 8 -25.306837570190673 9 -35.2919921875 10 -35.2919921875 11 -35.2919921875 12 -33.174764026681821
		 13 -6.6129115116672157 14 -0.54507430873385254 15 -0.84301412105560303 16 -0.84301412105560303
		 17 -0.84301412105560303 18 -0.86811660265922475 19 -1.2076445603474137 20 -1.8143717756388449
		 21 -2.316374304190274 22 -2.5159042219766943 23 -2.5117275649998461 24 -2.4931201934814453
		 25 -2.4931201934814453 26 -2.4931201934814453 27 -2.4931201934814453 28 -2.4931201934814453
		 29 -2.4931201934814453 30 -2.4931201934814453 31 -2.4931201934814453 32 -2.4931201934814453
		 33 -2.4931201934814453 34 -2.4931201934814453 38 -1.1520745754241943 39 -0.57000123962299654
		 40 -0.83821300541564225 41 -13.332151803971424 42 -33.371145158767654 43 -36.462321995268042
		 44 -35.304070071998758 45 -14.304485479238375 46 15.331196970205722 47 16.511490898131822
		 48 -14.277275486073922 49 -34.722465945147079 50 -35.226123809814453 51 -35.226123809814453
		 52 -35.226123809814453 53 -35.226123809814453 54 -28.902641505391113 55 -2.4586401321688571
		 56 -0.84301412105560303 57 -2.1795536571750955 58 -2.91019744190229 59 -2.7936596812490224
		 60 -2.4931201934814453 61 -2.4931201934814453 62 -2.4931201934814453 63 -2.4931201934814453
		 64 -2.4931201934814453 65 -2.4931201934814453 66 -2.4931201934814453 67 -2.4931201934814453
		 68 -2.4931201934814453 69 -2.4931201934814453 70 -2.4931201934814453 71 -2.4931201934814453
		 72 -2.4931201934814453 73 -2.4931201934814453 74 -2.4931201934814453 75 -2.4931201934814453
		 76 -2.4931201934814453 80 -2.4010009765625 81 -1.4684722282690148 82 -4.8484932853600231
		 83 -23.569219763733592 84 -25.649857134993599 85 -6.7469475205292291 86 -0.96830932762822508
		 87 -0.37166241820064794 88 -0.60956346020697838 89 -1.2790393908283004 90 -10.187398228124826
		 91 -34.391843223571634 92 -13.64840621222706 93 -2.1041490889895846 94 1.5811664329780502
		 95 1.8069502662891661 96 1.2040440543862503 97 0.55986576021753853 98 -0.17226603378110325
		 99 -1.0723752857150608 100 -2.1008067967149517 101 -2.5506738573880452 102 -2.4931201934814453
		 103 -2.4385214291409665 104 -1.6366290630873779 105 -0.86715105638896628 106 -1.2017165188853312
		 107 -1.8033055201758252 108 -2.3059082658737897 109 -2.5145374988698643 110 -2.5127826377258815
		 111 -2.4931201934814453 112 -2.4931201934814453 113 -2.4931201934814453 114 -2.4931201934814453
		 115 -2.4931201934814453 116 -2.4931201934814453 117 -2.4931201934814453 118 -2.4931201934814453
		 119 -2.4931201934814453 120 -2.4931201934814453 121 -2.4931201934814453 122 -2.4931201934814453
		 123 -2.4931201934814453 127 -2.4010009765625 128 -2.5355400984336001 129 -2.7154296601354924
		 130 -2.6076446302681258 131 -2.084010702730775 132 -1.2806057090144529 133 -0.52762496767804679
		 134 -0.41868335929207906 135 -2.2894886963862713 136 -8.1944244304045917 137 -22.924370178569365
		 138 -35.226123809814453 139 -35.226123809814453 140 -35.226123809814453 141 -35.226123809814453
		 142 -35.226123809814453 143 -36.823198741095368 144 -38.627852411789149 145 -37.457592563947109
		 146 -34.889672853508728 147 -34.373363631167415 148 -36.172032846168563 149 -38.052559964880651
		 150 -37.425169720109707 151 -25.904839301406234 152 -1.7229253255564694 153 -2.4931201934814453
		 154 -2.419912843623734 155 -1.5234237968497808 156 -0.87813088757823565 157 -1.1605113895872414
		 158 -1.682391093484664 159 -2.1727348135619557 160 -2.4570993904404599 161 -2.5298657988832924
		 162 -2.5036602879770764 163 -2.4931201934814453 164 -2.4931201934814453 165 -2.4931201934814453
		 166 -2.4931201934814453 167 -2.4931201934814453 168 -2.4931201934814453 169 -2.4931201934814453
		 170 -2.4931201934814453 171 -2.4931201934814453 172 -2.4931201934814453 173 -2.4931201934814453
		 174 -2.4931201934814453 175 -2.4931201934814453;
createNode animCurveTA -n "J_hip_L_rotateZ";
	rename -uid "1B5F8EBC-4505-C8F0-A49B-28A181DA8A35";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 9.8335046768188477 2 9.8335046768188477
		 3 9.8335046768188477 4 9.8335046768188477 5 9.9366897222452408 6 8.4523374625614434
		 7 2.0747830588294196 8 -4.7190798206329854 9 -6.8170261383056641 10 -6.8170261383056641
		 11 -6.8170261383056641 12 -5.8922574520784678 13 6.1700507234248345 14 12.504187573150702
		 15 13.800257682800293 16 13.800257682800293 17 13.800257682800293 18 13.77300768661499
		 19 13.38290039418181 20 12.53696992806918 21 11.50852789466439 22 10.600113605399134
		 23 9.9545519838527738 24 9.8107662200927752 25 9.8107662200927752 26 9.8107662200927752
		 27 9.8107662200927752 28 9.8107662200927752 29 9.8107662200927752 30 9.8107662200927752
		 31 9.8107662200927752 32 9.8107662200927752 33 9.8107662200927752 34 9.8107662200927752
		 38 8.6784248352050781 39 8.5232488759022278 40 3.1169795978532076 41 -8.6132361412051921
		 42 -11.887507143974455 43 -8.5559338267335701 44 -19.702952903887709 45 -34.823505612535371
		 46 -31.221760097550519 47 -30.284496765136922 48 -32.000241235231755 49 -16.545875202029666
		 50 -7.1959409713745117 51 -7.1959409713745117 52 -7.1959409713745117 53 -7.1959409713745117
		 54 -4.0082616520218384 55 9.7605524310819103 56 13.800257682800293 57 13.091328878078368
		 58 11.682110071628275 59 10.341540874388729 60 9.8107662200927752 61 9.8107662200927752
		 62 9.8107662200927752 63 9.8107662200927752 64 9.8107662200927752 65 9.8107662200927752
		 66 9.8107662200927752 67 9.8107662200927752 68 9.8107662200927752 69 9.8107662200927752
		 70 9.8107662200927752 71 9.8107662200927752 72 9.8107662200927752 73 9.8107662200927752
		 74 9.8107662200927752 75 9.8107662200927752 76 9.8107662200927752 80 9.8335046768188477
		 81 9.5062936922450607 82 3.2953498996709447 83 -6.3445694491226865 84 -2.4291234101808539
		 85 6.8268804509742891 86 11.465592687602493 87 13.54018947396959 88 13.616567828826778
		 89 11.279913224931976 90 4.1079705068846728 91 -6.4041133880614574 92 3.4864803108909594
		 93 10.591363126019569 94 14.098832147386267 95 15.167537670151304 96 15.148684307012422
		 97 14.85980262529282 98 14.357790457881203 99 13.509578564085936 100 12.035238224892439
		 101 10.539803801775012 102 9.8107662200927752 103 10.850534885124238 104 12.750384801040667
		 105 13.774055835264067 106 13.389891361526072 107 12.556302312350596 108 11.534479962896734
		 109 10.622712109393801 110 9.9705086746021081 111 9.8107662200927752 112 9.8107662200927752
		 113 9.8107662200927752 114 9.8107662200927752 115 9.8107662200927752 116 9.8107662200927752
		 117 9.8107662200927752 118 9.8107662200927752 119 9.8107662200927752 120 9.8107662200927752
		 121 9.8107662200927752 122 9.8107662200927752 123 9.8107662200927752 127 9.8335046768188477
		 128 10.094687672853487 129 10.80363052168097 130 11.809543958077196 131 12.847788983022649
		 132 13.584726892853288 133 13.634540988707608 134 12.538742698306166 135 9.8135680734939665
		 136 5.252625360812317 137 -2.0108083639884566 138 -7.1959409713745117 139 -7.1959409713745117
		 140 -7.1959409713745117 141 -7.1959409713745117 142 -7.1959409713745117 143 -3.6480715839182949
		 144 5.9707604660584677 145 17.181298568698612 146 24.037188251286217 147 24.888856431912338
		 148 20.744478410000795 149 12.220146836509 150 0.91603186250307878 151 -3.2390029787018766
		 152 7.5026989183214905 153 9.8107662200927752 154 10.936875534941564 155 12.943727256009391
		 156 13.762406322752943 157 13.443847604691994 158 12.743986550243516 159 11.876513979720823
		 160 11.026593266960674 161 10.329840183702059 162 9.8867894548591337 163 9.8107662200927752
		 164 9.8107662200927752 165 9.8107662200927752 166 9.8107662200927752 167 9.8107662200927752
		 168 9.8107662200927752 169 9.8107662200927752 170 9.8107662200927752 171 9.8107662200927752
		 172 9.8107662200927752 173 9.8107662200927752 174 9.8107662200927752 175 9.8107662200927752;
createNode animCurveTA -n "J_hip_R_rotateX";
	rename -uid "90E2D520-4A59-569B-AAB2-E8877544814D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -18.243440628051758 2 -31.946032762540529
		 3 -56.973477881801095 4 -71.936587999321262 5 -74.09516850561026 6 -70.896799132823887
		 7 -62.909149397333998 8 -54.867496673583929 9 -57.215321587427923 10 -71.875077565176355
		 11 -83.013708903676033 12 -84.932061285797431 13 -84.778325823102676 14 -84.544298934625118
		 15 -84.421066284179688 16 -91.089178184830317 17 -100.40548890927379 18 -82.699817367553734
		 19 -74.569356404752014 20 -82.026614362697202 21 -69.851970691178266 22 -56.276253780473937
		 23 -46.435158223521938 24 -44.28570556640625 25 -44.28570556640625 26 -44.28570556640625
		 27 -44.28570556640625 28 -44.28570556640625 29 -44.28570556640625 30 -44.28570556640625
		 31 -44.28570556640625 32 -44.28570556640625 33 -44.28570556640625 34 -44.28570556640625
		 38 -18.243440628051758 39 -25.848577821472038 40 -42.418030333369693 41 -58.264788360596164
		 42 -69.354637049356938 43 -81.533593425338609 44 -99.98494573005452 45 -118.66834759479943
		 46 -121.95863982971045 47 -124.14851989746079 48 -112.57927536499207 49 -95.235137924933142
		 50 -83.602267259053264 51 -97.342634332150595 52 -91.890398997015211 53 -86.609377136230577
		 54 -84.421066284179688 55 -84.421066284179688 56 -84.421066284179688 57 -83.370475889270878
		 58 -80.816148157963141 59 -77.318961836464482 60 -73.569803620020721 61 -68.897471275640811
		 62 -62.663162786197894 63 -55.510791479392751 64 -48.95072842262207 65 -45.042686249650281
		 66 -44.28570556640625 67 -44.28570556640625 68 -44.28570556640625 69 -44.28570556640625
		 70 -44.28570556640625 71 -44.28570556640625 72 -44.28570556640625 73 -44.28570556640625
		 74 -44.28570556640625 75 -44.28570556640625 76 -44.28570556640625 80 -18.243440628051758
		 81 -34.491066515120778 82 -64.485879866020952 83 -82.203291113457823 84 -84.56253428566859
		 85 -77.285136323467825 86 -51.924949498305175 87 -20.517128832778329 88 -13.151569737576732
		 89 -38.555527611371645 90 -60.100405460154562 91 -84.810198974609463 92 -99.56799555576093
		 93 -112.94759645477914 94 -122.31028396107568 95 -126.1757133044126 96 -121.81545503600087
		 97 -108.31594924586153 98 -92.773261070361343 99 -85.410313848300802 100 -90.838675299210152
		 101 -79.84755006699362 102 -74.040245056152358 103 -83.107201100991304 104 -97.664096667308968
		 105 -82.08783674838574 106 -67.604457061324524 107 -54.148316793005513 108 -51.903749386832821
		 109 -33.903623221442565 110 -20.79764381231881 111 -17.709499359130859 112 -17.709499359130859
		 113 -17.709499359130859 114 -17.709499359130859 115 -17.709499359130859 116 -17.709499359130859
		 117 -17.709499359130859 118 -17.709499359130859 119 -17.709499359130859 120 -17.709499359130859
		 121 -17.709499359130859 122 -17.709499359130859 123 -17.709499359130859 127 -18.243440628051758
		 128 -24.576342506817795 129 -39.92170844045998 130 -57.74682909477292 131 -71.55064905395605
		 132 -80.065936732986728 133 -88.315798843458722 134 -100.00946638229239 135 -113.75812081478132
		 136 -125.72717286436929 137 -123.19593111422625 138 -125.01250420041299 139 -118.41528178623801
		 140 -105.70815356445368 141 -92.418971703046054 142 -83.816906497041131 143 -98.441381679807421
		 144 -96.124716975322443 145 -91.626730552277706 146 -86.885926010238776 147 -82.866124533860756
		 148 -79.474672746327499 149 -76.606985220101436 150 -74.727750982381878 151 -75.185576312198265
		 152 -79.130395702271201 153 -84.421066284179688 154 -94.51733197839576 155 -102.05059630381012
		 156 -82.14396331254153 157 -75.05882230808642 158 -78.756065410688862 159 -74.879611703814263
		 160 -62.701929014507009 161 -52.102409693343439 162 -45.415172118595727 163 -44.28570556640625
		 164 -44.28570556640625 165 -44.28570556640625 166 -44.28570556640625 167 -44.28570556640625
		 168 -44.28570556640625 169 -44.28570556640625 170 -44.28570556640625 171 -44.28570556640625
		 172 -44.28570556640625 173 -44.28570556640625 174 -44.28570556640625 175 -44.28570556640625;
createNode animCurveTA -n "J_hip_R_rotateY";
	rename -uid "61CFD10F-4F68-64F5-E6B7-27BEBA4C608A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.1520745754241943 2 2.0179325217616841
		 3 2.8645695885094633 4 1.5237602313429697 5 0.85761579645374109 6 1.3536217329970499
		 7 0.94993471817600417 8 -0.83084623861314488 9 -0.51118528802454499 10 1.1168665293164517
		 11 -0.57500419004181647 12 -1.7785647026300444 13 -1.7367265629193627 14 -1.673014552259932
		 15 -1.6394516229629517 16 -0.90712369935247716 17 7.1224751167602474 18 35.141517593383803
		 19 33.004555997702482 20 10.536904276081891 21 2.1373237314467488 22 1.2649810716381393
		 23 2.2042793911330589 24 2.4931201934814453 25 2.4931201934814453 26 2.4931201934814453
		 27 2.4931201934814453 28 2.4931201934814453 29 2.4931201934814453 30 2.4931201934814453
		 31 2.4931201934814453 32 2.4931201934814453 33 2.4931201934814453 34 2.4931201934814453
		 38 1.1520745754241943 39 2.0395455402468312 40 3.2996333730922256 41 3.142821660041752
		 42 1.6212041342258723 43 0.40070903932550339 44 2.6958374106337599 45 16.006751783798972
		 46 34.630556595035102 47 34.771613769531328 48 38.311234684924806 49 38.749317749159637
		 50 35.143224575825265 51 7.2023887719993542 52 0.12373746722258921 53 -1.5359640598297069
		 54 -1.6394516229629517 55 -1.6394516229629517 56 -1.6394516229629517 57 -1.352872935598872
		 58 -0.68571244816137589 59 0.15325071587742189 60 0.92239888614869514 61 1.6199347283074053
		 62 2.2189304692642167 63 2.5126870319882864 64 2.5679228199699091 65 2.5114816476511113
		 66 2.4931201934814453 67 2.4931201934814453 68 2.4931201934814453 69 2.4931201934814453
		 70 2.4931201934814453 71 2.4931201934814453 72 2.4931201934814453 73 2.4931201934814453
		 74 2.4931201934814453 75 2.4931201934814453 76 2.4931201934814453 80 1.1520745754241943
		 81 1.8753489287768546 82 2.7529977074441185 83 -0.070943891909173593 84 -0.97929989340952184
		 85 2.8709269114909333 86 3.1624343906149526 87 1.0933899074275917 88 0.47834126437114893
		 89 0.21026179230604747 90 22.844517722082443 91 35.407479286193869 92 37.669531705089163
		 93 37.07771011630696 94 35.018203394781104 95 33.711418476659446 96 35.700110439978566
		 97 38.938217739264168 98 38.299016836957726 99 29.212367998548281 100 3.9835955093489241
		 101 0.50800286690924734 102 0.84301412105560303 103 0.59864434206148431 104 6.3406950236445674
		 105 35.197285437827205 106 32.344803751264202 107 19.673457017104962 108 0.59803034146497547
		 109 -0.6338448198574006 110 0.89738692630443906 111 1.2335032224655151 112 1.2335032224655151
		 113 1.2335032224655151 114 1.2335032224655151 115 1.2335032224655151 116 1.2335032224655151
		 117 1.2335032224655151 118 1.2335032224655151 119 1.2335032224655151 120 1.2335032224655151
		 121 1.2335032224655151 122 1.2335032224655151 123 1.2335032224655151 127 1.1520745754241943
		 128 1.7167465218555296 129 2.7138030117923178 130 3.1212221098901862 131 1.659888861307355
		 132 -0.58686187590108219 133 -2.0359370075881102 134 -1.9669847851999998 135 1.40249840334122
		 136 11.020622286200847 137 33.609857721572041 138 34.355164627154736 139 37.230240859303983
		 140 39.493893493652301 141 38.42724967339737 142 35.336273591041802 143 10.719799206555031
		 144 2.2604365578001455 145 -1.0417928113136266 146 -1.7583026876647201 147 -1.3085320749527911
		 148 -0.51912452528657282 149 0.2148153252976378 150 0.68072072074698609 151 0.57236637040871652
		 152 -0.36431970842665812 153 -1.6394516229629517 154 -0.67015526380391788 155 9.4967850553719302
		 156 35.149011960571315 157 33.459420564742388 158 17.640033305487069 159 3.6343496901230137
		 160 1.1473610317559568 161 1.5531451232898457 162 2.3370845310647397 163 2.4931201934814453
		 164 2.4931201934814453 165 2.4931201934814453 166 2.4931201934814453 167 2.4931201934814453
		 168 2.4931201934814453 169 2.4931201934814453 170 2.4931201934814453 171 2.4931201934814453
		 172 2.4931201934814453 173 2.4931201934814453 174 2.4931201934814453 175 2.4931201934814453;
createNode animCurveTA -n "J_hip_R_rotateZ";
	rename -uid "DCB0E00A-493F-E384-7C80-D6B5575E48CB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -8.6784248352050781 2 -8.5902243236100606
		 3 -9.5724793478103951 4 -12.852288367591788 5 -13.417649973699843 6 -11.450704485901733
		 7 -8.3117909485133534 8 -6.7753967514038038 9 -6.6957870592436413 10 -9.2907470170318991
		 11 -13.841035340310793 12 -15.227947249607164 13 -15.23265066547053 14 -15.239624921842498
		 15 -15.243189811706543 16 -13.637224455771433 17 -7.2071988204595296 18 7.8664146556854009
		 19 13.991261025835156 20 3.6483809192415735 21 -4.9742618771081135 22 -9.1129753119223373
		 23 -9.9079335940127464 24 -9.8107662200927752 25 -9.8107662200927752 26 -9.8107662200927752
		 27 -9.8107662200927752 28 -9.8107662200927752 29 -9.8107662200927752 30 -9.8107662200927752
		 31 -9.8107662200927752 32 -9.8107662200927752 33 -9.8107662200927752 34 -9.8107662200927752
		 38 -8.6784248352050781 39 -8.659767125946324 40 -9.3565802108024982 41 -11.573789520263762
		 42 -13.387200479825326 43 -13.16323034020388 44 -10.450256651946326 45 -9.4857421976206293
		 46 -21.760807844321135 47 -24.749433059692286 48 -16.142755831340967 49 -1.8958122615458721
		 50 7.1580579491168734 51 -5.9802606161659426 52 -12.262936544878789 53 -14.733305397033668
		 54 -15.243189811706543 55 -15.243189811706543 56 -15.243189811706543 57 -15.115730627783309
		 58 -14.790256703743319 59 -14.310473119689483 60 -13.718231308512976 61 -12.922250497282739
		 62 -11.965471653947962 63 -11.057050139202126 64 -10.317283942231086 65 -9.8932100944616383
		 66 -9.8107662200927752 67 -9.8107662200927752 68 -9.8107662200927752 69 -9.8107662200927752
		 70 -9.8107662200927752 71 -9.8107662200927752 72 -9.8107662200927752 73 -9.8107662200927752
		 74 -9.8107662200927752 75 -9.8107662200927752 76 -9.8107662200927752 80 -8.6784248352050781
		 81 -8.4510156959554799 82 -9.0694272047025635 83 -13.907625005577753 84 -14.684286193111284
		 85 -9.9563812147161688 86 -4.3675302388791142 87 -7.8569596058251721 88 -8.639435606534219
		 89 -0.4594232231534166 90 18.562832060905752 91 6.3696267247199305 92 -4.8405455659921
		 93 -15.427019627939963 94 -22.873335215711425 95 -25.933346086034955 96 -23.033189209650772
		 97 -12.628671264666099 98 0.06165635084560149 99 4.4190671393417995 100 -7.8875470879915595
		 101 -12.823404204675086 102 -13.800257682800293 103 -12.454180389384922 104 -6.9610679510281672
		 105 8.2786142673481624 106 18.81404359103972 107 25.120616236601077 108 2.9026235845831745
		 109 -7.1043950023927378 110 -8.7922164640361853 111 -8.6673097610473633 112 -8.6673097610473633
		 113 -8.6673097610473633 114 -8.6673097610473633 115 -8.6673097610473633 116 -8.6673097610473633
		 117 -8.6673097610473633 118 -8.6673097610473633 119 -8.6673097610473633 120 -8.6673097610473633
		 121 -8.6673097610473633 122 -8.6673097610473633 123 -8.6673097610473633 127 -8.6784248352050781
		 128 -8.6928986649269984 129 -8.7565111007097602 130 -10.184574618905106 131 -13.074711487641871
		 132 -14.864312617076525 133 -15.00548090706064 134 -13.890322749572581 135 -12.351184361817831
		 136 -12.983751552752128 137 -22.409142246052056 138 -25.406614511444403 139 -21.12642133065674
		 140 -10.816229770660865 141 0.34184313643889097 142 7.0013468038001774 143 -3.7990128477725644
		 144 -10.127882945608059 145 -13.575715557163219 146 -14.959180712277806 147 -15.148156029211414
		 148 -14.809246105257349 149 -14.326651587140809 150 -13.94980756163841 151 -14.006236974551591
		 152 -14.650772759760315 153 -15.243189811706543 154 -13.181760538556103 155 -5.9195003110315323
		 156 8.3055015445886955 157 13.718144629083763 158 8.6631956801523167 159 -2.2951519546308248
		 160 -7.6199926494479691 161 -9.6753743813232376 162 -9.872506772130528 163 -9.8107662200927752
		 164 -9.8107662200927752 165 -9.8107662200927752 166 -9.8107662200927752 167 -9.8107662200927752
		 168 -9.8107662200927752 169 -9.8107662200927752 170 -9.8107662200927752 171 -9.8107662200927752
		 172 -9.8107662200927752 173 -9.8107662200927752 174 -9.8107662200927752 175 -9.8107662200927752;
createNode animCurveTA -n "J_jaw_rotateX";
	rename -uid "9ED94637-4485-B071-D824-E9A73C0517E6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 3.7200000286102295 2 3.7200000286102295
		 3 3.7200000286102295 4 3.7200000286102295 5 3.7200000286102295 6 3.7200000286102295
		 7 3.7200000286102295 8 3.7200000286102295 9 3.7200000286102295 10 3.7200000286102295
		 11 3.7200000286102295 12 3.7200000286102295 13 3.7200000286102295 14 3.7200000286102295
		 15 3.7200000286102295 16 3.7200000286102295 17 3.7200000286102295 18 3.7200000286102295
		 19 3.7200000286102295 20 3.7200000286102295 21 3.7200000286102295 22 3.7200000286102295
		 23 3.7200000286102295 24 3.7200000286102295 25 3.7200000286102295 26 3.7200000286102295
		 27 3.7200000286102295 28 3.7200000286102295 29 3.7200000286102295 30 3.7200000286102295
		 31 3.7200000286102295 32 3.7200000286102295 33 3.7200000286102295 34 3.7200000286102295
		 38 3.7200000286102295 39 3.7200000286102295 40 3.7200000286102295 41 3.7200000286102295
		 42 3.7200000286102295 43 3.7200000286102295 44 3.7200000286102295 45 3.7200000286102295
		 46 3.7200000286102295 47 3.7200000286102295 48 3.7200000286102295 49 3.7200000286102295
		 50 3.7200000286102295 51 3.7200000286102295 52 3.7200000286102295 53 3.7200000286102295
		 54 3.7200000286102295 55 3.7200000286102295 56 3.7200000286102295 57 3.7200000286102295
		 58 3.7200000286102295 59 3.7200000286102295 60 3.7200000286102295 61 3.7200000286102295
		 62 3.7200000286102295 63 3.7200000286102295 64 3.7200000286102295 65 3.7200000286102295
		 66 3.7200000286102295 67 3.7200000286102295 68 3.7200000286102295 69 3.7200000286102295
		 70 3.7200000286102295 71 3.7200000286102295 72 3.7200000286102295 73 3.7200000286102295
		 74 3.7200000286102295 75 3.7200000286102295 76 3.7200000286102295 80 3.7200000286102295
		 81 3.7200000286102295 82 3.7200000286102295 83 3.7200000286102295 84 3.7200000286102295
		 85 3.7200000286102295 86 3.7200000286102295 87 3.7200000286102295 88 3.7200000286102295
		 89 3.7200000286102295 90 3.7200000286102295 91 3.7200000286102295 92 3.7200000286102295
		 93 3.7200000286102295 94 3.7200000286102295 95 3.7200000286102295 96 3.7200000286102295
		 97 3.7200000286102295 98 3.7200000286102295 99 3.7200000286102295 100 3.7200000286102295
		 101 3.7200000286102295 102 3.7200000286102295 103 3.7200000286102295 104 3.7200000286102295
		 105 3.7200000286102295 106 3.7200000286102295 107 3.7200000286102295 108 3.7200000286102295
		 109 3.7200000286102295 110 3.7200000286102295 111 3.7200000286102295 112 3.7200000286102295
		 113 3.7200000286102295 114 3.7200000286102295 115 3.7200000286102295 116 3.7200000286102295
		 117 3.7200000286102295 118 3.7200000286102295 119 3.7200000286102295 120 3.7200000286102295
		 121 3.7200000286102295 122 3.7200000286102295 123 3.7200000286102295 127 3.7200000286102295
		 128 3.7200000286102295 129 3.7200000286102295 130 3.7200000286102295 131 3.7200000286102295
		 132 3.7200000286102295 133 3.7200000286102295 134 3.7200000286102295 135 3.7200000286102295
		 136 3.7200000286102295 137 3.7200000286102295 138 3.7200000286102295 139 3.7200000286102295
		 140 3.7200000286102295 141 3.7200000286102295 142 3.7200000286102295 143 3.7200000286102295
		 144 3.7200000286102295 145 3.7200000286102295 146 3.7200000286102295 147 3.7200000286102295
		 148 3.7200000286102295 149 3.7200000286102295 150 3.7200000286102295 151 3.7200000286102295
		 152 3.7200000286102295 153 3.7200000286102295 154 3.7200000286102295 155 3.7200000286102295
		 156 3.7200000286102295 157 3.7200000286102295 158 3.7200000286102295 159 3.7200000286102295
		 160 3.7200000286102295 161 3.7200000286102295 162 3.7200000286102295 163 3.7200000286102295
		 164 3.7200000286102295 165 3.7200000286102295 166 3.7200000286102295 167 3.7200000286102295
		 168 3.7200000286102295 169 3.7200000286102295 170 3.7200000286102295 171 3.7200000286102295
		 172 3.7200000286102295 173 3.7200000286102295 174 3.7200000286102295 175 3.7200000286102295;
createNode animCurveTA -n "J_knee_L_rotateX";
	rename -uid "5B880886-4ECD-E9D5-4326-C7A42C945CF9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 56.503208160400391 2 56.503208160400391
		 3 56.503208160400391 4 56.503208160400391 5 61.501351257127865 6 80.203425502777378
		 7 105.54071989276214 8 130.54708721923853 9 140.99409484863281 10 140.99409484863281
		 11 140.99409484863281 12 138.36750111044799 13 103.16003369031691 14 76.949273244877347
		 15 63.671779632568352 16 63.671779632568352 17 63.671779632568352 18 63.729182327270507
		 19 64.411850405196759 20 64.971485902296436 21 63.827333264483912 22 60.720112845857223
		 23 57.358140609702275 24 56.503208160400391 25 56.503208160400391 26 56.503208160400391
		 27 56.503208160400391 28 56.503208160400391 29 56.503208160400391 30 56.503208160400391
		 31 56.503208160400391 32 56.503208160400391 33 56.503208160400391 34 56.503208160400391
		 38 57.515975952148445 39 69.209034517262211 40 93.531362919995473 41 120.83686950683706
		 42 140.68932686360677 43 143.79821379650525 44 152.31591173805228 45 158.83814911594513
		 46 156.52435334934174 47 155.92196472167976 48 156.66954255357078 49 148.44904028530462
		 50 140.99409484863281 51 140.99409484863281 52 140.99409484863281 53 140.99409484863281
		 54 131.83913227234362 55 90.258727614872029 56 63.671779632568352 57 57.332851274571496
		 58 56.651675416304137 59 56.705548580520016 60 56.503208160400391 61 56.503208160400391
		 62 56.503208160400391 63 56.503208160400391 64 56.503208160400391 65 56.503208160400391
		 66 56.503208160400391 67 56.503208160400391 68 56.503208160400391 69 56.503208160400391
		 70 56.503208160400391 71 56.503208160400391 72 56.503208160400391 73 56.503208160400391
		 74 56.503208160400391 75 56.503208160400391 76 56.503208160400391 80 56.503208160400391
		 81 70.911249747716965 82 99.275788155964349 83 129.4597840819072 84 129.84255927450408
		 85 103.61573210068727 86 84.237157252142353 87 68.771044981236471 88 66.16852221512768
		 89 82.747762737779695 90 109.82373138792251 91 139.9945793151854 92 115.43125497393703
		 93 93.625427227883364 94 76.106091370270761 95 65.183266402312768 96 61.762858019491432
		 97 61.479266968795244 98 62.601550874294922 99 63.845303553224412 100 63.893530770305176
		 101 60.251371448607841 102 56.503208160400391 103 61.382283918808753 104 64.634774232598375
		 105 63.726974379919014 106 64.400714129618251 107 64.979461139137243 108 63.874486339844815
		 109 60.827635163612051 110 57.447636513748883 111 56.503208160400391 112 56.503208160400391
		 113 56.503208160400391 114 56.503208160400391 115 56.503208160400391 116 56.503208160400391
		 117 56.503208160400391 118 56.503208160400391 119 56.503208160400391 120 56.503208160400391
		 121 56.503208160400391 122 56.503208160400391 123 56.503208160400391 127 56.503208160400391
		 128 57.105669575107378 129 58.283618732726438 130 59.017889747295243 131 59.308690644872399
		 132 60.913316546813377 133 66.676238212820891 134 77.541008619658541 135 91.554168605843927
		 136 107.39985596438864 137 127.47212984007368 138 140.99409484863281 139 140.99409484863281
		 140 140.99409484863281 141 140.99409484863281 142 140.99409484863281 143 142.3077832799639
		 144 144.24131827329776 145 144.82083859573416 146 144.35860269163089 147 144.17609328578769
		 148 144.45717569078718 149 144.3634991236317 150 142.88822576719409 151 126.55014520876561
		 152 83.908715459509139 153 56.503208160400391 154 61.680596792973674 155 64.699113504357896
		 156 63.753272209251811 157 64.346496882858716 158 64.956183073750964 159 64.537126586348023
		 160 62.477530428373768 161 59.419736853156813 162 56.959284839675561 163 56.503208160400391
		 164 56.503208160400391 165 56.503208160400391 166 56.503208160400391 167 56.503208160400391
		 168 56.503208160400391 169 56.503208160400391 170 56.503208160400391 171 56.503208160400391
		 172 56.503208160400391 173 56.503208160400391 174 56.503208160400391 175 56.503208160400391;
createNode animCurveTA -n "J_knee_L_rotateY";
	rename -uid "570EEDA4-4B50-C52B-226C-31B22A280CB8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.7025251388549805 2 4.7025251388549805
		 3 4.7025251388549805 4 4.7025251388549805 5 5.1184995437606986 6 6.6749948404942465
		 7 8.7837112620729023 8 11.187345436096228 9 12.650424003601074 10 12.650424003601074
		 11 12.650424003601074 12 12.362274209823068 13 8.5855766825165567 14 6.4041649659361246
		 15 5.2991352081298828 16 5.2991352081298828 17 5.2991352081298828 18 5.3039125871658337
		 19 5.36072799396515 20 5.4073043624989845 21 5.3120814769272107 22 5.0534803110505111
		 23 4.7736773198964633 24 4.7025251388549805 25 4.7025251388549805 26 4.7025251388549805
		 27 4.7025251388549805 28 4.7025251388549805 29 4.7025251388549805 30 4.7025251388549805
		 31 4.7025251388549805 32 4.7025251388549805 33 4.7025251388549805 34 4.7025251388549805
		 38 4.7868132591247559 39 5.7599775399273723 40 7.7842230573446463 41 10.232245788574348
		 42 12.5505199154218 43 13.569623120322499 44 16.361751502966534 45 18.499763551257882
		 46 17.741294140334006 47 17.54382705688479 48 17.788884557232553 49 15.094176991866405
		 50 12.650424003601074 51 12.650424003601074 52 12.650424003601074 53 12.650424003601074
		 54 11.710517335886813 55 7.5118553338368912 56 5.2991352081298828 57 4.7715728267711066
		 58 4.7148813422034399 59 4.7193649937242874 60 4.7025251388549805 61 4.7025251388549805
		 62 4.7025251388549805 63 4.7025251388549805 64 4.7025251388549805 65 4.7025251388549805
		 66 4.7025251388549805 67 4.7025251388549805 68 4.7025251388549805 69 4.7025251388549805
		 70 4.7025251388549805 71 4.7025251388549805 72 4.7025251388549805 73 4.7025251388549805
		 74 4.7025251388549805 75 4.7025251388549805 76 4.7025251388549805 80 4.7025251388549805
		 81 5.9016460361289722 82 8.2623075162470254 83 11.012500792032268 84 11.344216040880422
		 85 8.6235027819547003 86 7.0107056289555922 87 5.7235255573477133 88 5.506928605250943
		 89 6.8867491402862822 90 9.1401681186596644 91 12.521434688568094 92 9.606859581651733
		 93 7.7920520727677216 94 6.3339909304414537 95 5.4249299262543191 96 5.1402637154269373
		 97 5.1166617310472899 98 5.2100642903771579 99 5.3135768065355258 100 5.31759031083309
		 101 5.0144688780534974 102 4.7025251388549805 103 5.1085900605600578 104 5.3792811894437076
		 105 5.3037288292178095 106 5.3598011727333077 107 5.4079681082331401 108 5.3160058222494158
		 109 5.0624289493479653 110 4.7811256910440818 111 4.7025251388549805 112 4.7025251388549805
		 113 4.7025251388549805 114 4.7025251388549805 115 4.7025251388549805 116 4.7025251388549805
		 117 4.7025251388549805 118 4.7025251388549805 119 4.7025251388549805 120 4.7025251388549805
		 121 4.7025251388549805 122 4.7025251388549805 123 4.7025251388549805 127 4.7025251388549805
		 128 4.7526652303593533 129 4.8507008688445774 130 4.9118113568161617 131 4.9360136519597475
		 132 5.0695601217600954 133 5.5491837180563204 134 6.4534130853146703 135 7.6196696083266362
		 136 8.9384394666297489 137 10.648471195314816 138 12.650424003601074 139 12.650424003601074
		 140 12.650424003601074 141 12.650424003601074 142 12.650424003601074 143 13.081055479901167
		 144 13.714873900248886 145 13.904844790730351 146 13.753322503685947 147 13.69349349448308
		 148 13.78563186906795 149 13.754924895046926 150 13.271325899307847 151 11.194497846760733
		 152 6.9833703646234255 153 4.7025251388549805 154 5.1334173871878903 155 5.3846358822762568
		 156 5.3059174143071886 157 5.3552887145011185 158 5.4060305751872306 159 5.371154083864015
		 160 5.1997428242831703 161 4.9452554278653533 162 4.7404822601388119 163 4.7025251388549805
		 164 4.7025251388549805 165 4.7025251388549805 166 4.7025251388549805 167 4.7025251388549805
		 168 4.7025251388549805 169 4.7025251388549805 170 4.7025251388549805 171 4.7025251388549805
		 172 4.7025251388549805 173 4.7025251388549805 174 4.7025251388549805 175 4.7025251388549805;
createNode animCurveTA -n "J_knee_L_rotateZ";
	rename -uid "93A79E1F-4981-E2E0-BCD2-9F95B85E47F7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -22.575700759887695 2 -22.575700759887695
		 3 -22.575700759887695 4 -22.575700759887695 5 -24.572696608087604 6 -32.045060001696974
		 7 -42.168507048600702 8 -51.278281616211011 9 -53.829685211181641 10 -53.829685211181641
		 11 -53.829685211181641 12 -52.970351956873948 13 -41.217309319053612 14 -30.744869934033417
		 15 -25.439884185791016 16 -25.439884185791016 17 -25.439884185791016 18 -25.462819507598873
		 19 -25.735576784858903 20 -25.959178517116172 21 -25.502036116379468 22 -24.26055415773639
		 23 -22.917287515945169 24 -22.575700759887695 25 -22.575700759887695 26 -22.575700759887695
		 27 -22.575700759887695 28 -22.575700759887695 29 -22.575700759887695 30 -22.575700759887695
		 31 -22.575700759887695 32 -22.575700759887695 33 -22.575700759887695 34 -22.575700759887695
		 38 -22.980350494384766 39 -27.652279791008027 40 -37.370200366753252 41 -47.926451568603895
		 42 -54.272813075383525 43 -49.752556989489861 44 -37.368013443375311 45 -27.884816362445953
		 46 -31.249020507822355 47 -32.124891815185435 48 -31.037933183747956 49 -42.990366833308002
		 50 -53.829685211181641 51 -53.829685211181641 52 -53.829685211181641 53 -53.829685211181641
		 54 -50.658350918607489 55 -36.062626643999145 56 -25.439884185791016 57 -22.907182431318336
		 58 -22.6350210213499 59 -22.656546773715895 60 -22.575700759887695 61 -22.575700759887695
		 62 -22.575700759887695 63 -22.575700759887695 64 -22.575700759887695 65 -22.575700759887695
		 66 -22.575700759887695 67 -22.575700759887695 68 -22.575700759887695 69 -22.575700759887695
		 70 -22.575700759887695 71 -22.575700759887695 72 -22.575700759887695 73 -22.575700759887695
		 74 -22.575700759887695 75 -22.575700759887695 76 -22.575700759887695 80 -22.575700759887695
		 81 -28.332394422951811 82 -39.665369513341318 83 -51.074432531246643 84 -50.407699267692095
		 85 -41.399381904381229 86 -33.656725564100029 87 -27.477281857510036 88 -26.437451304125034
		 89 -33.061640999737854 90 -43.879769480956313 91 -53.555537414550734 92 -46.120241029186303
		 93 -37.407782683225008 94 -30.407978681009478 95 -26.043795320131373 96 -24.677180851649261
		 97 -24.563871867883776 98 -25.01227762384157 99 -25.509214907217995 100 -25.528483097691158
		 101 -24.073269722461774 102 -22.575700759887695 103 -24.525123817638413 104 -25.824646084595692
		 105 -25.461937319344404 106 -25.731127365503998 107 -25.962365011041665 108 -25.520875952123784
		 109 -24.303514452973168 110 -22.95304532195432 111 -22.575700759887695 112 -22.575700759887695
		 113 -22.575700759887695 114 -22.575700759887695 115 -22.575700759887695 116 -22.575700759887695
		 117 -22.575700759887695 118 -22.575700759887695 119 -22.575700759887695 120 -22.575700759887695
		 121 -22.575700759887695 122 -22.575700759887695 123 -22.575700759887695 127 -22.575700759887695
		 128 -22.81641230987044 129 -23.287060281023667 130 -23.580436279737221 131 -23.696624239913451
		 132 -24.337748116399244 133 -26.640307926734398 134 -30.981298211130046 135 -36.580216149987237
		 136 -42.911317411286682 137 -50.823165558211961 138 -53.829685211181641 139 -53.829685211181641
		 140 -53.829685211181641 141 -53.829685211181641 142 -53.829685211181641 143 -51.91960725157606
		 144 -49.108294849739615 145 -48.265675104426677 146 -48.937755507410806 147 -49.203128012287365
		 148 -48.794444687930913 149 -48.930646132532424 150 -51.07566202973824 151 -48.752458728238182
		 152 -33.525495623953567 153 -22.575700759887695 154 -24.644313886493261 155 -25.850352462719901
		 156 -25.472444589280759 157 -25.709465130550512 158 -25.953064483612575 159 -25.785631011842057
		 160 -24.962725952166227 161 -23.740993158513202 162 -22.757924738478508 163 -22.575700759887695
		 164 -22.575700759887695 165 -22.575700759887695 166 -22.575700759887695 167 -22.575700759887695
		 168 -22.575700759887695 169 -22.575700759887695 170 -22.575700759887695 171 -22.575700759887695
		 172 -22.575700759887695 173 -22.575700759887695 174 -22.575700759887695 175 -22.575700759887695;
createNode animCurveTA -n "J_knee_R_rotateX";
	rename -uid "128D5310-49A7-CB49-992F-C2B8A20D7A3C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 57.515975952148445 2 67.566715557072484
		 3 75.639830638009769 4 68.428383554606015 5 65.940151168082011 6 73.905968947070093
		 7 81.395570002205602 8 83.348834045410158 9 84.516700956805224 10 83.253861364351764
		 11 72.114679703907029 12 64.307472229003906 13 64.307472229003906 14 64.307472229003906
		 15 64.307472229003906 16 77.877942203190642 17 104.71743695473209 18 141.19958148193359
		 19 141.35672243511431 20 114.67809392073687 21 92.949776917548633 22 74.081787195715364
		 23 59.78764759926564 24 56.503208160400391 25 56.503208160400391 26 56.503208160400391
		 27 56.503208160400391 28 56.503208160400391 29 56.503208160400391 30 56.503208160400391
		 31 56.503208160400391 32 56.503208160400391 33 56.503208160400391 34 56.503208160400391
		 38 57.515975952148445 39 61.936754781418095 40 67.387819854969891 41 65.433279037475344
		 42 62.14112106196081 43 72.013927556169079 44 93.241045733225775 45 119.04258134948283
		 46 142.65506031003298 47 144.74352722167973 48 145.97116160910474 49 144.65308250376634
		 50 140.89387947772698 51 105.75199127459919 52 84.670981477128535 53 69.988638458252225
		 54 64.307472229003906 55 64.307472229003906 56 64.307472229003906 57 64.146095850127082
		 58 63.821453327321677 59 63.528083042563217 60 63.754872551927726 61 64.340525081712386
		 62 64.048689858533862 63 62.051337142627993 64 59.15812960257324 65 56.965725457473695
		 66 56.503208160400391 67 56.503208160400391 68 56.503208160400391 69 56.503208160400391
		 70 56.503208160400391 71 56.503208160400391 72 56.503208160400391 73 56.503208160400391
		 74 56.503208160400391 75 56.503208160400391 76 56.503208160400391 80 57.515975952148445
		 81 70.891303136474974 82 82.302132512569457 83 72.170147330517338 84 68.709576562194059
		 85 85.083275545626876 86 91.832766566633353 87 74.272092278928341 88 68.210553816804634
		 89 95.741951870323845 90 135.22113443933745 91 141.05939636230471 92 142.5989233847443
		 93 143.5975683948426 94 143.981879326496 95 144.06630884752468 96 144.92278966001913
		 97 145.69985954193842 98 144.05485497997557 99 133.04632481648994 100 96.417406163119026
		 101 74.513996942384424 102 63.671779632568352 103 77.080074612986706 104 102.88814721896972
		 105 141.53998401262331 106 144.70846120480132 107 138.7666340502102 108 104.76760202583002
		 109 79.786085509501021 110 61.999923817575855 111 57.515975952148445 112 57.515975952148445
		 113 57.515975952148445 114 57.515975952148445 115 57.515975952148445 116 57.515975952148445
		 117 57.515975952148445 118 57.515975952148445 119 57.515975952148445 120 57.515975952148445
		 121 57.515975952148445 122 57.515975952148445 123 57.515975952148445 127 57.515975952148445
		 128 62.335655878320324 129 71.138544942067327 130 74.855340146921222 131 70.097709895630558
		 132 64.094774402981727 133 68.020245186423296 134 80.988401370924038 135 96.77191923586264
		 136 114.77192146410316 137 141.65931829248183 138 144.47722934359601 139 146.19436885288778
		 140 146.33046008300784 141 144.32107728246442 142 141.10592591822902 143 112.13572089794731
		 144 94.196063419757465 145 79.346848983518427 146 68.558283626565924 147 63.424014132317978
		 148 62.414737513172383 149 62.83860301773889 150 63.417253716094137 151 63.49889034934268
		 152 63.240641780181804 153 64.307472229003906 154 82.091200407845818 155 109.68292324642292
		 156 141.43222573105172 157 141.81052864828564 158 124.10521816058312 159 100.49512357452284
		 160 83.236421292103032 161 68.225540466844024 162 58.249357277519927 163 56.503208160400391
		 164 56.503208160400391 165 56.503208160400391 166 56.503208160400391 167 56.503208160400391
		 168 56.503208160400391 169 56.503208160400391 170 56.503208160400391 171 56.503208160400391
		 172 56.503208160400391 173 56.503208160400391 174 56.503208160400391 175 56.503208160400391;
createNode animCurveTA -n "J_knee_R_rotateY";
	rename -uid "3140A208-4982-8F70-D986-99B318387F3E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.7868132591247559 2 -5.6232945255616924
		 3 -6.2951859483463499 4 -5.6950075763893615 5 -5.4879224692469508 6 -6.1508839774983368
		 7 -6.7742122216005782 8 -6.9367742652893067 9 -7.0339705431992501 10 -6.9288695256813542
		 11 -6.0018023066982886 12 -5.3520412445068359 13 -5.3520412445068359 14 -5.3520412445068359
		 15 -5.3520412445068359 16 -6.4814543369284516 17 -8.7151928150751345 18 -12.717783761978147
		 19 -12.769296085705555 20 -9.544176711521585 21 -7.7358198985538698 22 -6.1655163146186771
		 23 -4.9758750321913707 24 -4.7025251388549805 25 -4.7025251388549805 26 -4.7025251388549805
		 27 -4.7025251388549805 28 -4.7025251388549805 29 -4.7025251388549805 30 -4.7025251388549805
		 31 -4.7025251388549805 32 -4.7025251388549805 33 -4.7025251388549805 34 -4.7025251388549805
		 38 -4.7868132591247559 39 -5.1547363101633215 40 -5.6084057033913481 41 -5.44573754310606
		 42 -5.1717451071739164 43 -5.9934174493648413 44 -7.7600614750126597 45 -9.907415014617273
		 46 -13.194893453187298 47 -13.879500656127945 48 -14.281923694917142 49 -13.849854458891588
		 50 -12.639280741680125 51 -8.8012952130223248 52 -7.0468102911346602 53 -5.8248606777191396
		 54 -5.3520412445068359 55 -5.3520412445068359 56 -5.3520412445068359 57 -5.3386108561202787
		 58 -5.3115921293878232 59 -5.2871760788255813 60 -5.3060506642910878 61 -5.3547920556409032
		 62 -5.3305037732691964 63 -5.1642723940422286 64 -4.9234833428020286 65 -4.7410182255324065
		 66 -4.7025251388549805 67 -4.7025251388549805 68 -4.7025251388549805 69 -4.7025251388549805
		 70 -4.7025251388549805 71 -4.7025251388549805 72 -4.7025251388549805 73 -4.7025251388549805
		 74 -4.7025251388549805 75 -4.7025251388549805 76 -4.7025251388549805 80 -4.7868132591247559
		 81 -5.8999861054108047 82 -6.8496613458650479 83 -6.0064186259840335 84 -5.7184100625709835
		 85 -7.0811244503029034 86 -7.6428564017960419 87 -6.1813548214824969 88 -5.6768785411936138
		 89 -7.9682015559161732 90 -12.120714148181092 91 -12.671830081939701 92 -13.176492756835458
		 93 -13.503851179457843 94 -13.629827718072605 95 -13.657506756428551 96 -13.938261273807417
		 97 -14.192990046029998 98 -13.653752542379717 99 -11.808463069734144 100 -8.0244164859276008
		 101 -6.2014873098759855 102 -5.2991352081298828 103 -6.4150511990322876 104 -8.5629491167810095
		 105 -12.829368591965483 106 -13.868005459070213 107 -12.72218464718058 108 -8.7193685333071933
		 109 -6.6402614399867534 110 -5.1599937747700402 111 -4.7868132591247559 112 -4.7868132591247559
		 113 -4.7868132591247559 114 -4.7868132591247559 115 -4.7868132591247559 116 -4.7868132591247559
		 117 -4.7868132591247559 118 -4.7868132591247559 119 -4.7868132591247559 120 -4.7868132591247559
		 121 -4.7868132591247559 122 -4.7868132591247559 123 -4.7868132591247559 127 -4.7868132591247559
		 128 -5.1879354150952377 129 -5.9205631614817831 130 -6.2298961255390299 131 -5.8339387967055591
		 132 -5.3343393423861407 133 -5.6610397081665313 134 -6.7403250438144964 135 -8.0539210414503817
		 136 -9.5519852735996693 137 -12.868487404761344 138 -13.792208072792935 139 -14.355092043536033
		 140 -14.399702613830575 141 -13.74101848705042 142 -12.687082534832285 143 -9.332586345979168
		 144 -7.8395429200838409 145 -6.6037055953461543 146 -5.7058183985388844 147 -5.2785148361414418
		 148 -5.1945170007737316 149 -5.2297932750880713 150 -5.2779518712874571 151 -5.2847463523104867
		 152 -5.2632533960869514 153 -5.3520412445068359 154 -6.8321064557534656 155 -9.1284502147258024
		 156 -12.794045440536779 157 -12.918055542934514 158 -10.432918567864192 159 -8.3637875211836885
		 160 -6.9274185673253186 161 -5.6781260489201237 162 -4.8478497693709039 163 -4.7025251388549805
		 164 -4.7025251388549805 165 -4.7025251388549805 166 -4.7025251388549805 167 -4.7025251388549805
		 168 -4.7025251388549805 169 -4.7025251388549805 170 -4.7025251388549805 171 -4.7025251388549805
		 172 -4.7025251388549805 173 -4.7025251388549805 174 -4.7025251388549805 175 -4.7025251388549805;
createNode animCurveTA -n "J_knee_R_rotateZ";
	rename -uid "76581E37-4704-0003-9505-4E9BD7C38B7E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 22.980350494384766 2 26.996094965668775
		 3 30.221686634477344 4 27.34037261831266 5 26.346206058969283 6 29.528927598255066
		 7 32.521378085217549 8 33.301798614501955 9 33.768414289696679 10 33.263849892256253
		 11 28.813223066378587 12 25.693874359130863 13 25.693874359130863 14 25.693874359130863
		 15 25.693874359130863 16 31.115917942076223 17 41.839563575238699 18 53.530909797668471
		 19 53.302423398154154 20 45.819317291882562 21 37.137829452290909 22 29.599174142115128
		 23 23.887990280073499 24 22.575700759887695 25 22.575700759887695 26 22.575700759887695
		 27 22.575700759887695 28 22.575700759887695 29 22.575700759887695 30 22.575700759887695
		 31 22.575700759887695 32 22.575700759887695 33 22.575700759887695 34 22.575700759887695
		 38 22.980350494384766 39 24.74666027466618 40 26.924620217031364 41 26.143686904907128
		 42 24.828314394950848 43 28.772966990286726 44 37.254204780004862 45 47.563137895856471
		 46 51.414678388190012 47 48.378090209960867 48 46.593134400066035 49 48.509586538704212
		 50 53.797305849983253 51 42.252919163280225 52 33.830056673160591 53 27.963767967224232
		 54 25.693874359130863 55 25.693874359130863 56 25.693874359130863 57 25.6293975592876
		 58 25.499686945684914 59 25.382471798001504 60 25.473083926711752 61 25.707081100911513
		 62 25.59047741352456 63 24.792441490798556 64 23.636468703211523 65 22.760498748081076
		 66 22.575700759887695 67 22.575700759887695 68 22.575700759887695 69 22.575700759887695
		 70 22.575700759887695 71 22.575700759887695 72 22.575700759887695 73 22.575700759887695
		 74 22.575700759887695 75 22.575700759887695 76 22.575700759887695 80 22.980350494384766
		 81 28.324425491919222 82 32.883589855739061 83 28.835383799903109 84 27.45272337637153
		 85 33.994789549720771 86 36.691531309027248 87 29.675211901859427 88 27.253339982246693
		 89 38.253435356536372 90 50.988973313160976 91 53.734737968444811 92 51.496294430166685
		 93 50.044290769622449 94 49.485518431201264 95 49.362747930108277 96 48.117454881440999
		 97 46.987599882057744 98 49.379399571201631 99 51.147580446074684 100 38.523309410007911
		 101 29.77186156885984 102 25.439884185791016 103 30.79713084887462 104 41.108676407963038
		 105 53.035972300183914 106 48.429076657840149 107 50.154411297593789 108 41.859609530337003
		 109 31.878311429004146 110 24.771899284923833 111 22.980350494384766 112 22.980350494384766
		 113 22.980350494384766 114 22.980350494384766 115 22.980350494384766 116 22.980350494384766
		 117 22.980350494384766 118 22.980350494384766 119 22.980350494384766 120 22.980350494384766
		 121 22.980350494384766 122 22.980350494384766 123 22.980350494384766 127 22.980350494384766
		 128 24.906039097085408 129 28.423211388454849 130 29.908245752206504 131 28.007348624766394
		 132 25.608891982850587 133 27.177302353872868 134 32.358693847915632 135 38.664955781460051
		 136 45.856805409431672 137 52.862458765652356 138 48.765277065810622 139 46.268591659409736
		 140 46.070721588134724 141 48.992330411239536 142 53.667085529138909 143 44.803520730018718
		 144 37.635777936474909 145 31.702816257442869 146 27.392273540221836 147 25.340891007913189
		 148 24.937636545142347 149 25.106990013042271 150 25.338188536597752 151 25.370806580035044
		 152 25.267623873326244 153 25.693874359130863 154 32.799314148510469 155 43.823509968881019
		 156 53.192649826612595 157 52.642601385661514 158 49.463808664671937 159 40.152551031234296
		 160 33.256885070605819 161 27.259328054870963 162 23.273370017265819 163 22.575700759887695
		 164 22.575700759887695 165 22.575700759887695 166 22.575700759887695 167 22.575700759887695
		 168 22.575700759887695 169 22.575700759887695 170 22.575700759887695 171 22.575700759887695
		 172 22.575700759887695 173 22.575700759887695 174 22.575700759887695 175 22.575700759887695;
createNode animCurveTA -n "J_pelvis_rotateX";
	rename -uid "0A64B1C6-49B0-272A-A387-16875AF7A31B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.5199999809265137 2 2.5199999809265137
		 3 2.5199999809265137 4 2.5199999809265137 5 2.5199999809265137 6 2.5199999809265137
		 7 2.5199999809265137 8 2.5199999809265137 9 2.5199999809265137 10 2.5199999809265137
		 11 2.5199999809265137 12 2.5093710624916263 13 2.350114016703202 14 2.1076720401729871
		 15 1.9800000190734863 16 1.9800000190734863 17 1.9800000190734863 18 1.9800000190734863
		 19 1.9800000190734863 20 1.9800000190734863 21 1.9800000190734863 22 1.9800000190734863
		 23 1.9800000190734863 24 1.9800000190734863 25 1.9800000190734863 26 1.9800000190734863
		 27 1.9800000190734863 28 1.9800000190734863 29 1.9800000190734863 30 1.9800000190734863
		 31 1.9800000190734863 32 1.9800000190734863 33 1.9800000190734863 34 1.9800000190734863
		 38 2.5199999809265137 39 2.5199999809265137 40 2.5199999809265137 41 2.5199999809265137
		 42 2.5199999809265137 43 2.5199999809265137 44 2.5199999809265137 45 2.5199999809265137
		 46 2.5199999809265137 47 2.4828750228881811 48 2.3142542148658141 49 2.0932382024696801
		 50 1.9800000190734863 51 1.9800000190734863 52 1.9800000190734863 53 1.9800000190734863
		 54 1.9800000190734863 55 1.9800000190734863 56 1.9800000190734863 57 1.9800000190734863
		 58 1.9800000190734863 59 1.9800000190734863 60 1.9800000190734863 61 1.9800000190734863
		 62 1.9800000190734863 63 1.9800000190734863 64 1.9800000190734863 65 1.9800000190734863
		 66 1.9800000190734863 67 1.9800000190734863 68 1.9800000190734863 69 1.9800000190734863
		 70 1.9800000190734863 71 1.9800000190734863 72 1.9800000190734863 73 1.9800000190734863
		 74 1.9800000190734863 75 1.9800000190734863 76 1.9800000190734863 80 2.5199999809265137
		 81 2.5199999809265137 82 2.5199999809265137 83 2.5199999809265137 84 2.5199999809265137
		 85 2.5199999809265137 86 2.5199999809265137 87 2.5199999809265137 88 2.5199999809265137
		 89 2.5199999809265137 90 2.5199999809265137 91 2.5199999809265137 92 2.5199999809265137
		 93 2.5199999809265137 94 2.5199999809265137 95 2.5199999809265137 96 2.4306348239240156
		 97 2.2268244882424657 98 2.0490226371681577 99 1.9800000190734863 100 1.9800000190734863
		 101 1.9800000190734863 102 1.9800000190734863 103 1.9800000190734863 104 1.9800000190734863
		 105 1.9800000190734863 106 1.9800000190734863 107 1.9800000190734863 108 1.9800000190734863
		 109 1.9800000190734863 110 1.9800000190734863 111 1.9800000190734863 112 1.9800000190734863
		 113 1.9800000190734863 114 1.9800000190734863 115 1.9800000190734863 116 1.9800000190734863
		 117 1.9800000190734863 118 1.9800000190734863 119 1.9800000190734863 120 1.9800000190734863
		 121 1.9800000190734863 122 1.9800000190734863 123 1.9800000190734863 127 2.5199999809265137
		 128 2.5199999809265137 129 2.5199999809265137 130 2.5199999809265137 131 2.5199999809265137
		 132 2.5199999809265137 133 2.5051948079710087 134 2.4284109526264448 135 2.2917043351822914
		 136 2.1386781162874997 137 2.0182752376733957 138 1.9800000190734863 139 1.9800000190734863
		 140 1.9800000190734863 141 1.9800000190734863 142 1.9800000190734863 143 1.9800000190734863
		 144 1.9800000190734863 145 1.9800000190734863 146 1.9800000190734863 147 1.9800000190734863
		 148 1.9800000190734863 149 1.9800000190734863 150 1.9800000190734863 151 1.9800000190734863
		 152 1.9800000190734863 153 1.9800000190734863 154 1.9800000190734863 155 1.9800000190734863
		 156 1.9800000190734863 157 1.9800000190734863 158 1.9800000190734863 159 1.9800000190734863
		 160 1.9800000190734863 161 1.9800000190734863 162 1.9800000190734863 163 1.9800000190734863
		 164 1.9800000190734863 165 1.9800000190734863 166 1.9800000190734863 167 1.9800000190734863
		 168 1.9800000190734863 169 1.9800000190734863 170 1.9800000190734863 171 1.9800000190734863
		 172 1.9800000190734863 173 1.9800000190734863 174 1.9800000190734863 175 1.9800000190734863;
createNode animCurveTL -n "J_pelvis_translateY";
	rename -uid "AAB6A52A-4CC5-135D-78BA-05A1ED4D1735";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 71.173294067382812 2 71.173294067382812
		 3 71.173294067382812 4 71.173294067382812 5 71.173294067382812 6 71.173294067382812
		 7 71.173294067382812 8 71.173294067382812 9 71.173294067382812 10 71.173294067382812
		 11 71.173294067382812 12 71.173294067382812 13 71.173294067382812 14 71.173294067382812
		 15 71.173294067382812 16 71.173294067382812 17 71.173294067382812 18 71.173294067382812
		 19 71.173294067382812 20 71.173294067382812 21 71.173294067382812 22 71.173294067382812
		 23 71.173294067382812 24 71.173294067382812 25 71.173294067382812 26 71.173294067382812
		 27 71.173294067382812 28 71.173294067382812 29 71.173294067382812 30 71.173294067382812
		 31 71.173294067382812 32 71.173294067382812 33 71.173294067382812 34 71.173294067382812
		 38 71.173294067382812 39 71.173294067382812 40 71.173294067382812 41 71.173294067382812
		 42 71.173294067382812 43 71.173294067382812 44 71.173294067382812 45 71.173294067382812
		 46 71.173294067382812 47 71.173294067382812 48 71.173294067382812 49 71.173294067382812
		 50 71.173294067382812 51 71.173294067382812 52 71.173294067382812 53 71.173294067382812
		 54 71.173294067382812 55 71.173294067382812 56 71.173294067382812 57 71.173294067382812
		 58 71.173294067382812 59 71.173294067382812 60 71.173294067382812 61 71.173294067382812
		 62 71.173294067382812 63 71.173294067382812 64 71.173294067382812 65 71.173294067382812
		 66 71.173294067382812 67 71.173294067382812 68 71.173294067382812 69 71.173294067382812
		 70 71.173294067382812 71 71.173294067382812 72 71.173294067382812 73 71.173294067382812
		 74 71.173294067382812 75 71.173294067382812 76 71.173294067382812 80 71.173294067382812
		 81 71.173294067382812 82 71.173294067382812 83 71.173294067382812 84 71.173294067382812
		 85 71.173294067382812 86 71.173294067382812 87 71.173294067382812 88 71.173294067382812
		 89 71.173294067382812 90 71.173294067382812 91 71.173294067382812 92 71.173294067382812
		 93 71.173294067382812 94 71.173294067382812 95 71.173294067382812 96 71.173294067382812
		 97 71.173294067382812 98 71.173294067382812 99 71.173294067382812 100 71.173294067382812
		 101 71.173294067382812 102 71.173294067382812 103 71.173294067382812 104 71.173294067382812
		 105 71.173294067382812 106 71.173294067382812 107 71.173294067382812 108 71.173294067382812
		 109 71.173294067382812 110 71.173294067382812 111 71.173294067382812 112 71.173294067382812
		 113 71.173294067382812 114 71.173294067382812 115 71.173294067382812 116 71.173294067382812
		 117 71.173294067382812 118 71.173294067382812 119 71.173294067382812 120 71.173294067382812
		 121 71.173294067382812 122 71.173294067382812 123 71.173294067382812 127 71.173294067382812
		 128 71.173294067382812 129 71.173294067382812 130 71.173294067382812 131 71.173294067382812
		 132 71.173294067382812 133 71.173294067382812 134 71.173294067382812 135 71.173294067382812
		 136 71.173294067382812 137 71.173294067382812 138 71.173294067382812 139 71.173294067382812
		 140 71.173294067382812 141 71.173294067382812 142 71.173294067382812 143 71.173294067382812
		 144 71.173294067382812 145 71.173294067382812 146 71.173294067382812 147 71.173294067382812
		 148 71.173294067382812 149 71.173294067382812 150 71.173294067382812 151 71.173294067382812
		 152 71.173294067382812 153 71.173294067382812 154 71.173294067382812 155 71.173294067382812
		 156 71.173294067382812 157 71.173294067382812 158 71.173294067382812 159 71.173294067382812
		 160 71.173294067382812 161 71.173294067382812 162 71.173294067382812 163 71.173294067382812
		 164 71.173294067382812 165 71.173294067382812 166 71.173294067382812 167 71.173294067382812
		 168 71.173294067382812 169 71.173294067382812 170 71.173294067382812 171 71.173294067382812
		 172 71.173294067382812 173 71.173294067382812 174 71.173294067382812 175 71.173294067382812;
createNode animCurveTA -n "J_red_drum_R_rotateZ";
	rename -uid "DD0D77F8-4D14-BDE7-3575-13974D941EDE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -14.850000381469725 2 -14.850000381469725
		 3 -14.850000381469725 4 -14.850000381469725 5 -14.850000381469725 6 -14.850000381469725
		 7 -14.850000381469725 8 -14.850000381469725 9 -14.850000381469725 10 -14.850000381469725
		 11 -14.850000381469725 12 -14.850000381469725 13 -14.850000381469725 14 -14.850000381469725
		 15 -14.850000381469725 16 -14.850000381469725 17 -14.850000381469725 18 -14.850000381469725
		 19 -14.850000381469725 20 -14.850000381469725 21 -14.850000381469725 22 -14.850000381469725
		 23 -14.850000381469725 24 -14.850000381469725 25 -14.850000381469725 26 -14.850000381469725
		 27 -14.850000381469725 28 -14.850000381469725 29 -14.850000381469725 30 -14.850000381469725
		 31 -14.850000381469725 32 -14.850000381469725 33 -14.850000381469725 34 -14.850000381469725
		 38 -14.850000381469725 39 -14.850000381469725 40 -14.850000381469725 41 -14.850000381469725
		 42 -14.850000381469725 43 -14.850000381469725 44 -14.850000381469725 45 -14.850000381469725
		 46 -14.850000381469725 47 -14.850000381469725 48 -14.850000381469725 49 -14.850000381469725
		 50 -14.850000381469725 51 -14.850000381469725 52 -14.850000381469725 53 -14.850000381469725
		 54 -14.850000381469725 55 -14.850000381469725 56 -14.850000381469725 57 -14.850000381469725
		 58 -14.850000381469725 59 -14.850000381469725 60 -14.850000381469725 61 -14.850000381469725
		 62 -14.850000381469725 63 -14.850000381469725 64 -14.850000381469725 65 -14.850000381469725
		 66 -14.850000381469725 67 -14.850000381469725 68 -14.850000381469725 69 -14.850000381469725
		 70 -14.850000381469725 71 -14.850000381469725 72 -14.850000381469725 73 -14.850000381469725
		 74 -14.850000381469725 75 -14.850000381469725 76 -14.850000381469725 80 -14.850000381469725
		 81 -14.850000381469725 82 -14.850000381469725 83 -14.850000381469725 84 -14.850000381469725
		 85 -14.850000381469725 86 -14.850000381469725 87 -14.850000381469725 88 -14.850000381469725
		 89 -14.850000381469725 90 -14.850000381469725 91 -14.850000381469725 92 -14.850000381469725
		 93 -14.850000381469725 94 -14.850000381469725 95 -14.850000381469725 96 -14.850000381469725
		 97 -14.850000381469725 98 -14.850000381469725 99 -14.850000381469725 100 -14.850000381469725
		 101 -14.850000381469725 102 -14.850000381469725 103 -14.850000381469725 104 -14.850000381469725
		 105 -14.850000381469725 106 -14.850000381469725 107 -14.850000381469725 108 -14.850000381469725
		 109 -14.850000381469725 110 -14.850000381469725 111 -14.850000381469725 112 -14.850000381469725
		 113 -14.850000381469725 114 -14.850000381469725 115 -14.850000381469725 116 -14.850000381469725
		 117 -14.850000381469725 118 -14.850000381469725 119 -14.850000381469725 120 -14.850000381469725
		 121 -14.850000381469725 122 -14.850000381469725 123 -14.850000381469725 127 -14.850000381469725
		 128 -14.850000381469725 129 -14.850000381469725 130 -14.850000381469725 131 -14.850000381469725
		 132 -14.850000381469725 133 -14.850000381469725 134 -14.850000381469725 135 -14.850000381469725
		 136 -14.850000381469725 137 -14.850000381469725 138 -14.850000381469725 139 -14.850000381469725
		 140 -14.850000381469725 141 -14.850000381469725 142 -14.850000381469725 143 -14.850000381469725
		 144 -14.850000381469725 145 -14.850000381469725 146 -14.850000381469725 147 -14.850000381469725
		 148 -14.850000381469725 149 -14.850000381469725 150 -14.850000381469725 151 -14.850000381469725
		 152 -14.850000381469725 153 -14.850000381469725 154 -14.850000381469725 155 -14.850000381469725
		 156 -14.850000381469725 157 -14.850000381469725 158 -14.850000381469725 159 -14.850000381469725
		 160 -14.850000381469725 161 -14.850000381469725 162 -14.850000381469725 163 -14.850000381469725
		 164 -14.850000381469725 165 -14.850000381469725 166 -14.850000381469725 167 -14.850000381469725
		 168 -14.850000381469725 169 -14.850000381469725 170 -14.850000381469725 171 -14.850000381469725
		 172 -14.850000381469725 173 -14.850000381469725 174 -14.850000381469725 175 -14.850000381469725;
createNode animCurveTA -n "J_root_rotateX";
	rename -uid "B2DE304E-4A94-D46B-F81C-F1B9C4605485";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1080 2 1077.0960362557132 3 1074.1678539528361
		 4 1070.4285025244471 5 1065.1837455918187 6 1058.5743087005615 7 1051.192279517245
		 8 1043.7301923828124 9 1036.879349153324 10 1030.7465005774986 11 1024.5652376680957
		 12 1017.2078534452481 13 1006.1989633015227 14 995.17248734112184 15 990.00000000000011
		 16 992.19355516581641 17 996.03143622448988 18 997.96529528808605 19 997.46207993955034
		 20 996.3057753241402 21 994.6698185047228 22 992.81640882772331 23 991.00260232419396
		 24 990.00000000000011 25 990.00000000000011 26 990.00000000000011 27 990.00000000000011
		 28 990.00000000000011 29 990.00000000000011 30 990.00000000000011 31 990.00000000000011
		 32 990.00000000000011 33 990.00000000000011 34 990.00000000000011 38 1080 39 1085.4574833523495
		 40 1091.9714399704706 41 1100.6185424804692 42 1112.3871586710609 43 1127.9749974136869
		 44 1147.5130117513445 45 1170.486942874415 46 1196.0128978350381 47 1222.2233691406257
		 48 1247.72457044983 49 1271.1957272282825 50 1291.5640656476708 51 1308.0477276779493
		 52 1321.1024665261605 53 1331.1804272460931 54 1338.9722030407133 55 1345.1968585859022
		 56 1350 57 1351.7502665638824 58 1355.4665806382368 59 1359.3160475143122 60 1360.9495722805723
		 61 1360.1950504025829 62 1358.5261148125264 63 1356.138607618682 64 1353.5063931834941
		 65 1351.0301542694715 66 1350 67 1350 68 1350 69 1350 70 1350 71 1350 72 1350 73 1350
		 74 1350 75 1350 76 1350 80 1080 81 1082.6077371585352 82 1085.6519089006697 83 1087.2659665311435
		 84 1085.9048375285661 85 1082.0202336512973 86 1076.3534169787449 87 1068.9362129118008
		 88 1059.1655129736562 89 1045.0409809419284 90 1029.2771216626854 91 1017.782534790039
		 92 1013.0665498284321 93 1011.2867367312114 94 1010.5633757121027 95 1009.1550085573781
		 96 1006.4650451719841 97 1003.3818199066889 98 1000.3141376730989 99 997.35363934907468
		 100 994.16614831859579 101 991.31845688956139 102 990.00000000000011 103 992.47562994260181
		 104 996.78533155293348 105 998.96246031274597 106 998.40505956268316 107 997.12621778065159
		 108 995.30322931699686 109 993.22960759148623 110 991.18483460406867 111 990.00000000000011
		 112 990.00000000000011 113 990.00000000000011 114 990.00000000000011 115 990.00000000000011
		 116 990.00000000000011 117 990.00000000000011 118 990.00000000000011 119 990.00000000000011
		 120 990.00000000000011 121 990.00000000000011 122 990.00000000000011 123 990.00000000000011
		 127 1440 128 1443.7219471641074 129 1447.7787220100349 130 1452.5441138733327 131 1458.3980182693892
		 132 1465.7021403879182 133 1474.7573375476138 134 1485.7221206087902 135 1498.5954666229566
		 136 1513.251404881069 137 1529.4678969153592 138 1546.9075701944266 139 1565.0528471810469
		 140 1583.4227880859369 141 1601.4527706860392 142 1618.6123399190051 143 1634.4098832702634
		 144 1648.6365248625877 145 1661.1381942602659 146 1671.8517469560275 147 1680.8209801886944
		 148 1688.1955755425279 149 1694.2258866703266 150 1699.2026075459694 151 1703.3933388398359
		 152 1706.9766045950546 153 1710 154 1711.7892686543366 155 1714.801281568878 156 1715.9639076895162
		 157 1715.6569888501849 158 1714.9507730040257 159 1713.977137714827 160 1712.8196338804075
		 161 1711.6132892203818 162 1710.4855751434122 163 1710 164 1710 165 1710 166 1710
		 167 1710 168 1710 169 1710 170 1710 171 1710 172 1710 173 1710 174 1710 175 1710;
createNode animCurveTA -n "J_root_rotateY";
	rename -uid "053772AA-49F3-392F-4998-15B7671ED6AC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.2719064596234579 3 2.5817187073400838
		 4 4.0942879929315845 5 6.0866959604926851 6 8.7353938638525683 7 11.495204861730205
		 8 13.416512268066423 9 13.775955516581634 10 12.445513029925333 11 10.182508689509755
		 12 7.7750491200370337 13 4.6453675977928999 14 1.4861307473109815 15 0 16 0 17 0
		 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0
		 38 0 39 -3.9582413486590915 40 -8.291953948641293 41 -12.5753595924379 42 -16.2969303687413
		 43 -19.066019021146939 44 -20.979157437399209 45 -22.11365642293293 46 -22.285498405425713
		 47 -21.425937499999961 48 -19.164555075630762 49 -15.805248937864535 50 -11.987212146577253
		 51 -7.2095190628983667 52 -1.9007392378829204 53 2.544218749999879 54 4.6114353741496403
		 55 2.6410561224491937 56 0 57 0.31822630180979339 58 0.99392394549992447 59 1.6938312696103062
		 60 1.9908313237404371 61 1.85364552774234 62 1.550202693186628 63 1.1161104761240319
		 64 0.63752603336254621 65 0.18730077626754435 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 2.1058307823128861 82 4.2790892857142788 83 6.5198384353742131
		 84 8.8988816739232117 85 11.580501549614615 86 14.356732950218781 87 16.756024902402118
		 88 18.228397826318002 89 18.972832228840605 90 18.508917122372992 91 15.772622203826868
		 92 9.6298919079222571 93 1.7418516920997638 94 -5.9117570374085844 95 -11.521648686501397
		 96 -14.080602844166924 97 -14.304692492882404 98 -13.266024612494823 99 -11.23687105672216
		 100 -7.2075738284135262 101 -2.4472298486460944 102 0 103 0 104 0 105 0 106 0 107 0
		 108 0 109 0 110 0 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 2.0023269472646468 129 4.07302417366994 130 6.1979262976256679
		 131 8.3588236017944038 132 10.533951063924212 133 12.798909977749569 134 15.415943865276459
		 135 18.232637230228509 136 20.78265740721573 137 22.535453846150563 138 22.832075855215368
		 139 21.516307791641889 140 18.858961822509887 141 15.265152274196254 142 11.140196425429306
		 143 5.8229766258875069 144 -0.62092684870771475 145 -6.8833796044939541 146 -11.83672713850844
		 147 -14.698183726615696 148 -15.508817645262699 149 -14.869463825626045 150 -13.326572612191994
		 151 -10.17596037971362 152 -4.5873868410121323 153 0 154 0 155 0 156 0 157 0 158 0
		 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateX";
	rename -uid "F9AA461D-4C27-9F67-AA7A-B9B40714F0CF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0.32176971327101711 3 1.2411834147856844
		 4 2.737079875015441 5 4.9085194233641438 6 7.8781762507512489 7 11.409091478800395
		 8 14.577810501098664 9 16.1281838327026 10 15.493744180102039 11 13.290076647584613
		 12 10.400211390844028 13 6.4079373366921795 14 2.0744726959925144 15 0 16 0 17 0
		 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0
		 38 0 39 0.62825088848564747 40 2.7450606570380587 41 6.7504536437990152 42 12.75219681052325
		 43 20.04439394822073 44 26.995520984409868 45 31.005418977141449 46 28.654434725854077
		 47 20.569926795959219 48 9.7512493532244111 49 0.64984456089053744 50 -4.1336522754600846
		 51 -3.7180139233932206 52 -0.0067750177811261025 53 4.2116015720365931 54 6.1638423313339166
		 55 3.4091243775457025 56 0 57 0.39481438391372226 58 1.2274707028386322 59 2.0749634405560191
		 60 2.4275013136910375 61 2.265659257073783 62 1.9041138167129632 63 1.377921077029423
		 64 0.79028405796544243 65 0.23258322304077439 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 -0.02808330445481412 82 -0.15216280138604427 83 -0.19069939826968785
		 84 0.30066852235990127 85 1.6022450804166317 86 3.9014850694740337 87 7.3395866250582564
		 88 11.894794144065814 89 17.61229497600447 90 22.10747241622164 91 21.902839279174771
		 92 15.622252119356116 93 6.4216346510565376 94 -2.8900471715506413 95 -10.03245880335394
		 96 -13.86350584458763 97 -15.045608027204111 98 -14.659376884009168 99 -12.913865760252939
		 100 -8.5155467101475821 101 -2.9406008651376063 102 0 103 0 104 0 105 0 106 0 107 0
		 108 0 109 0 110 0 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 -0.092436084190292103 129 -0.41263510285996435 130 -1.0786923215644639
		 131 -2.2570072561958661 132 -4.1353967447500128 133 -6.9275093283747129 134 -10.890485562820775
		 135 -15.737354074549854 136 -20.368977730371263 137 -23.043282954698114 138 -21.750022482285434
		 139 -16.529359267560906 140 -8.9393703689578281 141 -1.3426373838846946 142 4.1526984437189585
		 143 5.8431003589536372 144 3.1675158013529927 145 -2.5253811021743098 146 -8.8538123119102359
		 147 -13.648617267357281 148 -16.08931791438523 149 -16.507812980559809 150 -15.487027991914855
		 151 -12.182527786958252 152 -5.6092250301897471 153 0 154 0 155 0 156 0 157 0 158 0
		 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateY";
	rename -uid "08A8F4F8-4D26-E02F-65DA-9192635B71CE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.6420619853316794e-09 2 1.1736179727320875
		 3 3.1198246356765758 4 6.7124363213348719 5 13.315740885334371 6 23.546664127236827
		 7 35.283448909883404 8 43.64378515625004 9 45.572262106941174 10 44.253553024947671
		 11 40.295418004566372 12 36.500157521466591 13 39.855250251951105 14 46.58099960218285
		 15 49.227230072021484 16 48.005434868626558 17 45.78166795280616 18 44.743768287658689
		 19 45.357290631063414 20 46.411831423768106 21 47.732629740919371 22 49.094514786375385
		 23 50.308404808532138 24 50.927230072021487 25 50.87596879968951 26 50.728367848672619
		 27 50.502230072021483 28 50.224831023038377 29 49.929629121004595 30 49.652230072021482
		 31 49.426092295370353 32 49.278491344353462 33 49.227230072021484 34 49.227230072021484
		 38 -0.00018097314750775695 39 24.324140028158094 40 48.171676220578718 41 72.124183044434488
		 42 97.49401723717115 43 126.21480546954699 44 159.67467348815126 45 196.73930252012588
		 46 231.44875712462499 47 255.62029479980509 48 263.96461226701001 49 255.15747924217874
		 50 232.10227478554054 51 199.50117413264925 52 163.59456501846248 53 127.6368617248548
		 54 93.097494516803366 55 61.089146034103109 56 49.227230072021484 57 48.263747613902481
		 58 46.11613901814529 59 43.775978950508026 60 43.065118440371727 61 43.706020249540401
		 62 45.130884501392643 63 46.944073255043115 64 48.773162579502305 65 50.328688936899113
		 66 50.915637179913801 67 50.824782760547002 68 50.652919407903362 69 50.41867118297651
		 70 50.147422515672964 71 49.868567407951808 72 49.612324137617421 73 49.406460639034549
		 74 49.273285416575945 75 49.227230072021484 76 49.227230072021484 80 -3.6420619853316794e-09
		 81 -1.5710151472616252 82 -3.7795226985503128 83 -3.4026643017403573 84 2.4903527818371507
		 85 14.261250638372335 86 30.034832049541873 87 47.917585580306906 88 66.488726932725484
		 89 89.443135659973706 90 115.73631658536056 91 135.67069473266608 92 143.90093142226502
		 93 146.13322604538533 94 144.06779945251157 95 139.10500474115005 96 133.70026933341379
		 97 123.88496684853926 98 110.45894304294235 99 93.682036347828031 100 72.609309060122797
		 101 51.548732259569846 102 49.227230072021484 103 47.825234465398289 104 45.251924790995389
		 105 44.197440876494987 106 44.608790637231898 107 45.726675082028322 108 47.170043581258803
		 109 48.693436526337749 110 50.092066797259854 111 50.885628110872368 112 50.927230072021487
		 113 50.885628110872368 114 50.764894517240187 115 50.576847536470083 116 50.339894517240189
		 117 50.077230072021486 118 49.814565626802782 119 49.577612607572881 120 49.389565626802778
		 121 49.268832033170604 122 49.227230072021484 123 49.227230072021484 127 -3.6420619853316794e-09
		 128 18.546350332093251 129 36.76152204303218 130 54.764768828658866 131 72.852941662689474
		 132 91.518903282743707 133 111.46759820747943 134 133.41850349597959 135 157.68086020176531
		 136 183.98373195190663 137 211.22637461493537 138 236.99583824616147 139 258.75488757703204
		 140 274.04675585937457 141 280.97279610360278 142 278.90985651711429 143 268.09059236881097
		 144 250.84167066774361 145 229.24539889993542 146 204.98801052644055 147 179.29359525660539
		 148 152.95240350023923 149 126.58775769061708 150 100.63095805654413 151 74.910350056914581
		 152 52.92665851901625 153 49.227230072021484 154 48.23447104756373 155 47.335365546215499
		 156 50.663603754203464 157 49.376042450796206 158 47.469773473791967 159 47.928320357507459
		 160 48.868200440877182 161 49.779149367595203 162 50.569785859991079 163 50.917736274312844
		 164 50.917736274312844 165 50.84305360973854 166 50.700324163076836 167 50.502230072021483
		 168 50.26637286588435 169 50.013709492473026 170 49.766690201310048 171 49.547263740441558
		 172 49.374927113852891 173 49.264993187103265 174 49.227230072021484 175 49.227230072021484;
createNode animCurveTL -n "J_root_translateZ";
	rename -uid "04B5A1A8-468C-0D45-0C08-72B0DB03ED96";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 6.2351033264208651 3 13.615194581365376
		 4 21.275891064374658 5 28.319537354595848 6 34.344955457458376 7 38.6956991540141
		 8 40.758762649536145 9 40.301692753845693 10 37.106949618915039 11 32.633614735905077
		 12 28.521613622665384 13 24.755625503002822 14 20.06851631524902 15 17.173294067382812
		 16 15.716968240695461 17 12.66110154678422 18 10.164404266357424 19 8.9401440769905278
		 20 7.9895817838541348 21 7.288388311869026 22 6.7689399555252505 23 6.3899384851945324
		 24 6.1732950210571289 25 6.3240634690923585 26 6.7581839132596837 27 7.4232950210571289
		 28 8.2391745768898037 29 9.1074154652244541 30 9.9232950210571289 31 10.588406128854574
		 32 11.022526573021899 33 11.173295021057129 34 11.173295021057129 38 0 39 -2.6787548400740628
		 40 -6.4203837871774461 41 -11.068286476135373 42 -15.822706284508094 43 -18.799786681364473
		 44 -16.642283563177333 45 -5.0166303669390278 46 21.458080076780035 47 60.437635192872172
		 48 106.95835458998693 49 154.13398090229387 50 195.51909675416573 51 227.20972827750714
		 52 250.33478291986859 53 266.43324096679652 54 277.73887236354835 55 286.19552105008535
		 56 291.17330932617188 57 292.18761039843673 58 294.36915970949997 59 296.87297099323371
		 60 299.23230048226077 61 301.5128985672859 62 303.77038586538674 63 305.79468400627462
		 64 307.46208702101671 65 308.71471745162671 66 309.13239323638004 67 308.81173057979134
		 68 308.20515404104913 69 307.37839560013077 70 306.42104736258887 71 305.43685286474948
		 72 304.5324648518046 73 303.80588779798268 74 303.33585760106996 75 303.17330932617188
		 76 303.17330932617188 80 0 81 -1.0642189950624354 82 -1.948246420776395 83 -0.40204156300068039
		 84 5.3624720119373279 85 14.669660904867325 86 26.222871769675564 87 39.365491720671379
		 88 53.892243419135006 89 70.880977176353028 90 86.141998037831172 91 95.079197311401401
		 92 98.546032688937487 93 98.988004022510822 94 96.676949221783559 95 92.706001121302037
		 96 87.889443281704828 97 82.343070186511966 98 76.610224302468552 99 70.834746088708528
		 100 64.412829402712759 101 58.250196582925433 102 55.173294067382812 103 52.020467641726768
		 104 45.695560884130749 105 40.640809376670717 106 38.113256683914408 107 36.051956358101904
		 108 34.365342198408797 109 32.87586242651011 110 31.454977278778742 111 30.344596260349775
		 112 30.173294067382812 113 30.344596260349775 114 30.841734587070498 115 31.616045684359158
		 116 32.591734587070498 117 33.673294067382812 118 34.754853547695127 119 35.730542450406467
		 120 36.504853547695127 121 37.00199187441585 122 37.173294067382812 123 37.173294067382812
		 127 0 128 -1.2005093924351002 129 -2.9139422085728834 130 -5.1145672876983657 131 -7.6760933993866303
		 132 -10.297743829822327 133 -12.404461347762247 134 -13.046207548379702 135 -10.881165394866546
		 136 -4.4112212619052125 137 7.8505599836430893 138 27.196103562926332 139 53.287718255610386
		 140 85.56425219726431 141 122.18021343466491 142 160.29938302826429 143 196.80581696673391
		 144 229.36729019891189 145 256.53467743708745 146 278.17008168339476 147 295.2491703494635
		 148 308.97376184559516 149 320.17067556063751 150 329.33699631317643 151 336.99961981270968
		 152 343.36029032690544 153 347.17330932617188 154 350.54601056661278 155 356.62451547766648
		 156 360.65400121855828 157 362.9859056685699 158 365.01877219760576 159 366.78508101629643
		 160 368.25598002492166 161 369.47922925799122 162 370.52285503064519 163 371.12863263107238
		 164 371.12863263107238 165 370.77718479778156 166 370.10551681349119 167 369.17330932617188
		 168 368.06339306199715 169 366.87438895182618 170 365.71194522870627 171 364.67935011873692
		 172 363.86835422890789 173 363.35101810302729 174 363.17330932617188 175 363.17330932617188;
createNode animCurveTA -n "J_shoulder_L_rotateX";
	rename -uid "22CC5C6F-4915-5DE7-181F-0E9DCA6DBE92";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -41.381431579589844 2 -42.33922914652922
		 3 -43.25816351330036 4 -43.828834841617926 5 -43.7700266034295 6 -43.434914327348977
		 7 -43.131419519768265 8 -42.53931564331053 9 -41.951737756771294 10 -43.783702197005049
		 11 -48.020384975031142 12 -50.294685384750416 13 -48.866329579625855 14 -47.059791450753515
		 15 -45.889133453369141 16 -44.863773410748472 17 -44.529789205395439 18 -42.605319244384788
		 19 -35.829178683816053 20 -25.128482979609032 21 -12.238503265251243 22 -0.70134184904074004
		 23 6.6283402906186115 24 8.025634765625 25 8.025634765625 26 8.025634765625 27 8.025634765625
		 28 8.025634765625 29 8.025634765625 30 8.025634765625 31 8.025634765625 32 8.025634765625
		 33 8.025634765625 34 8.025634765625 38 -57.252033233642578 39 -62.853307718455376
		 40 -68.551706515344591 41 -76.400628814697555 42 -80.720591832478874 43 -78.48575932360346
		 44 -75.840934916243143 45 -62.033103676309587 46 -54.410706800554799 47 -52.615957794189455
		 48 -52.895076226107939 49 -53.376276919812597 50 -53.670640303429948 51 -48.218942394611616
		 52 -45.216736351272601 53 -46.883913803100512 54 -47.7379450213244 55 -44.807050042308227
		 56 -43.281059265136719 57 -42.243542938336226 58 -42.782851776492841 59 -44.834700881802355
		 60 -45.326008821052945 61 -37.851153163325655 62 -22.250596147633427 63 -4.8594537933638566
		 64 5.2624106385135763 65 7.7997517014066711 66 8.025634765625 67 8.025634765625 68 8.025634765625
		 69 8.025634765625 70 8.025634765625 71 8.025634765625 72 8.025634765625 73 8.025634765625
		 74 8.025634765625 75 8.025634765625 76 8.025634765625 80 -35.240303039550781 81 -38.516022155249125
		 82 -43.035832050153168 83 -49.337388179269915 84 -52.437975793293539 85 -52.271789113171245
		 86 -53.252263873077638 87 -55.509101961680798 88 -57.053775590526804 89 -57.347192105789574
		 90 -57.912610173823865 91 -58.384580230712885 92 -56.76177940975078 93 -52.932278436683532
		 94 -48.156729083954758 95 -44.455120747162404 96 -42.647341984907776 97 -42.247607438904893
		 98 -42.555553618761969 99 -42.69938556659465 100 -42.33077163660608 101 -42.348260805720336
		 102 -43.22216796875 103 -46.523331613443212 104 -51.950338509854717 105 -54.888138030548454
		 106 -51.585299452202577 107 -44.232072004561488 108 -33.27126950020206 109 -22.27236667141284
		 110 -15.617891429461478 111 -14.36382007598877 112 -14.36382007598877 113 -14.36382007598877
		 114 -14.36382007598877 115 -14.36382007598877 116 -14.36382007598877 117 -14.36382007598877
		 118 -14.36382007598877 119 -14.36382007598877 120 -14.36382007598877 121 -14.36382007598877
		 122 -14.36382007598877 123 -14.36382007598877 127 -52.564250946044922 128 -52.564250946044922
		 129 -52.564250946044922 130 -52.564250946044922 131 -52.564250946044922 132 -52.564250946044922
		 133 -52.584049065891577 134 -52.695928022942574 135 -52.931426225024836 136 -53.258382129124243
		 137 -53.572634520992949 138 -52.29201786490831 139 -43.95995826721245 140 -34.508184555054036
		 141 -28.047743714135528 142 -25.401071759045674 143 -27.363254389013488 144 -32.841104255384217
		 145 -40.875903759300904 146 -49.470429113456376 147 -52.065359951749024 148 -48.218641173771502
		 149 -46.379204259867564 150 -47.432465780973402 151 -47.484112063503474 152 -44.828556083358073
		 153 -43.281059265136719 154 -41.79015215508467 155 -43.790940964244697 156 -45.496425805242687
		 157 -42.483205590134688 158 -35.958626727624655 159 -28.12880296062448 160 -21.206262871002348
		 161 -16.746158163060997 162 -14.653053222554085 163 -14.36382007598877 164 -14.36382007598877
		 165 -14.36382007598877 166 -14.36382007598877 167 -14.36382007598877 168 -14.36382007598877
		 169 -14.36382007598877 170 -14.36382007598877 171 -14.36382007598877 172 -14.36382007598877
		 173 -14.36382007598877 174 -14.36382007598877 175 -14.36382007598877;
createNode animCurveTA -n "J_shoulder_L_rotateY";
	rename -uid "453A9D76-423F-D8FB-6EB7-339562D3CA54";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.9075338840484619 2 4.7231914896802936
		 3 7.7406563244570981 4 11.326228650449165 5 15.178898618607256 6 19.786963237524091
		 7 24.791083474079905 8 29.043975631713913 9 33.548970462164895 10 38.88460155768604
		 11 40.027113480227349 12 39.682791636797809 13 40.669222552912558 14 41.316931401875557
		 15 41.440494537353516 16 36.359921123451201 17 26.938131099175354 18 20.948579498291021
		 19 20.864114669882536 20 23.182523605806487 21 26.250476364959635 22 28.266042568574932
		 23 28.929718539828343 24 28.977767944335938 25 28.977767944335938 26 28.977767944335938
		 27 28.977767944335938 28 28.977767944335938 29 28.977767944335938 30 28.977767944335938
		 31 28.977767944335938 32 28.977767944335938 33 28.977767944335938 34 28.977767944335938
		 38 10.78169059753418 39 4.078096223596825 40 -1.9592383726940457 41 -6.6513125705720064
		 42 -8.8285151654879108 43 -9.4139037045933751 44 -9.1421651762439868 45 -5.967852429604088
		 46 -2.5076286691024312 47 -1.6610214805603167 48 -2.6177123248461949 49 -3.8886104007722717
		 50 -4.5261946441954644 51 4.7694360163078979 52 20.817174285563528 53 32.68170505523662
		 54 35.472645562969852 55 29.465287586533972 56 21.081167221069336 57 22.357060079778819
		 58 27.669776864084241 59 34.755138260807456 60 40.320350566792534 61 42.721832874414922
		 62 44.157338100433435 63 42.307803442624028 64 35.867886207200776 65 30.191569924208622
		 66 28.977767944335938 67 28.977767944335938 68 28.977767944335938 69 28.977767944335938
		 70 28.977767944335938 71 28.977767944335938 72 28.977767944335938 73 28.977767944335938
		 74 28.977767944335938 75 28.977767944335938 76 28.977767944335938 80 22.079866409301758
		 81 16.196377168758126 82 8.097680734619523 83 1.0416874658553521 84 -0.83269101198590312
		 85 2.238871587075058 86 7.5495903853339277 87 13.755114859707424 88 20.722535754870993
		 89 31.442683510461372 90 42.400977923120472 91 47.086370849609366 92 45.274020812488736
		 93 40.882784291801066 94 34.818782277502812 95 28.838725356946238 96 22.7490825556491
		 97 16.122916993073023 98 11.353643132492723 99 10.427554329687212 100 15.02830995694285
		 101 23.168776036216737 102 31.026311874389648 103 40.407774277141925 104 45.223678550918045
		 105 45.747454657919562 106 46.330503241573069 107 45.916695141248951 108 41.294244412174031
		 109 31.622846203868718 110 21.641008013043887 111 19.009809494018555 112 19.009809494018555
		 113 19.009809494018555 114 19.009809494018555 115 19.009809494018555 116 19.009809494018555
		 117 19.009809494018555 118 19.009809494018555 119 19.009809494018555 120 19.009809494018555
		 121 19.009809494018555 122 19.009809494018555 123 19.009809494018555 127 -1.4518225193023682
		 128 -1.4518225193023682 129 -1.4518225193023682 130 -1.4518225193023682 131 -1.4518225193023682
		 132 -1.4518225193023682 133 -1.5351285321435331 134 -1.9685320382831726 135 -2.7455084653950181
		 136 -3.624541395877114 137 -4.3245187544457995 138 -3.7023322051851117 139 2.4972257500243447
		 140 12.804962219237863 141 22.506868694447316 142 27.251558832471609 143 22.799562824317526
		 144 13.212373156904921 145 3.4483634492560218 146 -2.8392915547056039 147 -1.0468640724821492
		 148 10.117749403988018 149 23.950146436287323 150 33.377451943876679 151 34.972349342626565
		 152 29.146343579034468 153 21.081167221069336 154 25.544253910653516 155 35.509700655859461
		 156 39.809162573663549 157 38.270122237500743 158 35.077512380131168 159 31.07671272703984
		 160 26.58038491137151 161 22.316228123951994 162 19.490094987269188 163 19.009809494018555
		 164 19.009809494018555 165 19.009809494018555 166 19.009809494018555 167 19.009809494018555
		 168 19.009809494018555 169 19.009809494018555 170 19.009809494018555 171 19.009809494018555
		 172 19.009809494018555 173 19.009809494018555 174 19.009809494018555 175 19.009809494018555;
createNode animCurveTA -n "J_shoulder_L_rotateZ";
	rename -uid "1C911DC6-4516-286A-32C3-73A8A73100E9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 9.6111612319946289 2 9.7616615489065204
		 3 9.1385548680797442 4 7.7879398266615425 5 5.8905935150762971 6 3.9081005914568281
		 7 2.2230129348606322 8 1.0415921630859266 9 0.60110238011143657 10 1.4499339930439739
		 11 4.2120836468680576 12 7.0570804254938793 13 8.944679048936754 14 10.714501223731276
		 15 11.340501785278322 16 11.633967304894069 17 11.815569747804872 18 9.9745816726684673
		 19 5.9103332070887227 20 1.7058804500268279 21 -1.0454603792126811 22 -2.0997430438167095
		 23 -2.4221694526134829 24 -2.5965371131896973 25 -2.3251539067262836 26 -1.5437371072250992
		 27 -0.34653711318969815 28 1.1220460873091167 29 2.6848796863114877 30 4.1534628868103027
		 31 5.3506628808457029 32 6.1320796803468891 33 6.4034628868103027 34 6.4034628868103027
		 38 18.311141967773438 39 21.018518041457639 40 22.544216224972882 41 24.386579513549918
		 42 24.15373996168114 43 20.588774919987358 44 17.110124466023397 45 8.3896967860818119
		 46 3.8447632346013063 47 2.7690749359130908 48 3.3680693699046653 49 4.6606012976210316
		 50 6.2248569969903391 51 6.3435307880694554 52 7.6111058797432536 53 9.7065996360778612
		 54 11.37719748539908 55 12.026276370746929 56 12.516016960144043 57 11.794627971804799
		 58 10.418792184194983 59 8.3928810248537964 60 5.4782537957619155 61 0.6694023636805202
		 62 -3.6054673875209668 63 -2.8669124483753787 64 -2.1734842781981039 65 -3.2739148704051972
		 66 -3.5283436302033095 67 -2.993905869222143 68 -1.9829449713184049 69 -0.60501423645454633
		 70 0.99056615944864046 71 2.630890322514297 72 4.1382036774224353 73 5.3491654337922707
		 74 6.1325490953134754 75 6.4034628868103027 76 6.4034628868103027 80 8.4356698989868164
		 81 9.2316753570092978 82 9.4909610378509299 83 9.8731079651803277 84 9.5796966044075518
		 85 8.694342143662702 86 8.6412813263352213 87 9.1546345877063544 88 8.8477002349438898
		 89 7.0684831610701142 90 5.0859959381624176 91 4.181802368164055 92 3.3194364887508012
		 93 2.3700242345367517 94 2.346266121022099 95 3.0919507283945658 96 4.6149805601286511
		 97 6.7252351168740221 98 8.6858800107070291 99 10.18805485809785 100 11.273917176545702
		 101 12.019541226534248 102 12.228507041931152 103 11.669112866542298 104 12.032335764220329
		 105 12.310936257070605 106 7.8520805726776315 107 2.153132287610541 108 -1.2252168583026419
		 109 -2.5192040758864831 110 -3.5858459594618557 111 -4.425320345848931 112 -4.6945095062255868
		 113 -4.4253203458489292 114 -3.6441029752877974 115 -2.4273283938341894 116 -0.89410297528779736
		 117 0.80549049377441317 118 2.5050839628366233 119 4.0383093813830158 120 5.2550839628366246
		 121 6.0363013333977582 122 6.3054904937744141 123 6.3054904937744141 127 12.706160545349121
		 128 12.531811449905433 129 12.01889669926838 130 11.197225034375727 131 10.114549025736055
		 132 8.8337898676043345 133 7.4542712348718423 134 6.1391985513127363 135 4.9783833431430615
		 136 3.9890954939336201 137 3.1545505818188033 138 1.9374200077324029 139 -1.0603545671219585
		 140 -3.1113806915282733 141 -3.7949994961605102 142 -3.6870612699307972 143 -2.5245429893417359
		 144 -0.74208753139650518 145 1.901836139190239 146 5.5842637794778085 147 8.0132891062715288
		 148 8.5114195005955331 149 9.4796370833538042 150 10.862502564075179 151 11.842105976764012
		 152 12.183666831006597 153 12.516016960144043 154 11.259051994625764 155 9.119085795734307
		 156 7.2124328809581604 157 4.9901917588327604 158 2.1733106262218556 159 -0.3573656281273454
		 160 -2.274878215321479 161 -3.8480031091712301 162 -5.0553438287639203 163 -5.6274944635763564
		 164 -5.6274944635763564 165 -5.1003227136401019 166 -4.0928207372045442 167 -2.6945095062255877
		 168 -1.0296351099634746 169 0.7538710552929544 170 2.4975366399727825 171 4.0464293049268152
		 172 5.2629231396703835 173 6.0389273284912575 174 6.3054904937744141 175 6.3054904937744141;
createNode animCurveTA -n "J_shoulder_R_rotateX";
	rename -uid "EA450C17-40E4-41BA-E8FF-AF8562362943";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -41.381431579589844 2 -38.332243405919478
		 3 -32.005440015257719 4 -26.704321614443792 5 -27.311307202369136 6 -35.509045002886346
		 7 -47.045836401933187 8 -54.96913931274419 9 -56.26755060477322 10 -53.329759351582879
		 11 -49.03645531985223 12 -44.032177983994735 13 -33.747384263856361 14 -20.716593835008442
		 15 -14.36382007598877 16 -14.36382007598877 17 -14.36382007598877 18 -14.36382007598877
		 19 -14.36382007598877 20 -14.36382007598877 21 -14.36382007598877 22 -14.36382007598877
		 23 -14.36382007598877 24 -14.36382007598877 25 -14.36382007598877 26 -14.36382007598877
		 27 -14.36382007598877 28 -14.36382007598877 29 -14.36382007598877 30 -14.36382007598877
		 31 -14.36382007598877 32 -14.36382007598877 33 -14.36382007598877 34 -14.36382007598877
		 38 -41.381431579589844 39 -42.447259493925131 40 -43.179460308314994 41 -43.605817260742199
		 42 -43.752936527887975 43 -42.79651139225443 44 -39.025702233995503 45 -33.333338549970833
		 46 -27.907902986054399 47 -25.326261596679693 48 -28.525710731487063 49 -35.706314715405242
		 50 -40.001525851204185 51 -35.988058525398998 52 -29.552794940559501 53 -25.446886672973694
		 54 -26.091950598989303 55 -35.176496649196295 56 -45.889133453369141 57 -43.533812767032167
		 58 -40.267306640488762 59 -39.855136123482076 60 -40.440380466308802 61 -37.432140053028824
		 62 -31.899403525410477 63 -25.233215453780257 64 -18.99092810360731 65 -15.131754160359222
		 66 -14.36382007598877 67 -14.36382007598877 68 -14.36382007598877 69 -14.36382007598877
		 70 -14.36382007598877 71 -14.36382007598877 72 -14.36382007598877 73 -14.36382007598877
		 74 -14.36382007598877 75 -14.36382007598877 76 -14.36382007598877 80 -35.240303039550781
		 81 -33.312186690793638 82 -29.247079087393637 83 -26.160619747614337 84 -25.453991702968583
		 85 -26.793389343161223 86 -30.283447567581476 87 -36.303730753295191 88 -44.444819474020534
		 89 -55.808708292420768 90 -66.243984889179401 91 -71.048612976074196 92 -66.628518629902871
		 93 -57.885904542219194 94 -48.093351014284615 95 -42.440375344276461 96 -41.674296872907732
		 97 -40.902251364503584 98 -40.255552054521978 99 -38.682988338405622 100 -31.178279522763162
		 101 -20.308887494008019 102 -14.36382007598877 103 -19.574980851854264 104 -35.848146799662963
		 105 -45.607221896721363 106 -41.978771040030793 107 -34.235787443263156 108 -25.231872357370904
		 109 -18.480150050091833 110 -15.001081514060033 111 -14.36382007598877 112 -14.36382007598877
		 113 -14.36382007598877 114 -14.36382007598877 115 -14.36382007598877 116 -14.36382007598877
		 117 -14.36382007598877 118 -14.36382007598877 119 -14.36382007598877 120 -14.36382007598877
		 121 -14.36382007598877 122 -14.36382007598877 123 -14.36382007598877 127 -41.381431579589844
		 128 -45.637293801969669 129 -49.458697090578518 130 -52.657235659214855 131 -55.037692707412035
		 132 -56.404158525583732 133 -55.74503799022451 134 -50.674028597254484 135 -42.327935447570887
		 136 -33.449683902603986 137 -26.492698676598092 138 -24.252470016479492 139 -24.252470016479492
		 140 -24.252470016479492 141 -24.252470016479492 142 -24.252470016479492 143 -30.188357972212994
		 144 -44.29390120355103 145 -58.869370766110691 146 -67.823151615726815 147 -69.320430467605519
		 148 -65.240562848305288 149 -58.067495500214314 150 -48.143952804302955 151 -31.209003014325365
		 152 -5.7510440094901707 153 8.025634765625 154 2.7540758371613916 155 -8.957584958437085
		 156 -14.36382007598877 157 -14.36382007598877 158 -14.36382007598877 159 -14.36382007598877
		 160 -14.36382007598877 161 -14.36382007598877 162 -14.36382007598877 163 -14.36382007598877
		 164 -14.36382007598877 165 -14.36382007598877 166 -14.36382007598877 167 -14.36382007598877
		 168 -14.36382007598877 169 -14.36382007598877 170 -14.36382007598877 171 -14.36382007598877
		 172 -14.36382007598877 173 -14.36382007598877 174 -14.36382007598877 175 -14.36382007598877;
createNode animCurveTA -n "J_shoulder_R_rotateY";
	rename -uid "429D8643-4A73-7638-8554-D3A309B7FF81";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.9075338840484619 2 -5.0641256939635158
		 3 -9.7873445423402821 4 -14.188316190885912 5 -16.29728381642029 6 -17.585946818590184
		 7 -18.224277307395223 8 -18.423291503906256 9 -19.889798392131208 10 -24.089000388352876
		 11 -29.189229997647889 12 -32.321936529164454 13 -30.616638911281452 14 -24.114340415477795
		 15 -19.009809494018555 16 -19.009809494018555 17 -19.009809494018555 18 -19.009809494018555
		 19 -19.009809494018555 20 -19.009809494018555 21 -19.009809494018555 22 -19.009809494018555
		 23 -19.009809494018555 24 -19.009809494018555 25 -19.009809494018555 26 -19.009809494018555
		 27 -19.009809494018555 28 -19.009809494018555 29 -19.009809494018555 30 -19.009809494018555
		 31 -19.009809494018555 32 -19.009809494018555 33 -19.009809494018555 34 -19.009809494018555
		 38 -2.9075338840484619 39 -2.225188648561637 40 -1.9798061194496899 41 -1.9783233213424702
		 42 -2.0048499682943035 43 -2.5433344863312968 44 -5.0877342066068847 45 -9.2890568896182835
		 46 -13.540264401951308 47 -17.209351730346782 48 -21.953733008681674 49 -26.104527487064054
		 50 -27.753093520073605 51 -25.126595303299258 52 -19.945027108442513 53 -15.179550113678077
		 54 -16.412867671227126 55 -31.205990673988836 56 -41.440494537353516 57 -35.818053898600823
		 58 -22.399903569935162 59 -7.2771811071643562 60 -0.28301087425100413 61 -1.7772719029407995
		 62 -5.5675210703881728 63 -10.623153248023144 64 -15.445258568111898 65 -18.418445626959489
		 66 -19.009809494018555 67 -19.009809494018555 68 -19.009809494018555 69 -19.009809494018555
		 70 -19.009809494018555 71 -19.009809494018555 72 -19.009809494018555 73 -19.009809494018555
		 74 -19.009809494018555 75 -19.009809494018555 76 -19.009809494018555 80 -22.079866409301758
		 81 -20.885846085805511 82 -18.675547833085066 83 -16.508412418122159 84 -16.231497012683359
		 85 -18.841270870737588 86 -23.282164372988476 87 -27.962485321492519 88 -30.736428134917414
		 89 -28.768581379401535 90 -24.068691366301252 91 -21.444769859313972 92 -23.079203212699113
		 93 -26.170142215507326 94 -29.160936433025032 95 -30.687345941052136 96 -30.293783574225927
		 97 -29.148562639951699 98 -28.148085493305086 99 -27.362802931629894 100 -25.004798727546543
		 101 -21.145071667830248 102 -19.009809494018555 103 -26.104316451773094 104 -35.465899046025157
		 105 -39.867405116217462 106 -38.026054244926954 107 -34.225759389008779 108 -29.344329896840922
		 109 -24.151950880692851 110 -20.022285921271887 111 -19.009809494018555 112 -19.009809494018555
		 113 -19.009809494018555 114 -19.009809494018555 115 -19.009809494018555 116 -19.009809494018555
		 117 -19.009809494018555 118 -19.009809494018555 119 -19.009809494018555 120 -19.009809494018555
		 121 -19.009809494018555 122 -19.009809494018555 123 -19.009809494018555 127 -2.9075338840484619
		 128 -0.80204186045015946 129 0.48899009443492114 130 1.1395104702151497 131 1.3501512335636179
		 132 1.3370906657881654 133 0.91202638977460293 134 -1.1432834317679474 135 -4.8419921549858209
		 136 -8.9777374994415382 137 -12.181134388586798 138 -13.181211471557617 139 -13.181211471557617
		 140 -13.181211471557617 141 -13.181211471557617 142 -13.181211471557617 143 -14.564619999578992
		 144 -16.254934861577276 145 -17.008332414596254 146 -17.261017022079354 147 -17.760316716904576
		 148 -19.515194916185035 149 -22.407666027205302 150 -25.616004834734593 151 -29.126345688701665
		 152 -32.124239164962276 153 -28.977767944335938 154 -26.541431989781678 155 -21.428831934474701
		 156 -19.009809494018555 157 -19.009809494018555 158 -19.009809494018555 159 -19.009809494018555
		 160 -19.009809494018555 161 -19.009809494018555 162 -19.009809494018555 163 -19.009809494018555
		 164 -19.009809494018555 165 -19.009809494018555 166 -19.009809494018555 167 -19.009809494018555
		 168 -19.009809494018555 169 -19.009809494018555 170 -19.009809494018555 171 -19.009809494018555
		 172 -19.009809494018555 173 -19.009809494018555 174 -19.009809494018555 175 -19.009809494018555;
createNode animCurveTA -n "J_shoulder_R_rotateZ";
	rename -uid "064DCC3C-429C-E918-5EF6-A991392BB0B5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -9.6111612319946289 2 -8.3477613902413292
		 3 -5.8023361704741037 4 -3.3854037084245903 5 -1.9444246337708659 6 -2.4701059159871921
		 7 -5.7197460608713975 8 -9.7055600357055987 9 -10.954967976409867 10 -10.094730803489153
		 11 -8.6585473332197083 12 -7.2909109826665777 13 -6.0570748680467377 14 -6.1039144531096152
		 15 -6.3054904937744141 16 -6.0944146665250933 17 -5.4866460446908372 18 -4.5554904937744141
		 19 -3.4132591156086711 20 -2.1977218719401579 21 -1.055490493774415 22 -0.12433494285799185
		 23 0.48343367897626432 24 0.69450950622558594 25 0.48343367897626432 26 -0.12433494285799096
		 27 -1.0554904937744132 28 -2.1977218719401579 29 -3.4132591156086689 30 -4.5554904937744141
		 31 -5.4866460446908363 32 -6.0944146665250924 33 -6.3054904937744141 34 -6.3054904937744141
		 38 -9.6111612319946289 39 -9.6775599656439102 40 -9.1677294309522015 41 -8.1773260498046891
		 42 -6.8556392604647822 43 -5.1086783942296519 44 -2.6442054373779476 45 -0.13607267314302796
		 46 1.5366503650022718 47 1.9245422554015974 48 0.43708544368900082 49 -2.532840317187206
		 50 -5.1677324165843492 51 -5.3588593138297496 52 -5.0387207109953192 53 -5.0543602275848638
		 54 -5.9555903303324955 55 -8.4860142798909788 56 -11.340501785278322 57 -10.909899147229554
		 58 -9.8957540896028391 59 -8.4608729877349376 60 -6.8805776150568807 61 -4.6429863598381873
		 62 -2.0982944316954901 63 -0.069499434764311196 64 1.16633985795601 65 1.6469668415959822
		 66 1.6399547198364752 67 1.2124045110515418 68 0.40363579272855166 69 -0.69870879516253481
		 70 -1.9751731118850842 71 -3.2874324423376096 72 -4.4932831262641209 73 -5.4620525313599879
		 74 -6.0887594605769522 75 -6.3054904937744141 76 -6.3054904937744141 80 -8.4356698989868164
		 81 -7.7989591008372701 82 -6.273225732201019 83 -4.5962084459732218 84 -3.3162233978826086
		 85 -2.5080129114118406 86 -1.9766026426800904 87 -1.864989653032646 88 -3.0346049653731777
		 89 -7.5593897414883058 90 -14.548569612453514 91 -18.487793731689433 92 -14.693914016470766
		 93 -8.6576257690155565 94 -4.3529510448354003 95 -3.3512629007733823 96 -4.7277399148847445
		 97 -6.6188942384781155 98 -8.3517667409854663 99 -9.2449488916126512 100 -8.1894085336052456
		 101 -6.8089780932177062 102 -6.3054904937744141 103 -6.38838586427865 104 -6.8977001420696933
		 105 -7.6439414152822032 106 -5.6024077319368715 107 -3.0105049130371198 108 -0.96401285874925868
		 109 0.51023054252015676 110 1.7451761530666063 111 2.4742638295537773 112 2.6945095062255859
		 113 2.4742638295537756 114 1.835085980912851 115 0.83954314154171605 116 -0.41491401908715098
		 117 -1.8054904937744132 118 -3.1960669684616763 119 -4.4505241290905424 120 -5.4460669684616771
		 121 -6.0852448171026046 122 -6.3054904937744141 123 -6.3054904937744141 127 -9.6111612319946289
		 128 -10.989344607325826 129 -12.144306187698859 130 -12.939752175615448 131 -13.233399480769801
		 132 -12.893237064785573 133 -11.455769067413252 134 -8.0600479969880165 135 -3.7888449157241548
		 136 -0.24753513754866852 137 1.9327588194823078 138 2.8928996923224446 139 3.3203286511866565
		 140 3.4656195640563965 141 3.3203286511866565 142 2.8928996923224481 143 1.076454519540853
		 144 -3.9501816741632525 145 -12.418971194736759 146 -20.387456433932751 147 -23.246223774379711
		 148 -21.636403054139151 149 -18.061857211285762 150 -13.618355577256246 151 -9.2946060051718895
		 152 -6.3119546451277628 153 -6.4034628868103027 154 -6.1890198712596654 155 -5.3144395974428065
		 156 -4.4229395030680818 157 -3.1321956156063897 158 -1.679140961706536 159 -0.19288582399284238
		 160 1.194509506225585 161 2.3597688653747149 162 3.1993538457376829 163 3.6386636373512293
		 164 3.6386636373512293 165 3.1993538457376829 166 2.3597688653747166 167 1.1945095062255868
		 168 -0.1928858239928406 169 -1.6791409617065316 170 -3.1321956156063875 171 -4.4229395030680809
		 172 -5.4366843653543881 173 -6.0833545227051165 174 -6.3054904937744141 175 -6.3054904937744141;
createNode animCurveTA -n "J_spine_rotateX";
	rename -uid "7DF8CA65-454B-F5EF-BD37-C3BA4FF9985E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7 2 7 3 7 4 7 5 7 6 7 7 7 8 7 9 7 10 7
		 11 7 12 6.9704752024351482 13 6.5280942868335057 14 5.8546447929533185 15 5.5 16 5.5
		 17 5.5 18 5.5 19 5.5 20 5.5 21 5.5 22 5.5 23 5.5 24 5.5 25 5.5 26 5.5 27 5.5 28 5.5
		 29 5.5 30 5.5 31 5.5 32 5.5 33 5.5 34 5.5 38 7 39 7 40 7 41 7 42 7 43 7 44 7 45 7
		 46 7 47 6.8968749999999934 48 6.4284838568239611 49 5.8145507413902795 50 5.5 51 5.5
		 52 5.5 53 5.5 54 5.5 55 5.5 56 5.5 57 5.5 58 5.5 59 5.5 60 5.5 61 5.5 62 5.5 63 5.5
		 64 5.5 65 5.5 66 5.5 67 5.5 68 5.5 69 5.5 70 5.5 71 5.5 72 5.5 73 5.5 74 5.5 75 5.5
		 76 5.5 80 7 81 7 82 7 83 7 84 7 85 7 86 7 87 7 88 7 89 7 90 7 91 7 92 7 93 7 94 7
		 95 7 96 6.7517631935586619 97 6.1856236049107114 98 5.6917297114158085 99 5.5 100 5.5
		 101 5.5 102 5.5 103 5.5 104 5.5 105 5.5 106 5.5 107 5.5 108 5.5 109 5.5 110 5.5 111 5.5
		 112 5.5 113 5.5 114 5.5 115 5.5 116 5.5 117 5.5 118 5.5 119 5.5 120 5.5 121 5.5 122 5.5
		 123 5.5 127 7 128 7 129 7 130 7 131 7 132 7 133 6.9588744607375155 134 6.7455857915553983
		 135 6.3658452905227785 136 5.9407727720907637 137 5.6063202037586137 138 5.5 139 5.5
		 140 5.5 141 5.5 142 5.5 143 5.5 144 5.5 145 5.5 146 5.5 147 5.5 148 5.5 149 5.5 150 5.5
		 151 5.5 152 5.5 153 5.5 154 5.5 155 5.5 156 5.5 157 5.5 158 5.5 159 5.5 160 5.5 161 5.5
		 162 5.5 163 5.5 164 5.5 165 5.5 166 5.5 167 5.5 168 5.5 169 5.5 170 5.5 171 5.5 172 5.5
		 173 5.5 174 5.5 175 5.5;
createNode animCurveTA -n "J_tassel_L_rotateX";
	rename -uid "D1AE6519-4137-4EF6-76DD-5CB141BF2106";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 6.0500001907348633 2 6.0500001907348633
		 3 6.0500001907348633 4 6.0500001907348633 5 6.0500001907348633 6 6.0500001907348633
		 7 6.0500001907348633 8 6.0500001907348633 9 6.0500001907348633 10 6.0500001907348633
		 11 6.0500001907348633 12 6.0500001907348633 13 6.0500001907348633 14 6.0500001907348633
		 15 6.0500001907348633 16 6.0500001907348633 17 6.0500001907348633 18 6.0500001907348633
		 19 6.0500001907348633 20 6.0500001907348633 21 6.0500001907348633 22 6.0500001907348633
		 23 6.0500001907348633 24 6.0500001907348633 25 6.0500001907348633 26 6.0500001907348633
		 27 6.0500001907348633 28 6.0500001907348633 29 6.0500001907348633 30 6.0500001907348633
		 31 6.0500001907348633 32 6.0500001907348633 33 6.0500001907348633 34 6.0500001907348633
		 38 6.0500001907348633 39 6.0500001907348633 40 6.0500001907348633 41 6.0500001907348633
		 42 6.0500001907348633 43 6.0500001907348633 44 6.0500001907348633 45 6.0500001907348633
		 46 6.0500001907348633 47 6.0500001907348633 48 6.0500001907348633 49 6.0500001907348633
		 50 6.0500001907348633 51 6.0500001907348633 52 6.0500001907348633 53 6.0500001907348633
		 54 6.0500001907348633 55 6.0500001907348633 56 6.0500001907348633 57 6.0500001907348633
		 58 6.0500001907348633 59 6.0500001907348633 60 6.0500001907348633 61 6.0500001907348633
		 62 6.0500001907348633 63 6.0500001907348633 64 6.0500001907348633 65 6.0500001907348633
		 66 6.0500001907348633 67 6.0500001907348633 68 6.0500001907348633 69 6.0500001907348633
		 70 6.0500001907348633 71 6.0500001907348633 72 6.0500001907348633 73 6.0500001907348633
		 74 6.0500001907348633 75 6.0500001907348633 76 6.0500001907348633 80 6.0500001907348633
		 81 6.0500001907348633 82 6.0500001907348633 83 6.0500001907348633 84 6.0500001907348633
		 85 6.0500001907348633 86 6.0500001907348633 87 6.0500001907348633 88 6.0500001907348633
		 89 6.0500001907348633 90 6.0500001907348633 91 6.0500001907348633 92 6.0500001907348633
		 93 6.0500001907348633 94 6.0500001907348633 95 6.0500001907348633 96 6.0500001907348633
		 97 6.0500001907348633 98 6.0500001907348633 99 6.0500001907348633 100 6.0500001907348633
		 101 6.0500001907348633 102 6.0500001907348633 103 6.0500001907348633 104 6.0500001907348633
		 105 6.0500001907348633 106 6.0500001907348633 107 6.0500001907348633 108 6.0500001907348633
		 109 6.0500001907348633 110 6.0500001907348633 111 6.0500001907348633 112 6.0500001907348633
		 113 6.0500001907348633 114 6.0500001907348633 115 6.0500001907348633 116 6.0500001907348633
		 117 6.0500001907348633 118 6.0500001907348633 119 6.0500001907348633 120 6.0500001907348633
		 121 6.0500001907348633 122 6.0500001907348633 123 6.0500001907348633 127 6.0500001907348633
		 128 6.0500001907348633 129 6.0500001907348633 130 6.0500001907348633 131 6.0500001907348633
		 132 6.0500001907348633 133 6.0500001907348633 134 6.0500001907348633 135 6.0500001907348633
		 136 6.0500001907348633 137 6.0500001907348633 138 6.0500001907348633 139 6.0500001907348633
		 140 6.0500001907348633 141 6.0500001907348633 142 6.0500001907348633 143 6.0500001907348633
		 144 6.0500001907348633 145 6.0500001907348633 146 6.0500001907348633 147 6.0500001907348633
		 148 6.0500001907348633 149 6.0500001907348633 150 6.0500001907348633 151 6.0500001907348633
		 152 6.0500001907348633 153 6.0500001907348633 154 6.0500001907348633 155 6.0500001907348633
		 156 6.0500001907348633 157 6.0500001907348633 158 6.0500001907348633 159 6.0500001907348633
		 160 6.0500001907348633 161 6.0500001907348633 162 6.0500001907348633 163 6.0500001907348633
		 164 6.0500001907348633 165 6.0500001907348633 166 6.0500001907348633 167 6.0500001907348633
		 168 6.0500001907348633 169 6.0500001907348633 170 6.0500001907348633 171 6.0500001907348633
		 172 6.0500001907348633 173 6.0500001907348633 174 6.0500001907348633 175 6.0500001907348633;
createNode animCurveTA -n "J_tassel_L_rotateZ";
	rename -uid "0771EDDE-49D9-A006-14DE-4FB6023DC19E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.9499998092651367 2 4.9499998092651367
		 3 4.9499998092651367 4 4.9499998092651367 5 4.9499998092651367 6 4.9499998092651367
		 7 4.9499998092651367 8 4.9499998092651367 9 4.9499998092651367 10 4.9499998092651367
		 11 4.9499998092651367 12 4.9499998092651367 13 4.9499998092651367 14 4.9499998092651367
		 15 4.9499998092651367 16 4.9499998092651367 17 4.9499998092651367 18 4.9499998092651367
		 19 4.9499998092651367 20 4.9499998092651367 21 4.9499998092651367 22 4.9499998092651367
		 23 4.9499998092651367 24 4.9499998092651367 25 4.9499998092651367 26 4.9499998092651367
		 27 4.9499998092651367 28 4.9499998092651367 29 4.9499998092651367 30 4.9499998092651367
		 31 4.9499998092651367 32 4.9499998092651367 33 4.9499998092651367 34 4.9499998092651367
		 38 4.9499998092651367 39 4.9499998092651367 40 4.9499998092651367 41 4.9499998092651367
		 42 4.9499998092651367 43 4.9499998092651367 44 4.9499998092651367 45 4.9499998092651367
		 46 4.9499998092651367 47 4.9499998092651367 48 4.9499998092651367 49 4.9499998092651367
		 50 4.9499998092651367 51 4.9499998092651367 52 4.9499998092651367 53 4.9499998092651367
		 54 4.9499998092651367 55 4.9499998092651367 56 4.9499998092651367 57 4.9499998092651367
		 58 4.9499998092651367 59 4.9499998092651367 60 4.9499998092651367 61 4.9499998092651367
		 62 4.9499998092651367 63 4.9499998092651367 64 4.9499998092651367 65 4.9499998092651367
		 66 4.9499998092651367 67 4.9499998092651367 68 4.9499998092651367 69 4.9499998092651367
		 70 4.9499998092651367 71 4.9499998092651367 72 4.9499998092651367 73 4.9499998092651367
		 74 4.9499998092651367 75 4.9499998092651367 76 4.9499998092651367 80 4.9499998092651367
		 81 4.9499998092651367 82 4.9499998092651367 83 4.9499998092651367 84 4.9499998092651367
		 85 4.9499998092651367 86 4.9499998092651367 87 4.9499998092651367 88 4.9499998092651367
		 89 4.9499998092651367 90 4.9499998092651367 91 4.9499998092651367 92 4.9499998092651367
		 93 4.9499998092651367 94 4.9499998092651367 95 4.9499998092651367 96 4.9499998092651367
		 97 4.9499998092651367 98 4.9499998092651367 99 4.9499998092651367 100 4.9499998092651367
		 101 4.9499998092651367 102 4.9499998092651367 103 4.9499998092651367 104 4.9499998092651367
		 105 4.9499998092651367 106 4.9499998092651367 107 4.9499998092651367 108 4.9499998092651367
		 109 4.9499998092651367 110 4.9499998092651367 111 4.9499998092651367 112 4.9499998092651367
		 113 4.9499998092651367 114 4.9499998092651367 115 4.9499998092651367 116 4.9499998092651367
		 117 4.9499998092651367 118 4.9499998092651367 119 4.9499998092651367 120 4.9499998092651367
		 121 4.9499998092651367 122 4.9499998092651367 123 4.9499998092651367 127 4.9499998092651367
		 128 4.9499998092651367 129 4.9499998092651367 130 4.9499998092651367 131 4.9499998092651367
		 132 4.9499998092651367 133 4.9499998092651367 134 4.9499998092651367 135 4.9499998092651367
		 136 4.9499998092651367 137 4.9499998092651367 138 4.9499998092651367 139 4.9499998092651367
		 140 4.9499998092651367 141 4.9499998092651367 142 4.9499998092651367 143 4.9499998092651367
		 144 4.9499998092651367 145 4.9499998092651367 146 4.9499998092651367 147 4.9499998092651367
		 148 4.9499998092651367 149 4.9499998092651367 150 4.9499998092651367 151 4.9499998092651367
		 152 4.9499998092651367 153 4.9499998092651367 154 4.9499998092651367 155 4.9499998092651367
		 156 4.9499998092651367 157 4.9499998092651367 158 4.9499998092651367 159 4.9499998092651367
		 160 4.9499998092651367 161 4.9499998092651367 162 4.9499998092651367 163 4.9499998092651367
		 164 4.9499998092651367 165 4.9499998092651367 166 4.9499998092651367 167 4.9499998092651367
		 168 4.9499998092651367 169 4.9499998092651367 170 4.9499998092651367 171 4.9499998092651367
		 172 4.9499998092651367 173 4.9499998092651367 174 4.9499998092651367 175 4.9499998092651367;
createNode animCurveTA -n "J_tassel_LEnd_rotateX";
	rename -uid "426DF385-4A17-CCD2-3309-D79EC2304CEC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7.6999998092651367 2 7.6999998092651367
		 3 7.6999998092651367 4 7.6999998092651367 5 7.6999998092651367 6 7.6999998092651367
		 7 7.6999998092651367 8 7.6999998092651367 9 7.6999998092651367 10 7.6999998092651367
		 11 7.6999998092651367 12 7.6999998092651367 13 7.6999998092651367 14 7.6999998092651367
		 15 7.6999998092651367 16 7.6999998092651367 17 7.6999998092651367 18 7.6999998092651367
		 19 7.6999998092651367 20 7.6999998092651367 21 7.6999998092651367 22 7.6999998092651367
		 23 7.6999998092651367 24 7.6999998092651367 25 7.6999998092651367 26 7.6999998092651367
		 27 7.6999998092651367 28 7.6999998092651367 29 7.6999998092651367 30 7.6999998092651367
		 31 7.6999998092651367 32 7.6999998092651367 33 7.6999998092651367 34 7.6999998092651367
		 38 7.6999998092651367 39 7.6999998092651367 40 7.6999998092651367 41 7.6999998092651367
		 42 7.6999998092651367 43 7.6999998092651367 44 7.6999998092651367 45 7.6999998092651367
		 46 7.6999998092651367 47 7.6999998092651367 48 7.6999998092651367 49 7.6999998092651367
		 50 7.6999998092651367 51 7.6999998092651367 52 7.6999998092651367 53 7.6999998092651367
		 54 7.6999998092651367 55 7.6999998092651367 56 7.6999998092651367 57 7.6999998092651367
		 58 7.6999998092651367 59 7.6999998092651367 60 7.6999998092651367 61 7.6999998092651367
		 62 7.6999998092651367 63 7.6999998092651367 64 7.6999998092651367 65 7.6999998092651367
		 66 7.6999998092651367 67 7.6999998092651367 68 7.6999998092651367 69 7.6999998092651367
		 70 7.6999998092651367 71 7.6999998092651367 72 7.6999998092651367 73 7.6999998092651367
		 74 7.6999998092651367 75 7.6999998092651367 76 7.6999998092651367 80 7.6999998092651367
		 81 7.6999998092651367 82 7.6999998092651367 83 7.6999998092651367 84 7.6999998092651367
		 85 7.6999998092651367 86 7.6999998092651367 87 7.6999998092651367 88 7.6999998092651367
		 89 7.6999998092651367 90 7.6999998092651367 91 7.6999998092651367 92 7.6999998092651367
		 93 7.6999998092651367 94 7.6999998092651367 95 7.6999998092651367 96 7.6999998092651367
		 97 7.6999998092651367 98 7.6999998092651367 99 7.6999998092651367 100 7.6999998092651367
		 101 7.6999998092651367 102 7.6999998092651367 103 7.6999998092651367 104 7.6999998092651367
		 105 7.6999998092651367 106 7.6999998092651367 107 7.6999998092651367 108 7.6999998092651367
		 109 7.6999998092651367 110 7.6999998092651367 111 7.6999998092651367 112 7.6999998092651367
		 113 7.6999998092651367 114 7.6999998092651367 115 7.6999998092651367 116 7.6999998092651367
		 117 7.6999998092651367 118 7.6999998092651367 119 7.6999998092651367 120 7.6999998092651367
		 121 7.6999998092651367 122 7.6999998092651367 123 7.6999998092651367 127 7.6999998092651367
		 128 7.6999998092651367 129 7.6999998092651367 130 7.6999998092651367 131 7.6999998092651367
		 132 7.6999998092651367 133 7.6999998092651367 134 7.6999998092651367 135 7.6999998092651367
		 136 7.6999998092651367 137 7.6999998092651367 138 7.6999998092651367 139 7.6999998092651367
		 140 7.6999998092651367 141 7.6999998092651367 142 7.6999998092651367 143 7.6999998092651367
		 144 7.6999998092651367 145 7.6999998092651367 146 7.6999998092651367 147 7.6999998092651367
		 148 7.6999998092651367 149 7.6999998092651367 150 7.6999998092651367 151 7.6999998092651367
		 152 7.6999998092651367 153 7.6999998092651367 154 7.6999998092651367 155 7.6999998092651367
		 156 7.6999998092651367 157 7.6999998092651367 158 7.6999998092651367 159 7.6999998092651367
		 160 7.6999998092651367 161 7.6999998092651367 162 7.6999998092651367 163 7.6999998092651367
		 164 7.6999998092651367 165 7.6999998092651367 166 7.6999998092651367 167 7.6999998092651367
		 168 7.6999998092651367 169 7.6999998092651367 170 7.6999998092651367 171 7.6999998092651367
		 172 7.6999998092651367 173 7.6999998092651367 174 7.6999998092651367 175 7.6999998092651367;
createNode animCurveTA -n "J_tassel_LEnd_rotateZ";
	rename -uid "E10C1DA4-4EFC-07A1-D297-BE9A2A98ED12";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.87000000476837158 2 -0.87000000476837158
		 3 -0.87000000476837158 4 -0.87000000476837158 5 -0.87000000476837158 6 -0.87000000476837158
		 7 -0.87000000476837158 8 -0.87000000476837158 9 -0.87000000476837158 10 -0.87000000476837158
		 11 -0.87000000476837158 12 -0.87000000476837158 13 -0.87000000476837158 14 -0.87000000476837158
		 15 -0.87000000476837158 16 -0.87000000476837158 17 -0.87000000476837158 18 -0.87000000476837158
		 19 -0.87000000476837158 20 -0.87000000476837158 21 -0.87000000476837158 22 -0.87000000476837158
		 23 -0.87000000476837158 24 -0.87000000476837158 25 -0.87000000476837158 26 -0.87000000476837158
		 27 -0.87000000476837158 28 -0.87000000476837158 29 -0.87000000476837158 30 -0.87000000476837158
		 31 -0.87000000476837158 32 -0.87000000476837158 33 -0.87000000476837158 34 -0.87000000476837158
		 38 -0.87000000476837158 39 -0.87000000476837158 40 -0.87000000476837158 41 -0.87000000476837158
		 42 -0.87000000476837158 43 -0.87000000476837158 44 -0.87000000476837158 45 -0.87000000476837158
		 46 -0.87000000476837158 47 -0.87000000476837158 48 -0.87000000476837158 49 -0.87000000476837158
		 50 -0.87000000476837158 51 -0.87000000476837158 52 -0.87000000476837158 53 -0.87000000476837158
		 54 -0.87000000476837158 55 -0.87000000476837158 56 -0.87000000476837158 57 -0.87000000476837158
		 58 -0.87000000476837158 59 -0.87000000476837158 60 -0.87000000476837158 61 -0.87000000476837158
		 62 -0.87000000476837158 63 -0.87000000476837158 64 -0.87000000476837158 65 -0.87000000476837158
		 66 -0.87000000476837158 67 -0.87000000476837158 68 -0.87000000476837158 69 -0.87000000476837158
		 70 -0.87000000476837158 71 -0.87000000476837158 72 -0.87000000476837158 73 -0.87000000476837158
		 74 -0.87000000476837158 75 -0.87000000476837158 76 -0.87000000476837158 80 -0.87000000476837158
		 81 -0.87000000476837158 82 -0.87000000476837158 83 -0.87000000476837158 84 -0.87000000476837158
		 85 -0.87000000476837158 86 -0.87000000476837158 87 -0.87000000476837158 88 -0.87000000476837158
		 89 -0.87000000476837158 90 -0.87000000476837158 91 -0.87000000476837158 92 -0.87000000476837158
		 93 -0.87000000476837158 94 -0.87000000476837158 95 -0.87000000476837158 96 -0.87000000476837158
		 97 -0.87000000476837158 98 -0.87000000476837158 99 -0.87000000476837158 100 -0.87000000476837158
		 101 -0.87000000476837158 102 -0.87000000476837158 103 -0.87000000476837158 104 -0.87000000476837158
		 105 -0.87000000476837158 106 -0.87000000476837158 107 -0.87000000476837158 108 -0.87000000476837158
		 109 -0.87000000476837158 110 -0.87000000476837158 111 -0.87000000476837158 112 -0.87000000476837158
		 113 -0.87000000476837158 114 -0.87000000476837158 115 -0.87000000476837158 116 -0.87000000476837158
		 117 -0.87000000476837158 118 -0.87000000476837158 119 -0.87000000476837158 120 -0.87000000476837158
		 121 -0.87000000476837158 122 -0.87000000476837158 123 -0.87000000476837158 127 -0.87000000476837158
		 128 -0.87000000476837158 129 -0.87000000476837158 130 -0.87000000476837158 131 -0.87000000476837158
		 132 -0.87000000476837158 133 -0.87000000476837158 134 -0.87000000476837158 135 -0.87000000476837158
		 136 -0.87000000476837158 137 -0.87000000476837158 138 -0.87000000476837158 139 -0.87000000476837158
		 140 -0.87000000476837158 141 -0.87000000476837158 142 -0.87000000476837158 143 -0.87000000476837158
		 144 -0.87000000476837158 145 -0.87000000476837158 146 -0.87000000476837158 147 -0.87000000476837158
		 148 -0.87000000476837158 149 -0.87000000476837158 150 -0.87000000476837158 151 -0.87000000476837158
		 152 -0.87000000476837158 153 -0.87000000476837158 154 -0.87000000476837158 155 -0.87000000476837158
		 156 -0.87000000476837158 157 -0.87000000476837158 158 -0.87000000476837158 159 -0.87000000476837158
		 160 -0.87000000476837158 161 -0.87000000476837158 162 -0.87000000476837158 163 -0.87000000476837158
		 164 -0.87000000476837158 165 -0.87000000476837158 166 -0.87000000476837158 167 -0.87000000476837158
		 168 -0.87000000476837158 169 -0.87000000476837158 170 -0.87000000476837158 171 -0.87000000476837158
		 172 -0.87000000476837158 173 -0.87000000476837158 174 -0.87000000476837158 175 -0.87000000476837158;
createNode animCurveTA -n "J_tassel_R_rotateX";
	rename -uid "682ADC0E-4D13-6A63-28A2-EC8F066D726B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 10.449999809265137 2 10.449999809265137
		 3 10.449999809265137 4 10.449999809265137 5 10.449999809265137 6 10.449999809265137
		 7 10.449999809265137 8 10.449999809265137 9 10.449999809265137 10 10.449999809265137
		 11 10.449999809265137 12 10.449999809265137 13 10.449999809265137 14 10.449999809265137
		 15 10.449999809265137 16 10.449999809265137 17 10.449999809265137 18 10.449999809265137
		 19 10.449999809265137 20 10.449999809265137 21 10.449999809265137 22 10.449999809265137
		 23 10.449999809265137 24 10.449999809265137 25 10.449999809265137 26 10.449999809265137
		 27 10.449999809265137 28 10.449999809265137 29 10.449999809265137 30 10.449999809265137
		 31 10.449999809265137 32 10.449999809265137 33 10.449999809265137 34 10.449999809265137
		 38 10.449999809265137 39 10.449999809265137 40 10.449999809265137 41 10.449999809265137
		 42 10.449999809265137 43 10.449999809265137 44 10.449999809265137 45 10.449999809265137
		 46 10.449999809265137 47 10.449999809265137 48 10.449999809265137 49 10.449999809265137
		 50 10.449999809265137 51 10.449999809265137 52 10.449999809265137 53 10.449999809265137
		 54 10.449999809265137 55 10.449999809265137 56 10.449999809265137 57 10.449999809265137
		 58 10.449999809265137 59 10.449999809265137 60 10.449999809265137 61 10.449999809265137
		 62 10.449999809265137 63 10.449999809265137 64 10.449999809265137 65 10.449999809265137
		 66 10.449999809265137 67 10.449999809265137 68 10.449999809265137 69 10.449999809265137
		 70 10.449999809265137 71 10.449999809265137 72 10.449999809265137 73 10.449999809265137
		 74 10.449999809265137 75 10.449999809265137 76 10.449999809265137 80 10.449999809265137
		 81 10.449999809265137 82 10.449999809265137 83 10.449999809265137 84 10.449999809265137
		 85 10.449999809265137 86 10.449999809265137 87 10.449999809265137 88 10.449999809265137
		 89 10.449999809265137 90 10.449999809265137 91 10.449999809265137 92 10.449999809265137
		 93 10.449999809265137 94 10.449999809265137 95 10.449999809265137 96 10.449999809265137
		 97 10.449999809265137 98 10.449999809265137 99 10.449999809265137 100 10.449999809265137
		 101 10.449999809265137 102 10.449999809265137 103 10.449999809265137 104 10.449999809265137
		 105 10.449999809265137 106 10.449999809265137 107 10.449999809265137 108 10.449999809265137
		 109 10.449999809265137 110 10.449999809265137 111 10.449999809265137 112 10.449999809265137
		 113 10.449999809265137 114 10.449999809265137 115 10.449999809265137 116 10.449999809265137
		 117 10.449999809265137 118 10.449999809265137 119 10.449999809265137 120 10.449999809265137
		 121 10.449999809265137 122 10.449999809265137 123 10.449999809265137 127 10.449999809265137
		 128 10.449999809265137 129 10.449999809265137 130 10.449999809265137 131 10.449999809265137
		 132 10.449999809265137 133 10.449999809265137 134 10.449999809265137 135 10.449999809265137
		 136 10.449999809265137 137 10.449999809265137 138 10.449999809265137 139 10.449999809265137
		 140 10.449999809265137 141 10.449999809265137 142 10.449999809265137 143 10.449999809265137
		 144 10.449999809265137 145 10.449999809265137 146 10.449999809265137 147 10.449999809265137
		 148 10.449999809265137 149 10.449999809265137 150 10.449999809265137 151 10.449999809265137
		 152 10.449999809265137 153 10.449999809265137 154 10.449999809265137 155 10.449999809265137
		 156 10.449999809265137 157 10.449999809265137 158 10.449999809265137 159 10.449999809265137
		 160 10.449999809265137 161 10.449999809265137 162 10.449999809265137 163 10.449999809265137
		 164 10.449999809265137 165 10.449999809265137 166 10.449999809265137 167 10.449999809265137
		 168 10.449999809265137 169 10.449999809265137 170 10.449999809265137 171 10.449999809265137
		 172 10.449999809265137 173 10.449999809265137 174 10.449999809265137 175 10.449999809265137;
createNode animCurveTA -n "J_tassel_R_rotateZ";
	rename -uid "22BB6EEE-45A9-2D74-7E0A-40BDCEE8AB02";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.9499998092651367 2 4.9499998092651367
		 3 4.9499998092651367 4 4.9499998092651367 5 4.9499998092651367 6 4.9499998092651367
		 7 4.9499998092651367 8 4.9499998092651367 9 4.9499998092651367 10 4.9499998092651367
		 11 4.9499998092651367 12 4.9499998092651367 13 4.9499998092651367 14 4.9499998092651367
		 15 4.9499998092651367 16 4.9499998092651367 17 4.9499998092651367 18 4.9499998092651367
		 19 4.9499998092651367 20 4.9499998092651367 21 4.9499998092651367 22 4.9499998092651367
		 23 4.9499998092651367 24 4.9499998092651367 25 4.9499998092651367 26 4.9499998092651367
		 27 4.9499998092651367 28 4.9499998092651367 29 4.9499998092651367 30 4.9499998092651367
		 31 4.9499998092651367 32 4.9499998092651367 33 4.9499998092651367 34 4.9499998092651367
		 38 4.9499998092651367 39 4.9499998092651367 40 4.9499998092651367 41 4.9499998092651367
		 42 4.9499998092651367 43 4.9499998092651367 44 4.9499998092651367 45 4.9499998092651367
		 46 4.9499998092651367 47 4.9499998092651367 48 4.9499998092651367 49 4.9499998092651367
		 50 4.9499998092651367 51 4.9499998092651367 52 4.9499998092651367 53 4.9499998092651367
		 54 4.9499998092651367 55 4.9499998092651367 56 4.9499998092651367 57 4.9499998092651367
		 58 4.9499998092651367 59 4.9499998092651367 60 4.9499998092651367 61 4.9499998092651367
		 62 4.9499998092651367 63 4.9499998092651367 64 4.9499998092651367 65 4.9499998092651367
		 66 4.9499998092651367 67 4.9499998092651367 68 4.9499998092651367 69 4.9499998092651367
		 70 4.9499998092651367 71 4.9499998092651367 72 4.9499998092651367 73 4.9499998092651367
		 74 4.9499998092651367 75 4.9499998092651367 76 4.9499998092651367 80 4.9499998092651367
		 81 4.9499998092651367 82 4.9499998092651367 83 4.9499998092651367 84 4.9499998092651367
		 85 4.9499998092651367 86 4.9499998092651367 87 4.9499998092651367 88 4.9499998092651367
		 89 4.9499998092651367 90 4.9499998092651367 91 4.9499998092651367 92 4.9499998092651367
		 93 4.9499998092651367 94 4.9499998092651367 95 4.9499998092651367 96 4.9499998092651367
		 97 4.9499998092651367 98 4.9499998092651367 99 4.9499998092651367 100 4.9499998092651367
		 101 4.9499998092651367 102 4.9499998092651367 103 4.9499998092651367 104 4.9499998092651367
		 105 4.9499998092651367 106 4.9499998092651367 107 4.9499998092651367 108 4.9499998092651367
		 109 4.9499998092651367 110 4.9499998092651367 111 4.9499998092651367 112 4.9499998092651367
		 113 4.9499998092651367 114 4.9499998092651367 115 4.9499998092651367 116 4.9499998092651367
		 117 4.9499998092651367 118 4.9499998092651367 119 4.9499998092651367 120 4.9499998092651367
		 121 4.9499998092651367 122 4.9499998092651367 123 4.9499998092651367 127 4.9499998092651367
		 128 4.9499998092651367 129 4.9499998092651367 130 4.9499998092651367 131 4.9499998092651367
		 132 4.9499998092651367 133 4.9499998092651367 134 4.9499998092651367 135 4.9499998092651367
		 136 4.9499998092651367 137 4.9499998092651367 138 4.9499998092651367 139 4.9499998092651367
		 140 4.9499998092651367 141 4.9499998092651367 142 4.9499998092651367 143 4.9499998092651367
		 144 4.9499998092651367 145 4.9499998092651367 146 4.9499998092651367 147 4.9499998092651367
		 148 4.9499998092651367 149 4.9499998092651367 150 4.9499998092651367 151 4.9499998092651367
		 152 4.9499998092651367 153 4.9499998092651367 154 4.9499998092651367 155 4.9499998092651367
		 156 4.9499998092651367 157 4.9499998092651367 158 4.9499998092651367 159 4.9499998092651367
		 160 4.9499998092651367 161 4.9499998092651367 162 4.9499998092651367 163 4.9499998092651367
		 164 4.9499998092651367 165 4.9499998092651367 166 4.9499998092651367 167 4.9499998092651367
		 168 4.9499998092651367 169 4.9499998092651367 170 4.9499998092651367 171 4.9499998092651367
		 172 4.9499998092651367 173 4.9499998092651367 174 4.9499998092651367 175 4.9499998092651367;
createNode animCurveTA -n "J_tassel_REnd_rotateX";
	rename -uid "0DA577FF-4591-1703-9570-67B2186AF37C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7.6999998092651367 2 7.6999998092651367
		 3 7.6999998092651367 4 7.6999998092651367 5 7.6999998092651367 6 7.6999998092651367
		 7 7.6999998092651367 8 7.6999998092651367 9 7.6999998092651367 10 7.6999998092651367
		 11 7.6999998092651367 12 7.6999998092651367 13 7.6999998092651367 14 7.6999998092651367
		 15 7.6999998092651367 16 7.6999998092651367 17 7.6999998092651367 18 7.6999998092651367
		 19 7.6999998092651367 20 7.6999998092651367 21 7.6999998092651367 22 7.6999998092651367
		 23 7.6999998092651367 24 7.6999998092651367 25 7.6999998092651367 26 7.6999998092651367
		 27 7.6999998092651367 28 7.6999998092651367 29 7.6999998092651367 30 7.6999998092651367
		 31 7.6999998092651367 32 7.6999998092651367 33 7.6999998092651367 34 7.6999998092651367
		 38 7.6999998092651367 39 7.6999998092651367 40 7.6999998092651367 41 7.6999998092651367
		 42 7.6999998092651367 43 7.6999998092651367 44 7.6999998092651367 45 7.6999998092651367
		 46 7.6999998092651367 47 7.6999998092651367 48 7.6999998092651367 49 7.6999998092651367
		 50 7.6999998092651367 51 7.6999998092651367 52 7.6999998092651367 53 7.6999998092651367
		 54 7.6999998092651367 55 7.6999998092651367 56 7.6999998092651367 57 7.6999998092651367
		 58 7.6999998092651367 59 7.6999998092651367 60 7.6999998092651367 61 7.6999998092651367
		 62 7.6999998092651367 63 7.6999998092651367 64 7.6999998092651367 65 7.6999998092651367
		 66 7.6999998092651367 67 7.6999998092651367 68 7.6999998092651367 69 7.6999998092651367
		 70 7.6999998092651367 71 7.6999998092651367 72 7.6999998092651367 73 7.6999998092651367
		 74 7.6999998092651367 75 7.6999998092651367 76 7.6999998092651367 80 7.6999998092651367
		 81 7.6999998092651367 82 7.6999998092651367 83 7.6999998092651367 84 7.6999998092651367
		 85 7.6999998092651367 86 7.6999998092651367 87 7.6999998092651367 88 7.6999998092651367
		 89 7.6999998092651367 90 7.6999998092651367 91 7.6999998092651367 92 7.6999998092651367
		 93 7.6999998092651367 94 7.6999998092651367 95 7.6999998092651367 96 7.6999998092651367
		 97 7.6999998092651367 98 7.6999998092651367 99 7.6999998092651367 100 7.6999998092651367
		 101 7.6999998092651367 102 7.6999998092651367 103 7.6999998092651367 104 7.6999998092651367
		 105 7.6999998092651367 106 7.6999998092651367 107 7.6999998092651367 108 7.6999998092651367
		 109 7.6999998092651367 110 7.6999998092651367 111 7.6999998092651367 112 7.6999998092651367
		 113 7.6999998092651367 114 7.6999998092651367 115 7.6999998092651367 116 7.6999998092651367
		 117 7.6999998092651367 118 7.6999998092651367 119 7.6999998092651367 120 7.6999998092651367
		 121 7.6999998092651367 122 7.6999998092651367 123 7.6999998092651367 127 7.6999998092651367
		 128 7.6999998092651367 129 7.6999998092651367 130 7.6999998092651367 131 7.6999998092651367
		 132 7.6999998092651367 133 7.6999998092651367 134 7.6999998092651367 135 7.6999998092651367
		 136 7.6999998092651367 137 7.6999998092651367 138 7.6999998092651367 139 7.6999998092651367
		 140 7.6999998092651367 141 7.6999998092651367 142 7.6999998092651367 143 7.6999998092651367
		 144 7.6999998092651367 145 7.6999998092651367 146 7.6999998092651367 147 7.6999998092651367
		 148 7.6999998092651367 149 7.6999998092651367 150 7.6999998092651367 151 7.6999998092651367
		 152 7.6999998092651367 153 7.6999998092651367 154 7.6999998092651367 155 7.6999998092651367
		 156 7.6999998092651367 157 7.6999998092651367 158 7.6999998092651367 159 7.6999998092651367
		 160 7.6999998092651367 161 7.6999998092651367 162 7.6999998092651367 163 7.6999998092651367
		 164 7.6999998092651367 165 7.6999998092651367 166 7.6999998092651367 167 7.6999998092651367
		 168 7.6999998092651367 169 7.6999998092651367 170 7.6999998092651367 171 7.6999998092651367
		 172 7.6999998092651367 173 7.6999998092651367 174 7.6999998092651367 175 7.6999998092651367;
createNode animCurveTA -n "J_tassel_REnd_rotateZ";
	rename -uid "5B2D1611-4E5B-59C6-20A3-F287F6C415BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.87000000476837158 2 -0.87000000476837158
		 3 -0.87000000476837158 4 -0.87000000476837158 5 -0.87000000476837158 6 -0.87000000476837158
		 7 -0.87000000476837158 8 -0.87000000476837158 9 -0.87000000476837158 10 -0.87000000476837158
		 11 -0.87000000476837158 12 -0.87000000476837158 13 -0.87000000476837158 14 -0.87000000476837158
		 15 -0.87000000476837158 16 -0.87000000476837158 17 -0.87000000476837158 18 -0.87000000476837158
		 19 -0.87000000476837158 20 -0.87000000476837158 21 -0.87000000476837158 22 -0.87000000476837158
		 23 -0.87000000476837158 24 -0.87000000476837158 25 -0.87000000476837158 26 -0.87000000476837158
		 27 -0.87000000476837158 28 -0.87000000476837158 29 -0.87000000476837158 30 -0.87000000476837158
		 31 -0.87000000476837158 32 -0.87000000476837158 33 -0.87000000476837158 34 -0.87000000476837158
		 38 -0.87000000476837158 39 -0.87000000476837158 40 -0.87000000476837158 41 -0.87000000476837158
		 42 -0.87000000476837158 43 -0.87000000476837158 44 -0.87000000476837158 45 -0.87000000476837158
		 46 -0.87000000476837158 47 -0.87000000476837158 48 -0.87000000476837158 49 -0.87000000476837158
		 50 -0.87000000476837158 51 -0.87000000476837158 52 -0.87000000476837158 53 -0.87000000476837158
		 54 -0.87000000476837158 55 -0.87000000476837158 56 -0.87000000476837158 57 -0.87000000476837158
		 58 -0.87000000476837158 59 -0.87000000476837158 60 -0.87000000476837158 61 -0.87000000476837158
		 62 -0.87000000476837158 63 -0.87000000476837158 64 -0.87000000476837158 65 -0.87000000476837158
		 66 -0.87000000476837158 67 -0.87000000476837158 68 -0.87000000476837158 69 -0.87000000476837158
		 70 -0.87000000476837158 71 -0.87000000476837158 72 -0.87000000476837158 73 -0.87000000476837158
		 74 -0.87000000476837158 75 -0.87000000476837158 76 -0.87000000476837158 80 -0.87000000476837158
		 81 -0.87000000476837158 82 -0.87000000476837158 83 -0.87000000476837158 84 -0.87000000476837158
		 85 -0.87000000476837158 86 -0.87000000476837158 87 -0.87000000476837158 88 -0.87000000476837158
		 89 -0.87000000476837158 90 -0.87000000476837158 91 -0.87000000476837158 92 -0.87000000476837158
		 93 -0.87000000476837158 94 -0.87000000476837158 95 -0.87000000476837158 96 -0.87000000476837158
		 97 -0.87000000476837158 98 -0.87000000476837158 99 -0.87000000476837158 100 -0.87000000476837158
		 101 -0.87000000476837158 102 -0.87000000476837158 103 -0.87000000476837158 104 -0.87000000476837158
		 105 -0.87000000476837158 106 -0.87000000476837158 107 -0.87000000476837158 108 -0.87000000476837158
		 109 -0.87000000476837158 110 -0.87000000476837158 111 -0.87000000476837158 112 -0.87000000476837158
		 113 -0.87000000476837158 114 -0.87000000476837158 115 -0.87000000476837158 116 -0.87000000476837158
		 117 -0.87000000476837158 118 -0.87000000476837158 119 -0.87000000476837158 120 -0.87000000476837158
		 121 -0.87000000476837158 122 -0.87000000476837158 123 -0.87000000476837158 127 -0.87000000476837158
		 128 -0.87000000476837158 129 -0.87000000476837158 130 -0.87000000476837158 131 -0.87000000476837158
		 132 -0.87000000476837158 133 -0.87000000476837158 134 -0.87000000476837158 135 -0.87000000476837158
		 136 -0.87000000476837158 137 -0.87000000476837158 138 -0.87000000476837158 139 -0.87000000476837158
		 140 -0.87000000476837158 141 -0.87000000476837158 142 -0.87000000476837158 143 -0.87000000476837158
		 144 -0.87000000476837158 145 -0.87000000476837158 146 -0.87000000476837158 147 -0.87000000476837158
		 148 -0.87000000476837158 149 -0.87000000476837158 150 -0.87000000476837158 151 -0.87000000476837158
		 152 -0.87000000476837158 153 -0.87000000476837158 154 -0.87000000476837158 155 -0.87000000476837158
		 156 -0.87000000476837158 157 -0.87000000476837158 158 -0.87000000476837158 159 -0.87000000476837158
		 160 -0.87000000476837158 161 -0.87000000476837158 162 -0.87000000476837158 163 -0.87000000476837158
		 164 -0.87000000476837158 165 -0.87000000476837158 166 -0.87000000476837158 167 -0.87000000476837158
		 168 -0.87000000476837158 169 -0.87000000476837158 170 -0.87000000476837158 171 -0.87000000476837158
		 172 -0.87000000476837158 173 -0.87000000476837158 174 -0.87000000476837158 175 -0.87000000476837158;
createNode animCurveTA -n "J_tassel_mid_rotateX";
	rename -uid "C2FF1A36-4D83-8E9A-044F-54B1B1F01C9C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 8.25 2 8.25 3 8.25 4 8.25 5 8.25 6 8.25
		 7 8.25 8 8.25 9 8.25 10 8.25 11 8.25 12 8.25 13 8.25 14 8.25 15 8.25 16 8.25 17 8.25
		 18 8.25 19 8.25 20 8.25 21 8.25 22 8.25 23 8.25 24 8.25 25 8.25 26 8.25 27 8.25 28 8.25
		 29 8.25 30 8.25 31 8.25 32 8.25 33 8.25 34 8.25 38 8.25 39 8.25 40 8.25 41 8.25 42 8.25
		 43 8.25 44 8.25 45 8.25 46 8.25 47 8.25 48 8.25 49 8.25 50 8.25 51 8.25 52 8.25 53 8.25
		 54 8.25 55 8.25 56 8.25 57 8.25 58 8.25 59 8.25 60 8.25 61 8.25 62 8.25 63 8.25 64 8.25
		 65 8.25 66 8.25 67 8.25 68 8.25 69 8.25 70 8.25 71 8.25 72 8.25 73 8.25 74 8.25 75 8.25
		 76 8.25 80 8.25 81 8.25 82 8.25 83 8.25 84 8.25 85 8.25 86 8.25 87 8.25 88 8.25 89 8.25
		 90 8.25 91 8.25 92 8.25 93 8.25 94 8.25 95 8.25 96 8.25 97 8.25 98 8.25 99 8.25 100 8.25
		 101 8.25 102 8.25 103 8.25 104 8.25 105 8.25 106 8.25 107 8.25 108 8.25 109 8.25
		 110 8.25 111 8.25 112 8.25 113 8.25 114 8.25 115 8.25 116 8.25 117 8.25 118 8.25
		 119 8.25 120 8.25 121 8.25 122 8.25 123 8.25 127 8.25 128 8.25 129 8.25 130 8.25
		 131 8.25 132 8.25 133 8.25 134 8.25 135 8.25 136 8.25 137 8.25 138 8.25 139 8.25
		 140 8.25 141 8.25 142 8.25 143 8.25 144 8.25 145 8.25 146 8.25 147 8.25 148 8.25
		 149 8.25 150 8.25 151 8.25 152 8.25 153 8.25 154 8.25 155 8.25 156 8.25 157 8.25
		 158 8.25 159 8.25 160 8.25 161 8.25 162 8.25 163 8.25 164 8.25 165 8.25 166 8.25
		 167 8.25 168 8.25 169 8.25 170 8.25 171 8.25 172 8.25 173 8.25 174 8.25 175 8.25;
createNode animCurveTA -n "J_tassel_mid_rotateZ";
	rename -uid "27A77B47-4EB9-B22B-5384-88A261DC30A2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.9499998092651367 2 -4.9499998092651367
		 3 -4.9499998092651367 4 -4.9499998092651367 5 -4.9499998092651367 6 -4.9499998092651367
		 7 -4.9499998092651367 8 -4.9499998092651367 9 -4.9499998092651367 10 -4.9499998092651367
		 11 -4.9499998092651367 12 -4.9499998092651367 13 -4.9499998092651367 14 -4.9499998092651367
		 15 -4.9499998092651367 16 -4.9499998092651367 17 -4.9499998092651367 18 -4.9499998092651367
		 19 -4.9499998092651367 20 -4.9499998092651367 21 -4.9499998092651367 22 -4.9499998092651367
		 23 -4.9499998092651367 24 -4.9499998092651367 25 -4.9499998092651367 26 -4.9499998092651367
		 27 -4.9499998092651367 28 -4.9499998092651367 29 -4.9499998092651367 30 -4.9499998092651367
		 31 -4.9499998092651367 32 -4.9499998092651367 33 -4.9499998092651367 34 -4.9499998092651367
		 38 -4.9499998092651367 39 -4.9499998092651367 40 -4.9499998092651367 41 -4.9499998092651367
		 42 -4.9499998092651367 43 -4.9499998092651367 44 -4.9499998092651367 45 -4.9499998092651367
		 46 -4.9499998092651367 47 -4.9499998092651367 48 -4.9499998092651367 49 -4.9499998092651367
		 50 -4.9499998092651367 51 -4.9499998092651367 52 -4.9499998092651367 53 -4.9499998092651367
		 54 -4.9499998092651367 55 -4.9499998092651367 56 -4.9499998092651367 57 -4.9499998092651367
		 58 -4.9499998092651367 59 -4.9499998092651367 60 -4.9499998092651367 61 -4.9499998092651367
		 62 -4.9499998092651367 63 -4.9499998092651367 64 -4.9499998092651367 65 -4.9499998092651367
		 66 -4.9499998092651367 67 -4.9499998092651367 68 -4.9499998092651367 69 -4.9499998092651367
		 70 -4.9499998092651367 71 -4.9499998092651367 72 -4.9499998092651367 73 -4.9499998092651367
		 74 -4.9499998092651367 75 -4.9499998092651367 76 -4.9499998092651367 80 -4.9499998092651367
		 81 -4.9499998092651367 82 -4.9499998092651367 83 -4.9499998092651367 84 -4.9499998092651367
		 85 -4.9499998092651367 86 -4.9499998092651367 87 -4.9499998092651367 88 -4.9499998092651367
		 89 -4.9499998092651367 90 -4.9499998092651367 91 -4.9499998092651367 92 -4.9499998092651367
		 93 -4.9499998092651367 94 -4.9499998092651367 95 -4.9499998092651367 96 -4.9499998092651367
		 97 -4.9499998092651367 98 -4.9499998092651367 99 -4.9499998092651367 100 -4.9499998092651367
		 101 -4.9499998092651367 102 -4.9499998092651367 103 -4.9499998092651367 104 -4.9499998092651367
		 105 -4.9499998092651367 106 -4.9499998092651367 107 -4.9499998092651367 108 -4.9499998092651367
		 109 -4.9499998092651367 110 -4.9499998092651367 111 -4.9499998092651367 112 -4.9499998092651367
		 113 -4.9499998092651367 114 -4.9499998092651367 115 -4.9499998092651367 116 -4.9499998092651367
		 117 -4.9499998092651367 118 -4.9499998092651367 119 -4.9499998092651367 120 -4.9499998092651367
		 121 -4.9499998092651367 122 -4.9499998092651367 123 -4.9499998092651367 127 -4.9499998092651367
		 128 -4.9499998092651367 129 -4.9499998092651367 130 -4.9499998092651367 131 -4.9499998092651367
		 132 -4.9499998092651367 133 -4.9499998092651367 134 -4.9499998092651367 135 -4.9499998092651367
		 136 -4.9499998092651367 137 -4.9499998092651367 138 -4.9499998092651367 139 -4.9499998092651367
		 140 -4.9499998092651367 141 -4.9499998092651367 142 -4.9499998092651367 143 -4.9499998092651367
		 144 -4.9499998092651367 145 -4.9499998092651367 146 -4.9499998092651367 147 -4.9499998092651367
		 148 -4.9499998092651367 149 -4.9499998092651367 150 -4.9499998092651367 151 -4.9499998092651367
		 152 -4.9499998092651367 153 -4.9499998092651367 154 -4.9499998092651367 155 -4.9499998092651367
		 156 -4.9499998092651367 157 -4.9499998092651367 158 -4.9499998092651367 159 -4.9499998092651367
		 160 -4.9499998092651367 161 -4.9499998092651367 162 -4.9499998092651367 163 -4.9499998092651367
		 164 -4.9499998092651367 165 -4.9499998092651367 166 -4.9499998092651367 167 -4.9499998092651367
		 168 -4.9499998092651367 169 -4.9499998092651367 170 -4.9499998092651367 171 -4.9499998092651367
		 172 -4.9499998092651367 173 -4.9499998092651367 174 -4.9499998092651367 175 -4.9499998092651367;
createNode animCurveTA -n "J_tassel_midEnd_rotateX";
	rename -uid "8C4D063A-40CD-F682-BA18-A38C27A68948";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7.6999998092651367 2 7.6999998092651367
		 3 7.6999998092651367 4 7.6999998092651367 5 7.6999998092651367 6 7.6999998092651367
		 7 7.6999998092651367 8 7.6999998092651367 9 7.6999998092651367 10 7.6999998092651367
		 11 7.6999998092651367 12 7.6999998092651367 13 7.6999998092651367 14 7.6999998092651367
		 15 7.6999998092651367 16 7.6999998092651367 17 7.6999998092651367 18 7.6999998092651367
		 19 7.6999998092651367 20 7.6999998092651367 21 7.6999998092651367 22 7.6999998092651367
		 23 7.6999998092651367 24 7.6999998092651367 25 7.6999998092651367 26 7.6999998092651367
		 27 7.6999998092651367 28 7.6999998092651367 29 7.6999998092651367 30 7.6999998092651367
		 31 7.6999998092651367 32 7.6999998092651367 33 7.6999998092651367 34 7.6999998092651367
		 38 7.6999998092651367 39 7.6999998092651367 40 7.6999998092651367 41 7.6999998092651367
		 42 7.6999998092651367 43 7.6999998092651367 44 7.6999998092651367 45 7.6999998092651367
		 46 7.6999998092651367 47 7.6999998092651367 48 7.6999998092651367 49 7.6999998092651367
		 50 7.6999998092651367 51 7.6999998092651367 52 7.6999998092651367 53 7.6999998092651367
		 54 7.6999998092651367 55 7.6999998092651367 56 7.6999998092651367 57 7.6999998092651367
		 58 7.6999998092651367 59 7.6999998092651367 60 7.6999998092651367 61 7.6999998092651367
		 62 7.6999998092651367 63 7.6999998092651367 64 7.6999998092651367 65 7.6999998092651367
		 66 7.6999998092651367 67 7.6999998092651367 68 7.6999998092651367 69 7.6999998092651367
		 70 7.6999998092651367 71 7.6999998092651367 72 7.6999998092651367 73 7.6999998092651367
		 74 7.6999998092651367 75 7.6999998092651367 76 7.6999998092651367 80 7.6999998092651367
		 81 7.6999998092651367 82 7.6999998092651367 83 7.6999998092651367 84 7.6999998092651367
		 85 7.6999998092651367 86 7.6999998092651367 87 7.6999998092651367 88 7.6999998092651367
		 89 7.6999998092651367 90 7.6999998092651367 91 7.6999998092651367 92 7.6999998092651367
		 93 7.6999998092651367 94 7.6999998092651367 95 7.6999998092651367 96 7.6999998092651367
		 97 7.6999998092651367 98 7.6999998092651367 99 7.6999998092651367 100 7.6999998092651367
		 101 7.6999998092651367 102 7.6999998092651367 103 7.6999998092651367 104 7.6999998092651367
		 105 7.6999998092651367 106 7.6999998092651367 107 7.6999998092651367 108 7.6999998092651367
		 109 7.6999998092651367 110 7.6999998092651367 111 7.6999998092651367 112 7.6999998092651367
		 113 7.6999998092651367 114 7.6999998092651367 115 7.6999998092651367 116 7.6999998092651367
		 117 7.6999998092651367 118 7.6999998092651367 119 7.6999998092651367 120 7.6999998092651367
		 121 7.6999998092651367 122 7.6999998092651367 123 7.6999998092651367 127 7.6999998092651367
		 128 7.6999998092651367 129 7.6999998092651367 130 7.6999998092651367 131 7.6999998092651367
		 132 7.6999998092651367 133 7.6999998092651367 134 7.6999998092651367 135 7.6999998092651367
		 136 7.6999998092651367 137 7.6999998092651367 138 7.6999998092651367 139 7.6999998092651367
		 140 7.6999998092651367 141 7.6999998092651367 142 7.6999998092651367 143 7.6999998092651367
		 144 7.6999998092651367 145 7.6999998092651367 146 7.6999998092651367 147 7.6999998092651367
		 148 7.6999998092651367 149 7.6999998092651367 150 7.6999998092651367 151 7.6999998092651367
		 152 7.6999998092651367 153 7.6999998092651367 154 7.6999998092651367 155 7.6999998092651367
		 156 7.6999998092651367 157 7.6999998092651367 158 7.6999998092651367 159 7.6999998092651367
		 160 7.6999998092651367 161 7.6999998092651367 162 7.6999998092651367 163 7.6999998092651367
		 164 7.6999998092651367 165 7.6999998092651367 166 7.6999998092651367 167 7.6999998092651367
		 168 7.6999998092651367 169 7.6999998092651367 170 7.6999998092651367 171 7.6999998092651367
		 172 7.6999998092651367 173 7.6999998092651367 174 7.6999998092651367 175 7.6999998092651367;
createNode animCurveTA -n "J_tassel_midEnd_rotateZ";
	rename -uid "C7130057-4A58-E928-426B-4F963AC53884";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.87000000476837158 2 -0.87000000476837158
		 3 -0.87000000476837158 4 -0.87000000476837158 5 -0.87000000476837158 6 -0.87000000476837158
		 7 -0.87000000476837158 8 -0.87000000476837158 9 -0.87000000476837158 10 -0.87000000476837158
		 11 -0.87000000476837158 12 -0.87000000476837158 13 -0.87000000476837158 14 -0.87000000476837158
		 15 -0.87000000476837158 16 -0.87000000476837158 17 -0.87000000476837158 18 -0.87000000476837158
		 19 -0.87000000476837158 20 -0.87000000476837158 21 -0.87000000476837158 22 -0.87000000476837158
		 23 -0.87000000476837158 24 -0.87000000476837158 25 -0.87000000476837158 26 -0.87000000476837158
		 27 -0.87000000476837158 28 -0.87000000476837158 29 -0.87000000476837158 30 -0.87000000476837158
		 31 -0.87000000476837158 32 -0.87000000476837158 33 -0.87000000476837158 34 -0.87000000476837158
		 38 -0.87000000476837158 39 -0.87000000476837158 40 -0.87000000476837158 41 -0.87000000476837158
		 42 -0.87000000476837158 43 -0.87000000476837158 44 -0.87000000476837158 45 -0.87000000476837158
		 46 -0.87000000476837158 47 -0.87000000476837158 48 -0.87000000476837158 49 -0.87000000476837158
		 50 -0.87000000476837158 51 -0.87000000476837158 52 -0.87000000476837158 53 -0.87000000476837158
		 54 -0.87000000476837158 55 -0.87000000476837158 56 -0.87000000476837158 57 -0.87000000476837158
		 58 -0.87000000476837158 59 -0.87000000476837158 60 -0.87000000476837158 61 -0.87000000476837158
		 62 -0.87000000476837158 63 -0.87000000476837158 64 -0.87000000476837158 65 -0.87000000476837158
		 66 -0.87000000476837158 67 -0.87000000476837158 68 -0.87000000476837158 69 -0.87000000476837158
		 70 -0.87000000476837158 71 -0.87000000476837158 72 -0.87000000476837158 73 -0.87000000476837158
		 74 -0.87000000476837158 75 -0.87000000476837158 76 -0.87000000476837158 80 -0.87000000476837158
		 81 -0.87000000476837158 82 -0.87000000476837158 83 -0.87000000476837158 84 -0.87000000476837158
		 85 -0.87000000476837158 86 -0.87000000476837158 87 -0.87000000476837158 88 -0.87000000476837158
		 89 -0.87000000476837158 90 -0.87000000476837158 91 -0.87000000476837158 92 -0.87000000476837158
		 93 -0.87000000476837158 94 -0.87000000476837158 95 -0.87000000476837158 96 -0.87000000476837158
		 97 -0.87000000476837158 98 -0.87000000476837158 99 -0.87000000476837158 100 -0.87000000476837158
		 101 -0.87000000476837158 102 -0.87000000476837158 103 -0.87000000476837158 104 -0.87000000476837158
		 105 -0.87000000476837158 106 -0.87000000476837158 107 -0.87000000476837158 108 -0.87000000476837158
		 109 -0.87000000476837158 110 -0.87000000476837158 111 -0.87000000476837158 112 -0.87000000476837158
		 113 -0.87000000476837158 114 -0.87000000476837158 115 -0.87000000476837158 116 -0.87000000476837158
		 117 -0.87000000476837158 118 -0.87000000476837158 119 -0.87000000476837158 120 -0.87000000476837158
		 121 -0.87000000476837158 122 -0.87000000476837158 123 -0.87000000476837158 127 -0.87000000476837158
		 128 -0.87000000476837158 129 -0.87000000476837158 130 -0.87000000476837158 131 -0.87000000476837158
		 132 -0.87000000476837158 133 -0.87000000476837158 134 -0.87000000476837158 135 -0.87000000476837158
		 136 -0.87000000476837158 137 -0.87000000476837158 138 -0.87000000476837158 139 -0.87000000476837158
		 140 -0.87000000476837158 141 -0.87000000476837158 142 -0.87000000476837158 143 -0.87000000476837158
		 144 -0.87000000476837158 145 -0.87000000476837158 146 -0.87000000476837158 147 -0.87000000476837158
		 148 -0.87000000476837158 149 -0.87000000476837158 150 -0.87000000476837158 151 -0.87000000476837158
		 152 -0.87000000476837158 153 -0.87000000476837158 154 -0.87000000476837158 155 -0.87000000476837158
		 156 -0.87000000476837158 157 -0.87000000476837158 158 -0.87000000476837158 159 -0.87000000476837158
		 160 -0.87000000476837158 161 -0.87000000476837158 162 -0.87000000476837158 163 -0.87000000476837158
		 164 -0.87000000476837158 165 -0.87000000476837158 166 -0.87000000476837158 167 -0.87000000476837158
		 168 -0.87000000476837158 169 -0.87000000476837158 170 -0.87000000476837158 171 -0.87000000476837158
		 172 -0.87000000476837158 173 -0.87000000476837158 174 -0.87000000476837158 175 -0.87000000476837158;
createNode animCurveTA -n "J_toe_L_rotateX";
	rename -uid "94BA5AAC-433D-CCBC-4F25-72B400C3C42B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0 3 0 4 0 5 -0.12034400928570166 6 -0.61744356902849151
		 7 -1.3400929743791707 8 -1.8652160358428986 9 -2 10 -2 11 -2 12 -1.8326927911729751
		 13 0.67413258356592543 14 4.4903457384157992 15 6.5 16 6.5 17 6.5 18 6.4585391082763683
		 19 5.870137136126039 20 4.5914915715487421 21 2.9406266119843205 22 1.3589958084327347
		 23 0.23687775958278437 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 -0.036775389192989873 40 -0.21099614967284 41 -0.63248001933100462 42 -1.4255920372406474
		 43 -2.9055275919365235 44 -5.4009786936885229 45 -8.3178119082807349 46 -10.401713408255281
		 47 -10.381249999999957 48 -7.5709031409437637 49 -3.8873044483416765 50 -2 51 -2
		 52 -2 53 -2 54 -1.1743001700679874 55 2.7585038265303088 56 6.5 57 5.4657644114985509
		 58 3.2697471746782103 59 0.99504854078343319 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0 81 -0.34887933142005456 82 -1.0959369419642835
		 83 -1.768724755527221 84 -1.6351275198228281 85 0.1393050050004335 86 3.015973221797887
		 87 5.646804863238807 88 6.1266573992878772 89 3.603040557238598 90 -0.074521756749465762
		 91 -1.9919555544853198 92 -1.7095618435162663 93 -1.0544221836553904 94 -0.14633779162068106
		 95 0.89967855682925357 96 2.439864753002253 97 4.4214206751613485 98 5.9418536367923478
		 99 6.1679555126096215 100 4.2816469386413472 101 1.5105478474214655 102 0 103 1.7879549585458403
		 104 4.9005172326742645 105 6.4601338673124458 106 5.8806410597818095 107 4.6215501296677299
		 108 2.9836008846567199 109 1.3990176269245582 110 0.26414756175055004 111 0 112 0
		 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0 122 0 123 0 127 0 128 0.4792681515767549
		 129 1.7129879346307419 130 3.3553489108018346 131 4.9875920311019444 132 6.1365457075712921
		 133 6.2669553951736399 134 5.0583193933785742 135 2.9064564933252899 136 0.49771263038466568
		 137 -1.3975191495522554 138 -2 139 -2 140 -2 141 -2 142 -2 143 -2.1637347510712432
		 144 -2.5267873688125229 145 -2.9137626702254247 146 -3.1728155825636861 147 -3.2081089764030581
		 148 -3.0378327923058284 149 -2.7260202830649796 150 -2.3152251275510309 151 -1.7835396072491219
		 152 -1.0321620695153131 153 0 154 2.6986835166408736 155 5.5230829689596259 156 6.4423179996029845
		 157 5.9609636071040697 158 4.9085948201346694 159 3.5530496103068154 160 2.111977476556619
		 161 0.88205900990690922 162 0.12447367309363919 163 0 164 0 165 0 166 0 167 0 168 0
		 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_toe_R_rotateX";
	rename -uid "9EF54E65-4F2F-DE84-3630-1DBCAA43553A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.1689000850340221 3 3.6756655373086362
		 4 5.8530628520939887 5 6.3760558379059367 6 5.8330417198581284 7 4.9255143052282486
		 8 3.9556160392761122 9 3.0612462199723667 10 2.1014613375537392 11 1.2948688739137746
		 12 1 13 1 14 1 15 1 16 0.17741681281889088 17 -1.2617885841836851 18 -1.9872428059577947
		 19 -1.806196116445316 20 -1.4127665521423931 21 -0.90480816726660784 22 -0.41815254873817603
		 23 -0.072885460622582374 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 0.72945781554524658 40 2.4932823765358867 41 4.5666398906708485 42 6.0742325921853251
		 43 5.9401189852312433 44 3.6506352679424103 45 0.23273077325435781 46 -2.4517600199868448
		 47 -3.2078906249999974 48 -2.9818951540577072 49 -2.555790910993283 50 -1.9976515764508693
		 51 -1.1106919817242846 52 -0.065233451583808014 53 0.71207031249998587 54 1 55 1
		 56 1 57 1.8751223680585343 58 3.7332909693340821 59 5.6580358715994379 60 6.4562959764960821
		 61 5.8172178531568557 62 4.4749634054792837 63 2.7571897645288148 64 1.1528757398955127
		 65 0.18861979581872423 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0
		 81 0.17443966571002728 82 0.54796847098214174 83 0.88436237776361049 84 0.94689262579654832
		 85 0.67640775372046258 86 0.19165488997863586 87 -0.36844283609213269 88 -0.84296961685035976
		 89 -1.253645845295815 90 -1.6479367892932106 91 -2.0153888940811182 92 -2.4052004948393226
		 93 -2.7972829257533616 94 -3.1024206322357633 95 -3.2406343950732621 96 -3.2267932710193419
		 97 -3.0474185035342241 98 -2.5911666101987403 99 -1.4836889924889671 100 1.2820982062450594
		 101 4.7114117456333151 102 6.5 103 4.1619050542092859 104 0.091631311118269262 105 -1.9877335009146089
		 106 -1.8094280915036756 107 -1.4220153346860982 108 -0.91803102331867015 109 -0.43046695368538651
		 110 -0.081276169269675028 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0
		 121 0 122 0 123 0 127 0 128 0.073733560640065254 129 0.26353659857254219 130 0.51620752072594722
		 131 0.76732179923152077 132 0.94408395154992575 133 0.88347769758682027 134 0.27915974281355088
		 135 -0.79677172465539459 136 -2.0011436082465655 137 -2.9487595747761275 138 -3.235422056955239
		 139 -3.1135838817272972 140 -2.8489120082855348 141 -2.4724034030708131 142 -2.0156489419471169
		 143 -1.5153363206088621 144 -0.9601359414481172 145 -0.30320128852119299 146 0.49625667143191582
		 147 1.62138351668797 148 3.2234924881287736 149 4.9066879276408093 150 6.0698491449033583
		 151 5.8361880848583265 152 3.6289254783420519 153 1 154 -0.65494351750866708 155 -1.7223354022123876
		 156 -1.9822517131488948 157 -1.8341425406539071 158 -1.5103368483726993 159 -1.0932460213650235
		 160 -0.64983924563008943 161 -0.2714027728420752 162 -0.038299593370403333 163 0
		 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_twist_L_rotateX";
	rename -uid "EEAEF7DC-48B5-4767-3043-5EBDA00B2BC4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.0324758857274281e-14 2 0.17310387845712163
		 3 -0.80195342028655758 4 -2.336429723210919 5 -3.7312336116829377 6 -5.2369424569606977
		 7 -7.1838589994348485 8 -9.4422929000854783 9 -13.032521551722965 10 -17.918856088815733
		 11 -20.166265607691145 12 -20.045220436169092 13 -22.787897517510707 14 -27.918953362717907
		 15 -30.324390411376953 16 -30.774070046317807 17 -32.120391313728028 18 -32.46005165863037
		 19 -32.474975648101498 20 -33.710876517826193 21 -36.703563787380816 22 -40.640060198264777
		 23 -43.87457844351426 24 -44.594661712646484 25 -44.594661712646484 26 -44.594661712646484
		 27 -44.594661712646484 28 -44.594661712646484 29 -44.594661712646484 30 -44.594661712646484
		 31 -44.594661712646484 32 -44.594661712646484 33 -44.594661712646484 34 -44.594661712646484
		 38 8.662139067009203e-14 39 4.1382007918390222 40 7.1626617873866474 41 8.9990272331238774
		 42 13.033954650084059 43 20.694028104798242 44 28.875670869769234 45 40.871349071684186
		 46 52.160005894500721 47 64.251146545410478 48 78.004429359903583 49 -51.180840935442809
		 50 -67.870399821326529 51 -56.18046517806588 52 -45.300050085781841 53 -38.159133529663244
		 54 -34.987053667198232 55 -35.20371447724709 56 -35.5970458984375 57 -34.469370143786641
		 58 -32.14564109834685 59 -29.659502190375768 60 -28.388131290855863 61 -28.881317161287622
		 62 -31.469790006647511 63 -36.475605180351238 64 -41.309858475972362 65 -44.06742744263336
		 66 -44.594661712646484 67 -44.594661712646484 68 -44.594661712646484 69 -44.594661712646484
		 70 -44.594661712646484 71 -44.594661712646484 72 -44.594661712646484 73 -44.594661712646484
		 74 -44.594661712646484 75 -44.594661712646484 76 -44.594661712646484 80 -4.8195543659223985e-15
		 81 4.8503530910878458 82 6.2478141207993048 83 5.3812900853622976 84 4.7189262226228115
		 85 5.188191291891405 86 4.7137213633538577 87 2.4796103668509772 88 -0.692239749454861
		 89 -4.5706439004271946 90 -8.3316641210533504 91 -11.463918447494532 92 -15.489670819134947
		 93 -20.658891732022806 94 -26.099428306368068 95 -30.558734241655856 96 -33.135170101405841
		 97 -34.488683829988759 98 -35.569786029938982 99 -36.633824148554375 100 -37.023993639297252
		 101 -36.043146198363623 102 -34.075794219970703 103 -29.262239726105662 104 -24.567767596720088
		 105 -23.400742664750751 106 -24.764041432448831 107 -28.941396054443874 108 -34.77495140596799
		 109 -39.073789394482503 110 -40.766109657586043 111 -40.940929412841797 112 -40.940929412841797
		 113 -40.940929412841797 114 -40.940929412841797 115 -40.940929412841797 116 -40.940929412841797
		 117 -40.940929412841797 118 -40.940929412841797 119 -40.940929412841797 120 -40.940929412841797
		 121 -40.940929412841797 122 -40.940929412841797 123 -40.940929412841797 127 -1.2618714666928765e-13
		 128 5.0385165043439804 129 8.0224126298063592 130 9.7273164059616786 131 11.107976973838479
		 132 13.247085593247268 133 17.063494647857024 134 22.346350333077449 135 28.344080293684822
		 136 34.52015931619934 137 40.30280056960769 138 45.532001512720626 139 52.126339152880703
		 140 60.158635864257491 141 69.359663499929454 142 76.307708929392305 143 -73.238446938106122
		 144 -64.318952297233494 145 -58.752703818223971 146 -57.216729903693114 147 -55.65152962182804
		 148 -50.171230806263218 149 -43.779745562655641 150 -39.062676379023841 151 -36.497280385898044
		 152 -35.647712583058549 153 -35.5970458984375 154 -33.792884853242995 155 -31.733501307889696
		 156 -31.172387436816482 157 -31.9834283070564 158 -33.575491026396698 159 -35.700976201466162
		 160 -37.955391045622385 161 -39.749628724832895 162 -40.778416555767961 163 -40.940929412841797
		 164 -40.940929412841797 165 -40.940929412841797 166 -40.940929412841797 167 -40.940929412841797
		 168 -40.940929412841797 169 -40.940929412841797 170 -40.940929412841797 171 -40.940929412841797
		 172 -40.940929412841797 173 -40.940929412841797 174 -40.940929412841797 175 -40.940929412841797;
createNode animCurveTA -n "J_twist_L_rotateY";
	rename -uid "F6A87135-4ED8-0454-7A5A-9F86C682FD20";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.286771743242275e-14 2 0.25466947475764878
		 3 -0.27587570229830782 4 -1.3404323617134528 5 -2.6279242407883179 6 -4.3699076255943323
		 7 -6.6689887004475175 8 -9.2939497146606769 9 -9.1405809448556106 10 -1.1174654369893864
		 11 8.7170989578336915 12 13.853364351014649 13 15.057105334384119 14 14.073672367470616
		 15 12.529304504394531 16 8.5148740088666521 17 2.6123989447488611 18 -0.42785519516467951
		 19 -0.66554785259965499 20 -1.0255065360888083 21 -1.5373939245078583 22 -2.1629035517021755
		 23 -2.7733650466009085 24 -2.9326980113983154 25 -2.9326980113983154 26 -2.9326980113983154
		 27 -2.9326980113983154 28 -2.9326980113983154 29 -2.9326980113983154 30 -2.9326980113983154
		 31 -2.9326980113983154 32 -2.9326980113983154 33 -2.9326980113983154 34 -2.9326980113983154
		 38 1.5177404011313886e-14 39 -0.21885334637831946 40 -1.0632990204624873 41 -3.8364220190049569
		 42 -6.0901022280057333 43 -5.725531204618771 44 -5.3613888082650103 45 0.58392861137900709
		 46 4.3645444411013656 47 6.6108397293091361 48 9.8660753948495135 49 17.76325785624779
		 50 16.083949830214213 51 17.312737167005761 52 20.393691654016976 53 23.728936843871999
		 54 23.209853775300036 55 13.156503290146564 56 0.33181235194206238 57 -6.8054205605880558
		 58 -12.623794923128715 59 -16.080178588555832 60 -17.112518943162179 61 -17.036862914143761
		 62 -14.930467088465607 63 -9.7047347744908699 64 -5.1340244416982319 65 -3.212447695832481
		 66 -2.9326980113983154 67 -2.9326980113983154 68 -2.9326980113983154 69 -2.9326980113983154
		 70 -2.9326980113983154 71 -2.9326980113983154 72 -2.9326980113983154 73 -2.9326980113983154
		 74 -2.9326980113983154 75 -2.9326980113983154 76 -2.9326980113983154 80 1.398469607125216e-14
		 81 0.96952601946668338 82 1.7591796843824632 83 2.1221176784237339 84 2.5390040309745534
		 85 2.0444122955284745 86 -0.15674665733104332 87 -2.3929458788341349 88 -2.3873730721108619
		 89 -0.52218029375690789 90 1.3607078909782997 91 1.8579782485961909 92 1.8433185903091924
		 93 2.0339055985726757 94 1.8282878861867642 95 0.74677207166254167 96 -1.0740089594380509
		 97 -2.6317269707719548 98 -3.6203923548287871 99 -3.9874829609167026 100 -3.4579150090301187
		 101 -1.608336829458151 102 2.4605605602264404 103 14.779498860173955 104 25.767460179325521
		 105 29.146653835505841 106 27.443613077878904 107 21.737129032905386 108 10.91720099219903
		 109 -1.8960838629037557 110 -11.46720100700305 111 -13.620797157287598 112 -13.620797157287598
		 113 -13.620797157287598 114 -13.620797157287598 115 -13.620797157287598 116 -13.620797157287598
		 117 -13.620797157287598 118 -13.620797157287598 119 -13.620797157287598 120 -13.620797157287598
		 121 -13.620797157287598 122 -13.620797157287598 123 -13.620797157287598 127 -3.8065317601264619e-15
		 128 0.18941212282536216 129 0.74648075437253714 130 1.6659575335589927 131 2.9333773256634004
		 132 4.5230370955253303 133 6.4702543788054214 134 8.967713235686368 135 11.956045068406446
		 136 15.181067022528058 137 18.449857000234442 138 22.604437162552767 139 31.52577640499333
		 140 41.440250610351221 141 48.343054128815517 142 52.614925735560938 143 -5.6257262975830447
		 144 3.7161756702031981 145 9.4462008895005791 146 10.755255136342674 147 11.956739985789667
		 148 16.31257589432893 149 22.082914448173625 150 26.170291290721071 151 24.219840199787594
		 152 13.494746391885348 153 0.33181235194206238 154 -9.2216929620732095 155 -15.596126975565596
		 156 -16.914166537873601 157 -17.453480054446612 158 -17.755244482695652 159 -17.298972087044291
		 160 -16.037201813909402 161 -14.657925981021677 162 -13.766817691230459 163 -13.620797157287598
		 164 -13.620797157287598 165 -13.620797157287598 166 -13.620797157287598 167 -13.620797157287598
		 168 -13.620797157287598 169 -13.620797157287598 170 -13.620797157287598 171 -13.620797157287598
		 172 -13.620797157287598 173 -13.620797157287598 174 -13.620797157287598 175 -13.620797157287598;
createNode animCurveTA -n "J_twist_L_rotateZ";
	rename -uid "F9F9ADD4-47DD-A739-2E20-A7B2A80771D9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.1229386832293381e-15 2 0.44574483288389144
		 3 1.9568215923689163 4 4.1138025497279722 5 6.6113128992801382 6 9.1842237568114786
		 7 11.705355993540188 8 14.388890281677281 9 17.424643590946985 10 19.419138807123971
		 11 18.722837016696015 12 17.892837676009265 13 20.659908916882006 14 25.12033641459988
		 15 28.062740325927734 16 28.184977548655208 17 26.758667337553828 18 25.29088039398194
		 19 23.505761633308534 20 20.427184290246085 21 15.958104912515854 22 11.122935078997699
		 23 7.5395681215386716 24 6.7813372611999512 25 6.7813372611999512 26 6.7813372611999512
		 27 6.7813372611999512 28 6.7813372611999512 29 6.7813372611999512 30 6.7813372611999512
		 31 6.7813372611999512 32 6.7813372611999512 33 6.7813372611999512 34 6.7813372611999512
		 38 -4.2470150660167689e-14 39 -3.4165044196927155 40 -6.8057508655072736 41 -9.7882075691224006
		 42 -12.030456085522932 43 -14.341323611258627 44 -17.130001392937164 45 -22.387431905525816
		 46 -26.573712942664407 47 -28.493151855468753 48 -27.124281406563078 49 9.5923936730961632
		 50 19.173766653901183 51 23.549397812096537 52 24.998364601557032 53 23.345241355896071
		 54 22.390849905876916 55 25.292696613652154 56 27.879404067993168 57 28.642611645813698
		 58 28.467519521745697 59 27.588272187320534 60 26.572241807794953 61 24.441055776887911
		 62 20.317594483689899 63 15.152049309838665 64 10.430149668096117 65 7.4027339410964519
		 66 6.7813372611999512 67 6.7813372611999512 68 6.7813372611999512 69 6.7813372611999512
		 70 6.7813372611999512 71 6.7813372611999512 72 6.7813372611999512 73 6.7813372611999512
		 74 6.7813372611999512 75 6.7813372611999512 76 6.7813372611999512 80 -4.8036119353056517e-14
		 81 0.17358143552294267 82 0.31359936520191128 83 0.70628491690411188 84 2.498666833571086
		 85 5.4347637187358977 86 8.1014774028349574 87 10.149085480728893 88 13.74291597608752
		 89 20.361909055855655 90 26.788278600766372 91 29.602587509155271 92 27.865279163303828
		 93 24.135483510971124 94 20.273210524809514 95 18.428642962326823 96 19.023304902315157
		 97 19.92328307827314 98 20.537667634167651 99 21.267471771960341 100 24.074866436135895
		 101 27.791500176361573 102 28.994722366333011 103 24.445946884097072 104 16.21429266457752
		 105 11.294289302844193 106 13.025889064303506 107 15.369130567019495 108 16.886009344247736
		 109 18.076238816274284 110 19.165196516452212 111 19.450311660766602 112 19.450311660766602
		 113 19.450311660766602 114 19.450311660766602 115 19.450311660766602 116 19.450311660766602
		 117 19.450311660766602 118 19.450311660766602 119 19.450311660766602 120 19.450311660766602
		 121 19.450311660766602 122 19.450311660766602 123 19.450311660766602 127 -1.5037865497649107e-14
		 128 -0.097398159803828599 129 -0.38164066762309712 130 -0.8195528326287338 131 -1.3698357977905919
		 132 -2.0239855890837046 133 -2.8623435365312662 134 -4.0975654075518442 135 -5.9090888891415485
		 136 -8.310984188829222 137 -11.086937811198501 138 -13.314811005280143 139 -12.18002723455449
		 140 -6.3594983444216755 141 1.123933721392725 142 2.629198476889286 143 47.728865155901346
		 144 39.172553757211951 145 28.183633386845742 146 19.075209225596051 147 14.847181882236237
		 148 13.671949545621883 149 12.527235152002515 150 11.664816512784178 151 14.108354536782629
		 152 21.574122061484481 153 27.879404067993168 154 30.089328438080894 155 29.280686346719033
		 156 28.275286622176367 157 27.291810704344826 158 25.638640108102805 159 23.746070917974521
		 160 21.965949855904917 161 20.515485210224092 162 19.604059663185463 163 19.450311660766602
		 164 19.450311660766602 165 19.450311660766602 166 19.450311660766602 167 19.450311660766602
		 168 19.450311660766602 169 19.450311660766602 170 19.450311660766602 171 19.450311660766602
		 172 19.450311660766602 173 19.450311660766602 174 19.450311660766602 175 19.450311660766602;
createNode animCurveTA -n "J_twist_R_rotateX";
	rename -uid "1306CEA9-46B0-D18A-9874-F1B256109F90";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.1885218015924431e-13 2 -0.21208391810720784
		 3 -1.3639901991545516 4 -4.0514541479215085 5 -7.2192168025094379 6 -9.2894788177524497
		 7 -11.964580455113561 8 -16.408073936462461 9 -20.442740680234767 10 -22.446429012400714
		 11 -23.684233841644669 12 -26.556304541096214 13 -31.878986323084021 14 -37.896612614456465
		 15 -40.940929412841797 16 -39.77243111559325 17 -37.969950225596506 18 -37.098531311035153
		 19 -37.451411147818284 20 -38.21630979807685 21 -39.199940259244158 22 -40.138069823012039
		 23 -40.801231025838526 24 -40.940929412841797 25 -40.940929412841797 26 -40.940929412841797
		 27 -40.940929412841797 28 -40.940929412841797 29 -40.940929412841797 30 -40.940929412841797
		 31 -40.940929412841797 32 -40.940929412841797 33 -40.940929412841797 34 -40.940929412841797
		 38 -1.1885218015924431e-13 39 6.0228118248346636 40 9.6627722130600162 41 12.348593101501578
		 42 15.819463919162674 43 21.597084702324636 44 29.484043438350621 45 38.153295090759592
		 46 46.587137940770354 47 55.754274444580339 48 67.510156684360126 49 -49.266711799337052
		 50 -60.895128004573472 51 -55.082131418602678 52 -51.958573134792303 53 -48.572909927368258
		 54 -45.428914477536402 55 -38.742064996720046 56 -30.324390411376953 57 -31.593404764653812
		 58 -33.276316462893057 59 -33.661217938150671 60 -33.892140691118151 61 -34.581227957822861
		 62 -35.564703204563756 63 -37.247923102831408 64 -39.242788586348979 65 -40.649204537965801
		 66 -40.940929412841797 67 -40.940929412841797 68 -40.940929412841797 69 -40.940929412841797
		 70 -40.940929412841797 71 -40.940929412841797 72 -40.940929412841797 73 -40.940929412841797
		 74 -40.940929412841797 75 -40.940929412841797 76 -40.940929412841797 80 -1.307792578657957e-13
		 81 3.9441348308307509 82 4.0661202289824034 83 2.5342743299075012 84 1.4674076233262725
		 85 -0.20625969019671267 86 -3.5887170218964104 87 -8.3810374857940815 88 -13.511519826102708
		 89 -18.06729492849955 90 -20.680366347372075 91 -21.423628234863276 92 -20.58466829045695
		 93 -20.750313662370029 94 -22.676203064961559 95 -24.353472947782386 96 -25.426136813820662
		 97 -27.398040225959971 98 -28.976484792642879 99 -29.935851663394835 100 -32.922075352311786
		 101 -37.959280928202901 102 -40.940929412841797 103 -37.880142144261718 104 -32.292567488683424
		 105 -29.831814105924302 106 -30.685393226913064 107 -32.762237047120834 108 -35.735212530937325
		 109 -38.591298051976871 110 -40.51333500022632 111 -40.940929412841797 112 -40.940929412841797
		 113 -40.940929412841797 114 -40.940929412841797 115 -40.940929412841797 116 -40.940929412841797
		 117 -40.940929412841797 118 -40.940929412841797 119 -40.940929412841797 120 -40.940929412841797
		 121 -40.940929412841797 122 -40.940929412841797 123 -40.940929412841797 127 3.9756935570555655e-15
		 128 3.8417328902533971 129 5.5831643375979016 130 6.1683994084201199 131 6.6770276566017603
		 132 8.3006534070658091 133 12.044514078406806 134 17.516300656766184 135 23.466232203734389
		 136 29.457408013957053 137 35.961631126161151 138 44.142069245259229 139 54.628750399180255
		 140 65.488235107421488 141 73.919849977172134 142 77.761593258915894 143 -72.896570401191937
		 144 -58.14743088283042 145 -43.89240208067563 146 -35.461227129848531 147 -33.952085791698174
		 148 -36.581555452881979 149 -38.798047800171126 150 -38.293286105773937 151 -37.42802639883238
		 152 -39.987272547812658 153 -44.594661712646484 154 -42.213612322648331 155 -38.689277837156403
		 156 -38.309585960745004 157 -39.29974223354882 158 -40.00450000819383 159 -40.488313409949647
		 160 -40.768003432620972 161 -40.898385208772154 162 -40.938511197440477 163 -40.940929412841797
		 164 -40.940929412841797 165 -40.940929412841797 166 -40.940929412841797 167 -40.940929412841797
		 168 -40.940929412841797 169 -40.940929412841797 170 -40.940929412841797 171 -40.940929412841797
		 172 -40.940929412841797 173 -40.940929412841797 174 -40.940929412841797 175 -40.940929412841797;
createNode animCurveTA -n "J_twist_R_rotateY";
	rename -uid "B998D4B0-4F4C-7762-B728-48BAC528D98C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.9878467785277827e-15 2 0.12959729874945297
		 3 1.0719590282297056 4 2.2652248469819383 5 2.2356944775454228 6 0.8046249829924329
		 7 -0.40584586996549904 8 -0.24706873035429927 9 -0.24780799699226069 10 -2.4382570677108979
		 11 -4.9966869810152756 12 -4.6850948539670147 13 1.1454134252495318 14 9.2993392143395113
		 15 13.620797157287598 16 13.563885422120292 17 13.219085492951526 18 13.023287784576416
		 19 13.072251713791673 20 13.182360236044238 21 13.332118536095228 22 13.4839323743379
		 23 13.596453460706336 24 13.620797157287598 25 13.620797157287598 26 13.620797157287598
		 27 13.620797157287598 28 13.620797157287598 29 13.620797157287598 30 13.620797157287598
		 31 13.620797157287598 32 13.620797157287598 33 13.620797157287598 34 13.620797157287598
		 38 -3.1805547185895103e-15 39 -1.2821348895305846 40 -3.207219491103463 41 -5.8443650436402628
		 42 -9.3153532716432554 43 -14.293710240896804 44 -21.71598906027252 45 -30.401598208368938
		 46 -37.965324931933132 47 -44.38388610839862 48 -53.718406313312627 49 7.3887427969018287
		 50 16.633606113649343 51 9.3341078635567456 52 5.2067063545223151 53 6.564731864929124
		 54 6.027594608655491 55 -3.7122926400844083 56 -12.529304504394531 57 -9.5892317890558978
		 58 -3.1294539146957963 59 3.343122631038411 60 6.0698807518623994 61 6.6624839876476907
		 62 8.0460081970717017 63 10.061741623430891 64 12.09861804392272 65 13.370229170291999
		 66 13.620797157287598 67 13.620797157287598 68 13.620797157287598 69 13.620797157287598
		 70 13.620797157287598 71 13.620797157287598 72 13.620797157287598 73 13.620797157287598
		 74 13.620797157287598 75 13.620797157287598 76 13.620797157287598 80 5.4447807471330801e-30
		 81 -0.49266927884594158 82 -0.32097098884838032 83 -0.1474455988297832 84 0.11803985088504995
		 85 1.1776635097099433 86 2.6172733924196301 87 3.1797592594185784 88 1.6852185037630301
		 89 -1.2908880825972291 90 -3.0963460904230744 91 -2.9998732268810113 92 0.14170874855009041
		 93 5.9625154064594854 94 11.991067938634071 95 15.246411728195978 96 15.892010938500881
		 97 16.372368766296482 98 16.562286457940832 99 16.200757184735782 100 15.312548656354181
		 101 14.131308367252373 102 13.620797157287598 103 15.629680344605863 104 17.13403176868529
		 105 16.519748948630024 106 16.936507717915951 107 17.24184180066537 108 16.527980811269103
		 109 15.104129193260533 110 13.902147301164591 111 13.620797157287598 112 13.620797157287598
		 113 13.620797157287598 114 13.620797157287598 115 13.620797157287598 116 13.620797157287598
		 117 13.620797157287598 118 13.620797157287598 119 13.620797157287598 120 13.620797157287598
		 121 13.620797157287598 122 13.620797157287598 123 13.620797157287598 127 1.9878467785277827e-15
		 128 -0.15398250132397143 129 0.14542083894333299 130 0.44724086751477016 131 0.45080462466715115
		 132 -0.019445906346368485 133 -1.4550334101881921 134 -4.8348493629117328 135 -9.0903410406023024
		 136 -12.515625200237636 137 -14.685758490757214 138 -16.693064342737273 139 -19.945171526499948
		 140 -24.927397842407011 141 -31.39622931948729 142 -38.316976040090346 143 0.34022568495724281
		 144 4.5552322479007676 145 5.7672647864599886 146 4.4501530025667888 147 3.7945109165509696
		 148 5.5467191843450845 149 9.9016697080639648 150 14.895137771820446 151 14.758507983403998
		 152 6.7683629872695779 153 2.9326980113983154 154 5.7920565994102509 155 11.039002086118835
		 156 13.268523394989725 157 13.559542404918435 158 13.711957077615928 159 13.764954146834052
		 160 13.740365984500668 161 13.681295101539217 162 13.630619001034978 163 13.620797157287598
		 164 13.620797157287598 165 13.620797157287598 166 13.620797157287598 167 13.620797157287598
		 168 13.620797157287598 169 13.620797157287598 170 13.620797157287598 171 13.620797157287598
		 172 13.620797157287598 173 13.620797157287598 174 13.620797157287598 175 13.620797157287598;
createNode animCurveTA -n "J_twist_R_rotateZ";
	rename -uid "B41C6FA9-43FD-BFAC-0A56-1F812D998DD5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7.9513867964737758e-16 2 -0.28470670348446531
		 3 -0.65365509452336312 4 -0.49126476885586318 5 -0.53273835468343578 6 -2.4274460807496188
		 7 -5.4356336822368716 8 -8.2311842384338707 9 -10.871880075383748 10 -13.357613668573872
		 11 -14.90684894710577 12 -15.381034753721536 13 -16.888633873496694 14 -18.823131081191857
		 15 -19.450311660766602 16 -18.198373403013978 17 -17.526480436013667 18 -17.356554706573487
		 19 -17.545023231482023 20 -17.956147340053604 21 -18.490130257930069 22 -19.00516137654683
		 23 -19.372521796194064 24 -19.450311660766602 25 -19.450311660766602 26 -19.450311660766602
		 27 -19.450311660766602 28 -19.450311660766602 29 -19.450311660766602 30 -19.450311660766602
		 31 -19.450311660766602 32 -19.450311660766602 33 -19.450311660766602 34 -19.450311660766602
		 38 -5.565970810471203e-15 39 0.40283611899920868 40 0.93674427803539684 41 1.3979288005828976
		 42 1.6067137140830356 43 1.5170154317378715 44 1.4839314309879661 45 2.1454251348209938
		 46 3.3760957765127282 47 2.6514952850341071 48 -1.679708695236686 49 -47.008470392234727
		 50 -52.681231863612062 51 -46.303429525754396 52 -35.026161926620418 53 -26.475190391540661
		 54 -24.157478436041874 55 -26.028249392489833 56 -28.062740325927734 57 -27.395489924424407
		 58 -25.480969234226517 59 -23.119898878238594 60 -21.704839099233677 61 -21.257265674707831
		 62 -21.068031454164146 63 -20.75586586376841 64 -20.16156511217962 65 -19.5854248617255
		 66 -19.450311660766602 67 -19.450311660766602 68 -19.450311660766602 69 -19.450311660766602
		 70 -19.450311660766602 71 -19.450311660766602 72 -19.450311660766602 73 -19.450311660766602
		 74 -19.450311660766602 75 -19.450311660766602 76 -19.450311660766602 80 4.7708321837633839e-15
		 81 2.647204766199371 82 4.0703063868262914 83 4.8007391166585727 84 4.8930817341366533
		 85 4.464600018701975 86 4.0515104536387661 87 3.374836840854647 88 -0.30785325586651574
		 89 -9.2210101130274094 90 -18.506232665611115 91 -23.036542129516608 92 -24.3366823063878
		 93 -25.17854233291035 94 -25.17755250538368 95 -25.208783826054354 96 -26.070716854934005
		 97 -27.398190790698649 98 -28.572726090199311 99 -28.767375727024223 100 -26.25962154021893
		 101 -22.010829728898667 102 -19.450311660766602 103 -21.232585300834725 104 -25.033259299876665
		 105 -27.206494339169282 106 -26.42200840813771 107 -24.745593869858045 108 -22.751463341424252
		 109 -20.997483689846611 110 -19.750477566423847 111 -19.450311660766602 112 -19.450311660766602
		 113 -19.450311660766602 114 -19.450311660766602 115 -19.450311660766602 116 -19.450311660766602
		 117 -19.450311660766602 118 -19.450311660766602 119 -19.450311660766602 120 -19.450311660766602
		 121 -19.450311660766602 122 -19.450311660766602 123 -19.450311660766602 127 7.9513867964737758e-16
		 128 3.631016066952848 129 6.750319302289097 130 9.2745997262568238 131 11.189001938206756
		 132 12.51586549097102 133 13.450559376847206 134 14.514924163558831 135 16.126547038000524
		 136 18.459164721216546 137 21.048969322783734 138 22.229331543195805 139 21.223976397514448
		 140 18.509505661010866 141 14.856779459524731 142 11.681056038696154 143 -46.588581477301354
		 144 -52.897909637285693 145 -54.919452738950056 146 -54.166306892920488 147 -52.452323613549495
		 148 -48.083746930677144 149 -41.652262844552851 150 -36.645568876227614 151 -31.43861184681311
		 152 -20.296784822998088 153 -6.7813372611999512 154 -11.124212842658313 155 -16.391941289669848
		 156 -17.994568974301931 157 -18.473310358410778 158 -18.83933628121607 159 -19.113362852407963
		 160 -19.295203700162933 161 -19.399565213724056 162 -19.444857346132498 163 -19.450311660766602
		 164 -19.450311660766602 165 -19.450311660766602 166 -19.450311660766602 167 -19.450311660766602
		 168 -19.450311660766602 169 -19.450311660766602 170 -19.450311660766602 171 -19.450311660766602
		 172 -19.450311660766602 173 -19.450311660766602 174 -19.450311660766602 175 -19.450311660766602;
createNode animCurveTA -n "J_wrist_L_rotateX";
	rename -uid "6966CE40-4FA7-F4AE-0D70-F3822238119F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 900 2 900.34767644059582 3 898.38321512712753
		 4 895.22772352771369 5 892.23959094064412 6 888.8452285385132 7 884.28324931553414
		 8 878.72372460937493 9 871.48667455810755 10 864.71847954172688 11 862.49407158416955
		 12 863.18101843479712 13 858.49806249237076 14 849.23273428313587 15 845.184814453125
		 16 843.64879599326014 17 839.27918257857345 18 837.52231494140619 19 837.09185135603923
		 20 834.06402078078384 21 827.44051516061904 22 819.04684942481651 23 812.28498201954119
		 24 810.792724609375 25 810.792724609375 26 810.792724609375 27 810.792724609375 28 810.792724609375
		 29 810.792724609375 30 810.792724609375 31 810.792724609375 32 810.792724609375 33 810.792724609375
		 34 810.792724609375 38 900 39 908.2825621667979 40 914.41318709361815 41 918.5833178710941
		 42 927.16835486857065 43 942.22064836050515 44 958.01277002825123 45 979.46599833917924
		 46 1001.4971449987718 47 1027.7251464843757 48 1060.7127480029681 49 1092.8113564534103
		 50 1116.6629208097918 51 1142.55607394565 52 1166.6695011002928 53 1181.2633642578123
		 54 1188.6160756611725 55 1193.1036913209255 56 1192.1636962890625 57 1192.0098401315909
		 58 1193.3849594240771 59 1195.6802147612279 60 1197.2189822824698 61 1196.2808486639528
		 62 1192.6998383724701 63 1185.4140118901776 64 1177.1218664161524 65 1171.836398829246
		 66 1170.792724609375 67 1170.792724609375 68 1170.792724609375 69 1170.792724609375
		 70 1170.792724609375 71 1170.792724609375 72 1170.792724609375 73 1170.792724609375
		 74 1170.792724609375 75 1170.792724609375 76 1170.792724609375 80 900 81 909.70592299428915
		 82 912.51390606525968 83 910.8002358557253 84 909.55972538186438 85 910.54091207813076
		 86 909.34878674539573 87 904.50477555255509 88 898.09981021494457 89 891.03841432010893
		 90 884.84601213963845 91 879.40350952148435 92 871.50091940336154 93 861.00500528172097
		 94 849.65266044606278 95 840.33069790641628 96 834.97081776469747 97 832.08289664132246
		 98 829.80191612378587 99 827.74017067464194 100 827.59563352000953 101 830.74680684407542
		 102 835.97052001953125 103 845.79736048982568 104 850.0585622367081 105 847.19302787625077
		 106 846.38592345046993 107 840.91210210073564 108 831.62085375499078 109 822.81354596922995
		 110 816.74688915174818 111 815.38677978515625 112 815.38677978515625 113 815.38677978515625
		 114 815.38677978515625 115 815.38677978515625 116 815.38677978515625 117 815.38677978515625
		 118 815.38677978515625 119 815.38677978515625 120 815.38677978515625 121 815.38677978515625
		 122 815.38677978515625 123 815.38677978515625 127 1260 128 1270.0767548666201 129 1276.0418295118368
		 130 1279.4429097576531 131 1282.1900255183004 132 1286.4639126170673 133 1294.1563386743251
		 134 1304.9600580888603 135 1317.556661528296 136 1331.1184974365237 137 1344.8354400058679
		 138 1360.5496223340722 139 1391.8999631609217 140 1428.5809160156236 141 1307.6206937078882
		 142 1286.1192920892406 143 1122.7840450308663 144 1136.5103486353037 145 1143.3227441006613
		 146 1144.2452512172777 147 1146.3762124533107 148 1155.2569177024995 149 1164.2837287896602
		 150 1170.5475946437293 151 1178.6453326325714 152 1190.2902146160097 153 1192.1636962890625
		 154 1192.3460259815658 155 1192.3652920768893 156 1192.3711137697908 157 1190.4080855440413
		 158 1187.122479326832 159 1183.3595569766298 160 1179.8432761896872 161 1177.1698667160344
		 162 1175.6325173292093 163 1175.38671875 164 1175.38671875 165 1175.38671875 166 1175.38671875
		 167 1175.38671875 168 1175.38671875 169 1175.38671875 170 1175.38671875 171 1175.38671875
		 172 1175.38671875 173 1175.38671875 174 1175.38671875 175 1175.38671875;
createNode animCurveTA -n "J_wrist_L_rotateY";
	rename -uid "9253E961-4C09-472F-3CC4-CA8D10298079";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 180 2 179.49092001031372 3 180.51758098944836
		 4 182.49742743270255 5 184.79148903450348 6 187.81755636283336 7 191.66706783006646
		 8 195.74749438476567 9 193.66317797896977 10 176.25811701727315 11 157.00640004994906
		 12 147.38867518105815 13 143.56406223351618 14 142.47214566234666 15 143.41485595703125
		 16 150.57149797780164 17 161.44773650219986 18 167.51255453491211 19 168.83457261311278
		 20 170.68939996537708 21 173.30346986323633 22 176.58929183556427 23 179.54379245861858
		 24 180.25425720214844 25 180.25425720214844 26 180.25425720214844 27 180.25425720214844
		 28 180.25425720214844 29 180.25425720214844 30 180.25425720214844 31 180.25425720214844
		 32 180.25425720214844 33 180.25425720214844 34 180.25425720214844 38 180 39 180.18492887969245
		 40 181.25442656614339 41 186.02090301513695 42 189.12605957794196 43 185.83135769564444
		 44 181.64382595622763 45 164.55535101359905 46 152.29610189588351 47 145.19267333984362
		 48 142.21476922716408 49 142.09915850612097 50 140.75951128078623 51 133.89478080889617
		 52 127.81297993713197 53 123.56282867431648 54 125.34057708792153 55 142.00321060616454
		 56 163.61997985839844 57 176.13725657259329 58 187.26472002950652 59 194.80701167963002
		 60 197.73780936630399 61 198.52437056701038 62 196.05674284053961 63 188.27333694829727
		 64 182.08715905043525 65 180.36695093505236 66 180.25425720214844 67 180.25425720214844
		 68 180.25425720214844 69 180.25425720214844 70 180.25425720214844 71 180.25425720214844
		 72 180.25425720214844 73 180.25425720214844 74 180.25425720214844 75 180.25425720214844
		 76 180.25425720214844 80 180 81 178.07940638083508 82 176.5260896945681 83 175.82745031622798
		 84 175.14426881808325 85 176.42260877713062 86 180.96973958962647 87 185.18024939867914
		 88 184.49820285459776 89 179.35966088830222 90 173.66551396219438 91 170.91118240356445
		 92 169.43135830954472 93 167.97189244851614 94 167.87950003077063 95 169.38583484250671
		 96 171.6792462636987 97 173.58910312425522 98 174.66344641637477 99 174.54248363411833
		 100 171.86525345322241 101 166.89714560281695 102 159.8712158203125 103 140.88059701094389
		 104 124.27079654222628 105 119.90447883138854 106 122.40169406441288 107 131.94722365020576
		 108 150.57959018922014 109 171.99155239146776 110 187.21151726049334 111 190.52101135253906
		 112 190.52101135253906 113 190.52101135253906 114 190.52101135253906 115 190.52101135253906
		 116 190.52101135253906 117 190.52101135253906 118 190.52101135253906 119 190.52101135253906
		 120 190.52101135253906 121 190.52101135253906 122 190.52101135253906 123 190.52101135253906
		 127 180 128 179.61332746684792 129 178.46096581235884 130 176.55328361770739 131 173.92380319301461
		 132 170.6100928513012 133 166.50663650249933 134 161.19027148063827 135 154.74786832375403
		 136 147.6917853001184 137 140.55061190819197 138 133.03344472194826 139 124.9447428839549
		 140 127.87862561035121 141 58.283441252755672 142 35.425111295272252 143 142.47065422167103
		 144 139.6961816117942 145 141.67202155135263 146 147.48270492666609 147 149.11192167820562
		 148 142.90237354983128 149 133.83957061718928 150 127.08734497247433 151 128.7457563886064
		 152 143.24649987635954 153 163.61997985839844 154 179.77957743107555 155 191.97021042832887
		 156 195.00272373760643 157 196.01849896739779 158 196.66803081130985 159 196.03703216873873
		 160 194.07127790438062 161 191.99327378360596 162 190.72139390190279 163 190.52101135253906
		 164 190.52101135253906 165 190.52101135253906 166 190.52101135253906 167 190.52101135253906
		 168 190.52101135253906 169 190.52101135253906 170 190.52101135253906 171 190.52101135253906
		 172 190.52101135253906 173 190.52101135253906 174 190.52101135253906 175 190.52101135253906;
createNode animCurveTA -n "J_wrist_L_rotateZ";
	rename -uid "D5BE64CC-44DC-478E-6B05-C6810BDD8411";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 180 2 180.89260834030878 3 183.92047190117344
		 4 188.28707193076215 5 193.4035899137769 6 198.80369695663458 7 204.36164495844437
		 8 210.60836572265634 9 216.84467741510173 10 218.27523359601679 11 214.19625002672879
		 12 211.49631966228858 13 216.03097587503689 14 223.48997903761565 15 228.99485778808594
		 16 230.18658369249229 17 228.89815806314894 18 227.21022613525392 19 223.9520754482113
		 20 218.14785415796032 21 209.74116661756875 22 200.9993559971571 23 194.8954323359898
		 24 193.66743469238281 25 193.66743469238281 26 193.66743469238281 27 193.66743469238281
		 28 193.66743469238281 29 193.66743469238281 30 193.66743469238281 31 193.66743469238281
		 32 193.66743469238281 33 193.66743469238281 34 193.66743469238281 38 180 39 173.15972317766986
		 40 166.30106744325084 41 159.87467437744118 42 154.78487563832607 43 150.21359779269685
		 44 145.33976788119855 45 140.6646996489026 46 139.61373492623031 47 144.50559570312527
		 48 158.23467826489093 49 175.45995051582568 50 188.93278656914154 51 200.80778703755786
		 52 207.95215900659886 53 207.14319488525402 54 207.85467844396072 55 220.55039580909488
		 56 231.0079345703125 57 236.09150677226827 58 239.44572099296411 59 240.39491197566596
		 60 239.3760797556275 61 235.41129731734895 62 226.27856201760881 63 213.25624671303461
		 64 201.654721311744 65 194.95460198236978 66 193.66743469238281 67 193.66743469238281
		 68 193.66743469238281 69 193.66743469238281 70 193.66743469238281 71 193.66743469238281
		 72 193.66743469238281 73 193.66743469238281 74 193.66743469238281 75 193.66743469238281
		 76 193.66743469238281 80 180 81 180.42971232530374 82 180.81712916510443 83 181.60945489448761
		 84 185.20582212622 85 191.03807665852156 86 196.1708051558256 87 200.2163904306839
		 88 207.52918362509124 89 220.67516915790372 90 233.20922939192812 91 238.51564788818357
		 92 234.5539636529935 93 226.35932347520205 94 217.97302133119655 95 214.11146405134397
		 96 215.65171138594755 97 217.89287841433571 98 219.37773394696242 99 220.74002433724954
		 100 225.5097308644792 101 231.64177441824043 102 232.67326354980472 103 221.15035173026928
		 104 200.77138794132196 105 187.09778924747391 106 191.77173526273464 107 198.46135293899596
		 108 205.2302707304014 109 213.46218940589554 110 221.29673646228829 111 223.37873840332031
		 112 223.37873840332031 113 223.37873840332031 114 223.37873840332031 115 223.37873840332031
		 116 223.37873840332031 117 223.37873840332031 118 223.37873840332031 119 223.37873840332031
		 120 223.37873840332031 121 223.37873840332031 122 223.37873840332031 123 223.37873840332031
		 127 180 128 179.82229284948232 129 179.34502477819743 130 178.65511505733542 131 177.8535584055453
		 132 177.05199220261602 133 176.33200312760408 134 175.60705621337891 135 174.78904466080178
		 136 174.01817689568654 137 173.81158527510516 138 177.84871347563649 139 201.12381072725384
		 140 233.61666308593638 141 107.78005927259457 142 75.450260075984133 143 250.3441666592191
		 144 235.36244021670055 145 215.60597051034051 146 200.27647107291682 147 192.86043844303455
		 148 188.59003578952874 149 182.83141737873709 150 178.55063672180566 151 186.76059694659415
		 152 212.37248049694489 153 231.0079345703125 154 240.19265080058821 155 242.94674384899531
		 156 242.15036775751179 157 240.74745960162943 158 237.94575245121541 159 234.10532884127426
		 160 229.83248346893134 161 226.10559557632527 162 223.76762256827323 163 223.37873840332031
		 164 223.37873840332031 165 223.37873840332031 166 223.37873840332031 167 223.37873840332031
		 168 223.37873840332031 169 223.37873840332031 170 223.37873840332031 171 223.37873840332031
		 172 223.37873840332031 173 223.37873840332031 174 223.37873840332031 175 223.37873840332031;
createNode animCurveTA -n "J_wrist_R_rotateX";
	rename -uid "FE05F66E-4843-14F5-7CD5-CFBCEDC68445";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 720 2 719.5748489832456 3 717.25858144596657
		 4 711.86836987042568 5 705.52733913909503 6 701.40061084202353 7 696.1600889149878
		 8 687.37659667968751 9 679.49858572691312 10 676.05217668291994 11 674.11206496491729
		 12 668.37161932341951 13 657.07058990369558 14 643.17002930746276 15 635.38677978515625
		 16 637.52970921364613 17 641.11724646992582 18 642.88438891601561 19 642.19217264665872
		 20 640.69428660074868 21 638.77308368350691 22 636.94621938985711 23 635.6577986113881
		 24 635.38677978515625 25 635.38677978515625 26 635.38677978515625 27 635.38677978515625
		 28 635.38677978515625 29 635.38677978515625 30 635.38677978515625 31 635.38677978515625
		 32 635.38677978515625 33 635.38677978515625 34 635.38677978515625 38 720 39 732.0412513211827
		 40 739.32144716597577 41 744.76491577148477 42 752.08116043090808 43 765.16791958965894
		 44 786.15347898096718 45 816.37290869140588 46 853.38976215469052 47 807.21834960937042
		 48 738.01118038473419 49 765.72812318233684 50 787.73248775373213 51 776.16114942760055
		 52 621.02167907403418 53 624.84895874023425 54 630.46826514689144 55 646.12619219254327
		 56 665.184814453125 57 661.85216955244653 58 656.7605258240992 59 653.95004640228888
		 60 652.43872612855876 61 650.84522548504265 62 648.41123938361955 63 644.30538055365435
		 64 639.48220626325008 65 636.09039427698872 66 635.38677978515625 67 635.38677978515625
		 68 635.38677978515625 69 635.38677978515625 70 635.38677978515625 71 635.38677978515625
		 72 635.38677978515625 73 635.38677978515625 74 635.38677978515625 75 635.38677978515625
		 76 635.38677978515625 80 720 81 727.862036100193 82 728.10005767331813 83 725.0475202038823
		 84 722.93887428169512 85 719.67644171889935 86 713.00211015143338 87 703.39743315716191
		 88 693.01165685552496 89 684.36380060398346 90 680.40960972203379 91 679.63031005859386
		 92 680.4359389027187 93 677.87353249322814 94 671.16937801174242 95 666.01585932081582
		 96 663.57971919157069 97 659.62676950182231 98 656.65769569962686 99 655.17504877539398
		 100 650.07023574725326 101 641.01064208257787 102 635.38677978515625 103 640.14143314999922
		 104 649.89015464476483 105 655.03233866477501 106 653.10751605388089 107 648.93295993016045
		 108 643.74430764165868 109 639.13755412821854 110 636.07655108850167 111 635.38677978515625
		 112 635.38677978515625 113 635.38677978515625 114 635.38677978515625 115 635.38677978515625
		 116 635.38677978515625 117 635.38677978515625 118 635.38677978515625 119 635.38677978515625
		 120 635.38677978515625 121 635.38677978515625 122 635.38677978515625 123 635.38677978515625
		 127 720 128 727.66601307771691 129 731.14483750448414 130 732.32795938686456 131 733.31297970783453
		 132 736.40012455064448 133 743.46671757471017 134 753.64048376880021 135 764.89210259558274
		 136 776.69684019034275 137 790.19792650690022 138 809.25623500024767 139 837.24907706124282
		 140 869.8649150390612 141 898.18547855984423 142 916.4264823127786 143 921.56914179992918
		 144 796.43215321225489 145 823.97355050835597 146 839.06163852987504 147 841.34457226879078
		 148 834.10938538485175 149 902.88149803426165 150 1002.25853729902 151 1002.5572376078911
		 152 1000.2519358510128 153 990.792724609375 154 995.18900913430559 155 1000.6835779406488
		 156 1000.4724647062911 157 998.45796438017351 158 997.06156199492875 159 996.13609141719587
		 160 995.63497371336223 161 995.4296585425551 162 995.38547501523806 163 995.38677978515625
		 164 995.38677978515625 165 995.38677978515625 166 995.38677978515625 167 995.38677978515625
		 168 995.38677978515625 169 995.38677978515625 170 995.38677978515625 171 995.38677978515625
		 172 995.38677978515625 173 995.38677978515625 174 995.38677978515625 175 995.38677978515625;
createNode animCurveTA -n "J_wrist_R_rotateY";
	rename -uid "1FDAE450-469F-6681-C3AC-8CAC13AC4C70";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 5.2479152750847802e-14 2 0.25775964680334912
		 3 2.1277048661091102 4 4.4937340808703707 5 4.3818610256336754 6 1.2002119218903533
		 7 -1.9366201481846907 8 -2.8313493232727041 9 -4.2712300332307143 10 -9.7132393169984645
		 11 -15.417974295360731 12 -15.631855844602592 13 -6.8242288621666631 14 4.7817271139134698
		 15 10.521018028259277 16 11.710011561396163 17 12.248795759862789 18 12.348869737625122
		 19 12.183050894374746 20 11.82208820411056 21 11.354989436437082 22 10.906651764736703
		 23 10.588255141868071 24 10.521018028259277 25 10.521018028259277 26 10.521018028259277
		 27 10.521018028259277 28 10.521018028259277 29 10.521018028259277 30 10.521018028259277
		 31 10.521018028259277 32 10.521018028259277 33 10.521018028259277 34 10.521018028259277
		 38 -3.7371517149333358e-14 39 -2.5998852063936368 40 -6.5258743467533451 41 -11.847860546112312
		 42 -18.687555661837134 43 -27.993506138095935 44 -40.655792503954387 45 -52.772147017083071
		 46 -57.291014866658564 47 -89.223752746584267 48 -139.58142128095869 49 -153.6352745921472
		 50 -160.22900572567886 51 -141.01572891491386 52 -18.599407507128237 53 -8.8091559886934867
		 54 -6.9974797828945148 55 -22.476347221169007 56 -36.585140228271484 57 -31.342564819112422
		 58 -19.284219214616208 59 -6.601858590865386 60 -1.0851801557261884 61 -0.042759316891988232
		 62 2.1247624785819563 63 5.1496330491207889 64 8.1987763832419365 65 10.13432116948827
		 66 10.521018028259277 67 10.521018028259277 68 10.521018028259277 69 10.521018028259277
		 70 10.521018028259277 71 10.521018028259277 72 10.521018028259277 73 10.521018028259277
		 74 10.521018028259277 75 10.521018028259277 76 10.521018028259277 80 -8.5414511021789791e-14
		 81 -1.1661057587756121 82 -0.92632137670634196 83 -0.50531177765378799 84 0.1097009623468628
		 85 2.3638849245868281 86 5.4733289239070153 87 6.8082937114093065 88 3.1752266367279343
		 89 -5.4313063198420304 90 -12.33334089819939 91 -13.844295978546114 92 -8.0753874625153994
		 93 2.3192423466314791 94 12.356668421018725 95 17.28492506380832 96 17.448915701674746
		 97 16.573300744096432 98 15.432474493466227 99 14.22589911829372 100 12.673200010981747
		 101 10.92866498816583 102 10.521018028259277 103 13.944118044999058 104 16.684507476824468
		 105 15.657606017273308 106 16.346049648966122 107 16.774240182921996 108 15.391344237107402
		 109 12.899764175515559 110 10.951477106838775 111 10.521018028259277 112 10.521018028259277
		 113 10.521018028259277 114 10.521018028259277 115 10.521018028259277 116 10.521018028259277
		 117 10.521018028259277 118 10.521018028259277 119 10.521018028259277 120 10.521018028259277
		 121 10.521018028259277 122 10.521018028259277 123 10.521018028259277 127 5.1684012430074095e-14
		 128 -0.55154634630622579 129 -0.36652387342133746 130 -0.10689423325255779 131 -0.40539714118007958
		 132 -1.836620168378396 133 -5.6275655696771043 134 -13.661964699154604 135 -23.623149129189159
		 136 -32.226519277981581 137 -38.655567179772746 138 -43.800118173962673 139 -47.793686376299036
		 140 -48.880989135742205 141 -46.86368902364719 142 -44.49893119262854 143 -54.582447364941729
		 144 -144.55078883234646 145 -154.43492696780237 146 -158.94007916703518 147 -159.78963272399645
		 148 -162.79365721114792 149 -95.178696876306063 150 2.789107500771725 151 6.1610096861002797
		 152 -0.99717172030220969 153 0.25425657629966736 154 2.6036802177861431 155 9.0444084011657697
		 156 11.906164694878925 157 11.705781555970516 158 11.444530881151044 159 11.160791615188931
		 160 10.888972440937739 161 10.67089260203498 162 10.541710863681068 163 10.521018028259277
		 164 10.521018028259277 165 10.521018028259277 166 10.521018028259277 167 10.521018028259277
		 168 10.521018028259277 169 10.521018028259277 170 10.521018028259277 171 10.521018028259277
		 172 10.521018028259277 173 10.521018028259277 174 10.521018028259277 175 10.521018028259277;
createNode animCurveTA -n "J_wrist_R_rotateZ";
	rename -uid "187087EB-404F-BABB-F17E-32ADA4622900";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.2263883241884812e-14 2 -0.57060952380563434
		 3 -1.3394583704349932 4 -1.1504472942554347 5 -1.3362909377748342 6 -4.947551377293312
		 7 -10.667764435383093 8 -16.059767852783267 9 -20.97666533631288 10 -24.889354567090546
		 11 -26.8620261051217 12 -27.3862457142118 13 -31.984737757342039 14 -39.442296057058812
		 15 -43.378734588623047 16 -41.245328614828551 17 -39.887987908733123 18 -39.470732215881348
		 19 -39.828425812098452 20 -40.604502402310473 21 -41.604139984278447 22 -42.559503877746806
		 23 -43.236057758331299 24 -43.378734588623047 25 -43.378734588623047 26 -43.378734588623047
		 27 -43.378734588623047 28 -43.378734588623047 29 -43.378734588623047 30 -43.378734588623047
		 31 -43.378734588623047 32 -43.378734588623047 33 -43.378734588623047 34 -43.378734588623047
		 38 -1.2722218874358041e-14 39 0.66558925326315388 40 1.3137979139827531 41 1.4862962317466537
		 42 0.47365402513745802 43 -3.0608336967966774 44 -11.226820743157365 45 -26.289038657674794
		 46 -47.162924715814675 47 13.923704528813527 48 98.053640593216869 49 88.063713420750801
		 50 86.048121805282165 51 76.036258061255666 52 -61.569251072540595 53 -49.002697830200347
		 54 -45.678771063811105 55 -45.264991782635754 56 -48.994861602783203 57 -47.958538990818781
		 58 -45.972657990293442 59 -44.308453386365123 60 -43.069605907326689 61 -42.503169160220089
		 62 -42.858516159570165 63 -43.413901301140712 64 -43.598518184082849 65 -43.438711335050819
		 66 -43.378734588623047 67 -43.378734588623047 68 -43.378734588623047 69 -43.378734588623047
		 70 -43.378734588623047 71 -43.378734588623047 72 -43.378734588623047 73 -43.378734588623047
		 74 -43.378734588623047 75 -43.378734588623047 76 -43.378734588623047 80 -4.7708320990600891e-14
		 81 5.2546663496451176 82 8.1074122030692415 83 9.5901272238720221 84 9.7858697048855348
		 85 8.9170809841480061 86 7.9336565779524264 87 6.2678521265667948 88 -0.94445502261906122
		 89 -17.575502324153771 90 -35.006836248169471 91 -43.828241920471214 92 -47.345526408466355
		 93 -50.919578353654728 94 -53.627463655658389 95 -55.592535633291504 96 -57.630188102462725
		 97 -60.373188952604949 98 -62.579902421545867 99 -62.602812419151803 100 -57.215539141107058
		 101 -48.424564956937751 102 -43.378734588623047 103 -48.242522308037991 104 -56.449053450263129
		 105 -60.01286910023007 106 -58.864470232895407 107 -55.988268597919102 108 -51.730197258532456
		 109 -47.366802612486275 110 -44.143152382571621 111 -43.378734588623047 112 -43.378734588623047
		 113 -43.378734588623047 114 -43.378734588623047 115 -43.378734588623047 116 -43.378734588623047
		 117 -43.378734588623047 118 -43.378734588623047 119 -43.378734588623047 120 -43.378734588623047
		 121 -43.378734588623047 122 -43.378734588623047 123 -43.378734588623047 127 -2.2263883241884812e-14
		 128 7.2435570454261269 129 13.482833100783257 130 18.543382126177971 131 22.353275873612279
		 132 24.892940318216361 133 26.304016356435788 134 27.083887461863394 135 27.926855761625365
		 136 29.491400001253449 137 30.78464814551003 138 26.860176004284643 139 14.108636600205759
		 140 -5.1723483352653146 141 -25.140006596011737 142 -41.67862661260375 143 -44.481047256336076
		 144 90.58873398687426 145 78.508056475224222 146 76.93815446214289 147 79.911892021179384
		 148 88.653660367148092 149 22.222975532640252 150 -74.490814771953936 151 -65.515210290520173
		 152 -40.228527692790109 153 -13.667436599731445 154 -23.266821289915729 155 -36.282788019066892
		 156 -40.7327632409391 157 -41.744365447873136 158 -42.457831911098403 159 -42.94243282424349
		 160 -43.217591106161791 161 -43.341762914827889 162 -43.377191447277454 163 -43.378734588623047
		 164 -43.378734588623047 165 -43.378734588623047 166 -43.378734588623047 167 -43.378734588623047
		 168 -43.378734588623047 169 -43.378734588623047 170 -43.378734588623047 171 -43.378734588623047
		 172 -43.378734588623047 173 -43.378734588623047 174 -43.378734588623047 175 -43.378734588623047;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "405C1E4B-432D-CC93-D2FE-9FA2A5CB4886";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "B88B816D-49DA-9274-2B0A-D383500B007B";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 175 -ast 1 -aet 175 ";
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
	setAttr -s 2 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 5 ".s";
select -ne :postProcessList1;
	setAttr -s 2 ".p";
select -ne :defaultRenderingList1;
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
connectAttr "J_root_translateX.o" "J_root.tx";
connectAttr "J_root_translateY.o" "J_root.ty";
connectAttr "J_root_translateZ.o" "J_root.tz";
connectAttr "J_root_rotateX.o" "J_root.rx";
connectAttr "J_root_rotateY.o" "J_root.ry";
connectAttr "J_root.s" "J_pelvis.is";
connectAttr "J_pelvis_translateY.o" "J_pelvis.ty";
connectAttr "J_pelvis_rotateX.o" "J_pelvis.rx";
connectAttr "J_pelvis.s" "J_spine.is";
connectAttr "J_spine_rotateX.o" "J_spine.rx";
connectAttr "J_spine.s" "J_chest.is";
connectAttr "J_chest_rotateX.o" "J_chest.rx";
connectAttr "J_chest.s" "J_neck.is";
connectAttr "J_neck.s" "J_head.is";
connectAttr "J_head_rotateX.o" "J_head.rx";
connectAttr "J_head.s" "J_eye_L.is";
connectAttr "J_head.s" "J_eye_R.is";
connectAttr "J_head.s" "J_jaw.is";
connectAttr "J_jaw_rotateX.o" "J_jaw.rx";
connectAttr "J_head.s" "J_hair_ponytail.is";
connectAttr "J_hair_ponytail_rotateX.o" "J_hair_ponytail.rx";
connectAttr "J_hair_ponytail_rotateZ.o" "J_hair_ponytail.rz";
connectAttr "J_hair_ponytail.s" "J_hair_ponytailEnd.is";
connectAttr "J_hair_ponytailEnd_rotateX.o" "J_hair_ponytailEnd.rx";
connectAttr "J_hair_ponytailEnd_rotateZ.o" "J_hair_ponytailEnd.rz";
connectAttr "J_chest.s" "J_clavicle_L.is";
connectAttr "J_clavicle_L_rotateY.o" "J_clavicle_L.ry";
connectAttr "J_clavicle_L_rotateZ.o" "J_clavicle_L.rz";
connectAttr "J_clavicle_L.s" "J_shoulder_L.is";
connectAttr "J_shoulder_L_rotateX.o" "J_shoulder_L.rx";
connectAttr "J_shoulder_L_rotateY.o" "J_shoulder_L.ry";
connectAttr "J_shoulder_L_rotateZ.o" "J_shoulder_L.rz";
connectAttr "J_shoulder_L.s" "J_elbow_L.is";
connectAttr "J_elbow_L_rotateX.o" "J_elbow_L.rx";
connectAttr "J_elbow_L_rotateY.o" "J_elbow_L.ry";
connectAttr "J_elbow_L_rotateZ.o" "J_elbow_L.rz";
connectAttr "J_elbow_L.s" "J_wrist_L.is";
connectAttr "J_wrist_L_rotateX.o" "J_wrist_L.rx";
connectAttr "J_wrist_L_rotateY.o" "J_wrist_L.ry";
connectAttr "J_wrist_L_rotateZ.o" "J_wrist_L.rz";
connectAttr "J_wrist_L.s" "J_palm_L.is";
connectAttr "J_palm_L.s" "J_grip_L.is";
connectAttr "J_grip_L.s" "J_blue_drum_L.is";
connectAttr "J_blue_drum_L_rotateZ.o" "J_blue_drum_L.rz";
connectAttr "J_palm_L.s" "J_index1_L.is";
connectAttr "J_index1_L.s" "J_index2_L.is";
connectAttr "J_index2_L.s" "J_index3_L.is";
connectAttr "J_palm_L.s" "J_middle1_L.is";
connectAttr "J_middle1_L.s" "J_middle2_L.is";
connectAttr "J_middle2_L.s" "J_middle3_L.is";
connectAttr "J_palm_L.s" "J_ringFinger1_L.is";
connectAttr "J_ringFinger1_L.s" "J_ringFinger2_L.is";
connectAttr "J_ringFinger2_L.s" "J_ringFinger3_L.is";
connectAttr "J_palm_L.s" "J_little1_L.is";
connectAttr "J_little1_L.s" "J_little2_L.is";
connectAttr "J_little2_L.s" "J_little3_L.is";
connectAttr "J_palm_L.s" "J_thumb1_L.is";
connectAttr "J_thumb1_L.s" "J_thumb2_L.is";
connectAttr "J_thumb2_L.s" "J_thumb3_L.is";
connectAttr "J_elbow_L.s" "J_twist_L.is";
connectAttr "J_twist_L_rotateX.o" "J_twist_L.rx";
connectAttr "J_twist_L_rotateY.o" "J_twist_L.ry";
connectAttr "J_twist_L_rotateZ.o" "J_twist_L.rz";
connectAttr "J_shoulder_L.s" "J_elbowCushion_L.is";
connectAttr "J_elbowCushion_L_rotateX.o" "J_elbowCushion_L.rx";
connectAttr "J_elbowCushion_L_rotateY.o" "J_elbowCushion_L.ry";
connectAttr "J_elbowCushion_L_rotateZ.o" "J_elbowCushion_L.rz";
connectAttr "J_chest.s" "J_clavicle_R.is";
connectAttr "J_clavicle_R_rotateY.o" "J_clavicle_R.ry";
connectAttr "J_clavicle_R_rotateZ.o" "J_clavicle_R.rz";
connectAttr "J_clavicle_R.s" "J_shoulder_R.is";
connectAttr "J_shoulder_R_rotateX.o" "J_shoulder_R.rx";
connectAttr "J_shoulder_R_rotateY.o" "J_shoulder_R.ry";
connectAttr "J_shoulder_R_rotateZ.o" "J_shoulder_R.rz";
connectAttr "J_shoulder_R.s" "J_elbow_R.is";
connectAttr "J_elbow_R_rotateX.o" "J_elbow_R.rx";
connectAttr "J_elbow_R_rotateY.o" "J_elbow_R.ry";
connectAttr "J_elbow_R_rotateZ.o" "J_elbow_R.rz";
connectAttr "J_elbow_R.s" "J_wrist_R.is";
connectAttr "J_wrist_R_rotateX.o" "J_wrist_R.rx";
connectAttr "J_wrist_R_rotateY.o" "J_wrist_R.ry";
connectAttr "J_wrist_R_rotateZ.o" "J_wrist_R.rz";
connectAttr "J_wrist_R.s" "J_palm_R.is";
connectAttr "J_palm_R.s" "J_grip_R.is";
connectAttr "J_grip_R.s" "J_red_drum_R.is";
connectAttr "J_red_drum_R_rotateZ.o" "J_red_drum_R.rz";
connectAttr "J_palm_R.s" "J_index1_R.is";
connectAttr "J_index1_R.s" "J_index2_R.is";
connectAttr "J_index2_R.s" "J_index3_R.is";
connectAttr "J_palm_R.s" "J_middle1_R.is";
connectAttr "J_middle1_R.s" "J_middle2_R.is";
connectAttr "J_middle2_R.s" "J_middle3_R.is";
connectAttr "J_palm_R.s" "J_ringFinger1_R.is";
connectAttr "J_ringFinger1_R.s" "J_ringFinger2_R.is";
connectAttr "J_ringFinger2_R.s" "J_ringFinger3_R.is";
connectAttr "J_palm_R.s" "J_little1_R.is";
connectAttr "J_little1_R.s" "J_little2_R.is";
connectAttr "J_little2_R.s" "J_little3_R.is";
connectAttr "J_palm_R.s" "J_thumb1_R.is";
connectAttr "J_thumb1_R.s" "J_thumb2_R.is";
connectAttr "J_thumb2_R.s" "J_thumb3_R.is";
connectAttr "J_elbow_R.s" "J_twist_R.is";
connectAttr "J_twist_R_rotateX.o" "J_twist_R.rx";
connectAttr "J_twist_R_rotateY.o" "J_twist_R.ry";
connectAttr "J_twist_R_rotateZ.o" "J_twist_R.rz";
connectAttr "J_shoulder_R.s" "J_elbowCushion_R.is";
connectAttr "J_elbowCushion_R_rotateX.o" "J_elbowCushion_R.rx";
connectAttr "J_elbowCushion_R_rotateY.o" "J_elbowCushion_R.ry";
connectAttr "J_elbowCushion_R_rotateZ.o" "J_elbowCushion_R.rz";
connectAttr "J_pelvis.s" "J_hip_L.is";
connectAttr "J_hip_L_rotateX.o" "J_hip_L.rx";
connectAttr "J_hip_L_rotateY.o" "J_hip_L.ry";
connectAttr "J_hip_L_rotateZ.o" "J_hip_L.rz";
connectAttr "J_hip_L.s" "J_knee_L.is";
connectAttr "J_knee_L_rotateX.o" "J_knee_L.rx";
connectAttr "J_knee_L_rotateY.o" "J_knee_L.ry";
connectAttr "J_knee_L_rotateZ.o" "J_knee_L.rz";
connectAttr "J_knee_L.s" "J_ankle_L.is";
connectAttr "J_ankle_L_rotateX.o" "J_ankle_L.rx";
connectAttr "J_ankle_L_rotateY.o" "J_ankle_L.ry";
connectAttr "J_ankle_L_rotateZ.o" "J_ankle_L.rz";
connectAttr "J_ankle_L.s" "J_toe_L.is";
connectAttr "J_toe_L_rotateX.o" "J_toe_L.rx";
connectAttr "J_pelvis.s" "J_hipCushion_L.is";
connectAttr "J_hipCushion_L_rotateX.o" "J_hipCushion_L.rx";
connectAttr "J_hipCushion_L_rotateY.o" "J_hipCushion_L.ry";
connectAttr "J_hipCushion_L_rotateZ.o" "J_hipCushion_L.rz";
connectAttr "J_pelvis.s" "J_hip_R.is";
connectAttr "J_hip_R_rotateX.o" "J_hip_R.rx";
connectAttr "J_hip_R_rotateY.o" "J_hip_R.ry";
connectAttr "J_hip_R_rotateZ.o" "J_hip_R.rz";
connectAttr "J_hip_R.s" "J_knee_R.is";
connectAttr "J_knee_R_rotateX.o" "J_knee_R.rx";
connectAttr "J_knee_R_rotateY.o" "J_knee_R.ry";
connectAttr "J_knee_R_rotateZ.o" "J_knee_R.rz";
connectAttr "J_knee_R.s" "J_ankle_R.is";
connectAttr "J_ankle_R_rotateX.o" "J_ankle_R.rx";
connectAttr "J_ankle_R_rotateY.o" "J_ankle_R.ry";
connectAttr "J_ankle_R_rotateZ.o" "J_ankle_R.rz";
connectAttr "J_ankle_R.s" "J_toe_R.is";
connectAttr "J_toe_R_rotateX.o" "J_toe_R.rx";
connectAttr "J_pelvis.s" "J_hipCushion_R.is";
connectAttr "J_hipCushion_R_rotateX.o" "J_hipCushion_R.rx";
connectAttr "J_hipCushion_R_rotateY.o" "J_hipCushion_R.ry";
connectAttr "J_hipCushion_R_rotateZ.o" "J_hipCushion_R.rz";
connectAttr "J_pelvis.s" "J_tassel_L.is";
connectAttr "J_tassel_L_rotateX.o" "J_tassel_L.rx";
connectAttr "J_tassel_L_rotateZ.o" "J_tassel_L.rz";
connectAttr "J_tassel_L.s" "J_tassel_LEnd.is";
connectAttr "J_tassel_LEnd_rotateX.o" "J_tassel_LEnd.rx";
connectAttr "J_tassel_LEnd_rotateZ.o" "J_tassel_LEnd.rz";
connectAttr "J_pelvis.s" "J_tassel_mid.is";
connectAttr "J_tassel_mid_rotateX.o" "J_tassel_mid.rx";
connectAttr "J_tassel_mid_rotateZ.o" "J_tassel_mid.rz";
connectAttr "J_tassel_mid.s" "J_tassel_midEnd.is";
connectAttr "J_tassel_midEnd_rotateX.o" "J_tassel_midEnd.rx";
connectAttr "J_tassel_midEnd_rotateZ.o" "J_tassel_midEnd.rz";
connectAttr "J_pelvis.s" "J_tassel_R.is";
connectAttr "J_tassel_R_rotateX.o" "J_tassel_R.rx";
connectAttr "J_tassel_R_rotateZ.o" "J_tassel_R.rz";
connectAttr "J_tassel_R.s" "J_tassel_REnd.is";
connectAttr "J_tassel_REnd_rotateX.o" "J_tassel_REnd.rx";
connectAttr "J_tassel_REnd_rotateZ.o" "J_tassel_REnd.rz";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of 11_ShuangPai.ma

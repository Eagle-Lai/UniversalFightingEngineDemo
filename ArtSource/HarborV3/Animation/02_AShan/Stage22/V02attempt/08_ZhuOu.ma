//Maya ASCII 2025 scene
//Name: 08_ZhuOu.ma
//Last modified: Tue, Dec 29, 2026 05:48:24 PM
//Codeset: 936
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "D2141EC5-40FA-971A-5BD4-B18DD899A970";
createNode transform -s -n "persp";
	rename -uid "1D09B407-45E2-6AD0-DD20-ED8F4F2266A2";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "3F386526-4853-2949-3BBF-9CBBE0570480";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "58C062B0-41B9-6BB3-AF2C-538CAE36F4DC";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "2F98CAC9-42A3-CA3F-F42E-BC87DA37F946";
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
	rename -uid "4B66B037-4C5A-7F8B-A09C-D0AB6DB9F802";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "86E90E25-42D9-FAC1-35CE-57B5E83D4BD2";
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
	rename -uid "25FC3CED-41F6-DF9C-D566-A5B924922E48";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "159994CB-4774-C9F5-7B86-FF9287CC90BE";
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
	rename -uid "F435D6DE-4BAB-390B-FEF9-CA96A7D21B3D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_pelvis" -p "J_root";
	rename -uid "366C5C8B-4496-3AA2-7C65-CE8F77CC4C03";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_spine" -p "J_pelvis";
	rename -uid "FA4F80A4-4474-CA6C-DA19-B88682F7E6FC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 13.36733341217041 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_chest" -p "J_spine";
	rename -uid "3F1D6E10-4014-335C-A55A-10BC2F07CBFD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 24.314203262329102 0.62752753496170044 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_neck" -p "J_chest";
	rename -uid "F6501E58-4480-49EA-454F-4C834EB6E303";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 16.093591690063477 0.21913661062717438 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_head" -p "J_neck";
	rename -uid "C134AF9C-4898-A815-F7BD-5B8588590D77";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 9.0971574783325195 -0.15937207639217377 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_L" -p "J_head";
	rename -uid "59D7671D-4FBA-86A7-E1DA-E5800752A08F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.2899999618530273 6.0336685180664062 8.3627080917358398 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_R" -p "J_head";
	rename -uid "FE3CD18C-4AF1-7FF7-61AE-07A276B6E57A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.2899999618530273 6.0336685180664062 8.3627080917358398 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_jaw" -p "J_head";
	rename -uid "053D7FB6-4A58-ECB9-AA78-26A5AEF0D627";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 4 7 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_L" -p "J_chest";
	rename -uid "F3770465-4736-3C6D-461B-0E90306ABFFE";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 6.1836366653442383 14.695261001586914 -0.051795925945043564 ;
	setAttr ".r" -type "double3" -3.1064408508689958e-18 -0.95379972457885731 1.8600000143051147 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_L" -p "J_clavicle_L";
	rename -uid "1E6AFBB6-4B88-ABD1-49BC-3A9BE60F015A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 13.140228271484375 -2.9714524745941162 -0.57573163509368896 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_L" -p "J_shoulder_L";
	rename -uid "D3E8F734-48EE-5CCD-B08B-8FB335201F57";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 15.638384819030762 -26.794429779052734 -0.15937207639217377 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_L" -p "J_elbow_L";
	rename -uid "85C6E4FB-4BE7-EC6F-A894-EDB1F6612091";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 10.857222557067871 -23.905811309814453 5.787198543548584 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_L" -p "J_wrist_L";
	rename -uid "8B607875-46EC-4C54-CDFE-4896BCC899DA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.8932251930236816 -6.3704042434692383 1.5421687364578247 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_L" -p "J_palm_L";
	rename -uid "EF47A4C3-4BB3-675B-0A7E-B1B7837C87EF";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 0 1.4210854715202004e-14 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_L" -p "J_palm_L";
	rename -uid "AF216C75-4E50-190C-283C-AEA7D12D6C3A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.2996580600738525 0.80618488788604736 2.6211633682250977 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_L" -p "J_index1_L";
	rename -uid "6319773A-45A1-F5AB-33D8-64BCF7FB83F4";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.84104013442993164 -1.9506540298461914 0.61046004295349121 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_L" -p "J_index2_L";
	rename -uid "4ED27611-452A-87AB-78C6-C5B44DBFF3BE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.48942470550537109 -2.2079582214355469 1.127009391784668 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_L" -p "J_palm_L";
	rename -uid "C6BA406B-4E33-8255-7AFE-7BAB5BD681A5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.67712861299514771 -0.37481772899627686 1.0379283428192139 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_L" -p "J_middle1_L";
	rename -uid "1DED9F4C-4F6E-6916-B8D1-38989FBACAB2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.88889598846435547 -2.2604837417602539 0.65742743015289307 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_L" -p "J_middle2_L";
	rename -uid "D85BE40D-419F-FC2C-3154-C0BB8C31A2D1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.32502412796020508 -2.6094284057617188 1.1577459573745728 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_L" -p "J_palm_L";
	rename -uid "434A8203-4351-F304-7480-AEA152CDA136";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.20919105410575867 -0.95762526988983154 -0.69609755277633667 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_L" -p "J_ringFinger1_L";
	rename -uid "E8407778-4E6F-C71A-0231-3B9C28DD0E50";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.7692413330078125 -2.3470878601074219 0.65631723403930664 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_L" -p "J_ringFinger2_L";
	rename -uid "778D5DA7-41C4-DFB4-D4C2-C2A55957A674";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.14516544342041016 -2.6827077865600586 1.1828975677490234 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_L" -p "J_palm_L";
	rename -uid "D288CB04-4EC6-6B63-43EF-25A4429BE39F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.2681477069854736 -1.1248196363449097 -2.5302028656005859 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_L" -p "J_little1_L";
	rename -uid "B39645CB-414C-C4B8-8A9F-C6920C36A56A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.51009368896484375 -2.2596445083618164 0.59633970260620117 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_L" -p "J_little2_L";
	rename -uid "FE0DE207-4C44-4DEC-EC98-779F8BE287D4";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.73963356018066406 -2.4537334442138672 1.1142101287841797 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_L" -p "J_palm_L";
	rename -uid "3E58AA95-4DF3-D0DD-E78F-4699A9ECE163";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.9851582050323486 4.9481925964355469 1.9447234869003296 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_L" -p "J_thumb1_L";
	rename -uid "7D5E8A1A-41F3-E733-F029-6F955885BF27";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.64538240432739258 -0.79745864868164062 2.1248652935028076 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_L" -p "J_thumb2_L";
	rename -uid "5AD7F2E8-43DB-823A-5052-17A309B25793";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.56703281402587891 -1.6726341247558594 1.7110550403594971 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_L" -p "J_elbow_L";
	rename -uid "9005D891-4374-C68A-5CFC-12A66D87B2A6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 6.731478214263916 -14.821602821350098 3.5880630016326904 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_L" -p "J_shoulder_L";
	rename -uid "F899D1AB-44BA-69F1-4A5F-DD86B873388A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 15.638384819030762 -26.794429779052734 -0.15937207639217377 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_R" -p "J_chest";
	rename -uid "19045F43-424D-6796-1320-1884C64F3E54";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -6.1836366653442383 14.695261001586914 -0.051795925945043564 ;
	setAttr ".r" -type "double3" 3.1067521486433511e-18 0.95379972457885731 -1.8600000143051147 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_R" -p "J_clavicle_R";
	rename -uid "E1F839F9-407A-AA14-EDD3-E4A90222AA1C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -13.140228271484375 -2.9714524745941162 -0.57573163509368896 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_R" -p "J_shoulder_R";
	rename -uid "ADA12AF5-4BD6-AA97-C499-C69BF0D8A2C0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -15.638384819030762 -26.794429779052734 -0.15937207639217377 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_R" -p "J_elbow_R";
	rename -uid "C201A34E-4047-7F82-CDAD-A1BCF0EA5C47";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -10.857222557067871 -23.905811309814453 5.787198543548584 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_R" -p "J_wrist_R";
	rename -uid "71140FFE-4F5A-5BBB-E6C2-EE84E631B9BC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.8932251930236816 -6.3704042434692383 1.5421687364578247 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_R" -p "J_palm_R";
	rename -uid "10830907-41A0-CD88-DCC8-368482E5CF9B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 0 -1.4210854715202004e-14 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_R" -p "J_palm_R";
	rename -uid "AAE2D339-4633-979E-921B-5DBD3DBDFA66";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.2996580600738525 0.80618488788604736 2.6211633682250977 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_R" -p "J_index1_R";
	rename -uid "5F88E84B-45EA-7BA2-CA19-BB9A5AA9553F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.84104013442993164 -1.9506540298461914 0.61046004295349121 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_R" -p "J_index2_R";
	rename -uid "964CAD30-4705-D689-931D-15AF4A696B0E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.48942470550537109 -2.2079582214355469 1.127009391784668 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_R" -p "J_palm_R";
	rename -uid "2387CC79-4B0C-EEC6-D0A9-92BB89F1F74F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.67712861299514771 -0.37481772899627686 1.0379283428192139 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_R" -p "J_middle1_R";
	rename -uid "E9E30577-4A5F-7B45-32A2-C4AA8E9DEE7D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.88889598846435547 -2.2604837417602539 0.65742743015289307 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_R" -p "J_middle2_R";
	rename -uid "65AF3A2D-4231-58D4-2D15-7DBFAA128EE9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.32502412796020508 -2.6094284057617188 1.1577459573745728 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_R" -p "J_palm_R";
	rename -uid "6B11CB2E-4A66-5651-D7B9-96BD62DF4BF5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.20919105410575867 -0.95762526988983154 -0.69609755277633667 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_R" -p "J_ringFinger1_R";
	rename -uid "C41F2B10-432F-2716-B152-E0A576C282A2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.7692413330078125 -2.3470878601074219 0.65631723403930664 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_R" -p "J_ringFinger2_R";
	rename -uid "6DE1FAE4-4070-279C-E5B3-80BD0359472B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.14516544342041016 -2.6827077865600586 1.1828975677490234 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_R" -p "J_palm_R";
	rename -uid "4A69C081-4412-7D31-165A-4B89D67B4C2B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.2681477069854736 -1.1248196363449097 -2.5302028656005859 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_R" -p "J_little1_R";
	rename -uid "A3C76633-430D-8E9D-F254-87BE5971C016";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.51009368896484375 -2.2596445083618164 0.59633970260620117 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_R" -p "J_little2_R";
	rename -uid "3A3DA551-4808-400B-A0D5-ACBA39431F32";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.73963356018066406 -2.4537334442138672 1.1142102479934692 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_R" -p "J_palm_R";
	rename -uid "BE3E5365-4873-72F5-03BB-6DBFE3B2E30A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.9851582050323486 4.9481925964355469 1.9447234869003296 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_R" -p "J_thumb1_R";
	rename -uid "CA53F392-40FF-43E2-3AB2-15BD7C0682B1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.64538240432739258 -0.79745864868164062 2.1248655319213867 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_R" -p "J_thumb2_R";
	rename -uid "17AF15C5-44BC-40E2-0C6D-AC98BBF75AD2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.56703281402587891 -1.6726341247558594 1.7110550403594971 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_R" -p "J_elbow_R";
	rename -uid "F8734729-4CCE-9987-6E46-15BEA9890D58";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -6.731478214263916 -14.821602821350098 3.5880630016326904 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_R" -p "J_shoulder_R";
	rename -uid "21707905-40C8-A1F6-8C35-C2BDB6090DB2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -15.638384819030762 -26.794429779052734 -0.15937207639217377 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wing01_L" -p "J_chest";
	rename -uid "08E48E2E-4574-4C52-B623-AD811262EFB2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 14.653266906738281 2.1714446544647217 -18.134550094604492 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_wing02_L" -p "J_chest";
	rename -uid "728B3352-4FF8-87F4-1123-C7BD7599CC97";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 15.635396957397461 -0.55082976818084717 -15.676236152648926 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_wing03_L" -p "J_chest";
	rename -uid "2FEA7658-40EC-96B2-F167-9794245DFFF6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 16.617527008056641 -3.2731039524078369 -13.217921257019043 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_wing01_R" -p "J_chest";
	rename -uid "A31636EA-4E21-F157-0DCA-A786DD8EACB9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -14.653266906738281 2.1714446544647217 -18.134550094604492 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_wing02_R" -p "J_chest";
	rename -uid "DD297082-4922-41AE-4B8B-ACAC95463612";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -15.635396957397461 -0.55082976818084717 -15.676236152648926 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_wing03_R" -p "J_chest";
	rename -uid "6DD63FEF-4E68-F77F-E003-F281595D4CE4";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -16.617527008056641 -3.2731039524078369 -13.217921257019043 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_L" -p "J_pelvis";
	rename -uid "ED3F89D9-43B6-19BD-1C62-1A8CD28EBA04";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.1937770843505859 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_L" -p "J_hip_L";
	rename -uid "C897C41C-4816-F2D1-C173-33966AB7AEDD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 4.4325361251831055 -42.034385681152344 2.121640682220459 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_L" -p "J_knee_L";
	rename -uid "1CECAE63-4905-FE60-76B4-8DA02DE67E8C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.9085404872894287 -39.344982147216797 -2.121640682220459 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_L" -p "J_ankle_L";
	rename -uid "3724CFAD-4CBB-D5D9-3B96-8D9B51FF480F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.7763568394002505e-15 -5.8270416259765625 11.266441345214844 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_heel_fin_L" -p "J_ankle_L";
	rename -uid "74B7C3BE-4A32-BCC6-BDA7-B19DFA557A77";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 4 -1.1000000238418579 -5.0999999046325684 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_L" -p "J_pelvis";
	rename -uid "FEACD0DE-42D9-B761-8506-77ADE8D51EE8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.1937770843505859 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_R" -p "J_pelvis";
	rename -uid "946CBBFF-4460-7C1D-8CFF-2780C36E08D3";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.1937770843505859 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_R" -p "J_hip_R";
	rename -uid "9983EEF8-4E71-1831-11FE-D5857075AF5F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -4.4325361251831055 -42.034385681152344 2.121640682220459 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_R" -p "J_knee_R";
	rename -uid "30B46582-4DA1-6E99-B6E3-A38DC67181FB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.9085404872894287 -39.344982147216797 -2.121640682220459 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_R" -p "J_ankle_R";
	rename -uid "87F145C1-4D57-0A7E-70AE-5E9FAC2672C6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 -5.8270416259765625 11.266441345214844 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_heel_fin_R" -p "J_ankle_R";
	rename -uid "04AD4D85-4935-37C8-D300-5EB491F34449";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -4 -1.1000000238418579 -5.0999999046325684 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_R" -p "J_pelvis";
	rename -uid "EBB5688A-4546-31FD-4AAA-748D9B5C6275";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.1937770843505859 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hook_R" -p "J_pelvis";
	rename -uid "69C38FA5-4068-2FE1-1DF3-61A296C338A0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -15.190292358398438 5.595952033996582 11.263531684875488 ;
	setAttr ".r" -type "double3" 9.3500003814697266 6.2120208622334327e-18 -0.60000002384185791 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "6A36115D-45B1-15CF-574B-0CB316535654";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "347E2E69-42A2-AE37-5C07-A7876F9EAC98";
createNode displayLayer -n "defaultLayer";
	rename -uid "738C98C5-4397-5955-C65A-749EAC462F21";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "979FB081-4B67-CB2E-E420-E19894E253B5";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "85570E64-43DD-2840-34E9-F29BD073395F";
	setAttr ".g" yes;
createNode animCurveTA -n "J_ankle_L_rotateX";
	rename -uid "45185E7E-4B14-15C1-8F7F-43BC717074E3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -17.061822891235352 2 -17.061822891235352
		 3 -17.061822891235352 4 -17.061822891235352 5 -18.32261540644032 6 -21.95490929288529
		 7 -24.9276659880999 8 -27.707114486694277 9 -28.719608306884766 10 -28.719608306884766
		 11 -28.719608306884766 12 -28.126146549905926 13 -20.887334453480587 14 -20.862635661105713
		 15 -21.837469100952148 16 -21.837469100952148 17 -21.837469100952148 18 -21.874305252075196
		 19 -22.322832413337675 20 -22.744468665630638 21 -22.071510576254678 22 -19.99618349247163
		 23 -17.663469673014003 24 -17.061822891235352 25 -17.061822891235352 26 -17.061822891235352
		 27 -17.061822891235352 28 -17.061822891235352 29 -17.061822891235352 30 -17.061822891235352
		 31 -17.061822891235352 32 -17.061822891235352 33 -17.061822891235352 34 -17.061822891235352
		 38 -43.765209197998047 39 -46.680205574836855 40 -49.33785969226215 41 -45.884994583129462
		 42 -34.965465940475653 43 -49.483934841556156 44 -98.561092710834558 45 -119.95433564436499
		 46 -120.17588120641165 47 -118.87486572265654 48 -119.80229382787407 49 -103.32153097970058
		 50 -28.719608306884766 51 -28.719608306884766 52 -28.719608306884766 53 -28.719608306884766
		 54 -27.160354228798148 55 -20.830721606643753 56 -21.837469100952148 57 -19.848308656828767
		 58 -19.043769644539374 59 -17.855011281042657 60 -17.061822891235352 61 -17.061822891235352
		 62 -17.061822891235352 63 -17.061822891235352 64 -17.061822891235352 65 -17.061822891235352
		 66 -17.061822891235352 67 -17.061822891235352 68 -17.061822891235352 69 -17.061822891235352
		 70 -17.061822891235352 71 -17.061822891235352 72 -17.061822891235352 73 -17.061822891235352
		 74 -17.061822891235352 75 -17.061822891235352 76 -17.061822891235352 80 -17.061822891235352
		 81 -21.046854024293648 82 -26.694667282036352 83 -30.488639483962665 84 -24.516096170652219
		 85 -16.978579436729543 86 -17.609257175421622 87 -20.7490615344534 88 -21.667788877998095
		 89 -20.575443546363317 90 -21.22281916478542 91 -23.219762802123956 92 -12.005387027427336
		 93 1.2245393539899712 94 11.211572605335405 95 15.384574737557445 96 11.549555867545289
		 97 2.9604616849195429 98 -5.9656919102659538 99 -11.95348988621901 100 -13.506726426393067
		 101 -11.265676546721211 102 -9.8292913436889648 103 -17.440388092128703 104 -22.140273725473929
		 105 -21.873177309389021 106 -22.322101379667018 107 -22.773438014821942 108 -22.140971823946963
		 109 -20.100845062612663 110 -17.733746784310789 111 -17.061822891235352 112 -17.061822891235352
		 113 -17.061822891235352 114 -17.061822891235352 115 -17.061822891235352 116 -17.061822891235352
		 117 -17.061822891235352 118 -17.061822891235352 119 -17.061822891235352 120 -17.061822891235352
		 121 -17.061822891235352 122 -17.061822891235352 123 -17.061822891235352 127 -17.061822891235352
		 128 -17.714190397379387 129 -19.069492674276873 130 -20.147922269892518 131 -20.601520261718289
		 132 -21.069858991374836 133 -22.137097449963623 134 -22.319602444084339 135 -21.46490527778252
		 136 -21.932752502168956 137 -25.845518373372588 138 -28.719608306884766 139 -28.719608306884766
		 140 -28.719608306884766 141 -28.719608306884766 142 -28.719608306884766 143 -31.650884016718077
		 144 -37.66905627015818 145 -35.571784351371853 146 -25.284983844423575 147 -22.62464721230111
		 148 -28.776515216958654 149 -34.261716273229929 150 -32.888380773515522 151 -26.756750115936597
		 152 -20.935068498502808 153 -17.061822891235352 154 -23.666686750463921 155 -23.821506806393032
		 156 -21.88961196655319 157 -22.276474688138265 158 -22.717518041814273 159 -22.516536970223697
		 160 -21.188179983038395 161 -19.101856819318229 162 -17.382746107659386 163 -17.061822891235352
		 164 -17.061822891235352 165 -17.061822891235352 166 -17.061822891235352 167 -17.061822891235352
		 168 -17.061822891235352 169 -17.061822891235352 170 -17.061822891235352 171 -17.061822891235352
		 172 -17.061822891235352 173 -17.061822891235352 174 -17.061822891235352 175 -17.061822891235352;
createNode animCurveTA -n "J_ankle_L_rotateY";
	rename -uid "724DA72B-48FC-F307-31A9-22B8AAB796B1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 19.952384948730469 2 19.952384948730469
		 3 19.952384948730469 4 19.952384948730469 5 21.60053935307641 6 28.720908608181244
		 7 39.908846712732242 8 47.744363464355374 9 49.384937286376953 10 49.384937286376953
		 11 49.384937286376953 12 48.819922414944983 13 40.705082654646688 14 30.745851969135089
		 15 26.300149917602539 16 26.300149917602539 17 26.300149917602539 18 26.301901756286625
		 19 26.271529571319114 20 25.815856824458052 21 24.445353217044687 22 22.329405252789208
		 23 20.405968951530191 24 19.952384948730469 25 19.952384948730469 26 19.952384948730469
		 27 19.952384948730469 28 19.952384948730469 29 19.952384948730469 30 19.952384948730469
		 31 19.952384948730469 32 19.952384948730469 33 19.952384948730469 34 19.952384948730469
		 38 14.08217716217041 39 18.531082691341823 40 30.102007112094274 41 42.926530227661424
		 42 48.500279302597029 43 51.009540901620333 44 33.128996108527396 45 31.457244197092837
		 46 48.741311767831412 47 49.703801422118808 48 33.852443927574583 49 39.163544277391289
		 50 49.384937286376953 51 49.384937286376953 52 49.384937286376953 53 49.384937286376953
		 54 47.010562612961635 55 35.863878344838277 56 26.300149917602539 57 23.840659858627426
		 58 22.4557820991594 59 20.864893083669667 60 19.952384948730469 61 19.952384948730469
		 62 19.952384948730469 63 19.952384948730469 64 19.952384948730469 65 19.952384948730469
		 66 19.952384948730469 67 19.952384948730469 68 19.952384948730469 69 19.952384948730469
		 70 19.952384948730469 71 19.952384948730469 72 19.952384948730469 73 19.952384948730469
		 74 19.952384948730469 75 19.952384948730469 76 19.952384948730469 80 19.952384948730469
		 81 24.821774771766144 82 36.467316692284136 83 47.277805811872376 84 47.473406794774981
		 85 40.936408657894631 86 33.544536143971193 87 27.95852074837201 88 27.044013281211484
		 89 32.115171489462398 90 39.396091375641362 91 40.227059364318791 92 31.68013531836846
		 93 23.391003886625974 94 17.834574907210289 95 14.739406808864002 96 13.142479207292684
		 97 12.036711809464864 98 10.706716317443648 99 8.7125338466718745 100 5.9063659605110939
		 101 3.7074345886849276 102 4.112297534942627 103 13.426639711170939 104 23.162608765381396
		 105 26.339956695230644 106 26.571420664276403 107 26.235625053716351 108 24.838373387175352
		 109 22.594500928152161 110 20.49890294140215 111 19.952384948730469 112 19.952384948730469
		 113 19.952384948730469 114 19.952384948730469 115 19.952384948730469 116 19.952384948730469
		 117 19.952384948730469 118 19.952384948730469 119 19.952384948730469 120 19.952384948730469
		 121 19.952384948730469 122 19.952384948730469 123 19.952384948730469 127 19.952384948730469
		 128 20.554952683954859 129 21.898105872901841 130 23.232922859013463 131 24.221826174308621
		 132 25.257840151057035 133 27.311019580198074 134 31.100034919063965 135 36.350915433022649
		 136 42.371994600023719 137 47.626629792914088 138 49.384937286376953 139 49.384937286376953
		 140 49.384937286376953 141 49.384937286376953 142 49.384937286376953 143 51.274143974849117
		 144 53.152850020687602 145 52.564098175989542 146 52.159634607718907 147 52.187528554952067
		 148 52.522681931388611 149 53.018984137724857 150 51.851296375133792 151 44.620201185952141
		 152 30.314776769300774 153 19.952384948730469 154 23.036787767191356 155 26.031223234322628
		 156 26.303266135131423 157 26.293029929041865 158 25.980978605164143 159 25.071613448108131
		 160 23.442728125408305 161 21.556124642673776 162 20.192696280411322 163 19.952384948730469
		 164 19.952384948730469 165 19.952384948730469 166 19.952384948730469 167 19.952384948730469
		 168 19.952384948730469 169 19.952384948730469 170 19.952384948730469 171 19.952384948730469
		 172 19.952384948730469 173 19.952384948730469 174 19.952384948730469 175 19.952384948730469;
createNode animCurveTA -n "J_ankle_L_rotateZ";
	rename -uid "1679F666-4A61-BB3E-9637-F2A75D5F2821";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.2438790798187256 2 2.2438790798187256
		 3 2.2438790798187256 4 2.2438790798187256 5 1.6842059006868981 6 -1.768847668341283
		 7 -11.124864869925009 8 -23.655362701415775 9 -27.830936431884766 10 -27.830936431884766
		 11 -27.830936431884766 12 -26.724773887517269 13 -11.960883182055417 14 -1.6528853320911476
		 15 1.4275257587432861 16 1.4275257587432861 17 1.4275257587432861 18 1.4141055276393895
		 19 1.2506089124019624 20 1.0879090360675234 21 1.2505532051233561 22 1.7172835140345739
		 23 2.1492130909951377 24 2.2438790798187256 25 2.2438790798187256 26 2.2438790798187256
		 27 2.2438790798187256 28 2.2438790798187256 29 2.2438790798187256 30 2.2438790798187256
		 31 2.2438790798187256 32 2.2438790798187256 33 2.2438790798187256 34 2.2438790798187256
		 38 1.6714844703674316 39 0.80099454427952366 40 -4.5182994718324068 41 -16.248779258728494
		 42 -25.630055225690143 43 -46.854676566063532 44 -76.904992648417632 45 -67.276465156814893
		 46 -52.501035039565672 47 -51.26057708740273 48 -69.739186255066386 49 -84.487507066941333
		 50 -27.830936431884766 51 -27.830936431884766 52 -27.830936431884766 53 -27.830936431884766
		 54 -23.864159146388179 55 -6.3555510539905384 56 1.4275257587432861 57 2.3210878841927678
		 58 2.2268344367787143 59 2.1755937591043062 60 2.2438790798187256 61 2.2438790798187256
		 62 2.2438790798187256 63 2.2438790798187256 64 2.2438790798187256 65 2.2438790798187256
		 66 2.2438790798187256 67 2.2438790798187256 68 2.2438790798187256 69 2.2438790798187256
		 70 2.2438790798187256 71 2.2438790798187256 72 2.2438790798187256 73 2.2438790798187256
		 74 2.2438790798187256 75 2.2438790798187256 76 2.2438790798187256 80 2.2438790798187256
		 81 0.28832815146162788 82 -8.037229217499446 83 -22.447024060293348 84 -23.668080048457039
		 85 -12.376524411622329 86 -4.0243366492717554 87 0.3992407240718438 88 0.84127970376434269
		 89 -4.1244592054390301 90 -15.853747618278652 91 -25.369202327728239 92 -20.468331808191575
		 93 -16.230111717627199 94 -14.296564442342204 95 -14.167349108986716 96 -14.774525585539495
		 97 -15.136859076221784 98 -15.129121995221196 99 -14.401195307822444 100 -11.778148949150449
		 101 -7.9323621583552191 102 -5.0539369583129883 103 -2.68218408243143 104 -0.48363178109987309
		 105 1.4417190586539876 106 1.4497798500848649 107 1.3012534964808395 108 1.3865330198983961
		 109 1.7679136666825861 110 2.1507228571537365 111 2.2438790798187256 112 2.2438790798187256
		 113 2.2438790798187256 114 2.2438790798187256 115 2.2438790798187256 116 2.2438790798187256
		 117 2.2438790798187256 118 2.2438790798187256 119 2.2438790798187256 120 2.2438790798187256
		 121 2.2438790798187256 122 2.2438790798187256 123 2.2438790798187256 127 2.2438790798187256
		 128 2.1542499343570345 129 1.9875774574374101 130 1.9301295845775666 131 2.0005308076116912
		 132 1.8540698261420807 133 0.79707719579295311 134 -1.8889038312045145 135 -6.6639089598505752
		 136 -13.99764242546922 137 -23.33194333117833 138 -27.830936431884766 139 -27.830936431884766
		 140 -27.830936431884766 141 -27.830936431884766 142 -27.830936431884766 143 -34.34398066820394
		 144 -49.626980198853474 145 -59.686152138512142 146 -59.023763455128126 147 -57.928807030035543
		 148 -58.036642574611982 149 -53.258689688672916 150 -40.110656911627345 151 -21.263314350617751
		 152 -3.1516662974842506 153 2.2438790798187256 154 1.5670209710412417 155 1.1657082732232653
		 156 1.4085280416247996 157 1.2675796205589509 158 1.1026760225043084 159 1.1372932833524392
		 160 1.4623126568620097 161 1.8947627428500999 162 2.1941557018039157 163 2.2438790798187256
		 164 2.2438790798187256 165 2.2438790798187256 166 2.2438790798187256 167 2.2438790798187256
		 168 2.2438790798187256 169 2.2438790798187256 170 2.2438790798187256 171 2.2438790798187256
		 172 2.2438790798187256 173 2.2438790798187256 174 2.2438790798187256 175 2.2438790798187256;
createNode animCurveTA -n "J_ankle_R_rotateX";
	rename -uid "FADD5CF6-4EE1-234E-9E9E-039C2ABAB5F5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -43.765209197998047 2 -44.907091341810144
		 3 -38.619453926062306 4 -25.994851863565728 5 -25.090505586817386 6 -42.999501161149844
		 7 -131.70186250165028 8 -122.87623364257861 9 -114.74211120605469 10 -114.74211120605469
		 11 -114.74211120605469 12 -115.35627698300821 13 -109.94553678444686 14 -8.9107186992072656
		 15 9.891240119934082 16 4.4090481046988845 17 -9.6560788547391994 18 -30.219782485961861
		 19 -36.98406962505652 20 -32.619653573553578 21 -27.457146154597588 22 -22.601540561073605
		 23 -18.201384224859215 24 -17.061822891235352 25 -17.061822891235352 26 -17.061822891235352
		 27 -17.061822891235352 28 -17.061822891235352 29 -17.061822891235352 30 -17.061822891235352
		 31 -17.061822891235352 32 -17.061822891235352 33 -17.061822891235352 34 -17.061822891235352
		 38 -43.765209197998047 39 -44.805262601553991 40 -42.907946609698222 41 -33.802530593871616
		 42 -24.303772929827446 43 -24.851594506862956 44 -41.16697728202552 45 -130.7544746770522
		 46 -124.65403590268458 47 -114.74211120605469 48 -114.74211120605469 49 -114.74211120605469
		 50 -114.74211120605469 51 -114.74211120605469 52 -114.74211120605469 53 -114.74211120605469
		 54 -107.64551957565065 55 -67.673177639174426 56 9.891240119934082 57 -0.29375797925447433
		 58 -9.300152989788101 59 -16.875413736555181 60 -22.2248349283762 61 -24.968458674781228
		 62 -25.416746431058758 63 -23.312340915315023 64 -20.073323824940807 65 -17.590991895004212
		 66 -17.061822891235352 67 -17.061822891235352 68 -17.061822891235352 69 -17.061822891235352
		 70 -17.061822891235352 71 -17.061822891235352 72 -17.061822891235352 73 -17.061822891235352
		 74 -17.061822891235352 75 -17.061822891235352 76 -17.061822891235352 80 -43.765209197998047
		 81 -43.387551411561837 82 -28.740029269073787 83 -1.4282065717050014 84 4.4401201179162051
		 85 -21.057579799906232 86 -51.402161251987529 87 -59.796411426116066 88 -55.598137488013265
		 89 -54.717856088555578 90 -109.50237878920217 91 -103.30519256591792 92 -96.071784648262707
		 93 -90.066327544053465 94 -85.668574507194208 95 -82.782598951096332 96 -81.132457059483926
		 97 -80.288201349122176 98 -79.907909925091019 99 -76.349084764091273 100 -56.55607420019647
		 101 -28.031384488173789 102 -20.533712387084961 103 -17.847068030688156 104 -15.391525821038655
		 105 -33.068585578057771 106 -65.6036692639764 107 -64.227476162358982 108 -54.741806535477536
		 109 -49.861587058852294 110 -45.192814521160301 111 -43.765209197998047 112 -43.765209197998047
		 113 -43.765209197998047 114 -43.765209197998047 115 -43.765209197998047 116 -43.765209197998047
		 117 -43.765209197998047 118 -43.765209197998047 119 -43.765209197998047 120 -43.765209197998047
		 121 -43.765209197998047 122 -43.765209197998047 123 -43.765209197998047 127 -43.765209197998047
		 128 -43.594663493759768 129 -40.037453125577287 130 -28.487770356181539 131 -10.30693726247797
		 132 5.0099918128114034 133 7.8050541871399028 134 -4.7315370044055323 135 -82.737974861598374
		 136 -121.22164125687759 137 -122.6443254338479 138 -114.74211120605469 139 -114.74211120605469
		 140 -114.74211120605469 141 -114.74211120605469 142 -114.74211120605469 143 -114.74211120605469
		 144 -114.74211120605469 145 -114.74211120605469 146 -114.74211120605469 147 -114.74211120605469
		 148 -114.74211120605469 149 -114.74211120605469 150 -114.74211120605469 151 -101.30188671628024
		 152 -54.579039649555902 153 9.891240119934082 154 3.6879945759578292 155 -11.82677755280184
		 156 -31.630465065769634 157 -38.316587168148494 158 -34.363332859702545 159 -29.479567268470511
		 160 -25.225060583028451 161 -20.952476257791254 162 -17.681911658403855 163 -17.061822891235352
		 164 -17.061822891235352 165 -17.061822891235352 166 -17.061822891235352 167 -17.061822891235352
		 168 -17.061822891235352 169 -17.061822891235352 170 -17.061822891235352 171 -17.061822891235352
		 172 -17.061822891235352 173 -17.061822891235352 174 -17.061822891235352 175 -17.061822891235352;
createNode animCurveTA -n "J_ankle_R_rotateY";
	rename -uid "7F0F4508-4FA8-E7B2-6F88-EEB561DAFD9D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -14.08217716217041 2 -19.303528906841692
		 3 -25.653996335336124 4 -26.339650406921798 5 -29.986987798096635 6 -43.369851748602926
		 7 -34.955775468761793 8 -48.521157836913709 9 -54.636264801025391 10 -54.636264801025391
		 11 -54.636264801025391 12 -53.066047575288557 13 -34.589174927643249 14 -38.379647049748257
		 15 -26.984951019287109 16 -31.660501918036026 17 -41.551074277877895 18 -49.587262947082507
		 19 -49.269782858877726 20 -42.793301384369521 21 -33.529579086550399 22 -25.816552854667052
		 23 -20.926037929495973 24 -19.952384948730469 25 -19.952384948730469 26 -19.952384948730469
		 27 -19.952384948730469 28 -19.952384948730469 29 -19.952384948730469 30 -19.952384948730469
		 31 -19.952384948730469 32 -19.952384948730469 33 -19.952384948730469 34 -19.952384948730469
		 38 -14.08217716217041 39 -17.513223657799401 40 -23.509978895943163 41 -26.203295707702615
		 42 -26.052188361167897 43 -29.703586976032607 44 -42.150954807398939 45 -34.31188802041828
		 46 -47.212906860687639 47 -54.636264801025391 48 -54.636264801025391 49 -54.636264801025391
		 50 -54.636264801025391 51 -54.636264801025391 52 -54.636264801025391 53 -54.636264801025391
		 54 -54.053147350453976 55 -48.685559644914953 56 -26.984951019287109 57 -25.631423007441228
		 58 -25.510954631931927 59 -26.00839911271116 60 -26.27733597083806 61 -25.941402025631479
		 62 -25.045134956755536 63 -23.386802660304681 64 -21.491925520872535 65 -20.211551680856829
		 66 -19.952384948730469 67 -19.952384948730469 68 -19.952384948730469 69 -19.952384948730469
		 70 -19.952384948730469 71 -19.952384948730469 72 -19.952384948730469 73 -19.952384948730469
		 74 -19.952384948730469 75 -19.952384948730469 76 -19.952384948730469 80 -14.08217716217041
		 81 -21.167618270262896 82 -30.325288317101343 83 -29.326045409562539 84 -28.445411436476768
		 85 -33.288513472558705 86 -31.49258556804288 87 -18.909256812115192 88 -14.049823035111562
		 89 -20.802464918025667 90 -49.356202370548417 91 -53.020677185058581 92 -50.81690133771118
		 93 -48.184514195226519 94 -45.68631105316247 95 -43.738283052342219 96 -42.502043120098762
		 97 -41.834458490212761 98 -41.527478626682651 99 -40.16124373676012 100 -32.994696043851739
		 101 -23.224382841927611 102 -19.432239532470703 103 -26.025561429150393 104 -38.324318089192992
		 105 -50.115923497652609 106 -54.071434457778949 107 -49.78723625988696 108 -35.306060359080632
		 109 -22.966856934307348 110 -15.627735547884857 111 -14.08217716217041 112 -14.08217716217041
		 113 -14.08217716217041 114 -14.08217716217041 115 -14.08217716217041 116 -14.08217716217041
		 117 -14.08217716217041 118 -14.08217716217041 119 -14.08217716217041 120 -14.08217716217041
		 121 -14.08217716217041 122 -14.08217716217041 123 -14.08217716217041 127 -14.08217716217041
		 128 -17.018196416597153 129 -23.381913792731481 130 -28.344452001659217 131 -28.845320533058342
		 132 -27.219496273095896 133 -28.771585200416958 134 -37.065364491468955 135 -34.650091688007251
		 136 -32.511965858936364 137 -47.141509224395321 138 -54.636264801025391 139 -54.636264801025391
		 140 -54.636264801025391 141 -54.636264801025391 142 -54.636264801025391 143 -54.636264801025391
		 144 -54.636264801025391 145 -54.636264801025391 146 -54.636264801025391 147 -54.636264801025391
		 148 -54.636264801025391 149 -54.636264801025391 150 -54.636264801025391 151 -54.179443532802694
		 152 -49.00656982422214 153 -26.984951019287109 154 -32.15786923439169 155 -42.760143597985738
		 156 -49.835485074742316 157 -49.899536779176657 158 -44.705239098336264 159 -36.861009633054515
		 160 -29.337949769820941 161 -23.681381445952749 162 -20.461019391273993 163 -19.952384948730469
		 164 -19.952384948730469 165 -19.952384948730469 166 -19.952384948730469 167 -19.952384948730469
		 168 -19.952384948730469 169 -19.952384948730469 170 -19.952384948730469 171 -19.952384948730469
		 172 -19.952384948730469 173 -19.952384948730469 174 -19.952384948730469 175 -19.952384948730469;
createNode animCurveTA -n "J_ankle_R_rotateZ";
	rename -uid "1729E238-42A2-DB29-ECA3-E2AD6DB9E95C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.6714844703674316 2 -0.5761448912977305
		 3 0.58878654419116183 4 -0.88419322197123762 5 1.3115245717089761 6 16.696666384978194
		 7 79.622379656031967 8 55.479141723633383 9 45.469676971435547 10 45.469676971435547
		 11 45.469676971435547 12 47.723028097513243 13 67.760323696733849 14 9.8078285036252151
		 15 -1.1161297559738159 16 2.5199377814989825 17 13.430532782924532 18 28.354000411987286
		 19 26.872040560157814 20 14.67521812432598 21 5.1286910948793238 22 0.18801159690459379
		 23 -1.9332511004085897 24 -2.2438790798187256 25 -2.2438790798187256 26 -2.2438790798187256
		 27 -2.2438790798187256 28 -2.2438790798187256 29 -2.2438790798187256 30 -2.2438790798187256
		 31 -2.2438790798187256 32 -2.2438790798187256 33 -2.2438790798187256 34 -2.2438790798187256
		 38 -1.6714844703674316 39 -0.9938084974831799 40 0.4134091192118971 41 0.14036337256424453
		 42 -1.2220104506015717 43 1.0965962068799855 44 15.05805720159797 45 80.675434708990124
		 46 57.764543834166702 47 45.469676971435547 48 45.469676971435547 49 45.469676971435547
		 50 45.469676971435547 51 45.469676971435547 52 45.469676971435547 53 45.469676971435547
		 54 49.083504825034282 55 56.271129513542654 56 -1.1161297559738159 57 -1.9131801233202352
		 58 -2.0025031562210351 59 -1.7090032010130054 60 -1.4063419232275283 61 -1.2419463793793462
		 62 -1.2354931143706784 63 -1.5287383621284831 64 -1.9290759720965114 65 -2.1928760780987067
		 66 -2.2438790798187256 67 -2.2438790798187256 68 -2.2438790798187256 69 -2.2438790798187256
		 70 -2.2438790798187256 71 -2.2438790798187256 72 -2.2438790798187256 73 -2.2438790798187256
		 74 -2.2438790798187256 75 -2.2438790798187256 76 -2.2438790798187256 80 -1.6714844703674316
		 81 0.13301571468333048 82 3.5119208510166908 83 0.92582233702134253 84 0.067556962331614623
		 85 5.1163352126765202 86 5.9106837040865274 87 -0.02728373103154982 88 -1.6570263990370957
		 89 -2.5844053761545216 90 44.450189322286754 91 35.997777843475305 92 30.639061080682033
		 93 26.784230857145261 94 24.505579393407068 95 23.387629447642606 96 22.938421459781878
		 97 22.776727766933895 98 22.718607741089905 99 23.037682355095754 100 22.004354883002982
		 101 9.6105813790218271 102 2.948178768157959 103 4.4201592871413578 104 12.606085050111528
		 105 30.336562509561386 106 45.73013373269368 107 27.133114701782279 108 7.4296633974431314
		 109 0.43857123675576065 110 -1.5051397152791295 111 -1.6714844703674316 112 -1.6714844703674316
		 113 -1.6714844703674316 114 -1.6714844703674316 115 -1.6714844703674316 116 -1.6714844703674316
		 117 -1.6714844703674316 118 -1.6714844703674316 119 -1.6714844703674316 120 -1.6714844703674316
		 121 -1.6714844703674316 122 -1.6714844703674316 123 -1.6714844703674316 127 -1.6714844703674316
		 128 -1.085984975347678 129 0.82025437936692946 130 2.3597151771023284 131 1.1993956501275209
		 132 -0.74600899430083534 133 0.22940752676896686 134 8.5232689588050903 135 66.360075655405325
		 136 75.260658451079706 137 56.261735451075552 138 45.469676971435547 139 45.469676971435547
		 140 45.469676971435547 141 45.469676971435547 142 45.469676971435547 143 45.469676971435547
		 144 45.469676971435547 145 45.469676971435547 146 45.469676971435547 147 45.469676971435547
		 148 45.469676971435547 149 45.469676971435547 150 45.469676971435547 151 47.008898498414908
		 152 43.042345142069919 153 -1.1161297559738159 154 2.96207523947646 155 14.991630734745501
		 156 29.06662423810182 157 28.463769288517305 158 17.543774109340195 159 7.8804178478158082
		 160 2.1577574025512836 161 -0.83895899581003908 162 -2.0862265691019166 163 -2.2438790798187256
		 164 -2.2438790798187256 165 -2.2438790798187256 166 -2.2438790798187256 167 -2.2438790798187256
		 168 -2.2438790798187256 169 -2.2438790798187256 170 -2.2438790798187256 171 -2.2438790798187256
		 172 -2.2438790798187256 173 -2.2438790798187256 174 -2.2438790798187256 175 -2.2438790798187256;
createNode animCurveTA -n "J_chest_rotateX";
	rename -uid "10271FF4-4838-4A10-3719-6C83FE150E3F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.4800000190734863 2 4.4800000190734863
		 3 4.4800000190734863 4 4.4800000190734863 5 4.4800000190734863 6 4.4800000190734863
		 7 4.4800000190734863 8 4.4800000190734863 9 4.4800000190734863 10 4.4800000190734863
		 11 4.4800000190734863 12 4.4359096525378279 13 3.7752874642823642 14 2.7696029264379565
		 15 2.2400000095367432 16 2.2400000095367432 17 2.2400000095367432 18 2.2400000095367432
		 19 2.2400000095367432 20 2.2400000095367432 21 2.2400000095367432 22 2.2400000095367432
		 23 2.2400000095367432 24 2.2400000095367432 25 2.2400000095367432 26 2.2400000095367432
		 27 2.2400000095367432 28 2.2400000095367432 29 2.2400000095367432 30 2.2400000095367432
		 31 2.2400000095367432 32 2.2400000095367432 33 2.2400000095367432 34 2.2400000095367432
		 38 4.4800000190734863 39 4.4800000190734863 40 4.4800000190734863 41 4.4800000190734863
		 42 4.4800000190734863 43 4.4800000190734863 44 4.4800000190734863 45 4.4800000190734863
		 46 4.4800000190734863 47 4.3260000610351472 48 3.6265358638793552 49 2.7097290183463478
		 50 2.2400000095367432 51 2.2400000095367432 52 2.2400000095367432 53 2.2400000095367432
		 54 2.2400000095367432 55 2.2400000095367432 56 2.2400000095367432 57 2.2400000095367432
		 58 2.2400000095367432 59 2.2400000095367432 60 2.2400000095367432 61 2.2400000095367432
		 62 2.2400000095367432 63 2.2400000095367432 64 2.2400000095367432 65 2.2400000095367432
		 66 2.2400000095367432 67 2.2400000095367432 68 2.2400000095367432 69 2.2400000095367432
		 70 2.2400000095367432 71 2.2400000095367432 72 2.2400000095367432 73 2.2400000095367432
		 74 2.2400000095367432 75 2.2400000095367432 76 2.2400000095367432 80 4.4800000190734863
		 81 4.4800000190734863 82 4.4800000190734863 83 4.4800000190734863 84 4.4800000190734863
		 85 4.4800000190734863 86 4.4800000190734863 87 4.4800000190734863 88 4.4800000190734863
		 89 4.4800000190734863 90 4.4800000190734863 91 4.4800000190734863 92 4.4800000190734863
		 93 4.4800000190734863 94 4.4800000190734863 95 4.4800000190734863 96 4.1092998109250889
		 97 3.2638644808105068 98 2.5263163005693485 99 2.2400000095367432 100 2.2400000095367432
		 101 2.2400000095367432 102 2.2400000095367432 103 2.2400000095367432 104 2.2400000095367432
		 105 2.2400000095367432 106 2.2400000095367432 107 2.2400000095367432 108 2.2400000095367432
		 109 2.2400000095367432 110 2.2400000095367432 111 2.2400000095367432 112 2.2400000095367432
		 113 2.2400000095367432 114 2.2400000095367432 115 2.2400000095367432 116 2.2400000095367432
		 117 2.2400000095367432 118 2.2400000095367432 119 2.2400000095367432 120 2.2400000095367432
		 121 2.2400000095367432 122 2.2400000095367432 123 2.2400000095367432 127 4.4800000190734863
		 128 4.4800000190734863 129 4.4800000190734863 130 4.4800000190734863 131 4.4800000190734863
		 132 4.4800000190734863 133 4.4185858898543939 134 4.100074798681308 135 3.5329955595372655
		 136 2.8982206905824612 137 2.3987714894815375 138 2.2400000095367432 139 2.2400000095367432
		 140 2.2400000095367432 141 2.2400000095367432 142 2.2400000095367432 143 2.2400000095367432
		 144 2.2400000095367432 145 2.2400000095367432 146 2.2400000095367432 147 2.2400000095367432
		 148 2.2400000095367432 149 2.2400000095367432 150 2.2400000095367432 151 2.2400000095367432
		 152 2.2400000095367432 153 2.2400000095367432 154 2.2400000095367432 155 2.2400000095367432
		 156 2.2400000095367432 157 2.2400000095367432 158 2.2400000095367432 159 2.2400000095367432
		 160 2.2400000095367432 161 2.2400000095367432 162 2.2400000095367432 163 2.2400000095367432
		 164 2.2400000095367432 165 2.2400000095367432 166 2.2400000095367432 167 2.2400000095367432
		 168 2.2400000095367432 169 2.2400000095367432 170 2.2400000095367432 171 2.2400000095367432
		 172 2.2400000095367432 173 2.2400000095367432 174 2.2400000095367432 175 2.2400000095367432;
createNode animCurveTA -n "J_clavicle_L_rotateY";
	rename -uid "155BD258-493B-A476-7EBF-86BAFB972133";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.95379972457885731 2 -0.90338185846724439
		 3 -0.75429195281939565 4 -0.50713104398734199 5 -0.15000252023142602 6 0.3341292100776897
		 7 0.88132014110782075 8 1.3723127355575437 9 1.7175413970951776 10 1.914125271360233
		 11 2.0294023134245158 12 2.1314189818659628 13 2.2319208768222998 14 2.3001197054690241
		 15 2.3266539573669434 16 1.7951419477687893 17 0.8651993695339304 18 0.41578663033246899
		 19 0.80723086533529043 20 1.6578715481618238 21 2.7561370819736912 22 3.8083437310679007
		 23 4.5548515350234773 24 4.7124385833740234 25 4.7124385833740234 26 4.7124385833740234
		 27 4.7124385833740234 28 4.7124385833740234 29 4.7124385833740234 30 4.7124385833740234
		 31 4.7124385833740234 32 4.7124385833740234 33 4.7124385833740234 34 4.7124385833740234
		 38 -1.2520227432250977 39 -2.2181183260310249 40 -2.9592943816590447 41 -3.4636107778549321
		 42 -3.7222910047372171 43 -3.6804169904812682 44 -3.2442222861931191 45 -2.5089261893577408
		 46 -1.6857106385933278 47 -0.95076903104780386 48 -0.22828764802296475 49 0.47424086498271129
		 50 1.0514884344112427 51 1.4938628356838248 52 1.8418012967928856 53 2.0538600158691374
		 54 1.9552584248002616 55 1.1521991997101793 56 0.38820406794548035 57 0.7146631820603615
		 58 1.4491903127324401 59 2.3168950098555481 60 2.9749820099487008 61 3.4312351564169075
		 62 3.8698894811422924 63 4.2452848050569978 64 4.5341992230378931 65 4.6850847069736634
		 66 4.7124385833740234 67 4.7124385833740234 68 4.7124385833740234 69 4.7124385833740234
		 70 4.7124385833740234 71 4.7124385833740234 72 4.7124385833740234 73 4.7124385833740234
		 74 4.7124385833740234 75 4.7124385833740234 76 4.7124385833740234 80 1.1337617635726929
		 81 0.45575179709434488 82 -0.36791916094001686 83 -1.0009787992844255 84 -1.202889073936712
		 85 -1.1865506965180441 86 -1.1243129621702093 87 -0.97713045249484332 88 -0.59555342111385479
		 89 0.4366612865226443 90 1.7301120103916352 91 2.37985018491745 92 2.3722384856024972
		 93 2.3398333798923669 94 2.2661941848312082 95 2.1371295500227334 96 1.8633298732983945
		 97 1.4728744390110178 98 1.1648246784287268 99 1.184016918022214 100 1.943879721934054
		 101 3.0601630522807524 102 3.668657779693604 103 3.668657779693604 104 3.668657779693604
		 105 3.659512410124345 106 3.5265753810299261 107 3.237736880504658 108 2.8619875576195057
		 109 2.4984804328996293 110 2.2381386545977651 111 2.1775424480438232 112 2.1775424480438232
		 113 2.1775424480438232 114 2.1775424480438232 115 2.1775424480438232 116 2.1775424480438232
		 117 2.1775424480438232 118 2.1775424480438232 119 2.1775424480438232 120 2.1775424480438232
		 121 2.1775424480438232 122 2.1775424480438232 123 2.1775424480438232 127 -1.8484688997268677
		 128 -1.8343684970900713 129 -1.7873804351391995 130 -1.6993769582444642 131 -1.562168112686861
		 132 -1.3669552508364395 133 -1.0971549136116749 134 -0.72654997504974783 135 -0.27165523010650194
		 136 0.2225848704406336 137 0.70603378759582858 138 1.1318097360705444 139 1.5492803804576181
		 140 1.9472237472534037 141 2.2476902309660192 142 2.3766461876809211 143 2.1073801775957945
		 144 1.5028936771651209 145 0.85857562228095863 146 0.42724986238978518 147 0.42616441775324593
		 148 0.86919951451127997 149 1.4804494669298986 150 1.9440731104776396 151 1.8834134672457827
		 152 1.1231704634301618 153 0.38820406794548035 154 1.1441390419783433 155 2.4166623339754527
		 156 2.916483993826573 157 2.8612719217553049 158 2.7405639925965009 159 2.5850815282386983
		 160 2.4197887054379619 161 2.2787155947180411 162 2.1918198379858018 163 2.1775424480438232
		 164 2.1775424480438232 165 2.1775424480438232 166 2.1775424480438232 167 2.1775424480438232
		 168 2.1775424480438232 169 2.1775424480438232 170 2.1775424480438232 171 2.1775424480438232
		 172 2.1775424480438232 173 2.1775424480438232 174 2.1775424480438232 175 2.1775424480438232;
createNode animCurveTA -n "J_clavicle_L_rotateZ";
	rename -uid "26B8298C-44A3-F506-A2CE-4B8D1CFD59BD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.8600000143051147 2 1.8600000143051147
		 3 1.8600000143051147 4 1.8600000143051147 5 1.8600000143051147 6 1.8600000143051147
		 7 1.8600000143051147 8 1.8600000143051147 9 1.8600000143051147 10 1.8600000143051147
		 11 1.8600000143051147 12 1.8713946846957743 13 2.0421252323388996 14 2.3020334113775456
		 15 2.4389035701751709 16 2.2801714757446758 17 2.0024510286523349 18 1.8600000143051147
		 19 1.8600000143051147 20 1.8600000143051147 21 1.8600000143051147 22 1.8600000143051147
		 23 1.8600000143051147 24 1.8600000143051147 25 1.8600000143051147 26 1.8600000143051147
		 27 1.8600000143051147 28 1.8600000143051147 29 1.8600000143051147 30 1.8600000143051147
		 31 1.8600000143051147 32 1.8600000143051147 33 1.8600000143051147 34 1.8600000143051147
		 38 2.0529677867889404 39 2.0313121216683365 40 1.9789488729439222 41 1.9173963189125043
		 42 1.8726399161815648 43 1.8600000143051147 44 1.8600000143051147 45 1.8600000143051147
		 46 1.8600000143051147 47 1.8600000143051147 48 1.8600000143051147 49 1.8600000143051147
		 50 1.8600000143051147 51 1.8600000143051147 52 1.8600000143051147 53 1.8600000143051147
		 54 1.8600000143051147 55 1.8600000143051147 56 1.8600000143051147 57 2.0749261099945406
		 58 2.5312838249425491 59 3.0039924221896483 60 3.2016929393321512 61 3.0688851239681174
		 62 2.789949144281072 63 2.4329758221756461 64 2.0995807990963886 65 1.8991973724079387
		 66 1.8600000143051147 67 1.8600000143051147 68 1.8600000143051147 69 1.8600000143051147
		 70 1.8600000143051147 71 1.8600000143051147 72 1.8600000143051147 73 1.8600000143051147
		 74 1.8600000143051147 75 1.8600000143051147 76 1.8600000143051147 80 1.8600000143051147
		 81 1.8600000143051147 82 1.8600000143051147 83 1.8600000143051147 84 1.8655477469267492
		 85 1.9054445215719089 86 2.0190309484645108 87 2.2463917380328038 88 2.697108736720502
		 89 3.5703151269144335 90 4.5544901409910574 91 5.0158951282501194 92 4.4717513903084454
		 93 3.4288098531620999 94 2.4106207299838425 95 1.8961166923734771 96 1.8600000143051147
		 97 1.8600000143051147 98 1.8600000143051147 99 1.9191451705568516 100 2.2551423457122826
		 101 2.7487420606329365 102 3.017807245254517 103 3.017807245254517 104 3.017807245254517
		 105 3.010706128745662 106 2.907484506583637 107 2.6832097922464206 108 2.391451569570064
		 109 2.1091988943709796 110 1.9070510457334491 111 1.8600000143051147 112 1.8600000143051147
		 113 1.8600000143051147 114 1.8600000143051147 115 1.8600000143051147 116 1.8600000143051147
		 117 1.8600000143051147 118 1.8600000143051147 119 1.8600000143051147 120 1.8600000143051147
		 121 1.8600000143051147 122 1.8600000143051147 123 1.8600000143051147 127 1.8600000143051147
		 128 1.8600000143051147 129 1.8600000143051147 130 1.8600000143051147 131 1.8600000143051147
		 132 1.8600000143051147 133 1.8600000143051147 134 1.8600000143051147 135 1.8600000143051147
		 136 1.8600000143051147 137 1.8600000143051147 138 1.8600000143051147 139 1.8600000143051147
		 140 1.8600000143051147 141 1.8600000143051147 142 1.8600000143051147 143 1.8600000143051147
		 144 1.8600000143051147 145 1.8600000143051147 146 1.8600000143051147 147 1.8600000143051147
		 148 1.8600000143051147 149 1.8600000143051147 150 1.8600000143051147 151 1.8600000143051147
		 152 1.8600000143051147 153 1.8600000143051147 154 2.2628165195651251 155 2.9409086201762746
		 156 3.1987880916980655 157 3.0987570768850228 158 2.8800627058631862 159 2.5983646895204262
		 160 2.2988932266861659 161 2.0433020462194538 162 1.8858670387280243 163 1.8600000143051147
		 164 1.8600000143051147 165 1.8600000143051147 166 1.8600000143051147 167 1.8600000143051147
		 168 1.8600000143051147 169 1.8600000143051147 170 1.8600000143051147 171 1.8600000143051147
		 172 1.8600000143051147 173 1.8600000143051147 174 1.8600000143051147 175 1.8600000143051147;
createNode animCurveTA -n "J_clavicle_R_rotateY";
	rename -uid "F70F359D-47AD-ACA3-850D-D8ABF5CD2875";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.95379972457885731 2 0.59340825084885518
		 3 -0.17946959000843737 4 -0.85079767731785771 5 -0.94043782897422012 6 -0.48680337864638823
		 7 0.1726594245616295 8 0.6518670301437306 9 0.64171267883246985 10 0.12132583051703855
		 11 -0.60045267950500725 12 -1.1919266570085845 13 -1.6551720889168042 14 -2.0218761704454611
		 15 -2.1775424480438232 16 -2.1775424480438232 17 -2.1775424480438232 18 -2.1775424480438232
		 19 -2.1775424480438232 20 -2.1775424480438232 21 -2.1775424480438232 22 -2.1775424480438232
		 23 -2.1775424480438232 24 -2.1775424480438232 25 -2.1775424480438232 26 -2.1775424480438232
		 27 -2.1775424480438232 28 -2.1775424480438232 29 -2.1775424480438232 30 -2.1775424480438232
		 31 -2.1775424480438232 32 -2.1775424480438232 33 -2.1775424480438232 34 -2.1775424480438232
		 38 0.95379972457885731 39 1.0785063011491174 40 1.154260165861269 41 1.1913608765602119
		 42 1.2030448760787646 43 1.1022416622307756 44 0.67038514179333586 45 -0.022920073215644918
		 46 -0.70941535902691388 47 -1.1639269971847612 48 -1.4165724110320574 49 -1.5477174288609246
		 50 -1.5868041906626427 51 -1.4806792849825443 52 -1.2825877981218259 53 -1.1156819653511079
		 54 -1.1742497037754636 55 -1.7648156593873336 56 -2.3266539573669434 57 -1.8046907070054368
		 58 -0.69639322365019851 59 0.45161350314792648 60 0.93274553241434466 61 0.62487287898238464
		 62 -0.02175142652681588 63 -0.84928022572093653 64 -1.6221503703874181 65 -2.0866758158939804
		 66 -2.1775424480438232 67 -2.1775424480438232 68 -2.1775424480438232 69 -2.1775424480438232
		 70 -2.1775424480438232 71 -2.1775424480438232 72 -2.1775424480438232 73 -2.1775424480438232
		 74 -2.1775424480438232 75 -2.1775424480438232 76 -2.1775424480438232 80 -1.1337617635726929
		 81 -1.0841751263830928 82 -1.0594226034560372 83 -1.0512248497202892 84 -1.0733020782413951
		 85 -1.1853630878230954 86 -1.3670336778565821 87 -1.5331788431746609 88 -1.4691720400995563
		 89 -0.67230062969624393 90 0.48894703263580547 91 1.0829899936914422 92 0.62261597906429933
		 93 -0.25976644215425543 94 -1.121207209358329 95 -1.5565042331074388 96 -1.587060809135437
		 97 -1.587060809135437 98 -1.587060809135437 99 -1.608867709166339 100 -1.738943768628695
		 101 -1.9642821299320206 102 -2.1775424480438232 103 -2.4858600568345657 104 -2.7910098044266052
		 105 -2.9185275056532447 106 -2.8520588744389146 107 -2.7076396867430121 108 -2.5197650330007888
		 109 -2.3380114807944712 110 -2.2078404321115048 111 -2.1775424480438232 112 -2.1775424480438232
		 113 -2.1775424480438232 114 -2.1775424480438232 115 -2.1775424480438232 116 -2.1775424480438232
		 117 -2.1775424480438232 118 -2.1775424480438232 119 -2.1775424480438232 120 -2.1775424480438232
		 121 -2.1775424480438232 122 -2.1775424480438232 123 -2.1775424480438232 127 0.95379972457885731
		 128 1.3936357202876852 129 1.7415743531302261 130 1.9984195151603203 131 2.1681287094457988
		 132 2.2557735862219026 133 2.1866617013488616 134 1.713421065239694 135 0.87086058712716774
		 136 -0.072281531247204267 137 -0.81435830037508572 138 -1.0502592325210571 139 -1.0502592325210571
		 140 -1.0502592325210571 141 -1.0502592325210571 142 -1.0502592325210571 143 -0.76900165237380813
		 144 -0.14536250245022234 145 0.51937026154542543 146 0.96436225708110912 147 0.99067415511455303
		 148 0.57716110082727989 149 -0.13078920942842598 150 -0.97930293870255269 151 -2.0871006658610201
		 152 -3.5939930447402784 153 -4.7124385833740234 154 -3.9565034357140969 155 -2.6839803169503367
		 156 -2.1775424480438232 157 -2.1775424480438232 158 -2.1775424480438232 159 -2.1775424480438232
		 160 -2.1775424480438232 161 -2.1775424480438232 162 -2.1775424480438232 163 -2.1775424480438232
		 164 -2.1775424480438232 165 -2.1775424480438232 166 -2.1775424480438232 167 -2.1775424480438232
		 168 -2.1775424480438232 169 -2.1775424480438232 170 -2.1775424480438232 171 -2.1775424480438232
		 172 -2.1775424480438232 173 -2.1775424480438232 174 -2.1775424480438232 175 -2.1775424480438232;
createNode animCurveTA -n "J_clavicle_R_rotateZ";
	rename -uid "4E7BDA0B-4E37-D743-4216-358F8EBD2791";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.8600000143051147 2 -1.8600000143051147
		 3 -1.8600000143051147 4 -1.8600000143051147 5 -1.9004071817543564 6 -2.0673153151891084
		 7 -2.3099551114997543 8 -2.4862725620269748 9 -2.4688397828159108 10 -2.2399022781415026
		 11 -1.9714283711042522 12 -1.8600000143051147 13 -1.8600000143051147 14 -1.8600000143051147
		 15 -1.8600000143051147 16 -1.8600000143051147 17 -1.8600000143051147 18 -1.8600000143051147
		 19 -1.8600000143051147 20 -1.8600000143051147 21 -1.8600000143051147 22 -1.8600000143051147
		 23 -1.8600000143051147 24 -1.8600000143051147 25 -1.8600000143051147 26 -1.8600000143051147
		 27 -1.8600000143051147 28 -1.8600000143051147 29 -1.8600000143051147 30 -1.8600000143051147
		 31 -1.8600000143051147 32 -1.8600000143051147 33 -1.8600000143051147 34 -1.8600000143051147
		 38 -1.8600000143051147 39 -1.8600000143051147 40 -1.8600000143051147 41 -1.8600000143051147
		 42 -1.8600000143051147 43 -1.8600000143051147 44 -1.8600000143051147 45 -1.8600000143051147
		 46 -1.8600000143051147 47 -1.8600000143051147 48 -1.8600000143051147 49 -1.8600000143051147
		 50 -1.8600000143051147 51 -1.8600000143051147 52 -1.8600000143051147 53 -1.8600000143051147
		 54 -1.9162353636225093 55 -2.1840840542790634 56 -2.4389035701751709 57 -2.3467924449670932
		 58 -2.1512105769425838 59 -1.9486210924462966 60 -1.8600000143051147 61 -1.8600000143051147
		 62 -1.8600000143051147 63 -1.8600000143051147 64 -1.8600000143051147 65 -1.8600000143051147
		 66 -1.8600000143051147 67 -1.8600000143051147 68 -1.8600000143051147 69 -1.8600000143051147
		 70 -1.8600000143051147 71 -1.8600000143051147 72 -1.8600000143051147 73 -1.8600000143051147
		 74 -1.8600000143051147 75 -1.8600000143051147 76 -1.8600000143051147 80 -1.8600000143051147
		 81 -1.8600000143051147 82 -1.8600000143051147 83 -1.8600000143051147 84 -1.8600000143051147
		 85 -1.8600000143051147 86 -1.8600000143051147 87 -1.8600000143051147 88 -2.0359547448400863
		 89 -3.2253242831409223 90 -4.9585432448822235 91 -5.8451817750930752 92 -5.1580509103629852
		 93 -3.8410519005706103 94 -2.5553093840511982 95 -1.9056072082235014 96 -1.8600000143051147
		 97 -1.8600000143051147 98 -1.8600000143051147 99 -1.8600000143051147 100 -1.8600000143051147
		 101 -1.8600000143051147 102 -1.8600000143051147 103 -2.2315576225069189 104 -2.8783841138208284
		 105 -3.2024904583805061 106 -3.0820650631168029 107 -2.8204113473194785 108 -2.4800267193834391
		 109 -2.1507320877986689 110 -1.9148928801901914 111 -1.8600000143051147 112 -1.8600000143051147
		 113 -1.8600000143051147 114 -1.8600000143051147 115 -1.8600000143051147 116 -1.8600000143051147
		 117 -1.8600000143051147 118 -1.8600000143051147 119 -1.8600000143051147 120 -1.8600000143051147
		 121 -1.8600000143051147 122 -1.8600000143051147 123 -1.8600000143051147 127 -1.8600000143051147
		 128 -1.8600000143051147 129 -1.8600000143051147 130 -1.8600000143051147 131 -1.8600000143051147
		 132 -1.8600000143051147 133 -1.8600000143051147 134 -1.8600000143051147 135 -1.8600000143051147
		 136 -1.8600000143051147 137 -1.8600000143051147 138 -1.8600000143051147 139 -1.8600000143051147
		 140 -1.8600000143051147 141 -1.8600000143051147 142 -1.8600000143051147 143 -2.3847385235173197
		 144 -3.5482535234930781 145 -4.7884362898545767 146 -5.6186517564088829 147 -5.5863196008987774
		 148 -4.6138906958839296 149 -3.2722429179813903 150 -2.2546237244522769 151 -1.8600000143051147
		 152 -1.8600000143051147 153 -1.8600000143051147 154 -1.8600000143051147 155 -1.8600000143051147
		 156 -1.8600000143051147 157 -1.8600000143051147 158 -1.8600000143051147 159 -1.8600000143051147
		 160 -1.8600000143051147 161 -1.8600000143051147 162 -1.8600000143051147 163 -1.8600000143051147
		 164 -1.8600000143051147 165 -1.8600000143051147 166 -1.8600000143051147 167 -1.8600000143051147
		 168 -1.8600000143051147 169 -1.8600000143051147 170 -1.8600000143051147 171 -1.8600000143051147
		 172 -1.8600000143051147 173 -1.8600000143051147 174 -1.8600000143051147 175 -1.8600000143051147;
createNode animCurveTA -n "J_elbowCushion_L_rotateX";
	rename -uid "60FFD347-40FB-F8BA-3844-D4984F3944B5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -30.527105331420895 2 -31.439986677416336
		 3 -32.321101459989734 4 -33.023911704272663 5 -34.646985555504536 6 -37.693588144098051
		 7 -41.456782959068811 8 -44.663718017578063 9 -43.620935184762672 10 -36.01907649898358
		 11 -26.971947699176976 12 -23.124220549476419 13 -25.012876389741834 14 -27.820901447237738
		 15 -30.236917495727536 16 -31.062992837745323 17 -29.147216513478007 18 -27.968248504638666
		 19 -29.96996890912741 20 -32.93637038133096 21 -35.103238899302291 22 -35.45465522468821
		 23 -34.754131748562763 24 -34.5028076171875 25 -34.5028076171875 26 -34.5028076171875
		 27 -34.5028076171875 28 -34.5028076171875 29 -34.5028076171875 30 -34.5028076171875
		 31 -34.5028076171875 32 -34.5028076171875 33 -34.5028076171875 34 -34.5028076171875
		 38 -32.232173919677734 39 -25.353513578797696 40 -18.876370184929225 41 -12.232241191863748
		 42 -6.1145397177140666 43 -4.9827116338388331 44 -10.747510715016208 45 -18.211121534023068
		 46 -24.443321135211299 47 -28.744381637573319 48 -31.423919727885057 49 -33.204346089557795
		 50 -34.329651931944341 51 -33.809424698491661 52 -29.45044151830318 53 -23.474536819458155
		 54 -21.26534559536633 55 -24.915459464520591 56 -27.789640426635742 57 -32.786455500015414
		 58 -39.689042271821663 59 -49.324781608873707 60 -54.887508457673704 61 -53.5802575574602
		 62 -53.470964285441831 63 -51.431962490836042 64 -40.771151388396781 65 -35.510146970359678
		 66 -34.5028076171875 67 -34.5028076171875 68 -34.5028076171875 69 -34.5028076171875
		 70 -34.5028076171875 71 -34.5028076171875 72 -34.5028076171875 73 -34.5028076171875
		 74 -34.5028076171875 75 -34.5028076171875 76 -34.5028076171875 80 -50.371028900146484
		 81 -40.995749993083955 82 -31.941030960934537 83 -23.314519735355585 84 -17.845763040017037
		 85 -14.544589891583732 86 -10.989405667212166 87 -7.7143929130690463 88 -9.4465601842608358
		 89 -18.45102699225998 90 -26.894775758007857 91 -30.354036235809321 92 -29.475133894091556
		 93 -27.479696881339699 94 -24.983541019201216 95 -23.148451779674453 96 -26.565830893751844
		 97 -32.366609311103815 98 -34.418097417818451 99 -34.528457152087675 100 -33.812087610538569
		 101 -25.286135968764494 102 -15.79519557952881 103 -15.79519557952881 104 -15.79519557952881
		 105 -16.168583419754846 106 -21.093126863718147 107 -29.563573956866684 108 -37.767570956682675
		 109 -42.678744003049381 110 -43.242575735033782 111 -42.896373748779297 112 -42.896373748779297
		 113 -42.896373748779297 114 -42.896373748779297 115 -42.896373748779297 116 -42.896373748779297
		 117 -42.896373748779297 118 -42.896373748779297 119 -42.896373748779297 120 -42.896373748779297
		 121 -42.896373748779297 122 -42.896373748779297 123 -42.896373748779297 127 -14.028848648071289
		 128 -15.591528627064855 129 -18.368764166293307 130 -21.385929119813948 131 -24.072766374903384
		 132 -26.288326532039616 133 -28.086619498875724 134 -29.487174582708423 135 -30.604678748079746
		 136 -31.645664357321632 137 -32.905064816109984 138 -34.97143261387243 139 -38.841166291917823
		 140 -44.565993774413826 141 -53.913999364413357 142 -55.175784097512548 143 -54.777298651150467
		 144 -44.288965987195859 145 -38.810775376469202 146 -35.245727025124431 147 -33.549159344248196
		 148 -31.646223523373553 149 -27.429608607727705 150 -22.758910934428997 151 -21.555727073859035
		 152 -24.888558397941836 153 -27.789640426635742 154 -36.075389133476158 155 -48.976418972300998
		 156 -54.874938378673015 157 -54.207820397910638 158 -53.957951877825927 159 -54.488342432140499
		 160 -54.865435395727339 161 -46.675171662933899 162 -43.374057543358852 163 -42.896373748779297
		 164 -42.896373748779297 165 -42.896373748779297 166 -42.896373748779297 167 -42.896373748779297
		 168 -42.896373748779297 169 -42.896373748779297 170 -42.896373748779297 171 -42.896373748779297
		 172 -42.896373748779297 173 -42.896373748779297 174 -42.896373748779297 175 -42.896373748779297;
createNode animCurveTA -n "J_elbowCushion_L_rotateY";
	rename -uid "4D1ADFBB-479C-8950-202B-30BDDC6D8AAC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -13.181018829345703 2 -13.456448172121632
		 3 -13.716457573158397 4 -13.91917230048837 5 -14.370872350800223 6 -15.168270031980116
		 7 -16.052713977010903 8 -16.710316375732411 9 -16.495437067991229 10 -14.70709393472856
		 11 -12.040911069532624 12 -10.710392825382106 13 -11.377970352785907 14 -12.32461402652701
		 15 -13.092082023620605 16 -13.342927750359998 17 -12.749958133064965 18 -12.374175037384031
		 19 -13.007054079318545 20 -13.892711029428204 21 -14.497791538222296 22 -14.592910463086199
		 23 -14.403637657765628 24 -14.334799766540527 25 -14.334799766540527 26 -14.334799766540527
		 27 -14.334799766540527 28 -14.334799766540527 29 -14.334799766540527 30 -14.334799766540527
		 31 -14.334799766540527 32 -14.334799766540527 33 -14.334799766540527 34 -14.334799766540527
		 38 -13.690639495849609 39 -11.494633919094699 40 -9.0870006271836026 41 -6.2555807304381084
		 42 -3.3148750053445886 43 -2.7397848983642534 44 -5.5684190862180332 45 -8.8331973121538887
		 46 -11.171826309151845 47 -12.618018875122099 48 -13.448906066896985 49 -13.970357303942974
		 50 -14.287072887840726 51 -14.137139623825696 52 -12.823426926200789 53 -10.827626247406061
		 54 -10.014247475270526 55 -11.343075031708619 56 -12.31656551361084 57 -13.833734848659816
		 58 -15.619651640272462 59 -17.443169217961209 60 -22.288871149327377 61 -24.617800400870248
		 62 -24.811761784135044 63 -19.889778134686644 64 -15.883731510864179 65 -14.605951671922702
		 66 -14.334799766540527 67 -14.334799766540527 68 -14.334799766540527 69 -14.334799766540527
		 70 -14.334799766540527 71 -14.334799766540527 72 -14.334799766540527 73 -14.334799766540527
		 74 -14.334799766540527 75 -14.334799766540527 76 -14.334799766540527 80 -17.643764495849609
		 81 -15.939554851945898 82 -13.573927698680341 83 -10.754232900097998 84 -8.6807447051385349
		 85 -7.2992179144280254 86 -5.7066496497484005 87 -4.1411137219837748 88 -4.9457198831304341
		 89 -8.864491900422049 90 -11.999882696901892 91 -13.128007984161375 92 -12.854103767150113
		 93 -12.21131237755788 94 -11.367535064341237 95 -10.719207398415806 96 -11.908444507170737
		 97 -13.727534694331034 98 -14.311473385138576 99 -14.341228258230251 100 -14.099712004462955
		 101 -11.434857888647439 102 -7.8414978981018075 103 -7.8414978981018075 104 -7.8414978981018075
		 105 -7.9957014044663337 106 -9.938403298156647 107 -12.864584889586695 108 -15.173452957040597
		 109 -16.315451012611391 110 -16.433052554458182 111 -16.362052917480469 112 -16.362052917480469
		 113 -16.362052917480469 114 -16.362052917480469 115 -16.362052917480469 116 -16.362052917480469
		 117 -16.362052917480469 118 -16.362052917480469 119 -16.362052917480469 120 -16.362052917480469
		 121 -16.362052917480469 122 -16.362052917480469 123 -16.362052917480469 127 -7.0830173492431641
		 128 -7.7553650436912669 129 -8.8985308314885483 130 -10.068122237330773 131 -11.049093759794596
		 132 -11.816134615679211 133 -12.411471238945229 134 -12.858273854028603 135 -13.204027051175139
		 136 -13.517474838972099 137 -13.885303810609845 138 -14.457591849676222 139 -15.436719142539101
		 140 -16.663239669799754 141 -19.846459421486262 142 -21.752192571846024 143 -19.944392443725096
		 144 -16.618000517301027 145 -15.432288582231747 146 -14.532364288130569 147 -14.068375803061885
		 148 -13.508697820631836 149 -12.166687415757975 150 -10.566355085486133 151 -10.121520215810097
		 152 -11.332168982074368 153 -12.31656551361084 154 -14.705054725538327 155 -17.39537375182849
		 156 -22.318838347799929 157 -23.537236998427449 158 -23.977632012031513 159 -23.029560888097397
		 160 -19.878561193456246 161 -17.067415993736702 162 -16.459549967739861 163 -16.362052917480469
		 164 -16.362052917480469 165 -16.362052917480469 166 -16.362052917480469 167 -16.362052917480469
		 168 -16.362052917480469 169 -16.362052917480469 170 -16.362052917480469 171 -16.362052917480469
		 172 -16.362052917480469 173 -16.362052917480469 174 -16.362052917480469 175 -16.362052917480469;
createNode animCurveTA -n "J_elbowCushion_L_rotateZ";
	rename -uid "DBD8F2AB-491C-3A4C-622A-77BB59F659A7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -19.354150772094727 2 -20.052928426262476
		 3 -20.7354513668576 4 -21.286490533261087 5 -22.583193215053164 6 -25.094805034143615
		 7 -28.362264608543835 8 -31.316165969848569 9 -30.357791329464213 10 -23.752403638179537
		 11 -16.72131116475374 12 -13.987173940736438 13 -15.312260807684446 14 -17.335345716593203
		 15 -19.133893966674805 16 -19.764043257747385 17 -18.317549018528982 18 -17.441522499084471
		 19 -18.935518599281533 20 -21.219620585750562 21 -22.947744134530705 22 -23.232507467191244
		 23 -22.66434591319285 24 -22.461923599243164 25 -22.461923599243164 26 -22.461923599243164
		 27 -22.461923599243164 28 -22.461923599243164 29 -22.461923599243164 30 -22.461923599243164
		 31 -22.461923599243164 32 -22.461923599243164 33 -22.461923599243164 34 -22.461923599243164
		 38 -20.665971755981445 39 -15.555125369678558 40 -11.133915594830823 41 -6.9385002231596316
		 42 -3.3397055007815788 43 -2.6963793526464506 44 -6.0453042710486145 45 -10.687646213479539
		 46 -14.918271120279929 47 -18.022739639282285 48 -20.044327308562387 49 -21.429186029915968
		 50 -22.322915376436139 51 -21.914767688118815 52 -18.571862728861493 53 -14.239829540252785
		 54 -12.725076477926629 55 -15.244484060316502 56 -17.309684753417969 57 -21.125313166978263
		 58 -26.857613488070804 59 -36.035010757543823 60 -44.599787194631531 61 -44.67936320320441
		 62 -44.686121944537774 63 -39.729840260364661 64 -27.78198889529196 65 -23.280511769883514
		 66 -22.461923599243164 67 -22.461923599243164 68 -22.461923599243164 69 -22.461923599243164
		 70 -22.461923599243164 71 -22.461923599243164 72 -22.461923599243164 73 -22.461923599243164
		 74 -22.461923599243164 75 -22.461923599243164 76 -22.461923599243164 80 -37.023792266845703
		 81 -27.969273159540194 82 -20.481206271716548 83 -14.145263338153738 84 -10.454620275023798
		 85 -8.3502326988630475 86 -6.1715600293874902 87 -4.2401059036595488 88 -5.2793523024467488
		 89 -10.904919433228686 90 -16.682368233559149 91 -19.222747325897217 92 -18.561638448398938
		 93 -17.087434486298356 94 -15.291709026927398 95 -14.0038951840972 96 -16.422996610614
		 97 -20.774091374022618 98 -22.393884942576999 99 -22.483487534270001 100 -21.97006094940685
		 101 -15.545751390343533 102 -9.1309719085693359 103 -9.1309719085693359 104 -9.1309719085693359
		 105 -9.370726096459828 106 -12.619013666042335 107 -18.651380513394795 108 -25.178482262042102
		 109 -29.465574291229256 110 -29.98118892537007 111 -29.662387847900387 112 -29.662387847900387
		 113 -29.662387847900387 114 -29.662387847900387 115 -29.662387847900387 116 -29.662387847900387
		 117 -29.662387847900387 118 -29.662387847900387 119 -29.662387847900387 120 -29.662387847900387
		 121 -29.662387847900387 122 -29.662387847900387 123 -29.662387847900387 127 -8.0220165252685547
		 128 -9.0019793792112122 129 -10.78877328787924 130 -12.797842188986344 131 -14.648824170996889
		 132 -16.221417688667444 133 -17.530008952329794 134 -18.570161198726296 135 -19.41405847405904
		 136 -20.211779206480319 137 -21.19272089353629 138 -22.847929662647772 139 -26.093313344887108
		 140 -31.276521728515398 141 -42.251982287617743 142 -44.587564978132441 143 -43.223494674682819
		 144 -30.999280597941482 145 -26.061997501303637 146 -23.069313464137924 147 -21.701627150178744
		 148 -20.224605364351888 149 -17.085110053547826 150 -13.74678357772088 151 -12.923790531230511
		 152 -15.227238139900207 153 -17.309684753417969 154 -23.823868010493431 155 -35.667229971928002
		 156 -44.598813514985189 157 -44.632352634350468 158 -44.648615439708536 159 -44.617175876486058
		 160 -43.035863196703694 161 -33.27286376398429 162 -30.103120934771866 163 -29.662387847900387
		 164 -29.662387847900387 165 -29.662387847900387 166 -29.662387847900387 167 -29.662387847900387
		 168 -29.662387847900387 169 -29.662387847900387 170 -29.662387847900387 171 -29.662387847900387
		 172 -29.662387847900387 173 -29.662387847900387 174 -29.662387847900387 175 -29.662387847900387;
createNode animCurveTA -n "J_elbowCushion_R_rotateX";
	rename -uid "CA68FACC-47B5-ADB6-A911-7A9B8E1F572D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -30.527105331420895 2 -32.453222881914009
		 3 -36.045716894830932 4 -38.178717333759586 5 -37.698271585955872 6 -35.977151528767152
		 7 -32.39919946338518 8 -28.113426651001081 9 -26.263214911901233 10 -27.125268933505446
		 11 -29.004043406369743 12 -31.123899501314057 13 -36.81231233167636 14 -42.084472908759601
		 15 -42.896373748779297 16 -42.896373748779297 17 -42.896373748779297 18 -42.896373748779297
		 19 -42.896373748779297 20 -42.896373748779297 21 -42.896373748779297 22 -42.896373748779297
		 23 -42.896373748779297 24 -42.896373748779297 25 -42.896373748779297 26 -42.896373748779297
		 27 -42.896373748779297 28 -42.896373748779297 29 -42.896373748779297 30 -42.896373748779297
		 31 -42.896373748779297 32 -42.896373748779297 33 -42.896373748779297 34 -42.896373748779297
		 38 -30.527105331420895 39 -29.668329588549476 40 -28.980246104869718 41 -28.386176338195781
		 42 -27.850291722297673 43 -28.005626350185487 44 -30.131637203090172 45 -33.610603024852473
		 46 -36.826300265469591 47 -39.077453002929744 48 -41.115019003148042 49 -41.505540620112896
		 50 -40.835048905826739 51 -40.329442324385433 52 -38.264709779492705 53 -35.591679077148498
		 54 -34.605138941278277 55 -35.087294748258003 56 -30.236917495727536 57 -32.662621067176786
		 58 -33.923114815731438 59 -29.686133051769954 60 -26.019778766575282 61 -27.643172919331853
		 62 -31.308905434709278 63 -35.796834278948431 64 -39.893041609112203 65 -42.394417251883702
		 66 -42.896373748779297 67 -42.896373748779297 68 -42.896373748779297 69 -42.896373748779297
		 70 -42.896373748779297 71 -42.896373748779297 72 -42.896373748779297 73 -42.896373748779297
		 74 -42.896373748779297 75 -42.896373748779297 76 -42.896373748779297 80 -50.371028900146484
		 81 -47.194760471695815 82 -43.171654769420634 83 -39.694957089975517 84 -38.476846705183696
		 85 -39.891200930556479 86 -42.707761254472771 87 -45.321909235934818 88 -44.618987437060206
		 89 -37.75049974436682 90 -28.611532176360676 91 -23.70650272369387 92 -27.938289480229631
		 93 -35.253978455679658 94 -41.980012437789775 95 -45.518478602180771 96 -44.84689151139483
		 97 -42.937052104586648 98 -41.40614095819241 99 -41.199421750425486 100 -42.818424677021625
		 101 -43.428172287486838 102 -42.896373748779297 103 -50.315168419799157 104 -54.610612893967414
		 105 -55.01360747286251 106 -54.761071787289204 107 -54.645314792522768 108 -55.393189081597491
		 109 -49.006709456554049 110 -43.842690929912429 111 -42.896373748779297 112 -42.896373748779297
		 113 -42.896373748779297 114 -42.896373748779297 115 -42.896373748779297 116 -42.896373748779297
		 117 -42.896373748779297 118 -42.896373748779297 119 -42.896373748779297 120 -42.896373748779297
		 121 -42.896373748779297 122 -42.896373748779297 123 -42.896373748779297 127 -30.527105331420895
		 128 -28.123931285060038 129 -26.240908748447577 130 -24.869025643828795 131 -23.984622882286729
		 132 -23.547707046560685 133 -23.912058239125113 134 -26.159592642595918 135 -29.550190431886922
		 136 -32.440430383682326 137 -33.993795529287688 138 -34.329921722412109 139 -34.329921722412109
		 140 -34.329921722412109 141 -34.329921722412109 142 -34.329921722412109 143 -34.635832813944148
		 144 -32.678309226788706 145 -27.034536180851571 146 -21.313584635055697 147 -20.2970006907425
		 148 -24.239846486300763 149 -30.285348743212406 150 -36.653486768357197 151 -41.368403278381564
		 152 -41.493857045605111 153 -34.5028076171875 154 -38.375553941499668 155 -42.540489671577433
		 156 -42.896373748779297 157 -42.896373748779297 158 -42.896373748779297 159 -42.896373748779297
		 160 -42.896373748779297 161 -42.896373748779297 162 -42.896373748779297 163 -42.896373748779297
		 164 -42.896373748779297 165 -42.896373748779297 166 -42.896373748779297 167 -42.896373748779297
		 168 -42.896373748779297 169 -42.896373748779297 170 -42.896373748779297 171 -42.896373748779297
		 172 -42.896373748779297 173 -42.896373748779297 174 -42.896373748779297 175 -42.896373748779297;
createNode animCurveTA -n "J_elbowCushion_R_rotateY";
	rename -uid "3C652B8B-4E11-98A9-5E54-61AF115F68A3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 13.181018829345703 2 13.75235781546353
		 3 14.745842639103216 4 15.292743915248082 5 15.172600238910732 6 14.730379428735795
		 7 13.735151437640154 8 12.415883712768586 9 11.809673836082831 10 12.097308109114774
		 11 12.706792658182232 12 13.354004059820785 13 14.934979058401895 14 16.191120840471619
		 15 16.362052917480469 16 16.362052917480469 17 16.362052917480469 18 16.362052917480469
		 19 16.362052917480469 20 16.362052917480469 21 16.362052917480469 22 16.362052917480469
		 23 16.362052917480469 24 16.362052917480469 25 16.362052917480469 26 16.362052917480469
		 27 16.362052917480469 28 16.362052917480469 29 16.362052917480469 30 16.362052917480469
		 31 16.362052917480469 32 16.362052917480469 33 16.362052917480469 34 16.362052917480469
		 38 13.181018829345703 39 12.915913731602584 40 12.699439733832872 41 12.509647350311273
		 42 12.336177930990859 43 12.386294994165699 44 13.055814146747434 45 14.08582839457193
		 46 14.950383175133865 47 15.507474784851087 48 15.977808487500475 49 16.066218899678212
		 50 15.91773169131506 51 15.801959654982012 52 15.308701306531182 53 14.627858963012713
		 54 14.361679265479657 55 14.481886292097633 56 13.092082023620605 57 13.811860470204103
		 58 14.172499469486224 59 12.909504000714811 60 11.727076446550221 61 12.264824313728207
		 62 13.416536522506936 63 14.675255138151492 64 15.699450311387098 65 16.256693654619912
		 66 16.362052917480469 67 16.362052917480469 68 16.362052917480469 69 16.362052917480469
		 70 16.362052917480469 71 16.362052917480469 72 16.362052917480469 73 16.362052917480469
		 74 16.362052917480469 75 16.362052917480469 76 16.362052917480469 80 17.643764495849609
		 81 17.162937667870985 82 16.41236194139719 83 15.653760776130506 84 15.365581409334327
		 85 15.698604412665983 86 16.318578481009212 87 16.836977086164509 88 16.689441169286283
		 89 15.133780099096393 90 12.549563980135348 91 10.91940641403199 92 12.338736921005511
		 93 14.50122477319692 94 16.146250708144979 95 16.870667049926173 96 16.747844336332907
		 97 16.369229511703765 98 16.044156998312396 99 15.996617814261899 100 16.345510378694854
		 101 16.470565122763315 102 16.362052917480469 103 19.022791543444903 104 22.771848550287217
		 105 22.032403880382077 106 22.49844442168305 107 22.709579616168725 108 21.308121375434254
		 109 17.427517129677486 110 16.5521752991644 111 16.362052917480469 112 16.362052917480469
		 113 16.362052917480469 114 16.362052917480469 115 16.362052917480469 116 16.362052917480469
		 117 16.362052917480469 118 16.362052917480469 119 16.362052917480469 120 16.362052917480469
		 121 16.362052917480469 122 16.362052917480469 123 16.362052917480469 127 13.181018829345703
		 128 12.425085646347078 129 11.80208243934276 130 11.331027484430756 131 11.019775624121134
		 132 10.863822750163724 133 10.992620666323081 134 11.767106704452388 135 12.871668566548136
		 136 13.748977243627843 137 14.193822531967747 138 14.287147521972656 139 14.287147521972656
		 140 14.287147521972656 141 14.287147521972656 142 14.287147521972656 143 14.37093643730028
		 144 13.806063508588464 145 12.032772473181241 146 10.030370522953989 147 9.6497657127583398
		 148 11.079217240946608 149 13.063078309201448 150 14.867457814304094 151 16.033021966148784
		 152 16.027335340487724 153 14.334799766540527 154 15.325627296631849 155 16.28585427692148
		 156 16.362052917480469 157 16.362052917480469 158 16.362052917480469 159 16.362052917480469
		 160 16.362052917480469 161 16.362052917480469 162 16.362052917480469 163 16.362052917480469
		 164 16.362052917480469 165 16.362052917480469 166 16.362052917480469 167 16.362052917480469
		 168 16.362052917480469 169 16.362052917480469 170 16.362052917480469 171 16.362052917480469
		 172 16.362052917480469 173 16.362052917480469 174 16.362052917480469 175 16.362052917480469;
createNode animCurveTA -n "J_elbowCushion_R_rotateZ";
	rename -uid "EE3797F5-4F66-7914-C7D6-109FA55BE0D7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 19.354150772094727 2 20.842279613572732
		 3 23.722493820214723 4 25.498638211332217 5 25.09370120884606 6 23.662030906421776
		 7 20.801955497847029 8 17.555042160034251 9 16.200928839764632 10 16.825439242608702
		 11 18.207954104457592 12 19.821144436067534 13 24.373512070519478 14 28.922795393603181
		 15 29.662387847900387 16 29.662387847900387 17 29.662387847900387 18 29.662387847900387
		 19 29.662387847900387 20 29.662387847900387 21 29.662387847900387 22 29.662387847900387
		 23 29.662387847900387 24 29.662387847900387 25 29.662387847900387 26 29.662387847900387
		 27 29.662387847900387 28 29.662387847900387 29 29.662387847900387 30 29.662387847900387
		 31 29.662387847900387 32 29.662387847900387 33 29.662387847900387 34 29.662387847900387
		 38 19.354150772094727 39 18.704869874929894 40 18.189979440367953 41 17.749163970947247
		 42 17.35439073912303 43 17.469028696995196 44 19.059250893573463 45 21.750168380114463
		 46 24.365487087309823 47 26.272764358520554 48 28.056101139243818 49 28.40084412491564
		 50 27.803158639771592 51 27.3590620890078 52 25.580163457325408 53 23.346825027465872
		 54 22.546090347951782 55 22.951839626049818 56 19.133893966674805 57 21.007723848417434
		 58 22.000284089896148 59 18.734384296743148 60 16.026211803210813 61 17.207131780488218
		 62 19.953059543664963 63 23.525795175880784 64 26.980136684337534 65 29.204559253137926
		 66 29.662387847900387 67 29.662387847900387 68 29.662387847900387 69 29.662387847900387
		 70 29.662387847900387 71 29.662387847900387 72 29.662387847900387 73 29.662387847900387
		 74 29.662387847900387 75 29.662387847900387 76 29.662387847900387 80 37.023792266845703
		 81 33.771790465542935 82 29.926972368240367 83 26.806766405308274 84 25.752734199407161
		 85 26.979314789434685 86 29.497341141173614 87 31.937671947576558 88 31.296669653848021
		 89 25.222844571695198 90 17.958997712384186 91 14.392138767242447 92 17.452339475274091
		 93 23.127109009004695 94 28.868021795333789 95 32.131102051834766 96 31.484829923011784
		 97 29.701955899170464 98 28.312326083588776 99 28.131187625787703 100 29.591625095021946
		 101 30.153100867612018 102 29.662387847900387 103 37.990275264389844 104 44.643437476067319
		 105 44.617116733813774 106 44.633069400480814 107 44.64088581666168 108 44.59778540514278
		 109 35.646149909661702 110 30.541117187607082 111 29.662387847900387 112 29.662387847900387
		 113 29.662387847900387 114 29.662387847900387 115 29.662387847900387 116 29.662387847900387
		 117 29.662387847900387 118 29.662387847900387 119 29.662387847900387 120 29.662387847900387
		 121 29.662387847900387 122 29.662387847900387 123 29.662387847900387 127 19.354150772094727
		 128 17.555566449369596 129 16.184944464686435 130 15.206820690226404 131 14.58491929869791
		 132 14.280121298645625 133 14.535688489306571 134 16.135308246794153 135 18.625625827816165
		 136 20.83165620129455 137 22.054302515971415 138 22.323131561279297 139 22.323131561279297
		 140 22.323131561279297 141 22.323131561279297 142 22.323131561279297 143 22.569510009016319
		 144 21.034265041479507 145 16.800411416064431 146 12.759480000644251 147 12.069057900275556
		 148 14.798464579494579 149 19.229827796218302 150 24.283893772762308 151 28.283637885784547
		 152 28.452300352712921 153 22.461923599243164 154 25.691747533365209 155 29.340467505529652
		 156 29.662387847900387 157 29.662387847900387 158 29.662387847900387 159 29.662387847900387
		 160 29.662387847900387 161 29.662387847900387 162 29.662387847900387 163 29.662387847900387
		 164 29.662387847900387 165 29.662387847900387 166 29.662387847900387 167 29.662387847900387
		 168 29.662387847900387 169 29.662387847900387 170 29.662387847900387 171 29.662387847900387
		 172 29.662387847900387 173 29.662387847900387 174 29.662387847900387 175 29.662387847900387;
createNode animCurveTA -n "J_elbow_L_rotateX";
	rename -uid "C76B5B2C-4C3C-3DEE-CB99-80AD412E1035";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -58.698646545410156 2 -60.74062962439482
		 3 -63.259657019660857 4 -65.809994064235212 5 -70.265381209589535 6 -77.355501127168225
		 7 -85.532526866210262 8 -92.171501159667841 9 -89.813485944603272 10 -74.136771562987803
		 11 -55.593106084582061 12 -46.945223610428577 13 -49.329577787133474 14 -53.836671681996556
		 15 -58.144504547119141 16 -59.903775349137632 17 -56.768248129197978 18 -55.319635360717761
		 19 -60.114889671575732 20 -66.831280661096173 21 -71.974921508085103 22 -73.45011092944813
		 23 -72.621211279811618 24 -72.318389892578125 25 -72.137467754935855 26 -71.616523221935054
		 27 -70.818389892578125 28 -69.839334425578912 29 -68.797445359577338 30 -67.818389892578125
		 31 -67.020256563221196 32 -66.499312030220395 33 -66.318389892578125 34 -66.318389892578125
		 38 -61.959720611572273 39 -49.027878752924863 40 -37.24416059785527 41 -25.359527816771948
		 42 -14.524384182959542 43 -13.363963993904679 44 -25.505363829585772 45 -40.578038795864657
		 46 -52.938020935301466 47 -61.299712829589993 48 -66.232990708125129 49 -69.122023971854063
		 50 -70.485275191080007 51 -68.508668533143663 52 -59.129195789288111 53 -46.778068237304964
		 54 -41.785139144179524 55 -48.196049033098731 56 -53.479469299316406 57 -63.193774940420518
		 58 -77.026366949974431 59 -96.979112137052368 60 -112.52054298442798 61 -112.90291002616929
		 62 -113.81011234420987 63 -106.69366612308104 64 -84.138082989961362 65 -74.219153020845042
		 66 -72.27747380278629 67 -71.956811146197595 68 -71.350234607455349 69 -70.523476166537037
		 70 -69.566127928995115 71 -68.581933431155733 72 -67.67754541821084 73 -66.950968364388942
		 74 -66.480938167476225 75 -66.318389892578125 76 -66.318389892578125 80 -97.7015380859375
		 81 -79.054137252275737 82 -61.889243978768569 83 -46.009487848912634 84 -36.337933424449972
		 85 -30.866147924753768 86 -24.910842186539703 87 -19.413337741783682 88 -23.461656498979394
		 89 -41.248713188182606 90 -57.658425822745727 91 -64.368144416809088 92 -62.569818633408133
		 93 -58.414180965723162 94 -53.108860946765226 95 -48.905034017192953 96 -54.578921048583354
		 97 -64.791434796514665 98 -67.909166162724418 99 -67.403517546295532 100 -65.485404105210208
		 101 -48.84040902292363 102 -30.681427001953129 103 -30.828257453067668 104 -31.254376018828289
		 105 -32.628995446257754 106 -42.827702641587095 107 -59.866687493661686 108 -76.564591770432415
		 109 -86.998044635592066 110 -88.774760391995201 111 -88.516339409725305 112 -88.663169860839844
		 113 -88.516339409725305 114 -88.090220843964687 115 -87.42652561771726 116 -86.590220843964687
		 117 -85.663169860839844 118 -84.736118877715001 119 -83.899814103962441 120 -83.236118877715001
		 121 -82.810000311954383 122 -82.663169860839844 123 -82.663169860839844 127 -27.310518264770508
		 128 -30.38031937444563 129 -35.923912431629589 130 -42.066810236961871 131 -47.709907043053342
		 132 -52.560048019628908 133 -56.683700632136855 134 -60.075800642244559 135 -62.910875973467427
		 136 -65.541279403309986 137 -68.495042861258554 138 -72.880101826054243 139 -80.638524624978828
		 140 -92.004755981444831 141 -112.40320078300523 142 -116.05111797550036 143 -113.52307885875187
		 144 -90.149156670570235 145 -78.727687069365388 146 -71.113409427588294 147 -67.124080249389849
		 148 -62.778097161366659 149 -54.096871695369693 150 -44.673652890622961 151 -41.978266960976391
		 152 -48.051412238456024 153 -53.479469299316406 154 -69.517584597705138 155 -95.425678998022505
		 156 -111.37909125863317 157 -111.83991334161945 158 -112.59775441821026 159 -113.73436209503343
		 160 -112.74591523991128 161 -95.403673045191454 162 -89.311037259021958 163 -88.629662339515235
		 164 -88.629662339515235 165 -88.366076464547106 166 -87.862325476329318 167 -87.163169860839844
		 168 -86.330732662708783 169 -85.43897958008057 170 -84.567146787740654 171 -83.792700455263656
		 172 -83.184453537891855 173 -82.796451443481416 174 -82.663169860839844 175 -82.663169860839844;
createNode animCurveTA -n "J_elbow_L_rotateY";
	rename -uid "5D5D57DD-48F3-9E35-E4A3-1180970AE92C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -34.076805114746101 2 -35.089781048625511
		 3 -36.068911264623907 4 -36.851147202663711 5 -38.662578095251291 6 -42.080332251787233
		 7 -46.344140748650148 8 -50.025848785400314 9 -48.82940279683298 10 -40.211732193700215
		 11 -30.14476004790281 12 -25.899426764687743 13 -27.981969090938502 14 -31.08176922724196
		 15 -33.755107879638672 16 -34.671397512601359 17 -32.548675247231287 18 -31.244354545593254
		 19 -33.459803151627021 20 -36.754069298909641 21 -39.171769984410702 22 -39.564824355135173
		 23 -38.781188817251291 24 -38.500358581542969 25 -38.500358581542969 26 -38.500358581542969
		 27 -38.500358581542969 28 -38.500358581542969 29 -38.500358581542969 30 -38.500358581542969
		 31 -38.500358581542969 32 -38.500358581542969 33 -38.500358581542969 34 -38.500358581542969
		 38 -35.969982147216797 39 -28.357524690130145 40 -21.214196965172206 41 -13.851367263793648
		 42 -6.9927731312116848 43 -5.7142488278160339 44 -12.194416172748875 45 -20.481332687637334
		 46 -27.354346740596309 47 -32.103595886230558 48 -35.072583483209492 49 -37.052206219498075
		 50 -38.306972632181072 51 -37.727854755805652 52 -32.887571346937854 53 -26.285648727417154
		 54 -23.850408949806621 55 -27.874615092851421 56 -31.046875 57 -36.592033815665928
		 58 -44.349510374166513 59 -55.51103678873632 60 -70.646327005743018 61 -74.099852780634123
		 62 -74.387609895887763 63 -62.564649960999724 64 -45.572050695613662 65 -39.627579293688989
		 66 -38.500358581542969 67 -38.500358581542969 68 -38.500358581542969 69 -38.500358581542969
		 70 -38.500358581542969 71 -38.500358581542969 72 -38.500358581542969 73 -38.500358581542969
		 74 -38.500358581542969 75 -38.500358581542969 76 -38.500358581542969 80 -56.719474792480469
		 81 -45.823396860524596 82 -35.652594658068274 83 -26.10916513407291 84 -20.077436312383458
		 85 -16.425220550297059 86 -12.472222538099837 87 -8.8050762936533733 88 -10.738257919810454
		 89 -20.739699181966397 90 -30.060237134844371 91 -33.884935569763172 92 -32.911486901277584
		 93 -30.704909738500952 94 -27.949591706827313 95 -25.926132772248554 96 -29.695675768592864
		 97 -36.120145392417903 98 -38.405744422098408 99 -38.529216807761166 100 -37.740302626762542
		 101 -28.283174668947712 102 -17.811740875244141 103 -17.811740875244141 104 -17.811740875244141
		 105 -18.22445945869908 106 -23.65969095800617 107 -33.013283690849157 108 -42.168865639623327
		 109 -47.740377756624817 110 -48.386530842398301 111 -47.989124298095703 112 -47.989124298095703
		 113 -47.989124298095703 114 -47.989124298095703 115 -47.989124298095703 116 -47.989124298095703
		 117 -47.989124298095703 118 -47.989124298095703 119 -47.989124298095703 120 -47.989124298095703
		 121 -47.989124298095703 122 -47.989124298095703 123 -47.989124298095703 127 -15.854798316955565
		 128 -17.586327618360627 129 -20.65571109505068 130 -23.983392915904048 131 -26.945158839376511
		 132 -29.389085439875124 133 -31.375367679750077 134 -32.924752496005702 135 -34.162966600977697
		 136 -35.31825161348074 137 -36.718756018487767 138 -39.025945092814403 139 -43.381122997828612
		 140 -49.929047058105184 141 -64.882215816166891 142 -69.855834255250983 143 -65.943574463027147
		 144 -49.604064085545282 145 -43.345231178056736 146 -39.332507307169315 147 -37.436404576788114
		 148 -35.321052947978629 149 -30.653035744000508 150 -25.4967644010882 151 -24.170495965890158
		 152 -27.845071999261148 153 -31.046875 154 -40.280237749618827 155 -55.095623758660068
		 156 -70.689018122335682 157 -72.488733033929506 158 -73.142863888451828 159 -71.737788452177625
		 160 -65.686921238996121 161 -52.367167483057202 162 -48.537711046452458 163 -47.989124298095703
		 164 -47.989124298095703 165 -47.989124298095703 166 -47.989124298095703 167 -47.989124298095703
		 168 -47.989124298095703 169 -47.989124298095703 170 -47.989124298095703 171 -47.989124298095703
		 172 -47.989124298095703 173 -47.989124298095703 174 -47.989124298095703 175 -47.989124298095703;
createNode animCurveTA -n "J_elbow_L_rotateZ";
	rename -uid "5DC2691D-4F30-4308-43F8-C3815AD5594D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -30.641670227050781 2 -31.552530460124117
		 3 -32.432958379492469 4 -33.136340816123159 5 -34.765167921496165 6 -37.838394196374118
		 7 -41.672387734014265 8 -44.982956420898368 9 -43.907121030658374 10 -36.158161547993231
		 11 -27.105995274319891 12 -23.288616961678706 13 -25.161226723364358 14 -27.948548937593166
		 15 -30.352397918701172 16 -31.176323213976264 17 -29.267583175912176 18 -28.094745544433586
		 19 -30.086863770577409 20 -33.049048248688379 21 -35.223030890659381 22 -35.576465231900322
		 23 -34.871823771470254 24 -34.619300842285156 25 -34.619300842285156 26 -34.619300842285156
		 27 -34.619300842285156 28 -34.619300842285156 29 -34.619300842285156 30 -34.619300842285156
		 31 -34.619300842285156 32 -34.619300842285156 33 -34.619300842285156 34 -34.619300842285156
		 38 -32.344005584716797 39 -25.498924427394169 40 -19.075684898501379 41 -12.455070476531716
		 42 -6.2878617631197748 43 -5.1382196210076092 44 -10.965148939257084 45 -18.416697090304538
		 46 -24.59687314336006 47 -28.86736961364754 48 -31.537068478336209 49 -33.317133191848356
		 50 -34.44541166142055 51 -33.92467263511022 52 -29.572315524931359 53 -23.635905494690093
		 54 -21.446150573711044 55 -25.064695285534142 56 -27.917173385620117 57 -32.9033479569962
		 58 -39.878825534249629 59 -49.915207355363265 60 -55.614688092676218 61 -53.960963137646068
		 62 -53.823170627626467 63 -52.053056199497171 64 -40.978126682261781 65 -35.632892657275129
		 66 -34.619300842285156 67 -34.619300842285156 68 -34.619300842285156 69 -34.619300842285156
		 70 -34.619300842285156 71 -34.619300842285156 72 -34.619300842285156 73 -34.619300842285156
		 74 -34.619300842285156 75 -34.619300842285156 76 -34.619300842285156 80 -51.001827239990234
		 81 -41.204138613061552 82 -32.05860925424102 83 -23.477212665080838 84 -18.053515645863989
		 85 -14.769464214440099 86 -11.214951450790299 87 -7.9174744155942189 88 -9.6557804479986409
		 89 -18.649019349105291 90 -27.029993027108148 91 -30.469142150878902 92 -29.593822011467548
		 93 -27.60967904064772 94 -25.132112982697162 95 -23.312630840058173 96 -26.702182506079701
		 97 -32.479027318386805 98 -34.534223331331397 99 -34.645252209319551 100 -33.935864289147766
		 101 -25.432067815349086 102 -16.016214370727539 103 -16.016214370727539 104 -16.016214370727539
		 105 -16.387328809840387 106 -21.274659058826423 107 -29.685356988361121 108 -37.918003873390404
		 109 -42.927872397779616 110 -43.508890996375051 111 -43.151546478271484 112 -43.151546478271484
		 113 -43.151546478271484 114 -43.151546478271484 115 -43.151546478271484 116 -43.151546478271484
		 117 -43.151546478271484 118 -43.151546478271484 119 -43.151546478271484 120 -43.151546478271484
		 121 -43.151546478271484 122 -43.151546478271484 123 -43.151546478271484 127 -14.25654411315918
		 128 -15.813524552987641 129 -18.573497087330857 130 -21.565730041192442 131 -24.228932546638223
		 132 -26.426498262141131 133 -28.212551401212959 134 -29.605751062769446 135 -30.719144519740265
		 136 -31.757970547199278 137 -33.017295863579726 138 -35.091906847556515 139 -39.008055986676638
		 140 -44.895911804198967 141 -54.827361273626053 142 -55.993216077165521 143 -55.789938428742737
		 144 -44.603689921168332 145 -38.975782309434955 146 -35.367566122580484 147 -33.662602864340023
		 148 -31.760489882250262 149 -27.563034185433928 150 -22.926544991172307 151 -21.733970852344868
		 152 -25.038129410177653 153 -27.917173385620117 154 -36.21975894851758 155 -49.541671749420068
		 156 -55.594246027132279 157 -54.732449748220922 158 -54.41921745098692 159 -55.092041363521503
		 160 -55.781954382066012 161 -47.08825865764998 162 -43.644834191945158 163 -43.151546478271484
		 164 -43.151546478271484 165 -43.151546478271484 166 -43.151546478271484 167 -43.151546478271484
		 168 -43.151546478271484 169 -43.151546478271484 170 -43.151546478271484 171 -43.151546478271484
		 172 -43.151546478271484 173 -43.151546478271484 174 -43.151546478271484 175 -43.151546478271484;
createNode animCurveTA -n "J_elbow_R_rotateX";
	rename -uid "E415C532-4E0F-71ED-B525-278A8F1F794A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -58.698646545410156 2 -61.938929239007187
		 3 -67.600895673216101 4 -69.925396005487272 5 -66.990654639332092 6 -61.855362408443739
		 7 -53.727058602481968 8 -45.097381195068543 9 -42.021379173726388 10 -44.909635199381839
		 11 -50.291412431295747 12 -56.344112368031908 13 -69.090731676636253 14 -80.616263686790006
		 15 -82.663169860839844 16 -82.391786654376432 17 -81.610369854875245 18 -80.413169860839844
		 19 -78.944586660341031 20 -77.381753061338657 21 -75.913169860839844 22 -74.715969866804443
		 23 -73.934553067303256 24 -73.663169860839844 25 -73.934553067303256 26 -74.715969866804443
		 27 -75.913169860839844 28 -77.381753061338657 29 -78.944586660341031 30 -80.413169860839844
		 31 -81.610369854875245 32 -82.391786654376432 33 -82.663169860839844 34 -82.663169860839844
		 38 -58.698646545410156 39 -56.788027526788746 40 -54.694545040889743 41 -52.365416564941363
		 42 -49.876385877565163 43 -48.609385814971958 44 -51.194803753379482 45 -56.656395590548456
		 46 -62.074643229058367 47 -66.1750341796876 48 -70.429458206214392 49 -71.975636010902974
		 50 -71.857001896267818 51 -72.336497333658457 52 -69.87622473323043 53 -66.167247924804826
		 54 -65.463217932921793 55 -67.178821628670022 56 -58.144504547119141 57 -62.542616704922153
		 58 -64.255671962481912 59 -55.059122682653509 60 -46.717670335617683 61 -48.329972617312272
		 62 -53.885469956541208 63 -61.269879232534791 64 -68.308618802810528 65 -72.734274610218932
		 66 -73.724543995527597 67 -74.205537980410639 68 -75.115402788524023 69 -76.355540449901483
		 70 -77.791562806214344 71 -79.267854552973432 72 -80.624436572390763 73 -81.714302153123612
		 74 -82.419347448492701 75 -82.663169860839844 76 -82.663169860839844 80 -97.7015380859375
		 81 -91.060313259896375 82 -82.498721469119332 83 -74.825946143599978 84 -71.373024797812619
		 85 -72.903483483642617 86 -77.154158449584429 87 -81.111622433672153 88 -78.647530854278401
		 89 -64.345065064956913 90 -46.238308939077356 91 -36.71849575042728 92 -44.952276099401445
		 93 -59.501835644925343 94 -73.42881996314523 95 -81.506883010300058 96 -81.393213532885198
		 97 -78.885088140828728 98 -77.097177567070034 99 -77.770557354449124 100 -81.795203745241025
		 101 -83.532927826764478 102 -82.663169860839844 103 -98.506837222032885 104 -109.15398443253632
		 105 -108.38352625282592 106 -106.98732888775577 107 -105.53243008610343 108 -104.56714555688335
		 109 -87.793032781988657 110 -76.397551439585811 111 -73.883415537511652 112 -73.663169860839844
		 113 -73.883415537511652 114 -74.522593386152579 115 -75.518136225523719 116 -76.772593386152579
		 117 -78.163169860839844 118 -79.553746335527109 119 -80.808203496155983 120 -81.803746335527109
		 121 -82.442924184168035 122 -82.663169860839844 123 -82.663169860839844 127 -58.698646545410156
		 128 -53.985197028109795 129 -50.01789157054462 130 -46.794591140320051 131 -44.30280645400282
		 132 -42.512564502346216 133 -42.151229505423352 134 -45.337583985228513 135 -50.740597329294083
		 136 -55.303429662724561 137 -57.471232829318247 138 -57.501241951943371 139 -57.116555888965578
		 140 -56.985794067382812 141 -57.116555888965578 142 -57.501241951943371 143 -58.706295037455021
		 144 -55.764475657113373 145 -45.953051725666896 146 -36.131905767064836 147 -35.286378332338806
		 148 -43.829718247449136 149 -56.309751373494777 150 -69.363641524294138 151 -79.140766971677877
		 152 -79.798005399264781 153 -66.318389892578125 154 -73.618223845654569 155 -81.180478137858813
		 156 -80.968873969204139 157 -79.807204470488628 158 -78.499455281978754 159 -77.161825658036435
		 160 -75.913169860839844 161 -74.864436437605633 162 -74.108809955278957 163 -73.713431142826764
		 164 -73.713431142826764 165 -74.108809955278957 166 -74.864436437605633 167 -75.913169860839844
		 168 -77.161825658036435 169 -78.499455281978754 170 -79.807204470488614 171 -80.968873969204139
		 172 -81.88124434526182 173 -82.463247486877478 174 -82.663169860839844 175 -82.663169860839844;
createNode animCurveTA -n "J_elbow_R_rotateY";
	rename -uid "A1258D3A-4471-0BDA-A852-328026450498";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 34.076805114746101 2 36.21662488177035
		 3 40.228505510057673 4 42.625464284475164 5 42.08437185542919 6 40.15064167618749
		 7 36.156742538127638 8 31.405596130371201 9 29.361149115230766 10 30.312998519489572
		 11 32.389828656603704 12 34.741011489109212 13 41.093412181513514 14 47.059532519807611
		 15 47.989124298095703 16 47.989124298095703 17 47.989124298095703 18 47.989124298095703
		 19 47.989124298095703 20 47.989124298095703 21 47.989124298095703 22 47.989124298095703
		 23 47.989124298095703 24 47.989124298095703 25 47.989124298095703 26 47.989124298095703
		 27 47.989124298095703 28 47.989124298095703 29 47.989124298095703 30 47.989124298095703
		 31 47.989124298095703 32 47.989124298095703 33 47.989124298095703 34 47.989124298095703
		 38 34.076805114746101 39 33.125166766750567 40 32.363463805633344 41 31.706334991455059
		 42 31.113927000681567 43 31.285668686922705 44 33.639169666773746 45 37.504853032326174
		 46 41.103995966982758 47 43.641976470947327 48 45.954286144285852 49 46.398258636970901
		 50 45.634366058939968 51 45.060166248920105 52 42.724596066455291 53 39.718824996948307
		 54 38.615088866707431 55 39.157419557844328 56 33.755107879638672 57 36.449926432998723
		 58 37.85372573719544 59 33.147484880126122 60 29.092502628882691 61 30.885549553170595
		 62 34.944392453168 63 39.951272188522353 64 44.565740692907568 65 47.414235294376077
		 66 47.989124298095703 67 47.989124298095703 68 47.989124298095703 69 47.989124298095703
		 70 47.989124298095703 71 47.989124298095703 72 47.989124298095703 73 47.989124298095703
		 74 47.989124298095703 75 47.989124298095703 76 47.989124298095703 80 56.719474792480469
		 81 52.969811851472123 82 48.308372416019459 83 44.340969235394205 84 42.961949097587961
		 85 44.563894701967442 86 47.775146314611227 87 50.786054247836667 88 49.981089567132685
		 89 42.16489890072318 90 31.962125773294318 91 26.541333007812526 92 31.215535949967354
		 93 39.353217923289137 94 46.951427873040721 95 51.015519669576683 96 50.236077666963808
		 97 48.036440381549653 98 46.285039986302259 99 46.05042716616677 100 47.899950210610193
		 101 48.599872822080329 102 47.989124298095703 103 59.649337792766651 104 71.378776568503582
		 105 70.283209213237384 106 70.973107760838118 107 71.286207636765056 108 69.216154291649261
		 109 55.115173472021681 110 49.077612814462164 111 47.989124298095703 112 47.989124298095703
		 113 47.989124298095703 114 47.989124298095703 115 47.989124298095703 116 47.989124298095703
		 117 47.989124298095703 118 47.989124298095703 119 47.989124298095703 120 47.989124298095703
		 121 47.989124298095703 122 47.989124298095703 123 47.989124298095703 127 34.076805114746101
		 128 31.416380982204192 129 29.336532633081685 130 27.823044497853257 131 26.847868312019092
		 132 26.366210601376828 133 26.767926714627155 134 29.247512353339086 135 32.995655188078928
		 136 36.202199345588767 137 37.932094045147601 138 38.307273864746101 139 38.307273864746101
		 140 38.307273864746101 141 38.307273864746101 142 38.307273864746101 143 38.649093214443766
		 144 36.469855691968256 145 30.216300122035783 146 23.9032654137586 147 22.782619571963224
		 148 27.130869272163853 149 33.818359613065752 150 40.925241060947428 151 46.243474590165178
		 152 46.401702536450003 153 38.500358581542969 154 42.854255688417574 155 47.582308580755416
		 156 47.989124298095703 157 47.989124298095703 158 47.989124298095703 159 47.989124298095703
		 160 47.989124298095703 161 47.989124298095703 162 47.989124298095703 163 47.989124298095703
		 164 47.989124298095703 165 47.989124298095703 166 47.989124298095703 167 47.989124298095703
		 168 47.989124298095703 169 47.989124298095703 170 47.989124298095703 171 47.989124298095703
		 172 47.989124298095703 173 47.989124298095703 174 47.989124298095703 175 47.989124298095703;
createNode animCurveTA -n "J_elbow_R_rotateZ";
	rename -uid "1233463C-40EA-E9EE-987E-63A7E1E499DB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 30.641670227050781 2 32.565781874676148
		 3 36.173242148379842 4 38.328574063059428 5 37.842027970002576 6 36.103225532770132
		 7 32.51193638400143 8 28.239733108520603 9 26.401377278853445 10 27.257274679247228
		 11 29.124747424506825 12 31.23892024877615 13 36.95096066372723 14 42.315662861259611
		 15 43.151546478271484 16 43.151546478271484 17 43.151546478271484 18 43.151546478271484
		 19 43.151546478271484 20 43.151546478271484 21 43.151546478271484 22 43.151546478271484
		 23 43.151546478271484 24 43.151546478271484 25 43.151546478271484 26 43.151546478271484
		 27 43.151546478271484 28 43.151546478271484 29 43.151546478271484 30 43.151546478271484
		 31 43.151546478271484 32 43.151546478271484 33 43.151546478271484 34 43.151546478271484
		 38 30.641670227050781 39 29.785960359696627 40 29.101040890862347 41 28.510154685974101
		 42 27.977465206464139 43 28.131894719789621 44 30.248151160824175 45 33.724149414996674
		 46 36.960479164141447 47 39.24261611938482 48 41.321831031633941 49 41.72104883581278
		 50 41.034159283183861 51 40.517844367105226 52 38.417714355131245 53 35.714941024780337
		 54 34.722467971788795 55 35.210128117678508 56 30.352397918701172 57 32.775563696935784
		 58 34.037853211642933 59 29.806029445151776 60 26.1598120896378 61 27.772109029127719
		 62 31.421798975905855 63 35.923956211382006 64 40.073257769808585 65 42.634609319871771
		 66 43.151546478271484 67 43.151546478271484 68 43.151546478271484 69 43.151546478271484
		 70 43.151546478271484 71 43.151546478271484 72 43.151546478271484 73 43.151546478271484
		 74 43.151546478271484 75 43.151546478271484 76 43.151546478271484 80 51.001827239990234
		 81 47.630151038580067 82 43.438612119470342 83 39.871147074602028 84 38.631138434338745
		 85 40.071598712509186 86 42.959138367970766 87 45.666527920547786 88 44.942712685221835
		 89 37.914436286070107 90 28.74016091188351 91 23.865814876556417 92 28.068831224267992
		 93 35.386188373656402 94 42.218455469744704 95 45.872866265292174 96 45.171992593492739
		 97 43.194093826271242 98 41.619242899810388 99 41.40827971088644 100 43.07136294671465
		 101 43.700729127384363 102 43.151546478271484 103 50.91802468856514 104 55.413095526679044
		 105 55.893756101228746 106 55.591076224531434 107 55.453707723885167 108 56.361911637019141
		 109 49.559250373567821 110 44.130307662159446 111 43.151546478271484 112 43.151546478271484
		 113 43.151546478271484 114 43.151546478271484 115 43.151546478271484 116 43.151546478271484
		 117 43.151546478271484 118 43.151546478271484 119 43.151546478271484 120 43.151546478271484
		 121 43.151546478271484 122 43.151546478271484 123 43.151546478271484 127 30.641670227050781
		 128 28.249430106756492 129 26.379241556193641 130 25.018322779199728 131 24.141450605660086
		 132 23.708346179074972 133 24.069567809684788 134 26.299197004928001 135 29.669504314369217
		 136 32.552809425967155 137 34.108322560592576 138 34.445682525634766 139 34.445682525634766
		 140 34.445682525634766 141 34.445682525634766 142 34.445682525634766 143 34.753042716571279
		 144 32.793487136750066 145 27.170325573760799 146 21.493679919242766 147 20.486001005111174
		 148 24.395923289060516 149 30.40927573915884 150 36.799741958982679 151 41.581866335880107
		 152 41.724144355533937 153 34.619300842285156 154 38.534300683926617 155 42.785740013537797
		 156 43.151546478271484 157 43.151546478271484 158 43.151546478271484 159 43.151546478271484
		 160 43.151546478271484 161 43.151546478271484 162 43.151546478271484 163 43.151546478271484
		 164 43.151546478271484 165 43.151546478271484 166 43.151546478271484 167 43.151546478271484
		 168 43.151546478271484 169 43.151546478271484 170 43.151546478271484 171 43.151546478271484
		 172 43.151546478271484 173 43.151546478271484 174 43.151546478271484 175 43.151546478271484;
createNode animCurveTA -n "J_head_rotateX";
	rename -uid "41C101FF-467A-82F0-495C-1DA7D5318AFE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.11999999731779099 2 -0.11999999731779099
		 3 -0.11999999731779099 4 -0.11999999731779099 5 -0.11999999731779099 6 -0.11999999731779099
		 7 -0.11999999731779099 8 -0.11999999731779099 9 -0.11999999731779099 10 -0.11999999731779099
		 11 -0.11999999731779099 12 -0.040086202881016116 13 1.1572915427524724 14 2.9800945393236238
		 15 3.940000057220459 16 3.940000057220459 17 3.940000057220459 18 3.940000057220459
		 19 3.940000057220459 20 3.940000057220459 21 3.940000057220459 22 3.940000057220459
		 23 3.940000057220459 24 3.940000057220459 25 3.940000057220459 26 3.940000057220459
		 27 3.940000057220459 28 3.940000057220459 29 3.940000057220459 30 3.940000057220459
		 31 3.940000057220459 32 3.940000057220459 33 3.940000057220459 34 3.940000057220459
		 38 -0.11999999731779099 39 -0.11999999731779099 40 -0.11999999731779099 41 -0.11999999731779099
		 42 -0.11999999731779099 43 -0.11999999731779099 44 -0.11999999731779099 45 -0.11999999731779099
		 46 -0.11999999731779099 47 0.159124988913555 48 1.4269036624684535 49 3.0886159558981161
		 50 3.940000057220459 51 3.940000057220459 52 3.940000057220459 53 3.940000057220459
		 54 3.940000057220459 55 3.940000057220459 56 3.940000057220459 57 3.940000057220459
		 58 3.940000057220459 59 3.940000057220459 60 3.940000057220459 61 3.940000057220459
		 62 3.940000057220459 63 3.940000057220459 64 3.940000057220459 65 3.940000057220459
		 66 3.940000057220459 67 3.940000057220459 68 3.940000057220459 69 3.940000057220459
		 70 3.940000057220459 71 3.940000057220459 72 3.940000057220459 73 3.940000057220459
		 74 3.940000057220459 75 3.940000057220459 76 3.940000057220459 80 -0.11999999731779099
		 81 -0.11999999731779099 82 -0.11999999731779099 83 -0.11999999731779099 84 -0.11999999731779099
		 85 -0.11999999731779099 86 -0.11999999731779099 87 -0.11999999731779099 88 -0.11999999731779099
		 89 -0.11999999731779099 90 -0.11999999731779099 91 -0.11999999731779099 92 -0.11999999731779099
		 93 -0.11999999731779099 94 -0.11999999731779099 95 -0.11999999731779099 96 0.55189426069613468
		 97 2.0842454087343949 98 3.4210515603066196 99 3.940000057220459 100 3.940000057220459
		 101 3.940000057220459 102 3.940000057220459 103 3.940000057220459 104 3.940000057220459
		 105 3.940000057220459 106 3.940000057220459 107 3.940000057220459 108 3.940000057220459
		 109 3.940000057220459 110 3.940000057220459 111 3.940000057220459 112 3.940000057220459
		 113 3.940000057220459 114 3.940000057220459 115 3.940000057220459 116 3.940000057220459
		 117 3.940000057220459 118 3.940000057220459 119 3.940000057220459 120 3.940000057220459
		 121 3.940000057220459 122 3.940000057220459 123 3.940000057220459 127 -0.11999999731779099
		 128 -0.11999999731779099 129 -0.11999999731779099 130 -0.11999999731779099 131 -0.11999999731779099
		 132 -0.11999999731779099 133 -0.0086869239580374888 134 0.56861445234663455 135 1.5964454299884765
		 136 2.7469748130824216 137 3.652226863889668 138 3.940000057220459 139 3.940000057220459
		 140 3.940000057220459 141 3.940000057220459 142 3.940000057220459 143 3.940000057220459
		 144 3.940000057220459 145 3.940000057220459 146 3.940000057220459 147 3.940000057220459
		 148 3.940000057220459 149 3.940000057220459 150 3.940000057220459 151 3.940000057220459
		 152 3.940000057220459 153 3.940000057220459 154 3.940000057220459 155 3.940000057220459
		 156 3.940000057220459 157 3.940000057220459 158 3.940000057220459 159 3.940000057220459
		 160 3.940000057220459 161 3.940000057220459 162 3.940000057220459 163 3.940000057220459
		 164 3.940000057220459 165 3.940000057220459 166 3.940000057220459 167 3.940000057220459
		 168 3.940000057220459 169 3.940000057220459 170 3.940000057220459 171 3.940000057220459
		 172 3.940000057220459 173 3.940000057220459 174 3.940000057220459 175 3.940000057220459;
createNode animCurveTA -n "J_heel_fin_L_rotateX";
	rename -uid "AF012A44-461B-C761-562C-29A135220615";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -10.449999809265137 2 -10.449999809265137
		 3 -10.449999809265137 4 -10.449999809265137 5 -10.449999809265137 6 -10.449999809265137
		 7 -10.449999809265137 8 -10.449999809265137 9 -10.449999809265137 10 -10.449999809265137
		 11 -10.449999809265137 12 -10.449999809265137 13 -10.449999809265137 14 -10.449999809265137
		 15 -10.449999809265137 16 -10.449999809265137 17 -10.449999809265137 18 -10.449999809265137
		 19 -10.449999809265137 20 -10.449999809265137 21 -10.449999809265137 22 -10.449999809265137
		 23 -10.449999809265137 24 -10.449999809265137 25 -10.449999809265137 26 -10.449999809265137
		 27 -10.449999809265137 28 -10.449999809265137 29 -10.449999809265137 30 -10.449999809265137
		 31 -10.449999809265137 32 -10.449999809265137 33 -10.449999809265137 34 -10.449999809265137
		 38 -10.449999809265137 39 -10.449999809265137 40 -10.449999809265137 41 -10.449999809265137
		 42 -10.449999809265137 43 -10.449999809265137 44 -10.449999809265137 45 -10.449999809265137
		 46 -10.449999809265137 47 -10.449999809265137 48 -10.449999809265137 49 -10.449999809265137
		 50 -10.449999809265137 51 -10.449999809265137 52 -10.449999809265137 53 -10.449999809265137
		 54 -10.449999809265137 55 -10.449999809265137 56 -10.449999809265137 57 -10.449999809265137
		 58 -10.449999809265137 59 -10.449999809265137 60 -10.449999809265137 61 -10.449999809265137
		 62 -10.449999809265137 63 -10.449999809265137 64 -10.449999809265137 65 -10.449999809265137
		 66 -10.449999809265137 67 -10.449999809265137 68 -10.449999809265137 69 -10.449999809265137
		 70 -10.449999809265137 71 -10.449999809265137 72 -10.449999809265137 73 -10.449999809265137
		 74 -10.449999809265137 75 -10.449999809265137 76 -10.449999809265137 80 -10.449999809265137
		 81 -10.449999809265137 82 -10.449999809265137 83 -10.449999809265137 84 -10.449999809265137
		 85 -10.449999809265137 86 -10.449999809265137 87 -10.449999809265137 88 -10.449999809265137
		 89 -10.449999809265137 90 -10.449999809265137 91 -10.449999809265137 92 -10.449999809265137
		 93 -10.449999809265137 94 -10.449999809265137 95 -10.449999809265137 96 -10.449999809265137
		 97 -10.449999809265137 98 -10.449999809265137 99 -10.449999809265137 100 -10.449999809265137
		 101 -10.449999809265137 102 -10.449999809265137 103 -10.449999809265137 104 -10.449999809265137
		 105 -10.449999809265137 106 -10.449999809265137 107 -10.449999809265137 108 -10.449999809265137
		 109 -10.449999809265137 110 -10.449999809265137 111 -10.449999809265137 112 -10.449999809265137
		 113 -10.449999809265137 114 -10.449999809265137 115 -10.449999809265137 116 -10.449999809265137
		 117 -10.449999809265137 118 -10.449999809265137 119 -10.449999809265137 120 -10.449999809265137
		 121 -10.449999809265137 122 -10.449999809265137 123 -10.449999809265137 127 -10.449999809265137
		 128 -10.449999809265137 129 -10.449999809265137 130 -10.449999809265137 131 -10.449999809265137
		 132 -10.449999809265137 133 -10.449999809265137 134 -10.449999809265137 135 -10.449999809265137
		 136 -10.449999809265137 137 -10.449999809265137 138 -10.449999809265137 139 -10.449999809265137
		 140 -10.449999809265137 141 -10.449999809265137 142 -10.449999809265137 143 -10.449999809265137
		 144 -10.449999809265137 145 -10.449999809265137 146 -10.449999809265137 147 -10.449999809265137
		 148 -10.449999809265137 149 -10.449999809265137 150 -10.449999809265137 151 -10.449999809265137
		 152 -10.449999809265137 153 -10.449999809265137 154 -10.449999809265137 155 -10.449999809265137
		 156 -10.449999809265137 157 -10.449999809265137 158 -10.449999809265137 159 -10.449999809265137
		 160 -10.449999809265137 161 -10.449999809265137 162 -10.449999809265137 163 -10.449999809265137
		 164 -10.449999809265137 165 -10.449999809265137 166 -10.449999809265137 167 -10.449999809265137
		 168 -10.449999809265137 169 -10.449999809265137 170 -10.449999809265137 171 -10.449999809265137
		 172 -10.449999809265137 173 -10.449999809265137 174 -10.449999809265137 175 -10.449999809265137;
createNode animCurveTA -n "J_heel_fin_R_rotateX";
	rename -uid "B4E55655-4C28-DFD0-26CE-E0A51F4A5E66";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -10.449999809265137 2 -10.449999809265137
		 3 -10.449999809265137 4 -10.449999809265137 5 -10.449999809265137 6 -10.449999809265137
		 7 -10.449999809265137 8 -10.449999809265137 9 -10.449999809265137 10 -10.449999809265137
		 11 -10.449999809265137 12 -10.449999809265137 13 -10.449999809265137 14 -10.449999809265137
		 15 -10.449999809265137 16 -10.449999809265137 17 -10.449999809265137 18 -10.449999809265137
		 19 -10.449999809265137 20 -10.449999809265137 21 -10.449999809265137 22 -10.449999809265137
		 23 -10.449999809265137 24 -10.449999809265137 25 -10.449999809265137 26 -10.449999809265137
		 27 -10.449999809265137 28 -10.449999809265137 29 -10.449999809265137 30 -10.449999809265137
		 31 -10.449999809265137 32 -10.449999809265137 33 -10.449999809265137 34 -10.449999809265137
		 38 -10.449999809265137 39 -10.449999809265137 40 -10.449999809265137 41 -10.449999809265137
		 42 -10.449999809265137 43 -10.449999809265137 44 -10.449999809265137 45 -10.449999809265137
		 46 -10.449999809265137 47 -10.449999809265137 48 -10.449999809265137 49 -10.449999809265137
		 50 -10.449999809265137 51 -10.449999809265137 52 -10.449999809265137 53 -10.449999809265137
		 54 -10.449999809265137 55 -10.449999809265137 56 -10.449999809265137 57 -10.449999809265137
		 58 -10.449999809265137 59 -10.449999809265137 60 -10.449999809265137 61 -10.449999809265137
		 62 -10.449999809265137 63 -10.449999809265137 64 -10.449999809265137 65 -10.449999809265137
		 66 -10.449999809265137 67 -10.449999809265137 68 -10.449999809265137 69 -10.449999809265137
		 70 -10.449999809265137 71 -10.449999809265137 72 -10.449999809265137 73 -10.449999809265137
		 74 -10.449999809265137 75 -10.449999809265137 76 -10.449999809265137 80 -10.449999809265137
		 81 -10.449999809265137 82 -10.449999809265137 83 -10.449999809265137 84 -10.449999809265137
		 85 -10.449999809265137 86 -10.449999809265137 87 -10.449999809265137 88 -10.449999809265137
		 89 -10.449999809265137 90 -10.449999809265137 91 -10.449999809265137 92 -10.449999809265137
		 93 -10.449999809265137 94 -10.449999809265137 95 -10.449999809265137 96 -10.449999809265137
		 97 -10.449999809265137 98 -10.449999809265137 99 -10.449999809265137 100 -10.449999809265137
		 101 -10.449999809265137 102 -10.449999809265137 103 -10.449999809265137 104 -10.449999809265137
		 105 -10.449999809265137 106 -10.449999809265137 107 -10.449999809265137 108 -10.449999809265137
		 109 -10.449999809265137 110 -10.449999809265137 111 -10.449999809265137 112 -10.449999809265137
		 113 -10.449999809265137 114 -10.449999809265137 115 -10.449999809265137 116 -10.449999809265137
		 117 -10.449999809265137 118 -10.449999809265137 119 -10.449999809265137 120 -10.449999809265137
		 121 -10.449999809265137 122 -10.449999809265137 123 -10.449999809265137 127 -10.449999809265137
		 128 -10.449999809265137 129 -10.449999809265137 130 -10.449999809265137 131 -10.449999809265137
		 132 -10.449999809265137 133 -10.449999809265137 134 -10.449999809265137 135 -10.449999809265137
		 136 -10.449999809265137 137 -10.449999809265137 138 -10.449999809265137 139 -10.449999809265137
		 140 -10.449999809265137 141 -10.449999809265137 142 -10.449999809265137 143 -10.449999809265137
		 144 -10.449999809265137 145 -10.449999809265137 146 -10.449999809265137 147 -10.449999809265137
		 148 -10.449999809265137 149 -10.449999809265137 150 -10.449999809265137 151 -10.449999809265137
		 152 -10.449999809265137 153 -10.449999809265137 154 -10.449999809265137 155 -10.449999809265137
		 156 -10.449999809265137 157 -10.449999809265137 158 -10.449999809265137 159 -10.449999809265137
		 160 -10.449999809265137 161 -10.449999809265137 162 -10.449999809265137 163 -10.449999809265137
		 164 -10.449999809265137 165 -10.449999809265137 166 -10.449999809265137 167 -10.449999809265137
		 168 -10.449999809265137 169 -10.449999809265137 170 -10.449999809265137 171 -10.449999809265137
		 172 -10.449999809265137 173 -10.449999809265137 174 -10.449999809265137 175 -10.449999809265137;
createNode animCurveTA -n "J_hipCushion_L_rotateX";
	rename -uid "00BD4483-49EE-2752-76C5-24A810A8DE02";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -22.140077590942383 2 -22.140077590942383
		 3 -22.140077590942383 4 -22.140077590942383 5 -24.006808430188503 6 -31.410687640139145
		 7 -41.920709117824764 8 -49.331864471435452 9 -51.149074554443359 10 -51.149074554443359
		 11 -51.149074554443359 12 -50.915965210924291 13 -47.232687738418733 14 -40.333580025848107
		 15 -36.341842651367188 16 -36.341842651367188 17 -36.341842651367188 18 -36.271350479125978
		 19 -35.233766167455769 20 -32.735216529856736 21 -29.070400457134124 22 -25.154264560266501
		 23 -22.167659502451102 24 -21.512474060058594 25 -21.512474060058594 26 -21.512474060058594
		 27 -21.512474060058594 28 -21.512474060058594 29 -21.512474060058594 30 -21.512474060058594
		 31 -21.512474060058594 32 -21.512474060058594 33 -21.512474060058594 34 -21.512474060058594
		 38 -9.1013374328613281 39 -13.865170925263623 40 -25.071565100867673 41 -38.316097793579559
		 42 -48.088576707839877 43 -48.802296170340149 44 -33.514665083066838 45 -20.205816261966344
		 46 -15.061213503169318 47 -14.935171127319393 48 -21.355007902384109 49 -36.133507211744302
		 50 -50.515506744384766 51 -50.515506744384766 52 -50.515506744384766 53 -50.515506744384766
		 54 -49.476283430994734 55 -44.110620972127961 56 -36.341842651367188 57 -31.724679896604567
		 58 -27.296569111833776 59 -23.274775546253867 60 -21.512474060058594 61 -21.512474060058594
		 62 -21.512474060058594 63 -21.512474060058594 64 -21.512474060058594 65 -21.512474060058594
		 66 -21.512474060058594 67 -21.512474060058594 68 -21.512474060058594 69 -21.512474060058594
		 70 -21.512474060058594 71 -21.512474060058594 72 -21.512474060058594 73 -21.512474060058594
		 74 -21.512474060058594 75 -21.512474060058594 76 -21.512474060058594 80 -22.140077590942383
		 81 -27.312730938516836 82 -37.944411828858478 83 -47.59639092964396 84 -50.920760878154198
		 85 -48.569665952455416 86 -43.553561156136688 87 -38.637107127442675 88 -37.681899408009514
		 89 -42.282493453765262 90 -48.285526708442411 91 -50.63130855560302 92 -49.077401971147175
		 93 -45.451011057138516 94 -40.730243028647109 95 -36.523127039481039 96 -33.926626404467051
		 97 -32.286249983310704 98 -30.870754788406877 99 -28.927573229368026 100 -25.634840738595074
		 101 -21.373325384571409 102 -19.138938903808594 103 -24.912456382119039 104 -32.910576961880508
		 105 -36.279429100751869 106 -35.291814810173825 107 -32.843564565147659 108 -29.201617529540648
		 109 -25.274349477949581 110 -22.24465854583795 111 -21.512474060058594 112 -21.512474060058594
		 113 -21.512474060058594 114 -21.512474060058594 115 -21.512474060058594 116 -21.512474060058594
		 117 -21.512474060058594 118 -21.512474060058594 119 -21.512474060058594 120 -21.512474060058594
		 121 -21.512474060058594 122 -21.512474060058594 123 -21.512474060058594 127 -22.140077590942383
		 128 -23.131922711995244 129 -25.63609437455835 130 -28.854523439597848 131 -32.101736911310518
		 132 -35.082440252349642 133 -38.004275188575889 134 -41.453712351065832 135 -45.182998883500524
		 136 -48.373404326302754 137 -50.184173280633232 138 -50.515506744384766 139 -50.515506744384766
		 140 -50.515506744384766 141 -50.515506744384766 142 -50.515506744384766 143 -52.353138420377405
		 144 -56.163528415725281 145 -60.727864545471697 146 -64.680927964526845 147 -65.369683946200723
		 148 -62.936089921484246 149 -58.942949144125024 150 -54.159224662012328 151 -46.064645611997207
		 152 -32.470508762109915 153 -21.512474060058594 154 -26.555906643559396 155 -33.928458023976397
		 156 -36.244241381179719 157 -35.405033173958493 158 -33.385519548628551 159 -30.491703880583341
		 160 -27.070497418471572 161 -23.907140575695966 162 -21.857827211321631 163 -21.512474060058594
		 164 -21.512474060058594 165 -21.512474060058594 166 -21.512474060058594 167 -21.512474060058594
		 168 -21.512474060058594 169 -21.512474060058594 170 -21.512474060058594 171 -21.512474060058594
		 172 -21.512474060058594 173 -21.512474060058594 174 -21.512474060058594 175 -21.512474060058594;
createNode animCurveTA -n "J_hipCushion_L_rotateY";
	rename -uid "5849FEE6-42DB-0AFF-D6A3-4B9A6FEEE7FA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.1919784545898438 2 -2.1919784545898438
		 3 -2.1919784545898438 4 -2.1919784545898438 5 -2.1321377384948441 6 -1.9781819916942269
		 7 -2.7957270169577115 8 -5.2001960525512168 9 -6.1190876960754395 10 -6.1190876960754395
		 11 -6.1190876960754395 12 -5.9414249158975663 13 -3.6641116192766798 14 -2.7928529443984118
		 15 -2.9298572540283203 16 -2.9298572540283203 17 -2.9298572540283203 18 -2.9309446587562569
		 19 -2.9388978893148661 20 -2.9040934637484908 21 -2.7600516701839442 22 -2.5269262031058322
		 23 -2.3083686592424808 24 -2.2551302909851074 25 -2.2551302909851074 26 -2.2551302909851074
		 27 -2.2551302909851074 28 -2.2551302909851074 29 -2.2551302909851074 30 -2.2551302909851074
		 31 -2.2551302909851074 32 -2.2551302909851074 33 -2.2551302909851074 34 -2.2551302909851074
		 38 -0.90005582571029663 39 -0.87980528468354857 40 -0.82468364121120663 41 -2.4717559123040531
		 42 -5.2327529814243059 43 -8.5234033043102215 44 -12.341882557778259 45 -2.4348407372197229
		 46 11.01234736712264 47 11.513228321075216 48 -2.5893970842075107 49 -12.387648252345141
		 50 -6.1013374328613281 51 -6.1013374328613281 52 -6.1013374328613281 53 -6.1013374328613281
		 54 -5.5229442577305017 55 -3.1010015322955424 56 -2.9298572540283203 57 -3.076875232979758
		 58 -2.9330406702720402 59 -2.5202526923375377 60 -2.2551302909851074 61 -2.2551302909851074
		 62 -2.2551302909851074 63 -2.2551302909851074 64 -2.2551302909851074 65 -2.2551302909851074
		 66 -2.2551302909851074 67 -2.2551302909851074 68 -2.2551302909851074 69 -2.2551302909851074
		 70 -2.2551302909851074 71 -2.2551302909851074 72 -2.2551302909851074 73 -2.2551302909851074
		 74 -2.2551302909851074 75 -2.2551302909851074 76 -2.2551302909851074 80 -2.1919784545898438
		 81 -1.9901825839778795 82 -2.2828857908674571 83 -4.6943268853548235 84 -5.4810503232348955
		 85 -3.7643520289067465 86 -2.8212847285357912 87 -2.7543089739278859 88 -2.7826197861952089
		 89 -2.6284970938946528 90 -3.3146767243798836 91 -3.9098591446876387 92 -1.6764339389222693
		 93 0.3042027576035134 94 1.3842576394572197 95 1.8910329585238228 96 2.1565212699426297
		 97 2.2758431387799125 98 2.4175487343622266 99 2.6867779481581295 100 3.0218774585963026
		 101 3.2136472675913805 102 2.8379552364349365 103 0.34967440991373483 104 -2.0626250701398328
		 105 -2.944579568698396 106 -3.0446929280353454 107 -3.0446961195780098 108 -2.8853378402945542
		 109 -2.6042800708717215 110 -2.329576951565389 111 -2.2551302909851074 112 -2.2551302909851074
		 113 -2.2551302909851074 114 -2.2551302909851074 115 -2.2551302909851074 116 -2.2551302909851074
		 117 -2.2551302909851074 118 -2.2551302909851074 119 -2.2551302909851074 120 -2.2551302909851074
		 121 -2.2551302909851074 122 -2.2551302909851074 123 -2.2551302909851074 127 -2.1919784545898438
		 128 -2.3206955788427543 129 -2.593845557046671 130 -2.8387090296039745 131 -2.9480129405751727
		 132 -2.9108510703860029 133 -2.7959817029292453 134 -2.7555368782679226 135 -3.0545566355206097
		 136 -3.9650831673656501 137 -5.3989110189889118 138 -6.1013374328613281 139 -6.1013374328613281
		 140 -6.1013374328613281 141 -6.1013374328613281 142 -6.1013374328613281 143 -7.5663505373681765
		 144 -11.182338259893154 145 -14.151909245630488 146 -14.630775911578102 147 -14.46070894198353
		 148 -14.17488888447383 149 -12.501051232672493 150 -9.0342133325012757 151 -4.9643827210365385
		 152 -2.037225869361031 153 -2.2551302909851074 154 -2.6043524917212104 155 -2.9207515899433596
		 156 -2.9314616918196887 157 -2.9399486016283434 158 -2.9195233868666648 159 -2.8277309255129621
		 160 -2.6505296026160017 161 -2.4401248566213281 162 -2.2834312131400836 163 -2.2551302909851074
		 164 -2.2551302909851074 165 -2.2551302909851074 166 -2.2551302909851074 167 -2.2551302909851074
		 168 -2.2551302909851074 169 -2.2551302909851074 170 -2.2551302909851074 171 -2.2551302909851074
		 172 -2.2551302909851074 173 -2.2551302909851074 174 -2.2551302909851074 175 -2.2551302909851074;
createNode animCurveTA -n "J_hipCushion_L_rotateZ";
	rename -uid "DE97B781-4A3E-0FA4-3F08-F4958301BE66";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 3.9967658519744869 2 3.9967658519744869
		 3 3.9967658519744869 4 3.9967658519744869 5 4.14941343459701 6 4.0679626105087108
		 7 2.2214018548508205 8 0.30265758764745887 9 -0.056976910680532455 10 -0.056976910680532455
		 11 -0.056976910680532455 12 0.20060388626527614 13 3.6304258803213809 14 5.9148960149385479
		 15 6.0779147148132324 16 6.0779147148132324 17 6.0779147148132324 18 6.0616352624893199
		 19 5.83236934630846 20 5.3567378290326007 21 4.8075608986776395 22 4.3428803761552874
		 23 4.0249457357286582 24 3.9559738636016841 25 3.9559738636016841 26 3.9559738636016841
		 27 3.9559738636016841 28 3.9559738636016841 29 3.9559738636016841 30 3.9559738636016841
		 31 3.9559738636016841 32 3.9559738636016841 33 3.9559738636016841 34 3.9559738636016841
		 38 3.6256704330444336 39 3.7830410498250933 40 2.5205680399907475 41 -0.31213535100225048
		 42 -0.59216756576487517 43 -4.1013593886163333 44 -14.683849258514178 45 -18.922826417572619
		 46 -14.92320122059621 47 -14.410984191894663 48 -18.080153723561104 49 -13.793400493254163
		 50 -0.15776154398918152 51 -0.15776154398918152 52 -0.15776154398918152 53 -0.15776154398918152
		 54 0.81840407437709184 55 5.0116266568922621 56 6.0779147148132324 57 5.4446208234352529
		 58 4.71693741769207 59 4.1544398880795459 60 3.9559738636016841 61 3.9559738636016841
		 62 3.9559738636016841 63 3.9559738636016841 64 3.9559738636016841 65 3.9559738636016841
		 66 3.9559738636016841 67 3.9559738636016841 68 3.9559738636016841 69 3.9559738636016841
		 70 3.9559738636016841 71 3.9559738636016841 72 3.9559738636016841 73 3.9559738636016841
		 74 3.9559738636016841 75 3.9559738636016841 76 3.9559738636016841 80 3.9967658519744869
		 81 4.2151010426393984 82 2.646319094005916 83 -0.061710847345557568 84 1.0629065017969894
		 85 3.9543998599626256 86 5.728724541384338 87 6.1868728082763909 88 6.1651054627266841
		 89 5.9936476573117039 90 4.7629270683670732 91 5.0503144264221511 92 9.9276133740929584
		 93 13.904583384860093 94 15.43809706320935 95 15.540458207197332 96 15.448350330092467
		 97 15.364127821865537 98 15.221622520150785 99 14.764666272607785 100 13.45184781393638
		 101 11.448950711204869 102 9.7825927734375 103 8.2062024840091947 104 6.7205090702383128
		 105 6.0443430326757337 106 5.7002040031807697 107 5.1977279626633841 108 4.6847142820106882
		 109 4.2811737034710076 110 4.0176600999540231 111 3.9559738636016841 112 3.9559738636016841
		 113 3.9559738636016841 114 3.9559738636016841 115 3.9559738636016841 116 3.9559738636016841
		 117 3.9559738636016841 118 3.9559738636016841 119 3.9559738636016841 120 3.9559738636016841
		 121 3.9559738636016841 122 3.9559738636016841 123 3.9559738636016841 127 3.9967658519744869
		 128 4.1033448136716544 129 4.4042481770318496 130 4.8642079263540232 131 5.4020225396843395
		 132 5.8895649971791872 133 6.1623142403708862 134 6.0156541306372491 135 5.1191926779989823
		 136 3.2586813595038904 137 0.88368747832691275 138 -0.15776154398918152 139 -0.15776154398918152
		 140 -0.15776154398918152 141 -0.15776154398918152 142 -0.15776154398918152 143 -0.78994427392736977
		 144 -1.1667161418506622 145 0.85666443167134432 146 3.8340653337444484 147 4.419625905849661
		 148 2.5235868996196626 149 0.17545955962438553 150 -0.66164754299987782 151 0.93575225129642614
		 152 3.8145245903270166 153 3.9559738636016841 154 4.5167956308523882 155 5.5847602495344448
		 156 6.055252553347219 157 5.8670939268682751 158 5.4707769532057604 159 5.0006232889888631
		 160 4.558342116073665 161 4.2082612385768021 162 3.9923645160729402 163 3.9559738636016841
		 164 3.9559738636016841 165 3.9559738636016841 166 3.9559738636016841 167 3.9559738636016841
		 168 3.9559738636016841 169 3.9559738636016841 170 3.9559738636016841 171 3.9559738636016841
		 172 3.9559738636016841 173 3.9559738636016841 174 3.9559738636016841 175 3.9559738636016841;
createNode animCurveTA -n "J_hipCushion_R_rotateX";
	rename -uid "B96A8AC9-4CE5-78DE-9477-4883E1893FE7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -9.1013374328613281 2 -15.289613575111478
		 3 -26.585950799455315 4 -34.403527507125219 5 -39.232077992960058 6 -41.75219366993224
		 7 -21.660023643958105 8 -15.084934669494686 9 -14.08192253112793 10 -14.08192253112793
		 11 -14.08192253112793 12 -14.55789314521099 13 -23.186460267713581 14 -44.71977080049323
		 15 -41.641605377197266 16 -44.846599121638654 17 -49.529986646613331 18 -50.175976425170909
		 19 -46.782372053019799 20 -41.24528793823962 21 -34.180280444524854 22 -27.473642735684138
		 23 -22.59200279972179 24 -21.512474060058594 25 -21.512474060058594 26 -21.512474060058594
		 27 -21.512474060058594 28 -21.512474060058594 29 -21.512474060058594 30 -21.512474060058594
		 31 -21.512474060058594 32 -21.512474060058594 33 -21.512474060058594 34 -21.512474060058594
		 38 -9.1013374328613281 39 -13.007373606548812 40 -21.549016187583469 41 -29.723878936767804
		 42 -34.918561862309708 43 -39.013194067812243 44 -41.49461792014899 45 -22.577331729188533
		 46 -15.3015024638739 47 -14.039077987670895 48 -13.844386119253773 49 -13.588985571566882
		 50 -13.458030700683594 51 -13.458030700683594 52 -13.458030700683594 53 -13.458030700683594
		 54 -18.207205455105552 55 -38.350088033306093 56 -41.641605377197266 57 -39.339122011499391
		 58 -38.163834727637628 59 -37.401745629213281 60 -36.10353824960626 61 -33.744135207740541
		 62 -30.622520088896248 63 -27.068785843053661 64 -23.820221736808129 65 -21.886806398642317
		 66 -21.512474060058594 67 -21.512474060058594 68 -21.512474060058594 69 -21.512474060058594
		 70 -21.512474060058594 71 -21.512474060058594 72 -21.512474060058594 73 -21.512474060058594
		 74 -21.512474060058594 75 -21.512474060058594 76 -21.512474060058594 80 -9.1013374328613281
		 81 -17.089237867291761 82 -31.848536384292977 83 -40.769852020140469 84 -42.008315974773986
		 85 -38.215790850655544 86 -25.683411285078556 87 -10.253266356307721 88 -5.6467442500860061
		 89 -10.897923597495014 90 -13.28531227380199 91 -15.439330959320074 92 -16.318476841728707
		 93 -17.078029163434387 94 -17.651054574169279 95 -18.029726801933087 96 -18.136480817762362
		 97 -18.00007326688085 98 -17.835338743853733 99 -20.256093922485359 100 -31.703588587134657
		 101 -37.704440876415759 102 -35.05389404296875 103 -40.045399791776028 104 -47.848634633440419
		 105 -49.857094714763129 106 -43.13663507679518 107 -35.345730315729845 108 -25.691106435822789
		 109 -16.491212533746413 110 -10.019291807421274 111 -8.4737396240234375 112 -8.4737396240234375
		 113 -8.4737396240234375 114 -8.4737396240234375 115 -8.4737396240234375 116 -8.4737396240234375
		 117 -8.4737396240234375 118 -8.4737396240234375 119 -8.4737396240234375 120 -8.4737396240234375
		 121 -8.4737396240234375 122 -8.4737396240234375 123 -8.4737396240234375 127 -9.1013374328613281
		 128 -12.330117826281956 129 -20.148298525340927 130 -29.300376922857019 131 -36.396122432755611
		 132 -40.390992410027401 133 -43.416641103402391 134 -46.431667895673847 135 -35.073440881823217
		 136 -21.3620216067856 137 -14.641527325358931 138 -13.458030700683594 139 -13.458030700683594
		 140 -13.458030700683594 141 -13.458030700683594 142 -13.458030700683594 143 -13.458030700683594
		 144 -13.458030700683594 145 -13.458030700683594 146 -13.458030700683594 147 -13.458030700683594
		 148 -13.458030700683594 149 -13.458030700683594 150 -13.458030700683594 151 -20.612424007075731
		 152 -39.641306766179127 153 -41.641605377197266 154 -45.115089785030953 155 -49.904741550238001
		 156 -49.959886903136756 157 -47.060949450027465 158 -42.523326458904904 159 -36.729211335482226
		 160 -30.633706349758576 161 -25.413559535437628 162 -22.080536694971101 163 -21.512474060058594
		 164 -21.512474060058594 165 -21.512474060058594 166 -21.512474060058594 167 -21.512474060058594
		 168 -21.512474060058594 169 -21.512474060058594 170 -21.512474060058594 171 -21.512474060058594
		 172 -21.512474060058594 173 -21.512474060058594 174 -21.512474060058594 175 -21.512474060058594;
createNode animCurveTA -n "J_hipCushion_R_rotateY";
	rename -uid "449933FF-4B09-67DD-5003-C9A28AA2AAC9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.90005582571029663 2 1.6922625306350076
		 3 2.7684117539281696 4 2.9718906549752515 5 2.8863537056972213 6 3.6325090539561975
		 7 3.7312040911353113 8 -10.388728588103996 9 -14.789816856384277 10 -14.789816856384277
		 11 -14.789816856384277 12 -13.468842321367619 13 2.7346821472389133 14 3.5955761864550353
		 15 2.5317044258117676 16 2.6834906090768569 17 4.0121291050594836 18 6.0964565505981447
		 19 5.1203312759983 20 2.8228724794780105 21 1.8415319048565237 22 1.9364260952303838
		 23 2.1962400793421031 24 2.2551302909851074 25 2.2551302909851074 26 2.2551302909851074
		 27 2.2551302909851074 28 2.2551302909851074 29 2.2551302909851074 30 2.2551302909851074
		 31 2.2551302909851074 32 2.2551302909851074 33 2.2551302909851074 34 2.2551302909851074
		 38 0.90005582571029663 39 1.4376670814521439 40 2.3929004288044071 41 2.9896599578857446
		 42 2.9569848890701973 43 2.8807220617833784 44 3.5144627811836142 45 4.8174644923956054
		 46 -9.4241564434331337 47 -14.803099403381347 48 -14.863222122610834 49 -14.941554913936834
		 50 -14.981468200683592 51 -14.981468200683592 52 -14.981468200683592 53 -14.981468200683592
		 54 -10.662061558033933 55 6.6864877391400102 56 2.5317044258117676 57 2.6846803591681141
		 58 2.7969783788980269 59 2.8755684954597038 60 2.9337943827027355 61 2.9456328208665452
		 62 2.8684124841118281 63 2.6798338323865019 64 2.4511135482559943 65 2.2889139046580826
		 66 2.2551302909851074 67 2.2551302909851074 68 2.2551302909851074 69 2.2551302909851074
		 70 2.2551302909851074 71 2.2551302909851074 72 2.2551302909851074 73 2.2551302909851074
		 74 2.2551302909851074 75 2.2551302909851074 76 2.2551302909851074 80 0.90005582571029663
		 81 1.5808402760570526 82 2.6817571274020833 83 2.753833525557893 84 2.6164709344210388
		 85 3.1349165571236703 86 2.1139256537206554 87 0.9174860543164729 88 0.20116538141674059
		 89 -3.3713420605708357 90 -11.76831365514929 91 -14.670564126968383 92 -14.374104728133094
		 93 -13.962054629453599 94 -13.528678563543718 95 -13.164625669867396 96 -12.919872592419992
		 97 -12.776303062410582 98 -12.703791435144385 99 -11.108705698250066 100 -3.9240512894075623
		 101 -0.12455327944297059 102 0.47535300254821772 103 1.2286448146986859 104 3.070515777224947
		 105 6.320904675080488 106 6.5310968677103238 107 2.248280192010272 108 0.33873335190184517
		 109 0.66014903150590298 110 0.94251892054354458 111 0.95926612615585338 112 0.95926612615585338
		 113 0.95926612615585338 114 0.95926612615585338 115 0.95926612615585338 116 0.95926612615585338
		 117 0.95926612615585338 118 0.95926612615585338 119 0.95926612615585338 120 0.95926612615585338
		 121 0.95926612615585338 122 0.95926612615585338 123 0.95926612615585338 127 0.90005582571029663
		 128 1.2757711158519724 129 2.0281118226677295 130 2.7765505075905739 131 2.9771587273974323
		 132 2.6391270950795258 133 2.5001222356388637 134 3.4286685219199931 135 9.6088975957276723
		 136 4.0057267713628688 137 -9.9708877415498645 138 -14.981468200683592 139 -14.981468200683592
		 140 -14.981468200683592 141 -14.981468200683592 142 -14.981468200683592 143 -14.981468200683592
		 144 -14.981468200683592 145 -14.981468200683592 146 -14.981468200683592 147 -14.981468200683592
		 148 -14.981468200683592 149 -14.981468200683592 150 -14.981468200683592 151 -9.1847873004813287
		 152 5.4181494751005141 153 2.5317044258117676 154 2.7198593435611902 155 4.2325156578016347
		 156 6.1490405242230226 157 5.3685462965880513 158 3.24079761957297 159 1.9565550008167816
		 160 1.8040715140824044 161 2.0336840127857103 162 2.2234225785042949 163 2.2551302909851074
		 164 2.2551302909851074 165 2.2551302909851074 166 2.2551302909851074 167 2.2551302909851074
		 168 2.2551302909851074 169 2.2551302909851074 170 2.2551302909851074 171 2.2551302909851074
		 172 2.2551302909851074 173 2.2551302909851074 174 2.2551302909851074 175 2.2551302909851074;
createNode animCurveTA -n "J_hipCushion_R_rotateZ";
	rename -uid "4C910D17-4392-5CEA-22D6-93B6B373CE4D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.6256704330444336 2 -3.6606750369623415
		 3 -4.2958094698506741 4 -5.6411514894968597 5 -5.7538193235800508 6 -0.47930872965595017
		 7 19.341030687771596 8 15.326810058593914 9 12.48293399810791 10 12.48293399810791
		 11 12.48293399810791 12 13.01798838192844 13 16.816186084441263 14 -4.3664690616252235
		 15 -7.3032708168029785 16 -6.8688663756318373 17 -4.1046022927906733 18 0.44477859288453053
		 19 1.5609302508268386 20 -0.51818558226785749 21 -3.0737202466507467 22 -4.119036824673409
		 23 -4.0646549674118457 24 -3.9559738636016841 25 -3.9559738636016841 26 -3.9559738636016841
		 27 -3.9559738636016841 28 -3.9559738636016841 29 -3.9559738636016841 30 -3.9559738636016841
		 31 -3.9559738636016841 32 -3.9559738636016841 33 -3.9559738636016841 34 -3.9559738636016841
		 38 -3.6256704330444336 39 -3.6288744789325458 40 -3.8413968583272395 41 -4.7668082809448702
		 42 -5.7839161586761385 43 -5.7810815513681471 44 -1.0313586344128449 45 19.241105135640044
		 46 15.953454638486251 47 12.465787200927734 48 12.38774014177614 49 12.28505945170412
		 50 12.232273101806641 51 12.232273101806641 52 12.232273101806641 53 12.232273101806641
		 54 11.972760760229448 55 8.7189560705630971 56 -7.3032708168029785 57 -6.9698692006922984
		 58 -6.6818246239626502 59 -6.3905059333175966 60 -6.0272841175312264 61 -5.551650207534113
		 62 -5.0248039652449403 63 -4.558565808690326 64 -4.1952032536602664 65 -3.9943669611261217
		 66 -3.9559738636016841 67 -3.9559738636016841 68 -3.9559738636016841 69 -3.9559738636016841
		 70 -3.9559738636016841 71 -3.9559738636016841 72 -3.9559738636016841 73 -3.9559738636016841
		 74 -3.9559738636016841 75 -3.9559738636016841 76 -3.9559738636016841 80 -3.6256704330444336
		 81 -3.697698268009598 82 -4.2281616629532328 83 -6.5626596816746083 84 -7.0391100940104048
		 85 -4.8069561789001227 86 -2.5931878480442032 87 -3.5907402445588743 88 -4.0756403290640364
		 89 -4.3648477389727383 90 8.9977526951635589 91 9.3718351364135586 92 7.0416489533790081
		 93 4.754759061935431 94 2.7672722321396508 95 1.2546715700876747 96 0.25261569201387446
		 97 -0.3571318974585404 98 -0.67226944187171833 99 -0.83754832262652446 100 -2.5862410495782631
		 101 -9.537620660350429 102 -9.0398979187011719 103 -8.1408307467260919 104 -5.1346678983951035
		 105 1.0030875221190476 106 7.024645186837307 107 5.2407396547973049 108 -0.57519995586964323
		 109 -3.2931779926528781 110 -3.6876536100944701 111 -3.6088476181030278 112 -3.6088476181030278
		 113 -3.6088476181030278 114 -3.6088476181030278 115 -3.6088476181030278 116 -3.6088476181030278
		 117 -3.6088476181030278 118 -3.6088476181030278 119 -3.6088476181030278 120 -3.6088476181030278
		 121 -3.6088476181030278 122 -3.6088476181030278 123 -3.6088476181030278 127 -3.6256704330444336
		 128 -3.6700219894148893 129 -3.7119562991062476 130 -4.2781708191730203 131 -5.724427258859027
		 132 -6.9286139227618513 133 -7.2510575326263407 134 -5.2355468464482433 135 10.409838957051827
		 136 19.067339174270714 137 15.63606092442665 138 12.232273101806641 139 12.232273101806641
		 140 12.232273101806641 141 12.232273101806641 142 12.232273101806641 143 12.232273101806641
		 144 12.232273101806641 145 12.232273101806641 146 12.232273101806641 147 12.232273101806641
		 148 12.232273101806641 149 12.232273101806641 150 12.232273101806641 151 11.204665172666667
		 152 6.1003929480238108 153 -7.3032708168029785 154 -6.7760921793288009 155 -3.629905083206594
		 156 0.71825811714447807 157 1.901168307733665 158 0.17302145386410925 159 -2.2723397666297043
		 160 -3.8041105083442632 161 -4.179234161702345 162 -4.0171429907128147 163 -3.9559738636016841
		 164 -3.9559738636016841 165 -3.9559738636016841 166 -3.9559738636016841 167 -3.9559738636016841
		 168 -3.9559738636016841 169 -3.9559738636016841 170 -3.9559738636016841 171 -3.9559738636016841
		 172 -3.9559738636016841 173 -3.9559738636016841 174 -3.9559738636016841 175 -3.9559738636016841;
createNode animCurveTA -n "J_hip_L_rotateX";
	rename -uid "8C09548E-40AF-2B7A-45B9-99801450F040";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -44.397617340087891 2 -44.397617340087891
		 3 -44.397617340087891 4 -44.397617340087891 5 -48.119685989383399 6 -62.88988547682785
		 7 -83.983242607461023 8 -99.153988464355237 9 -102.97379302978516 10 -102.97379302978516
		 11 -102.97379302978516 12 -102.4733180635023 13 -94.671592043604477 14 -80.737114570267408
		 15 -72.795127868652344 16 -72.795127868652344 17 -72.795127868652344 18 -72.655251815795893
		 19 -70.594376901198359 20 -65.617989032607497 21 -58.295280611933634 22 -50.452599674100135
		 23 -44.464329589791831 24 -43.149959564208984 25 -43.149959564208984 26 -43.149959564208984
		 27 -43.149959564208984 28 -43.149959564208984 29 -43.149959564208984 30 -43.149959564208984
		 31 -43.149959564208984 32 -43.149959564208984 33 -43.149959564208984 34 -43.149959564208984
		 38 -18.242883682250977 39 -27.759494537259407 40 -50.152912635880952 41 -76.748618469239204
		 42 -96.656310787200752 43 -98.742886779068371 44 -66.053282247469966 45 -38.823876258279448
		 46 -33.097887301292516 47 -33.006678771972688 48 -41.58753488599082 49 -72.51104920329044
		 50 -101.69842529296876 51 -101.69842529296876 52 -101.69842529296876 53 -101.69842529296876
		 54 -99.5123564746103 55 -88.334464396731008 56 -72.795127868652344 57 -63.623993420854148
		 58 -54.776493331591304 59 -46.698280794133794 60 -43.149959564208984 61 -43.149959564208984
		 62 -43.149959564208984 63 -43.149959564208984 64 -43.149959564208984 65 -43.149959564208984
		 66 -43.149959564208984 67 -43.149959564208984 68 -43.149959564208984 69 -43.149959564208984
		 70 -43.149959564208984 71 -43.149959564208984 72 -43.149959564208984 73 -43.149959564208984
		 74 -43.149959564208984 75 -43.149959564208984 76 -43.149959564208984 80 -44.397617340087891
		 81 -54.707715894256978 82 -75.986165316445408 83 -95.590172751680029 84 -102.38283998946102
		 85 -97.348663137611055 86 -87.164899556198975 87 -77.342267166449162 88 -75.44346014641728
		 89 -84.59972091108412 90 -96.694186685747184 91 -101.43683357238768 92 -97.79330424471614
		 93 -90.026421760036953 94 -80.316845605194715 95 -71.838921733174715 96 -66.631043881250818
		 97 -63.349563718977429 98 -60.524531872973199 99 -56.674317580411198 100 -50.229537454981646
		 101 -41.931019209907106 102 -37.676753997802734 103 -49.561918088251467 104 -65.831227301075089
		 105 -72.673608276941323 106 -70.727084382533974 107 -65.854584713911507 108 -58.572900510264098
		 109 -50.700774731071597 110 -44.620195570368409 111 -43.149959564208984 112 -43.149959564208984
		 113 -43.149959564208984 114 -43.149959564208984 115 -43.149959564208984 116 -43.149959564208984
		 117 -43.149959564208984 118 -43.149959564208984 119 -43.149959564208984 120 -43.149959564208984
		 121 -43.149959564208984 122 -43.149959564208984 123 -43.149959564208984 127 -44.397617340087891
		 128 -46.39182951625525 129 -51.422221174954963 130 -57.873952752651654 131 -64.359787692682858
		 132 -70.287547560795929 133 -76.087505353373118 134 -82.961374505905724 135 -90.462604812807257
		 136 -96.998606889179953 137 -100.88896140852752 138 -101.69842529296876 139 -101.69842529296876
		 140 -101.69842529296876 141 -101.69842529296876 142 -101.69842529296876 143 -105.77964096178314
		 144 -114.79670313242812 145 -125.30307005794657 146 -133.11376421179102 147 -134.29528697774191
		 148 -129.55349673664338 149 -120.94649622474407 150 -109.97513874142589 151 -92.629464122212383
		 152 -65.014199240493284 153 -43.149959564208984 154 -53.258432360162665 155 -67.994606293762772
		 156 -72.60148343704185 157 -70.935152609053176 158 -66.914827560992364 159 -61.138089377661125
		 160 -54.292040519649134 161 -47.952717412977712 162 -43.842801800182926 163 -43.149959564208984
		 164 -43.149959564208984 165 -43.149959564208984 166 -43.149959564208984 167 -43.149959564208984
		 168 -43.149959564208984 169 -43.149959564208984 170 -43.149959564208984 171 -43.149959564208984
		 172 -43.149959564208984 173 -43.149959564208984 174 -43.149959564208984 175 -43.149959564208984;
createNode animCurveTA -n "J_hip_L_rotateY";
	rename -uid "1FCD1C20-405A-A87C-871E-7C946F169AB3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.7110519409179688 2 -2.7110519409179688
		 3 -2.7110519409179688 4 -2.7110519409179688 5 -2.3840014310793167 6 -1.5482628752876497
		 7 -3.3859672184906309 8 -8.3338152847289084 9 -9.976222038269043 10 -9.976222038269043
		 11 -9.976222038269043 12 -9.5082343627572286 13 -3.4924652909190037 14 -1.088554306470005
		 15 -1.6787893772125244 16 -1.6787893772125244 17 -1.6787893772125244 18 -1.6984599792957298
		 19 -1.9643976311212346 20 -2.4386957454159353 21 -2.825506319004758 22 -2.9586905116516919
		 23 -2.9217681936463529 24 -2.8972618579864502 25 -2.8972618579864502 26 -2.8972618579864502
		 27 -2.8972618579864502 28 -2.8972618579864502 29 -2.8972618579864502 30 -2.8972618579864502
		 31 -2.8972618579864502 32 -2.8972618579864502 33 -2.8972618579864502 34 -2.8972618579864502
		 38 -1.2137869596481323 39 -0.83187181584776659 40 -0.54550938858113129 41 -4.5564979839327284
		 42 -9.1186788619359085 43 -17.146329321134903 44 -30.06945039164339 45 -11.043482989460742
		 46 17.322912927102045 47 18.468187065124031 48 -11.348969447158998 49 -30.098873260688283
		 50 -10.077954292297363 51 -10.077954292297363 52 -10.077954292297363 53 -10.077954292297363
		 54 -8.4830371943285705 55 -1.8459586104841998 56 -1.6787893772125244 57 -2.8143752193081726
		 58 -3.3577671039327468 59 -3.183327853402913 60 -2.8972618579864502 61 -2.8972618579864502
		 62 -2.8972618579864502 63 -2.8972618579864502 64 -2.8972618579864502 65 -2.8972618579864502
		 66 -2.8972618579864502 67 -2.8972618579864502 68 -2.8972618579864502 69 -2.8972618579864502
		 70 -2.8972618579864502 71 -2.8972618579864502 72 -2.8972618579864502 73 -2.8972618579864502
		 74 -2.8972618579864502 75 -2.8972618579864502 76 -2.8972618579864502 80 -2.7110519409179688
		 81 -1.8294046888866857 82 -2.4710810080000152 83 -7.8679916393392855 84 -8.0911268001331411
		 85 -3.2862758264589149 86 -0.91937220655724816 87 -1.0356751944824083 88 -1.2091822715861551
		 89 -0.54596438135823355 90 -1.9611147109410552 91 -2.4756129384040371 92 4.7009703402776779
		 93 10.359155085064067 94 12.418853524350416 95 12.565300090828716 96 12.468554365943074
		 97 12.304556536816415 98 12.200440956311162 99 12.087087614627109 100 11.500534634123888
		 101 10.322381349347864 102 8.6859951019287109 103 4.1010140467218514 104 -0.1409609747522855
		 105 -1.7322728056293426 106 -2.2256295128507366 107 -2.7716988811866985 108 -3.1066624590647058
		 109 -3.1219179751710819 110 -2.958893828707895 111 -2.8972618579864502 112 -2.8972618579864502
		 113 -2.8972618579864502 114 -2.8972618579864502 115 -2.8972618579864502 116 -2.8972618579864502
		 117 -2.8972618579864502 118 -2.8972618579864502 119 -2.8972618579864502 120 -2.8972618579864502
		 121 -2.8972618579864502 122 -2.8972618579864502 123 -2.8972618579864502 127 -2.7110519409179688
		 128 -2.8371689589461582 129 -3.0191528550132012 130 -2.9669063998535865 131 -2.5623146355949129
		 132 -1.8969503777540668 133 -1.1977613790537092 134 -0.83652250231204461 135 -1.5756182715933571
		 136 -4.155148136884061 137 -8.1578009271804071 138 -10.077954292297363 139 -10.077954292297363
		 140 -10.077954292297363 141 -10.077954292297363 142 -10.077954292297363 143 -12.750219586781007
		 144 -18.144524828012241 145 -19.876483431201471 146 -16.961243355261963 147 -16.030190997316769
		 148 -17.932683916091886 149 -18.440995434678346 150 -14.670258215828044 151 -7.700944938157388
		 152 -1.7129348691964355 153 -2.8972618579864502 154 -2.889723909945916 155 -2.2110596161614362
		 156 -1.7063091371519128 157 -1.9275139705063247 158 -2.3357450217125257 159 -2.7167654655062834
		 160 -2.927062646071529 161 -2.9576348812011428 162 -2.9108878431149896 163 -2.8972618579864502
		 164 -2.8972618579864502 165 -2.8972618579864502 166 -2.8972618579864502 167 -2.8972618579864502
		 168 -2.8972618579864502 169 -2.8972618579864502 170 -2.8972618579864502 171 -2.8972618579864502
		 172 -2.8972618579864502 173 -2.8972618579864502 174 -2.8972618579864502 175 -2.8972618579864502;
createNode animCurveTA -n "J_hip_L_rotateZ";
	rename -uid "6D938204-4CE9-6F46-126C-D7AB1B019D6F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 8.5288085937500018 2 8.5288085937500018
		 3 8.5288085937500018 4 8.5288085937500018 5 8.8058372055174736 6 8.5665127003618569
		 7 5.7743813719120451 8 4.5021794433593616 9 4.7419443130493164 10 4.7419443130493164
		 11 4.7419443130493164 12 5.0185887038294732 13 8.8222998587914088 14 12.229757550234693
		 15 12.711215972900391 16 12.711215972900391 17 12.711215972900391 18 12.683961719512942
		 19 12.293225766296281 20 11.43539604328441 21 10.354240139754875 22 9.3525688690223063
		 23 8.6279657523648243 24 8.4677677154541016 25 8.4677677154541016 26 8.4677677154541016
		 27 8.4677677154541016 28 8.4677677154541016 29 8.4677677154541016 30 8.4677677154541016
		 31 8.4677677154541016 32 8.4677677154541016 33 8.4677677154541016 34 8.4677677154541016
		 38 7.3486838340759268 39 7.6657868288974429 40 5.1980520447026537 41 1.0613072299957758
		 42 2.9543841741481889 43 -0.3572201997788666 44 -21.183582594041443 45 -36.041744188788662
		 46 -32.855597400698379 47 -32.078061828613457 48 -34.050382576883983 49 -17.68683769085116
		 50 4.5198760032653809 51 4.5198760032653809 52 4.5198760032653809 53 4.5198760032653809
		 54 5.6847008153516985 55 10.778127359502014 56 12.711215972900391 57 11.694143921358284
		 58 10.258187981446586 59 8.9728944993262161 60 8.4677677154541016 61 8.4677677154541016
		 62 8.4677677154541016 63 8.4677677154541016 64 8.4677677154541016 65 8.4677677154541016
		 66 8.4677677154541016 67 8.4677677154541016 68 8.4677677154541016 69 8.4677677154541016
		 70 8.4677677154541016 71 8.4677677154541016 72 8.4677677154541016 73 8.4677677154541016
		 74 8.4677677154541016 75 8.4677677154541016 76 8.4677677154541016 80 8.5288085937500018
		 81 8.8769933642882108 82 6.211655855553504 83 3.4153872567253618 84 6.0441905796301594
		 85 9.4368772742006328 86 11.83520611558032 87 12.738813547601506 88 12.742212605862797
		 89 12.195384306455173 90 10.426096471696052 91 11.284767055511514 92 17.756035580164731
		 93 23.588706576171319 94 26.420085542694288 95 27.097047706647807 96 27.259624548826089
		 97 27.331790351300011 98 27.238953891214063 99 26.57017971321676 100 24.418550744600143
		 101 21.047712215241894 102 18.163919448852539 103 15.567799228079432 104 13.507309236476239
		 105 12.660636422542886 106 12.113958792967445 107 11.219706621862185 108 10.186663233118399
		 109 9.2700858073331833 110 8.6229756057959897 111 8.4677677154541016 112 8.4677677154541016
		 113 8.4677677154541016 114 8.4677677154541016 115 8.4677677154541016 116 8.4677677154541016
		 117 8.4677677154541016 118 8.4677677154541016 119 8.4677677154541016 120 8.4677677154541016
		 121 8.4677677154541016 122 8.4677677154541016 123 8.4677677154541016 127 8.5288085937500018
		 128 8.7928897731742222 129 9.502504550712386 130 10.499159135725199 131 11.546677107441557
		 132 12.380927690537638 133 12.736394062680857 134 12.34935236013505 135 10.905859291907404
		 136 8.4092335274559336 137 5.6418022076907262 138 4.5198760032653809 139 4.5198760032653809
		 140 4.5198760032653809 141 4.5198760032653809 142 4.5198760032653809 143 4.874556139911892
		 144 7.9410792436635314 145 14.345689092458356 146 19.339998284369162 147 19.989501374927457
		 148 16.932389301531238 149 11.546197882877983 150 6.6186710542186988 151 5.4964414778664565
		 152 8.109302456331088 153 8.4677677154541016 154 9.7204398192078241 155 11.846893482216386
		 156 12.673361342568787 157 12.3545176638223 158 11.647440453003847 159 10.748548793448069
		 160 9.8281746448018463 161 9.0490824605494016 162 8.5523785945379842 163 8.4677677154541016
		 164 8.4677677154541016 165 8.4677677154541016 166 8.4677677154541016 167 8.4677677154541016
		 168 8.4677677154541016 169 8.4677677154541016 170 8.4677677154541016 171 8.4677677154541016
		 172 8.4677677154541016 173 8.4677677154541016 174 8.4677677154541016 175 8.4677677154541016;
createNode animCurveTA -n "J_hip_R_rotateX";
	rename -uid "90251CE4-4A43-9960-A25A-6FAF7BAC92F0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -18.242883682250977 2 -30.666528968032605
		 3 -53.334758403369094 4 -68.946218993151476 5 -78.558914449685616 6 -83.700617926461391
		 7 -41.38321557457563 8 -32.917114593505879 9 -32.486614227294922 10 -32.486614227294922
		 11 -32.486614227294922 12 -32.976422950968548 13 -44.835619575363189 14 -89.628517281824273
		 15 -83.2525634765625 16 -89.675079092911218 17 -99.291817203677496 18 -101.01098789978029
		 19 -93.994872502716106 20 -82.62460022193882 21 -68.419234507586921 22 -55.024363092552512
		 23 -45.300930811434348 24 -43.149959564208984 25 -43.149959564208984 26 -43.149959564208984
		 27 -43.149959564208984 28 -43.149959564208984 29 -43.149959564208984 30 -43.149959564208984
		 31 -43.149959564208984 32 -43.149959564208984 33 -43.149959564208984 34 -43.149959564208984
		 38 -18.242883682250977 39 -26.085973528124004 40 -43.235261677709488 41 -59.625422363281707
		 42 -69.968738900502402 43 -78.12109533497744 44 -83.173258398678954 45 -42.896902425961208
		 46 -33.005064508730037 47 -32.403024902343745 48 -32.022656436706058 49 -31.522464958468241
		 50 -31.265420913696293 51 -31.265420913696293 52 -31.265420913696293 53 -31.265420913696293
		 54 -39.85839893969753 55 -76.42296412646958 56 -83.2525634765625 57 -78.70184963552002
		 58 -76.387301816940308 59 -74.889952640825356 60 -72.322018204468606 61 -67.631560687551527
		 62 -61.404026827805282 63 -54.291909307402037 64 -47.780260779857471 65 -43.901239094588242
		 66 -43.149959564208984 67 -43.149959564208984 68 -43.149959564208984 69 -43.149959564208984
		 70 -43.149959564208984 71 -43.149959564208984 72 -43.149959564208984 73 -43.149959564208984
		 74 -43.149959564208984 75 -43.149959564208984 76 -43.149959564208984 80 -18.242883682250977
		 81 -34.253062840566493 82 -63.826942893913753 83 -81.575853522164607 84 -84.005638839176683
		 85 -76.569351215252212 86 -51.46470372203278 87 -20.54548005605248 88 -11.291592002958094
		 89 -21.636200784101476 90 -29.417412342515988 91 -34.611941528320322 92 -35.842335329412606
		 93 -36.804034331174115 94 -37.448376789856951 95 -37.820120896120471 96 -37.772384978362481
		 97 -37.329165306545441 98 -36.905399453091789 99 -41.523865344936453 100 -63.519440596557388
		 101 -75.016140286581773 102 -69.812026977539062 103 -79.889369162150999 104 -95.780415429497793
		 105 -100.39406306724143 106 -86.541672793864919 107 -70.543509861556799 108 -51.376551050397005
		 109 -32.994396231780982 110 -20.08014120785408 111 -16.992876052856445 112 -16.992876052856445
		 113 -16.992876052856445 114 -16.992876052856445 115 -16.992876052856445 116 -16.992876052856445
		 117 -16.992876052856445 118 -16.992876052856445 119 -16.992876052856445 120 -16.992876052856445
		 121 -16.992876052856445 122 -16.992876052856445 123 -16.992876052856445 127 -18.242883682250977
		 128 -24.720827631143067 129 -40.401849680703151 130 -58.756818784677719 131 -72.916822674712023
		 132 -80.792446635045451 133 -86.786612107624222 134 -92.989502352759857 135 -68.993112676448504
		 136 -40.967102731159137 137 -31.908725287537184 138 -31.265420913696293 139 -31.265420913696293
		 140 -31.265420913696293 141 -31.265420913696293 142 -31.265420913696293 143 -31.265420913696293
		 144 -31.265420913696293 145 -31.265420913696293 146 -31.265420913696293 147 -31.265420913696293
		 148 -31.265420913696293 149 -31.265420913696293 150 -31.265420913696293 151 -44.339105981235271
		 152 -79.186138009557894 153 -83.2525634765625 154 -90.218664159333713 155 -100.08576721175847
		 156 -100.58497344485755 157 -94.580469671749114 158 -85.218701840176649 159 -73.5269356398355
		 160 -61.32557709916049 161 -50.919571778457843 162 -44.281860014130523 163 -43.149959564208984
		 164 -43.149959564208984 165 -43.149959564208984 166 -43.149959564208984 167 -43.149959564208984
		 168 -43.149959564208984 169 -43.149959564208984 170 -43.149959564208984 171 -43.149959564208984
		 172 -43.149959564208984 173 -43.149959564208984 174 -43.149959564208984 175 -43.149959564208984;
createNode animCurveTA -n "J_hip_R_rotateY";
	rename -uid "69F8FFBA-4496-A898-E52B-81B8B2729356";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.2137869596481323 2 2.3466705338030489
		 3 3.2854246508229878 4 2.2190185758308458 5 1.4837141539343521 6 6.0293641770631892
		 7 14.077890040003421 8 -16.008480613707942 9 -25.544828414916992 10 -25.544828414916992
		 11 -25.544828414916992 12 -22.722748752566641 13 10.682518163042579 14 3.075549312210538
		 15 -0.43280929327011108 16 -0.25412115156085435 17 3.4901315016883845 18 10.313526218414298
		 19 9.7427357569032296 20 4.6110825180583639 21 1.649181046577922 22 1.7536802245304783
		 23 2.6572596263520598 24 2.8972618579864502 25 2.8972618579864502 26 2.8972618579864502
		 27 2.8972618579864502 28 2.8972618579864502 29 2.8972618579864502 30 2.8972618579864502
		 31 2.8972618579864502 32 2.8972618579864502 33 2.8972618579864502 34 2.8972618579864502
		 38 1.2137869596481323 39 2.0171866765536191 40 3.1885235418628661 41 3.1988657474517388
		 42 2.0570002624392703 43 1.4799878702229572 44 5.4723285577139738 45 16.259468181713771
		 46 -13.918478601515831 47 -25.58749755859375 48 -25.780732790304697 49 -26.032702597058559
		 50 -26.161184310913086 51 -26.161184310913086 52 -26.161184310913086 53 -26.161184310913086
		 54 -17.263779350552806 55 17.2340016563546 56 -0.43280929327011108 57 0.33622757234050188
		 58 0.85931191796550854 59 1.2695010272976168 60 1.7424499334046002 61 2.2988616320503175
		 62 2.7676969167318752 63 2.9805107709065988 64 2.991632678828068 65 2.9182858252540544
		 66 2.8972618579864502 67 2.8972618579864502 68 2.8972618579864502 69 2.8972618579864502
		 70 2.8972618579864502 71 2.8972618579864502 72 2.8972618579864502 73 2.8972618579864502
		 74 2.8972618579864502 75 2.8972618579864502 76 2.8972618579864502 80 1.2137869596481323
		 81 1.994270615579911 82 2.6802706533260712 83 0.54458495236648929 84 -0.15517008012063246
		 85 2.5667720361961806 86 2.8265889158758899 87 1.1805849101957073 88 -0.0043279804497853205
		 89 -7.4673650101992326 90 -20.810130672563268 91 -25.934105777740481 92 -25.924153480895523
		 93 -25.739717025592217 94 -25.473271340080665 95 -25.224420789867025 96 -25.069769676145242
		 97 -24.999429404451735 98 -24.970349234126864 99 -21.880162284721251 100 -8.7886787818950918
		 101 -6.0382954108430988 102 -4.3157062530517578 103 -3.0484395010690037 104 1.3337731781698074
		 105 11.116594321064934 106 16.007374073249956 107 7.1424549277906006 108 0.45261515606857139
		 109 0.36997987159402895 110 1.2275773882757364 111 1.3746486902236938 112 1.3746486902236938
		 113 1.3746486902236938 114 1.3746486902236938 115 1.3746486902236938 116 1.3746486902236938
		 117 1.3746486902236938 118 1.3746486902236938 119 1.3746486902236938 120 1.3746486902236938
		 121 1.3746486902236938 122 1.3746486902236938 123 1.3746486902236938 127 1.2137869596481323
		 128 1.7361105896362554 129 2.6473213645132287 130 3.0867975776353886 131 1.9613593654391654
		 132 0.15263707319490316 133 -0.66840273487133839 134 2.0024135717192921 135 22.393645577238473
		 136 14.324414729083637 137 -15.255953721860177 138 -26.161184310913086 139 -26.161184310913086
		 140 -26.161184310913086 141 -26.161184310913086 142 -26.161184310913086 143 -26.161184310913086
		 144 -26.161184310913086 145 -26.161184310913086 146 -26.161184310913086 147 -26.161184310913086
		 148 -26.161184310913086 149 -26.161184310913086 150 -26.161184310913086 151 -14.501721763620687
		 152 13.416598803139303 153 -0.43280929327011108 154 -0.15743395808071886 155 4.1733640544840451
		 156 10.626051026302138 157 10.40414453900717 158 5.746824881024402 159 2.1709209502782305
		 160 1.4211235002114027 161 2.0731911382254129 162 2.768416416649504 163 2.8972618579864502
		 164 2.8972618579864502 165 2.8972618579864502 166 2.8972618579864502 167 2.8972618579864502
		 168 2.8972618579864502 169 2.8972618579864502 170 2.8972618579864502 171 2.8972618579864502
		 172 2.8972618579864502 173 2.8972618579864502 174 2.8972618579864502 175 2.8972618579864502;
createNode animCurveTA -n "J_hip_R_rotateZ";
	rename -uid "8A6E7D12-492D-E871-ED99-0F8BD48FEDD4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -7.3486838340759268 2 -7.646654278787631
		 3 -9.3683534531130643 4 -11.964350197459597 5 -12.041466565826264 6 -3.2807964688910536
		 7 36.294061187825207 8 33.426865264892804 9 29.551065444946286 10 29.551065444946286
		 11 29.551065444946286 12 30.131695939993492 13 31.820343247925496 14 -10.01987828478031
		 15 -14.441386222839354 16 -13.641367843575646 17 -9.8613619202983198 18 -4.0155199210643939
		 19 -1.1545182617948166 20 -2.8001548152212212 21 -6.6642017190836897 22 -8.6646690059295981
		 23 -8.6645882182380785 24 -8.4677677154541016 25 -8.4677677154541016 26 -8.4677677154541016
		 27 -8.4677677154541016 28 -8.4677677154541016 29 -8.4677677154541016 30 -8.4677677154541016
		 31 -8.4677677154541016 32 -8.4677677154541016 33 -8.4677677154541016 34 -8.4677677154541016
		 38 -7.3486838340759268 39 -7.4925929074457702 40 -8.298077079933508 41 -10.384047107696619
		 42 -12.213079069932286 43 -12.091400491950884 44 -4.1589057610131244 45 35.703454576050611
		 46 34.283317655980774 47 29.514956588745111 48 29.34997732618876 49 29.131502807359293
		 50 29.018522262573239 51 29.018522262573239 52 29.018522262573239 53 29.018522262573239
		 54 26.330884183176387 55 11.640130228370719 56 -14.441386222839354 57 -14.059683234685954
		 58 -13.662310328134875 59 -13.213552387235106 60 -12.626275589151478 61 -11.805141199802836
		 62 -10.814703591289911 63 -9.8416845215571218 64 -9.0278843032766165 65 -8.5586390169846798
		 66 -8.4677677154541016 67 -8.4677677154541016 68 -8.4677677154541016 69 -8.4677677154541016
		 70 -8.4677677154541016 71 -8.4677677154541016 72 -8.4677677154541016 73 -8.4677677154541016
		 74 -8.4677677154541016 75 -8.4677677154541016 76 -8.4677677154541016 80 -7.3486838340759268
		 81 -7.7042034008387716 82 -9.2057347298604952 83 -13.322403244124837 84 -14.016652996514097
		 85 -10.46829736165204 86 -5.8601986830869377 87 -7.2887828913999986 88 -8.1368395893204504
		 89 -7.9126021738271799 90 21.274413487228166 91 23.484275054931608 92 18.829669292402102
		 93 14.196556443660091 94 10.128780673332262 95 7.0131779275474653 96 4.9185670848413521
		 97 3.6007576440771425 98 2.8984597720507903 99 2.2138181242389225 100 -2.6940642664822447
		 101 -17.030537655580606 102 -16.726936340332031 103 -15.192195165896866 104 -10.917918567585394
		 105 -3.2138433504878443 106 7.7047343869913529 107 8.1672858759437226 108 -1.2769695237418821
		 109 -6.633527963604255 110 -7.482873957350141 111 -7.3204493522644043 112 -7.3204493522644043
		 113 -7.3204493522644043 114 -7.3204493522644043 115 -7.3204493522644043 116 -7.3204493522644043
		 117 -7.3204493522644043 118 -7.3204493522644043 119 -7.3204493522644043 120 -7.3204493522644043
		 121 -7.3204493522644043 122 -7.3204493522644043 123 -7.3204493522644043 127 -7.3486838340759268
		 128 -7.529214648691986 129 -7.8991882440840246 130 -9.3672675974108905 131 -12.090793793534667
		 132 -13.908385371222019 133 -14.236777083857513 134 -11.365577547942818 135 15.317726977323131
		 136 35.545769222600462 137 33.794225217967643 138 29.018522262573239 139 29.018522262573239
		 140 29.018522262573239 141 29.018522262573239 142 29.018522262573239 143 29.018522262573239
		 144 29.018522262573239 145 29.018522262573239 146 29.018522262573239 147 29.018522262573239
		 148 29.018522262573239 149 29.018522262573239 150 29.018522262573239 151 24.142484511176658
		 152 7.4605950128668681 153 -14.441386222839354 154 -13.496534222234656 155 -9.2366253494972472
		 156 -3.5908314872075802 157 -0.78022283794985237 158 -1.9273134494379858 159 -5.2719356325410747
		 160 -7.9992501976458676 161 -8.8260993678472488 162 -8.5793804316196365 163 -8.4677677154541016
		 164 -8.4677677154541016 165 -8.4677677154541016 166 -8.4677677154541016 167 -8.4677677154541016
		 168 -8.4677677154541016 169 -8.4677677154541016 170 -8.4677677154541016 171 -8.4677677154541016
		 172 -8.4677677154541016 173 -8.4677677154541016 174 -8.4677677154541016 175 -8.4677677154541016;
createNode animCurveTA -n "J_hook_R_rotateX";
	rename -uid "A2C73BF2-44C8-D34D-AF89-F385907BDBAA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 9.3500003814697266 2 9.3500003814697266
		 3 9.3500003814697266 4 9.3500003814697266 5 9.3500003814697266 6 9.3500003814697266
		 7 9.3500003814697266 8 9.3500003814697266 9 9.3500003814697266 10 9.3500003814697266
		 11 9.3500003814697266 12 9.3500003814697266 13 9.3500003814697266 14 9.3500003814697266
		 15 9.3500003814697266 16 9.3500003814697266 17 9.3500003814697266 18 9.3500003814697266
		 19 9.3500003814697266 20 9.3500003814697266 21 9.3500003814697266 22 9.3500003814697266
		 23 9.3500003814697266 24 9.3500003814697266 25 9.3500003814697266 26 9.3500003814697266
		 27 9.3500003814697266 28 9.3500003814697266 29 9.3500003814697266 30 9.3500003814697266
		 31 9.3500003814697266 32 9.3500003814697266 33 9.3500003814697266 34 9.3500003814697266
		 38 9.3500003814697266 39 9.3500003814697266 40 9.3500003814697266 41 9.3500003814697266
		 42 9.3500003814697266 43 9.3500003814697266 44 9.3500003814697266 45 9.3500003814697266
		 46 9.3500003814697266 47 9.3500003814697266 48 9.3500003814697266 49 9.3500003814697266
		 50 9.3500003814697266 51 9.3500003814697266 52 9.3500003814697266 53 9.3500003814697266
		 54 9.3500003814697266 55 9.3500003814697266 56 9.3500003814697266 57 9.3500003814697266
		 58 9.3500003814697266 59 9.3500003814697266 60 9.3500003814697266 61 9.3500003814697266
		 62 9.3500003814697266 63 9.3500003814697266 64 9.3500003814697266 65 9.3500003814697266
		 66 9.3500003814697266 67 9.3500003814697266 68 9.3500003814697266 69 9.3500003814697266
		 70 9.3500003814697266 71 9.3500003814697266 72 9.3500003814697266 73 9.3500003814697266
		 74 9.3500003814697266 75 9.3500003814697266 76 9.3500003814697266 80 9.3500003814697266
		 81 9.3500003814697266 82 9.3500003814697266 83 9.3500003814697266 84 9.3500003814697266
		 85 9.3500003814697266 86 9.3500003814697266 87 9.3500003814697266 88 9.3500003814697266
		 89 9.3500003814697266 90 9.3500003814697266 91 9.3500003814697266 92 9.3500003814697266
		 93 9.3500003814697266 94 9.3500003814697266 95 9.3500003814697266 96 9.3500003814697266
		 97 9.3500003814697266 98 9.3500003814697266 99 9.3500003814697266 100 9.3500003814697266
		 101 9.3500003814697266 102 9.3500003814697266 103 9.3500003814697266 104 9.3500003814697266
		 105 9.3500003814697266 106 9.3500003814697266 107 9.3500003814697266 108 9.3500003814697266
		 109 9.3500003814697266 110 9.3500003814697266 111 9.3500003814697266 112 9.3500003814697266
		 113 9.3500003814697266 114 9.3500003814697266 115 9.3500003814697266 116 9.3500003814697266
		 117 9.3500003814697266 118 9.3500003814697266 119 9.3500003814697266 120 9.3500003814697266
		 121 9.3500003814697266 122 9.3500003814697266 123 9.3500003814697266 127 9.3500003814697266
		 128 9.3500003814697266 129 9.3500003814697266 130 9.3500003814697266 131 9.3500003814697266
		 132 9.3500003814697266 133 9.3500003814697266 134 9.3500003814697266 135 9.3500003814697266
		 136 9.3500003814697266 137 9.3500003814697266 138 9.3500003814697266 139 9.3500003814697266
		 140 9.3500003814697266 141 9.3500003814697266 142 9.3500003814697266 143 9.3500003814697266
		 144 9.3500003814697266 145 9.3500003814697266 146 9.3500003814697266 147 9.3500003814697266
		 148 9.3500003814697266 149 9.3500003814697266 150 9.3500003814697266 151 9.3500003814697266
		 152 9.3500003814697266 153 9.3500003814697266 154 9.3500003814697266 155 9.3500003814697266
		 156 9.3500003814697266 157 9.3500003814697266 158 9.3500003814697266 159 9.3500003814697266
		 160 9.3500003814697266 161 9.3500003814697266 162 9.3500003814697266 163 9.3500003814697266
		 164 9.3500003814697266 165 9.3500003814697266 166 9.3500003814697266 167 9.3500003814697266
		 168 9.3500003814697266 169 9.3500003814697266 170 9.3500003814697266 171 9.3500003814697266
		 172 9.3500003814697266 173 9.3500003814697266 174 9.3500003814697266 175 9.3500003814697266;
createNode animCurveTA -n "J_hook_R_rotateZ";
	rename -uid "53662152-4F37-1B46-6045-15B1C5881167";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.60000002384185791 2 -0.60000002384185791
		 3 -0.60000002384185791 4 -0.60000002384185791 5 -0.60000002384185791 6 -0.60000002384185791
		 7 -0.60000002384185791 8 -0.60000002384185791 9 -0.60000002384185791 10 -0.60000002384185791
		 11 -0.60000002384185791 12 -0.60000002384185791 13 -0.60000002384185791 14 -0.60000002384185791
		 15 -0.60000002384185791 16 -0.60000002384185791 17 -0.60000002384185791 18 -0.60000002384185791
		 19 -0.60000002384185791 20 -0.60000002384185791 21 -0.60000002384185791 22 -0.60000002384185791
		 23 -0.60000002384185791 24 -0.60000002384185791 25 -0.60000002384185791 26 -0.60000002384185791
		 27 -0.60000002384185791 28 -0.60000002384185791 29 -0.60000002384185791 30 -0.60000002384185791
		 31 -0.60000002384185791 32 -0.60000002384185791 33 -0.60000002384185791 34 -0.60000002384185791
		 38 -0.60000002384185791 39 -0.60000002384185791 40 -0.60000002384185791 41 -0.60000002384185791
		 42 -0.60000002384185791 43 -0.60000002384185791 44 -0.60000002384185791 45 -0.60000002384185791
		 46 -0.60000002384185791 47 -0.60000002384185791 48 -0.60000002384185791 49 -0.60000002384185791
		 50 -0.60000002384185791 51 -0.60000002384185791 52 -0.60000002384185791 53 -0.60000002384185791
		 54 -0.60000002384185791 55 -0.60000002384185791 56 -0.60000002384185791 57 -0.60000002384185791
		 58 -0.60000002384185791 59 -0.60000002384185791 60 -0.60000002384185791 61 -0.60000002384185791
		 62 -0.60000002384185791 63 -0.60000002384185791 64 -0.60000002384185791 65 -0.60000002384185791
		 66 -0.60000002384185791 67 -0.60000002384185791 68 -0.60000002384185791 69 -0.60000002384185791
		 70 -0.60000002384185791 71 -0.60000002384185791 72 -0.60000002384185791 73 -0.60000002384185791
		 74 -0.60000002384185791 75 -0.60000002384185791 76 -0.60000002384185791 80 -0.60000002384185791
		 81 -0.60000002384185791 82 -0.60000002384185791 83 -0.60000002384185791 84 -0.60000002384185791
		 85 -0.60000002384185791 86 -0.60000002384185791 87 -0.60000002384185791 88 -0.60000002384185791
		 89 -0.60000002384185791 90 -0.60000002384185791 91 -0.60000002384185791 92 -0.60000002384185791
		 93 -0.60000002384185791 94 -0.60000002384185791 95 -0.60000002384185791 96 -0.60000002384185791
		 97 -0.60000002384185791 98 -0.60000002384185791 99 -0.60000002384185791 100 -0.60000002384185791
		 101 -0.60000002384185791 102 -0.60000002384185791 103 -0.60000002384185791 104 -0.60000002384185791
		 105 -0.60000002384185791 106 -0.60000002384185791 107 -0.60000002384185791 108 -0.60000002384185791
		 109 -0.60000002384185791 110 -0.60000002384185791 111 -0.60000002384185791 112 -0.60000002384185791
		 113 -0.60000002384185791 114 -0.60000002384185791 115 -0.60000002384185791 116 -0.60000002384185791
		 117 -0.60000002384185791 118 -0.60000002384185791 119 -0.60000002384185791 120 -0.60000002384185791
		 121 -0.60000002384185791 122 -0.60000002384185791 123 -0.60000002384185791 127 -0.60000002384185791
		 128 -0.60000002384185791 129 -0.60000002384185791 130 -0.60000002384185791 131 -0.60000002384185791
		 132 -0.60000002384185791 133 -0.60000002384185791 134 -0.60000002384185791 135 -0.60000002384185791
		 136 -0.60000002384185791 137 -0.60000002384185791 138 -0.60000002384185791 139 -0.60000002384185791
		 140 -0.60000002384185791 141 -0.60000002384185791 142 -0.60000002384185791 143 -0.60000002384185791
		 144 -0.60000002384185791 145 -0.60000002384185791 146 -0.60000002384185791 147 -0.60000002384185791
		 148 -0.60000002384185791 149 -0.60000002384185791 150 -0.60000002384185791 151 -0.60000002384185791
		 152 -0.60000002384185791 153 -0.60000002384185791 154 -0.60000002384185791 155 -0.60000002384185791
		 156 -0.60000002384185791 157 -0.60000002384185791 158 -0.60000002384185791 159 -0.60000002384185791
		 160 -0.60000002384185791 161 -0.60000002384185791 162 -0.60000002384185791 163 -0.60000002384185791
		 164 -0.60000002384185791 165 -0.60000002384185791 166 -0.60000002384185791 167 -0.60000002384185791
		 168 -0.60000002384185791 169 -0.60000002384185791 170 -0.60000002384185791 171 -0.60000002384185791
		 172 -0.60000002384185791 173 -0.60000002384185791 174 -0.60000002384185791 175 -0.60000002384185791;
createNode animCurveTA -n "J_jaw_rotateX";
	rename -uid "2795D118-4C90-DE4B-932F-7D939B9C3492";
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
	rename -uid "D9B78D86-4FD1-ACAC-C27D-5883EE70DA54";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 56.808349609375 2 56.808349609375 3 56.808349609375
		 4 56.808349609375 5 61.883310679987545 6 80.298783131667804 7 102.34042037965206
		 8 115.36863531494124 9 118.24624633789061 10 118.24624633789061 11 118.24624633789061
		 12 117.13442528940682 13 100.75701837716835 14 77.590271573864783 15 64.511253356933594
		 16 64.511253356933594 17 64.511253356933594 18 64.564828826904289 19 65.194125075301372
		 20 65.64627068381732 21 64.381700287955184 22 61.156792923685735 23 57.690171444497139
		 24 56.808349609375 25 56.808349609375 26 56.808349609375 27 56.808349609375 28 56.808349609375
		 29 56.808349609375 30 56.808349609375 31 56.808349609375 32 56.808349609375 33 56.808349609375
		 34 56.808349609375 38 57.830375671386719 39 69.548939447772696 40 92.206848193447513
		 41 110.72213912963902 42 117.33468137359615 43 127.69249603481661 44 151.90533719803804
		 45 160.90008012711914 46 159.01814115859042 47 158.51381835937505 48 159.10186920913381
		 49 147.96097183663437 50 118.24624633789061 51 118.24624633789061 52 118.24624633789061
		 53 118.24624633789061 54 113.40834816119111 55 89.894981235233729 56 64.511253356933594
		 57 57.97165581776175 58 57.115891450375926 59 57.053377404358919 60 56.808349609375
		 61 56.808349609375 62 56.808349609375 63 56.808349609375 64 56.808349609375 65 56.808349609375
		 66 56.808349609375 67 56.808349609375 68 56.808349609375 69 56.808349609375 70 56.808349609375
		 71 56.808349609375 72 56.808349609375 73 56.808349609375 74 56.808349609375 75 56.808349609375
		 76 56.808349609375 80 56.808349609375 81 71.261666518403558 82 96.771313695226326
		 83 114.9961515888553 84 114.366880419932 85 101.0365101827115 86 84.488130673437837
		 87 69.607886242380033 88 66.964638398780053 89 82.657640889770676 90 104.07574300441638
		 91 113.82744293212885 92 102.4159235919803 93 84.087792230946945 94 64.729502491833728
		 95 50.048917983599594 96 43.562171246210688 97 41.746698680945805 98 42.396910624796007
		 99 44.07753780353314 100 46.964394200286065 101 47.543279517264587 102 47.392570495605469
		 103 57.323227525341409 104 64.204571113028436 105 64.576534370938134 106 65.286415051664633
		 107 65.779118467671537 108 64.52736697944006 109 61.31807671950461 110 57.792935487247675
		 111 56.808349609375 112 56.808349609375 113 56.808349609375 114 56.808349609375 115 56.808349609375
		 116 56.808349609375 117 56.808349609375 118 56.808349609375 119 56.808349609375 120 56.808349609375
		 121 56.808349609375 122 56.808349609375 123 56.808349609375 127 56.808349609375 128 57.440292184693512
		 129 58.695646948449415 130 59.534028693615973 131 59.946971112504251 132 61.677915245831642
		 133 67.50688029835851 134 78.157254387264899 135 91.19120872244595 136 104.21548716245415
		 137 114.65624747334692 138 118.24624633789061 139 118.24624633789061 140 118.24624633789061
		 141 118.24624633789061 142 118.24624633789061 143 121.82214376231592 144 128.26876219707927
		 145 131.16554638496712 146 129.80537973047757 147 129.15772951804703 148 129.93431591041718
		 149 129.06433876996138 150 123.96030301896947 151 110.00598179652214 152 83.652685335101097
		 153 56.808349609375 154 62.15855753185641 155 65.425281618455642 156 64.587411736634309
		 157 65.136699408803651 158 65.65636325916951 159 65.133732652583092 160 62.972694916449306
		 161 59.816220679891309 162 57.278327106625071 163 56.808349609375 164 56.808349609375
		 165 56.808349609375 166 56.808349609375 167 56.808349609375 168 56.808349609375 169 56.808349609375
		 170 56.808349609375 171 56.808349609375 172 56.808349609375 173 56.808349609375 174 56.808349609375
		 175 56.808349609375;
createNode animCurveTA -n "J_knee_L_rotateY";
	rename -uid "6A041F94-432E-826E-522D-4A879006FA1C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 5.1245722770690918 2 5.1245722770690918
		 3 5.1245722770690918 4 5.1245722770690918 5 5.5823747364015324 6 7.2435987359285594
		 7 9.2319324342450688 8 10.407182983398421 9 10.666767120361328 10 10.666767120361328
		 11 10.666767120361328 12 10.566471814668887 13 9.0890966145907583 14 6.9992689439788256
		 15 5.8194360733032227 16 5.8194360733032227 17 5.8194360733032227 18 5.8242690620422364
		 19 5.8810367888041917 20 5.9218239569554525 21 5.8077496088210045 22 5.5168369967757114
		 23 5.2041196656875863 24 5.1245722770690918 25 5.1245722770690918 26 5.1245722770690918
		 27 5.1245722770690918 28 5.1245722770690918 29 5.1245722770690918 30 5.1245722770690918
		 31 5.1245722770690918 32 5.1245722770690918 33 5.1245722770690918 34 5.1245722770690918
		 38 5.2167668342590332 39 6.2738763909793995 40 8.3178027171423565 41 9.9880317497253746
		 42 10.584536730607347 43 11.518894634030286 44 14.496722678483094 45 15.927620800303753
		 46 15.572931785280188 47 15.477882652282728 48 15.58871297670383 49 13.587376090626208
		 50 10.666767120361328 51 10.666767120361328 52 10.666767120361328 53 10.666767120361328
		 54 10.230349513666949 55 8.1092534124999052 56 5.8194360733032227 57 5.2295114821292952
		 58 5.1523149221689524 59 5.146675596504795 60 5.1245722770690918 61 5.1245722770690918
		 62 5.1245722770690918 63 5.1245722770690918 64 5.1245722770690918 65 5.1245722770690918
		 66 5.1245722770690918 67 5.1245722770690918 68 5.1245722770690918 69 5.1245722770690918
		 70 5.1245722770690918 71 5.1245722770690918 72 5.1245722770690918 73 5.1245722770690918
		 74 5.1245722770690918 75 5.1245722770690918 76 5.1245722770690918 80 5.1245722770690918
		 81 6.428378185130577 82 8.7295542224815854 83 10.373581565160343 84 10.316816835442348
		 85 9.1143091913526515 86 7.621511751210619 87 6.2791939340805598 88 6.0407512904476324
		 89 7.4563869459488759 90 9.3884732891325466 91 10.26815433502197 92 9.2387436366802955
		 93 7.5853982641881661 94 5.8391242316865553 95 4.5148166348252543 96 3.9296596845599217
		 97 3.7658893788499488 98 3.8245438803491121 99 3.9761498763107128 100 4.236567445099352
		 101 4.288787751339731 102 4.2751927375793457 103 5.1710181085625599 104 5.7917712915580237
		 105 5.8253249309470467 106 5.8893622124493135 107 5.9338076862287359 108 5.8208896524417559
		 109 5.5313857323150231 110 5.2133898107121626 111 5.1245722770690918 112 5.1245722770690918
		 113 5.1245722770690918 114 5.1245722770690918 115 5.1245722770690918 116 5.1245722770690918
		 117 5.1245722770690918 118 5.1245722770690918 119 5.1245722770690918 120 5.1245722770690918
		 121 5.1245722770690918 122 5.1245722770690918 123 5.1245722770690918 127 5.1245722770690918
		 128 5.181578585559012 129 5.2948215189754499 130 5.3704501697846814 131 5.4077012483574869
		 132 5.5638464365772045 133 6.0896658663036307 134 7.0504158869892333 135 8.2261834862451622
		 136 9.4010781770093423 137 10.342920243010228 138 10.666767120361328 139 10.666767120361328
		 140 10.666767120361328 141 10.666767120361328 142 10.666767120361328 143 10.989341776984068
		 144 11.570878940437922 145 11.832192014236032 146 11.70949348178323 147 11.651070515757517
		 148 11.721124906975394 149 11.642645890474322 150 11.182221001722425 151 9.9234286028804721
		 152 7.5461481527199705 153 5.1245722770690918 154 5.6072040269674943 155 5.9018888780803112
		 156 5.8263062137904624 157 5.8758568833938654 158 5.922734197532848 159 5.8755889542046038
		 160 5.6806456884498377 161 5.395906600368261 162 5.1669678900128337 163 5.1245722770690918
		 164 5.1245722770690918 165 5.1245722770690918 166 5.1245722770690918 167 5.1245722770690918
		 168 5.1245722770690918 169 5.1245722770690918 170 5.1245722770690918 171 5.1245722770690918
		 172 5.1245722770690918 173 5.1245722770690918 174 5.1245722770690918 175 5.1245722770690918;
createNode animCurveTA -n "J_knee_L_rotateZ";
	rename -uid "05ABF95E-47B5-4FAF-B248-27BCC5D40398";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -17.155031204223633 2 -17.155031204223633
		 3 -17.155031204223633 4 -17.155031204223633 5 -18.687572405954718 6 -24.248690187335093
		 7 -30.904841060823451 8 -34.839112976074169 9 -35.708095550537109 10 -35.708095550537109
		 11 -35.708095550537109 12 -35.372346827331789 13 -30.426682977983084 14 -23.430770179407972
		 15 -19.481159210205078 16 -19.481159210205078 17 -19.481159210205078 18 -19.497338352203368
		 19 -19.687374461757898 20 -19.823913057728689 21 -19.442037859521765 22 -18.46817755817559
		 23 -17.421323582428652 24 -17.155031204223633 25 -17.155031204223633 26 -17.155031204223633
		 27 -17.155031204223633 28 -17.155031204223633 29 -17.155031204223633 30 -17.155031204223633
		 31 -17.155031204223633 32 -17.155031204223633 33 -17.155031204223633 34 -17.155031204223633
		 38 -17.463663101196289 39 -21.002444708846852 40 -27.844698484482386 41 -33.435958557129013
		 42 -35.432819768905631 43 -38.560682306842679 44 -35.819293727803057 45 -27.602820109672383
		 46 -30.929223507300645 47 -31.820630722045788 48 -30.781223236750645 49 -42.01206300869832
		 50 -35.708095550537109 51 -35.708095550537109 52 -35.708095550537109 53 -35.708095550537109
		 54 -34.247143235686615 55 -27.146558025623477 56 -19.481159210205078 57 -17.506326870008408
		 58 -17.247902547631945 59 -17.229024563127631 60 -17.155031204223633 61 -17.155031204223633
		 62 -17.155031204223633 63 -17.155031204223633 64 -17.155031204223633 65 -17.155031204223633
		 66 -17.155031204223633 67 -17.155031204223633 68 -17.155031204223633 69 -17.155031204223633
		 70 -17.155031204223633 71 -17.155031204223633 72 -17.155031204223633 73 -17.155031204223633
		 74 -17.155031204223633 75 -17.155031204223633 76 -17.155031204223633 80 -17.155031204223633
		 81 -21.519655866071727 82 -29.223077822463832 83 -34.726629701358164 84 -34.536601789059212
		 85 -30.511085878409485 86 -25.51379284286584 87 -21.020246321133229 88 -20.222034524765071
		 89 -24.96101964036772 90 -31.428876215834272 91 -34.373699760436985 92 -30.927642887108174
		 93 -25.392897740750165 94 -19.547065954429613 95 -15.113811629329263 96 -13.154938992683567
		 97 -12.606701010607537 98 -12.803052671018095 99 -13.310569897544632 100 -14.182344819635755
		 101 -14.357157508588971 102 -14.311646461486816 103 -17.310513957558889 104 -19.388547767966763
		 105 -19.50087259460469 106 -19.715244116170069 107 -19.864029754889255 108 -19.486024098959909
		 109 -18.516882070924144 110 -17.452356929808261 111 -17.155031204223633 112 -17.155031204223633
		 113 -17.155031204223633 114 -17.155031204223633 115 -17.155031204223633 116 -17.155031204223633
		 117 -17.155031204223633 118 -17.155031204223633 119 -17.155031204223633 120 -17.155031204223633
		 121 -17.155031204223633 122 -17.155031204223633 123 -17.155031204223633 127 -17.155031204223633
		 128 -17.345865141479347 129 -17.724957986872198 130 -17.978132680443675 131 -18.102833673495002
		 132 -18.625546037416136 133 -20.385781645628953 134 -23.60199147153055 135 -27.537994032555847
		 136 -31.471074825559455 137 -34.623986006731883 138 -35.708095550537109 139 -35.708095550537109
		 140 -35.708095550537109 141 -35.708095550537109 142 -35.708095550537109 143 -36.787947027342632
		 144 -38.734704491612028 145 -39.609476265440186 146 -39.198729919744984 147 -39.003151082518968
		 148 -39.237667206219257 149 -38.974951632378065 150 -37.433630375983931 151 -33.219694144409907
		 152 -25.261505287720286 153 -17.155031204223633 154 -18.770690038106896 155 -19.757177779700484
		 156 -19.504158029266765 157 -19.670032641847921 158 -19.826959841699015 159 -19.669136579446242
		 160 -19.01654434290058 161 -18.063351243576207 162 -17.296954729258612 163 -17.155031204223633
		 164 -17.155031204223633 165 -17.155031204223633 166 -17.155031204223633 167 -17.155031204223633
		 168 -17.155031204223633 169 -17.155031204223633 170 -17.155031204223633 171 -17.155031204223633
		 172 -17.155031204223633 173 -17.155031204223633 174 -17.155031204223633 175 -17.155031204223633;
createNode animCurveTA -n "J_knee_R_rotateX";
	rename -uid "9E31B03B-4CD4-6B76-2C13-D2B2FBFB1A30";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 57.830375671386719 2 65.640651389608607
		 3 70.838388122480822 4 65.834602365801871 5 75.007923511522108 6 107.31303479024386
		 7 155.34374624155015 8 158.04754821777345 9 157.56488037109375 10 157.56488037109375
		 11 157.56488037109375 12 157.54881946392447 13 150.56985329682607 14 95.43971264827519
		 15 65.412872314453125 16 78.598881463391251 17 101.96557499905042 18 118.74111770629881
		 19 118.91521927537717 20 108.48689983554762 21 92.021859806307631 22 74.395572133483114
		 23 60.159584617939089 24 56.808349609375 25 56.808349609375 26 56.808349609375 27 56.808349609375
		 28 56.808349609375 29 56.808349609375 30 56.808349609375 31 56.808349609375 32 56.808349609375
		 33 56.808349609375 34 56.808349609375 38 57.830375671386719 39 63.0960371615773 40 70.030495244538699
		 41 68.910811614989981 42 64.47696311442057 43 74.254654045912474 44 104.6686876603875
		 45 154.1048868885683 46 158.1055408554985 47 157.56488037109375 48 157.56488037109375
		 49 157.56488037109375 50 157.56488037109375 51 157.56488037109375 52 157.56488037109375
		 53 157.56488037109375 54 153.62852019158169 55 128.70223971020957 56 65.412872314453125
		 57 61.318878522344221 58 61.087428749532123 59 63.001794250060136 60 64.582835886689239
		 61 65.061075498074899 62 64.652595443673647 63 62.545819162631531 64 59.550462937500924
		 65 57.285713605029258 66 56.808349609375 67 56.808349609375 68 56.808349609375 69 56.808349609375
		 70 56.808349609375 71 56.808349609375 72 56.808349609375 73 56.808349609375 74 56.808349609375
		 75 56.808349609375 76 56.808349609375 80 57.830375671386719 81 71.212733664691484
		 82 82.375089904648945 83 72.996159467437309 84 69.685087965102696 85 85.010269097159565
		 86 91.039271333412245 87 74.632537555305476 88 68.167178690611536 89 92.327622471750303
		 90 142.64496864637138 91 156.64161376953126 92 155.73371964945758 93 154.65361870016372
		 94 153.54388867101213 95 152.58077102375026 96 151.90534323445794 97 151.51320594605946
		 98 151.32620001168803 99 148.23967676658367 100 127.96679727862612 101 86.569077496074172
		 102 60.862064361572259 103 75.532811229822897 104 99.682940911960799 105 119.82244791347172
		 106 129.45517468936112 107 121.56393333237504 108 101.43770773381603 109 79.913299603286958
		 110 62.392585604200725 111 57.830375671386719 112 57.830375671386719 113 57.830375671386719
		 114 57.830375671386719 115 57.830375671386719 116 57.830375671386719 117 57.830375671386719
		 118 57.830375671386719 119 57.830375671386719 120 57.830375671386719 121 57.830375671386719
		 122 57.830375671386719 123 57.830375671386719 127 57.830375671386719 128 63.242260879497465
		 129 73.121475936830919 130 77.788584469743412 131 73.391016577866921 132 66.515374091414301
		 133 70.412127720758676 134 91.460523324356018 135 136.20046720672349 136 157.65855923625423
		 137 158.77970038414003 138 157.56488037109375 139 157.56488037109375 140 157.56488037109375
		 141 157.56488037109375 142 157.56488037109375 143 157.56488037109375 144 157.56488037109375
		 145 157.56488037109375 146 157.56488037109375 147 157.56488037109375 148 157.56488037109375
		 149 157.56488037109375 150 157.56488037109375 151 150.56875364512592 152 122.07194316915952
		 153 65.412872314453125 154 79.905398580804345 155 104.61379320188796 156 119.31579498326049
		 157 120.04467434102017 158 111.67134993607958 159 98.517220636614283 160 83.196489952372076
		 161 68.634243778549674 162 58.593362678553866 163 56.808349609375 164 56.808349609375
		 165 56.808349609375 166 56.808349609375 167 56.808349609375 168 56.808349609375 169 56.808349609375
		 170 56.808349609375 171 56.808349609375 172 56.808349609375 173 56.808349609375 174 56.808349609375
		 175 56.808349609375;
createNode animCurveTA -n "J_knee_R_rotateY";
	rename -uid "1FFF7B8A-4CC1-3FB8-58C6-6EBA509244FB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -5.2167668342590332 2 -5.921317303780798
		 3 -6.3901947297648585 4 -5.938812913509854 5 -6.7663207831657131 6 -9.6805028278700345
		 7 -14.880420217980356 8 -15.390005012512214 9 -15.299036979675293 10 -15.299036979675293
		 11 -15.299036979675293 12 -15.296009920353791 13 -14.524866436209129 14 -8.609433299276315
		 15 -5.9007697105407715 16 -7.0902542039021972 17 -9.1981184349060232 18 -10.711408319473268
		 19 -10.727112969082224 20 -9.7863949316176431 21 -8.301114880357904 22 -6.7110817146520576
		 23 -5.426880404454506 24 -5.1245722770690918 25 -5.1245722770690918 26 -5.1245722770690918
		 27 -5.1245722770690918 28 -5.1245722770690918 29 -5.1245722770690918 30 -5.1245722770690918
		 31 -5.1245722770690918 32 -5.1245722770690918 33 -5.1245722770690918 34 -5.1245722770690918
		 38 -5.2167668342590332 39 -5.6917723657869947 40 -6.3173160852931796 41 -6.2163120555877454
		 42 -5.8163429958820343 43 -6.6983695329328183 44 -9.4419612740782419 45 -14.706875642062789
		 46 -15.40093484435438 47 -15.299036979675293 48 -15.299036979675293 49 -15.299036979675293
		 50 -15.299036979675293 51 -15.299036979675293 52 -15.299036979675293 53 -15.299036979675293
		 54 -14.733069050552055 55 -11.609981266851792 56 -5.9007697105407715 57 -5.5314581066617379
		 58 -5.5105794731086624 59 -5.6832708051435841 60 -5.8258933941109632 61 -5.8690343379341829
		 62 -5.8321865712379877 63 -5.6421383183428233 64 -5.3719328942986095 65 -5.1676342722895203
		 66 -5.1245722770690918 67 -5.1245722770690918 68 -5.1245722770690918 69 -5.1245722770690918
		 70 -5.1245722770690918 71 -5.1245722770690918 72 -5.1245722770690918 73 -5.1245722770690918
		 74 -5.1245722770690918 75 -5.1245722770690918 76 -5.1245722770690918 80 -5.2167668342590332
		 81 -6.4239636100291788 82 -7.4308984933367812 83 -6.5848434601551524 84 -6.2861579765738513
		 85 -7.6686130568016191 86 -8.2124780173103034 87 -6.7324579273924687 88 -6.14923043892514
		 89 -8.3286974859011984 90 -13.321878938009622 91 -15.125027799606322 92 -14.953918700321191
		 93 -14.750352508363274 94 -14.541200353139105 95 -14.359681464450693 96 -14.232383180864813
		 97 -14.158477592610177 98 -14.123232821093127 99 -13.747936840472571 100 -11.543638919312246
		 101 -7.8092306850921229 102 -5.4902501106262207 103 -6.8136696185555055 104 -8.9922066567093761
		 105 -10.808953188633451 106 -11.677901974890924 107 -10.966048913253402 108 -9.1505005559308987
		 109 -7.2088251617408847 110 -5.6283155225507411 111 -5.2167668342590332 112 -5.2167668342590332
		 113 -5.2167668342590332 114 -5.2167668342590332 115 -5.2167668342590332 116 -5.2167668342590332
		 117 -5.2167668342590332 118 -5.2167668342590332 119 -5.2167668342590332 120 -5.2167668342590332
		 121 -5.2167668342590332 122 -5.2167668342590332 123 -5.2167668342590332 127 -5.2167668342590332
		 128 -5.704962646112179 129 -6.5961477779374755 130 -7.017158861481624 131 -6.6204629113787981
		 132 -6.0002241719928646 133 -6.3517429455598196 134 -8.2504779708238978 135 -12.637101125997154
		 136 -15.316692341293651 137 -15.527993838294428 138 -15.299036979675293 139 -15.299036979675293
		 140 -15.299036979675293 141 -15.299036979675293 142 -15.299036979675293 143 -15.299036979675293
		 144 -15.299036979675293 145 -15.299036979675293 146 -15.299036979675293 147 -15.299036979675293
		 148 -15.299036979675293 149 -15.299036979675293 150 -15.299036979675293 151 -14.367195599125496
		 152 -11.011875710975186 153 -5.9007697105407715 154 -7.2081127959923847 155 -9.4370089748781805
		 156 -10.763248863239275 157 -10.828998927456997 158 -10.073657832333403 159 -8.8870492430568522
		 160 -7.5049955994417186 161 -6.1913632511301717 162 -5.2855945286053458 163 -5.1245722770690918
		 164 -5.1245722770690918 165 -5.1245722770690918 166 -5.1245722770690918 167 -5.1245722770690918
		 168 -5.1245722770690918 169 -5.1245722770690918 170 -5.1245722770690918 171 -5.1245722770690918
		 172 -5.1245722770690918 173 -5.1245722770690918 174 -5.1245722770690918 175 -5.1245722770690918;
createNode animCurveTA -n "J_knee_R_rotateZ";
	rename -uid "8FFDED06-4490-2AC3-957C-2294E010DC84";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 17.463663101196289 2 19.822217471323864
		 3 21.391832882054022 4 19.88078577728335 5 22.650952865930059 6 32.406476516042581
		 7 37.423859070858796 8 32.6447807617187 9 33.497913360595703 10 33.497913360595703
		 11 33.497913360595703 12 33.526302612693954 13 33.391905407020111 14 28.820961333459813
		 15 19.75343132019043 16 23.735353296579085 17 30.791645122255659 18 35.857536827087401
		 19 35.910112358433842 20 32.760962127971005 21 27.788833295943064 22 22.466034397276196
		 23 18.167040082062172 24 17.155031204223633 25 17.155031204223633 26 17.155031204223633
		 27 17.155031204223633 28 17.155031204223633 29 17.155031204223633 30 17.155031204223633
		 31 17.155031204223633 32 17.155031204223633 33 17.155031204223633 34 17.155031204223633
		 38 17.463663101196289 39 19.05379136908784 40 21.147864672025044 41 20.809742507934491
		 42 19.470805104255675 43 22.423479129292463 44 31.607935606752594 45 38.19683447224098
		 46 32.542280038499555 47 33.497913360595703 48 33.497913360595703 49 33.497913360595703
		 50 33.497913360595703 51 33.497913360595703 52 33.497913360595703 53 33.497913360595703
		 54 35.045412774741322 55 38.865602979067972 56 19.75343132019043 57 18.517123756695778
		 58 18.447230390967153 59 19.025331666688544 60 19.502775737400761 61 19.647195165731471
		 62 19.523842884368626 63 18.887636262842591 64 17.983096797673046 65 17.299185614391259
		 66 17.155031204223633 67 17.155031204223633 68 17.155031204223633 69 17.155031204223633
		 70 17.155031204223633 71 17.155031204223633 72 17.155031204223633 73 17.155031204223633
		 74 17.155031204223633 75 17.155031204223633 76 17.155031204223633 80 17.463663101196289
		 81 21.50487781075082 82 24.875694960321706 83 22.043438781921459 84 21.043558288087727
		 85 25.671468873710065 86 27.492110897128274 87 22.537592985094857 88 20.585180269082272
		 89 27.881168728030243 90 40.493294153682399 91 35.129840660095226 92 36.734566477576081
		 93 38.643681795971709 94 40.605184885031562 95 42.307542604246976 96 43.501390825274868
		 97 44.194508488405319 98 44.525042243007086 99 43.903820576700205 100 38.643515362975137
		 101 26.142199456351037 102 18.379175186157227 103 22.809457809331562 104 30.102333333036395
		 105 36.184078099338436 106 39.092975528103985 107 36.709972366039423 108 30.632238473777058
		 109 24.132282481939583 110 18.841362420899582 111 17.463663101196289 112 17.463663101196289
		 113 17.463663101196289 114 17.463663101196289 115 17.463663101196289 116 17.463663101196289
		 117 17.463663101196289 118 17.463663101196289 119 17.463663101196289 120 17.463663101196289
		 121 17.463663101196289 122 17.463663101196289 123 17.463663101196289 127 17.463663101196289
		 128 19.09794805008061 129 22.081280655785385 130 23.490658382522035 131 22.16267860045815
		 132 20.086364868305139 133 21.263110673030351 134 27.619321870557126 135 39.704339534684657
		 136 33.332333771773335 137 31.35067569601291 138 33.497913360595703 139 33.497913360595703
		 140 33.497913360595703 141 33.497913360595703 142 33.497913360595703 143 33.497913360595703
		 144 33.497913360595703 145 33.497913360595703 146 33.497913360595703 147 33.497913360595703
		 148 33.497913360595703 149 33.497913360595703 150 33.497913360595703 151 35.287365426853135
		 152 36.863381399130454 153 19.75343132019043 154 24.129896898448113 155 31.591355394155883
		 156 36.031078997652557 157 36.251183664401388 158 33.722603475191086 159 29.750308815212463
		 160 25.123741874864887 161 20.726223947417914 162 17.694070549621088 163 17.155031204223633
		 164 17.155031204223633 165 17.155031204223633 166 17.155031204223633 167 17.155031204223633
		 168 17.155031204223633 169 17.155031204223633 170 17.155031204223633 171 17.155031204223633
		 172 17.155031204223633 173 17.155031204223633 174 17.155031204223633 175 17.155031204223633;
createNode animCurveTA -n "J_pelvis_rotateX";
	rename -uid "C53E5C64-4325-4DFB-14F2-36BBA8F72A7C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.5199999809265137 2 2.5199999809265137
		 3 2.5199999809265137 4 2.5199999809265137 5 2.5199999809265137 6 2.5199999809265137
		 7 2.5199999809265137 8 2.5199999809265137 9 2.5199999809265137 10 2.5199999809265137
		 11 2.5199999809265137 12 2.4951991531441351 13 2.1235992186984975 14 1.5579016991653027
		 15 1.2599999904632568 16 1.2599999904632568 17 1.2599999904632568 18 1.2599999904632568
		 19 1.2599999904632568 20 1.2599999904632568 21 1.2599999904632568 22 1.2599999904632568
		 23 1.2599999904632568 24 1.2599999904632568 25 1.2599999904632568 26 1.2599999904632568
		 27 1.2599999904632568 28 1.2599999904632568 29 1.2599999904632568 30 1.2599999904632568
		 31 1.2599999904632568 32 1.2599999904632568 33 1.2599999904632568 34 1.2599999904632568
		 38 2.5199999809265137 39 2.5199999809265137 40 2.5199999809265137 41 2.5199999809265137
		 42 2.5199999809265137 43 2.5199999809265137 44 2.5199999809265137 45 2.5199999809265137
		 46 2.5199999809265137 47 2.433374938964838 48 2.0399263907649527 49 1.5242225923550148
		 50 1.2599999904632568 51 1.2599999904632568 52 1.2599999904632568 53 1.2599999904632568
		 54 1.2599999904632568 55 1.2599999904632568 56 1.2599999904632568 57 1.2599999904632568
		 58 1.2599999904632568 59 1.2599999904632568 60 1.2599999904632568 61 1.2599999904632568
		 62 1.2599999904632568 63 1.2599999904632568 64 1.2599999904632568 65 1.2599999904632568
		 66 1.2599999904632568 67 1.2599999904632568 68 1.2599999904632568 69 1.2599999904632568
		 70 1.2599999904632568 71 1.2599999904632568 72 1.2599999904632568 73 1.2599999904632568
		 74 1.2599999904632568 75 1.2599999904632568 76 1.2599999904632568 80 2.5199999809265137
		 81 2.5199999809265137 82 2.5199999809265137 83 2.5199999809265137 84 2.5199999809265137
		 85 2.5199999809265137 86 2.5199999809265137 87 2.5199999809265137 88 2.5199999809265137
		 89 2.5199999809265137 90 2.5199999809265137 91 2.5199999809265137 92 2.5199999809265137
		 93 2.5199999809265137 94 2.5199999809265137 95 2.5199999809265137 96 2.3114809708403592
		 97 1.8359238114385383 98 1.421052928548791 99 1.2599999904632568 100 1.2599999904632568
		 101 1.2599999904632568 102 1.2599999904632568 103 1.2599999904632568 104 1.2599999904632568
		 105 1.2599999904632568 106 1.2599999904632568 107 1.2599999904632568 108 1.2599999904632568
		 109 1.2599999904632568 110 1.2599999904632568 111 1.2599999904632568 112 1.2599999904632568
		 113 1.2599999904632568 114 1.2599999904632568 115 1.2599999904632568 116 1.2599999904632568
		 117 1.2599999904632568 118 1.2599999904632568 119 1.2599999904632568 120 1.2599999904632568
		 121 1.2599999904632568 122 1.2599999904632568 123 1.2599999904632568 127 2.5199999809265137
		 128 2.5199999809265137 129 2.5199999809265137 130 2.5199999809265137 131 2.5199999809265137
		 132 2.5199999809265137 133 2.4854545773636696 134 2.3062921252283166 135 1.9873100373825423
		 136 1.6302491959163019 137 1.3493089479322038 138 1.2599999904632568 139 1.2599999904632568
		 140 1.2599999904632568 141 1.2599999904632568 142 1.2599999904632568 143 1.2599999904632568
		 144 1.2599999904632568 145 1.2599999904632568 146 1.2599999904632568 147 1.2599999904632568
		 148 1.2599999904632568 149 1.2599999904632568 150 1.2599999904632568 151 1.2599999904632568
		 152 1.2599999904632568 153 1.2599999904632568 154 1.2599999904632568 155 1.2599999904632568
		 156 1.2599999904632568 157 1.2599999904632568 158 1.2599999904632568 159 1.2599999904632568
		 160 1.2599999904632568 161 1.2599999904632568 162 1.2599999904632568 163 1.2599999904632568
		 164 1.2599999904632568 165 1.2599999904632568 166 1.2599999904632568 167 1.2599999904632568
		 168 1.2599999904632568 169 1.2599999904632568 170 1.2599999904632568 171 1.2599999904632568
		 172 1.2599999904632568 173 1.2599999904632568 174 1.2599999904632568 175 1.2599999904632568;
createNode animCurveTL -n "J_pelvis_translateY";
	rename -uid "5B3FFD0D-433D-13CF-A1C6-979B774319C6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 75.344047546386719 2 75.344047546386719
		 3 75.344047546386719 4 75.344047546386719 5 75.344047546386719 6 75.344047546386719
		 7 75.344047546386719 8 75.344047546386719 9 75.344047546386719 10 75.344047546386719
		 11 75.344047546386719 12 75.344047546386719 13 75.344047546386719 14 75.344047546386719
		 15 75.344047546386719 16 75.344047546386719 17 75.344047546386719 18 75.344047546386719
		 19 75.344047546386719 20 75.344047546386719 21 75.344047546386719 22 75.344047546386719
		 23 75.344047546386719 24 75.344047546386719 25 75.344047546386719 26 75.344047546386719
		 27 75.344047546386719 28 75.344047546386719 29 75.344047546386719 30 75.344047546386719
		 31 75.344047546386719 32 75.344047546386719 33 75.344047546386719 34 75.344047546386719
		 38 75.344047546386719 39 75.344047546386719 40 75.344047546386719 41 75.344047546386719
		 42 75.344047546386719 43 75.344047546386719 44 75.344047546386719 45 75.344047546386719
		 46 75.344047546386719 47 75.344047546386719 48 75.344047546386719 49 75.344047546386719
		 50 75.344047546386719 51 75.344047546386719 52 75.344047546386719 53 75.344047546386719
		 54 75.344047546386719 55 75.344047546386719 56 75.344047546386719 57 75.344047546386719
		 58 75.344047546386719 59 75.344047546386719 60 75.344047546386719 61 75.344047546386719
		 62 75.344047546386719 63 75.344047546386719 64 75.344047546386719 65 75.344047546386719
		 66 75.344047546386719 67 75.344047546386719 68 75.344047546386719 69 75.344047546386719
		 70 75.344047546386719 71 75.344047546386719 72 75.344047546386719 73 75.344047546386719
		 74 75.344047546386719 75 75.344047546386719 76 75.344047546386719 80 75.344047546386719
		 81 75.344047546386719 82 75.344047546386719 83 75.344047546386719 84 75.344047546386719
		 85 75.344047546386719 86 75.344047546386719 87 75.344047546386719 88 75.344047546386719
		 89 75.344047546386719 90 75.344047546386719 91 75.344047546386719 92 75.344047546386719
		 93 75.344047546386719 94 75.344047546386719 95 75.344047546386719 96 75.344047546386719
		 97 75.344047546386719 98 75.344047546386719 99 75.344047546386719 100 75.344047546386719
		 101 75.344047546386719 102 75.344047546386719 103 75.344047546386719 104 75.344047546386719
		 105 75.344047546386719 106 75.344047546386719 107 75.344047546386719 108 75.344047546386719
		 109 75.344047546386719 110 75.344047546386719 111 75.344047546386719 112 75.344047546386719
		 113 75.344047546386719 114 75.344047546386719 115 75.344047546386719 116 75.344047546386719
		 117 75.344047546386719 118 75.344047546386719 119 75.344047546386719 120 75.344047546386719
		 121 75.344047546386719 122 75.344047546386719 123 75.344047546386719 127 75.344047546386719
		 128 75.344047546386719 129 75.344047546386719 130 75.344047546386719 131 75.344047546386719
		 132 75.344047546386719 133 75.344047546386719 134 75.344047546386719 135 75.344047546386719
		 136 75.344047546386719 137 75.344047546386719 138 75.344047546386719 139 75.344047546386719
		 140 75.344047546386719 141 75.344047546386719 142 75.344047546386719 143 75.344047546386719
		 144 75.344047546386719 145 75.344047546386719 146 75.344047546386719 147 75.344047546386719
		 148 75.344047546386719 149 75.344047546386719 150 75.344047546386719 151 75.344047546386719
		 152 75.344047546386719 153 75.344047546386719 154 75.344047546386719 155 75.344047546386719
		 156 75.344047546386719 157 75.344047546386719 158 75.344047546386719 159 75.344047546386719
		 160 75.344047546386719 161 75.344047546386719 162 75.344047546386719 163 75.344047546386719
		 164 75.344047546386719 165 75.344047546386719 166 75.344047546386719 167 75.344047546386719
		 168 75.344047546386719 169 75.344047546386719 170 75.344047546386719 171 75.344047546386719
		 172 75.344047546386719 173 75.344047546386719 174 75.344047546386719 175 75.344047546386719;
createNode animCurveTA -n "J_root_rotateX";
	rename -uid "F3A567FE-4E37-CBF1-CF7E-13B2DD350547";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1080 2 1077.0960362557132 3 1074.1678539528361
		 4 1070.4285025244471 5 1065.1837455918187 6 1058.5743087005615 7 1051.192279517245
		 8 1043.7301923828129 9 1036.8793491533243 10 1030.7465005774984 11 1024.5652376680957
		 12 1017.2078534452476 13 1006.1989633015227 14 995.17248734112184 15 990.00000000000011
		 16 992.19355516581641 17 996.03143622448988 18 997.96529528808605 19 997.46207993955034
		 20 996.3057753241402 21 994.6698185047228 22 992.81640882772331 23 991.00260232419396
		 24 990.00000000000011 25 990.00000000000011 26 990.00000000000011 27 990.00000000000011
		 28 990.00000000000011 29 990.00000000000011 30 990.00000000000011 31 990.00000000000011
		 32 990.00000000000011 33 990.00000000000011 34 990.00000000000011 38 1080 39 1085.4574833523495
		 40 1091.9714399704706 41 1100.6185424804692 42 1112.3871586710609 43 1127.9749974136869
		 44 1147.5130117513445 45 1170.486942874415 46 1196.0128978350381 47 1222.2233691406257
		 48 1247.72457044983 49 1271.1957272282825 50 1291.5640656476708 51 1308.0477276779479
		 52 1321.1024665261621 53 1331.1804272460931 54 1338.9722030407133 55 1345.1968585859022
		 56 1350 57 1351.7502665638824 58 1355.4665806382368 59 1359.3160475143122 60 1360.9495722805723
		 61 1360.1950504025829 62 1358.5261148125264 63 1356.1386076186823 64 1353.5063931834941
		 65 1351.0301542694715 66 1350 67 1350 68 1350 69 1350 70 1350 71 1350 72 1350 73 1350
		 74 1350 75 1350 76 1350 80 1080 81 1082.6077371585352 82 1085.6519089006697 83 1087.2659665311435
		 84 1085.9048375285661 85 1082.0202336512975 86 1076.3534169787454 87 1068.9362129118008
		 88 1059.1655129736562 89 1045.0409809419284 90 1029.2771216626845 91 1017.782534790039
		 92 1013.0665498284321 93 1011.2867367312114 94 1010.5633757121027 95 1009.1550085573779
		 96 1006.4650451719841 97 1003.3818199066889 98 1000.314137673099 99 997.35363934907468
		 100 994.16614831859579 101 991.31845688956139 102 990.00000000000011 103 992.47562994260204
		 104 996.78533155293348 105 998.96246031274597 106 998.40505956268316 107 997.12621778065159
		 108 995.30322931699686 109 993.22960759148623 110 991.18483460406867 111 990.00000000000011
		 112 990.00000000000011 113 990.00000000000011 114 990.00000000000011 115 990.00000000000011
		 116 990.00000000000011 117 990.00000000000011 118 990.00000000000011 119 990.00000000000011
		 120 990.00000000000011 121 990.00000000000011 122 990.00000000000011 123 990.00000000000011
		 127 1440 128 1443.7219471641074 129 1447.7787220100349 130 1452.5441138733327 131 1458.3980182693892
		 132 1465.7021403879182 133 1474.7573375476138 134 1485.7221206087902 135 1498.5954666229566
		 136 1513.251404881069 137 1529.4678969153579 138 1546.9075701944266 139 1565.0528471810469
		 140 1583.4227880859369 141 1601.4527706860392 142 1618.6123399190064 143 1634.4098832702634
		 144 1648.6365248625877 145 1661.1381942602659 146 1671.8517469560275 147 1680.8209801886944
		 148 1688.1955755425279 149 1694.2258866703266 150 1699.2026075459692 151 1703.3933388398355
		 152 1706.9766045950546 153 1710 154 1711.7892686543366 155 1714.801281568878 156 1715.9639076895162
		 157 1715.6569888501849 158 1714.9507730040257 159 1713.977137714827 160 1712.8196338804075
		 161 1711.6132892203818 162 1710.4855751434122 163 1710 164 1710 165 1710 166 1710
		 167 1710 168 1710 169 1710 170 1710 171 1710 172 1710 173 1710 174 1710 175 1710;
createNode animCurveTA -n "J_root_rotateY";
	rename -uid "CC6572DC-46EC-408D-A901-42A29F8B0439";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.2719064596234579 3 2.5817187073400838
		 4 4.0942879929315845 5 6.0866959604927855 6 8.7353938638525683 7 11.495204861730194
		 8 13.416512268066372 9 13.775955516581641 10 12.445513029925255 11 10.182508689509755
		 12 7.7750491200368765 13 4.6453675977928999 14 1.4861307473109815 15 0 16 0 17 0
		 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0
		 38 0 39 -3.9582413486590915 40 -8.291953948641293 41 -12.5753595924379 42 -16.2969303687413
		 43 -19.066019021146939 44 -20.979157437399209 45 -22.11365642293293 46 -22.285498405425713
		 47 -21.425937499999961 48 -19.164555075630762 49 -15.805248937864535 50 -11.987212146577257
		 51 -7.2095190628988357 52 -1.900739237882423 53 2.544218749999879 54 4.6114353741496403
		 55 2.6410561224491937 56 0 57 0.31822630180979339 58 0.99392394549992447 59 1.6938312696103062
		 60 1.9908313237404371 61 1.85364552774234 62 1.550202693186628 63 1.1161104761240457
		 64 0.63752603336255087 65 0.18730077626754435 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 2.1058307823129927 82 4.2790892857142788 83 6.5198384353742131
		 84 8.8988816739232117 85 11.580501549614539 86 14.35673295021866 87 16.756024902402118
		 88 18.228397826318002 89 18.972832228840605 90 18.508917122372949 91 15.772622203826868
		 92 9.6298919079222571 93 1.7418516920997638 94 -5.9117570374085844 95 -11.521648686501631
		 96 -14.080602844166924 97 -14.304692492882412 98 -13.266024612494903 99 -11.236871056722116
		 100 -7.2075738284135262 101 -2.4472298486459487 102 0 103 0 104 0 105 0 106 0 107 0
		 108 0 109 0 110 0 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 2.0023269472646468 129 4.07302417366994 130 6.1979262976256679
		 131 8.3588236017944038 132 10.533951063924212 133 12.798909977749569 134 15.415943865276459
		 135 18.232637230228509 136 20.78265740721573 137 22.535453846150514 138 22.832075855215368
		 139 21.516307791641889 140 18.858961822509887 141 15.265152274196254 142 11.14019642542892
		 143 5.8229766258875069 144 -0.62092684870771475 145 -6.8833796044939541 146 -11.83672713850844
		 147 -14.698183726615696 148 -15.508817645262699 149 -14.869463825626045 150 -13.326572612192077
		 151 -10.175960379714125 152 -4.5873868410121323 153 0 154 0 155 0 156 0 157 0 158 0
		 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateX";
	rename -uid "4910E2B5-4A9B-A1D2-D74D-A5BACB1C37CE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0.089022957136639908 3 0.35733988372418307
		 4 0.92217829477816715 5 2.0901729495708858 6 4.2151338784822681 7 7.2479862555327115
		 8 10.350789749145429 9 12.243617022933583 10 12.276973658948119 11 10.962889174620303
		 12 9.0343685653720112 13 5.826865326038515 14 1.9444343449607349 15 0 16 0 17 0 18 0
		 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 0.51184703661898956 40 2.3115241905839938 41 5.8757096481325224 42 11.400012148380174
		 43 18.237175843694104 44 24.766496775024056 45 28.335452090412545 46 25.405523813139606
		 47 16.694043960571015 48 5.3946117630250745 49 -3.7989574945092182 50 -8.1868441340298652
		 51 -6.9177067078317513 52 -2.1066344693150394 53 3.1880814123152099 54 5.9306465226306164
		 55 3.455679555375029 56 0 57 0.41795047097483601 58 1.2994004003911379 59 2.1965562025260121
		 60 2.5697527838414258 61 2.3984269240632261 62 2.0156948014834022 63 1.4586671277547705
		 64 0.83659462577338561 65 0.24621260198803313 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 -0.13264275717280413 82 -0.56439715102687305 83 -1.0787489680505007
		 84 -1.1669322618931262 85 -0.4829325696182768 86 1.2279012354907943 87 4.1736261841715114
		 88 8.3874236026798386 89 13.966413134142936 90 18.424603714469384 91 18.105065965652429
		 92 11.559349726622193 93 2.1199799901869216 94 -7.263809163127199 95 -14.216420052302359
		 96 -17.578117729879576 97 -18.106349921794166 98 -17.003636319745997 99 -14.547492670104594
		 100 -9.4178755888314445 101 -3.2158336775784964 102 0 103 0 104 0 105 0 106 0 107 0
		 108 0 109 0 110 0 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 -0.17167921622767562 129 -0.72783050704284846 130 -1.780847240488965
		 131 -3.4866597317673254 132 -6.0174475790353164 133 -9.5678608029108929 134 -14.37554757168817
		 135 -20.101125279120257 136 -25.546485780443614 137 -28.835953935238781 138 -27.814838106223405
		 139 -22.505432392870045 140 -14.544497467041342 141 -6.4287694599142027 142 -0.39421841240756361
		 143 1.7431696367115026 144 -0.63075580446054924 145 -6.1149316785719243 146 -12.219525460079153
		 147 -16.682824800589554 148 -18.67186766806913 149 -18.572562699904257 150 -17.033511273446276
		 151 -13.187438036352136 152 -6.0117517105649521 153 0 154 0 155 0 156 0 157 0 158 0
		 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateY";
	rename -uid "437D41B7-4CAA-0B1D-20A3-58B4AEF5832F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.8047018076904351e-06 2 1.6917017951207347
		 3 4.1428012739544826 4 8.1076370904150963 5 14.893368519300489 6 25.231665212816495
		 7 37.064315854682569 8 45.469700469970618 9 47.382399622964073 10 45.9542371394 11 41.761563411529309
		 12 37.345901873022562 13 36.450004104982391 14 45.000711258382204 15 58.027477264404297
		 16 53.027666019589489 17 44.18286380302272 18 39.808680717468256 19 41.289935779613195
		 20 44.339378791233848 21 48.483847665953725 22 53.043712292949039 23 57.383627213167827
		 24 59.7274772644043 25 59.676215992072322 26 59.528615041055431 27 59.302477264404295
		 28 59.025078215421189 29 58.729876313387408 30 58.452477264404294 31 58.226339487753165
		 32 58.078738536736275 33 58.027477264404297 34 58.027477264404297 38 -2.8047018076904351e-06
		 39 24.70793224659225 40 48.858278774401683 41 73.08927185058684 42 98.823609274645349
		 43 128.14882305145667 44 162.58561978603694 45 200.99311216410362 46 237.13499695696913
		 47 262.36630249023477 48 271.08256681942487 49 261.88896890400406 50 237.86434268097565
		 51 203.97640705749555 52 166.73490874721935 53 129.48986343383922 54 95.519816161185446
		 55 69.924943364825211 56 58.027477264404297 57 54.050254174419649 58 45.492352440453473
		 59 40.970621554586614 60 42.14658191636466 61 40.946867445340779 62 39.361570638818918
		 63 45.160304567488268 64 51.532144139241232 65 57.355926536330308 66 59.715884372296614
		 67 59.625029952929815 68 59.453166600286174 69 59.218918375359323 70 58.947669708055777
		 71 58.66881460033462 72 58.412571330000233 73 58.206707831417361 74 58.073532608958757
		 75 58.027477264404297 76 58.027477264404297 80 -2.8047018076904351e-06 81 -1.4282654933840422
		 82 -3.4656703137608162 83 -2.899053312121028 84 3.1855742362559436 85 15.161903236421237
		 86 31.177548991506072 87 49.365446625750764 88 68.381897147728253 89 92.106016939741522
		 90 119.40643940732394 91 140.06845642089851 92 148.41384697145762 93 150.44918859434927
		 94 148.01656489062651 95 142.76626674845011 96 137.1279037379158 97 126.95401102994616
		 98 113.06415229067932 99 95.731933524950449 100 74.349617207915585 101 54.948089014860173
		 102 58.027477264404297 103 52.361000273620341 104 42.823885085482218 105 43.470053529054645
		 106 42.492936356760062 107 42.238668011188523 108 46.827997902936794 109 51.929909907185603
		 110 56.853420650809866 111 59.68587530325518 112 59.7274772644043 113 59.68587530325518
		 114 59.565141709622999 115 59.377094728852896 116 59.140141709623002 117 58.877477264404298
		 118 58.614812819185595 119 58.377859799955694 120 58.18981281918559 121 58.069079225553416
		 122 58.027477264404297 123 58.027477264404297 127 -2.8047018076904351e-06 128 18.901251877077986
		 129 37.412780922796514 130 55.667126110070647 131 73.98747480805558 132 92.907500643483885
		 133 113.18719072379311 134 135.60540832072138 135 160.51456986401521 136 187.65524748986599
		 137 215.89030382984276 138 242.69432887367029 139 265.3851922285873 140 281.3646911621089
		 141 288.62286876279978 142 286.49525552289947 143 275.21848310685442 144 257.24170893278699
		 145 234.76194252820693 146 209.55444901067614 147 182.90330665608764 148 155.62672004902731
		 149 128.35384974634013 150 101.50880233440013 151 78.617105672863289 152 64.998989865249428
		 153 58.027477264404297 154 53.953824586047681 155 47.474030404495025 156 50.230252944225484
		 157 48.964921310282108 158 47.657756780787061 159 49.875007026171069 160 52.811912560949658
		 161 55.802469533857085 162 58.534886210727798 163 59.717983466695657 164 59.717983466695657
		 165 59.643300802121352 166 59.500571355459648 167 59.302477264404295 168 59.066620058267162
		 169 58.813956684855839 170 58.566937393692861 171 58.34751093282437 172 58.175174306235704
		 173 58.065240379486077 174 58.027477264404297 175 58.027477264404297;
createNode animCurveTL -n "J_root_translateZ";
	rename -uid "A4158593-4244-ABDD-0216-1C936D7236E7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 6.3987910186594723 3 13.857700862745817
		 4 21.593903775042715 5 28.791920385770247 6 35.070143020695568 7 39.751509404953012
		 8 42.195647918701141 9 42.155422673587211 10 39.411490287753921 11 35.426829938379896
		 12 31.818994618689274 13 28.557391704221292 14 24.171580482046526 15 21.344047546386719
		 16 19.883580882375458 17 16.80784253432838 18 14.294913999557497 19 13.075537199040753
		 20 12.134996881055086 21 11.445164346131335 22 10.934448324111042 23 10.560034073268783
		 24 10.344046592712402 25 10.494815040747632 26 10.928935484914957 27 11.594046592712402
		 28 12.409926148545077 29 13.278167036879728 30 14.094046592712402 31 14.759157700509848
		 32 15.193278144677173 33 15.344046592712402 34 15.344046592712402 38 0 39 -3.034451491710799
		 40 -7.1204969169533952 41 -12.166170177459865 42 -17.407603354235547 43 -20.92776562569447
		 44 -19.220762898592479 45 -7.7111103014420426 46 19.30906580682678 47 59.421799316407373
		 48 107.41999406987915 49 156.07787990603768 50 198.64444941439032 51 231.05250793976151
		 52 254.5183609388493 53 270.69891967773395 54 281.96873962440225 55 290.38441560295638
		 56 295.34405517578125 57 296.35550786700361 58 298.51860070220562 59 300.98617099173896
		 60 303.32462577927259 61 305.6155144176177 62 307.89350677338433 63 309.94022648339575
		 64 311.62452462658263 65 312.88443281721175 66 313.30313908598941 67 312.98247642940072
		 68 312.3758998906585 69 311.54914144974015 70 310.59179321219824 71 309.60759871435886
		 72 308.70321070141398 73 307.97663364759205 74 307.50660345067934 75 307.34405517578125
		 76 307.34405517578125 80 0 81 -1.290265895653949 82 -2.5006134240916351 83 -1.2367105837263153
		 84 4.4123400416056295 85 13.75327155017996 86 25.45108150091497 87 38.811020588570067
		 88 51.428704065723451 89 63.432211889004634 90 71.231628809210747 91 70.82955303192135
		 92 64.091295395744368 93 54.66550388295871 94 43.657136741416771 95 32.940053541372407
		 96 24.042772709165622 97 17.502276525872496 98 12.077041615484681 99 6.5788007259879313
		 100 0.39330480994141959 101 -5.6209820647786257 102 -8.6559534072875977 103 -10.304375426191902
		 104 -12.764973469493727 105 -11.693940670031838 106 -6.1773435084407176 107 1.0438893833377607
		 108 9.2548907861142009 109 17.424707958700392 110 24.644500090220678 111 28.538936679697365
		 112 29.252586891174317 113 30.2768440750732 114 31.576450970459561 115 33.087008020146833
		 116 34.717466475179819 117 36.365718031458307 118 37.922605305628309 119 39.272493396601256
		 120 40.331588546712773 121 41.026576041622214 122 41.312347412109375 123 41.312347412109375
		 127 0 128 -1.4484213018682386 129 -3.3876124288313596 130 -5.8185566352485916 131 -8.6401072250315067
		 132 -11.568871096973652 133 -14.028988002782278 134 -15.037109699187365 135 -13.18880955430882
		 136 -6.9100753004419762 137 5.3673539282518679 138 25.011897291319102 139 51.678871398789482
		 140 84.796866760252556 141 122.44907729795494 142 161.67199343640257 143 199.19915972031552
		 144 232.57867276596406 145 260.30090093173334 146 282.24140112709262 147 299.44844038086535
		 148 313.20232595493741 149 324.38221309087152 150 333.51598635561339 151 341.15935020495692
		 152 347.53111267549014 153 351.34405517578125 154 354.71407717405566 155 360.7803327802406
		 156 364.8021873563091 157 367.13635021958368 158 369.17390935972998 159 370.9457456363391
		 160 372.42163299846004 161 373.64825322176375 162 374.69342523815021 163 375.29937848068175
		 164 375.29937848068175 165 374.94793064739093 166 374.27626266310057 167 373.34405517578125
		 168 372.23413891160652 169 371.04513480143555 170 369.88269107831564 171 368.8500959683463
		 172 368.03910007851727 173 367.52176395263666 174 367.34405517578125 175 367.34405517578125;
createNode animCurveTA -n "J_shoulder_L_rotateX";
	rename -uid "80147E88-4766-C527-6068-949BBD17B9F0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -43.163345336914062 2 -44.822297500610361
		 3 -47.524265766990382 4 -50.419770518372708 5 -51.506511075235551 6 -50.655724027667716
		 7 -48.82435366906271 8 -47.066348968505892 9 -49.593153712207638 10 -61.632419099606757
		 11 -74.68249010755909 12 -79.061478748068467 13 -75.578270628384317 14 -69.828075066936293
		 15 -65.589141845703125 16 -61.61000370390564 17 -58.926005754042627 18 -55.644808227539087
		 19 -47.82088628419551 20 -36.245624373642755 21 -23.058293291037007 22 -11.402452939028265
		 23 -3.6077028170329148 24 -2.0341014862060547 25 -2.0341014862060547 26 -2.0341014862060547
		 27 -2.0341014862060547 28 -2.0341014862060547 29 -2.0341014862060547 30 -2.0341014862060547
		 31 -2.0341014862060547 32 -2.0341014862060547 33 -2.0341014862060547 34 -2.0341014862060547
		 38 -64.786392211914062 39 -70.785314029284876 40 -73.952125858073316 41 -76.506103363037212
		 42 -79.06927216847734 43 -77.912409467710162 44 -70.502653583837628 45 -61.230402729060494
		 46 -52.467878818339813 47 -44.78733352661115 48 -37.203051959144595 49 -30.516706948717975
		 50 -27.016796884400666 51 -34.197361173132698 52 -51.467599585216071 53 -66.430430297851302
		 54 -70.20008774854692 55 -62.847918202945678 56 -56.451244354248047 57 -52.161706989616071
		 58 -48.314848928678607 59 -44.911568158937889 60 -46.398338400701441 61 -40.156938448574778
		 62 -29.173017689418693 63 -17.122519743628736 64 -5.441032061427622 65 -2.3435134922682734
		 66 -2.0341014862060547 67 -2.0341014862060547 68 -2.0341014862060547 69 -2.0341014862060547
		 70 -2.0341014862060547 71 -2.0341014862060547 72 -2.0341014862060547 73 -2.0341014862060547
		 74 -2.0341014862060547 75 -2.0341014862060547 76 -2.0341014862060547 80 -29.448858261108402
		 81 -38.007562677021973 82 -45.301392602205262 83 -51.609831412876687 84 -56.909674716832804
		 85 -63.423435314240116 86 -71.722508811431609 87 -79.408297212172485 88 -82.447911609360972
		 89 -82.782822680638731 90 -85.01607351862657 91 -86.635656356811523 92 -86.065914467367179
		 93 -84.718725059622827 94 -82.656308916117823 95 -79.599388100886713 96 -67.332467632212158
		 97 -45.255814753543774 98 -30.847366794172672 99 -28.85122099161477 100 -42.018520541433453
		 101 -71.105165739059643 102 -85.703079223632812 103 -85.703079223632812 104 -85.703079223632812
		 105 -85.375862285555584 106 -80.18567103283732 107 -65.751984567119905 108 -42.836488005010459
		 109 -22.603434232847963 110 -12.02681844895884 111 -10.303305625915527 112 -10.303305625915527
		 113 -10.303305625915527 114 -10.303305625915527 115 -10.303305625915527 116 -10.303305625915527
		 117 -10.303305625915527 118 -10.303305625915527 119 -10.303305625915527 120 -10.303305625915527
		 121 -10.303305625915527 122 -10.303305625915527 123 -10.303305625915527 127 -63.56946945190429
		 128 -62.614293517871715 129 -59.851737246917445 130 -56.303341616011082 131 -52.709155534381082
		 132 -49.447147496041644 133 -46.450242118851577 134 -42.954598094602915 135 -38.807359012632794
		 136 -34.456557335172256 137 -30.220782057241536 138 -26.175438774824034 139 -21.892093324661481
		 140 -17.41231833648699 141 -13.31891394355387 142 -12.549696023397702 143 -14.93541167872279
		 144 -24.061580927668661 145 -32.020281058958446 146 -37.412323550710965 147 -41.153693641208591
		 148 -47.78316272168243 149 -58.610982797968035 150 -68.027223366571576 151 -69.585636264159078
		 152 -62.762753487875713 153 -56.451244354248047 154 -50.072961641467302 155 -44.428598109589082
		 156 -46.279777295430499 157 -42.164687163954831 158 -33.674425551718379 159 -23.321051826181034
		 160 -14.116934121692644 161 -11.168561463982456 162 -10.399779404093625 163 -10.303305625915527
		 164 -10.303305625915527 165 -10.303305625915527 166 -10.303305625915527 167 -10.303305625915527
		 168 -10.303305625915527 169 -10.303305625915527 170 -10.303305625915527 171 -10.303305625915527
		 172 -10.303305625915527 173 -10.303305625915527 174 -10.303305625915527 175 -10.303305625915527;
createNode animCurveTA -n "J_shoulder_L_rotateY";
	rename -uid "393C3E36-4117-7F76-E6E1-A18306C13052";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -6.1459774971008301 2 -3.5308865949020696
		 3 2.775320511561771 4 9.4280620902579209 5 13.283886043863308 6 14.483235578749866
		 7 13.837647153434261 8 13.008882148742655 9 20.801416854042692 10 36.893784201936811
		 11 44.770579255762591 12 45.940476579685601 13 45.39110126345502 14 43.316165004574536
		 15 41.107425689697266 16 35.943965242853039 17 28.776130110312426 18 24.777054851531982
		 19 25.460494606563049 20 28.397948120953277 21 32.908200817887391 22 37.643532808379973
		 23 40.822689109919033 24 41.424304962158203 25 41.424304962158203 26 41.424304962158203
		 27 41.424304962158203 28 41.424304962158203 29 41.424304962158203 30 41.424304962158203
		 31 41.424304962158203 32 41.424304962158203 33 41.424304962158203 34 41.424304962158203
		 38 -8.0032472610473633 39 -6.771537579679979 40 -5.8183842046609557 41 -5.9045112133026594
		 42 -7.2974315026600856 43 -7.6917108698582695 44 -5.0029479219765998 45 -1.7080346321573436
		 46 0.4700556933918546 47 2.0634275436401728 48 3.7687075404975463 49 6.732100372523826
		 50 12.296225860925265 51 24.206007074041654 52 36.264532381966312 53 41.48461898803707
		 54 40.937899352482326 55 34.163530924632383 56 24.795495986938477 57 21.533038640985779
		 58 16.988807141010465 59 3.4972225930005929 60 -11.614792155641439 61 -6.6968502021369147
		 62 1.3093971005554133 63 18.484713839299641 64 39.386914020728369 65 41.463234072388438
		 66 41.424304962158203 67 41.424304962158203 68 41.424304962158203 69 41.424304962158203
		 70 41.424304962158203 71 41.424304962158203 72 41.424304962158203 73 41.424304962158203
		 74 41.424304962158203 75 41.424304962158203 76 41.424304962158203 80 -15.789113044738768
		 81 1.8368790632783671 82 11.814220589961311 83 15.476675328105527 84 17.52160700872648
		 85 20.664537789448598 86 23.655406271503065 87 26.069073053379409 88 30.02342276297604
		 89 37.758782413477626 90 44.246439891578454 91 46.792799949645996 92 47.023533216195851
		 93 47.262734861203612 94 47.010685711041589 95 46.067718993366945 96 42.660101208232483
		 97 31.457030541840062 98 17.882547713000058 99 15.14689533566138 100 30.394305489314075
		 101 47.704181005841242 102 49.985828399658203 103 49.985828399658203 104 49.985828399658203
		 105 50.043529704346952 106 50.394358683892655 107 47.940767810656077 108 37.118039798331097
		 109 19.552713887587618 110 6.7827778153250344 111 4.2000083923339844 112 4.2000083923339844
		 113 4.2000083923339844 114 4.2000083923339844 115 4.2000083923339844 116 4.2000083923339844
		 117 4.2000083923339844 118 4.2000083923339844 119 4.2000083923339844 120 4.2000083923339844
		 121 4.2000083923339844 122 4.2000083923339844 123 4.2000083923339844 127 11.57839298248291
		 128 11.484905921103998 129 10.209452990202429 130 7.6669602343420511 131 4.49434462614074
		 132 2.1082673256319744 133 1.9282103213110702 134 3.5346561476389136 135 5.9412949059424118
		 136 8.6710705016341318 137 11.090625449479836 138 12.10209633603548 139 9.8981695562603438
		 140 2.244480447769563 141 -18.79108692214081 142 -24.4752001847102 143 -23.308668461868088
		 144 -3.3148292918241697 145 2.4014661200091298 146 6.0229015516463287 147 12.064214998485976
		 148 23.396637327408119 149 34.821632530226921 150 40.82672654305658 151 40.389827883657425
		 152 33.860065672334422 153 24.795495986938477 154 20.76747404221933 155 6.258625635362578
		 156 -12.812965102001527 157 -16.020500207864011 158 -18.914462573021495 159 -20.127261753998646
		 160 -16.846712612278285 161 -0.15705453228650021 162 3.7819819481814596 163 4.2000083923339844
		 164 4.2000083923339844 165 4.2000083923339844 166 4.2000083923339844 167 4.2000083923339844
		 168 4.2000083923339844 169 4.2000083923339844 170 4.2000083923339844 171 4.2000083923339844
		 172 4.2000083923339844 173 4.2000083923339844 174 4.2000083923339844 175 4.2000083923339844;
createNode animCurveTA -n "J_shoulder_L_rotateZ";
	rename -uid "2F477F3C-4D43-A6CC-9D0E-0C8DD0ED9FD0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -9.8510885238647461 2 -9.6004927240941829
		 3 -10.064942713066458 4 -11.490730494886325 5 -13.366774723796111 6 -14.912949998649587
		 7 -15.777434808843061 8 -16.396803234100314 9 -18.035817356328991 10 -21.963572975057357
		 11 -23.924640893297457 12 -22.302979394267687 13 -18.714322007376825 14 -14.008646714101786
		 15 -11.442556381225588 16 -9.6455626345080674 17 -8.3492620268823998 18 -9.4675577640533373
		 19 -12.618447968741188 20 -15.847775809259332 21 -17.674047262816206 22 -17.009162108051477
		 23 -15.036641899614679 24 -14.571820735931396 25 -14.300437529467983 26 -13.519020729966797
		 27 -12.321820735931396 28 -10.853237535432584 29 -9.2904039364302111 30 -7.8218207359313974
		 31 -6.6246207418959964 32 -5.8432039423948101 33 -5.5718207359313965 34 -5.5718207359313965
		 38 -0.73585402965545654 39 -0.45659624518578162 40 -1.2413878075819396 41 -2.4743838974833339
		 42 -3.7443563857651405 43 -6.3793770182421561 44 -11.053052103026126 45 -15.303661795123871
		 46 -18.055551229917103 47 -19.537261848449727 48 -19.876956812235981 49 -19.103536109290154
		 50 -17.548073749110813 51 -16.14740957567453 52 -15.827886057122074 53 -14.661510753631623
		 54 -12.266982156788389 55 -9.3108143355286508 56 -7.0305557250976562 57 -6.9727939798480225
		 58 -6.8474219358159623 59 -6.5971064021606347 60 -8.8243731049206673 61 -17.367360234571514
		 62 -31.745554086127608 63 -35.543853618960348 64 -21.380566722213622 65 -16.307741631410714
		 66 -15.503627252945011 67 -14.969189491963844 68 -13.958228594060104 69 -12.580297859196246
		 70 -10.984717463293059 71 -9.3443933002274022 72 -7.837079945319263 73 -6.6261181889494294
		 74 -5.8427345274282239 75 -5.5718207359313965 76 -5.5718207359313965 80 -13.159345626831055
		 81 -7.8122602141001387 82 -5.0397463801459423 83 -3.273989452979678 84 -3.5750131621306176
		 85 -4.5474366873975383 86 -4.5986922280654063 87 -3.8181708615507324 88 -5.5264311576241667
		 89 -13.497991082889856 90 -22.337596349920275 91 -26.187547016143803 92 -26.91509886926741
		 93 -27.731333949829249 94 -27.622284172439706 95 -26.674212722145779 96 -23.801984678112369
		 97 -17.349702555826184 98 -13.420402495525341 99 -12.103024792411269 100 -12.71848910246902
		 101 -16.7462225502222 102 -14.805019378662108 103 -15.074208539038763 104 -15.855425909599898
		 105 -17.286077919750614 106 -21.097774383727852 107 -23.358552396782393 108 -21.555322856725869
		 109 -21.859389144422458 110 -23.693724296320436 111 -24.585279185265435 112 -24.85446834564209
		 113 -24.585279185265435 114 -23.804061814704301 115 -22.587287233250692 116 -21.054061814704301
		 117 -19.35446834564209 118 -17.654874876579886 119 -16.121649458033488 120 -14.90487487657988
		 121 -14.123657506018747 122 -13.854468345642092 123 -13.854468345642092 127 -8.2021427154541016
		 128 -8.3515273736952569 129 -8.9744295529086653 130 -9.930058452583344 131 -11.22238981132911
		 132 -12.832261728647973 133 -14.619914460754064 134 -16.422949054116145 135 -18.059142008236556
		 136 -19.388253926000797 137 -20.434563210489948 138 -21.476802795423133 139 -22.945988253732637
		 140 -26.006676788329923 141 -38.916977307946262 142 -40.830102446673244 143 -37.934978386881824
		 144 -21.565852692403169 145 -17.596014549947615 146 -15.238996668675165 147 -13.452540708089501
		 148 -12.531145321825244 149 -12.752816901257066 150 -12.867236007342372 151 -11.59853045781221
		 152 -9.1113878443178464 153 -7.0305557250976562 154 -6.9262124197122468 155 -6.2325634636999254
		 156 -6.9901917049337037 157 -11.040919351090912 158 -19.654874451406613 159 -29.936838186307451
		 160 -36.397350107034121 161 -27.199612782403612 162 -25.585150443896801 163 -25.787453302992859
		 164 -25.787453302992859 165 -25.260281553056608 166 -24.252779576621048 167 -22.85446834564209
		 168 -21.189593949379979 169 -19.40608778412355 170 -17.662422199443721 171 -16.11352953448969
		 172 -14.897035699746121 173 -14.121031510925246 174 -13.854468345642092 175 -13.854468345642092;
createNode animCurveTA -n "J_shoulder_R_rotateX";
	rename -uid "1608FBDB-4C3D-B671-4D4D-4EBD96C76A1F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -43.163345336914062 2 -39.617585907501407
		 3 -32.468671101881625 4 -27.81829459724052 5 -31.037391777054239 6 -42.778972570215124
		 7 -58.364151041647553 8 -69.543860961913879 9 -72.745153240956412 10 -71.308171827481686
		 11 -68.221330313455468 12 -63.025671639996865 13 -44.406314064162657 14 -20.441519305136822
		 15 -10.303305625915527 16 -10.303305625915527 17 -10.303305625915527 18 -10.303305625915527
		 19 -10.303305625915527 20 -10.303305625915527 21 -10.303305625915527 22 -10.303305625915527
		 23 -10.303305625915527 24 -10.303305625915527 25 -10.303305625915527 26 -10.303305625915527
		 27 -10.303305625915527 28 -10.303305625915527 29 -10.303305625915527 30 -10.303305625915527
		 31 -10.303305625915527 32 -10.303305625915527 33 -10.303305625915527 34 -10.303305625915527
		 38 -43.163345336914062 39 -44.553478947950865 40 -45.627248618450288 41 -46.481838073730501
		 42 -47.165494094848626 43 -46.692293258220992 44 -42.940993784307409 45 -36.582192666605302
		 46 -30.33510603338021 47 -27.764967956542986 48 -31.655360184241513 49 -39.757701464011127
		 50 -44.658211079279468 51 -40.062726756144876 52 -32.866645149587519 53 -28.328941459655827
		 54 -29.996499261973003 55 -45.192498261488993 56 -65.589141845703125 57 -57.575376638659378
		 58 -45.868420196455375 59 -41.909518227917786 60 -42.097777596178595 61 -38.721858887730647
		 62 -32.275039795187411 63 -23.988168598571647 64 -16.054906614081997 65 -11.239345145389771
		 66 -10.303305625915527 67 -10.303305625915527 68 -10.303305625915527 69 -10.303305625915527
		 70 -10.303305625915527 71 -10.303305625915527 72 -10.303305625915527 73 -10.303305625915527
		 74 -10.303305625915527 75 -10.303305625915527 76 -10.303305625915527 80 -29.448858261108402
		 81 -29.086846090990619 82 -27.512811156545375 83 -27.043470191882601 84 -28.085663348217437
		 85 -30.224671010025514 86 -33.970974958810643 87 -40.143864289692367 88 -49.816686133846602
		 89 -66.427953005206433 90 -82.192168486650473 91 -88.546612548828094 92 -82.623432451874208
		 93 -69.778222564016275 94 -55.140084005692827 95 -47.063897682875776 96 -46.196347851234222
		 97 -45.517844758147284 98 -44.908909230738274 99 -42.814272643394169 100 -32.458228509069762
		 101 -17.96181750655164 102 -10.303305625915527 103 -14.846253084027261 104 -35.13053540083299
		 105 -46.589700915034904 106 -42.476625954457596 107 -33.18839661307964 108 -21.550117882989703
		 109 -13.028939024591105 110 -10.717145259326838 111 -10.303305625915527 112 -10.303305625915527
		 113 -10.303305625915527 114 -10.303305625915527 115 -10.303305625915527 116 -10.303305625915527
		 117 -10.303305625915527 118 -10.303305625915527 119 -10.303305625915527 120 -10.303305625915527
		 121 -10.303305625915527 122 -10.303305625915527 123 -10.303305625915527 127 -43.163345336914062
		 128 -48.081322378587046 129 -52.262096063605561 130 -55.637485568158418 131 -58.100924209946612
		 132 -59.506439645514227 133 -58.844292135530488 134 -53.550934954792623 135 -44.61173592444306
		 136 -35.383539516993672 137 -28.875881236657818 138 -27.000728607177734 139 -27.000728607177734
		 140 -27.000728607177734 141 -27.000728607177734 142 -27.000728607177734 143 -33.930668500355068
		 144 -51.044297869153283 145 -69.791143937551695 146 -81.661612900286457 147 -83.747673157503726
		 148 -78.578520771552206 149 -68.894198158405374 150 -55.412735841727809 151 -36.762147589842847
		 152 -13.97176101200929 153 -2.0341014862060547 154 -1.8424421806896161 155 -6.5509699227761988
		 156 -10.303305625915527 157 -10.303305625915527 158 -10.303305625915527 159 -10.303305625915527
		 160 -10.303305625915527 161 -10.303305625915527 162 -10.303305625915527 163 -10.303305625915527
		 164 -10.303305625915527 165 -10.303305625915527 166 -10.303305625915527 167 -10.303305625915527
		 168 -10.303305625915527 169 -10.303305625915527 170 -10.303305625915527 171 -10.303305625915527
		 172 -10.303305625915527 173 -10.303305625915527 174 -10.303305625915527 175 -10.303305625915527;
createNode animCurveTA -n "J_shoulder_R_rotateY";
	rename -uid "16D35BD7-4D36-B0C1-97FC-86BB84514A5E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 6.1459774971008301 2 3.8500718454146696
		 3 -1.6699568163687677 4 -8.6812533350868168 5 -14.253805757672746 6 -17.245345526976273
		 7 -19.398966799418179 8 -21.283423950195257 9 -23.863618911649837 10 -28.268874543045698
		 11 -33.109008594435117 12 -35.808186678078627 13 -29.365909743105018 14 -13.300108575256582
		 15 -4.2000083923339844 16 -4.2000083923339844 17 -4.2000083923339844 18 -4.2000083923339844
		 19 -4.2000083923339844 20 -4.2000083923339844 21 -4.2000083923339844 22 -4.2000083923339844
		 23 -4.2000083923339844 24 -4.2000083923339844 25 -4.2000083923339844 26 -4.2000083923339844
		 27 -4.2000083923339844 28 -4.2000083923339844 29 -4.2000083923339844 30 -4.2000083923339844
		 31 -4.2000083923339844 32 -4.2000083923339844 33 -4.2000083923339844 34 -4.2000083923339844
		 38 6.1459774971008301 39 5.5594902996485764 40 3.9226136350688572 41 1.7196206265687035
		 42 -0.47943398330109172 43 -2.5200061692786848 44 -5.1047535392116128 45 -8.042793690661961
		 46 -10.727933494251269 47 -12.957778816223186 48 -13.99766571975729 49 -15.115169654072607
		 50 -16.272564104636476 51 -15.047610804127247 52 -13.740769069558052 53 -12.797572231292753
		 54 -15.25242972953642 55 -29.255448238401037 56 -41.107425689697266 57 -33.994263352741626
		 58 -17.055925167482766 59 -0.21933505812439344 60 6.6999395947030989 61 5.1874686793404416
		 62 2.3006947866311318 63 -0.69800201000803119 64 -2.9515965527737547 65 -4.0202348188249983
		 66 -4.2000083923339844 67 -4.2000083923339844 68 -4.2000083923339844 69 -4.2000083923339844
		 70 -4.2000083923339844 71 -4.2000083923339844 72 -4.2000083923339844 73 -4.2000083923339844
		 74 -4.2000083923339844 75 -4.2000083923339844 76 -4.2000083923339844 80 15.789113044738768
		 81 7.6483660942770575 82 -2.2660905138711605 83 -9.4983555603920617 84 -12.998411541024073
		 85 -14.220591249701119 86 -13.798901333289898 87 -12.489831063990678 88 -14.907516176459989
		 89 -20.61176244059379 90 -21.797043222895276 91 -20.861500453948977 92 -21.17296547508726
		 93 -20.376747010605701 94 -17.007207519880662 95 -13.653752632932893 96 -14.221985276832088
		 97 -15.495588499307633 98 -16.126388775009683 99 -15.349468726216509 100 -10.612140140294379
		 101 -5.7475917209329843 102 -4.2000083923339844 103 6.0474346133660601 104 15.068982552995548
		 105 12.185498620551474 106 13.741808989686662 107 16.195572175735929 108 17.582783059585662
		 109 2.5677333302189216 110 -3.6144778140117992 111 -4.2000083923339844 112 -4.2000083923339844
		 113 -4.2000083923339844 114 -4.2000083923339844 115 -4.2000083923339844 116 -4.2000083923339844
		 117 -4.2000083923339844 118 -4.2000083923339844 119 -4.2000083923339844 120 -4.2000083923339844
		 121 -4.2000083923339844 122 -4.2000083923339844 123 -4.2000083923339844 127 6.1459774971008301
		 128 7.8869868864259987 129 9.3586438156430489 130 10.468431160411445 131 11.192003236281208
		 132 11.551623326098033 133 11.020360098835912 134 7.8245768556271456 135 2.0846793857968997
		 136 -4.6286154011096095 137 -10.333864249629624 138 -12.264298439025879 139 -12.264298439025879
		 140 -12.264298439025879 141 -12.264298439025879 142 -12.264298439025879 143 -12.133042319672448
		 144 -12.452120047661705 145 -13.686453440701857 146 -14.339484349689924 147 -14.752126060682928
		 148 -15.886269091754524 149 -16.9893476193608 150 -16.964500286377273 151 -19.810170981312574
		 152 -30.929187298044795 153 -41.424304962158203 154 -30.475266350827106 155 -11.200317750382375
		 156 -4.2000083923339844 157 -4.2000083923339844 158 -4.2000083923339844 159 -4.2000083923339844
		 160 -4.2000083923339844 161 -4.2000083923339844 162 -4.2000083923339844 163 -4.2000083923339844
		 164 -4.2000083923339844 165 -4.2000083923339844 166 -4.2000083923339844 167 -4.2000083923339844
		 168 -4.2000083923339844 169 -4.2000083923339844 170 -4.2000083923339844 171 -4.2000083923339844
		 172 -4.2000083923339844 173 -4.2000083923339844 174 -4.2000083923339844 175 -4.2000083923339844;
createNode animCurveTA -n "J_shoulder_R_rotateZ";
	rename -uid "AE5A0B3A-4D5B-D4D9-144C-C6AC0C1BB9EF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 9.8510885238647461 2 10.653676694886519
		 3 12.569980905544778 4 14.819700548653199 5 16.411954257133146 6 16.608851196125038
		 7 14.658062840847757 8 12.1836917457581 9 11.714863957428484 10 13.005693105822955
		 11 14.919630025405995 12 16.280124752949181 13 14.494146873697749 14 13.060382127285298
		 15 13.854468345642092 16 14.065544172891411 17 14.673312794725668 18 15.60446834564209
		 19 16.746699723807833 20 17.962236967476347 21 19.10446834564209 22 20.035623896558512
		 23 20.643392518392769 24 20.85446834564209 25 20.643392518392769 26 20.035623896558512
		 27 19.10446834564209 28 17.962236967476347 29 16.746699723807836 30 15.60446834564209
		 31 14.673312794725668 32 14.065544172891411 33 13.854468345642092 34 13.854468345642092
		 38 9.8510885238647461 39 9.8581752462207088 40 10.349896894969746 41 11.279756736755367
		 42 12.530076973265535 43 14.065007539939712 44 15.959116784708872 45 17.892340308681788
		 46 19.529953744829289 47 20.377036437988288 48 19.261218568067264 49 15.438827790042579
		 50 12.152683343847633 51 12.346781170204491 52 12.745732451191605 53 11.997823562622067
		 54 11.0267796221532 55 10.651095717634234 56 11.442556381225588 57 9.9315222902181031
		 58 8.8414781946308469 59 10.577501916081431 60 12.804658226253077 61 14.507936360341052
		 62 16.25390708932968 63 17.981121071943171 64 19.853847395452974 65 21.485297769880873
		 66 21.799913559252978 67 21.372363350468046 68 20.563594632145055 69 19.461250044253969
		 70 18.18478572753142 71 16.872526397078893 72 15.666675713152383 73 14.697906308056517
		 74 14.071199378839552 75 13.854468345642092 76 13.854468345642092 80 13.159345626831055
		 81 12.654119874057479 82 13.365918560694267 83 14.018776321676613 84 14.990880651016644
		 85 16.40742712369293 86 17.570551674096407 87 17.070440622972015 88 14.288192966871113
		 89 11.022972758082586 90 7.6189947067320176 91 5.2269946813583514 92 7.6563446110515896
		 93 10.853908473240537 94 13.100145886973023 95 14.054091414187688 96 12.731622468237196
		 97 10.820690916557657 98 9.0108530550003216 99 8.216235899076489 100 10.173442257247697
		 101 13.152599204032768 102 13.854468345642092 103 20.286950813661978 104 15.103106379505657
		 105 6.6566558760754821 106 11.433051641562864 107 20.514200151374986 108 31.011018215843187
		 109 25.883883213738851 110 22.606477199349698 111 22.634222668970281 112 22.85446834564209
		 113 22.634222668970281 114 21.995044820329355 115 20.999501980958222 116 19.745044820329355
		 117 18.35446834564209 118 16.963891870954829 119 15.709434710325962 120 14.713891870954827
		 121 14.074714022313898 122 13.854468345642092 123 13.854468345642092 127 9.8510885238647461
		 128 9.130788980808239 129 8.6314703445963072 130 8.4098703298052726 131 8.5498950006155106
		 132 9.138413091176357 133 10.443985923036504 134 12.878411459215759 135 15.624387908260143
		 136 17.674941455622136 137 18.821130411144544 138 19.475182235504818 139 19.90261119436903
		 140 20.04790210723877 141 19.90261119436903 142 19.475182235504821 143 18.526094164895923
		 144 14.821763231650582 145 8.2834867206886909 146 2.0256629620528606 147 -0.54605956641601061
		 148 0.090477717810756086 149 1.8206082980775395 150 4.4718103305220511 151 8.9498561353490373
		 152 13.017014871121622 153 5.5718207359313965 154 8.5079067785987252 155 13.943825778456047
		 156 15.737019336348423 157 17.027763223810116 158 18.480817877709967 159 19.967073015423662
		 160 21.35446834564209 161 22.519727704791219 162 23.359312685154187 163 23.798622476767733
		 164 23.798622476767733 165 23.359312685154187 166 22.519727704791222 167 21.35446834564209
		 168 19.967073015423665 169 18.480817877709974 170 17.027763223810116 171 15.737019336348423
		 172 14.723274474062116 173 14.076604316711387 174 13.854468345642092 175 13.854468345642092;
createNode animCurveTA -n "J_spine_rotateX";
	rename -uid "0B6FECAA-47B9-8392-AE62-F68D81ABABB9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7 2 7 3 7 4 7 5 7 6 7 7 7 8 7 9 7 10 7
		 11 7 12 6.9311088056819639 13 5.8988866692781796 14 4.3275045168910777 15 3.5 16 3.5
		 17 3.5 18 3.5 19 3.5 20 3.5 21 3.5 22 3.5 23 3.5 24 3.5 25 3.5 26 3.5 27 3.5 28 3.5
		 29 3.5 30 3.5 31 3.5 32 3.5 33 3.5 34 3.5 38 7 39 7 40 7 41 7 42 7 43 7 44 7 45 7
		 46 7 47 6.7593749999999844 48 5.6664623325892416 49 4.2339517299106522 50 3.5 51 3.5
		 52 3.5 53 3.5 54 3.5 55 3.5 56 3.5 57 3.5 58 3.5 59 3.5 60 3.5 61 3.5 62 3.5 63 3.5
		 64 3.5 65 3.5 66 3.5 67 3.5 68 3.5 69 3.5 70 3.5 71 3.5 72 3.5 73 3.5 74 3.5 75 3.5
		 76 3.5 80 7 81 7 82 7 83 7 84 7 85 7 86 7 87 7 88 7 89 7 90 7 91 7 92 7 93 7 94 7
		 95 7 96 6.4207807849702112 97 5.0997884114583343 98 3.9473693266369136 99 3.5 100 3.5
		 101 3.5 102 3.5 103 3.5 104 3.5 105 3.5 106 3.5 107 3.5 108 3.5 109 3.5 110 3.5 111 3.5
		 112 3.5 113 3.5 114 3.5 115 3.5 116 3.5 117 3.5 118 3.5 119 3.5 120 3.5 121 3.5 122 3.5
		 123 3.5 127 7 128 7 129 7 130 7 131 7 132 7 133 6.9040404672180626 134 6.4063669239096246
		 135 5.5203056778864834 136 4.528469801545115 137 3.7480803233445923 138 3.5 139 3.5
		 140 3.5 141 3.5 142 3.5 143 3.5 144 3.5 145 3.5 146 3.5 147 3.5 148 3.5 149 3.5 150 3.5
		 151 3.5 152 3.5 153 3.5 154 3.5 155 3.5 156 3.5 157 3.5 158 3.5 159 3.5 160 3.5 161 3.5
		 162 3.5 163 3.5 164 3.5 165 3.5 166 3.5 167 3.5 168 3.5 169 3.5 170 3.5 171 3.5 172 3.5
		 173 3.5 174 3.5 175 3.5;
createNode animCurveTA -n "J_toe_L_rotateX";
	rename -uid "05547047-4B95-F78B-F1D1-228A083274B8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0 3 0 4 0 5 -0.12034400928571275 6 -0.61744356902849151
		 7 -1.3400929743791683 8 -1.8652160358428878 9 -2 10 -2 11 -2 12 -1.8326927911728574
		 13 0.67413258356592543 14 4.4903457384157992 15 6.5 16 6.5 17 6.5 18 6.4585391082763683
		 19 5.870137136126039 20 4.5914915715487421 21 2.9406266119843329 22 1.3589958084327347
		 23 0.23687775958278437 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 -0.036775389192989873 40 -0.21099614967284 41 -0.63248001933100462 42 -1.4255920372406474
		 43 -2.9055275919365235 44 -5.4009786936885229 45 -8.3178119082807349 46 -10.401713408255281
		 47 -10.381249999999957 48 -7.5709031409437637 49 -3.8873044483416765 50 -2 51 -2
		 52 -2 53 -2 54 -1.1743001700679874 55 2.7585038265303088 56 6.5 57 5.4657644114985509
		 58 3.2697471746782103 59 0.99504854078343319 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0 81 -0.3488793314200912 82 -1.0959369419642835
		 83 -1.768724755527221 84 -1.6351275198228281 85 0.13930500500036649 86 3.015973221797752
		 87 5.646804863238807 88 6.1266573992878772 89 3.603040557238598 90 -0.074521756749621221
		 91 -1.9919555544853198 92 -1.7095618435162663 93 -1.0544221836553904 94 -0.14633779162068106
		 95 0.89967855682930231 96 2.439864753002253 97 4.4214206751613387 98 5.9418536367923114
		 99 6.1679555126096037 100 4.2816469386413472 101 1.5105478474213758 102 0 103 1.7879549585459593
		 104 4.9005172326742645 105 6.4601338673124458 106 5.8806410597818095 107 4.6215501296677299
		 108 2.9836008846567199 109 1.3990176269245735 110 0.26414756175058196 111 0 112 0
		 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0 122 0 123 0 127 0 128 0.4792681515767549
		 129 1.7129879346307419 130 3.3553489108018346 131 4.9875920311019444 132 6.1365457075712921
		 133 6.2669553951736399 134 5.0583193933785742 135 2.9064564933252899 136 0.49771263038466568
		 137 -1.3975191495521913 138 -2 139 -2 140 -2 141 -2 142 -2 143 -2.1637347510712432
		 144 -2.5267873688125229 145 -2.9137626702254247 146 -3.1728155825636861 147 -3.2081089764030581
		 148 -3.0378327923058284 149 -2.7260202830649796 150 -2.3152251275510509 151 -1.7835396072491818
		 152 -1.0321620695153131 153 0 154 2.6986835166408736 155 5.5230829689596259 156 6.4423179996029845
		 157 5.9609636071040697 158 4.9085948201346694 159 3.5530496103068154 160 2.111977476556619
		 161 0.88205900990687558 162 0.12447367309363919 163 0 164 0 165 0 166 0 167 0 168 0
		 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_toe_R_rotateX";
	rename -uid "21513321-461B-3920-8F7A-D4966B743A25";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.1689000850340221 3 3.6756655373086362
		 4 5.8530628520939887 5 5.446989841156797 6 1.0973687229956781 7 -5.2258136185336106
		 8 -9.8206401977538373 9 -11 10 -11 11 -11 12 -10.763801583279102 13 -7.224753927452344
		 14 -1.837158778475279 15 1 16 0.17741681281889088 17 -1.2617885841836851 18 -1.9872428059577947
		 19 -1.806196116445316 20 -1.4127665521423931 21 -0.90480816726661151 22 -0.41815254873817603
		 23 -0.072885460622582374 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 0.72945781554524658 40 2.4932823765358867 41 4.5666398906708485 42 6.0742325921853251
		 43 5.495085202836079 44 1.3857554375417052 45 -4.7489449117474889 46 -9.5672617283354668
		 47 -11 48 -11 49 -11 50 -11 51 -11 52 -11 53 -11 54 -9.9557325680271624 55 -4.832332270408636
		 56 1 57 3.5195683717232429 58 5.2394490148583204 59 6.2163726450350971 60 6.4562959764960821
		 61 5.8172178531568557 62 4.4749634054792837 63 2.7571897645288672 64 1.1528757398955272
		 65 0.18861979581872423 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0
		 81 0.1744396657100456 82 0.54796847098214174 83 0.88436237776361049 84 0.99422147678092188
		 85 0.92764142406022232 86 0.67401870559825217 87 0.074240716356721317 88 -1.366234917873669
		 89 -4.7987814887040434 90 -8.9420569312846681 91 -11 92 -11 93 -11 94 -11 95 -11
		 96 -11 97 -11 98 -11 99 -10.106033978455711 100 -5.0275105852362403 101 2.4331404518868793
		 102 6.5 103 4.1619050542091305 104 0.091631311118269262 105 -1.9877335009146089 106 -1.8094280915036756
		 107 -1.4220153346860982 108 -0.91803102331867015 109 -0.43046695368539117 110 -0.081276169269684839
		 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0 122 0 123 0 127 0
		 128 0.073733560640065254 129 0.26353659857254219 130 0.51620752072594722 131 0.76732179923152077
		 132 0.94408395154992575 133 0.67099584308793636 134 -1.0353137079600447 135 -4.0732378287882263
		 136 -7.4738174149480168 137 -10.149438369931003 138 -11 139 -11 140 -11 141 -11 142 -11
		 143 -11 144 -11 145 -11 146 -11 147 -11 148 -11 149 -11 150 -11 151 -9.3375841836737159
		 152 -4.081413265306157 153 1 154 0.10536567283162133 155 -1.4006407844387918 156 -1.9822517131488948
		 157 -1.8341425406539071 158 -1.5103368483726993 159 -1.0932460213650235 160 -0.64983924563008943
		 161 -0.27140277284206482 162 -0.038299593370403333 163 0 164 0 165 0 166 0 167 0
		 168 0 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_twist_L_rotateX";
	rename -uid "B898506E-4BF5-17DB-D464-2CA6DF8813F6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -5.8233386374725166e-14 2 0.52730090143100494
		 3 -0.49214889118389232 4 -3.1548998283016716 5 -6.2758364168380227 6 -9.4030986531504919
		 7 -11.27750420884372 8 -10.860142097473176 9 -15.289309617343202 10 -26.214850696123488
		 11 -29.613563545504409 12 -29.003887183296502 13 -33.756296640872797 14 -40.992558571640302
		 15 -44.257110595703125 16 -42.594715372795974 17 -41.039789579897501 18 -39.765752906799321
		 19 -37.940141233132778 20 -36.033865791946852 21 -35.310080864685737 22 -36.488622054643336
		 23 -38.399408460474348 24 -38.913169860839844 25 -38.913169860839844 26 -38.913169860839844
		 27 -38.913169860839844 28 -38.913169860839844 29 -38.913169860839844 30 -38.913169860839844
		 31 -38.913169860839844 32 -38.913169860839844 33 -38.913169860839844 34 -38.913169860839844
		 38 -1.2910479570181833e-14 39 2.8465872880741387 40 6.3398368188742698 41 10.552499675750925
		 42 15.962595913092192 43 23.98592973468083 44 35.017635270307359 45 46.941205671453019
		 46 57.980536726614552 47 68.787057800293255 48 80.00622133903147 49 -45.917987252652054
		 50 -59.473798388753607 51 -59.307275152571371 52 -57.816688124701841 53 -52.621398849487505
		 54 -48.055988064902152 55 -46.08966624865257 56 -43.957130432128906 57 -39.225560949481469
		 58 -30.046859333450318 59 -13.689899628113343 60 0.109666749063491 61 0.63852631293137241
		 62 3.0545777283117932 63 -6.8845131639489434 64 -32.543888942940306 65 -38.160432195566116
		 66 -38.913169860839844 67 -38.913169860839844 68 -38.913169860839844 69 -38.913169860839844
		 70 -38.913169860839844 71 -38.913169860839844 72 -38.913169860839844 73 -38.913169860839844
		 74 -38.913169860839844 75 -38.913169860839844 76 -38.913169860839844 80 -7.8041990458996985e-15
		 81 -1.0813168311891732 82 2.8089644742309985 83 4.222022091437136 84 3.3303976716508421
		 85 2.2085615694256227 86 0.59453333223708771 87 -2.3924909998445605 88 -6.7030186848922995
		 89 -13.77520156715457 90 -22.535099385158652 91 -26.41736803054809 92 -25.952680365360514
		 93 -26.800720640313038 94 -29.241318401472984 95 -32.789124095967971 96 -36.410886815551187
		 97 -36.10832291784741 98 -32.361609041841703 99 -31.78502180286981 100 -37.636057527584171
		 101 -40.427644385156121 102 -36.079780578613288 103 -34.126011720306998 104 -32.595797784409577
		 105 -32.569400302658302 106 -35.574226621764112 107 -39.538190961691804 108 -37.454738563300801
		 109 -26.575977340276491 110 -17.846414587831894 111 -16.377405166625977 112 -16.377405166625977
		 113 -16.377405166625977 114 -16.377405166625977 115 -16.377405166625977 116 -16.377405166625977
		 117 -16.377405166625977 118 -16.377405166625977 119 -16.377405166625977 120 -16.377405166625977
		 121 -16.377405166625977 122 -16.377405166625977 123 -16.377405166625977 127 -1.0584310256587029e-14
		 128 3.7768270622494131 129 6.5129627955510285 130 8.0930102608519991 131 8.8684269150803416
		 132 9.8089855346121109 133 12.304680011181315 134 17.103076106142716 135 23.631427060901164
		 136 30.804179427555837 137 36.979705536170869 138 39.581191912276395 139 36.936321680886756
		 140 24.320953414917685 141 -13.45299925283339 142 -30.070386428930533 143 17.491152583530905
		 144 16.896054401656077 145 -7.2352435653491796 146 -36.537125608722157 147 -52.244512638903203
		 148 -54.820408118004735 149 -51.209913421475207 150 -47.413148815763378 151 -45.856817211203051
		 152 -45.212357725539185 153 -43.957130432128906 154 -36.633522118852142 155 -15.548262592962526
		 156 -0.28110360108175886 157 2.8328549205079718 158 7.6184984571977425 159 12.612559475511526
		 160 13.262001532182234 161 -8.5258092441822217 162 -15.468385137759052 163 -16.377405166625977
		 164 -16.377405166625977 165 -16.377405166625977 166 -16.377405166625977 167 -16.377405166625977
		 168 -16.377405166625977 169 -16.377405166625977 170 -16.377405166625977 171 -16.377405166625977
		 172 -16.377405166625977 173 -16.377405166625977 174 -16.377405166625977 175 -16.377405166625977;
createNode animCurveTA -n "J_twist_L_rotateY";
	rename -uid "C70D753E-4F36-EF6F-3C20-1EA143359F88";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.5083545633527928e-15 2 -0.065804958447120254
		 3 -1.1473544159601281 4 -3.0949335215500726 5 -5.7585197658809495 6 -9.0948743976865902
		 7 -12.348430482503582 8 -14.937189575195251 9 -14.135538565874175 10 -6.2105491303395155
		 11 3.5255604675990488 12 7.1273775988719708 13 5.6428086188776723 14 2.9395076807888096
		 15 0.3061244785785675 16 -4.0615182642087815 17 -8.1629436693873014 18 -10.085172601699828
		 19 -10.502391780751095 20 -10.371513451949268 21 -9.2625558641743755 22 -7.4105145406788324
		 23 -5.9472126648539554 24 -5.65679931640625 25 -5.65679931640625 26 -5.65679931640625
		 27 -5.65679931640625 28 -5.65679931640625 29 -5.65679931640625 30 -5.65679931640625
		 31 -5.65679931640625 32 -5.65679931640625 33 -5.65679931640625 34 -5.65679931640625
		 38 -3.0543069565484512e-14 39 2.1164377399279553 40 2.3112428571058796 41 1.932898507118205
		 42 1.6349208106597237 43 3.8242405181486125 44 9.8318821162823617 45 15.84268415209705
		 46 19.2125996899216 47 18.602748107910049 48 10.901134671971187 49 -32.462580091424172
		 50 -38.276121918564471 51 -26.669173182870306 52 -7.348578527837347 53 8.0008512020108373
		 54 11.572735097079768 55 1.8550287211207026 56 -10.79527759552002 57 -22.172970413684599
		 58 -26.897896829657007 59 -16.871942791597881 60 -5.4241775687254634 61 -9.2148405650490783
		 62 -13.843500013207377 63 -16.413120796814241 64 -12.790643020521395 65 -6.8003667254411813
		 66 -5.65679931640625 67 -5.65679931640625 68 -5.65679931640625 69 -5.65679931640625
		 70 -5.65679931640625 71 -5.65679931640625 72 -5.65679931640625 73 -5.65679931640625
		 74 -5.65679931640625 75 -5.65679931640625 76 -5.65679931640625 80 -2.2591683298406329e-14
		 81 7.4966913845754144 82 7.466352414982671 83 3.8748800205433294 84 1.0933948956687114
		 85 0.41282317155744075 86 1.0399976813550469 87 1.9497790440612854 88 1.8741671745890074
		 89 -1.2505780100550781 90 -5.7795875911242849 91 -7.2627665042876988 92 -3.1871794388438852
		 93 3.643034369056859 94 10.18917061880814 95 13.87729720139636 96 8.5858041717889702
		 97 -5.5466237000056626 98 -16.192971204572729 99 -17.499731060942782 100 -5.5832168782210401
		 101 16.034400984276036 102 25.272052764892578 103 23.859880118467355 104 23.135005855523012
		 105 22.352888420090345 106 17.973468264954324 107 7.3276448840038002 108 -7.9760058260016962
		 109 -19.544606399296121 110 -23.982477161770742 111 -24.662387847900391 112 -24.662387847900391
		 113 -24.662387847900391 114 -24.662387847900391 115 -24.662387847900391 116 -24.662387847900391
		 117 -24.662387847900391 118 -24.662387847900391 119 -24.662387847900391 120 -24.662387847900391
		 121 -24.662387847900391 122 -24.662387847900391 123 -24.662387847900391 127 -3.0145499405097656e-14
		 128 0.95226190936054178 129 2.7759402411245282 130 4.8159264711315517 131 6.6232552205175628
		 132 8.0183710993674921 133 9.1897771014060687 134 10.932973925194727 135 13.558336362836425
		 136 16.594004265819365 137 19.013614594267338 138 18.804491378869237 139 13.891336450406854
		 140 6.5499842643740598 141 -2.4341981339245655 142 1.8038283045106871 143 26.130015036788077
		 144 -19.831811792288988 145 -37.210760460555029 146 -37.283570616892199 147 -26.883949576990524
		 148 -11.328251983827718 149 4.7648764107895101 150 15.001815155901154 151 15.084624644788626
		 152 4.0405066793472777 153 -10.79527759552002 154 -26.20297503622055 155 -19.346156063799768
		 156 -5.5879199518968905 157 -7.0825609408346946 158 -8.7624118616925983 159 -10.414803011989109
		 160 -13.638962369366819 161 -23.520528147755886 162 -24.65189009569778 163 -24.662387847900391
		 164 -24.662387847900391 165 -24.662387847900391 166 -24.662387847900391 167 -24.662387847900391
		 168 -24.662387847900391 169 -24.662387847900391 170 -24.662387847900391 171 -24.662387847900391
		 172 -24.662387847900391 173 -24.662387847900391 174 -24.662387847900391 175 -24.662387847900391;
createNode animCurveTA -n "J_twist_L_rotateZ";
	rename -uid "2721A33B-4F83-1EAA-85A9-EFB0EEA57206";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.3688158379297779e-15 2 0.92017595440190103
		 3 1.5080068715083992 4 1.1633097786379407 5 0.28491553933394015 6 -1.5497118868000539
		 7 -4.3866568420185486 8 -7.0143250961303147 9 -6.1366247507808911 10 0.66572810714577879
		 11 6.9045426838074926 12 8.5199650440118795 13 8.7947712426185571 14 8.8885432665250796
		 15 8.2264156341552734 16 6.6109288597964655 17 5.1606507373975141 18 3.665493002414713
		 19 1.0857707244794459 20 -3.0382912182587991 21 -8.7449055204714785 22 -14.825540831447327
		 23 -19.440627900921587 24 -20.444833755493164 25 -20.444833755493164 26 -20.444833755493164
		 27 -20.444833755493164 28 -20.444833755493164 29 -20.444833755493164 30 -20.444833755493164
		 31 -20.444833755493164 32 -20.444833755493164 33 -20.444833755493164 34 -20.444833755493164
		 38 -1.9271588583844382e-14 39 -3.6532366911770882 40 -6.5150244846619625 41 -8.5771066093445416
		 42 -9.5489700355529816 43 -7.4091498789678267 44 -0.5714058443839547 45 9.3372052955626241
		 46 18.492333735115043 47 24.556640701294093 48 33.250943344948588 49 -1.4615804485276152
		 50 -12.823589749001128 51 -5.4719354749452132 52 2.6828297389370639 53 6.0034444046020452
		 54 6.2042379187077934 55 6.3530618309465128 56 4.683842658996582 57 -4.3820529328419919
		 58 -22.536824382284014 59 -39.944972586267141 60 -39.009898119650792 61 -37.262082685314823
		 62 -35.310915395801437 63 -29.890735366962453 64 -20.974993516206556 65 -20.167658026936095
		 66 -20.444833755493164 67 -20.444833755493164 68 -20.444833755493164 69 -20.444833755493164
		 70 -20.444833755493164 71 -20.444833755493164 72 -20.444833755493164 73 -20.444833755493164
		 74 -20.444833755493164 75 -20.444833755493164 76 -20.444833755493164 80 4.8215805534355261e-14
		 81 1.3089488555685285 82 0.48370461447536817 83 1.4965536905111341 84 4.708687106503997
		 85 7.5543597373852993 86 9.0267521747601993 87 9.8311733222007529 88 11.993695634598954
		 89 15.38494513866725 90 17.183216246433826 91 18.279017257690427 92 17.466593147635049
		 93 13.49735419759587 94 7.1535544182921988 95 0.44279984648381671 96 -4.1232941320519236
		 97 -9.1687430235601575 98 -14.199751737465627 99 -14.82134829944491 100 -8.0109490297489785
		 101 2.2713453280145597 102 5.0988450050354004 103 5.9423504558631377 104 5.8612684435641746
		 105 5.2922786353467623 106 4.5156543745568625 107 0.82404925965966536 108 -8.5673546897809523
		 109 -21.535290455714428 110 -29.690155782543819 111 -30.917167663574215 112 -30.917167663574215
		 113 -30.917167663574215 114 -30.917167663574215 115 -30.917167663574215 116 -30.917167663574215
		 117 -30.917167663574215 118 -30.917167663574215 119 -30.917167663574215 120 -30.917167663574215
		 121 -30.917167663574215 122 -30.917167663574215 123 -30.917167663574215 127 -1.012749437670447e-14
		 128 0.79010057467439876 129 2.5853598644996465 130 5.0140991693014829 131 7.4931770934113056
		 132 9.3556433014562135 133 10.586554760882283 134 12.930339497365038 135 17.22346045490692
		 136 23.181590494973499 137 30.64093302286398 138 39.66642068656315 139 52.188086066926488
		 140 67.321876464843157 141 82.941083010316675 142 84.786199966936678 143 -77.163708919525135
		 144 -73.824159412987697 145 -49.139047282368885 146 -21.642086172831966 147 -5.2917602372434223
		 148 1.71387352639394 149 2.6462511416800054 150 0.38625585144014057 151 -0.11652177359003731
		 152 3.1928582308833593 153 4.683842658996582 154 -11.655442749887522 155 -40.607623375292853
		 156 -41.461150416855901 157 -40.653999563171773 158 -40.165694045548527 159 -40.358786488471395
		 160 -41.344577184502036 161 -35.717137701195014 162 -31.523212903558026 163 -30.917167663574215
		 164 -30.917167663574215 165 -30.917167663574215 166 -30.917167663574215 167 -30.917167663574215
		 168 -30.917167663574215 169 -30.917167663574215 170 -30.917167663574215 171 -30.917167663574215
		 172 -30.917167663574215 173 -30.917167663574215 174 -30.917167663574215 175 -30.917167663574215;
createNode animCurveTA -n "J_twist_R_rotateX";
	rename -uid "9B5EC150-4954-48D1-95DC-2E8CCD5F2C2A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 5.6357400673035917e-15 2 -0.045226702557938731
		 3 0.17321155125808441 4 -1.4544063285275419 5 -5.109161376607477 6 -7.5450862623112771
		 7 -11.040657056664282 8 -17.272729873657021 9 -23.111042125806421 10 -26.201320065186156
		 11 -28.142586354698466 12 -31.366397015756515 13 -32.043997582265511 14 -22.752155310611389
		 15 -16.377405166625977 16 -16.086310942177874 17 -15.644774322188628 18 -15.436118938446045
		 19 -15.53364729202767 20 -15.737706042202152 21 -15.984865999457782 22 -16.203560919221562
		 23 -16.3481772400084 24 -16.377405166625977 25 -16.377405166625977 26 -16.377405166625977
		 27 -16.377405166625977 28 -16.377405166625977 29 -16.377405166625977 30 -16.377405166625977
		 31 -16.377405166625977 32 -16.377405166625977 33 -16.377405166625977 34 -16.377405166625977
		 38 5.6357400673035917e-15 39 4.4134419788924975 40 6.2400642600481149 41 7.6041060924530894
		 42 10.777081593831298 43 17.653733394085862 44 27.436501438050485 45 37.068894009648432
		 46 44.621610207935795 47 52.766550750732669 48 64.080871612247549 49 -32.298659992691256
		 50 -49.523895011765511 51 -45.699929578800756 52 -42.098833612039655 53 -39.569375152587959
		 54 -39.106425736446809 55 -43.064096294052646 56 -44.257110595703125 57 -40.83931980125611
		 58 -35.237379704430005 59 -30.401700097687304 60 -27.470319817520419 61 -25.068442540402241
		 62 -22.824806516728295 63 -20.65782230625835 64 -18.43665969358409 65 -16.755239862787491
		 66 -16.377405166625977 67 -16.377405166625977 68 -16.377405166625977 69 -16.377405166625977
		 70 -16.377405166625977 71 -16.377405166625977 72 -16.377405166625977 73 -16.377405166625977
		 74 -16.377405166625977 75 -16.377405166625977 76 -16.377405166625977 80 -3.0319435926750432e-14
		 81 1.3912434475619253 82 1.9842062508729936 83 2.8568756743830215 84 4.2418729845601755
		 85 2.8673382091455224 86 -0.63501990074504566 87 -4.461017357962425 88 -9.4738540225669539
		 89 -19.21141901226655 90 -27.058624857334944 91 -30.391362094879156 92 -30.562598342944977
		 93 -28.723217335831599 94 -23.193439198230223 95 -17.938752584795388 96 -19.343481285750538
		 97 -22.960370155743188 98 -25.716357310890317 99 -25.792036148421595 100 -21.220542509255903
		 101 -17.128734518913983 102 -16.377405166625977 103 -0.45113645358200083 104 4.9321011543691489
		 105 -0.67632342263502765 106 1.8918997025876265 107 7.132410255973455 108 13.075476497546751
		 109 -3.849005869624234 110 -14.648202995254803 111 -16.377405166625977 112 -16.377405166625977
		 113 -16.377405166625977 114 -16.377405166625977 115 -16.377405166625977 116 -16.377405166625977
		 117 -16.377405166625977 118 -16.377405166625977 119 -16.377405166625977 120 -16.377405166625977
		 121 -16.377405166625977 122 -16.377405166625977 123 -16.377405166625977 127 -1.410318835727651e-14
		 128 3.2864246250149711 129 5.0766362398268194 130 6.0833346021327213 131 7.207168278917095
		 132 9.4300374630991612 133 13.72083268629062 134 20.328397688936871 135 28.246810023782512
		 136 36.34740465491182 137 44.101626289863944 138 51.812874975954003 139 60.367122704641716
		 140 68.532775695800495 141 75.046510676614275 142 80.546053131947005 143 -73.0733002692632
		 144 -68.265968992914537 145 -63.129279237429429 146 -57.839565407981553 147 -54.844571185848302
		 148 -53.745399036300434 149 -49.822859725893828 150 -40.372897984250081 151 -31.160712231154431
		 152 -31.031990167366349 153 -38.913169860839844 154 -33.08500933812094 155 -20.161350282587819
		 156 -15.736029444709525 157 -15.958554270051767 158 -16.126494152451865 159 -16.247354465682491
		 160 -16.321942170144752 161 -16.360789396142476 162 -16.375814978288144 163 -16.377405166625977
		 164 -16.377405166625977 165 -16.377405166625977 166 -16.377405166625977 167 -16.377405166625977
		 168 -16.377405166625977 169 -16.377405166625977 170 -16.377405166625977 171 -16.377405166625977
		 172 -16.377405166625977 173 -16.377405166625977 174 -16.377405166625977 175 -16.377405166625977;
createNode animCurveTA -n "J_twist_R_rotateY";
	rename -uid "1B13BD22-4BB4-BB23-2BAE-5CAB2D58647B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 3.0543069565484512e-14 2 0.50929772193416212
		 3 2.0911039123209623 4 2.3474356967613912 5 0.940030965739166 6 0.55639190371813707
		 7 1.2866029638199288 8 2.4343741455077819 9 2.7388979658627477 10 1.5689416132708047
		 11 0.30984377957639087 12 1.5238521778735701 13 12.467136153254936 14 23.471072796588032
		 15 24.662387847900391 16 22.753904244478875 17 22.175923684957073 18 22.18119318389893
		 19 22.415297135124405 20 22.91879069940817 21 23.557796933089787 22 24.157350237222744
		 23 24.57514557627594 24 24.662387847900391 25 24.662387847900391 26 24.662387847900391
		 27 24.662387847900391 28 24.662387847900391 29 24.662387847900391 30 24.662387847900391
		 31 24.662387847900391 32 24.662387847900391 33 24.662387847900391 34 24.662387847900391
		 38 3.0543069565484512e-14 39 -2.8780185680496801 40 -5.4885962254084593 41 -7.894958791732873
		 42 -10.084320127646093 43 -12.211615525962117 44 -13.860404068285165 45 -15.055213171459366
		 46 -16.558474823585211 47 -16.678945274352976 48 -13.770465958383506 49 47.139853600014263
		 50 50.244382645334291 51 41.962088028445891 52 34.247813791923512 53 29.318874435424885
		 54 25.414005106491182 55 13.931213934903941 56 -0.3061244785785675 57 6.2504565140305512
		 58 18.035357187710627 59 25.629799319213859 60 27.74426690111191 61 28.148647919421308
		 62 28.403981697724802 63 27.893775339829684 64 26.540028388281215 65 25.038446247224918
		 66 24.662387847900391 67 24.662387847900391 68 24.662387847900391 69 24.662387847900391
		 70 24.662387847900391 71 24.662387847900391 72 24.662387847900391 73 24.662387847900391
		 74 24.662387847900391 75 24.662387847900391 76 24.662387847900391 80 -2.8297192199025836e-14
		 81 -1.6086530653318096 82 -3.7892797944694721 83 -4.1717575758532917 84 -1.3039357623448755
		 85 3.146728644859742 86 4.1541907561099078 87 0.343556626005801 88 -3.3232632445613803
		 89 -1.8877435751167078 90 2.869960686453676 91 5.6625186204910465 92 9.4287872649615778
		 93 16.349674522240861 94 22.107217409583303 95 24.092638745475831 96 24.950265649321974
		 97 26.584178802229108 98 27.900835430193911 99 28.365420120239257 100 27.971856944001509
		 101 26.115323688302702 102 24.662387847900391 103 16.149423346358656 104 6.189086102732225
		 105 5.1152584809034538 106 6.0026376572336675 107 7.770302380036747 108 9.8511882202073835
		 109 20.775118757001426 110 24.411414812675126 111 24.662387847900391 112 24.662387847900391
		 113 24.662387847900391 114 24.662387847900391 115 24.662387847900391 116 24.662387847900391
		 117 24.662387847900391 118 24.662387847900391 119 24.662387847900391 120 24.662387847900391
		 121 24.662387847900391 122 24.662387847900391 123 24.662387847900391 127 3.0543069565484512e-14
		 128 -4.182924448860188 129 -7.2173929187735197 130 -9.2879557681569942 131 -10.58719792913374
		 132 -11.258812945841138 133 -11.520699126617037 134 -11.706923424519646 135 -11.660542347292504
		 136 -11.283091847385666 137 -10.979743218190816 138 -10.762196769197741 139 -8.4319525467499883
		 140 -4.5798025474549826 141 -2.2668081791643715 142 -4.1964189103608174 143 45.137564825330543
		 144 39.027944733428441 145 29.085527850139947 146 20.661319600922582 147 18.582234093870504
		 148 22.550662918825456 149 28.425544074369892 150 32.393857101323547 151 30.250535486422105
		 152 19.290245283426973 153 5.65679931640625 154 13.136154079295434 155 21.927150445905745
		 156 22.759415272851381 157 22.763055894993599 158 23.023097900195193 159 23.433418153804176
		 160 23.91300933975754 161 24.343396650187827 162 24.616629943244309 163 24.662387847900391
		 164 24.662387847900391 165 24.662387847900391 166 24.662387847900391 167 24.662387847900391
		 168 24.662387847900391 169 24.662387847900391 170 24.662387847900391 171 24.662387847900391
		 172 24.662387847900391 173 24.662387847900391 174 24.662387847900391 175 24.662387847900391;
createNode animCurveTA -n "J_twist_R_rotateZ";
	rename -uid "79E1B801-4D23-68A2-BCA4-AF8052CA72DE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.5435433963970069e-14 2 0.30405640714428478
		 3 1.7699057362237396 4 4.1266472708954334 5 4.6430921345454088 6 2.3408282409341932
		 7 0.97256040724454618 8 1.5122748689651364 9 1.2907702685639337 10 0.18893980864382204
		 11 -0.39761804520849381 12 0.87703505472005328 13 8.757877317019533 14 23.906028583370851
		 15 30.917167663574215 16 29.894195110094799 17 28.788964531042129 18 28.308333507537839
		 19 28.526720497759026 20 29.014474777891522 21 29.671064054905948 22 30.329307077958457
		 23 30.813018473638163 24 30.917167663574215 25 30.917167663574215 26 30.917167663574215
		 27 30.917167663574215 28 30.917167663574215 29 30.917167663574215 30 30.917167663574215
		 31 30.917167663574215 32 30.917167663574215 33 30.917167663574215 34 30.917167663574215
		 38 1.5435433963970069e-14 39 -0.5900635282907617 40 -2.9191324258333005 41 -6.7838094997407845
		 42 -11.600726802984793 43 -17.93291807301588 44 -28.121338520251662 45 -40.374471806428723
		 46 -49.400073779510123 47 -53.884721527099728 48 -60.376296180900518 49 6.0681878482121263
		 50 12.87724728634241 51 11.961523625541679 52 12.627986817820585 53 13.397870044708242
		 54 11.557013163206429 55 1.6984500963841918 56 -8.2264156341552734 57 -6.7987706509022603
		 58 -3.2309477529233903 59 -0.012639752682244624 60 2.9322166753604293 61 7.4500641937452121
		 62 13.161757405720985 63 19.75023536108948 64 26.109202065090908 65 30.118863282848356
		 66 30.917167663574215 67 30.917167663574215 68 30.917167663574215 69 30.917167663574215
		 70 30.917167663574215 71 30.917167663574215 72 30.917167663574215 73 30.917167663574215
		 74 30.917167663574215 75 30.917167663574215 76 30.917167663574215 80 -2.132160228674471e-15
		 81 -3.0613286332287108 82 -2.099354664490432 83 0.10894703358303259 84 2.175194822347537
		 85 5.5439444319028164 86 10.287001956815789 87 11.918630078033555 88 9.2077538186957302
		 89 3.7248598325241229 90 -4.9011817826800401 91 -9.8075461387634171 92 -7.5017970226222515
		 93 -0.76209875485596756 94 9.4347605643834775 95 16.373521469892498 96 15.743895877052271
		 97 12.951842731805076 98 10.358820370282466 99 10.575755979599629 100 17.375205479924908
		 101 25.922998945940176 102 30.917167663574215 103 39.208498535253582 104 39.478075725944684
		 105 40.109636330312604 106 39.628023327793386 107 39.250233981169814 108 39.716495977192508
		 109 38.111544928116018 110 32.171711594234573 111 30.917167663574215 112 30.917167663574215
		 113 30.917167663574215 114 30.917167663574215 115 30.917167663574215 116 30.917167663574215
		 117 30.917167663574215 118 30.917167663574215 119 30.917167663574215 120 30.917167663574215
		 121 30.917167663574215 122 30.917167663574215 123 30.917167663574215 127 2.7132159366449752e-15
		 128 0.43016195590735873 129 1.1982595938279508 130 1.833312273097222 131 2.1966042723424515
		 132 2.3655949951118429 133 1.9656971216203878 134 -0.61070492121954345 135 -5.1158042791667055
		 136 -10.000036999038425 137 -14.569459925093192 138 -19.362659460680963 139 -25.147186039174976
		 140 -32.211911499023152 141 -39.913878154905454 142 -46.109337632104783 143 -3.2405640581546309
		 144 -16.165321165722055 145 -27.282764832170482 146 -32.255281843908023 147 -31.623564548393382
		 148 -24.956377191027954 149 -12.698647848089873 150 1.6101419501934306 151 11.553437174870755
		 152 14.388501145370922 153 20.444833755493164 154 22.116575208428785 155 26.60903643154942
		 156 29.08676071410763 157 29.608705125695174 158 30.038533475653661 159 30.389935877148798
		 160 30.651544416996909 161 30.82153420072429 162 30.905587830550012 163 30.917167663574215
		 164 30.917167663574215 165 30.917167663574215 166 30.917167663574215 167 30.917167663574215
		 168 30.917167663574215 169 30.917167663574215 170 30.917167663574215 171 30.917167663574215
		 172 30.917167663574215 173 30.917167663574215 174 30.917167663574215 175 30.917167663574215;
createNode animCurveTA -n "J_wing01_L_rotateX";
	rename -uid "D9E18185-445C-3F3A-3421-BC8B7FA58F7F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.6799999475479126 2 1.6799999475479126
		 3 1.6799999475479126 4 1.6799999475479126 5 1.6799999475479126 6 1.6799999475479126
		 7 1.6799999475479126 8 1.6799999475479126 9 1.6799999475479126 10 1.6799999475479126
		 11 1.6799999475479126 12 1.6634660623596604 13 1.4157327727292353 14 1.0386010947899567
		 15 0.8399999737739563 16 0.8399999737739563 17 0.8399999737739563 18 0.8399999737739563
		 19 0.8399999737739563 20 0.8399999737739563 21 0.8399999737739563 22 0.8399999737739563
		 23 0.8399999737739563 24 0.8399999737739563 25 0.8399999737739563 26 0.8399999737739563
		 27 0.8399999737739563 28 0.8399999737739563 29 0.8399999737739563 30 0.8399999737739563
		 31 0.8399999737739563 32 0.8399999737739563 33 0.8399999737739563 34 0.8399999737739563
		 38 1.6799999475479126 39 1.6799999475479126 40 1.6799999475479126 41 1.6799999475479126
		 42 1.6799999475479126 43 1.6799999475479126 44 1.6799999475479126 45 1.6799999475479126
		 46 1.6799999475479126 47 1.6222499895095785 48 1.3599509684409914 49 1.0161484116822028
		 50 0.8399999737739563 51 0.8399999737739563 52 0.8399999737739563 53 0.8399999737739563
		 54 0.8399999737739563 55 0.8399999737739563 56 0.8399999737739563 57 0.8399999737739563
		 58 0.8399999737739563 59 0.8399999737739563 60 0.8399999737739563 61 0.8399999737739563
		 62 0.8399999737739563 63 0.8399999737739563 64 0.8399999737739563 65 0.8399999737739563
		 66 0.8399999737739563 67 0.8399999737739563 68 0.8399999737739563 69 0.8399999737739563
		 70 0.8399999737739563 71 0.8399999737739563 72 0.8399999737739563 73 0.8399999737739563
		 74 0.8399999737739563 75 0.8399999737739563 76 0.8399999737739563 80 1.6799999475479126
		 81 1.6799999475479126 82 1.6799999475479126 83 1.6799999475479126 84 1.6799999475479126
		 85 1.6799999475479126 86 1.6799999475479126 87 1.6799999475479126 88 1.6799999475479126
		 89 1.6799999475479126 90 1.6799999475479126 91 1.6799999475479126 92 1.6799999475479126
		 93 1.6799999475479126 94 1.6799999475479126 95 1.6799999475479126 96 1.5409874298980992
		 97 1.2239492101062623 98 0.94736863167057039 99 0.8399999737739563 100 0.8399999737739563
		 101 0.8399999737739563 102 0.8399999737739563 103 0.8399999737739563 104 0.8399999737739563
		 105 0.8399999737739563 106 0.8399999737739563 107 0.8399999737739563 108 0.8399999737739563
		 109 0.8399999737739563 110 0.8399999737739563 111 0.8399999737739563 112 0.8399999737739563
		 113 0.8399999737739563 114 0.8399999737739563 115 0.8399999737739563 116 0.8399999737739563
		 117 0.8399999737739563 118 0.8399999737739563 119 0.8399999737739563 120 0.8399999737739563
		 121 0.8399999737739563 122 0.8399999737739563 123 0.8399999737739563 127 1.6799999475479126
		 128 1.6799999475479126 129 1.6799999475479126 130 1.6799999475479126 131 1.6799999475479126
		 132 1.6799999475479126 133 1.6569696932136484 134 1.5375280629858716 135 1.3248733455074901
		 136 1.0868327632503783 137 0.89953927875325412 138 0.8399999737739563 139 0.8399999737739563
		 140 0.8399999737739563 141 0.8399999737739563 142 0.8399999737739563 143 0.8399999737739563
		 144 0.8399999737739563 145 0.8399999737739563 146 0.8399999737739563 147 0.8399999737739563
		 148 0.8399999737739563 149 0.8399999737739563 150 0.8399999737739563 151 0.8399999737739563
		 152 0.8399999737739563 153 0.8399999737739563 154 0.8399999737739563 155 0.8399999737739563
		 156 0.8399999737739563 157 0.8399999737739563 158 0.8399999737739563 159 0.8399999737739563
		 160 0.8399999737739563 161 0.8399999737739563 162 0.8399999737739563 163 0.8399999737739563
		 164 0.8399999737739563 165 0.8399999737739563 166 0.8399999737739563 167 0.8399999737739563
		 168 0.8399999737739563 169 0.8399999737739563 170 0.8399999737739563 171 0.8399999737739563
		 172 0.8399999737739563 173 0.8399999737739563 174 0.8399999737739563 175 0.8399999737739563;
createNode animCurveTA -n "J_wing01_L_rotateY";
	rename -uid "71D4A77F-4006-2BAD-7FF7-89B9C59613BE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 24.000000000000004 2 24.000000000000004
		 3 24.000000000000004 4 24.000000000000004 5 24.000000000000004 6 24.000000000000004
		 7 24.000000000000004 8 24.000000000000004 9 24.000000000000004 10 24.000000000000004
		 11 24.000000000000004 12 24.000000000000004 13 24.000000000000004 14 24.000000000000004
		 15 24.000000000000004 16 24.000000000000004 17 24.000000000000004 18 24.000000000000004
		 19 24.000000000000004 20 24.000000000000004 21 24.000000000000004 22 24.000000000000004
		 23 24.000000000000004 24 24.000000000000004 25 24.000000000000004 26 24.000000000000004
		 27 24.000000000000004 28 24.000000000000004 29 24.000000000000004 30 24.000000000000004
		 31 24.000000000000004 32 24.000000000000004 33 24.000000000000004 34 24.000000000000004
		 38 24.000000000000004 39 24.000000000000004 40 24.000000000000004 41 24.000000000000004
		 42 24.000000000000004 43 24.000000000000004 44 24.000000000000004 45 24.000000000000004
		 46 24.000000000000004 47 24.000000000000004 48 24.000000000000004 49 24.000000000000004
		 50 24.000000000000004 51 24.000000000000004 52 24.000000000000004 53 24.000000000000004
		 54 24.000000000000004 55 24.000000000000004 56 24.000000000000004 57 24.000000000000004
		 58 24.000000000000004 59 24.000000000000004 60 24.000000000000004 61 24.000000000000004
		 62 24.000000000000004 63 24.000000000000004 64 24.000000000000004 65 24.000000000000004
		 66 24.000000000000004 67 24.000000000000004 68 24.000000000000004 69 24.000000000000004
		 70 24.000000000000004 71 24.000000000000004 72 24.000000000000004 73 24.000000000000004
		 74 24.000000000000004 75 24.000000000000004 76 24.000000000000004 80 24.000000000000004
		 81 24.000000000000004 82 24.000000000000004 83 24.000000000000004 84 24.000000000000004
		 85 24.000000000000004 86 24.000000000000004 87 24.000000000000004 88 24.000000000000004
		 89 24.000000000000004 90 24.000000000000004 91 24.000000000000004 92 24.000000000000004
		 93 24.000000000000004 94 24.000000000000004 95 24.000000000000004 96 24.000000000000004
		 97 24.000000000000004 98 24.000000000000004 99 24.000000000000004 100 24.000000000000004
		 101 24.000000000000004 102 24.000000000000004 103 24.000000000000004 104 24.000000000000004
		 105 24.000000000000004 106 24.000000000000004 107 24.000000000000004 108 24.000000000000004
		 109 24.000000000000004 110 24.000000000000004 111 24.000000000000004 112 24.000000000000004
		 113 24.000000000000004 114 24.000000000000004 115 24.000000000000004 116 24.000000000000004
		 117 24.000000000000004 118 24.000000000000004 119 24.000000000000004 120 24.000000000000004
		 121 24.000000000000004 122 24.000000000000004 123 24.000000000000004 127 24.000000000000004
		 128 24.000000000000004 129 24.000000000000004 130 24.000000000000004 131 24.000000000000004
		 132 24.000000000000004 133 24.000000000000004 134 24.000000000000004 135 24.000000000000004
		 136 24.000000000000004 137 24.000000000000004 138 24.000000000000004 139 24.000000000000004
		 140 24.000000000000004 141 24.000000000000004 142 24.000000000000004 143 24.000000000000004
		 144 24.000000000000004 145 24.000000000000004 146 24.000000000000004 147 24.000000000000004
		 148 24.000000000000004 149 24.000000000000004 150 24.000000000000004 151 24.000000000000004
		 152 24.000000000000004 153 24.000000000000004 154 24.000000000000004 155 24.000000000000004
		 156 24.000000000000004 157 24.000000000000004 158 24.000000000000004 159 24.000000000000004
		 160 24.000000000000004 161 24.000000000000004 162 24.000000000000004 163 24.000000000000004
		 164 24.000000000000004 165 24.000000000000004 166 24.000000000000004 167 24.000000000000004
		 168 24.000000000000004 169 24.000000000000004 170 24.000000000000004 171 24.000000000000004
		 172 24.000000000000004 173 24.000000000000004 174 24.000000000000004 175 24.000000000000004;
createNode animCurveTA -n "J_wing01_L_rotateZ";
	rename -uid "D297BC52-47FF-6D4B-1B37-68B90E50669E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -34 2 -34 3 -34 4 -34 5 -34 6 -34 7 -34
		 8 -34 9 -34 10 -34 11 -34 12 -34 13 -34 14 -34 15 -34 16 -34 17 -34 18 -34 19 -34
		 20 -34 21 -34 22 -34 23 -34 24 -34 25 -34 26 -34 27 -34 28 -34 29 -34 30 -34 31 -34
		 32 -34 33 -34 34 -34 38 -34 39 -34 40 -34 41 -34 42 -34 43 -34 44 -34 45 -34 46 -34
		 47 -34 48 -34 49 -34 50 -34 51 -34 52 -34 53 -34 54 -34 55 -34 56 -34 57 -34 58 -34
		 59 -34 60 -34 61 -34 62 -34 63 -34 64 -34 65 -34 66 -34 67 -34 68 -34 69 -34 70 -34
		 71 -34 72 -34 73 -34 74 -34 75 -34 76 -34 80 -34 81 -34 82 -34 83 -34 84 -34 85 -34
		 86 -34 87 -34 88 -34 89 -34 90 -34 91 -34 92 -34 93 -34 94 -34 95 -34 96 -34 97 -34
		 98 -34 99 -34 100 -34 101 -34 102 -34 103 -34 104 -34 105 -34 106 -34 107 -34 108 -34
		 109 -34 110 -34 111 -34 112 -34 113 -34 114 -34 115 -34 116 -34 117 -34 118 -34 119 -34
		 120 -34 121 -34 122 -34 123 -34 127 -34 128 -34 129 -34 130 -34 131 -34 132 -34 133 -34
		 134 -34 135 -34 136 -34 137 -34 138 -34 139 -34 140 -34 141 -34 142 -34 143 -34 144 -34
		 145 -34 146 -34 147 -34 148 -34 149 -34 150 -34 151 -34 152 -34 153 -34 154 -34 155 -34
		 156 -34 157 -34 158 -34 159 -34 160 -34 161 -34 162 -34 163 -34 164 -34 165 -34 166 -34
		 167 -34 168 -34 169 -34 170 -34 171 -34 172 -34 173 -34 174 -34 175 -34;
createNode animCurveTA -n "J_wing01_R_rotateX";
	rename -uid "C6BC6F10-431B-EC35-C76A-CFBAE3433710";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.6799999475479126 2 1.6799999475479126
		 3 1.6799999475479126 4 1.6799999475479126 5 1.6799999475479126 6 1.6799999475479126
		 7 1.6799999475479126 8 1.6799999475479126 9 1.6799999475479126 10 1.6799999475479126
		 11 1.6799999475479126 12 1.6634660623596604 13 1.4157327727292353 14 1.0386010947899567
		 15 0.8399999737739563 16 0.8399999737739563 17 0.8399999737739563 18 0.8399999737739563
		 19 0.8399999737739563 20 0.8399999737739563 21 0.8399999737739563 22 0.8399999737739563
		 23 0.8399999737739563 24 0.8399999737739563 25 0.8399999737739563 26 0.8399999737739563
		 27 0.8399999737739563 28 0.8399999737739563 29 0.8399999737739563 30 0.8399999737739563
		 31 0.8399999737739563 32 0.8399999737739563 33 0.8399999737739563 34 0.8399999737739563
		 38 1.6799999475479126 39 1.6799999475479126 40 1.6799999475479126 41 1.6799999475479126
		 42 1.6799999475479126 43 1.6799999475479126 44 1.6799999475479126 45 1.6799999475479126
		 46 1.6799999475479126 47 1.6222499895095785 48 1.3599509684409914 49 1.0161484116822028
		 50 0.8399999737739563 51 0.8399999737739563 52 0.8399999737739563 53 0.8399999737739563
		 54 0.8399999737739563 55 0.8399999737739563 56 0.8399999737739563 57 0.8399999737739563
		 58 0.8399999737739563 59 0.8399999737739563 60 0.8399999737739563 61 0.8399999737739563
		 62 0.8399999737739563 63 0.8399999737739563 64 0.8399999737739563 65 0.8399999737739563
		 66 0.8399999737739563 67 0.8399999737739563 68 0.8399999737739563 69 0.8399999737739563
		 70 0.8399999737739563 71 0.8399999737739563 72 0.8399999737739563 73 0.8399999737739563
		 74 0.8399999737739563 75 0.8399999737739563 76 0.8399999737739563 80 1.6799999475479126
		 81 1.6799999475479126 82 1.6799999475479126 83 1.6799999475479126 84 1.6799999475479126
		 85 1.6799999475479126 86 1.6799999475479126 87 1.6799999475479126 88 1.6799999475479126
		 89 1.6799999475479126 90 1.6799999475479126 91 1.6799999475479126 92 1.6799999475479126
		 93 1.6799999475479126 94 1.6799999475479126 95 1.6799999475479126 96 1.5409874298980992
		 97 1.2239492101062623 98 0.94736863167057039 99 0.8399999737739563 100 0.8399999737739563
		 101 0.8399999737739563 102 0.8399999737739563 103 0.8399999737739563 104 0.8399999737739563
		 105 0.8399999737739563 106 0.8399999737739563 107 0.8399999737739563 108 0.8399999737739563
		 109 0.8399999737739563 110 0.8399999737739563 111 0.8399999737739563 112 0.8399999737739563
		 113 0.8399999737739563 114 0.8399999737739563 115 0.8399999737739563 116 0.8399999737739563
		 117 0.8399999737739563 118 0.8399999737739563 119 0.8399999737739563 120 0.8399999737739563
		 121 0.8399999737739563 122 0.8399999737739563 123 0.8399999737739563 127 1.6799999475479126
		 128 1.6799999475479126 129 1.6799999475479126 130 1.6799999475479126 131 1.6799999475479126
		 132 1.6799999475479126 133 1.6569696932136484 134 1.5375280629858716 135 1.3248733455074901
		 136 1.0868327632503783 137 0.89953927875325412 138 0.8399999737739563 139 0.8399999737739563
		 140 0.8399999737739563 141 0.8399999737739563 142 0.8399999737739563 143 0.8399999737739563
		 144 0.8399999737739563 145 0.8399999737739563 146 0.8399999737739563 147 0.8399999737739563
		 148 0.8399999737739563 149 0.8399999737739563 150 0.8399999737739563 151 0.8399999737739563
		 152 0.8399999737739563 153 0.8399999737739563 154 0.8399999737739563 155 0.8399999737739563
		 156 0.8399999737739563 157 0.8399999737739563 158 0.8399999737739563 159 0.8399999737739563
		 160 0.8399999737739563 161 0.8399999737739563 162 0.8399999737739563 163 0.8399999737739563
		 164 0.8399999737739563 165 0.8399999737739563 166 0.8399999737739563 167 0.8399999737739563
		 168 0.8399999737739563 169 0.8399999737739563 170 0.8399999737739563 171 0.8399999737739563
		 172 0.8399999737739563 173 0.8399999737739563 174 0.8399999737739563 175 0.8399999737739563;
createNode animCurveTA -n "J_wing01_R_rotateY";
	rename -uid "66DF559D-4556-9FD0-FF91-57A45027751B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -24.000000000000004 2 -24.000000000000004
		 3 -24.000000000000004 4 -24.000000000000004 5 -24.000000000000004 6 -24.000000000000004
		 7 -24.000000000000004 8 -24.000000000000004 9 -24.000000000000004 10 -24.000000000000004
		 11 -24.000000000000004 12 -24.000000000000004 13 -24.000000000000004 14 -24.000000000000004
		 15 -24.000000000000004 16 -24.000000000000004 17 -24.000000000000004 18 -24.000000000000004
		 19 -24.000000000000004 20 -24.000000000000004 21 -24.000000000000004 22 -24.000000000000004
		 23 -24.000000000000004 24 -24.000000000000004 25 -24.000000000000004 26 -24.000000000000004
		 27 -24.000000000000004 28 -24.000000000000004 29 -24.000000000000004 30 -24.000000000000004
		 31 -24.000000000000004 32 -24.000000000000004 33 -24.000000000000004 34 -24.000000000000004
		 38 -24.000000000000004 39 -24.000000000000004 40 -24.000000000000004 41 -24.000000000000004
		 42 -24.000000000000004 43 -24.000000000000004 44 -24.000000000000004 45 -24.000000000000004
		 46 -24.000000000000004 47 -24.000000000000004 48 -24.000000000000004 49 -24.000000000000004
		 50 -24.000000000000004 51 -24.000000000000004 52 -24.000000000000004 53 -24.000000000000004
		 54 -24.000000000000004 55 -24.000000000000004 56 -24.000000000000004 57 -24.000000000000004
		 58 -24.000000000000004 59 -24.000000000000004 60 -24.000000000000004 61 -24.000000000000004
		 62 -24.000000000000004 63 -24.000000000000004 64 -24.000000000000004 65 -24.000000000000004
		 66 -24.000000000000004 67 -24.000000000000004 68 -24.000000000000004 69 -24.000000000000004
		 70 -24.000000000000004 71 -24.000000000000004 72 -24.000000000000004 73 -24.000000000000004
		 74 -24.000000000000004 75 -24.000000000000004 76 -24.000000000000004 80 -24.000000000000004
		 81 -24.000000000000004 82 -24.000000000000004 83 -24.000000000000004 84 -24.000000000000004
		 85 -24.000000000000004 86 -24.000000000000004 87 -24.000000000000004 88 -24.000000000000004
		 89 -24.000000000000004 90 -24.000000000000004 91 -24.000000000000004 92 -24.000000000000004
		 93 -24.000000000000004 94 -24.000000000000004 95 -24.000000000000004 96 -24.000000000000004
		 97 -24.000000000000004 98 -24.000000000000004 99 -24.000000000000004 100 -24.000000000000004
		 101 -24.000000000000004 102 -24.000000000000004 103 -24.000000000000004 104 -24.000000000000004
		 105 -24.000000000000004 106 -24.000000000000004 107 -24.000000000000004 108 -24.000000000000004
		 109 -24.000000000000004 110 -24.000000000000004 111 -24.000000000000004 112 -24.000000000000004
		 113 -24.000000000000004 114 -24.000000000000004 115 -24.000000000000004 116 -24.000000000000004
		 117 -24.000000000000004 118 -24.000000000000004 119 -24.000000000000004 120 -24.000000000000004
		 121 -24.000000000000004 122 -24.000000000000004 123 -24.000000000000004 127 -24.000000000000004
		 128 -24.000000000000004 129 -24.000000000000004 130 -24.000000000000004 131 -24.000000000000004
		 132 -24.000000000000004 133 -24.000000000000004 134 -24.000000000000004 135 -24.000000000000004
		 136 -24.000000000000004 137 -24.000000000000004 138 -24.000000000000004 139 -24.000000000000004
		 140 -24.000000000000004 141 -24.000000000000004 142 -24.000000000000004 143 -24.000000000000004
		 144 -24.000000000000004 145 -24.000000000000004 146 -24.000000000000004 147 -24.000000000000004
		 148 -24.000000000000004 149 -24.000000000000004 150 -24.000000000000004 151 -24.000000000000004
		 152 -24.000000000000004 153 -24.000000000000004 154 -24.000000000000004 155 -24.000000000000004
		 156 -24.000000000000004 157 -24.000000000000004 158 -24.000000000000004 159 -24.000000000000004
		 160 -24.000000000000004 161 -24.000000000000004 162 -24.000000000000004 163 -24.000000000000004
		 164 -24.000000000000004 165 -24.000000000000004 166 -24.000000000000004 167 -24.000000000000004
		 168 -24.000000000000004 169 -24.000000000000004 170 -24.000000000000004 171 -24.000000000000004
		 172 -24.000000000000004 173 -24.000000000000004 174 -24.000000000000004 175 -24.000000000000004;
createNode animCurveTA -n "J_wing01_R_rotateZ";
	rename -uid "C779CC78-493D-A2B9-96F9-E1914C73E47E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 34 2 34 3 34 4 34 5 34 6 34 7 34 8 34
		 9 34 10 34 11 34 12 34 13 34 14 34 15 34 16 34 17 34 18 34 19 34 20 34 21 34 22 34
		 23 34 24 34 25 34 26 34 27 34 28 34 29 34 30 34 31 34 32 34 33 34 34 34 38 34 39 34
		 40 34 41 34 42 34 43 34 44 34 45 34 46 34 47 34 48 34 49 34 50 34 51 34 52 34 53 34
		 54 34 55 34 56 34 57 34 58 34 59 34 60 34 61 34 62 34 63 34 64 34 65 34 66 34 67 34
		 68 34 69 34 70 34 71 34 72 34 73 34 74 34 75 34 76 34 80 34 81 34 82 34 83 34 84 34
		 85 34 86 34 87 34 88 34 89 34 90 34 91 34 92 34 93 34 94 34 95 34 96 34 97 34 98 34
		 99 34 100 34 101 34 102 34 103 34 104 34 105 34 106 34 107 34 108 34 109 34 110 34
		 111 34 112 34 113 34 114 34 115 34 116 34 117 34 118 34 119 34 120 34 121 34 122 34
		 123 34 127 34 128 34 129 34 130 34 131 34 132 34 133 34 134 34 135 34 136 34 137 34
		 138 34 139 34 140 34 141 34 142 34 143 34 144 34 145 34 146 34 147 34 148 34 149 34
		 150 34 151 34 152 34 153 34 154 34 155 34 156 34 157 34 158 34 159 34 160 34 161 34
		 162 34 163 34 164 34 165 34 166 34 167 34 168 34 169 34 170 34 171 34 172 34 173 34
		 174 34 175 34;
createNode animCurveTA -n "J_wing02_L_rotateX";
	rename -uid "1613071A-48F3-B20C-EFD7-D98D2CC69A60";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.6799999475479126 2 1.6799999475479126
		 3 1.6799999475479126 4 1.6799999475479126 5 1.6799999475479126 6 1.6799999475479126
		 7 1.6799999475479126 8 1.6799999475479126 9 1.6799999475479126 10 1.6799999475479126
		 11 1.6799999475479126 12 1.6634660623596604 13 1.4157327727292353 14 1.0386010947899567
		 15 0.8399999737739563 16 0.8399999737739563 17 0.8399999737739563 18 0.8399999737739563
		 19 0.8399999737739563 20 0.8399999737739563 21 0.8399999737739563 22 0.8399999737739563
		 23 0.8399999737739563 24 0.8399999737739563 25 0.8399999737739563 26 0.8399999737739563
		 27 0.8399999737739563 28 0.8399999737739563 29 0.8399999737739563 30 0.8399999737739563
		 31 0.8399999737739563 32 0.8399999737739563 33 0.8399999737739563 34 0.8399999737739563
		 38 1.6799999475479126 39 1.6799999475479126 40 1.6799999475479126 41 1.6799999475479126
		 42 1.6799999475479126 43 1.6799999475479126 44 1.6799999475479126 45 1.6799999475479126
		 46 1.6799999475479126 47 1.6222499895095785 48 1.3599509684409914 49 1.0161484116822028
		 50 0.8399999737739563 51 0.8399999737739563 52 0.8399999737739563 53 0.8399999737739563
		 54 0.8399999737739563 55 0.8399999737739563 56 0.8399999737739563 57 0.8399999737739563
		 58 0.8399999737739563 59 0.8399999737739563 60 0.8399999737739563 61 0.8399999737739563
		 62 0.8399999737739563 63 0.8399999737739563 64 0.8399999737739563 65 0.8399999737739563
		 66 0.8399999737739563 67 0.8399999737739563 68 0.8399999737739563 69 0.8399999737739563
		 70 0.8399999737739563 71 0.8399999737739563 72 0.8399999737739563 73 0.8399999737739563
		 74 0.8399999737739563 75 0.8399999737739563 76 0.8399999737739563 80 1.6799999475479126
		 81 1.6799999475479126 82 1.6799999475479126 83 1.6799999475479126 84 1.6799999475479126
		 85 1.6799999475479126 86 1.6799999475479126 87 1.6799999475479126 88 1.6799999475479126
		 89 1.6799999475479126 90 1.6799999475479126 91 1.6799999475479126 92 1.6799999475479126
		 93 1.6799999475479126 94 1.6799999475479126 95 1.6799999475479126 96 1.5409874298980992
		 97 1.2239492101062623 98 0.94736863167057039 99 0.8399999737739563 100 0.8399999737739563
		 101 0.8399999737739563 102 0.8399999737739563 103 0.8399999737739563 104 0.8399999737739563
		 105 0.8399999737739563 106 0.8399999737739563 107 0.8399999737739563 108 0.8399999737739563
		 109 0.8399999737739563 110 0.8399999737739563 111 0.8399999737739563 112 0.8399999737739563
		 113 0.8399999737739563 114 0.8399999737739563 115 0.8399999737739563 116 0.8399999737739563
		 117 0.8399999737739563 118 0.8399999737739563 119 0.8399999737739563 120 0.8399999737739563
		 121 0.8399999737739563 122 0.8399999737739563 123 0.8399999737739563 127 1.6799999475479126
		 128 1.6799999475479126 129 1.6799999475479126 130 1.6799999475479126 131 1.6799999475479126
		 132 1.6799999475479126 133 1.6569696932136484 134 1.5375280629858716 135 1.3248733455074901
		 136 1.0868327632503783 137 0.89953927875325412 138 0.8399999737739563 139 0.8399999737739563
		 140 0.8399999737739563 141 0.8399999737739563 142 0.8399999737739563 143 0.8399999737739563
		 144 0.8399999737739563 145 0.8399999737739563 146 0.8399999737739563 147 0.8399999737739563
		 148 0.8399999737739563 149 0.8399999737739563 150 0.8399999737739563 151 0.8399999737739563
		 152 0.8399999737739563 153 0.8399999737739563 154 0.8399999737739563 155 0.8399999737739563
		 156 0.8399999737739563 157 0.8399999737739563 158 0.8399999737739563 159 0.8399999737739563
		 160 0.8399999737739563 161 0.8399999737739563 162 0.8399999737739563 163 0.8399999737739563
		 164 0.8399999737739563 165 0.8399999737739563 166 0.8399999737739563 167 0.8399999737739563
		 168 0.8399999737739563 169 0.8399999737739563 170 0.8399999737739563 171 0.8399999737739563
		 172 0.8399999737739563 173 0.8399999737739563 174 0.8399999737739563 175 0.8399999737739563;
createNode animCurveTA -n "J_wing02_L_rotateY";
	rename -uid "B70FEABB-4BFD-749C-2A11-75951DE98781";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 24.000000000000004 2 24.000000000000004
		 3 24.000000000000004 4 24.000000000000004 5 24.000000000000004 6 24.000000000000004
		 7 24.000000000000004 8 24.000000000000004 9 24.000000000000004 10 24.000000000000004
		 11 24.000000000000004 12 24.000000000000004 13 24.000000000000004 14 24.000000000000004
		 15 24.000000000000004 16 24.000000000000004 17 24.000000000000004 18 24.000000000000004
		 19 24.000000000000004 20 24.000000000000004 21 24.000000000000004 22 24.000000000000004
		 23 24.000000000000004 24 24.000000000000004 25 24.000000000000004 26 24.000000000000004
		 27 24.000000000000004 28 24.000000000000004 29 24.000000000000004 30 24.000000000000004
		 31 24.000000000000004 32 24.000000000000004 33 24.000000000000004 34 24.000000000000004
		 38 24.000000000000004 39 24.000000000000004 40 24.000000000000004 41 24.000000000000004
		 42 24.000000000000004 43 24.000000000000004 44 24.000000000000004 45 24.000000000000004
		 46 24.000000000000004 47 24.000000000000004 48 24.000000000000004 49 24.000000000000004
		 50 24.000000000000004 51 24.000000000000004 52 24.000000000000004 53 24.000000000000004
		 54 24.000000000000004 55 24.000000000000004 56 24.000000000000004 57 24.000000000000004
		 58 24.000000000000004 59 24.000000000000004 60 24.000000000000004 61 24.000000000000004
		 62 24.000000000000004 63 24.000000000000004 64 24.000000000000004 65 24.000000000000004
		 66 24.000000000000004 67 24.000000000000004 68 24.000000000000004 69 24.000000000000004
		 70 24.000000000000004 71 24.000000000000004 72 24.000000000000004 73 24.000000000000004
		 74 24.000000000000004 75 24.000000000000004 76 24.000000000000004 80 24.000000000000004
		 81 24.000000000000004 82 24.000000000000004 83 24.000000000000004 84 24.000000000000004
		 85 24.000000000000004 86 24.000000000000004 87 24.000000000000004 88 24.000000000000004
		 89 24.000000000000004 90 24.000000000000004 91 24.000000000000004 92 24.000000000000004
		 93 24.000000000000004 94 24.000000000000004 95 24.000000000000004 96 24.000000000000004
		 97 24.000000000000004 98 24.000000000000004 99 24.000000000000004 100 24.000000000000004
		 101 24.000000000000004 102 24.000000000000004 103 24.000000000000004 104 24.000000000000004
		 105 24.000000000000004 106 24.000000000000004 107 24.000000000000004 108 24.000000000000004
		 109 24.000000000000004 110 24.000000000000004 111 24.000000000000004 112 24.000000000000004
		 113 24.000000000000004 114 24.000000000000004 115 24.000000000000004 116 24.000000000000004
		 117 24.000000000000004 118 24.000000000000004 119 24.000000000000004 120 24.000000000000004
		 121 24.000000000000004 122 24.000000000000004 123 24.000000000000004 127 24.000000000000004
		 128 24.000000000000004 129 24.000000000000004 130 24.000000000000004 131 24.000000000000004
		 132 24.000000000000004 133 24.000000000000004 134 24.000000000000004 135 24.000000000000004
		 136 24.000000000000004 137 24.000000000000004 138 24.000000000000004 139 24.000000000000004
		 140 24.000000000000004 141 24.000000000000004 142 24.000000000000004 143 24.000000000000004
		 144 24.000000000000004 145 24.000000000000004 146 24.000000000000004 147 24.000000000000004
		 148 24.000000000000004 149 24.000000000000004 150 24.000000000000004 151 24.000000000000004
		 152 24.000000000000004 153 24.000000000000004 154 24.000000000000004 155 24.000000000000004
		 156 24.000000000000004 157 24.000000000000004 158 24.000000000000004 159 24.000000000000004
		 160 24.000000000000004 161 24.000000000000004 162 24.000000000000004 163 24.000000000000004
		 164 24.000000000000004 165 24.000000000000004 166 24.000000000000004 167 24.000000000000004
		 168 24.000000000000004 169 24.000000000000004 170 24.000000000000004 171 24.000000000000004
		 172 24.000000000000004 173 24.000000000000004 174 24.000000000000004 175 24.000000000000004;
createNode animCurveTA -n "J_wing02_L_rotateZ";
	rename -uid "A5CEC60C-47AD-A4DC-5632-969AA7518B20";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -32.349998474121094 2 -32.349998474121094
		 3 -32.349998474121094 4 -32.349998474121094 5 -32.349998474121094 6 -32.349998474121094
		 7 -32.349998474121094 8 -32.349998474121094 9 -32.349998474121094 10 -32.349998474121094
		 11 -32.349998474121094 12 -32.349998474121094 13 -32.349998474121094 14 -32.349998474121094
		 15 -32.349998474121094 16 -32.349998474121094 17 -32.349998474121094 18 -32.349998474121094
		 19 -32.349998474121094 20 -32.349998474121094 21 -32.349998474121094 22 -32.349998474121094
		 23 -32.349998474121094 24 -32.349998474121094 25 -32.349998474121094 26 -32.349998474121094
		 27 -32.349998474121094 28 -32.349998474121094 29 -32.349998474121094 30 -32.349998474121094
		 31 -32.349998474121094 32 -32.349998474121094 33 -32.349998474121094 34 -32.349998474121094
		 38 -32.349998474121094 39 -32.349998474121094 40 -32.349998474121094 41 -32.349998474121094
		 42 -32.349998474121094 43 -32.349998474121094 44 -32.349998474121094 45 -32.349998474121094
		 46 -32.349998474121094 47 -32.349998474121094 48 -32.349998474121094 49 -32.349998474121094
		 50 -32.349998474121094 51 -32.349998474121094 52 -32.349998474121094 53 -32.349998474121094
		 54 -32.349998474121094 55 -32.349998474121094 56 -32.349998474121094 57 -32.349998474121094
		 58 -32.349998474121094 59 -32.349998474121094 60 -32.349998474121094 61 -32.349998474121094
		 62 -32.349998474121094 63 -32.349998474121094 64 -32.349998474121094 65 -32.349998474121094
		 66 -32.349998474121094 67 -32.349998474121094 68 -32.349998474121094 69 -32.349998474121094
		 70 -32.349998474121094 71 -32.349998474121094 72 -32.349998474121094 73 -32.349998474121094
		 74 -32.349998474121094 75 -32.349998474121094 76 -32.349998474121094 80 -32.349998474121094
		 81 -32.349998474121094 82 -32.349998474121094 83 -32.349998474121094 84 -32.349998474121094
		 85 -32.349998474121094 86 -32.349998474121094 87 -32.349998474121094 88 -32.349998474121094
		 89 -32.349998474121094 90 -32.349998474121094 91 -32.349998474121094 92 -32.349998474121094
		 93 -32.349998474121094 94 -32.349998474121094 95 -32.349998474121094 96 -32.349998474121094
		 97 -32.349998474121094 98 -32.349998474121094 99 -32.349998474121094 100 -32.349998474121094
		 101 -32.349998474121094 102 -32.349998474121094 103 -32.349998474121094 104 -32.349998474121094
		 105 -32.349998474121094 106 -32.349998474121094 107 -32.349998474121094 108 -32.349998474121094
		 109 -32.349998474121094 110 -32.349998474121094 111 -32.349998474121094 112 -32.349998474121094
		 113 -32.349998474121094 114 -32.349998474121094 115 -32.349998474121094 116 -32.349998474121094
		 117 -32.349998474121094 118 -32.349998474121094 119 -32.349998474121094 120 -32.349998474121094
		 121 -32.349998474121094 122 -32.349998474121094 123 -32.349998474121094 127 -32.349998474121094
		 128 -32.349998474121094 129 -32.349998474121094 130 -32.349998474121094 131 -32.349998474121094
		 132 -32.349998474121094 133 -32.349998474121094 134 -32.349998474121094 135 -32.349998474121094
		 136 -32.349998474121094 137 -32.349998474121094 138 -32.349998474121094 139 -32.349998474121094
		 140 -32.349998474121094 141 -32.349998474121094 142 -32.349998474121094 143 -32.349998474121094
		 144 -32.349998474121094 145 -32.349998474121094 146 -32.349998474121094 147 -32.349998474121094
		 148 -32.349998474121094 149 -32.349998474121094 150 -32.349998474121094 151 -32.349998474121094
		 152 -32.349998474121094 153 -32.349998474121094 154 -32.349998474121094 155 -32.349998474121094
		 156 -32.349998474121094 157 -32.349998474121094 158 -32.349998474121094 159 -32.349998474121094
		 160 -32.349998474121094 161 -32.349998474121094 162 -32.349998474121094 163 -32.349998474121094
		 164 -32.349998474121094 165 -32.349998474121094 166 -32.349998474121094 167 -32.349998474121094
		 168 -32.349998474121094 169 -32.349998474121094 170 -32.349998474121094 171 -32.349998474121094
		 172 -32.349998474121094 173 -32.349998474121094 174 -32.349998474121094 175 -32.349998474121094;
createNode animCurveTA -n "J_wing02_R_rotateX";
	rename -uid "B4173C7A-4D9B-195C-E966-BD9EABF41BC9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.6799999475479126 2 1.6799999475479126
		 3 1.6799999475479126 4 1.6799999475479126 5 1.6799999475479126 6 1.6799999475479126
		 7 1.6799999475479126 8 1.6799999475479126 9 1.6799999475479126 10 1.6799999475479126
		 11 1.6799999475479126 12 1.6634660623596604 13 1.4157327727292353 14 1.0386010947899567
		 15 0.8399999737739563 16 0.8399999737739563 17 0.8399999737739563 18 0.8399999737739563
		 19 0.8399999737739563 20 0.8399999737739563 21 0.8399999737739563 22 0.8399999737739563
		 23 0.8399999737739563 24 0.8399999737739563 25 0.8399999737739563 26 0.8399999737739563
		 27 0.8399999737739563 28 0.8399999737739563 29 0.8399999737739563 30 0.8399999737739563
		 31 0.8399999737739563 32 0.8399999737739563 33 0.8399999737739563 34 0.8399999737739563
		 38 1.6799999475479126 39 1.6799999475479126 40 1.6799999475479126 41 1.6799999475479126
		 42 1.6799999475479126 43 1.6799999475479126 44 1.6799999475479126 45 1.6799999475479126
		 46 1.6799999475479126 47 1.6222499895095785 48 1.3599509684409914 49 1.0161484116822028
		 50 0.8399999737739563 51 0.8399999737739563 52 0.8399999737739563 53 0.8399999737739563
		 54 0.8399999737739563 55 0.8399999737739563 56 0.8399999737739563 57 0.8399999737739563
		 58 0.8399999737739563 59 0.8399999737739563 60 0.8399999737739563 61 0.8399999737739563
		 62 0.8399999737739563 63 0.8399999737739563 64 0.8399999737739563 65 0.8399999737739563
		 66 0.8399999737739563 67 0.8399999737739563 68 0.8399999737739563 69 0.8399999737739563
		 70 0.8399999737739563 71 0.8399999737739563 72 0.8399999737739563 73 0.8399999737739563
		 74 0.8399999737739563 75 0.8399999737739563 76 0.8399999737739563 80 1.6799999475479126
		 81 1.6799999475479126 82 1.6799999475479126 83 1.6799999475479126 84 1.6799999475479126
		 85 1.6799999475479126 86 1.6799999475479126 87 1.6799999475479126 88 1.6799999475479126
		 89 1.6799999475479126 90 1.6799999475479126 91 1.6799999475479126 92 1.6799999475479126
		 93 1.6799999475479126 94 1.6799999475479126 95 1.6799999475479126 96 1.5409874298980992
		 97 1.2239492101062623 98 0.94736863167057039 99 0.8399999737739563 100 0.8399999737739563
		 101 0.8399999737739563 102 0.8399999737739563 103 0.8399999737739563 104 0.8399999737739563
		 105 0.8399999737739563 106 0.8399999737739563 107 0.8399999737739563 108 0.8399999737739563
		 109 0.8399999737739563 110 0.8399999737739563 111 0.8399999737739563 112 0.8399999737739563
		 113 0.8399999737739563 114 0.8399999737739563 115 0.8399999737739563 116 0.8399999737739563
		 117 0.8399999737739563 118 0.8399999737739563 119 0.8399999737739563 120 0.8399999737739563
		 121 0.8399999737739563 122 0.8399999737739563 123 0.8399999737739563 127 1.6799999475479126
		 128 1.6799999475479126 129 1.6799999475479126 130 1.6799999475479126 131 1.6799999475479126
		 132 1.6799999475479126 133 1.6569696932136484 134 1.5375280629858716 135 1.3248733455074901
		 136 1.0868327632503783 137 0.89953927875325412 138 0.8399999737739563 139 0.8399999737739563
		 140 0.8399999737739563 141 0.8399999737739563 142 0.8399999737739563 143 0.8399999737739563
		 144 0.8399999737739563 145 0.8399999737739563 146 0.8399999737739563 147 0.8399999737739563
		 148 0.8399999737739563 149 0.8399999737739563 150 0.8399999737739563 151 0.8399999737739563
		 152 0.8399999737739563 153 0.8399999737739563 154 0.8399999737739563 155 0.8399999737739563
		 156 0.8399999737739563 157 0.8399999737739563 158 0.8399999737739563 159 0.8399999737739563
		 160 0.8399999737739563 161 0.8399999737739563 162 0.8399999737739563 163 0.8399999737739563
		 164 0.8399999737739563 165 0.8399999737739563 166 0.8399999737739563 167 0.8399999737739563
		 168 0.8399999737739563 169 0.8399999737739563 170 0.8399999737739563 171 0.8399999737739563
		 172 0.8399999737739563 173 0.8399999737739563 174 0.8399999737739563 175 0.8399999737739563;
createNode animCurveTA -n "J_wing02_R_rotateY";
	rename -uid "0234E793-4285-695F-37F3-448BF217EA58";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -24.000000000000004 2 -24.000000000000004
		 3 -24.000000000000004 4 -24.000000000000004 5 -24.000000000000004 6 -24.000000000000004
		 7 -24.000000000000004 8 -24.000000000000004 9 -24.000000000000004 10 -24.000000000000004
		 11 -24.000000000000004 12 -24.000000000000004 13 -24.000000000000004 14 -24.000000000000004
		 15 -24.000000000000004 16 -24.000000000000004 17 -24.000000000000004 18 -24.000000000000004
		 19 -24.000000000000004 20 -24.000000000000004 21 -24.000000000000004 22 -24.000000000000004
		 23 -24.000000000000004 24 -24.000000000000004 25 -24.000000000000004 26 -24.000000000000004
		 27 -24.000000000000004 28 -24.000000000000004 29 -24.000000000000004 30 -24.000000000000004
		 31 -24.000000000000004 32 -24.000000000000004 33 -24.000000000000004 34 -24.000000000000004
		 38 -24.000000000000004 39 -24.000000000000004 40 -24.000000000000004 41 -24.000000000000004
		 42 -24.000000000000004 43 -24.000000000000004 44 -24.000000000000004 45 -24.000000000000004
		 46 -24.000000000000004 47 -24.000000000000004 48 -24.000000000000004 49 -24.000000000000004
		 50 -24.000000000000004 51 -24.000000000000004 52 -24.000000000000004 53 -24.000000000000004
		 54 -24.000000000000004 55 -24.000000000000004 56 -24.000000000000004 57 -24.000000000000004
		 58 -24.000000000000004 59 -24.000000000000004 60 -24.000000000000004 61 -24.000000000000004
		 62 -24.000000000000004 63 -24.000000000000004 64 -24.000000000000004 65 -24.000000000000004
		 66 -24.000000000000004 67 -24.000000000000004 68 -24.000000000000004 69 -24.000000000000004
		 70 -24.000000000000004 71 -24.000000000000004 72 -24.000000000000004 73 -24.000000000000004
		 74 -24.000000000000004 75 -24.000000000000004 76 -24.000000000000004 80 -24.000000000000004
		 81 -24.000000000000004 82 -24.000000000000004 83 -24.000000000000004 84 -24.000000000000004
		 85 -24.000000000000004 86 -24.000000000000004 87 -24.000000000000004 88 -24.000000000000004
		 89 -24.000000000000004 90 -24.000000000000004 91 -24.000000000000004 92 -24.000000000000004
		 93 -24.000000000000004 94 -24.000000000000004 95 -24.000000000000004 96 -24.000000000000004
		 97 -24.000000000000004 98 -24.000000000000004 99 -24.000000000000004 100 -24.000000000000004
		 101 -24.000000000000004 102 -24.000000000000004 103 -24.000000000000004 104 -24.000000000000004
		 105 -24.000000000000004 106 -24.000000000000004 107 -24.000000000000004 108 -24.000000000000004
		 109 -24.000000000000004 110 -24.000000000000004 111 -24.000000000000004 112 -24.000000000000004
		 113 -24.000000000000004 114 -24.000000000000004 115 -24.000000000000004 116 -24.000000000000004
		 117 -24.000000000000004 118 -24.000000000000004 119 -24.000000000000004 120 -24.000000000000004
		 121 -24.000000000000004 122 -24.000000000000004 123 -24.000000000000004 127 -24.000000000000004
		 128 -24.000000000000004 129 -24.000000000000004 130 -24.000000000000004 131 -24.000000000000004
		 132 -24.000000000000004 133 -24.000000000000004 134 -24.000000000000004 135 -24.000000000000004
		 136 -24.000000000000004 137 -24.000000000000004 138 -24.000000000000004 139 -24.000000000000004
		 140 -24.000000000000004 141 -24.000000000000004 142 -24.000000000000004 143 -24.000000000000004
		 144 -24.000000000000004 145 -24.000000000000004 146 -24.000000000000004 147 -24.000000000000004
		 148 -24.000000000000004 149 -24.000000000000004 150 -24.000000000000004 151 -24.000000000000004
		 152 -24.000000000000004 153 -24.000000000000004 154 -24.000000000000004 155 -24.000000000000004
		 156 -24.000000000000004 157 -24.000000000000004 158 -24.000000000000004 159 -24.000000000000004
		 160 -24.000000000000004 161 -24.000000000000004 162 -24.000000000000004 163 -24.000000000000004
		 164 -24.000000000000004 165 -24.000000000000004 166 -24.000000000000004 167 -24.000000000000004
		 168 -24.000000000000004 169 -24.000000000000004 170 -24.000000000000004 171 -24.000000000000004
		 172 -24.000000000000004 173 -24.000000000000004 174 -24.000000000000004 175 -24.000000000000004;
createNode animCurveTA -n "J_wing02_R_rotateZ";
	rename -uid "00BEF939-4D42-ECA7-59D7-9BA3B7FB746A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 32.349998474121094 2 32.349998474121094
		 3 32.349998474121094 4 32.349998474121094 5 32.349998474121094 6 32.349998474121094
		 7 32.349998474121094 8 32.349998474121094 9 32.349998474121094 10 32.349998474121094
		 11 32.349998474121094 12 32.349998474121094 13 32.349998474121094 14 32.349998474121094
		 15 32.349998474121094 16 32.349998474121094 17 32.349998474121094 18 32.349998474121094
		 19 32.349998474121094 20 32.349998474121094 21 32.349998474121094 22 32.349998474121094
		 23 32.349998474121094 24 32.349998474121094 25 32.349998474121094 26 32.349998474121094
		 27 32.349998474121094 28 32.349998474121094 29 32.349998474121094 30 32.349998474121094
		 31 32.349998474121094 32 32.349998474121094 33 32.349998474121094 34 32.349998474121094
		 38 32.349998474121094 39 32.349998474121094 40 32.349998474121094 41 32.349998474121094
		 42 32.349998474121094 43 32.349998474121094 44 32.349998474121094 45 32.349998474121094
		 46 32.349998474121094 47 32.349998474121094 48 32.349998474121094 49 32.349998474121094
		 50 32.349998474121094 51 32.349998474121094 52 32.349998474121094 53 32.349998474121094
		 54 32.349998474121094 55 32.349998474121094 56 32.349998474121094 57 32.349998474121094
		 58 32.349998474121094 59 32.349998474121094 60 32.349998474121094 61 32.349998474121094
		 62 32.349998474121094 63 32.349998474121094 64 32.349998474121094 65 32.349998474121094
		 66 32.349998474121094 67 32.349998474121094 68 32.349998474121094 69 32.349998474121094
		 70 32.349998474121094 71 32.349998474121094 72 32.349998474121094 73 32.349998474121094
		 74 32.349998474121094 75 32.349998474121094 76 32.349998474121094 80 32.349998474121094
		 81 32.349998474121094 82 32.349998474121094 83 32.349998474121094 84 32.349998474121094
		 85 32.349998474121094 86 32.349998474121094 87 32.349998474121094 88 32.349998474121094
		 89 32.349998474121094 90 32.349998474121094 91 32.349998474121094 92 32.349998474121094
		 93 32.349998474121094 94 32.349998474121094 95 32.349998474121094 96 32.349998474121094
		 97 32.349998474121094 98 32.349998474121094 99 32.349998474121094 100 32.349998474121094
		 101 32.349998474121094 102 32.349998474121094 103 32.349998474121094 104 32.349998474121094
		 105 32.349998474121094 106 32.349998474121094 107 32.349998474121094 108 32.349998474121094
		 109 32.349998474121094 110 32.349998474121094 111 32.349998474121094 112 32.349998474121094
		 113 32.349998474121094 114 32.349998474121094 115 32.349998474121094 116 32.349998474121094
		 117 32.349998474121094 118 32.349998474121094 119 32.349998474121094 120 32.349998474121094
		 121 32.349998474121094 122 32.349998474121094 123 32.349998474121094 127 32.349998474121094
		 128 32.349998474121094 129 32.349998474121094 130 32.349998474121094 131 32.349998474121094
		 132 32.349998474121094 133 32.349998474121094 134 32.349998474121094 135 32.349998474121094
		 136 32.349998474121094 137 32.349998474121094 138 32.349998474121094 139 32.349998474121094
		 140 32.349998474121094 141 32.349998474121094 142 32.349998474121094 143 32.349998474121094
		 144 32.349998474121094 145 32.349998474121094 146 32.349998474121094 147 32.349998474121094
		 148 32.349998474121094 149 32.349998474121094 150 32.349998474121094 151 32.349998474121094
		 152 32.349998474121094 153 32.349998474121094 154 32.349998474121094 155 32.349998474121094
		 156 32.349998474121094 157 32.349998474121094 158 32.349998474121094 159 32.349998474121094
		 160 32.349998474121094 161 32.349998474121094 162 32.349998474121094 163 32.349998474121094
		 164 32.349998474121094 165 32.349998474121094 166 32.349998474121094 167 32.349998474121094
		 168 32.349998474121094 169 32.349998474121094 170 32.349998474121094 171 32.349998474121094
		 172 32.349998474121094 173 32.349998474121094 174 32.349998474121094 175 32.349998474121094;
createNode animCurveTA -n "J_wing03_L_rotateX";
	rename -uid "6176F018-46DD-3753-EBB0-7AA00341B8A7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.6799999475479126 2 1.6799999475479126
		 3 1.6799999475479126 4 1.6799999475479126 5 1.6799999475479126 6 1.6799999475479126
		 7 1.6799999475479126 8 1.6799999475479126 9 1.6799999475479126 10 1.6799999475479126
		 11 1.6799999475479126 12 1.6634660623596604 13 1.4157327727292353 14 1.0386010947899567
		 15 0.8399999737739563 16 0.8399999737739563 17 0.8399999737739563 18 0.8399999737739563
		 19 0.8399999737739563 20 0.8399999737739563 21 0.8399999737739563 22 0.8399999737739563
		 23 0.8399999737739563 24 0.8399999737739563 25 0.8399999737739563 26 0.8399999737739563
		 27 0.8399999737739563 28 0.8399999737739563 29 0.8399999737739563 30 0.8399999737739563
		 31 0.8399999737739563 32 0.8399999737739563 33 0.8399999737739563 34 0.8399999737739563
		 38 1.6799999475479126 39 1.6799999475479126 40 1.6799999475479126 41 1.6799999475479126
		 42 1.6799999475479126 43 1.6799999475479126 44 1.6799999475479126 45 1.6799999475479126
		 46 1.6799999475479126 47 1.6222499895095785 48 1.3599509684409914 49 1.0161484116822028
		 50 0.8399999737739563 51 0.8399999737739563 52 0.8399999737739563 53 0.8399999737739563
		 54 0.8399999737739563 55 0.8399999737739563 56 0.8399999737739563 57 0.8399999737739563
		 58 0.8399999737739563 59 0.8399999737739563 60 0.8399999737739563 61 0.8399999737739563
		 62 0.8399999737739563 63 0.8399999737739563 64 0.8399999737739563 65 0.8399999737739563
		 66 0.8399999737739563 67 0.8399999737739563 68 0.8399999737739563 69 0.8399999737739563
		 70 0.8399999737739563 71 0.8399999737739563 72 0.8399999737739563 73 0.8399999737739563
		 74 0.8399999737739563 75 0.8399999737739563 76 0.8399999737739563 80 1.6799999475479126
		 81 1.6799999475479126 82 1.6799999475479126 83 1.6799999475479126 84 1.6799999475479126
		 85 1.6799999475479126 86 1.6799999475479126 87 1.6799999475479126 88 1.6799999475479126
		 89 1.6799999475479126 90 1.6799999475479126 91 1.6799999475479126 92 1.6799999475479126
		 93 1.6799999475479126 94 1.6799999475479126 95 1.6799999475479126 96 1.5409874298980992
		 97 1.2239492101062623 98 0.94736863167057039 99 0.8399999737739563 100 0.8399999737739563
		 101 0.8399999737739563 102 0.8399999737739563 103 0.8399999737739563 104 0.8399999737739563
		 105 0.8399999737739563 106 0.8399999737739563 107 0.8399999737739563 108 0.8399999737739563
		 109 0.8399999737739563 110 0.8399999737739563 111 0.8399999737739563 112 0.8399999737739563
		 113 0.8399999737739563 114 0.8399999737739563 115 0.8399999737739563 116 0.8399999737739563
		 117 0.8399999737739563 118 0.8399999737739563 119 0.8399999737739563 120 0.8399999737739563
		 121 0.8399999737739563 122 0.8399999737739563 123 0.8399999737739563 127 1.6799999475479126
		 128 1.6799999475479126 129 1.6799999475479126 130 1.6799999475479126 131 1.6799999475479126
		 132 1.6799999475479126 133 1.6569696932136484 134 1.5375280629858716 135 1.3248733455074901
		 136 1.0868327632503783 137 0.89953927875325412 138 0.8399999737739563 139 0.8399999737739563
		 140 0.8399999737739563 141 0.8399999737739563 142 0.8399999737739563 143 0.8399999737739563
		 144 0.8399999737739563 145 0.8399999737739563 146 0.8399999737739563 147 0.8399999737739563
		 148 0.8399999737739563 149 0.8399999737739563 150 0.8399999737739563 151 0.8399999737739563
		 152 0.8399999737739563 153 0.8399999737739563 154 0.8399999737739563 155 0.8399999737739563
		 156 0.8399999737739563 157 0.8399999737739563 158 0.8399999737739563 159 0.8399999737739563
		 160 0.8399999737739563 161 0.8399999737739563 162 0.8399999737739563 163 0.8399999737739563
		 164 0.8399999737739563 165 0.8399999737739563 166 0.8399999737739563 167 0.8399999737739563
		 168 0.8399999737739563 169 0.8399999737739563 170 0.8399999737739563 171 0.8399999737739563
		 172 0.8399999737739563 173 0.8399999737739563 174 0.8399999737739563 175 0.8399999737739563;
createNode animCurveTA -n "J_wing03_L_rotateY";
	rename -uid "8B571039-4349-1E02-8D6B-02878D4104AC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 24.000000000000004 2 24.000000000000004
		 3 24.000000000000004 4 24.000000000000004 5 24.000000000000004 6 24.000000000000004
		 7 24.000000000000004 8 24.000000000000004 9 24.000000000000004 10 24.000000000000004
		 11 24.000000000000004 12 24.000000000000004 13 24.000000000000004 14 24.000000000000004
		 15 24.000000000000004 16 24.000000000000004 17 24.000000000000004 18 24.000000000000004
		 19 24.000000000000004 20 24.000000000000004 21 24.000000000000004 22 24.000000000000004
		 23 24.000000000000004 24 24.000000000000004 25 24.000000000000004 26 24.000000000000004
		 27 24.000000000000004 28 24.000000000000004 29 24.000000000000004 30 24.000000000000004
		 31 24.000000000000004 32 24.000000000000004 33 24.000000000000004 34 24.000000000000004
		 38 24.000000000000004 39 24.000000000000004 40 24.000000000000004 41 24.000000000000004
		 42 24.000000000000004 43 24.000000000000004 44 24.000000000000004 45 24.000000000000004
		 46 24.000000000000004 47 24.000000000000004 48 24.000000000000004 49 24.000000000000004
		 50 24.000000000000004 51 24.000000000000004 52 24.000000000000004 53 24.000000000000004
		 54 24.000000000000004 55 24.000000000000004 56 24.000000000000004 57 24.000000000000004
		 58 24.000000000000004 59 24.000000000000004 60 24.000000000000004 61 24.000000000000004
		 62 24.000000000000004 63 24.000000000000004 64 24.000000000000004 65 24.000000000000004
		 66 24.000000000000004 67 24.000000000000004 68 24.000000000000004 69 24.000000000000004
		 70 24.000000000000004 71 24.000000000000004 72 24.000000000000004 73 24.000000000000004
		 74 24.000000000000004 75 24.000000000000004 76 24.000000000000004 80 24.000000000000004
		 81 24.000000000000004 82 24.000000000000004 83 24.000000000000004 84 24.000000000000004
		 85 24.000000000000004 86 24.000000000000004 87 24.000000000000004 88 24.000000000000004
		 89 24.000000000000004 90 24.000000000000004 91 24.000000000000004 92 24.000000000000004
		 93 24.000000000000004 94 24.000000000000004 95 24.000000000000004 96 24.000000000000004
		 97 24.000000000000004 98 24.000000000000004 99 24.000000000000004 100 24.000000000000004
		 101 24.000000000000004 102 24.000000000000004 103 24.000000000000004 104 24.000000000000004
		 105 24.000000000000004 106 24.000000000000004 107 24.000000000000004 108 24.000000000000004
		 109 24.000000000000004 110 24.000000000000004 111 24.000000000000004 112 24.000000000000004
		 113 24.000000000000004 114 24.000000000000004 115 24.000000000000004 116 24.000000000000004
		 117 24.000000000000004 118 24.000000000000004 119 24.000000000000004 120 24.000000000000004
		 121 24.000000000000004 122 24.000000000000004 123 24.000000000000004 127 24.000000000000004
		 128 24.000000000000004 129 24.000000000000004 130 24.000000000000004 131 24.000000000000004
		 132 24.000000000000004 133 24.000000000000004 134 24.000000000000004 135 24.000000000000004
		 136 24.000000000000004 137 24.000000000000004 138 24.000000000000004 139 24.000000000000004
		 140 24.000000000000004 141 24.000000000000004 142 24.000000000000004 143 24.000000000000004
		 144 24.000000000000004 145 24.000000000000004 146 24.000000000000004 147 24.000000000000004
		 148 24.000000000000004 149 24.000000000000004 150 24.000000000000004 151 24.000000000000004
		 152 24.000000000000004 153 24.000000000000004 154 24.000000000000004 155 24.000000000000004
		 156 24.000000000000004 157 24.000000000000004 158 24.000000000000004 159 24.000000000000004
		 160 24.000000000000004 161 24.000000000000004 162 24.000000000000004 163 24.000000000000004
		 164 24.000000000000004 165 24.000000000000004 166 24.000000000000004 167 24.000000000000004
		 168 24.000000000000004 169 24.000000000000004 170 24.000000000000004 171 24.000000000000004
		 172 24.000000000000004 173 24.000000000000004 174 24.000000000000004 175 24.000000000000004;
createNode animCurveTA -n "J_wing03_L_rotateZ";
	rename -uid "BE287959-4E61-F067-6128-2399BF72EBBA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -30.700000762939453 2 -30.700000762939453
		 3 -30.700000762939453 4 -30.700000762939453 5 -30.700000762939453 6 -30.700000762939453
		 7 -30.700000762939453 8 -30.700000762939453 9 -30.700000762939453 10 -30.700000762939453
		 11 -30.700000762939453 12 -30.700000762939453 13 -30.700000762939453 14 -30.700000762939453
		 15 -30.700000762939453 16 -30.700000762939453 17 -30.700000762939453 18 -30.700000762939453
		 19 -30.700000762939453 20 -30.700000762939453 21 -30.700000762939453 22 -30.700000762939453
		 23 -30.700000762939453 24 -30.700000762939453 25 -30.700000762939453 26 -30.700000762939453
		 27 -30.700000762939453 28 -30.700000762939453 29 -30.700000762939453 30 -30.700000762939453
		 31 -30.700000762939453 32 -30.700000762939453 33 -30.700000762939453 34 -30.700000762939453
		 38 -30.700000762939453 39 -30.700000762939453 40 -30.700000762939453 41 -30.700000762939453
		 42 -30.700000762939453 43 -30.700000762939453 44 -30.700000762939453 45 -30.700000762939453
		 46 -30.700000762939453 47 -30.700000762939453 48 -30.700000762939453 49 -30.700000762939453
		 50 -30.700000762939453 51 -30.700000762939453 52 -30.700000762939453 53 -30.700000762939453
		 54 -30.700000762939453 55 -30.700000762939453 56 -30.700000762939453 57 -30.700000762939453
		 58 -30.700000762939453 59 -30.700000762939453 60 -30.700000762939453 61 -30.700000762939453
		 62 -30.700000762939453 63 -30.700000762939453 64 -30.700000762939453 65 -30.700000762939453
		 66 -30.700000762939453 67 -30.700000762939453 68 -30.700000762939453 69 -30.700000762939453
		 70 -30.700000762939453 71 -30.700000762939453 72 -30.700000762939453 73 -30.700000762939453
		 74 -30.700000762939453 75 -30.700000762939453 76 -30.700000762939453 80 -30.700000762939453
		 81 -30.700000762939453 82 -30.700000762939453 83 -30.700000762939453 84 -30.700000762939453
		 85 -30.700000762939453 86 -30.700000762939453 87 -30.700000762939453 88 -30.700000762939453
		 89 -30.700000762939453 90 -30.700000762939453 91 -30.700000762939453 92 -30.700000762939453
		 93 -30.700000762939453 94 -30.700000762939453 95 -30.700000762939453 96 -30.700000762939453
		 97 -30.700000762939453 98 -30.700000762939453 99 -30.700000762939453 100 -30.700000762939453
		 101 -30.700000762939453 102 -30.700000762939453 103 -30.700000762939453 104 -30.700000762939453
		 105 -30.700000762939453 106 -30.700000762939453 107 -30.700000762939453 108 -30.700000762939453
		 109 -30.700000762939453 110 -30.700000762939453 111 -30.700000762939453 112 -30.700000762939453
		 113 -30.700000762939453 114 -30.700000762939453 115 -30.700000762939453 116 -30.700000762939453
		 117 -30.700000762939453 118 -30.700000762939453 119 -30.700000762939453 120 -30.700000762939453
		 121 -30.700000762939453 122 -30.700000762939453 123 -30.700000762939453 127 -30.700000762939453
		 128 -30.700000762939453 129 -30.700000762939453 130 -30.700000762939453 131 -30.700000762939453
		 132 -30.700000762939453 133 -30.700000762939453 134 -30.700000762939453 135 -30.700000762939453
		 136 -30.700000762939453 137 -30.700000762939453 138 -30.700000762939453 139 -30.700000762939453
		 140 -30.700000762939453 141 -30.700000762939453 142 -30.700000762939453 143 -30.700000762939453
		 144 -30.700000762939453 145 -30.700000762939453 146 -30.700000762939453 147 -30.700000762939453
		 148 -30.700000762939453 149 -30.700000762939453 150 -30.700000762939453 151 -30.700000762939453
		 152 -30.700000762939453 153 -30.700000762939453 154 -30.700000762939453 155 -30.700000762939453
		 156 -30.700000762939453 157 -30.700000762939453 158 -30.700000762939453 159 -30.700000762939453
		 160 -30.700000762939453 161 -30.700000762939453 162 -30.700000762939453 163 -30.700000762939453
		 164 -30.700000762939453 165 -30.700000762939453 166 -30.700000762939453 167 -30.700000762939453
		 168 -30.700000762939453 169 -30.700000762939453 170 -30.700000762939453 171 -30.700000762939453
		 172 -30.700000762939453 173 -30.700000762939453 174 -30.700000762939453 175 -30.700000762939453;
createNode animCurveTA -n "J_wing03_R_rotateX";
	rename -uid "02F60382-4F5C-124F-0DA4-BDAD6BF1BBA2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.6799999475479126 2 1.6799999475479126
		 3 1.6799999475479126 4 1.6799999475479126 5 1.6799999475479126 6 1.6799999475479126
		 7 1.6799999475479126 8 1.6799999475479126 9 1.6799999475479126 10 1.6799999475479126
		 11 1.6799999475479126 12 1.6634660623596604 13 1.4157327727292353 14 1.0386010947899567
		 15 0.8399999737739563 16 0.8399999737739563 17 0.8399999737739563 18 0.8399999737739563
		 19 0.8399999737739563 20 0.8399999737739563 21 0.8399999737739563 22 0.8399999737739563
		 23 0.8399999737739563 24 0.8399999737739563 25 0.8399999737739563 26 0.8399999737739563
		 27 0.8399999737739563 28 0.8399999737739563 29 0.8399999737739563 30 0.8399999737739563
		 31 0.8399999737739563 32 0.8399999737739563 33 0.8399999737739563 34 0.8399999737739563
		 38 1.6799999475479126 39 1.6799999475479126 40 1.6799999475479126 41 1.6799999475479126
		 42 1.6799999475479126 43 1.6799999475479126 44 1.6799999475479126 45 1.6799999475479126
		 46 1.6799999475479126 47 1.6222499895095785 48 1.3599509684409914 49 1.0161484116822028
		 50 0.8399999737739563 51 0.8399999737739563 52 0.8399999737739563 53 0.8399999737739563
		 54 0.8399999737739563 55 0.8399999737739563 56 0.8399999737739563 57 0.8399999737739563
		 58 0.8399999737739563 59 0.8399999737739563 60 0.8399999737739563 61 0.8399999737739563
		 62 0.8399999737739563 63 0.8399999737739563 64 0.8399999737739563 65 0.8399999737739563
		 66 0.8399999737739563 67 0.8399999737739563 68 0.8399999737739563 69 0.8399999737739563
		 70 0.8399999737739563 71 0.8399999737739563 72 0.8399999737739563 73 0.8399999737739563
		 74 0.8399999737739563 75 0.8399999737739563 76 0.8399999737739563 80 1.6799999475479126
		 81 1.6799999475479126 82 1.6799999475479126 83 1.6799999475479126 84 1.6799999475479126
		 85 1.6799999475479126 86 1.6799999475479126 87 1.6799999475479126 88 1.6799999475479126
		 89 1.6799999475479126 90 1.6799999475479126 91 1.6799999475479126 92 1.6799999475479126
		 93 1.6799999475479126 94 1.6799999475479126 95 1.6799999475479126 96 1.5409874298980992
		 97 1.2239492101062623 98 0.94736863167057039 99 0.8399999737739563 100 0.8399999737739563
		 101 0.8399999737739563 102 0.8399999737739563 103 0.8399999737739563 104 0.8399999737739563
		 105 0.8399999737739563 106 0.8399999737739563 107 0.8399999737739563 108 0.8399999737739563
		 109 0.8399999737739563 110 0.8399999737739563 111 0.8399999737739563 112 0.8399999737739563
		 113 0.8399999737739563 114 0.8399999737739563 115 0.8399999737739563 116 0.8399999737739563
		 117 0.8399999737739563 118 0.8399999737739563 119 0.8399999737739563 120 0.8399999737739563
		 121 0.8399999737739563 122 0.8399999737739563 123 0.8399999737739563 127 1.6799999475479126
		 128 1.6799999475479126 129 1.6799999475479126 130 1.6799999475479126 131 1.6799999475479126
		 132 1.6799999475479126 133 1.6569696932136484 134 1.5375280629858716 135 1.3248733455074901
		 136 1.0868327632503783 137 0.89953927875325412 138 0.8399999737739563 139 0.8399999737739563
		 140 0.8399999737739563 141 0.8399999737739563 142 0.8399999737739563 143 0.8399999737739563
		 144 0.8399999737739563 145 0.8399999737739563 146 0.8399999737739563 147 0.8399999737739563
		 148 0.8399999737739563 149 0.8399999737739563 150 0.8399999737739563 151 0.8399999737739563
		 152 0.8399999737739563 153 0.8399999737739563 154 0.8399999737739563 155 0.8399999737739563
		 156 0.8399999737739563 157 0.8399999737739563 158 0.8399999737739563 159 0.8399999737739563
		 160 0.8399999737739563 161 0.8399999737739563 162 0.8399999737739563 163 0.8399999737739563
		 164 0.8399999737739563 165 0.8399999737739563 166 0.8399999737739563 167 0.8399999737739563
		 168 0.8399999737739563 169 0.8399999737739563 170 0.8399999737739563 171 0.8399999737739563
		 172 0.8399999737739563 173 0.8399999737739563 174 0.8399999737739563 175 0.8399999737739563;
createNode animCurveTA -n "J_wing03_R_rotateY";
	rename -uid "C2CE5979-4721-4703-0767-47A73A7EEC1A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -24.000000000000004 2 -24.000000000000004
		 3 -24.000000000000004 4 -24.000000000000004 5 -24.000000000000004 6 -24.000000000000004
		 7 -24.000000000000004 8 -24.000000000000004 9 -24.000000000000004 10 -24.000000000000004
		 11 -24.000000000000004 12 -24.000000000000004 13 -24.000000000000004 14 -24.000000000000004
		 15 -24.000000000000004 16 -24.000000000000004 17 -24.000000000000004 18 -24.000000000000004
		 19 -24.000000000000004 20 -24.000000000000004 21 -24.000000000000004 22 -24.000000000000004
		 23 -24.000000000000004 24 -24.000000000000004 25 -24.000000000000004 26 -24.000000000000004
		 27 -24.000000000000004 28 -24.000000000000004 29 -24.000000000000004 30 -24.000000000000004
		 31 -24.000000000000004 32 -24.000000000000004 33 -24.000000000000004 34 -24.000000000000004
		 38 -24.000000000000004 39 -24.000000000000004 40 -24.000000000000004 41 -24.000000000000004
		 42 -24.000000000000004 43 -24.000000000000004 44 -24.000000000000004 45 -24.000000000000004
		 46 -24.000000000000004 47 -24.000000000000004 48 -24.000000000000004 49 -24.000000000000004
		 50 -24.000000000000004 51 -24.000000000000004 52 -24.000000000000004 53 -24.000000000000004
		 54 -24.000000000000004 55 -24.000000000000004 56 -24.000000000000004 57 -24.000000000000004
		 58 -24.000000000000004 59 -24.000000000000004 60 -24.000000000000004 61 -24.000000000000004
		 62 -24.000000000000004 63 -24.000000000000004 64 -24.000000000000004 65 -24.000000000000004
		 66 -24.000000000000004 67 -24.000000000000004 68 -24.000000000000004 69 -24.000000000000004
		 70 -24.000000000000004 71 -24.000000000000004 72 -24.000000000000004 73 -24.000000000000004
		 74 -24.000000000000004 75 -24.000000000000004 76 -24.000000000000004 80 -24.000000000000004
		 81 -24.000000000000004 82 -24.000000000000004 83 -24.000000000000004 84 -24.000000000000004
		 85 -24.000000000000004 86 -24.000000000000004 87 -24.000000000000004 88 -24.000000000000004
		 89 -24.000000000000004 90 -24.000000000000004 91 -24.000000000000004 92 -24.000000000000004
		 93 -24.000000000000004 94 -24.000000000000004 95 -24.000000000000004 96 -24.000000000000004
		 97 -24.000000000000004 98 -24.000000000000004 99 -24.000000000000004 100 -24.000000000000004
		 101 -24.000000000000004 102 -24.000000000000004 103 -24.000000000000004 104 -24.000000000000004
		 105 -24.000000000000004 106 -24.000000000000004 107 -24.000000000000004 108 -24.000000000000004
		 109 -24.000000000000004 110 -24.000000000000004 111 -24.000000000000004 112 -24.000000000000004
		 113 -24.000000000000004 114 -24.000000000000004 115 -24.000000000000004 116 -24.000000000000004
		 117 -24.000000000000004 118 -24.000000000000004 119 -24.000000000000004 120 -24.000000000000004
		 121 -24.000000000000004 122 -24.000000000000004 123 -24.000000000000004 127 -24.000000000000004
		 128 -24.000000000000004 129 -24.000000000000004 130 -24.000000000000004 131 -24.000000000000004
		 132 -24.000000000000004 133 -24.000000000000004 134 -24.000000000000004 135 -24.000000000000004
		 136 -24.000000000000004 137 -24.000000000000004 138 -24.000000000000004 139 -24.000000000000004
		 140 -24.000000000000004 141 -24.000000000000004 142 -24.000000000000004 143 -24.000000000000004
		 144 -24.000000000000004 145 -24.000000000000004 146 -24.000000000000004 147 -24.000000000000004
		 148 -24.000000000000004 149 -24.000000000000004 150 -24.000000000000004 151 -24.000000000000004
		 152 -24.000000000000004 153 -24.000000000000004 154 -24.000000000000004 155 -24.000000000000004
		 156 -24.000000000000004 157 -24.000000000000004 158 -24.000000000000004 159 -24.000000000000004
		 160 -24.000000000000004 161 -24.000000000000004 162 -24.000000000000004 163 -24.000000000000004
		 164 -24.000000000000004 165 -24.000000000000004 166 -24.000000000000004 167 -24.000000000000004
		 168 -24.000000000000004 169 -24.000000000000004 170 -24.000000000000004 171 -24.000000000000004
		 172 -24.000000000000004 173 -24.000000000000004 174 -24.000000000000004 175 -24.000000000000004;
createNode animCurveTA -n "J_wing03_R_rotateZ";
	rename -uid "DF812718-4178-44CE-DB39-8BBC0FC9746A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 30.700000762939453 2 30.700000762939453
		 3 30.700000762939453 4 30.700000762939453 5 30.700000762939453 6 30.700000762939453
		 7 30.700000762939453 8 30.700000762939453 9 30.700000762939453 10 30.700000762939453
		 11 30.700000762939453 12 30.700000762939453 13 30.700000762939453 14 30.700000762939453
		 15 30.700000762939453 16 30.700000762939453 17 30.700000762939453 18 30.700000762939453
		 19 30.700000762939453 20 30.700000762939453 21 30.700000762939453 22 30.700000762939453
		 23 30.700000762939453 24 30.700000762939453 25 30.700000762939453 26 30.700000762939453
		 27 30.700000762939453 28 30.700000762939453 29 30.700000762939453 30 30.700000762939453
		 31 30.700000762939453 32 30.700000762939453 33 30.700000762939453 34 30.700000762939453
		 38 30.700000762939453 39 30.700000762939453 40 30.700000762939453 41 30.700000762939453
		 42 30.700000762939453 43 30.700000762939453 44 30.700000762939453 45 30.700000762939453
		 46 30.700000762939453 47 30.700000762939453 48 30.700000762939453 49 30.700000762939453
		 50 30.700000762939453 51 30.700000762939453 52 30.700000762939453 53 30.700000762939453
		 54 30.700000762939453 55 30.700000762939453 56 30.700000762939453 57 30.700000762939453
		 58 30.700000762939453 59 30.700000762939453 60 30.700000762939453 61 30.700000762939453
		 62 30.700000762939453 63 30.700000762939453 64 30.700000762939453 65 30.700000762939453
		 66 30.700000762939453 67 30.700000762939453 68 30.700000762939453 69 30.700000762939453
		 70 30.700000762939453 71 30.700000762939453 72 30.700000762939453 73 30.700000762939453
		 74 30.700000762939453 75 30.700000762939453 76 30.700000762939453 80 30.700000762939453
		 81 30.700000762939453 82 30.700000762939453 83 30.700000762939453 84 30.700000762939453
		 85 30.700000762939453 86 30.700000762939453 87 30.700000762939453 88 30.700000762939453
		 89 30.700000762939453 90 30.700000762939453 91 30.700000762939453 92 30.700000762939453
		 93 30.700000762939453 94 30.700000762939453 95 30.700000762939453 96 30.700000762939453
		 97 30.700000762939453 98 30.700000762939453 99 30.700000762939453 100 30.700000762939453
		 101 30.700000762939453 102 30.700000762939453 103 30.700000762939453 104 30.700000762939453
		 105 30.700000762939453 106 30.700000762939453 107 30.700000762939453 108 30.700000762939453
		 109 30.700000762939453 110 30.700000762939453 111 30.700000762939453 112 30.700000762939453
		 113 30.700000762939453 114 30.700000762939453 115 30.700000762939453 116 30.700000762939453
		 117 30.700000762939453 118 30.700000762939453 119 30.700000762939453 120 30.700000762939453
		 121 30.700000762939453 122 30.700000762939453 123 30.700000762939453 127 30.700000762939453
		 128 30.700000762939453 129 30.700000762939453 130 30.700000762939453 131 30.700000762939453
		 132 30.700000762939453 133 30.700000762939453 134 30.700000762939453 135 30.700000762939453
		 136 30.700000762939453 137 30.700000762939453 138 30.700000762939453 139 30.700000762939453
		 140 30.700000762939453 141 30.700000762939453 142 30.700000762939453 143 30.700000762939453
		 144 30.700000762939453 145 30.700000762939453 146 30.700000762939453 147 30.700000762939453
		 148 30.700000762939453 149 30.700000762939453 150 30.700000762939453 151 30.700000762939453
		 152 30.700000762939453 153 30.700000762939453 154 30.700000762939453 155 30.700000762939453
		 156 30.700000762939453 157 30.700000762939453 158 30.700000762939453 159 30.700000762939453
		 160 30.700000762939453 161 30.700000762939453 162 30.700000762939453 163 30.700000762939453
		 164 30.700000762939453 165 30.700000762939453 166 30.700000762939453 167 30.700000762939453
		 168 30.700000762939453 169 30.700000762939453 170 30.700000762939453 171 30.700000762939453
		 172 30.700000762939453 173 30.700000762939453 174 30.700000762939453 175 30.700000762939453;
createNode animCurveTA -n "J_wrist_L_rotateX";
	rename -uid "E72940CA-4AD1-E2F3-8F08-3792B5158528";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -540 2 -538.94713235079189 3 -541.01479185984078
		 4 -546.38629590427649 5 -552.67962717383273 6 -558.92187060492381 7 -562.3739098369573
		 8 -560.8538696289063 9 -570.31352761230937 10 -592.78572388390819 11 -598.94069672279613
		 12 -597.65848480567172 13 -607.1688981977187 14 -621.6306978217923 15 -628.209228515625
		 16 -625.43362970718078 17 -623.28386144459 18 -621.32069995117183 19 -617.66538576289577
		 20 -613.37824881048914 21 -610.83604034369353 22 -611.9109978333297 23 -614.78265199207124
		 24 -615.60137939453125 25 -615.60137939453125 26 -615.60137939453125 27 -615.60137939453125
		 28 -615.60137939453125 29 -615.60137939453125 30 -615.60137939453125 31 -615.60137939453125
		 32 -615.60137939453125 33 -615.60137939453125 34 -615.60137939453125 38 -540 39 -534.4422609392542
		 40 -527.60491310026225 41 -519.26912963867142 42 -508.50532700093612 43 -492.30980087369824
		 44 -468.45912780906929 45 -441.68638093245141 46 -419.8027738715835 47 -401.51429565429646
		 48 -383.77817599059068 49 -365.69145631782294 50 -345.94908767809108 51 -317.32425991027304
		 52 -297.45793507914578 53 -286.44315979003937 54 -278.59995298559483 55 -272.39209531122344
		 56 -269.99737548828125 57 -266.54666881883099 58 -326.82322932937484 59 -374.23434777512762
		 60 -384.51350222465936 61 -533.02847237287233 62 -525.62342013435591 63 -471.59415515004463
		 64 -265.97196102083342 65 -254.14412536543236 66 -255.60139465332034 67 -255.60139465332034
		 68 -255.60139465332034 69 -255.60139465332034 70 -255.60139465332034 71 -255.60139465332034
		 72 -255.60139465332034 73 -255.60139465332034 74 -255.60139465332034 75 -255.60139465332034
		 76 -255.60139465332034 80 -180 81 -182.01392800505604 82 -174.2489579486847 83 -171.45045475499165
		 84 -173.27424180722406 85 -175.54634130671238 86 -178.65247125450443 87 -184.42043547961168
		 88 -192.89048318051942 89 -207.40957157298456 90 -225.8255333749488 91 -233.85764617919924
		 92 -231.73921535000835 93 -232.68410605253484 94 -238.90484671340369 95 -248.32047549339256
		 96 -254.17962276478204 97 -251.96743038722445 98 -245.08892049232801 99 -243.91462510945848
		 100 -256.08334319932089 101 -265.2625990858532 102 -263.08642578125 103 -256.80577032377278
		 104 -252.62375829537064 105 -252.04931389399943 106 -255.68622440310895 107 -260.04781498057827
		 108 -255.11770848093224 109 -288.48756802295617 110 -381.8525834704551 111 -376.90750122070312
		 112 -376.90750122070312 113 -376.90750122070312 114 -376.90750122070312 115 -376.90750122070312
		 116 -376.90750122070312 117 -376.90750122070312 118 -376.90750122070312 119 -376.90750122070312
		 120 -376.90750122070312 121 -376.90750122070312 122 -376.90750122070312 123 -376.90750122070312
		 127 -180 128 -172.43201443932941 129 -166.83295527379062 130 -163.34127748479654
		 131 -161.30489758926839 132 -158.93714751272114 133 -153.48974901896733 134 -143.07008631616736
		 135 -128.66129307401366 136 -112.99821224893797 137 -100.61490963760689 138 -55.774812471702234
		 139 70.304167968887313 140 40.453940689088355 141 -16.227524725538409 142 -31.006081492033221
		 143 -17.060398530348078 144 42.105778117176477 145 90.345584996414971 146 196.98558592769243
		 147 236.11119966082694 148 246.13195308883806 149 256.26226032204522 150 260.88090788132797
		 151 263.52392185596517 152 268.69047917650181 153 270.00262451171875 154 205.67741821093622
		 155 163.58391649893761 156 183.25988474145876 157 21.605510083092536 158 19.255262901371651
		 159 29.168132607527351 160 32.79535639441734 161 181.54223574531287 162 165.62922241761095
		 163 163.09249877929688 164 163.09249877929688 165 163.09249877929688 166 163.09249877929688
		 167 163.09249877929688 168 163.09249877929688 169 163.09249877929688 170 163.09249877929688
		 171 163.09249877929688 172 163.09249877929688 173 163.09249877929688 174 163.09249877929688
		 175 163.09249877929688;
createNode animCurveTA -n "J_wrist_L_rotateY";
	rename -uid "A88690F4-4A07-3363-A995-A19DC78B598F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -180 2 -179.8604417438118 3 -177.71804446710865
		 4 -173.87553628742441 5 -168.54431196537774 6 -161.67341541903352 7 -154.69572117440865
		 8 -149.12577441406265 9 -150.76553189543625 10 -168.6102688772437 11 -189.98985341292672
		 12 -197.46999678884231 13 -195.21562879017429 14 -190.97864648328513 15 -186.25581359863281
		 16 -177.43669626788713 17 -169.15570871937027 18 -164.63929406738282 19 -161.99291312801589
		 20 -159.50968066316074 21 -158.15032599450456 22 -157.89373839579474 23 -157.51310151937057
		 24 -157.32424926757812 25 -157.32424926757812 26 -157.32424926757812 27 -157.32424926757812
		 28 -157.32424926757812 29 -157.32424926757812 30 -157.32424926757812 31 -157.32424926757812
		 32 -157.32424926757812 33 -157.32424926757812 34 -157.32424926757812 38 -180 39 -184.41215715929926
		 40 -185.32425768054262 41 -185.39571197509767 42 -185.79519954935708 43 -190.12351352672829
		 44 -197.82326286121324 45 -199.1610219361182 46 -192.63942040347382 47 -182.14692321777306
		 48 -160.68515506144854 49 -135.61936371690291 50 -122.97969082677967 51 -138.49509521061887
		 52 -171.30843956979911 53 -197.65384155273392 54 -203.73078675100092 55 -187.69609403859536
		 56 -164.86326599121094 57 -138.74401314709536 58 -92.084997575494057 59 -38.162604497548735
		 60 -33.638777498111736 61 -163.8924670270022 62 -156.88695414666373 63 -108.67654383234184
		 64 -133.2468481960629 65 -155.61051311570768 66 -157.32424926757812 67 -157.32424926757812
		 68 -157.32424926757812 69 -157.32424926757812 70 -157.32424926757812 71 -157.32424926757812
		 72 -157.32424926757812 73 -157.32424926757812 74 -157.32424926757812 75 -157.32424926757812
		 76 -157.32424926757812 80 -180 81 -195.01738173613907 82 -194.89806096417567 83 -187.63294751705746
		 84 -181.92097492830439 85 -180.53840526275894 86 -181.9772816093276 87 -184.28038787841794
		 88 -185.1365070124711 89 -181.29746436562843 90 -175.67472282412257 91 -174.60345230102541
		 92 -181.62618751898268 93 -192.86820836693883 94 -202.46882720687782 95 -205.58125754264915
		 96 -192.95780825452681 97 -164.58245856875467 98 -142.63537397204303 99 -139.97028605101721
		 100 -165.02693131479131 101 -209.40797388530939 102 -227.67518615722656 103 -226.27528655881295
		 104 -225.26058483851685 105 -223.56194920170057 106 -214.95310669149652 107 -193.47085845826587
		 108 -160.50618353224124 109 -108.58264912474174 110 -53.364345739896571 111 -53.978507995605469
		 112 -53.978507995605469 113 -53.978507995605469 114 -53.978507995605469 115 -53.978507995605469
		 116 -53.978507995605469 117 -53.978507995605469 118 -53.978507995605469 119 -53.978507995605469
		 120 -53.978507995605469 121 -53.978507995605469 122 -53.978507995605469 123 -53.978507995605469
		 127 -180 128 -181.85005294605187 129 -185.23592775391535 130 -188.85268956278449
		 131 -191.93962408798234 132 -194.18862143250556 133 -195.68744854080438 134 -197.12889338860541
		 135 -198.18713322717321 136 -197.46618292999264 137 -193.70551309030884 138 -229.21021730164657
		 139 -366.46162776946954 140 -372.41268652343757 141 -348.87765699263338 142 -328.09058324543923
		 143 -317.77990035247728 144 -368.15620164118587 145 -419.71090614884446 146 -437.77785563593397
		 147 -404.49817401878113 148 -375.7513741222308 149 -350.00563415500113 150 -334.91626454945043
		 151 -335.0327995784001 152 -350.8807550439638 153 -375.13671875 154 -431.89000773727088
		 155 -496.82265916323541 156 -530.04964967901526 157 -381.10361657651947 158 -370.41251315590472
		 159 -369.91309709938207 160 -374.58828195571948 161 -493.05882357675182 162 -486.51970574992697
		 163 -486.021484375 164 -486.021484375 165 -486.021484375 166 -486.021484375 167 -486.021484375
		 168 -486.021484375 169 -486.021484375 170 -486.021484375 171 -486.021484375 172 -486.021484375
		 173 -486.021484375 174 -486.021484375 175 -486.021484375;
createNode animCurveTA -n "J_wrist_L_rotateZ";
	rename -uid "884C4DF5-4D8D-6425-9E89-3191EEAC12BE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 900 2 901.84037384739042 3 903.03558476646594
		 4 902.52173005588043 5 901.2414020357196 6 898.43628297805776 7 893.61335765143144
		 8 888.46833203125027 9 891.31573376908568 10 903.77213507041176 11 911.20574474334717
		 12 912.63703252893572 13 913.09205712672633 14 913.74132152697507 15 913.92767333984375
		 16 914.22755626265848 17 914.55995927647177 18 913.23609997558594 19 908.73554155855754
		 20 900.85614317716215 21 889.43688365767628 22 877.28372293179075 23 868.37126351700351
		 24 866.49194335937511 25 866.49194335937511 26 866.49194335937511 27 866.49194335937511
		 28 866.49194335937511 29 866.49194335937511 30 866.49194335937511 31 866.49194335937511
		 32 866.49194335937511 33 866.49194335937511 34 866.49194335937511 38 900 39 892.79616516507747
		 40 887.2459352594492 41 883.31994506835917 42 881.69884481811528 43 887.42113082935032
		 44 904.9336580486696 45 928.23034068080324 46 945.0260111754543 47 950.51072753906249
		 48 950.09670953711668 49 948.36937655592931 50 942.08047847638761 51 923.25170576383698
		 52 910.74339816865427 53 903.13265136718769 54 901.08533400139845 55 909.42926330940031
		 56 915.8992919921875 57 909.35891718022413 58 956.35847944817533 59 998.80601337354938
		 60 973.34828864237397 61 824.08073750398614 62 826.13306099467388 63 765.60873849394
		 64 530.21460164050018 65 507.40125316425252 66 506.49191284179688 67 506.49191284179688
		 68 506.49191284179688 69 506.49191284179688 70 506.49191284179688 71 506.49191284179688
		 72 506.49191284179688 73 506.49191284179688 74 506.49191284179688 75 506.49191284179688
		 76 506.49191284179688 80 900 81 902.50764518826031 82 901.34366060147966 83 903.29150506545102
		 84 909.48084656509104 85 915.11895432063534 86 918.06484163491905 87 919.5916877030354
		 88 923.7308760982952 89 930.7054473597467 90 935.34324874257709 91 937.93908081054678
		 92 934.58113419972631 93 924.04654946790436 94 908.34587379408811 95 892.56566823227502
		 96 887.25003901578941 97 886.51479355040055 98 882.1719768610327 99 881.20230098677655
		 100 888.57325161680865 101 892.22115401131759 102 889.0220947265625 103 893.52240190871885
		 104 895.00417690074687 105 894.72707715598904 106 896.17099966376168 107 896.64588958735044
		 108 889.29569674763059 109 924.09932507531948 110 1019.3756994374595 111 1014.9093017578126
		 112 1014.9093017578126 113 1014.9093017578126 114 1014.9093017578126 115 1014.9093017578126
		 116 1014.9093017578126 117 1014.9093017578126 118 1014.9093017578126 119 1014.9093017578126
		 120 1014.9093017578126 121 1014.9093017578126 122 1014.9093017578126 123 1014.9093017578126
		 127 540 128 541.64183180703935 129 545.47929855180553 130 550.71144098813829 131 556.06577656939226
		 132 560.20419655339265 133 563.2713081410468 134 569.09380367107769 135 579.3385984143631
		 136 592.69464782496902 137 607.35317908851459 138 579.88859377796928 139 462.37125118800446
		 140 492.36575463867064 141 524.42634502708017 142 529.83256198535321 143 537.57103793988858
		 144 566.06823890976659 145 531.86876402656708 146 423.86071884443146 147 382.65568740945912
		 148 373.38768034152611 149 360.45245533055692 150 348.44106558741413 151 347.5188832589356
		 152 362.52020697693587 153 375.89926147460938 154 430.39325032562613 155 457.54580319042503
		 156 456.58234766352916 157 289.7170172834019 158 278.30992672911145 159 277.4961778274199
		 160 274.07981374779496 161 100.93985034713965 162 112.84109936353452 163 114.90927886962891
		 164 114.90927886962891 165 114.90927886962891 166 114.90927886962891 167 114.90927886962891
		 168 114.90927886962891 169 114.90927886962891 170 114.90927886962891 171 114.90927886962891
		 172 114.90927886962891 173 114.90927886962891 174 114.90927886962891 175 114.90927886962891;
createNode animCurveTA -n "J_wrist_R_rotateX";
	rename -uid "897D7CED-459D-B896-1DE1-919CAFE317B2";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1260 2 -1260.085828938802 3 -1259.5837334725516
		 4 -1262.7442136329082 5 -1270.1241236033538 6 -1275.0631618172781 7 -1282.0677371271875
		 8 -1294.5323437499997 9 -1306.2423346764699 10 -1312.4253961153615 11 -1316.2873583423848
		 12 -1322.7961543479453 13 -1344.7801117139513 14 -1478.5744868905206 15 -1456.907470703125
		 16 -1458.6568478121076 17 -1458.8811535794005 18 -1458.7429243164063 19 -1458.6483415969537
		 20 -1458.3959466055007 21 -1457.9705281769627 22 -1457.4481901817062 23 -1457.0088828988626
		 24 -1456.907470703125 25 -1456.907470703125 26 -1456.907470703125 27 -1456.907470703125
		 28 -1456.907470703125 29 -1456.907470703125 30 -1456.907470703125 31 -1456.907470703125
		 32 -1456.907470703125 33 -1456.907470703125 34 -1456.907470703125 38 -1620 39 -1611.123531859625
		 40 -1607.1487062222227 41 -1603.6666577148435 42 -1596.143859720866 43 -1581.0615397056531
		 44 -1561.5162029597477 45 -1545.21993579932 46 -1752.4757074364445 47 -1882.2717041015619
		 48 -1867.2572365850328 49 -1843.7492168442072 50 -1811.9533931841158 51 -1773.7906657786486
		 52 -1735.4279684145131 53 -1715.4855737304692 54 -1709.1147220164189 55 -1709.8089502538567
		 56 -1708.209228515625 57 -1702.5867754112817 58 -1696.4556993269109 59 -1692.0507338154073
		 60 -1686.7447810005663 61 -1678.8380901128025 62 -1843.5097450721535 63 -1836.5842726631945
		 64 -1824.7429461171673 65 -1818.116764315391 66 -1816.907470703125 67 -1816.907470703125
		 68 -1816.907470703125 69 -1816.907470703125 70 -1816.907470703125 71 -1816.907470703125
		 72 -1816.907470703125 73 -1816.907470703125 74 -1816.907470703125 75 -1816.907470703125
		 76 -1816.907470703125 80 -1260 81 -1257.1329120790649 82 -1255.8839791554042 83 -1254.2633508015326
		 84 -1251.5255974731444 85 -1253.9044111118444 86 -1260.5150215483684 87 -1088.7537266633949
		 88 -1048.7929788063771 89 -938.60563770333067 90 -954.34464641039074 91 -961.40892333984368
		 92 -962.84783181272246 93 -961.09732837586171 94 -1077.6329017589128 95 -1112.3238285550485
		 96 -1116.3858384346479 97 -1105.8562035696848 98 -958.44982978114945 99 -994.23769366455167
		 100 -1120.7144482177951 101 -1101.9474676150367 102 -1096.907470703125 103 -1131.114443563036
		 104 -1247.2751036648908 105 -1077.8608203989145 106 -1192.210792669028 107 -1242.3151168289703
		 108 -1230.4196576930456 109 -1071.6415422276091 110 -1092.3231392477644 111 -1096.907470703125
		 112 -1096.907470703125 113 -1096.907470703125 114 -1096.907470703125 115 -1096.907470703125
		 116 -1096.907470703125 117 -1096.907470703125 118 -1096.907470703125 119 -1096.907470703125
		 120 -1096.907470703125 121 -1096.907470703125 122 -1096.907470703125 123 -1096.907470703125
		 127 -1980.0000000000002 128 -1973.4321867351916 129 -1969.8779204856201 130 -1967.8937640121358
		 131 -1965.6242230864025 132 -1961.0498939256729 133 -1952.086884463044 134 -1937.9711273882604
		 135 -1921.2657659972824 136 -1904.9810523943215 137 -1890.109692803208 138 -1875.9312966410314
		 139 -1861.1682495117195 140 -1846.968264648438 141 -1835.0219441288541 142 -1825.5163124085509
		 143 -1808.0340773053858 144 -1780.952988461034 145 -1754.9333415906224 146 -1737.1866994154013
		 147 -1730.7394536589538 148 -1733.5751904592707 149 -1735.4906472398409 150 -1723.1060146023515
		 151 -1698.3562109767379 152 -1683.7901940074066 153 -1695.6014404296875 154 -1682.9873847834785
		 155 -1807.8359704751799 156 -1818.460115276207 157 -1818.5801368204752 158 -1818.4407189488832
		 159 -1818.1175195862647 160 -1817.6754429642035 161 -1817.2434741569052 162 -1816.9564497585168
		 163 -1816.907470703125 164 -1816.907470703125 165 -1816.907470703125 166 -1816.907470703125
		 167 -1816.907470703125 168 -1816.907470703125 169 -1816.907470703125 170 -1816.907470703125
		 171 -1816.907470703125 172 -1816.907470703125 173 -1816.907470703125 174 -1816.907470703125
		 175 -1816.907470703125;
createNode animCurveTA -n "J_wrist_R_rotateY";
	rename -uid "60D75851-49CD-83E1-9DF7-D7B58D86C783";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -180 2 -181.01834404936292 3 -184.17887303204435
		 4 -184.81433344232465 5 -182.27490243290873 6 -181.40615314143045 7 -182.7367367986044
		 8 -185.20620654296866 9 -185.75423088207376 10 -183.05802170403149 11 -180.39559352154635
		 12 -183.27951581332184 13 -215.85805757604112 14 -306.75960008302025 15 -306.02148437500006
		 16 -309.70471427800703 17 -311.03762132574587 18 -311.14881243896485 19 -310.65570428311094
		 20 -309.60043429586187 21 -308.27323871520423 22 -307.04352576061177 23 -306.1968801978494
		 24 -306.02148437500006 25 -306.02148437500006 26 -306.02148437500006 27 -306.02148437500006
		 28 -306.02148437500006 29 -306.02148437500006 30 -306.02148437500006 31 -306.02148437500006
		 32 -306.02148437500006 33 -306.02148437500006 34 -306.02148437500006 38 -180 39 -174.30066803541638
		 40 -169.3912727140829 41 -165.28291778564443 42 -162.5392250035604 43 -162.51055248153452
		 44 -168.27205247694815 45 -178.45839648852692 46 -319.4381641592563 47 -195.17461914062531
		 48 -211.48000127878055 49 -228.84921012574873 50 -240.1900777168276 51 -245.82501254578028
		 52 -243.78784992404829 53 -238.90696685791025 54 -231.53453845204439 55 -205.00773929666266
		 56 -173.74418640136719 57 -186.50087959564556 58 -210.32546475546695 59 -226.57240335795368
		 60 -232.68764299288884 61 -236.25682326741131 62 -298.55382836294427 63 -299.72433435918845
		 64 -301.86569119258809 65 -305.15748534961619 66 -306.02148437500006 67 -306.02148437500006
		 68 -306.02148437500006 69 -306.02148437500006 70 -306.02148437500006 71 -306.02148437500006
		 72 -306.02148437500006 73 -306.02148437500006 74 -306.02148437500006 75 -306.02148437500006
		 76 -306.02148437500006 80 180 81 183.14054724672553 82 187.50263570867267 83 188.35353514911355
		 84 182.76825337286687 85 173.96708736044693 86 171.61376758812233 87 1.5957669896435822
		 88 -52.668656941504096 89 -177.32495738155976 90 -183.05941873896859 91 -185.51506729125984
		 92 -193.57593021863178 93 -210.03376906853609 94 -284.66484597480826 95 -308.39384201828301
		 96 -306.60372333630409 97 -295.88758242243813 98 -237.16482998358796 99 -249.69368410232471
		 100 -300.30862007231934 101 -303.19606720515662 102 -306.02148437500006 103 -273.42270331806793
		 104 -187.77386856794027 105 -350.54521366275088 106 -243.59052199772043 107 -189.17613882356113
		 108 -188.82321917778455 109 -321.19257885731798 110 -307.42694018097967 111 -306.02148437500006
		 112 -306.02148437500006 113 -306.02148437500006 114 -306.02148437500006 115 -306.02148437500006
		 116 -306.02148437500006 117 -306.02148437500006 118 -306.02148437500006 119 -306.02148437500006
		 120 -306.02148437500006 121 -306.02148437500006 122 -306.02148437500006 123 -306.02148437500006
		 127 -180 128 -171.61635380709848 129 -165.48789060309821 130 -161.2834492287669 131 -158.6361847995577
		 132 -157.25208434655062 133 -156.86802047252655 134 -157.69438259866931 135 -160.77842148346818
		 136 -165.89205363954832 137 -171.58472152057962 138 -178.01534593595801 139 -189.09765097754277
		 140 -203.3286771240229 141 -215.33507657693355 142 -220.13131001856547 143 -217.9768287010194
		 144 -209.1448697314232 145 -194.55340352717582 146 -183.32576846488624 147 -182.62973117262672
		 148 -193.83930204103407 149 -213.16869408603571 150 -233.6868809422462 151 -240.65279568257051
		 152 -223.34364863851133 153 -202.67575073242188 154 -215.84985533284836 155 -298.45668208248247
		 156 -309.89403075846195 157 -309.75951622263591 158 -309.18026404126488 159 -308.35208360678484
		 160 -307.42629101915423 161 -306.61457605945827 162 -306.10604350239237 163 -306.02148437500006
		 164 -306.02148437500006 165 -306.02148437500006 166 -306.02148437500006 167 -306.02148437500006
		 168 -306.02148437500006 169 -306.02148437500006 170 -306.02148437500006 171 -306.02148437500006
		 172 -306.02148437500006 173 -306.02148437500006 174 -306.02148437500006 175 -306.02148437500006;
createNode animCurveTA -n "J_wrist_R_rotateZ";
	rename -uid "5DC4ADF7-4B06-2FD8-B794-31AC810BC934";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 180 2 180.60848991591266 3 183.54899325343533
		 4 188.21534221610904 5 189.20132265393255 6 184.58929424149642 7 181.6742751339504
		 8 182.21521960449221 9 181.41274042231376 10 179.67317560608532 11 179.10648031786184
		 12 180.79456037073732 13 169.6589413366348 14 42.407800910560269 15 65.090721130371094
		 16 61.473895792966005 17 58.727129087019918 18 57.685622283935551 19 58.272502378308054
		 20 59.605257477401871 21 61.446740928135732 22 63.348157713348321 23 64.778570045419301
		 24 65.090721130371094 25 65.090721130371094 26 65.090721130371094 27 65.090721130371094
		 28 65.090721130371094 29 65.090721130371094 30 65.090721130371094 31 65.090721130371094
		 32 65.090721130371094 33 65.090721130371094 34 65.090721130371094 38 180 39 178.59397185166029
		 40 173.5272002616675 41 165.225680236816 42 154.59761396789568 43 140.53951522783052
		 44 120.19874914894527 45 98.649143521056146 46 302.62542068108399 47 439.99711914062493
		 48 436.6849815711974 49 439.06537168783092 50 454.99904033733628 51 484.68721105470303
		 52 518.29104355190657 53 535.69251831054669 54 539.08774721584189 55 532.37976102681114
		 56 526.07232666015625 57 523.90680813889287 58 521.68399346487865 59 521.37228287677374
		 60 526.2281451831218 61 537.5587385397157 62 378.64906983333788 63 393.09353225626251
		 64 412.17127276050849 65 423.07596761469927 66 425.09072875976562 67 425.09072875976562
		 68 425.09072875976562 69 425.09072875976562 70 425.09072875976562 71 425.09072875976562
		 72 425.09072875976562 73 425.09072875976562 74 425.09072875976562 75 425.09072875976562
		 76 425.09072875976562 80 180 81 173.8344424626487 82 175.65641416549681 83 180.01545368071328
		 84 184.25630765668402 85 191.2411609505115 86 200.61195453744349 87 23.78603890321698
		 88 69.476697614838343 89 187.82412670933505 90 169.41436599339571 91 158.82578353881837
		 92 160.93780834372515 93 169.62305920391972 94 59.762325238148335 95 27.508109890953012
		 96 24.648758195423543 97 36.416526230885786 98 184.01416495319299 99 148.67492978461183
		 100 25.906505653865441 101 52.523089830307903 102 65.090721130371094 103 145.33699302988958
		 104 259.60879282249402 105 80.606810381461159 106 199.32838095958317 107 259.57369582372132
		 108 260.9961725159859 109 82.950815580640452 110 69.007269185916243 111 65.090721130371094
		 112 65.090721130371094 113 65.090721130371094 114 65.090721130371094 115 65.090721130371094
		 116 65.090721130371094 117 65.090721130371094 118 65.090721130371094 119 65.090721130371094
		 120 65.090721130371094 121 65.090721130371094 122 65.090721130371094 123 65.090721130371094
		 127 540 128 540.61981823917324 129 541.7627728549412 130 542.69644072928395 131 543.07497163588334
		 132 542.85564941728035 133 541.05311718038956 134 534.45956213461966 135 524.44085572122037
		 136 514.92651229204421 137 507.19105742746473 138 500.34729558426972 139 495.17258848462802
		 140 490.96855737304702 141 485.75000086078518 142 479.4977358393765 143 475.2826344691685
		 144 473.24195707557311 145 472.71910606155916 146 473.21014935785411 147 475.17133632299209
		 148 480.93398389528221 149 491.35675181490052 150 509.91467100446869 151 535.33680474121604
		 152 556.57140807477458 153 573.508056640625 154 575.60501239174573 155 433.70535151490441
		 156 419.69474724001464 157 420.84440048472084 158 421.95044044992875 159 422.99650979853004
		 160 423.9175682843786 161 424.62313493611856 162 425.02774851948226 163 425.09072875976562
		 164 425.09072875976562 165 425.09072875976562 166 425.09072875976562 167 425.09072875976562
		 168 425.09072875976562 169 425.09072875976562 170 425.09072875976562 171 425.09072875976562
		 172 425.09072875976562 173 425.09072875976562 174 425.09072875976562 175 425.09072875976562;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "72C3C47C-43F0-1360-F443-72BE8767BB0D";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "B69813CF-4EE8-B155-2767-FB80BB9BE239";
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
connectAttr "J_chest.s" "J_wing01_L.is";
connectAttr "J_wing01_L_rotateX.o" "J_wing01_L.rx";
connectAttr "J_wing01_L_rotateY.o" "J_wing01_L.ry";
connectAttr "J_wing01_L_rotateZ.o" "J_wing01_L.rz";
connectAttr "J_chest.s" "J_wing02_L.is";
connectAttr "J_wing02_L_rotateX.o" "J_wing02_L.rx";
connectAttr "J_wing02_L_rotateY.o" "J_wing02_L.ry";
connectAttr "J_wing02_L_rotateZ.o" "J_wing02_L.rz";
connectAttr "J_chest.s" "J_wing03_L.is";
connectAttr "J_wing03_L_rotateX.o" "J_wing03_L.rx";
connectAttr "J_wing03_L_rotateY.o" "J_wing03_L.ry";
connectAttr "J_wing03_L_rotateZ.o" "J_wing03_L.rz";
connectAttr "J_chest.s" "J_wing01_R.is";
connectAttr "J_wing01_R_rotateX.o" "J_wing01_R.rx";
connectAttr "J_wing01_R_rotateY.o" "J_wing01_R.ry";
connectAttr "J_wing01_R_rotateZ.o" "J_wing01_R.rz";
connectAttr "J_chest.s" "J_wing02_R.is";
connectAttr "J_wing02_R_rotateX.o" "J_wing02_R.rx";
connectAttr "J_wing02_R_rotateY.o" "J_wing02_R.ry";
connectAttr "J_wing02_R_rotateZ.o" "J_wing02_R.rz";
connectAttr "J_chest.s" "J_wing03_R.is";
connectAttr "J_wing03_R_rotateX.o" "J_wing03_R.rx";
connectAttr "J_wing03_R_rotateY.o" "J_wing03_R.ry";
connectAttr "J_wing03_R_rotateZ.o" "J_wing03_R.rz";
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
connectAttr "J_ankle_L.s" "J_heel_fin_L.is";
connectAttr "J_heel_fin_L_rotateX.o" "J_heel_fin_L.rx";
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
connectAttr "J_ankle_R.s" "J_heel_fin_R.is";
connectAttr "J_heel_fin_R_rotateX.o" "J_heel_fin_R.rx";
connectAttr "J_pelvis.s" "J_hipCushion_R.is";
connectAttr "J_hipCushion_R_rotateX.o" "J_hipCushion_R.rx";
connectAttr "J_hipCushion_R_rotateY.o" "J_hipCushion_R.ry";
connectAttr "J_hipCushion_R_rotateZ.o" "J_hipCushion_R.rz";
connectAttr "J_pelvis.s" "J_hook_R.is";
connectAttr "J_hook_R_rotateX.o" "J_hook_R.rx";
connectAttr "J_hook_R_rotateZ.o" "J_hook_R.rz";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of 08_ZhuOu.ma

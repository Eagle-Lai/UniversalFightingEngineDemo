//Maya ASCII 2025 scene
//Name: 07_TingYu.ma
//Last modified: Tue, Dec 29, 2026 05:48:23 PM
//Codeset: 936
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "79E40089-4283-EAEA-8E7F-1D9177672A2D";
createNode transform -s -n "persp";
	rename -uid "3E5E4F08-4F69-2AF8-D2A3-40968AED1ED1";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "382165B0-404F-2A39-93FD-23A25C23A7AF";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "2B1BAE11-4B9D-CAAF-99A5-46A2AB2444BE";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "5916443F-473C-1C06-9FC2-0F9B6CEC1C74";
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
	rename -uid "E40A1106-4497-ED0E-1329-20A486513755";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "DFA85DFF-447F-02D6-99A3-288FEFE123B5";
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
	rename -uid "BF282AA8-4156-3656-7A17-E99C07C2B2ED";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "31D47421-48F8-AB5D-F627-8C9481BFB2AE";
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
	rename -uid "299E33F6-49E1-7C3E-F7A5-AF9CEC07C45A";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_pelvis" -p "J_root";
	rename -uid "461D32F6-4980-8A52-DACE-AEBD9AAC2AFA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_spine" -p "J_pelvis";
	rename -uid "583D4D87-41B6-4E86-F80A-AD92E0F2366E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 13.799443244934082 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_chest" -p "J_spine";
	rename -uid "FF503419-43CE-7E46-497F-B5A5804332E8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 22.195611953735352 0.63272559642791748 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_neck" -p "J_chest";
	rename -uid "B2D597F3-4DED-28CB-64F5-2CBBCED248CB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 14.558713912963867 0.22095179557800293 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_head" -p "J_neck";
	rename -uid "B7A0395D-4990-161E-58B6-548E886581BF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 11.131953239440918 -0.76328802108764648 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_L" -p "J_head";
	rename -uid "AF5B061D-48E9-E6B7-E755-72AED3678B17";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.4000000953674316 7.3000001907348633 11 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_R" -p "J_head";
	rename -uid "E5593926-46B2-E858-29CB-8D8C7161DC2A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.4000000953674316 7.3000001907348633 11 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_jaw" -p "J_head";
	rename -uid "3D9A2C3E-43AD-3951-5AA0-A7BB844EAC84";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 4 7 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_pin" -p "J_head";
	rename -uid "FF82557A-45D5-6C6D-D615-128CDD6DA470";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.6817054748535156 11.961526870727539 -10.977286338806152 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_L" -p "J_chest";
	rename -uid "AC2AE1FA-4F36-1DC7-155B-F7A655F904C1";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 5.495673656463623 13.293745040893555 -0.052224967628717422 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_L" -p "J_clavicle_L";
	rename -uid "34055B6B-490E-2E08-502F-6F9A1B94FF45";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 11.678306579589844 -2.6880593299865723 -0.58050060272216797 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_L" -p "J_shoulder_L";
	rename -uid "0DB41633-499A-8B11-A70B-66B99A17DA7F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 13.056241989135742 -26.212917327880859 -0.43186032772064209 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_L" -p "J_elbow_L";
	rename -uid "69B5AD3D-439B-E7E1-243E-50A417ADB318";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 10.143695831298828 -23.440977096557617 5.0517611503601074 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_L" -p "J_wrist_L";
	rename -uid "129A8FFF-422E-8220-9286-A6A569BC1D3A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.5974876880645752 -6.0025115013122559 1.29360032081604 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_L" -p "J_palm_L";
	rename -uid "A8EB50B5-4E02-10D8-E6C2-C3906ED5662B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.1546319456101628e-14 -4.2632564145606011e-14 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_umbrella" -p "J_grip_L";
	rename -uid "9131CC74-488E-EA09-D70F-D2AE83DC957F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.75957059860229492 -0.97755658626556396 2.6433587074279785 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_rib0" -p "J_umbrella";
	rename -uid "B55DF7D3-42DA-AEB9-FF69-0B9D2C56FE0A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.8460055589675903 53.344318389892578 -11.003713607788086 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_rib1" -p "J_umbrella";
	rename -uid "CE8EA0AB-45D3-141A-94E3-6797CED85AD9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.8460055589675903 53.344318389892578 -11.003713607788086 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_rib2" -p "J_umbrella";
	rename -uid "6B0B83CA-4A1D-0881-7799-CAB057628B5C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.8460055589675903 53.344318389892578 -11.003713607788086 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_rib3" -p "J_umbrella";
	rename -uid "B330AA7A-4D3A-E487-9954-75BBE8DDD8A5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.8460055589675903 53.344318389892578 -11.003713607788086 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_rib4" -p "J_umbrella";
	rename -uid "94867597-4F95-73DC-8C7E-17B3823ED510";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.8460055589675903 53.344318389892578 -11.003713607788086 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_rib5" -p "J_umbrella";
	rename -uid "4B84E8FA-4C10-5E20-1DBD-E8B7452EFC57";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.8460055589675903 53.344318389892578 -11.003713607788086 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_rib6" -p "J_umbrella";
	rename -uid "32D1E4A2-444C-1D05-266D-059A95EE2155";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.8460055589675903 53.344318389892578 -11.003713607788086 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_L" -p "J_palm_L";
	rename -uid "A0B2A060-4F43-BF31-E443-66AA7ECC0C91";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.3431437015533447 1.1210458278656006 1.2114450931549072 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_L" -p "J_index1_L";
	rename -uid "DBB82A48-46C5-DFDB-28BE-AF9BDFF4ED59";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.43360471725463867 -1.9862842559814453 1.2762142419815063 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_L" -p "J_index2_L";
	rename -uid "47EE38DE-4CA5-E901-8E30-BD8F91F94887";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.435422420501709 0.0068902969360351562 2.3058457374572754 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_L" -p "J_palm_L";
	rename -uid "D342D5A0-44BB-E3A4-210F-A7B479326DF5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.95753175020217896 5.7931727496907115e-05 0.505077064037323 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_L" -p "J_middle1_L";
	rename -uid "6041981F-4FEF-79FF-8D33-0E9CA2A32814";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.43266487121582031 -1.9843807220458984 1.2667560577392578 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_L" -p "J_middle2_L";
	rename -uid "19E15F08-449D-59B1-F947-DF8FDE2ECD2F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.3177142143249512 0.054906845092773438 2.3650686740875244 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_L" -p "J_palm_L";
	rename -uid "606446E8-4575-9930-19DA-AAA3DD77E853";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.63995903730392456 -0.63055920600891113 -0.30685481429100037 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_L" -p "J_ringFinger1_L";
	rename -uid "1389AE4A-47EC-2DEE-AE8C-4A9438573EE9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.42947578430175781 -1.986140251159668 1.2652219533920288 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_L" -p "J_ringFinger2_L";
	rename -uid "E69A4AA4-4A17-10BD-D7E3-3B910AF7D3FE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.2066545486450195 0.11539173126220703 2.4215853214263916 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_L" -p "J_palm_L";
	rename -uid "0CF32216-45DE-5E58-E759-0ABC49A96BC0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.3833162784576416 -0.92359185218811035 -1.1914751529693604 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_L" -p "J_little1_L";
	rename -uid "35A13BFA-422B-4F62-9807-7B9B7E5E5622";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.42429542541503906 -1.9914093017578125 1.2717440128326416 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_L" -p "J_little2_L";
	rename -uid "BD9E9C73-442D-1BED-B0F4-A3A9D852465C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.1005620956420898 0.18923759460449219 2.4762439727783203 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_L" -p "J_palm_L";
	rename -uid "BFC9FAF2-4943-F97B-5166-229F5938B54B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.073921866714954376 5.1414055824279785 1.6462687253952026 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_L" -p "J_thumb1_L";
	rename -uid "A3768BE3-4146-FE52-992F-4D86DE5268CA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.0374951362609863 -0.41172122955322266 1.6081042289733887 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_L" -p "J_thumb2_L";
	rename -uid "44F7E022-4419-1138-7235-4EA86F36DDFC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.21472692489624023 -1.5958175659179688 1.8691847324371338 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_L" -p "J_elbow_L";
	rename -uid "0F4983BE-438F-9BF7-26AE-5DB3E9BC528A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 6.2890915870666504 -14.533405303955078 3.1320919990539551 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_L" -p "J_shoulder_L";
	rename -uid "404D7084-4FD7-2AC9-98F2-48BD05287CC9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 13.056241989135742 -26.212917327880859 -0.43186032772064209 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_mantle_L" -p "J_shoulder_L";
	rename -uid "0835B305-4493-7155-BA0A-26BAEB261F99";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 7.1054273576010019e-15 -1.4210854715202004e-14 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_R" -p "J_chest";
	rename -uid "B9CE551A-4C2B-ABF0-8758-F0B9DD72A7E2";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -5.495673656463623 13.293745040893555 -0.052224967628717422 ;
	setAttr ".r" -type "double3" -3.106642848069922e-18 0.92321085929870605 -1.8600000143051147 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_R" -p "J_clavicle_R";
	rename -uid "BE4C8AC9-4A49-9114-5743-09978019F228";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -11.678306579589844 -2.6880593299865723 -0.58050060272216797 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_R" -p "J_shoulder_R";
	rename -uid "C1045D4D-4F13-A7DF-3C3B-2C9BAB34615A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -13.056241989135742 -26.212917327880859 -0.43186032772064209 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_R" -p "J_elbow_R";
	rename -uid "3DAE7982-4DA4-67D1-828F-D1962361AC2B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -10.143695831298828 -23.440977096557617 5.0517611503601074 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_R" -p "J_wrist_R";
	rename -uid "01A77E79-470D-BABF-CEE0-A7AC7BE04181";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.5974876880645752 -6.0025115013122559 1.29360032081604 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_R" -p "J_palm_R";
	rename -uid "68B10434-4780-11EB-881C-39A90421F914";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 7.1054273576010019e-15 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_R" -p "J_palm_R";
	rename -uid "DC76B5DE-4BC5-4111-A4DE-06BB2FEF8F26";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.2301852703094482 0.79008746147155762 2.4505233764648438 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_R" -p "J_index1_R";
	rename -uid "151161BF-4B32-66F6-AE9A-E490CE449AD1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.75404596328735352 -1.8427314758300781 0.52487534284591675 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_R" -p "J_index2_R";
	rename -uid "F74DDC7A-4279-6838-592F-DB9666B4E65D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.42452812194824219 -2.0876121520996094 1.0013949871063232 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_R" -p "J_palm_R";
	rename -uid "255434EC-494E-CB78-ADA1-AE9BAC7D4026";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.62748366594314575 -0.26768708229064941 0.95551979541778564 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_R" -p "J_middle1_R";
	rename -uid "DB9AE420-43AE-1D4D-1322-87AEC8156F4E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.79389095306396484 -2.1330585479736328 0.56203478574752808 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_R" -p "J_middle2_R";
	rename -uid "6069BCA5-4186-6B20-255F-0DA751AE23DF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.26539897918701172 -2.4596586227416992 1.0223221778869629 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_R" -p "J_palm_R";
	rename -uid "2690029E-4D8B-D930-CD03-F2A3EF576DCD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.21180219948291779 -0.76102471351623535 -0.66654515266418457 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_R" -p "J_ringFinger1_R";
	rename -uid "BDD2EBAA-4657-E821-8F58-42923F8AA139";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.68120384216308594 -2.2118434906005859 0.55964541435241699 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_R" -p "J_ringFinger2_R";
	rename -uid "825013E8-4054-28DA-EB01-2FA217EB15B6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.17314243316650391 -2.5211296081542969 1.0458786487579346 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_R" -p "J_palm_R";
	rename -uid "B744DDC5-40DA-BC9B-BE7F-DE866CD774BD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.205552339553833 -0.86245846748352051 -2.3725669384002686 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_R" -p "J_little1_R";
	rename -uid "E86A6F89-4B1C-C1B4-ACC3-6C93C61FC2A0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.44125843048095703 -2.1251239776611328 0.50655984878540039 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_R" -p "J_little2_R";
	rename -uid "1C71CEAC-4D02-A8B4-D5FC-F9B38F2FA012";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.72290277481079102 -2.2971735000610352 0.98878347873687744 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_R" -p "J_palm_R";
	rename -uid "677CE19C-4E2D-B615-2628-9999802AF5CF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.7053296566009521 4.5952610969543457 2.1540133953094482 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_R" -p "J_thumb1_R";
	rename -uid "5E35293F-40BD-B2A7-7D52-108C382BF252";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.53650236129760742 -0.67852973937988281 1.7220883369445801 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_R" -p "J_thumb2_R";
	rename -uid "8EE67881-4DAD-6419-62E2-FE8DEF0ACE4D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.50695133209228516 -1.6022005081176758 1.5554782152175903 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_R" -p "J_elbow_R";
	rename -uid "37D4CDA9-4261-37C0-E2A2-45B7DE4A13C4";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -6.2890915870666504 -14.533405303955078 3.1320919990539551 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_R" -p "J_shoulder_R";
	rename -uid "3FC87E9F-4815-1514-525C-6C85ACCCAB28";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -13.056241989135742 -26.212917327880859 -0.43186032772064209 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_mantle_R" -p "J_shoulder_R";
	rename -uid "0E655E92-4C20-59C7-B3F1-0BA153779DB2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 1.4210854715202004e-14 -1.4210854715202004e-14 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_cape" -p "J_chest";
	rename -uid "AF794E7B-4D7E-1C48-8EB2-BEBE67E7C9E6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 -1.4210854715202004e-14 -12 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_L" -p "J_pelvis";
	rename -uid "034CBEF7-4743-D99C-0E72-F6932AC35F07";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.0389366149902344 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_L" -p "J_hip_L";
	rename -uid "F945C757-4464-7B43-3556-CE844911C040";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.2640604972839355 -41.177379608154297 1.9082200527191162 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_L" -p "J_knee_L";
	rename -uid "97F5783C-4431-BAB4-08BD-F184679552FA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.9584363698959351 -39.972187042236328 -1.9082200527191162 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_L" -p "J_ankle_L";
	rename -uid "EC2C3466-496E-D641-B568-5FA3176A4C7A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -5.7447466850280762 10.487679481506348 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_L" -p "J_pelvis";
	rename -uid "ED8A5F2F-4F2A-F4A9-949D-1797238270B2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.0389366149902344 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_R" -p "J_pelvis";
	rename -uid "CB8800F7-47C0-9FD7-6CF0-929BB42F7E27";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.0389366149902344 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_R" -p "J_hip_R";
	rename -uid "5F959F54-49C3-6A02-12A3-51A9589EEB05";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.2640604972839355 -41.177379608154297 1.9082200527191162 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_R" -p "J_knee_R";
	rename -uid "752E4BE6-4D32-49C8-FA66-0790E1D649DA";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.9584363698959351 -39.972187042236328 -1.9082200527191162 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_R" -p "J_ankle_R";
	rename -uid "D7BDB1AF-434E-9A78-B296-EE9EFAFB8255";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 -5.7447466850280762 10.487679481506348 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_R" -p "J_pelvis";
	rename -uid "8A9814BC-4CBF-6DA1-C0E7-3C820DD35A69";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.0389366149902344 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_lamp" -p "J_pelvis";
	rename -uid "38C00647-4073-A61E-E07D-62B1EB250C60";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -13.483585357666016 -2.1090853214263916 11.671249389648438 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "A8D0493E-4215-F9A9-07FA-7EAA194C05A8";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "344FC2E1-40B2-BC46-F2C7-77BBEDE4F6F7";
createNode displayLayer -n "defaultLayer";
	rename -uid "793A9BF4-46B0-CA6B-1B39-EAB9217FAE6A";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "992A1042-42BD-E30E-7BCD-D98D563BCBDF";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "8F044C65-4008-567D-CC1E-889A9173678F";
	setAttr ".g" yes;
createNode animCurveTA -n "J_ankle_L_rotateX";
	rename -uid "35CAA332-46C9-94F2-C220-E98319ABA0FE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -16.530740737915039 2 -16.530740737915039
		 3 -16.530740737915039 4 -16.530740737915039 5 -17.720890733650837 6 -21.127359053918344
		 7 -24.412579020410909 8 -29.848374862670756 9 -32.379940032958984 10 -32.379940032958984
		 11 -32.379940032958984 12 -31.430773029940266 13 -19.836224863324855 14 -19.634317839904696
		 15 -20.865839004516602 16 -20.865839004516602 17 -20.865839004516602 18 -20.904069744110117
		 19 -21.375404136613916 20 -21.864223261800753 21 -21.302248330600428 22 -19.34985051695098
		 23 -17.111447768957429 24 -16.530740737915039 25 -16.530740737915039 26 -16.530740737915039
		 27 -16.530740737915039 28 -16.530740737915039 29 -16.530740737915039 30 -16.530740737915039
		 31 -16.530740737915039 32 -16.530740737915039 33 -16.530740737915039 34 -16.530740737915039
		 38 -43.548763275146484 39 -46.36485955057988 40 -49.117724101851593 41 -47.183581314087185
		 42 -38.279541179020747 43 -73.464673809899992 44 -110.71503040587481 45 -131.21235791181675
		 46 -136.37799247110487 47 -134.67890991210925 48 -128.69522613932162 49 -113.16048577816677
		 50 -32.379940032958984 51 -32.379940032958984 52 -32.379940032958984 53 -32.379940032958984
		 54 -29.833294554393497 55 -19.462678870308192 56 -20.865839004516602 57 -19.070654977611916
		 58 -18.375104060237881 59 -17.280116741049 60 -16.530740737915039 61 -16.530740737915039
		 62 -16.530740737915039 63 -16.530740737915039 64 -16.530740737915039 65 -16.530740737915039
		 66 -16.530740737915039 67 -16.530740737915039 68 -16.530740737915039 69 -16.530740737915039
		 70 -16.530740737915039 71 -16.530740737915039 72 -16.530740737915039 73 -16.530740737915039
		 74 -16.530740737915039 75 -16.530740737915039 76 -16.530740737915039 80 -16.530740737915039
		 81 -20.335841960378414 82 -26.194266495500266 83 -32.550217560975717 84 -26.483438805755256
		 85 -15.93422911942255 86 -16.25233478499511 87 -19.669051270387591 88 -20.643007109865064
		 89 -19.290162888607242 90 -21.539356406972583 91 -31.79169530868521 92 -16.09933853438535
		 93 0.16140501479914252 94 9.2361771256319223 95 10.987984736398783 96 5.1280959832159629
		 97 -4.6858355175167041 98 -14.52982268748465 99 -21.466275695716455 100 -23.32547475400435
		 101 -20.055953835986859 102 -16.530740737915039 103 -19.74761279451609 104 -21.614185231272064
		 105 -20.902599230214044 106 -21.36755697640352 107 -21.865799567060407 108 -21.328570964124737
		 109 -19.420397348021211 110 -17.171689478763941 111 -16.530740737915039 112 -16.530740737915039
		 113 -16.530740737915039 114 -16.530740737915039 115 -16.530740737915039 116 -16.530740737915039
		 117 -16.530740737915039 118 -16.530740737915039 119 -16.530740737915039 120 -16.530740737915039
		 121 -16.530740737915039 122 -16.530740737915039 123 -16.530740737915039 127 -16.530740737915039
		 128 -17.155368081919974 129 -18.442071215252525 130 -19.436448147905107 131 -19.807941279022071
		 132 -20.1825403274111 133 -21.09806945366924 134 -21.056611177353606 135 -20.05366403368787
		 136 -21.000659606456651 137 -27.326393831810122 138 -32.379940032958984 139 -32.379940032958984
		 140 -32.379940032958984 141 -32.379940032958984 142 -32.379940032958984 143 -39.201745938437234
		 144 -60.423073698853123 145 -71.412604868642092 146 -49.389698164633607 147 -42.908847532771674
		 148 -53.892875633882682 149 -57.976694561880542 150 -45.20921696599693 151 -29.160117057241941
		 152 -20.111610208078261 153 -16.530740737915039 154 -22.976518199795642 155 -22.908704790890571
		 156 -20.919882995363803 157 -21.324648429688974 158 -21.818664878659508 159 -21.703510964403335
		 160 -20.482064767597489 161 -18.494762299693392 162 -16.840612615861055 163 -16.530740737915039
		 164 -16.530740737915039 165 -16.530740737915039 166 -16.530740737915039 167 -16.530740737915039
		 168 -16.530740737915039 169 -16.530740737915039 170 -16.530740737915039 171 -16.530740737915039
		 172 -16.530740737915039 173 -16.530740737915039 174 -16.530740737915039 175 -16.530740737915039;
createNode animCurveTA -n "J_ankle_L_rotateY";
	rename -uid "D78A190B-4F29-FAF2-71C5-A29928A7A280";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 21.554529190063477 2 21.554529190063477
		 3 21.554529190063477 4 21.554529190063477 5 23.380876795056857 6 31.244015911732522
		 7 43.835026954271221 8 53.097016357421758 9 55.068321228027344 10 55.068321228027344
		 11 55.068321228027344 12 54.364085376262516 13 44.342085423469811 14 32.690547417017918
		 15 27.673057556152344 16 27.673057556152344 17 27.673057556152344 18 27.681583312988284
		 19 27.740401270068425 20 27.429934441049891 21 26.14939802650532 22 24.018850677054733
		 23 22.02892489741448 24 21.554529190063477 25 21.554529190063477 26 21.554529190063477
		 27 21.554529190063477 28 21.554529190063477 29 21.554529190063477 30 21.554529190063477
		 31 21.554529190063477 32 21.554529190063477 33 21.554529190063477 34 21.554529190063477
		 38 16.212011337280273 39 21.0758484483998 40 33.675419442870762 41 47.893928680419641
		 42 54.111240964253817 43 41.954748097477832 44 22.068044308046446 45 14.964457057511796
		 46 38.325852543835154 47 40.344436264038386 48 22.027020120392041 49 28.42445629305206
		 50 55.068321228027344 51 55.068321228027344 52 55.068321228027344 53 55.068321228027344
		 54 52.1500925942387 55 38.56715547396184 56 27.673057556152344 57 25.113743884153063
		 58 23.879820626187438 59 22.426916510839796 60 21.554529190063477 61 21.554529190063477
		 62 21.554529190063477 63 21.554529190063477 64 21.554529190063477 65 21.554529190063477
		 66 21.554529190063477 67 21.554529190063477 68 21.554529190063477 69 21.554529190063477
		 70 21.554529190063477 71 21.554529190063477 72 21.554529190063477 73 21.554529190063477
		 74 21.554529190063477 75 21.554529190063477 76 21.554529190063477 80 21.554529190063477
		 81 26.969227230187574 82 40.023347374166711 83 52.611707789249266 84 52.649007138596076
		 85 44.551462159442394 86 35.845033133013779 87 29.52597294165167 88 28.588133503056614
		 89 35.216733018220474 90 47.148038882528198 91 54.892366218566863 92 49.349294946871638
		 93 40.2534043174809 94 32.685175048754161 95 28.418442339174472 96 27.189691568450865
		 97 27.103849535045153 98 27.439666264133386 99 27.571672476820396 100 26.631828648014221
		 101 23.806590428238792 102 21.554529190063477 103 24.519099088114189 104 27.409967455549339
		 105 27.681255376776871 106 27.739846170016698 107 27.447263343135514 108 26.190819894615483
		 109 24.084991161054536 110 22.080324735579868 111 21.554529190063477 112 21.554529190063477
		 113 21.554529190063477 114 21.554529190063477 115 21.554529190063477 116 21.554529190063477
		 117 21.554529190063477 118 21.554529190063477 119 21.554529190063477 120 21.554529190063477
		 121 21.554529190063477 122 21.554529190063477 123 21.554529190063477 127 21.554529190063477
		 128 22.157742442714895 129 23.479932063766935 130 24.735970477352325 131 25.60486419751615
		 132 26.582151876686353 133 28.796951722717587 134 33.050343399670801 135 39.091821481733746
		 136 46.3002113274161 137 52.876518115681023 138 55.068321228027344 139 55.068321228027344
		 140 55.068321228027344 141 55.068321228027344 142 55.068321228027344 143 56.925967027119228
		 144 53.371089663549853 145 43.59086849698577 146 52.102672990886454 147 54.417482126197079
		 148 52.333022580068814 149 53.64855107164864 150 56.512856151678172 151 49.538741143268076
		 152 33.035476190318725 153 21.554529190063477 154 24.722927172227624 155 27.575796183106078
		 156 27.685683760291052 157 27.750241266296026 158 27.565525861455473 159 26.757078431293248
		 160 25.153125155831685 161 23.223418587470572 162 21.806069070559786 163 21.554529190063477
		 164 21.554529190063477 165 21.554529190063477 166 21.554529190063477 167 21.554529190063477
		 168 21.554529190063477 169 21.554529190063477 170 21.554529190063477 171 21.554529190063477
		 172 21.554529190063477 173 21.554529190063477 174 21.554529190063477 175 21.554529190063477;
createNode animCurveTA -n "J_ankle_L_rotateZ";
	rename -uid "A97375B8-4B62-CD34-B4D4-A0B609904DD9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.3255331516265869 2 2.3255331516265869
		 3 2.3255331516265869 4 2.3255331516265869 5 1.7213831960354198 6 -1.9467945201003711
		 7 -12.171976096907235 8 -27.686139816283848 9 -33.438320159912109 10 -33.438320159912109
		 11 -33.438320159912109 12 -31.939772734072434 13 -12.295607014890482 14 -1.1814756243150102
		 15 1.9287310838699341 16 1.9287310838699341 17 1.9287310838699341 18 1.9110418324470477
		 19 1.6873901525231076 20 1.4018934180034563 21 1.4363226456501217 22 1.8264412555900913
		 23 2.2328453421795458 24 2.3255331516265869 25 2.3255331516265869 26 2.3255331516265869
		 27 2.3255331516265869 28 2.3255331516265869 29 2.3255331516265869 30 2.3255331516265869
		 31 2.3255331516265869 32 2.3255331516265869 33 2.3255331516265869 34 2.3255331516265869
		 38 1.3518588542938235 39 0.2581947729148053 40 -5.7727003648798156 41 -19.460968551635251
		 42 -30.918336916923721 43 -70.490707518433112 44 -93.035344615703011 45 -80.869677350310411
		 46 -71.020868664728908 47 -69.55312957763654 48 -82.569733042463966 49 -97.127784190878089
		 50 -33.438320159912109 51 -33.438320159912109 52 -33.438320159912109 53 -33.438320159912109
		 54 -28.328499542437836 55 -6.0525788100791624 56 1.9287310838699341 57 2.7106365988864725
		 58 2.4723181104376075 59 2.3005304150100856 60 2.3255331516265869 61 2.3255331516265869
		 62 2.3255331516265869 63 2.3255331516265869 64 2.3255331516265869 65 2.3255331516265869
		 66 2.3255331516265869 67 2.3255331516265869 68 2.3255331516265869 69 2.3255331516265869
		 70 2.3255331516265869 71 2.3255331516265869 72 2.3255331516265869 73 2.3255331516265869
		 74 2.3255331516265869 75 2.3255331516265869 76 2.3255331516265869 80 2.3255331516265869
		 81 0.21193108045265432 82 -8.977091724255196 83 -26.422837446855343 84 -27.442154789528836
		 85 -12.692057278019419 86 -3.5740203365567522 87 0.90721161199161782 88 1.3942674617237765
		 89 -3.2727305101767881 90 -16.354776237811567 91 -32.945921230316081 92 -20.077202883787692
		 93 -7.7521911284977545 94 -1.1200076810779882 95 1.6893810745977946 96 2.3837876627051933
		 97 2.4583119614493372 98 2.2197882501062343 99 1.8339266194879582 100 1.5142237095777975
		 101 1.8892072394206469 102 2.3255331516265869 103 1.7462223679216438 104 1.5148031798552546
		 105 1.9117222349269636 106 1.6911646911821143 107 1.4039356235928171 108 1.4318206572247807
		 109 1.8128028693519398 110 2.2224299925561621 111 2.3255331516265869 112 2.3255331516265869
		 113 2.3255331516265869 114 2.3255331516265869 115 2.3255331516265869 116 2.3255331516265869
		 117 2.3255331516265869 118 2.3255331516265869 119 2.3255331516265869 120 2.3255331516265869
		 121 2.3255331516265869 122 2.3255331516265869 123 2.3255331516265869 127 2.3255331516265869
		 128 2.251024539926834 129 2.1349441031776126 130 2.169030745200252 131 2.3533085408787588
		 132 2.3073293951369767 133 1.3062375756913618 134 -1.3836082756167538 135 -6.3365766521158635
		 136 -14.540709280864972 137 -26.645653808749383 138 -33.438320159912109 139 -33.438320159912109
		 140 -33.438320159912109 141 -33.438320159912109 142 -33.438320159912109 143 -43.883127771104959
		 144 -73.621674276652485 145 -95.244882288381248 146 -84.109049460382053 147 -79.47191681570574
		 148 -84.234837717017584 149 -78.304665220611128 150 -54.316739605626985 151 -25.405755865539192
		 152 -3.4102641475623652 153 2.3255331516265869 154 1.7087094829062504 155 1.5390837373782229
		 156 1.9037921232541124 157 1.7134625134411221 158 1.4455160543772154 159 1.364713998036271
		 160 1.6009231469993073 161 1.9899179429279543 162 2.2767079791053613 163 2.3255331516265869
		 164 2.3255331516265869 165 2.3255331516265869 166 2.3255331516265869 167 2.3255331516265869
		 168 2.3255331516265869 169 2.3255331516265869 170 2.3255331516265869 171 2.3255331516265869
		 172 2.3255331516265869 173 2.3255331516265869 174 2.3255331516265869 175 2.3255331516265869;
createNode animCurveTA -n "J_ankle_R_rotateX";
	rename -uid "D6308DD5-4680-7E1B-28D6-2DAB0FAB6E0D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -43.548763275146484 2 -45.874460699172239
		 3 -40.482003947491052 4 -26.291396202872988 5 -23.345168079776197 6 -33.09014640143954
		 7 -45.109774363099227 8 -50.513932250976545 9 -45.997938978591129 10 -27.234962940536985
		 11 -0.85703489569248203 12 11.007722854614258 13 11.007722854614258 14 11.007722854614258
		 15 11.007722854614258 16 5.8258322330960519 17 -8.5566485152124425 18 -34.383692268372087
		 19 -41.614188115012922 20 -33.014338535655916 21 -26.693413928563185 22 -21.861143854877529
		 23 -17.626263174880918 24 -16.530740737915039 25 -16.530740737915039 26 -16.530740737915039
		 27 -16.530740737915039 28 -16.530740737915039 29 -16.530740737915039 30 -16.530740737915039
		 31 -16.530740737915039 32 -16.530740737915039 33 -16.530740737915039 34 -16.530740737915039
		 38 -43.548763275146484 39 -43.998856741032633 40 -41.108501962999227 41 -31.703706207275765
		 42 -22.832089610735423 43 -20.809706411637411 44 -16.725809319227075 45 -11.231552531339753
		 46 -22.792773486010688 47 -55.692897338866551 48 -83.975783761549977 49 -67.340789082226422
		 50 -32.326440122775992 51 -13.302525024597749 52 -0.081038527025175638 53 8.0326960086824215
		 54 11.007722854614258 55 11.007722854614258 56 11.007722854614258 57 6.6144568659693341
		 58 -3.0644397807399275 59 -14.003925654779062 60 -21.258902722516115 61 -24.062312092275032
		 62 -24.60046695527252 63 -22.606072998098103 64 -19.468852427249175 65 -17.047914907640301
		 66 -16.530740737915039 67 -16.530740737915039 68 -16.530740737915039 69 -16.530740737915039
		 70 -16.530740737915039 71 -16.530740737915039 72 -16.530740737915039 73 -16.530740737915039
		 74 -16.530740737915039 75 -16.530740737915039 76 -16.530740737915039 80 -43.548763275146484
		 81 -42.98416858245605 82 -27.934393567860219 83 -0.26503613516133062 84 5.7998171236595715
		 85 -19.05404003543217 86 -49.130268317172927 87 -57.873561215108786 88 -56.401978009598551
		 89 -58.12993260245905 90 -55.17560790647287 91 -32.437461090087901 92 -34.726167242121541
		 93 -39.053555698008871 94 -40.105342288975798 95 -39.502988521386143 96 -72.76991735533008
		 97 -83.75220960208415 98 -64.20588942029265 99 -29.796142013394039 100 -19.347135629483617
		 101 -19.855618395124178 102 -20.865839004516602 103 -17.206439065830967 104 -14.624757479118662
		 105 -38.701582022662855 106 -86.539450541224468 107 -70.162294720459883 108 -54.374971661141124
		 109 -49.312123657758626 110 -44.901999636799353 111 -43.548763275146484 112 -43.548763275146484
		 113 -43.548763275146484 114 -43.548763275146484 115 -43.548763275146484 116 -43.548763275146484
		 117 -43.548763275146484 118 -43.548763275146484 119 -43.548763275146484 120 -43.548763275146484
		 121 -43.548763275146484 122 -43.548763275146484 123 -43.548763275146484 127 -43.548763275146484
		 128 -42.964991488534601 129 -38.579439764448956 130 -26.427981273631548 131 -8.3851081369069433
		 132 6.4013055856234784 133 10.790762810230664 134 10.61063615453812 135 10.986075925991235
		 136 8.1948658039572315 137 -7.8845212270073013 138 -47.748351964051871 139 -78.259415531158453
		 140 -89.541497619629126 141 -63.200601811476361 142 -33.274599430041597 143 -16.648495820982181
		 144 -2.9336733705995064 145 6.6181025342001227 146 10.781214065313332 147 7.9108529548894229
		 148 -0.84482506290795467 149 -10.968306710494332 150 -18.168219745470459 151 -16.856521798116912
		 152 -3.7310119267874611 153 11.007722854614258 154 7.8526417584461798 155 -10.230454655776272
		 156 -36.377419227937075 157 -43.862116018454294 158 -35.561884832536364 159 -28.85211609222851
		 160 -24.42179798059724 161 -20.273787742561286 162 -17.127340510089397 163 -16.530740737915039
		 164 -16.530740737915039 165 -16.530740737915039 166 -16.530740737915039 167 -16.530740737915039
		 168 -16.530740737915039 169 -16.530740737915039 170 -16.530740737915039 171 -16.530740737915039
		 172 -16.530740737915039 173 -16.530740737915039 174 -16.530740737915039 175 -16.530740737915039;
createNode animCurveTA -n "J_ankle_R_rotateY";
	rename -uid "589C408A-49D0-D098-88C2-3087E16282E3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -16.212011337280273 2 -22.331639621656802
		 3 -29.808032835045651 4 -29.17783642385843 5 -28.340995411996182 6 -30.453952165331184
		 7 -31.269530259722774 8 -29.650294372558633 9 -30.574091761742256 10 -33.246464865463146
		 11 -30.726074982257103 12 -28.08782958984375 13 -28.08782958984375 14 -28.08782958984375
		 15 -28.08782958984375 16 -33.440632573911031 17 -45.231339215648525 18 -55.30748233032233
		 19 -55.036378281311144 20 -47.42695442693087 21 -36.738531243386092 22 -28.098892585402378
		 23 -22.646705380913335 24 -21.554529190063477 25 -21.554529190063477 26 -21.554529190063477
		 27 -21.554529190063477 28 -21.554529190063477 29 -21.554529190063477 30 -21.554529190063477
		 31 -21.554529190063477 32 -21.554529190063477 33 -21.554529190063477 34 -21.554529190063477
		 38 -16.212011337280273 39 -19.519844895646692 40 -24.980217434701423 41 -27.000346298217799
		 42 -26.926508377393144 43 -31.103816337979861 44 -40.946071006171287 45 -53.210815820395375
		 46 -57.999466012383976 47 -43.743350143433055 48 -29.38674380868795 49 -52.170709491402711
		 50 -55.041720011620953 51 -45.266097383776071 52 -36.012040628530777 53 -30.159396629333376
		 54 -28.08782958984375 55 -28.08782958984375 56 -28.08782958984375 57 -28.035633051658159
		 58 -27.915068300581297 59 -27.756365010811351 60 -27.66667022410055 61 -27.476252191018084
		 62 -26.700217200554967 63 -25.075816276876388 64 -23.149674633121077 65 -21.824428413303512
		 66 -21.554529190063477 67 -21.554529190063477 68 -21.554529190063477 69 -21.554529190063477
		 70 -21.554529190063477 71 -21.554529190063477 72 -21.554529190063477 73 -21.554529190063477
		 74 -21.554529190063477 75 -21.554529190063477 76 -21.554529190063477 80 -16.212011337280273
		 81 -23.708915925361197 82 -32.976827920096262 83 -30.987499431103956 84 -29.829713124087082
		 85 -35.879143751465435 86 -34.963399795010019 87 -21.955817619927171 88 -18.009803832494278
		 89 -32.688530690706038 90 -51.576726041192316 91 -55.195326423645035 92 -57.81807881153199
		 93 -57.6936374619915 94 -56.09817460843977 95 -55.17437620681644 96 -34.765179618264433
		 97 -32.729510323205453 98 -53.893764544752969 99 -52.639421537295433 100 -40.918567839674701
		 101 -31.589662752832631 102 -27.673057556152344 103 -32.856032887731409 104 -44.288631080601753
		 105 -55.467705731489268 106 -55.471735402754312 107 -54.013610668096369 108 -38.277721554733461
		 109 -25.304143237256849 110 -17.788163658904445 111 -16.212011337280273 112 -16.212011337280273
		 113 -16.212011337280273 114 -16.212011337280273 115 -16.212011337280273 116 -16.212011337280273
		 117 -16.212011337280273 118 -16.212011337280273 119 -16.212011337280273 120 -16.212011337280273
		 121 -16.212011337280273 122 -16.212011337280273 123 -16.212011337280273 127 -16.212011337280273
		 128 -19.14076187561956 129 -25.280365678269206 130 -29.689710927483983 131 -29.640547925709761
		 132 -27.941139100507815 133 -29.584776133898952 134 -35.177835869095134 135 -42.899411644765102
		 136 -51.597646253585268 137 -57.985467451518915 138 -48.932435284337728 139 -28.580271037987298
		 140 -29.32504603576664 141 -52.031326576145062 142 -55.170734588000187 143 -47.997224464689019
		 144 -40.184993362225242 145 -33.882853238063568 146 -29.663332764868873 147 -27.764467058228817
		 148 -27.372712246544506 149 -27.464748309101374 150 -27.610353796859176 151 -27.645450400592516
		 152 -27.652172992180809 153 -28.08782958984375 154 -35.24713517479632 155 -47.447579643262749
		 156 -55.593767246560937 157 -55.76669264287036 158 -49.696625914536448 159 -40.529929774756219
		 160 -32.031380562141656 161 -25.723948220221445 162 -22.125921183793739 163 -21.554529190063477
		 164 -21.554529190063477 165 -21.554529190063477 166 -21.554529190063477 167 -21.554529190063477
		 168 -21.554529190063477 169 -21.554529190063477 170 -21.554529190063477 171 -21.554529190063477
		 172 -21.554529190063477 173 -21.554529190063477 174 -21.554529190063477 175 -21.554529190063477;
createNode animCurveTA -n "J_ankle_R_rotateZ";
	rename -uid "0E9B1D38-4538-F237-A95E-158B63B40D9F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.3518588542938235 2 0.053855113766234267
		 3 1.7839712737911253 4 -0.57537751039182694 5 -1.4159393122144635 6 0.4904515801849389
		 7 1.9535180504291698 8 1.4017255353927831 9 1.91593726831083 10 2.8509877182937653
		 11 0.022849369185108829 12 -1.8885644674301147 13 -1.8885644674301147 14 -1.8885644674301147
		 15 -1.8885644674301147 16 1.7560276598490587 17 13.679737209475899 18 34.484726966858176
		 19 33.543843063661164 20 16.860945888183547 21 5.6937672000504573 22 0.31597926303069518
		 23 -1.9837865262564811 24 -2.3255331516265869 25 -2.3255331516265869 26 -2.3255331516265869
		 27 -2.3255331516265869 28 -2.3255331516265869 29 -2.3255331516265869 30 -2.3255331516265869
		 31 -2.3255331516265869 32 -2.3255331516265869 33 -2.3255331516265869 34 -2.3255331516265869
		 38 -1.3518588542938235 39 -0.68461053440045583 40 0.36507248183035829 41 -0.43043169371776946
		 42 -1.8547669953306574 43 -0.12123006465159226 44 6.8560002315970827 45 23.272687733241252
		 46 55.420110438731534 47 88.890574340819882 48 102.66279604602347 49 75.692530872618647
		 50 33.382236640693151 51 13.875805666159145 52 3.9942669401989765 53 -0.55684977293022175
		 54 -1.8885644674301147 55 -1.8885644674301147 56 -1.8885644674301147 57 -1.9340354971034215
		 58 -2.0087469845625034 59 -2.0368094621598725 60 -1.8950331580597251 61 -1.6125723201255415
		 62 -1.4780538601905722 63 -1.6767407247086412 64 -2.0266652932002698 65 -2.2761190274616321
		 66 -2.3255331516265869 67 -2.3255331516265869 68 -2.3255331516265869 69 -2.3255331516265869
		 70 -2.3255331516265869 71 -2.3255331516265869 72 -2.3255331516265869 73 -2.3255331516265869
		 74 -2.3255331516265869 75 -2.3255331516265869 76 -2.3255331516265869 80 -1.3518588542938235
		 81 0.62983513996710894 82 3.7797342655978139 83 0.37139169898305241 84 -0.62377742638351719
		 85 5.1676577080282229 86 7.0403742736304382 87 0.94165796635105004 88 -0.27695102214377409
		 89 6.8065033210263763 90 29.073387232696469 91 34.000001907348725 92 48.722189117791714
		 93 64.390170870383997 94 74.088010928134707 95 77.374333179785381 96 102.01272193960592
		 97 99.92990843795701 98 71.632610607371817 99 28.917379413838184 100 8.8575168730985236
		 101 0.59727842235845574 102 -1.9287310838699341 103 1.3510895227007722 104 12.174050793777406
		 105 37.963182163798649 106 68.60495189598663 107 35.568434234524148 108 9.0641950228903561
		 109 1.1782412821576118 110 -1.1018501260796418 111 -1.3518588542938235 112 -1.3518588542938235
		 113 -1.3518588542938235 114 -1.3518588542938235 115 -1.3518588542938235 116 -1.3518588542938235
		 117 -1.3518588542938235 118 -1.3518588542938235 119 -1.3518588542938235 120 -1.3518588542938235
		 121 -1.3518588542938235 122 -1.3518588542938235 123 -1.3518588542938235 127 -1.3518588542938235
		 128 -0.72735373141938775 129 1.0169290860797988 130 1.981899214368211 131 0.35791158229385289
		 132 -1.6221055590055156 133 -1.1118363930969339 134 2.2609473440372643 135 8.7854264164297433
		 136 21.04784955920406 137 45.241709328159665 138 83.580820526621309 139 102.62447929382324
		 140 102.05502911376954 141 69.38431822454443 142 34.509821483001673 143 17.750405335596678
		 144 7.8967074081202515 145 2.157006236706132 146 -0.90857485632479851 147 -2.04966634600046
		 148 -2.2205123478897955 149 -2.1138174808007126 150 -1.9846566413377944 151 -1.9739032194903874
		 152 -2.0606567992372353 153 -1.8885644674301147 154 3.1636901123319889 155 16.575137571867156
		 156 35.799256092908209 157 36.076592157340968 158 20.624084759070914 159 8.7625726695063832
		 160 2.4484554317532861 161 -0.79210044878636154 162 -2.1516366866920227 163 -2.3255331516265869
		 164 -2.3255331516265869 165 -2.3255331516265869 166 -2.3255331516265869 167 -2.3255331516265869
		 168 -2.3255331516265869 169 -2.3255331516265869 170 -2.3255331516265869 171 -2.3255331516265869
		 172 -2.3255331516265869 173 -2.3255331516265869 174 -2.3255331516265869 175 -2.3255331516265869;
createNode animCurveTA -n "J_cape_rotateX";
	rename -uid "2922C513-46C9-B925-21D7-CBA812864AEF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7.1500000953674316 2 7.1500000953674316
		 3 7.1500000953674316 4 7.1500000953674316 5 7.1500000953674316 6 7.1500000953674316
		 7 7.1500000953674316 8 7.1500000953674316 9 7.1500000953674316 10 7.1500000953674316
		 11 7.1500000953674316 12 7.1500000953674316 13 7.1500000953674316 14 7.1500000953674316
		 15 7.1500000953674316 16 7.1500000953674316 17 7.1500000953674316 18 7.1500000953674316
		 19 7.1500000953674316 20 7.1500000953674316 21 7.1500000953674316 22 7.1500000953674316
		 23 7.1500000953674316 24 7.1500000953674316 25 7.1500000953674316 26 7.1500000953674316
		 27 7.1500000953674316 28 7.1500000953674316 29 7.1500000953674316 30 7.1500000953674316
		 31 7.1500000953674316 32 7.1500000953674316 33 7.1500000953674316 34 7.1500000953674316
		 38 7.1500000953674316 39 7.1500000953674316 40 7.1500000953674316 41 7.1500000953674316
		 42 7.1500000953674316 43 7.1500000953674316 44 7.1500000953674316 45 7.1500000953674316
		 46 7.1500000953674316 47 7.1500000953674316 48 7.1500000953674316 49 7.1500000953674316
		 50 7.1500000953674316 51 7.1500000953674316 52 7.1500000953674316 53 7.1500000953674316
		 54 7.1500000953674316 55 7.1500000953674316 56 7.1500000953674316 57 7.1500000953674316
		 58 7.1500000953674316 59 7.1500000953674316 60 7.1500000953674316 61 7.1500000953674316
		 62 7.1500000953674316 63 7.1500000953674316 64 7.1500000953674316 65 7.1500000953674316
		 66 7.1500000953674316 67 7.1500000953674316 68 7.1500000953674316 69 7.1500000953674316
		 70 7.1500000953674316 71 7.1500000953674316 72 7.1500000953674316 73 7.1500000953674316
		 74 7.1500000953674316 75 7.1500000953674316 76 7.1500000953674316 80 7.1500000953674316
		 81 7.1500000953674316 82 7.1500000953674316 83 7.1500000953674316 84 7.1500000953674316
		 85 7.1500000953674316 86 7.1500000953674316 87 7.1500000953674316 88 7.1500000953674316
		 89 7.1500000953674316 90 7.1500000953674316 91 7.1500000953674316 92 7.1500000953674316
		 93 7.1500000953674316 94 7.1500000953674316 95 7.1500000953674316 96 7.1500000953674316
		 97 7.1500000953674316 98 7.1500000953674316 99 7.1500000953674316 100 7.1500000953674316
		 101 7.1500000953674316 102 7.1500000953674316 103 7.1500000953674316 104 7.1500000953674316
		 105 7.1500000953674316 106 7.1500000953674316 107 7.1500000953674316 108 7.1500000953674316
		 109 7.1500000953674316 110 7.1500000953674316 111 7.1500000953674316 112 7.1500000953674316
		 113 7.1500000953674316 114 7.1500000953674316 115 7.1500000953674316 116 7.1500000953674316
		 117 7.1500000953674316 118 7.1500000953674316 119 7.1500000953674316 120 7.1500000953674316
		 121 7.1500000953674316 122 7.1500000953674316 123 7.1500000953674316 127 7.1500000953674316
		 128 7.1500000953674316 129 7.1500000953674316 130 7.1500000953674316 131 7.1500000953674316
		 132 7.1500000953674316 133 7.1500000953674316 134 7.1500000953674316 135 7.1500000953674316
		 136 7.1500000953674316 137 7.1500000953674316 138 7.1500000953674316 139 7.1500000953674316
		 140 7.1500000953674316 141 7.1500000953674316 142 7.1500000953674316 143 7.1500000953674316
		 144 7.1500000953674316 145 7.1500000953674316 146 7.1500000953674316 147 7.1500000953674316
		 148 7.1500000953674316 149 7.1500000953674316 150 7.1500000953674316 151 7.1500000953674316
		 152 7.1500000953674316 153 7.1500000953674316 154 7.1500000953674316 155 7.1500000953674316
		 156 7.1500000953674316 157 7.1500000953674316 158 7.1500000953674316 159 7.1500000953674316
		 160 7.1500000953674316 161 7.1500000953674316 162 7.1500000953674316 163 7.1500000953674316
		 164 7.1500000953674316 165 7.1500000953674316 166 7.1500000953674316 167 7.1500000953674316
		 168 7.1500000953674316 169 7.1500000953674316 170 7.1500000953674316 171 7.1500000953674316
		 172 7.1500000953674316 173 7.1500000953674316 174 7.1500000953674316 175 7.1500000953674316;
createNode animCurveTA -n "J_chest_rotateX";
	rename -uid "0BFA9F58-40A3-54E6-2264-3F9FCD276B15";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.4800000190734863 2 4.4800000190734863
		 3 4.4800000190734863 4 4.4800000190734863 5 4.4800000190734863 6 4.4800000190734863
		 7 4.4800000190734863 8 4.4800000190734863 9 4.4800000190734863 10 4.4800000190734863
		 11 4.4800000190734863 12 4.4485068871901889 13 3.976633761699726 14 3.2582878501062522
		 15 2.880000114440918 16 2.880000114440918 17 2.880000114440918 18 2.880000114440918
		 19 2.880000114440918 20 2.880000114440918 21 2.880000114440918 22 2.880000114440918
		 23 2.880000114440918 24 2.880000114440918 25 2.880000114440918 26 2.880000114440918
		 27 2.880000114440918 28 2.880000114440918 29 2.880000114440918 30 2.880000114440918
		 31 2.880000114440918 32 2.880000114440918 33 2.880000114440918 34 2.880000114440918
		 38 4.4800000190734863 39 4.4800000190734863 40 4.4800000190734863 41 4.4800000190734863
		 42 4.4800000190734863 43 4.4800000190734863 44 4.4800000190734863 45 4.4800000190734863
		 46 4.4800000190734863 47 4.3700000190734904 48 3.8703828308637043 49 3.2155208978428127
		 50 2.880000114440918 51 2.880000114440918 52 2.880000114440918 53 2.880000114440918
		 54 2.880000114440918 55 2.880000114440918 56 2.880000114440918 57 2.880000114440918
		 58 2.880000114440918 59 2.880000114440918 60 2.880000114440918 61 2.880000114440918
		 62 2.880000114440918 63 2.880000114440918 64 2.880000114440918 65 2.880000114440918
		 66 2.880000114440918 67 2.880000114440918 68 2.880000114440918 69 2.880000114440918
		 70 2.880000114440918 71 2.880000114440918 72 2.880000114440918 73 2.880000114440918
		 74 2.880000114440918 75 2.880000114440918 76 2.880000114440918 80 4.4800000190734863
		 81 4.4800000190734863 82 4.4800000190734863 83 4.4800000190734863 84 4.4800000190734863
		 85 4.4800000190734863 86 4.4800000190734863 87 4.4800000190734863 88 4.4800000190734863
		 89 4.4800000190734863 90 4.4800000190734863 91 4.4800000190734863 92 4.4800000190734863
		 93 4.4800000190734863 94 4.4800000190734863 95 4.4800000190734863 96 4.2152140934846321
		 97 3.611331917948692 98 3.084511806617793 99 2.880000114440918 100 2.880000114440918
		 101 2.880000114440918 102 2.880000114440918 103 2.880000114440918 104 2.880000114440918
		 105 2.880000114440918 106 2.880000114440918 107 2.880000114440918 108 2.880000114440918
		 109 2.880000114440918 110 2.880000114440918 111 2.880000114440918 112 2.880000114440918
		 113 2.880000114440918 114 2.880000114440918 115 2.880000114440918 116 2.880000114440918
		 117 2.880000114440918 118 2.880000114440918 119 2.880000114440918 120 2.880000114440918
		 121 2.880000114440918 122 2.880000114440918 123 2.880000114440918 127 4.4800000190734863
		 128 4.4800000190734863 129 4.4800000190734863 130 4.4800000190734863 131 4.4800000190734863
		 132 4.4800000190734863 133 4.4361328595562464 134 4.2086248727266398 135 3.8035683001629663
		 136 3.3501576903207244 137 2.9934081188543731 138 2.880000114440918 139 2.880000114440918
		 140 2.880000114440918 141 2.880000114440918 142 2.880000114440918 143 2.880000114440918
		 144 2.880000114440918 145 2.880000114440918 146 2.880000114440918 147 2.880000114440918
		 148 2.880000114440918 149 2.880000114440918 150 2.880000114440918 151 2.880000114440918
		 152 2.880000114440918 153 2.880000114440918 154 2.880000114440918 155 2.880000114440918
		 156 2.880000114440918 157 2.880000114440918 158 2.880000114440918 159 2.880000114440918
		 160 2.880000114440918 161 2.880000114440918 162 2.880000114440918 163 2.880000114440918
		 164 2.880000114440918 165 2.880000114440918 166 2.880000114440918 167 2.880000114440918
		 168 2.880000114440918 169 2.880000114440918 170 2.880000114440918 171 2.880000114440918
		 172 2.880000114440918 173 2.880000114440918 174 2.880000114440918 175 2.880000114440918;
createNode animCurveTA -n "J_clavicle_L_rotateY";
	rename -uid "96D7E873-475C-5029-9D74-82B260105617";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.92321085929870605 2 -0.89115998247042782
		 3 -0.82242528844715757 4 -0.76272173709485636 5 -0.74498295783996582 6 -0.74498295783996582
		 7 -0.74498295783996582 8 -0.74498295783996582 9 -0.74498295783996582 10 -0.74498295783996582
		 11 -0.74498295783996582 12 -0.6841759506473285 13 0.22691777823536372 14 1.6139022535262
		 15 2.3443014621734619 16 1.8148861393077118 17 0.88861225675623479 18 0.44097245395184254
		 19 0.83087242726722543 20 1.6781573292283589 21 2.7720902630876125 22 3.8201458196578275
		 23 4.5637087317145628 24 4.7206740379333505 25 4.7206740379333505 26 4.7206740379333505
		 27 4.7206740379333505 28 4.7206740379333505 29 4.7206740379333505 30 4.7206740379333505
		 31 4.7206740379333505 32 4.7206740379333505 33 4.7206740379333505 34 4.7206740379333505
		 38 -1.2202574014663696 39 -1.1669201487737648 40 -1.0379507971846957 41 -0.88634857177734838
		 42 -0.77611468898256375 43 -0.74498295783996582 44 -0.74498295783996582 45 -0.74498295783996582
		 46 -0.74498295783996582 47 -0.61264870166779073 48 -0.011589874804095851 49 0.77623440166674318
		 50 1.179878830909729 51 1.179878830909729 52 1.179878830909729 53 1.179878830909729
		 54 1.1054317844607686 55 0.75084088219275635 56 0.41349869966506958 57 0.73866998220278135
		 58 1.4702993870156886 59 2.3345808899342111 60 2.9900716547680259 61 3.4445249006091321
		 62 3.8814486800505157 63 4.2553632171926292 64 4.5431377957730774 65 4.6934280403292927
		 66 4.7206740379333505 67 4.7206740379333505 68 4.7206740379333505 69 4.7206740379333505
		 70 4.7206740379333505 71 4.7206740379333505 72 4.7206740379333505 73 4.7206740379333505
		 74 4.7206740379333505 75 4.7206740379333505 76 4.7206740379333505 80 1.1561151742935181
		 81 0.5895664271239841 82 -0.077361053016833228 83 -0.58344093500124028 84 -0.74498295783996582
		 85 -0.74498295783996582 86 -0.74498295783996582 87 -0.74498295783996582 88 -0.74498295783996582
		 89 -0.74498295783996582 90 -0.74498295783996582 91 -0.74498295783996582 92 -0.74498295783996582
		 93 -0.74498295783996582 94 -0.74498295783996582 95 -0.74498295783996582 96 -0.74498295783996582
		 97 -0.74498295783996582 98 -0.74498295783996582 99 -0.51888648036659035 100 0.76554292619919229
		 101 2.652445610633932 102 3.6810109615325928 103 3.6810109615325928 104 3.6810109615325928
		 105 3.6719016655123951 106 3.5394891139758453 107 3.2517901229127522 108 2.8775230671739092
		 109 2.5154499372162844 110 2.2561350858880571 111 2.1957781314849854 112 2.1957781314849854
		 113 2.1957781314849854 114 2.1957781314849854 115 2.1957781314849854 116 2.1957781314849854
		 117 2.1957781314849854 118 2.1957781314849854 119 2.1957781314849854 120 2.1957781314849854
		 121 2.1957781314849854 122 2.1957781314849854 123 2.1957781314849854 127 -1.8143506050109861
		 128 -1.7355023125495268 129 -1.5325330564980708 130 -1.2623349834527535 131 -0.99380149251315364
		 132 -0.8047777202081231 133 -0.74498295783996582 134 -0.74498295783996582 135 -0.74498295783996582
		 136 -0.74498295783996582 137 -0.74498295783996582 138 -0.69791370955358967 139 -0.34063821008561945
		 140 0.28354001569749088 141 0.88199501927907487 142 1.1720860618260176 143 1.179878830909729
		 144 1.179878830909729 145 1.179878830909729 146 1.179878830909729 147 1.179878830909729
		 148 1.179878830909729 149 1.179878830909729 150 1.179878830909729 151 1.073708634875397
		 152 0.73802323866918984 153 0.41349869966506958 154 1.1664515208211235 155 2.433954624339254
		 156 2.9318044695313898 157 2.8768103476237656 158 2.7565785701710777 159 2.6017092835715614
		 160 2.4370688234188531 161 2.2965521973325909 162 2.2099990650362713 163 2.1957781314849854
		 164 2.1957781314849854 165 2.1957781314849854 166 2.1957781314849854 167 2.1957781314849854
		 168 2.1957781314849854 169 2.1957781314849854 170 2.1957781314849854 171 2.1957781314849854
		 172 2.1957781314849854 173 2.1957781314849854 174 2.1957781314849854 175 2.1957781314849854;
createNode animCurveTA -n "J_clavicle_L_rotateZ";
	rename -uid "F70EA7C7-44C0-7033-B91A-0888F0721762";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.8600000143051147 2 1.9802850318701095
		 3 2.2382423217290603 4 2.4623062906042277 5 2.528878927230835 6 2.528878927230835
		 7 2.528878927230835 8 2.528878927230835 9 2.528878927230835 10 2.528878927230835
		 11 2.528878927230835 12 2.5286195043082138 13 2.5227125238052444 14 2.4958261521835716
		 15 2.436619758605957 16 2.2285965310618003 17 1.9770570854179692 18 1.8600000143051147
		 19 1.8600000143051147 20 1.8600000143051147 21 1.8600000143051147 22 1.8600000143051147
		 23 1.8600000143051147 24 1.8600000143051147 25 1.8600000143051147 26 1.8600000143051147
		 27 1.8600000143051147 28 1.8600000143051147 29 1.8600000143051147 30 1.8600000143051147
		 31 1.8600000143051147 32 1.8600000143051147 33 1.8600000143051147 34 1.8600000143051147
		 38 2.0522065162658691 39 2.1594329417800013 40 2.2931075055773547 41 2.4213440895080534
		 42 2.5060813338756578 43 2.528878927230835 44 2.528878927230835 45 2.528878927230835
		 46 2.528878927230835 47 2.4828935527801534 48 2.2740288638551625 49 2.000264246823845
		 50 1.8600000143051147 51 1.8600000143051147 52 1.8600000143051147 53 1.8600000143051147
		 54 1.8600000143051147 55 1.8600000143051147 56 1.8600000143051147 57 2.0740782429287181
		 58 2.5286356868995488 59 2.9994794149423289 60 3.1963998608122854 61 3.064115908024263
		 62 2.7862804343688268 63 2.43071556391219 64 2.0986357396780342 65 1.8990427192977162
		 66 1.8600000143051147 67 1.8600000143051147 68 1.8600000143051147 69 1.8600000143051147
		 70 1.8600000143051147 71 1.8600000143051147 72 1.8600000143051147 73 1.8600000143051147
		 74 1.8600000143051147 75 1.8600000143051147 76 1.8600000143051147 80 1.8600000143051147
		 81 1.976679028650538 82 2.2265245343212561 83 2.451531445643532 84 2.528878927230835
		 85 2.528878927230835 86 2.528878927230835 87 2.528878927230835 88 2.528878927230835
		 89 2.528878927230835 90 2.528878927230835 91 2.528878927230835 92 2.528878927230835
		 93 2.528878927230835 94 2.528878927230835 95 2.528878927230835 96 2.528878927230835
		 97 2.528878927230835 98 2.528878927230835 99 2.5536219135433642 100 2.6941840696942982
		 101 2.9006780201480518 102 3.0132396221160889 103 3.0132396221160889 104 3.0132396221160889
		 105 3.0061665201719308 106 2.9033521545529344 107 2.6799621954462958 108 2.3893549679123423
		 109 2.1082157510908321 110 1.9068654211571041 111 1.8600000143051147 112 1.8600000143051147
		 113 1.8600000143051147 114 1.8600000143051147 115 1.8600000143051147 116 1.8600000143051147
		 117 1.8600000143051147 118 1.8600000143051147 119 1.8600000143051147 120 1.8600000143051147
		 121 1.8600000143051147 122 1.8600000143051147 123 1.8600000143051147 127 1.8600000143051147
		 128 1.9093188510093133 129 2.0362741945224818 130 2.205280286005765 131 2.3732454271882228
		 132 2.4914779493194441 133 2.528878927230835 134 2.528878927230835 135 2.528878927230835
		 136 2.528878927230835 137 2.528878927230835 138 2.5125226283995912 139 2.3883714162877627
		 140 2.1714728908538774 141 1.9635130005019121 142 1.8627079585032384 143 1.8600000143051147
		 144 1.8600000143051147 145 1.8600000143051147 146 1.8600000143051147 147 1.8600000143051147
		 148 1.8600000143051147 149 1.8600000143051147 150 1.8600000143051147 151 1.8600000143051147
		 152 1.8600000143051147 153 1.8600000143051147 154 2.2612274798410041 155 2.9366443105445565
		 156 3.1935065263170177 157 3.0938701202862271 158 2.8760385305716292 159 2.5954518318556361
		 160 2.2971617649303013 161 2.0425789757475901 162 1.8857650055635957 163 1.8600000143051147
		 164 1.8600000143051147 165 1.8600000143051147 166 1.8600000143051147 167 1.8600000143051147
		 168 1.8600000143051147 169 1.8600000143051147 170 1.8600000143051147 171 1.8600000143051147
		 172 1.8600000143051147 173 1.8600000143051147 174 1.8600000143051147 175 1.8600000143051147;
createNode animCurveTA -n "J_clavicle_R_rotateY";
	rename -uid "9037BE24-4CE1-B4D1-EB68-E1847FDD5EBB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.92321085929870605 2 0.5642411236219641
		 3 -0.20558769005151808 4 -0.87426741520432794 5 -0.96355391123373102 6 -0.51170902892015202
		 7 0.14515217361546576 8 0.6224693531989981 9 0.612355031911061 10 0.094021091088876504
		 11 -0.62490997373357116 12 -1.2140505605820562 13 -1.6754686112254775 14 -2.0407260777135279
		 15 -2.1957781314849854 16 -2.1957781314849854 17 -2.1957781314849854 18 -2.1957781314849854
		 19 -2.1957781314849854 20 -2.1957781314849854 21 -2.1957781314849854 22 -2.1957781314849854
		 23 -2.1957781314849854 24 -2.1957781314849854 25 -2.1957781314849854 26 -2.1957781314849854
		 27 -2.1957781314849854 28 -2.1957781314849854 29 -2.1957781314849854 30 -2.1957781314849854
		 31 -2.1957781314849854 32 -2.1957781314849854 33 -2.1957781314849854 34 -2.1957781314849854
		 38 0.92321085929870605 39 1.0474255329732385 40 1.1228805333371874 41 1.1598348712921136
		 42 1.1714727211991951 43 1.071067215093308 44 0.64091438431684367 45 -0.049655762649708321
		 46 -0.73344281145837009 47 -1.1861614370346025 48 -1.4378101077438621 49 -1.5684377643818723
		 50 -1.6073703553038048 51 -1.5016641417422381 52 -1.3043540601673649 53 -1.1381066560745203
		 54 -1.1964434411950988 55 -1.7846795217528777 56 -2.3443014621734619 57 -1.8243972342891779
		 58 -0.72047207030165128 59 0.42300574118142292 60 0.90223973214757625 61 0.59558164719020956
		 62 -0.048491728511234095 63 -0.87275587439867552 64 -1.6425771129944531 65 -2.1052699145598748
		 66 -2.1957781314849854 67 -2.1957781314849854 68 -2.1957781314849854 69 -2.1957781314849854
		 70 -2.1957781314849854 71 -2.1957781314849854 72 -2.1957781314849854 73 -2.1957781314849854
		 74 -2.1957781314849854 75 -2.1957781314849854 76 -2.1957781314849854 80 -1.1561151742935181
		 81 -1.1067240932124098 82 -1.0820692860143526 83 -1.0739038730392447 84 -1.0958940547477634
		 85 -1.2075129183710205 86 -1.3884668226334802 87 -1.5539565023171649 88 -1.4902022821291083
		 89 -0.69647454081462945 90 0.46019199008341488 91 1.0518914937973001 92 0.59333365391504866
		 93 -0.28556778077249756 94 -1.1436101169283039 95 -1.577189924577681 96 -1.6076259613037109
		 97 -1.6076259613037109 98 -1.6076259613037109 99 -1.6293468222622163 100 -1.7589097066482042
		 101 -1.9833591937167332 102 -2.1957781314849854 103 -2.5028792928518127 104 -2.8068253707016058
		 105 -2.93383989849869 106 -2.8676337018417444 107 -2.7237841496676403 108 -2.5366505404584063
		 109 -2.3556139949073622 110 -2.2259566004572284 111 -2.1957781314849854 112 -2.1957781314849854
		 113 -2.1957781314849854 114 -2.1957781314849854 115 -2.1957781314849854 116 -2.1957781314849854
		 117 -2.1957781314849854 118 -2.1957781314849854 119 -2.1957781314849854 120 -2.1957781314849854
		 121 -2.1957781314849854 122 -2.1957781314849854 123 -2.1957781314849854 127 0.92321085929870605
		 128 1.3613116709382966 129 1.707877700749769 130 1.9637095639428894 131 2.1327492516522351
		 132 2.2200482573594358 133 2.1512091278305077 134 1.6798354691712842 135 0.84059890441674823
		 136 -0.098822482656629379 137 -0.83797172465684533 138 -1.0729421377182007 139 -1.0729421377182007
		 140 -1.0729421377182007 141 -1.0729421377182007 142 -1.0729421377182007 143 -0.79279405645494216
		 144 -0.17161513780869297 145 0.4904952391643817 146 0.93373174405743831 147 0.95993983485702383
		 148 0.54805808679475454 149 -0.15709933236350845 150 -1.0022656649157047 151 -2.1056931469849616
		 152 -3.6066407944294601 153 -4.7206740379333505 154 -3.967721107941748 155 -2.7002180385565016
		 156 -2.1957781314849854 157 -2.1957781314849854 158 -2.1957781314849854 159 -2.1957781314849854
		 160 -2.1957781314849854 161 -2.1957781314849854 162 -2.1957781314849854 163 -2.1957781314849854
		 164 -2.1957781314849854 165 -2.1957781314849854 166 -2.1957781314849854 167 -2.1957781314849854
		 168 -2.1957781314849854 169 -2.1957781314849854 170 -2.1957781314849854 171 -2.1957781314849854
		 172 -2.1957781314849854 173 -2.1957781314849854 174 -2.1957781314849854 175 -2.1957781314849854;
createNode animCurveTA -n "J_clavicle_R_rotateZ";
	rename -uid "0BD91826-455D-3D19-816E-7D8ABD49DD1B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.8600000143051147 2 -1.8600000143051147
		 3 -1.8600000143051147 4 -1.8600000143051147 5 -1.900247788045077 6 -2.0664975059298558
		 7 -2.3081800850753451 8 -2.4838018512725801 9 -2.4664379001786942 10 -2.2384035250113707
		 11 -1.970988822632094 12 -1.8600000143051147 13 -1.8600000143051147 14 -1.8600000143051147
		 15 -1.8600000143051147 16 -1.8600000143051147 17 -1.8600000143051147 18 -1.8600000143051147
		 19 -1.8600000143051147 20 -1.8600000143051147 21 -1.8600000143051147 22 -1.8600000143051147
		 23 -1.8600000143051147 24 -1.8600000143051147 25 -1.8600000143051147 26 -1.8600000143051147
		 27 -1.8600000143051147 28 -1.8600000143051147 29 -1.8600000143051147 30 -1.8600000143051147
		 31 -1.8600000143051147 32 -1.8600000143051147 33 -1.8600000143051147 34 -1.8600000143051147
		 38 -1.8600000143051147 39 -1.8600000143051147 40 -1.8600000143051147 41 -1.8600000143051147
		 42 -1.8600000143051147 43 -1.8600000143051147 44 -1.8600000143051147 45 -1.8600000143051147
		 46 -1.8600000143051147 47 -1.8600000143051147 48 -1.8600000143051147 49 -1.8600000143051147
		 50 -1.8600000143051147 51 -1.8600000143051147 52 -1.8600000143051147 53 -1.8600000143051147
		 54 -1.916013534685765 55 -2.1828056267439169 56 -2.436619758605957 57 -2.3448719879688791
		 58 -2.1500617338159369 59 -1.9482715087961719 60 -1.8600000143051147 61 -1.8600000143051147
		 62 -1.8600000143051147 63 -1.8600000143051147 64 -1.8600000143051147 65 -1.8600000143051147
		 66 -1.8600000143051147 67 -1.8600000143051147 68 -1.8600000143051147 69 -1.8600000143051147
		 70 -1.8600000143051147 71 -1.8600000143051147 72 -1.8600000143051147 73 -1.8600000143051147
		 74 -1.8600000143051147 75 -1.8600000143051147 76 -1.8600000143051147 80 -1.8600000143051147
		 81 -1.8600000143051147 82 -1.8600000143051147 83 -1.8600000143051147 84 -1.8600000143051147
		 85 -1.8600000143051147 86 -1.8600000143051147 87 -1.8600000143051147 88 -2.0352606118775878
		 89 -3.2199380676055687 90 -4.9463195732820013 91 -5.8294601440429652 92 -5.1450400190736545
		 93 -3.8332364872097529 94 -2.5525663067121389 95 -1.9054272801196215 96 -1.8600000143051147
		 97 -1.8600000143051147 98 -1.8600000143051147 99 -1.8600000143051147 100 -1.8600000143051147
		 101 -1.8600000143051147 102 -1.8600000143051147 103 -2.2300918985945923 104 -2.8743664943967273
		 105 -3.1971942696978846 106 -3.07724402584561 107 -2.8166225391016111 108 -2.4775806252450563
		 109 -2.1495850607164915 110 -1.9146763181844559 111 -1.8600000143051147 112 -1.8600000143051147
		 113 -1.8600000143051147 114 -1.8600000143051147 115 -1.8600000143051147 116 -1.8600000143051147
		 117 -1.8600000143051147 118 -1.8600000143051147 119 -1.8600000143051147 120 -1.8600000143051147
		 121 -1.8600000143051147 122 -1.8600000143051147 123 -1.8600000143051147 127 -1.8600000143051147
		 128 -1.8600000143051147 129 -1.8600000143051147 130 -1.8600000143051147 131 -1.8600000143051147
		 132 -1.8600000143051147 133 -1.8600000143051147 134 -1.8600000143051147 135 -1.8600000143051147
		 136 -1.8600000143051147 137 -1.8600000143051147 138 -1.8600000143051147 139 -1.8600000143051147
		 140 -1.8600000143051147 141 -1.8600000143051147 142 -1.8600000143051147 143 -2.3826683551498773
		 144 -3.5415932267905057 145 -4.7768834545527294 146 -5.6038238243910667 147 -5.5716192700944145
		 148 -4.6030266381939455 149 -3.2666716058074945 150 -2.2530669528658125 151 -1.8600000143051147
		 152 -1.8600000143051147 153 -1.8600000143051147 154 -1.8600000143051147 155 -1.8600000143051147
		 156 -1.8600000143051147 157 -1.8600000143051147 158 -1.8600000143051147 159 -1.8600000143051147
		 160 -1.8600000143051147 161 -1.8600000143051147 162 -1.8600000143051147 163 -1.8600000143051147
		 164 -1.8600000143051147 165 -1.8600000143051147 166 -1.8600000143051147 167 -1.8600000143051147
		 168 -1.8600000143051147 169 -1.8600000143051147 170 -1.8600000143051147 171 -1.8600000143051147
		 172 -1.8600000143051147 173 -1.8600000143051147 174 -1.8600000143051147 175 -1.8600000143051147;
createNode animCurveTA -n "J_elbowCushion_L_rotateX";
	rename -uid "BFE7ECD1-4F77-6FB6-03DB-818D0FB70C59";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -24.711162567138672 2 -25.943167070401767
		 3 -26.049459228792923 4 -24.714123357995003 5 -24.070716857910156 6 -24.070716857910156
		 7 -24.070716857910156 8 -24.070716857910156 9 -24.070716857910156 10 -24.070716857910156
		 11 -24.070716857910156 12 -24.249292939998703 13 -26.693890899249435 14 -28.803437062750053
		 15 -29.037580490112305 16 -28.870999055363697 17 -27.805955865762659 18 -27.308831920623831
		 19 -29.57941352926952 20 -32.728121702575365 21 -34.864284727349542 22 -35.119139310460511
		 23 -34.344656370124035 24 -34.074481964111328 25 -34.074481964111328 26 -34.074481964111328
		 27 -34.074481964111328 28 -34.074481964111328 29 -34.074481964111328 30 -34.074481964111328
		 31 -34.074481964111328 32 -34.074481964111328 33 -34.074481964111328 34 -34.074481964111328
		 38 -26.509120941162109 39 -26.310490271123903 40 -25.788499587704546 41 -24.994990005493193
		 42 -24.290982172012313 43 -24.070716857910156 44 -24.070716857910156 45 -24.070716857910156
		 46 -24.070716857910156 47 -24.397991867065418 48 -25.556495857438261 49 -26.351007307222893
		 50 -26.428983688354492 51 -26.428983688354492 52 -26.428983688354492 53 -26.428983688354492
		 54 -26.427539600041452 55 -26.502592133181448 56 -27.098882675170898 57 -31.704882688717213
		 58 -38.295473461054065 59 -44.546643186248296 60 -48.637931122131157 61 -51.266813493728634
		 62 -51.434609228380694 63 -46.292817577046101 64 -39.726871317333348 65 -35.060353758845935
		 66 -34.074481964111328 67 -34.074481964111328 68 -34.074481964111328 69 -34.074481964111328
		 70 -34.074481964111328 71 -34.074481964111328 72 -34.074481964111328 73 -34.074481964111328
		 74 -34.074481964111328 75 -34.074481964111328 76 -34.074481964111328 80 -40.674224853515625
		 81 -37.209431852801139 82 -31.428482262900918 83 -26.038940614932162 84 -24.070716857910156
		 85 -24.070716857910156 86 -24.070716857910156 87 -24.070716857910156 88 -24.070716857910156
		 89 -24.070716857910156 90 -24.070716857910156 91 -24.070716857910156 92 -24.070716857910156
		 93 -24.070716857910156 94 -24.070716857910156 95 -24.070716857910156 96 -23.550375627587421
		 97 -22.3160857558251 98 -21.186221986394358 99 -21.07692726467419 100 -21.649847585360352
		 101 -16.656055950323633 102 -8.5486850738525391 103 -8.5486850738525391 104 -8.5486850738525391
		 105 -9.0891952708607491 106 -15.618910544727676 107 -25.128575448816353 108 -32.992678105219689
		 109 -37.489122027247902 110 -38.879420476225761 111 -38.956413269042969 112 -38.956413269042969
		 113 -38.956413269042969 114 -38.956413269042969 115 -38.956413269042969 116 -38.956413269042969
		 117 -38.956413269042969 118 -38.956413269042969 119 -38.956413269042969 120 -38.956413269042969
		 121 -38.956413269042969 122 -38.956413269042969 123 -38.956413269042969 127 -5.9717402458190927
		 128 -11.022804469796844 129 -15.890187695550818 130 -19.73483369347996 131 -22.330673582125755
		 132 -23.701906533362905 133 -23.985175623289585 134 -23.536089472660386 135 -22.71578451734419
		 136 -21.76337501471389 137 -20.985492138400375 138 -20.959675030634472 139 -22.523602778570993
		 140 -24.647118499755891 141 -25.997888972386228 142 -26.419350880144407 143 -26.428983688354492
		 144 -26.428983688354492 145 -26.428983688354492 146 -26.428983688354492 147 -26.428983688354492
		 148 -26.428983688354492 149 -26.428983688354492 150 -26.428983688354492 151 -26.401749631030214
		 152 -26.448298925318692 153 -27.098882675170898 154 -35.141368524820251 155 -44.840714235195676
		 156 -48.341633464049316 157 -48.433645777520681 158 -48.037070437207518 159 -46.580212482992451
		 160 -44.025832557564691 161 -41.239928468538835 162 -39.2948191477847 163 -38.956413269042969
		 164 -38.956413269042969 165 -38.956413269042969 166 -38.956413269042969 167 -38.956413269042969
		 168 -38.956413269042969 169 -38.956413269042969 170 -38.956413269042969 171 -38.956413269042969
		 172 -38.956413269042969 173 -38.956413269042969 174 -38.956413269042969 175 -38.956413269042969;
createNode animCurveTA -n "J_elbowCushion_L_rotateY";
	rename -uid "8A6B1498-4777-8BE2-8DFE-7AAA3B7B52C9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -10.620835304260254 2 -11.079605276016963
		 3 -11.118484834619915 4 -10.621474377160565 5 -10.379952430725098 6 -10.379952430725098
		 7 -10.379952430725098 8 -10.379952430725098 9 -10.379952430725098 10 -10.379952430725098
		 11 -10.379952430725098 12 -10.446510158210398 13 -11.355122389282482 14 -12.121629109606451
		 15 -12.205514907836914 16 -12.14576813240684 17 -11.761505218243109 18 -11.580783363342304
		 19 -12.397103851982516 20 -13.497988070336735 21 -14.222598611001246 22 -14.307994765027443
		 23 -14.048522408316733 24 -13.957427024841309 25 -13.957427024841309 26 -13.957427024841309
		 27 -13.957427024841309 28 -13.957427024841309 29 -13.957427024841309 30 -13.957427024841309
		 31 -13.957427024841309 32 -13.957427024841309 33 -13.957427024841309 34 -13.957427024841309
		 38 -11.288361549377441 39 -11.215231712077749 40 -11.022261894910519 41 -10.726878871917735
		 42 -10.462925831794733 43 -10.379952430725098 44 -10.379952430725098 45 -10.379952430725098
		 46 -10.379952430725098 47 -10.50297901153564 48 -10.935699734695103 49 -11.230114014603647
		 50 -11.258881568908691 51 -11.258881568908691 52 -11.258881568908691 53 -11.258881568908691
		 54 -11.258350179983646 55 -11.285865925316916 56 -11.504537582397461 57 -13.136608916168395
		 58 -15.33111118511286 59 -17.247974877211576 60 -18.389897658922255 61 -19.057504887211078
		 62 -19.101275397252067 63 -17.73904525647367 64 -15.794442198404319 65 -14.287497498368706
		 66 -13.957427024841309 67 -13.957427024841309 68 -13.957427024841309 69 -13.957427024841309
		 70 -13.957427024841309 71 -13.957427024841309 72 -13.957427024841309 73 -13.957427024841309
		 74 -13.957427024841309 75 -13.957427024841309 76 -13.957427024841309 80 -16.095176696777344
		 81 -14.993234932693841 82 -13.042586713152279 83 -11.112337213081537 84 -10.379952430725098
		 85 -10.379952430725098 86 -10.379952430725098 87 -10.379952430725098 88 -10.379952430725098
		 89 -10.379952430725098 90 -10.379952430725098 91 -10.379952430725098 92 -10.379952430725098
		 93 -10.379952430725098 94 -10.379952430725098 95 -10.379952430725098 96 -10.182968907177845
		 97 -9.7112604200840202 98 -9.2744703980659988 99 -9.2310202272538469 100 -9.4475186739325263
		 101 -7.4517438917500165 102 -4.0094156265258798 103 -4.0094156265258798 104 -4.0094156265258798
		 105 -4.2465123963021796 106 -7.0246187466468735 107 -10.767319986355963 108 -13.582385519519955
		 109 -15.08581512441439 110 -15.532501523616359 111 -15.556964874267576 112 -15.556964874267576
		 113 -15.556964874267576 114 -15.556964874267576 115 -15.556964874267576 116 -15.556964874267576
		 117 -15.556964874267576 118 -15.556964874267576 119 -15.556964874267576 120 -15.556964874267576
		 121 -15.556964874267576 122 -15.556964874267576 123 -15.556964874267576 127 -2.8427996635437012
		 128 -5.0976974076104593 129 -7.1545122126412402 130 -8.7046413715538353 131 -9.7166451156387019
		 132 -10.240403317547168 133 -10.347629762162159 134 -10.177438780362907 135 -9.8646428619294841
		 136 -9.4982776345185087 137 -9.196373578255276 138 -9.1859649905874452 139 -9.789428490400315
		 140 -10.595521583557142 141 -11.09960071076342 142 -11.255331736859826 143 -11.258881568908691
		 144 -11.258881568908691 145 -11.258881568908691 146 -11.258881568908691 147 -11.258881568908691
		 148 -11.258881568908691 149 -11.258881568908691 150 -11.258881568908691 151 -11.248853629009657
		 152 -11.265839119525186 153 -11.504537582397461 154 -14.28871140199279 155 -17.330112737190213
		 156 -18.313249570881432 157 -18.337732694767773 158 -18.231575075116286 159 -17.832883650956504
		 160 -17.103437483497217 161 -16.268028901328858 162 -15.663995213388588 163 -15.556964874267576
		 164 -15.556964874267576 165 -15.556964874267576 166 -15.556964874267576 167 -15.556964874267576
		 168 -15.556964874267576 169 -15.556964874267576 170 -15.556964874267576 171 -15.556964874267576
		 172 -15.556964874267576 173 -15.556964874267576 174 -15.556964874267576 175 -15.556964874267576;
createNode animCurveTA -n "J_elbowCushion_L_rotateZ";
	rename -uid "82381BF4-4EC5-4226-D560-2083B386040F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -9.4388427734375 2 -10.053916732165279
		 3 -10.108899479734632 4 -9.4415397682720972 5 -9.1254720687866229 6 -9.1254720687866229
		 7 -9.1254720687866229 8 -9.1254720687866229 9 -9.1254720687866229 10 -9.1254720687866229
		 11 -9.1254720687866229 12 -9.2144746215295008 13 -10.439932055592511 14 -11.546677248619039
		 15 -11.67304515838623 16 -11.583340870167531 17 -11.016615529089552 18 -10.756099256515531
		 19 -11.973272313796729 20 -13.759494355930762 21 -15.046616028098413 22 -15.203933891995014
		 23 -14.72573178763292 24 -14.561017990112303 25 -14.561017990112303 26 -14.561017990112303
		 27 -14.561017990112303 28 -14.561017990112303 29 -14.561017990112303 30 -14.561017990112303
		 31 -14.561017990112303 32 -14.561017990112303 33 -14.561017990112303 34 -14.561017990112303
		 38 -10.341914176940918 39 -10.240457291341963 40 -9.9760214680279251 41 -9.5795880508422986
		 42 -9.2329143881797702 43 -9.1254720687866229 44 -9.1254720687866229 45 -9.1254720687866229
		 46 -9.1254720687866229 47 -9.285785369873043 48 -9.8606537885471273 49 -10.261250717265257
		 50 -10.30091381072998 51 -10.30091381072998 52 -10.30091381072998 53 -10.30091381072998
		 54 -10.300175461752884 55 -10.338839288774809 56 -10.645852088928223 57 -13.192190562681422
		 58 -17.32242281480729 59 -21.887893846740692 60 -25.355328050261519 61 -27.868596892570956
		 62 -28.024228541769954 63 -23.351999048461987 64 -18.268389984770877 65 -15.170562171571062
		 66 -14.561017990112303 67 -14.561017990112303 68 -14.561017990112303 69 -14.561017990112303
		 70 -14.561017990112303 71 -14.561017990112303 72 -14.561017990112303 73 -14.561017990112303
		 74 -14.561017990112303 75 -14.561017990112303 76 -14.561017990112303 80 -18.916721343994141
		 81 -16.550593648263682 82 -13.024750222836232 83 -10.109715931156012 84 -9.1254720687866229
		 85 -9.1254720687866229 86 -9.1254720687866229 87 -9.1254720687866229 88 -9.1254720687866229
		 89 -9.1254720687866229 90 -9.1254720687866229 91 -9.1254720687866229 92 -9.1254720687866229
		 93 -9.1254720687866229 94 -9.1254720687866229 95 -9.1254720687866229 96 -8.874158671040103
		 97 -8.2891816271912742 98 -7.7658550464802909 99 -7.718062725868359 100 -7.9946810881398784
		 101 -5.8217313751719812 102 -2.6949286460876465 103 -2.6949286460876465 104 -2.6949286460876465
		 105 -2.8899638708589883 106 -5.3984677277995585 107 -9.6722756615350178 108 -13.936795258659084
		 109 -16.727776284671936 110 -17.658770929693357 111 -17.711410522460938 112 -17.711410522460938
		 113 -17.711410522460938 114 -17.711410522460938 115 -17.711410522460938 116 -17.711410522460938
		 117 -17.711410522460938 118 -17.711410522460938 119 -17.711410522460938 120 -17.711410522460938
		 121 -17.711410522460938 122 -17.711410522460938 123 -17.711410522460938 127 -1.8223172426223755
		 128 -3.5826991557763956 129 -5.4748516446829045 130 -7.1139556549195326 131 -8.2965816144351603
		 132 -8.9471680318092766 133 -9.0840036063778165 134 -8.867569562639499 135 -8.4770670545393205
		 136 -8.0315414789915351 137 -7.6740607301252233 138 -7.6631045371095121 139 -8.3903351128101367
		 140 -9.410722129821794 141 -10.082281639219151 142 -10.296002850860157 143 -10.30091381072998
		 144 -10.30091381072998 145 -10.30091381072998 146 -10.30091381072998 147 -10.30091381072998
		 148 -10.30091381072998 149 -10.30091381072998 150 -10.30091381072998 151 -10.287006917503819
		 152 -10.311214677310318 153 -10.645852088928223 154 -15.317046907476588 155 -22.136519850500726
		 156 -25.078024660648943 157 -25.161204028447472 158 -24.80544958858669 159 -23.536365513189285
		 160 -21.443305495344866 161 -19.331817585205581 162 -17.944771445154338 163 -17.711410522460938
		 164 -17.711410522460938 165 -17.711410522460938 166 -17.711410522460938 167 -17.711410522460938
		 168 -17.711410522460938 169 -17.711410522460938 170 -17.711410522460938 171 -17.711410522460938
		 172 -17.711410522460938 173 -17.711410522460938 174 -17.711410522460938 175 -17.711410522460938;
createNode animCurveTA -n "J_elbowCushion_R_rotateX";
	rename -uid "B1CAF04E-41B7-5DF5-2069-9FBC44610C95";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -24.711162567138672 2 -26.914214143714137
		 3 -30.978445146551046 4 -33.764988110539079 5 -34.076857545948336 6 -33.064630254507058
		 7 -29.997715021754665 8 -25.773078887939551 9 -23.994768184759181 10 -25.003202996815158
		 11 -26.926836522663542 12 -29.056119243203451 13 -33.743954311779476 14 -37.840466199096362
		 15 -38.956413269042969 16 -38.956413269042969 17 -38.956413269042969 18 -38.956413269042969
		 19 -38.956413269042969 20 -38.956413269042969 21 -38.956413269042969 22 -38.956413269042969
		 23 -38.956413269042969 24 -38.956413269042969 25 -38.956413269042969 26 -38.956413269042969
		 27 -38.956413269042969 28 -38.956413269042969 29 -38.956413269042969 30 -38.956413269042969
		 31 -38.956413269042969 32 -38.956413269042969 33 -38.956413269042969 34 -38.956413269042969
		 38 -24.711162567138672 39 -23.594659917265378 40 -22.541819797966767 41 -21.650647277832054
		 42 -21.054202035586023 43 -21.591517482880082 44 -24.583608555508217 45 -28.903608451272294
		 46 -32.608824051360592 47 -35.349472351074184 48 -38.250232916734653 49 -39.91476369470476
		 50 -40.044705612818447 51 -39.108609063805261 52 -36.443180454137497 53 -33.323981590270911
		 54 -32.128309188395022 55 -32.744128758946154 56 -29.037580490112305 57 -29.790998143757299
		 58 -28.965467279508704 59 -24.569197540793905 60 -21.203740156146161 61 -23.212054091239452
		 62 -27.523419225634324 63 -32.338645712329196 64 -36.345494673957496 65 -38.542949587739272
		 66 -38.956413269042969 67 -38.956413269042969 68 -38.956413269042969 69 -38.956413269042969
		 70 -38.956413269042969 71 -38.956413269042969 72 -38.956413269042969 73 -38.956413269042969
		 74 -38.956413269042969 75 -38.956413269042969 76 -38.956413269042969 80 -40.674224853515625
		 81 -39.621391792235663 82 -37.449589269672131 83 -35.181794491592683 84 -34.698849845964084
		 85 -36.497823668483122 86 -39.291980617143643 87 -41.639682720729269 88 -41.628819616695729
		 89 -36.245938765107546 90 -26.850552455968469 91 -21.023772907257108 92 -26.003821190318291
		 93 -33.748026024665378 94 -39.695895309321862 95 -42.18591928790547 96 -41.973887857709592
		 97 -41.109836401825895 98 -40.346034835131 99 -40.148339371791515 100 -40.438549465987172
		 101 -39.744117949122469 102 -38.956413269042969 103 -43.660958961136565 104 -48.073567524008254
		 105 -48.334438802028188 106 -48.409519831453053 107 -47.813053165244405 108 -45.648374452453083
		 109 -42.462267387156643 110 -39.66641774422785 111 -38.956413269042969 112 -38.956413269042969
		 113 -38.956413269042969 114 -38.956413269042969 115 -38.956413269042969 116 -38.956413269042969
		 117 -38.956413269042969 118 -38.956413269042969 119 -38.956413269042969 120 -38.956413269042969
		 121 -38.956413269042969 122 -38.956413269042969 123 -38.956413269042969 127 -24.711162567138672
		 128 -21.637218072219916 129 -18.860380118326177 130 -16.49722835609705 131 -14.702654331300074
		 132 -13.660404091314401 133 -14.18482642866315 134 -17.905676056089998 135 -23.285089732554358
		 136 -28.018226466519216 137 -31.026687935870513 138 -31.858346939086914 139 -31.858346939086914
		 140 -31.858346939086914 141 -31.858346939086914 142 -31.858346939086914 143 -32.481265929358344
		 144 -31.197049684803236 145 -25.830215237468206 146 -19.665531052986037 147 -18.572401187470089
		 148 -23.236412913814174 149 -29.907040772873462 150 -36.2432803610197 151 -40.442316463087742
		 152 -40.341575770303429 153 -34.074481964111328 154 -36.573710482285826 155 -38.850231664910638
		 156 -38.956413269042969 157 -38.956413269042969 158 -38.956413269042969 159 -38.956413269042969
		 160 -38.956413269042969 161 -38.956413269042969 162 -38.956413269042969 163 -38.956413269042969
		 164 -38.956413269042969 165 -38.956413269042969 166 -38.956413269042969 167 -38.956413269042969
		 168 -38.956413269042969 169 -38.956413269042969 170 -38.956413269042969 171 -38.956413269042969
		 172 -38.956413269042969 173 -38.956413269042969 174 -38.956413269042969 175 -38.956413269042969;
createNode animCurveTA -n "J_elbowCushion_R_rotateY";
	rename -uid "D90F9F0C-48F0-0591-ACFB-F5955B774B9D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 10.620835304260254 2 11.435236301629729
		 3 12.889633976766081 4 13.852334796615205 5 13.958138955124781 6 13.613976770937438
		 7 12.545113425699242 8 11.013518249511755 9 10.351270547864795 10 10.729605072507654
		 11 11.44145559737472 12 12.209330493583996 13 13.841330980845832 14 15.199990596683655
		 15 15.556964874267576 16 15.556964874267576 17 15.556964874267576 18 15.556964874267576
		 19 15.556964874267576 20 15.556964874267576 21 15.556964874267576 22 15.556964874267576
		 23 15.556964874267576 24 15.556964874267576 25 15.556964874267576 26 15.556964874267576
		 27 15.556964874267576 28 15.556964874267576 29 15.556964874267576 30 15.556964874267576
		 31 15.556964874267576 32 15.556964874267576 33 15.556964874267576 34 15.556964874267576
		 38 10.620835304260254 39 10.199771043376044 40 9.7981149863369659 41 9.45468967437745
		 42 9.2231162645022007 43 9.4310388254770849 44 10.569327986795042 45 12.157103673610537
		 46 13.45645233941034 47 14.382019729614242 48 15.328941949146133 49 15.858608267268346
		 50 15.899502221391332 51 15.603957409357506 52 14.742347356501121 53 13.701579647064182
		 54 13.291849707253087 55 13.500804681422728 56 12.205514907836914 57 12.473913103977035
		 58 12.177420569877198 59 10.56226020567264 60 9.2812188339995778 61 10.051348726009833
		 62 11.658671965761235 63 13.360352904836667 64 14.712482197819881 65 15.425257423009198
		 66 15.556964874267576 67 15.556964874267576 68 15.556964874267576 69 15.556964874267576
		 70 15.556964874267576 71 15.556964874267576 72 15.556964874267576 73 15.556964874267576
		 74 15.556964874267576 75 15.556964874267576 76 15.556964874267576 80 16.095176696777344
		 81 15.76647593285557 82 15.072700963667462 83 14.328427103173963 84 14.167123487868276
		 85 14.761674146049673 86 15.661140802338407 87 16.391602466738956 88 16.385166407480554
		 89 14.658502590262216 90 11.393324292296816 91 9.2102803707122902 92 11.085017216637835
		 93 13.827950348473808 94 15.782506136871561 95 16.556865603342366 96 16.493188861535511
		 97 16.229328992820932 98 15.993350505935906 99 15.931746307535237 100 16.021965315832578
		 101 15.805268886713751 102 15.556964874267576 103 16.984699565342517 104 18.23919856945513
		 105 18.311332531802506 106 18.331319776279589 107 18.170897286630002 108 17.570415272037998
		 109 16.638410492326145 110 15.780694957087649 111 15.556964874267576 112 15.556964874267576
		 113 15.556964874267576 114 15.556964874267576 115 15.556964874267576 116 15.556964874267576
		 117 15.556964874267576 118 15.556964874267576 119 15.556964874267576 120 15.556964874267576
		 121 15.556964874267576 122 15.556964874267576 123 15.556964874267576 127 10.620835304260254
		 128 9.4495363384753404 129 8.3581943135186183 130 7.4036600228181229 131 6.6627871452845442
		 132 6.2261181226997184 133 6.4441367279611423 134 7.9646831515695533 135 10.072553322133917
		 136 11.835335321800947 137 12.909297316907617 138 13.199015617370605 139 13.199015617370605
		 140 13.199015617370605 141 13.199015617370605 142 13.199015617370605 143 13.414148179803579
		 144 12.963085061550048 145 11.017607499931108 146 8.6695095170961611 147 8.2385759536777705
		 148 10.042105906136293 149 12.490088274943563 150 14.662432335667424 151 16.022351664282041
		 152 15.976283443876648 153 13.957427024841309 154 14.785912801543828 155 15.523013801678518
		 156 15.556964874267576 157 15.556964874267576 158 15.556964874267576 159 15.556964874267576
		 160 15.556964874267576 161 15.556964874267576 162 15.556964874267576 163 15.556964874267576
		 164 15.556964874267576 165 15.556964874267576 166 15.556964874267576 167 15.556964874267576
		 168 15.556964874267576 169 15.556964874267576 170 15.556964874267576 171 15.556964874267576
		 172 15.556964874267576 173 15.556964874267576 174 15.556964874267576 175 15.556964874267576;
createNode animCurveTA -n "J_elbowCushion_R_rotateZ";
	rename -uid "17C55F2B-4242-38E1-EF7E-7C97E6B22B96";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 9.4388427734375 2 10.555454877035965 3 12.756085509998522
		 4 14.374957870266483 5 14.562782355495447 6 13.955803201624315 7 12.20468953906844
		 8 9.9764676895142088 9 9.0886127810749873 10 9.5845654792522161 11 10.557232593902121
		 12 11.692064032686041 13 14.376463423660763 14 16.957972484695663 15 17.711410522460938
		 16 17.711410522460938 17 17.711410522460938 18 17.711410522460938 19 17.711410522460938
		 20 17.711410522460938 21 17.711410522460938 22 17.711410522460938 23 17.711410522460938
		 24 17.711410522460938 25 17.711410522460938 26 17.711410522460938 27 17.711410522460938
		 28 17.711410522460938 29 17.711410522460938 30 17.711410522460938 31 17.711410522460938
		 32 17.711410522460938 33 17.711410522460938 34 17.711410522460938 38 9.4388427734375
		 39 8.8954487255389996 40 8.3947289451936538 41 7.9793472099304301 42 7.7054577805201161
		 43 7.9538368533274237 44 9.3855390427306755 45 11.601946608407125 46 13.691339264784075
		 47 15.357776489257789 48 17.242991745535207 49 18.378201848015468 50 18.468626236529612
		 51 17.820913904776315 52 16.055720905012091 53 14.113293762206981 54 13.407400357804267
		 55 13.777682932264897 56 11.67304515838623 57 12.08435945483455 58 11.641013022207021
		 59 9.3834005435266281 60 7.774025206039159 61 8.7196384003211005 62 10.868834649989376
		 63 13.543774487610854 64 15.984715631239185 65 17.430063909815303 66 17.711410522460938
		 67 17.711410522460938 68 17.711410522460938 69 17.711410522460938 70 17.711410522460938
		 71 17.711410522460938 72 17.711410522460938 73 17.711410522460938 74 17.711410522460938
		 75 17.711410522460938 76 17.711410522460938 80 18.916721343994141 81 18.173220507561709
		 82 16.702829044955124 83 15.24466461377482 84 14.944656228055761 85 16.085772527376786
		 86 17.950651826765249 87 19.619177163960977 88 19.624235635914012 89 16.00173343443274
		 90 10.578431094680445 91 7.693943548202526 92 10.13307997366239 93 14.430528333085062
		 94 18.254956979275647 95 20.026891198379698 96 19.866635439549974 97 19.23196942919779
		 98 18.682352214733765 99 18.542263867488526 100 18.748785025562576 101 18.257953412873398
		 102 17.711410522460938 103 21.20704546251109 104 24.847501303526869 105 25.071532987696784
		 106 25.139367276804787 107 24.607579056305944 108 22.757059903129427 109 20.241917518752008
		 110 18.204386675312428 111 17.711410522460938 112 17.711410522460938 113 17.711410522460938
		 114 17.711410522460938 115 17.711410522460938 116 17.711410522460938 117 17.711410522460938
		 118 17.711410522460938 119 17.711410522460938 120 17.711410522460938 121 17.711410522460938
		 122 17.711410522460938 123 17.711410522460938 127 9.4388427734375 128 7.9730459419927486
		 129 6.7281162060060904 130 5.7245593165337754 131 4.9946176680841186 132 4.5828438492644432
		 133 4.7932073384513201 134 6.3391913738770356 135 8.7706885143791506 136 11.137407120295792
		 137 12.774150455411595 138 13.249141693115236 139 13.249141693115236 140 13.249141693115236
		 141 13.249141693115236 142 13.249141693115236 143 13.611153885228294 144 12.889248562605868
		 145 10.050877835862861 146 7.1002027558447427 147 6.6129778775852213 148 8.7781659943620962
		 149 12.227775845500855 150 15.982378092728014 151 18.754720398005212 152 18.74174960402237
		 153 14.561017990112303 154 16.137180251663153 155 17.639663682405658 156 17.711410522460938
		 157 17.711410522460938 158 17.711410522460938 159 17.711410522460938 160 17.711410522460938
		 161 17.711410522460938 162 17.711410522460938 163 17.711410522460938 164 17.711410522460938
		 165 17.711410522460938 166 17.711410522460938 167 17.711410522460938 168 17.711410522460938
		 169 17.711410522460938 170 17.711410522460938 171 17.711410522460938 172 17.711410522460938
		 173 17.711410522460938 174 17.711410522460938 175 17.711410522460938;
createNode animCurveTA -n "J_elbow_L_rotateX";
	rename -uid "83E77FD7-4375-086D-A0D8-EDA0902638F7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -48.987949371337891 2 -51.759081344963427
		 3 -52.805962049977502 4 -51.326926306513442 5 -51.372568447620893 6 -52.575475051328155
		 7 -53.407912249459208 8 -53.705005645751953 9 -53.407912249459208 10 -52.575475051328155
		 11 -51.3725684476209 12 -50.395981396595516 13 -54.105062206411219 14 -57.537970589043013
		 15 -57.716358184814446 16 -57.559119068970375 17 -55.922053176641931 18 -55.715227287292585
		 19 -61.300500535776962 20 -68.792068439791592 21 -74.197980902613367 22 -75.526951926034627
		 23 -74.434638877298681 24 -74.0543212890625 25 -73.87339915142023 26 -73.352454618419429
		 27 -72.5543212890625 28 -71.575265822063287 29 -70.533376756061713 30 -69.5543212890625
		 31 -68.756187959705571 32 -68.23524342670477 33 -68.0543212890625 34 -68.0543212890625
		 38 -52.60133361816407 39 -52.382183582334171 40 -51.852916359754346 41 -51.057429885864309
		 42 -50.625139539112212 43 -51.225950178752747 44 -52.205005645751953 45 -53.003138975108882
		 46 -53.524083508109676 47 -54.360691986083957 48 -56.50446713458043 49 -57.581053399810465
		 50 -56.939888000488281 51 -55.960832533489075 52 -54.918943467487495 53 -53.939888000488281
		 54 -53.138845742915443 55 -52.769248400622402 56 -53.790679931640632 57 -63.347302761274527
		 58 -77.598255988774582 59 -91.907172246424437 60 -102.11201942980784 61 -109.3285057103765
		 62 -110.67920105260737 63 -99.535535171978708 64 -85.633404934014237 65 -76.067592663108741
		 66 -74.013405199270665 67 -73.69274254268197 68 -73.086166003939724 69 -72.259407563021412
		 70 -71.302059325479505 71 -70.317864827640108 72 -69.413476814695215 73 -68.686899760873317
		 74 -68.2168695639606 75 -68.0543212890625 76 -68.0543212890625 80 -82.016502380371094
		 81 -74.746165765553386 82 -63.086348364314823 83 -52.693855233726083 84 -49.458760606746296
		 85 -50.278061130932095 86 -51.131950160571805 87 -51.951250684757611 88 -52.669587847587806
		 89 -53.228766244245506 90 -53.583484566595445 91 -53.705005645751953 92 -53.583484566595445
		 93 -53.228766244245506 94 -52.669587847587806 95 -51.951250684757618 96 -50.091147174225625
		 97 -46.773360382238842 98 -43.703698473703319 99 -42.768777642916881 100 -43.354540904435176
		 101 -33.093694027675674 102 -16.966724395751957 103 -17.113554846866492 104 -17.53967341262711
		 105 -19.269956543177106 106 -32.996955018654454 107 -52.83965727142904 108 -69.75847064102993
		 109 -79.974158156882424 110 -83.588990224547103 111 -84.17939482964718 112 -84.326225280761719
		 113 -84.17939482964718 114 -83.753276263886562 115 -83.089581037639135 116 -82.253276263886562
		 117 -81.326225280761719 118 -80.399174297636876 119 -79.562869523884316 120 -78.899174297636876
		 121 -78.473055731876272 122 -78.326225280761719 123 -78.326225280761719 127 -11.873164176940918
		 128 -21.936380531880779 129 -31.798856074577373 130 -39.82126584522927 131 -45.525457139192447
		 132 -48.903406199061692 133 -50.172222772054205 134 -49.997382451152205 135 -49.061343262024764
		 136 -47.803012624091643 137 -46.796141731248909 138 -47.155938871655437 139 -50.528578357033886
		 140 -54.861217926025461 141 -57.485246959845966 142 -58.07685904076574 143 -57.68542024500158
		 144 -57.144082240681747 145 -56.50370266161589 146 -55.801498041254249 147 -55.078277959722314
		 148 -54.376073339360673 149 -53.735693760294815 150 -53.194355755974989 151 -52.728668141289425
		 152 -52.566203437504427 153 -53.790679931640632 154 -70.482484094214101 155 -91.73672905861919
		 156 -100.281033797858 157 -101.26925142826994 158 -101.22219100186548 159 -98.77215622278959
		 160 -93.862085919380206 161 -88.445871407542171 162 -84.752802446227051 163 -84.29271775943711
		 164 -84.29271775943711 165 -84.029131884468981 166 -83.525380896251193 167 -82.826225280761719
		 168 -81.993788082630658 169 -81.102035000002445 170 -80.230202207662529 171 -79.455755875185531
		 172 -78.84750895781373 173 -78.459506863403291 174 -78.326225280761719 175 -78.326225280761719;
createNode animCurveTA -n "J_elbow_L_rotateY";
	rename -uid "DC6FBABB-4AE5-367F-2062-029150164D79";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -24.172771453857422 2 -25.393570019520872
		 3 -25.499385003586159 4 -24.175998577723671 5 -23.539712905883789 6 -23.539712905883789
		 7 -23.539712905883789 8 -23.539712905883789 9 -23.539712905883789 10 -23.539712905883789
		 11 -23.539712905883789 12 -23.716631229882374 13 -26.14041691184039 14 -28.245122196557567
		 15 -28.479743957519531 16 -28.312881620441175 17 -27.248026716913486 18 -26.7521362304688
		 19 -29.025043069873512 20 -32.207592495859885 21 -34.391994976090707 22 -34.653934277946448
		 23 -33.857884001569687 24 -33.580944061279297 25 -33.580944061279297 26 -33.580944061279297
		 27 -33.580944061279297 28 -33.580944061279297 29 -33.580944061279297 30 -33.580944061279297
		 31 -33.580944061279297 32 -33.580944061279297 33 -33.580944061279297 34 -33.580944061279297
		 38 -25.955772399902347 39 -25.758358829637775 40 -25.240138354330657 41 -24.453777008056669
		 42 -23.75735815906523 43 -23.539712905883789 44 -23.539712905883789 45 -23.539712905883789
		 46 -23.539712905883789 47 -23.8632558441162 48 -25.010361535023669 49 -25.798652038107097
		 50 -25.876108169555664 51 -25.876108169555664 52 -25.876108169555664 53 -25.876108169555664
		 54 -25.874672604217011 55 -25.949353127888287 56 -26.542646408081055 57 -31.178086982821373
		 58 -37.978188898320376 59 -44.680303416301022 60 -49.269550923065346 61 -52.344834861833213
		 62 -52.538927712018804 63 -46.632204019970168 64 -39.472981263885963 65 -34.594566790789898
		 66 -33.580944061279297 67 -33.580944061279297 68 -33.580944061279297 69 -33.580944061279297
		 70 -33.580944061279297 71 -33.580944061279297 72 -33.580944061279297 73 -33.580944061279297
		 74 -33.580944061279297 75 -33.580944061279297 76 -33.580944061279297 80 -40.470485687255866
		 81 -36.823025862172976 82 -30.894534772055504 83 -25.49050632404624 84 -23.539712905883789
		 85 -23.539712905883789 86 -23.539712905883789 87 -23.539712905883789 88 -23.539712905883789
		 89 -23.539712905883789 90 -23.539712905883789 91 -23.539712905883789 92 -23.539712905883789
		 93 -23.539712905883789 94 -23.539712905883789 95 -23.539712905883789 96 -23.026134424785344
		 97 -21.810340459857724 98 -20.699914334605349 99 -20.593041961287163 100 -21.158006920879526
		 101 -16.269896180572857 102 -8.3721151351928711 103 -8.3721151351928711 104 -8.3721151351928711
		 105 -8.8984155945206833 106 -15.259240225315235 107 -24.593040713907126 108 -32.484067053521571
		 109 -37.112260191664362 110 -38.568476509658652 111 -38.649543762207031 112 -38.649543762207031
		 113 -38.649543762207031 114 -38.649543762207031 115 -38.649543762207031 116 -38.649543762207031
		 117 -38.649543762207031 118 -38.649543762207031 119 -38.649543762207031 120 -38.649543762207031
		 121 -38.649543762207031 122 -38.649543762207031 123 -38.649543762207031 127 -5.8587322235107422
		 128 -10.781341802012937 129 -15.521366646787889 130 -19.27724729812871 131 -21.824820748925287
		 132 -23.175656779738507 133 -23.455248269921256 134 -23.012105313670862 135 -22.203725046410877
		 136 -21.266818551676671 137 -20.502866779322527 138 -20.477680203801061 139 -22.015339173589435
		 140 -24.110235366821321 141 -25.448060927211039 142 -25.866536765049919 143 -25.876108169555664
		 144 -25.876108169555664 145 -25.876108169555664 146 -25.876108169555664 147 -25.876108169555664
		 148 -25.876108169555664 149 -25.876108169555664 150 -25.876108169555664 151 -25.849041636509956
		 152 -25.895420945461112 153 -26.542646408081055 154 -34.713337333978863 155 -45.00964207584375
		 156 -48.925635584171125 157 -49.03112052525794 158 -48.577698572398859 159 -46.928717690260193
		 160 -44.095116044793819 161 -41.077526814305095 162 -39.00663356980175 163 -38.649543762207031
		 164 -38.649543762207031 165 -38.649543762207031 166 -38.649543762207031 167 -38.649543762207031
		 168 -38.649543762207031 169 -38.649543762207031 170 -38.649543762207031 171 -38.649543762207031
		 172 -38.649543762207031 173 -38.649543762207031 174 -38.649543762207031 175 -38.649543762207031;
createNode animCurveTA -n "J_elbow_L_rotateZ";
	rename -uid "4E0385CB-4739-4478-49E8-A29531B9EA80";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -13.800037384033203 2 -14.496981004286784
		 3 -14.557390829137367 4 -13.801880082312069 5 -13.438629150390625 6 -13.438629150390625
		 7 -13.438629150390625 8 -13.438629150390625 9 -13.438629150390625 10 -13.438629150390625
		 11 -13.438629150390625 12 -13.539630393424835 13 -14.923350156528581 14 -16.124910068064317
		 15 -16.258853912353516 16 -16.16359224311795 17 -15.555675676559908 18 -15.272576011657748
		 19 -16.570160149114457 20 -18.387051232315251 21 -19.634109701507739 22 -19.783647443916518
		 23 -19.329189936319985 24 -19.171085357666016 25 -19.171085357666016 26 -19.171085357666016
		 27 -19.171085357666016 28 -19.171085357666016 29 -19.171085357666016 30 -19.171085357666016
		 31 -19.171085357666016 32 -19.171085357666016 33 -19.171085357666016 34 -19.171085357666016
		 38 -14.817937850952148 39 -14.70523623914459 40 -14.409389080770977 41 -13.960461845397965
		 42 -13.562881425062809 43 -13.438629150390625 44 -13.438629150390625 45 -13.438629150390625
		 46 -13.438629150390625 47 -13.623337707519527 48 -14.278211534616899 49 -14.728240468545827
		 50 -14.772458076477051 51 -14.772458076477051 52 -14.772458076477051 53 -14.772458076477051
		 54 -14.771638573961194 55 -14.814273315930862 56 -15.152979850769043 57 -17.799315209893283
		 58 -21.681438391808907 59 -25.507621024944477 60 -28.127584043802905 61 -29.883238487496659
		 62 -29.994045094045656 63 -26.621944948807258 64 -22.534803638361087 65 -19.749754949649944
		 66 -19.171085357666016 67 -19.171085357666016 68 -19.171085357666016 69 -19.171085357666016
		 70 -19.171085357666016 71 -19.171085357666016 72 -19.171085357666016 73 -19.171085357666016
		 74 -19.171085357666016 75 -19.171085357666016 76 -19.171085357666016 80 -23.104270935058594
		 81 -21.021963610773085 82 -17.637437517183177 83 -14.552321651792804 84 -13.438629150390625
		 85 -13.438629150390625 86 -13.438629150390625 87 -13.438629150390625 88 -13.438629150390625
		 89 -13.438629150390625 90 -13.438629150390625 91 -13.438629150390625 92 -13.438629150390625
		 93 -13.438629150390625 94 -13.438629150390625 95 -13.438629150390625 96 -13.145431992322395
		 97 -12.45134574075543 98 -11.817412148725424 99 -11.7563996925127 100 -12.078933436550328
		 101 -9.2883503949925412 102 -4.7795720100402832 103 -4.7795720100402832 104 -4.7795720100402832
		 105 -5.0800326936251423 106 -8.711375825822433 107 -14.039966634020933 108 -18.544888967708665
		 109 -21.187085761894149 110 -22.018429569176259 111 -22.064708709716797 112 -22.064708709716797
		 113 -22.064708709716797 114 -22.064708709716797 115 -22.064708709716797 116 -22.064708709716797
		 117 -22.064708709716797 118 -22.064708709716797 119 -22.064708709716797 120 -22.064708709716797
		 121 -22.064708709716797 122 -22.064708709716797 123 -22.064708709716797 127 -3.3447022438049316
		 128 -6.1549799245302692 129 -8.8610213780639118 130 -11.005222124931739 131 -12.459612451578119
		 132 -13.230792787392117 133 -13.39040917895481 134 -13.137423143685259 135 -12.67592581640459
		 136 -12.141053426367931 137 -11.704919577234863 138 -11.69054061346392 139 -12.568377859251841
		 140 -13.764336990356465 141 -14.528090623656512 142 -14.766993889278298 143 -14.772458076477051
		 144 -14.772458076477051 145 -14.772458076477051 146 -14.772458076477051 147 -14.772458076477051
		 148 -14.772458076477051 149 -14.772458076477051 150 -14.772458076477051 151 -14.757006207766985
		 152 -14.783484257655893 153 -15.152979850769043 154 -19.817561012481935 155 -25.695638515725541
		 156 -27.931245994515159 157 -27.991466557150797 158 -27.732611121697495 159 -26.791221161784751
		 160 -25.173541223386522 161 -23.450824607233635 162 -22.268569600040415 163 -22.064708709716797
		 164 -22.064708709716797 165 -22.064708709716797 166 -22.064708709716797 167 -22.064708709716797
		 168 -22.064708709716797 169 -22.064708709716797 170 -22.064708709716797 171 -22.064708709716797
		 172 -22.064708709716797 173 -22.064708709716797 174 -22.064708709716797 175 -22.064708709716797;
createNode animCurveTA -n "J_elbow_R_rotateX";
	rename -uid "7A89B6C8-4F85-35F9-5612-A580364957B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -48.987949371337891 2 -52.975414669458665
		 3 -59.985915351390631 4 -63.914614230178202 5 -62.558135043488534 6 -58.658235647960993
		 7 -51.119967835682623 8 -42.124264617920119 9 -38.998650392660409 10 -42.268648250302945
		 11 -47.942397907001343 12 -54.261099171174273 13 -65.685809332837238 14 -75.506972106901216
		 15 -78.326225280761719 16 -78.054842074298307 17 -77.27342527479712 18 -76.076225280761719
		 19 -74.607642080262906 20 -73.044808481260532 21 -71.576225280761719 22 -70.379025286726318
		 23 -69.597608487225131 24 -69.326225280761719 25 -69.597608487225131 26 -70.379025286726318
		 27 -71.576225280761719 28 -73.044808481260532 29 -74.607642080262906 30 -76.076225280761719
		 31 -77.27342527479712 32 -78.054842074298307 33 -78.326225280761719 34 -78.326225280761719
		 38 -48.987949371337891 39 -46.481355247657895 40 -43.597507894658833 41 -40.624300231933638
		 42 -37.96870938233095 43 -37.475850982658336 44 -41.986713180541805 45 -49.497784528985115
		 46 -56.297893169193856 47 -61.717221374511645 48 -68.102122698159675 49 -72.433209748592347
		 50 -73.908947279975635 51 -73.373877606620681 52 -69.293688266334016 53 -64.252212448119948
		 54 -62.981833568605303 55 -65.038518430146624 56 -57.716358184814446 57 -59.005380626020994
		 58 -56.625216420838541 59 -46.6720018796183 60 -38.589543138715484 61 -41.119823363272246
		 62 -48.341500380360252 63 -56.929317736446905 64 -64.34316514660371 65 -68.506432526219939
		 66 -69.387599415449472 67 -69.868593400332514 68 -70.778458208445883 69 -72.018595869823358
		 70 -73.454618226136219 71 -74.930909972895307 72 -76.287491992312638 73 -77.377357573045487
		 74 -78.082402868414576 75 -78.326225280761719 76 -78.326225280761719 80 -82.016502380371094
		 81 -79.568587334674746 82 -74.413656530301623 83 -68.807701810332816 84 -66.722886426909426
		 85 -69.263836094217609 86 -73.909657109487128 87 -77.741716963427393 88 -76.651418358693803
		 89 -64.36753234348609 90 -44.508089570025909 91 -32.627733612060595 92 -42.793069899526756
		 93 -59.139182638031755 94 -72.487664599069689 95 -78.935374495564844 96 -79.699315106874735
		 97 -79.100574147338492 98 -78.677503897949123 99 -79.329201366407233 100 -80.7937651746022
		 101 -79.831125603013945 102 -78.326225280761719 103 -88.375871832197163 104 -97.67988192697581
		 105 -97.279834948074125 106 -96.199778916311502 107 -93.43008192637177 108 -87.105363347898944
		 109 -78.770987927740393 110 -71.706698335390172 111 -69.546470957433527 112 -69.326225280761719
		 113 -69.546470957433527 114 -70.185648806074454 115 -71.181191645445594 116 -72.435648806074454
		 117 -73.826225280761719 118 -75.216801755448984 119 -76.471258916077858 120 -77.466801755448984
		 121 -78.10597960408991 122 -78.326225280761719 123 -78.326225280761719 127 -48.987949371337891
		 128 -42.716771373426553 129 -36.816500761830603 130 -31.523090143689053 131 -27.166051606597762
		 132 -24.148340728125568 133 -24.13048903566018 134 -30.404272217183681 135 -40.048455580544079
		 136 -48.598325193697015 137 -53.904517219388239 138 -54.993723183632831 139 -54.609037120655039
		 140 -54.47827529907228 141 -54.609037120655039 142 -54.993723183632824 143 -56.891563003044247
		 144 -55.077288492611416 145 -45.166202301858945 146 -33.892127244729402 147 -32.806547442117648
		 148 -43.157074644952132 149 -57.592570673562442 150 -71.502882044732999 151 -81.003479386604553
		 152 -81.217530893917868 153 -68.0543212890625 154 -73.085062990549091 155 -77.31840399038137
		 156 -76.631929389126014 157 -75.470259890410503 158 -74.162510701900629 159 -72.82488107795831
		 160 -71.576225280761719 161 -70.527491857527508 162 -69.771865375200832 163 -69.376486562748639
		 164 -69.376486562748639 165 -69.771865375200832 166 -70.527491857527508 167 -71.576225280761719
		 168 -72.82488107795831 169 -74.162510701900629 170 -75.470259890410489 171 -76.631929389126014
		 172 -77.544299765183695 173 -78.126302906799353 174 -78.326225280761719 175 -78.326225280761719;
createNode animCurveTA -n "J_elbow_R_rotateY";
	rename -uid "9798C754-4E72-54A2-8C51-88A0DD3E5665";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 24.172771453857422 2 26.360256449329626
		 3 30.435682204728337 4 33.26462131419801 5 33.583488358324061 6 32.54945782371928
		 7 29.445891954790223 8 25.22692204284678 9 23.464710058544771 10 24.462127447061
		 11 26.371452016692594 12 28.501159877592276 13 33.248255443572901 14 37.478301328133554
		 15 38.649543762207031 16 38.649543762207031 17 38.649543762207031 18 38.649543762207031
		 19 38.649543762207031 20 38.649543762207031 21 38.649543762207031 22 38.649543762207031
		 23 38.649543762207031 24 38.649543762207031 25 38.649543762207031 26 38.649543762207031
		 27 38.649543762207031 28 38.649543762207031 29 38.649543762207031 30 38.649543762207031
		 31 38.649543762207031 32 38.649543762207031 33 38.649543762207031 34 38.649543762207031
		 38 24.172771453857422 39 23.069821486636894 40 22.032390953816535 41 21.156033248901391
		 42 20.570311612764979 43 21.09828291402226 44 24.048800124187768 45 28.345838364374011
		 46 32.086890935826361 47 34.894932556152305 48 37.91160731409034 49 39.663167638408851
		 50 39.800609507152068 51 38.811919837742323 52 36.02740895944725 53 32.815063743591224
		 54 31.597454964987978 55 32.226727554827228 56 28.479743957519531 57 29.236118015232556
		 58 28.409541377323716 59 24.035981785375053 60 20.717144001582881 61 22.69415947007159
		 62 26.966242863398797 63 31.815779798054958 64 35.923057458376263 65 38.214738756758855
		 66 38.649543762207031 67 38.649543762207031 68 38.649543762207031 69 38.649543762207031
		 70 38.649543762207031 71 38.649543762207031 72 38.649543762207031 73 38.649543762207031
		 74 38.649543762207031 75 38.649543762207031 76 38.649543762207031 80 40.470485687255866
		 81 39.352525145459268 82 37.071407927104417 83 34.719073100041335 84 34.222022941939684
		 85 36.082253252074786 86 39.006723766367436 87 41.504043569370175 88 41.497730830885196
		 89 35.850217229011285 90 26.31325729093977 91 20.540922641754175 92 25.46699310633602
		 93 33.270321012570982 94 39.443154317804073 95 42.093044327361312 96 41.863587956396074
		 97 40.936128832612759 98 40.120947238584769 99 39.910835134350528 100 40.219629854020646
		 101 39.482073049545278 102 38.649543762207031 103 43.717154090589496 104 48.62355111803658
		 105 48.91739269740728 106 49.003450015408653 107 48.322934942613642 108 45.888216697893988
		 109 42.394677451866883 110 39.400095189172426 111 38.649543762207031 112 38.649543762207031
		 113 38.649543762207031 114 38.649543762207031 115 38.649543762207031 116 38.649543762207031
		 117 38.649543762207031 118 38.649543762207031 119 38.649543762207031 120 38.649543762207031
		 121 38.649543762207031 122 38.649543762207031 123 38.649543762207031 127 24.172771453857422
		 128 21.142824667337131 129 18.42119728627975 130 16.113285874280422 131 14.364014159761263
		 132 13.34893156899401 133 13.859869044084519 134 17.490927891893588 135 22.769531396461861
		 136 27.462393896647587 137 30.481376230655876 138 31.32292366027832 139 31.32292366027832
		 140 31.32292366027832 141 31.32292366027832 142 31.32292366027832 143 31.955314545086456
		 144 30.659392471183452 145 25.294848806478473 146 19.211985161567288 147 18.14101120192656
		 148 22.728661238826341 149 29.377772414883726 150 35.841041860473268 151 40.224960904797783
		 152 40.140762917534758 153 33.580944061279297 154 36.16197721947443 155 38.538077186980239
		 156 38.649543762207031 157 38.649543762207031 158 38.649543762207031 159 38.649543762207031
		 160 38.649543762207031 161 38.649543762207031 162 38.649543762207031 163 38.649543762207031
		 164 38.649543762207031 165 38.649543762207031 166 38.649543762207031 167 38.649543762207031
		 168 38.649543762207031 169 38.649543762207031 170 38.649543762207031 171 38.649543762207031
		 172 38.649543762207031 173 38.649543762207031 174 38.649543762207031 175 38.649543762207031;
createNode animCurveTA -n "J_elbow_R_rotateZ";
	rename -uid "8CF3B59B-4A05-93E9-8A1E-2A860CDFF8D6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 13.800037384033203 2 15.048854742556211
		 3 17.375481961362279 4 18.99049997749054 5 19.172539268307933 6 18.582219727890823
		 7 16.810420044515439 8 14.401843315124566 9 13.395811160063664 10 13.965228473835664
		 11 15.055246269723192 12 16.271078606089809 13 18.9811570701258 14 21.396055737349446
		 15 22.064708709716797 16 22.064708709716797 17 22.064708709716797 18 22.064708709716797
		 19 22.064708709716797 20 22.064708709716797 21 22.064708709716797 22 22.064708709716797
		 23 22.064708709716797 24 22.064708709716797 25 22.064708709716797 26 22.064708709716797
		 27 22.064708709716797 28 22.064708709716797 29 22.064708709716797 30 22.064708709716797
		 31 22.064708709716797 32 22.064708709716797 33 22.064708709716797 34 22.064708709716797
		 38 13.800037384033203 39 13.170372551334959 40 12.57811270598328 41 12.077805957794206
		 42 11.743422614097588 43 12.044837537326408 44 13.729263388803975 45 16.182407262633415
		 46 18.318143910604206 47 19.921231842040992 48 21.643426551541506 49 22.643378845297541
		 50 22.721842914354266 51 22.157408678042582 52 20.567753576045209 53 18.733851890563916
		 54 18.038729370642621 55 18.397975309138339 56 16.258853912353516 57 16.690660393954953
		 58 16.218774806552947 59 13.721945427558749 60 11.827248124925472 61 12.955909617910576
		 62 15.394807538240112 63 18.16336862593025 64 20.508180419899901 65 21.816481853614068
		 66 22.064708709716797 67 22.064708709716797 68 22.064708709716797 69 22.064708709716797
		 70 22.064708709716797 71 22.064708709716797 72 22.064708709716797 73 22.064708709716797
		 74 22.064708709716797 75 22.064708709716797 76 22.064708709716797 80 23.104270935058594
		 81 22.466034341973472 82 21.163763571449692 83 19.820834726776376 84 19.537072507481998
		 85 20.599063906137612 86 22.268619766223175 87 23.694320584219323 88 23.690716161317614
		 89 20.466595383306043 90 15.022023592446461 91 11.726644897460952 92 14.538898274310192
		 93 18.993755159151121 94 22.517775301591143 95 24.030576203343859 96 23.899580229772184
		 97 23.370100996324023 98 22.904722047984205 99 22.784769747377254 100 22.961057978795509
		 101 22.539993502412518 102 22.064708709716797 103 24.95776545365981 104 27.758788118769559
		 105 27.926540061782816 106 27.975669875093875 107 27.587168668901022 108 26.197206910224999
		 109 24.202774864910449 110 22.493192156827387 111 22.064708709716797 112 22.064708709716797
		 113 22.064708709716797 114 22.064708709716797 115 22.064708709716797 116 22.064708709716797
		 117 22.064708709716797 118 22.064708709716797 119 22.064708709716797 120 22.064708709716797
		 121 22.064708709716797 122 22.064708709716797 123 22.064708709716797 127 13.800037384033203
		 128 12.070265219036493 129 10.516511064933221 130 9.198943386047489 131 8.2002985349812167
		 132 7.6207959711170554 133 7.9124860768820895 134 9.9854274806068855 135 12.998939090833296
		 136 15.678055667161786 137 17.401568171880676 138 17.882001876831055 139 17.882001876831055
		 140 17.882001876831055 141 17.882001876831055 142 17.882001876831055 143 18.243028578622003
		 144 17.503196711300028 145 14.44062237504952 146 10.967965705357072 147 10.356555234141856
		 148 12.975607012576152 149 16.771530550466473 150 20.46135854023079 151 22.964101414861354
		 152 22.916032762228991 153 19.171085357666016 154 20.644577486190592 155 22.001073518577904
		 156 22.064708709716797 157 22.064708709716797 158 22.064708709716797 159 22.064708709716797
		 160 22.064708709716797 161 22.064708709716797 162 22.064708709716797 163 22.064708709716797
		 164 22.064708709716797 165 22.064708709716797 166 22.064708709716797 167 22.064708709716797
		 168 22.064708709716797 169 22.064708709716797 170 22.064708709716797 171 22.064708709716797
		 172 22.064708709716797 173 22.064708709716797 174 22.064708709716797 175 22.064708709716797;
createNode animCurveTA -n "J_head_rotateX";
	rename -uid "43D5AF31-4C35-CD9F-5F10-44B5FC24DC30";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.11999999731779099 2 -0.11999999731779099
		 3 -0.11999999731779099 4 -0.11999999731779099 5 -0.11999999731779099 6 -0.11999999731779099
		 7 -0.11999999731779099 8 -0.11999999731779099 9 -0.11999999731779099 10 -0.11999999731779099
		 11 -0.11999999731779099 12 -0.062918714445927656 13 0.79235112742118841 14 2.0943533281951479
		 15 2.7799999713897705 16 2.7799999713897705 17 2.7799999713897705 18 2.7799999713897705
		 19 2.7799999713897705 20 2.7799999713897705 21 2.7799999713897705 22 2.7799999713897705
		 23 2.7799999713897705 24 2.7799999713897705 25 2.7799999713897705 26 2.7799999713897705
		 27 2.7799999713897705 28 2.7799999713897705 29 2.7799999713897705 30 2.7799999713897705
		 31 2.7799999713897705 32 2.7799999713897705 33 2.7799999713897705 34 2.7799999713897705
		 38 -0.11999999731779099 39 -0.11999999731779099 40 -0.11999999731779099 41 -0.11999999731779099
		 42 -0.11999999731779099 43 -0.11999999731779099 44 -0.11999999731779099 45 -0.11999999731779099
		 46 -0.11999999731779099 47 0.079374999403945795 48 0.98493123654990777 49 2.1718685491568199
		 50 2.7799999713897705 51 2.7799999713897705 52 2.7799999713897705 53 2.7799999713897705
		 54 2.7799999713897705 55 2.7799999713897705 56 2.7799999713897705 57 2.7799999713897705
		 58 2.7799999713897705 59 2.7799999713897705 60 2.7799999713897705 61 2.7799999713897705
		 62 2.7799999713897705 63 2.7799999713897705 64 2.7799999713897705 65 2.7799999713897705
		 66 2.7799999713897705 67 2.7799999713897705 68 2.7799999713897705 69 2.7799999713897705
		 70 2.7799999713897705 71 2.7799999713897705 72 2.7799999713897705 73 2.7799999713897705
		 74 2.7799999713897705 75 2.7799999713897705 76 2.7799999713897705 80 -0.11999999731779099
		 81 -0.11999999731779099 82 -0.11999999731779099 83 -0.11999999731779099 84 -0.11999999731779099
		 85 -0.11999999731779099 86 -0.11999999731779099 87 -0.11999999731779099 88 -0.11999999731779099
		 89 -0.11999999731779099 90 -0.11999999731779099 91 -0.11999999731779099 92 -0.11999999731779099
		 93 -0.11999999731779099 94 -0.11999999731779099 95 -0.11999999731779099 96 0.35992448896678569
		 97 1.4544610644911966 98 2.4093225293191853 99 2.7799999713897705 100 2.7799999713897705
		 101 2.7799999713897705 102 2.7799999713897705 103 2.7799999713897705 104 2.7799999713897705
		 105 2.7799999713897705 106 2.7799999713897705 107 2.7799999713897705 108 2.7799999713897705
		 109 2.7799999713897705 110 2.7799999713897705 111 2.7799999713897705 112 2.7799999713897705
		 113 2.7799999713897705 114 2.7799999713897705 115 2.7799999713897705 116 2.7799999713897705
		 117 2.7799999713897705 118 2.7799999713897705 119 2.7799999713897705 120 2.7799999713897705
		 121 2.7799999713897705 122 2.7799999713897705 123 2.7799999713897705 127 -0.11999999731779099
		 128 -0.11999999731779099 129 -0.11999999731779099 130 -0.11999999731779099 131 -0.11999999731779099
		 132 -0.11999999731779099 133 -0.040490660385553101 134 0.3718674728698233 135 1.1060325003592286
		 136 1.9278392481249915 137 2.5744475926656483 138 2.7799999713897705 139 2.7799999713897705
		 140 2.7799999713897705 141 2.7799999713897705 142 2.7799999713897705 143 2.7799999713897705
		 144 2.7799999713897705 145 2.7799999713897705 146 2.7799999713897705 147 2.7799999713897705
		 148 2.7799999713897705 149 2.7799999713897705 150 2.7799999713897705 151 2.7799999713897705
		 152 2.7799999713897705 153 2.7799999713897705 154 2.7799999713897705 155 2.7799999713897705
		 156 2.7799999713897705 157 2.7799999713897705 158 2.7799999713897705 159 2.7799999713897705
		 160 2.7799999713897705 161 2.7799999713897705 162 2.7799999713897705 163 2.7799999713897705
		 164 2.7799999713897705 165 2.7799999713897705 166 2.7799999713897705 167 2.7799999713897705
		 168 2.7799999713897705 169 2.7799999713897705 170 2.7799999713897705 171 2.7799999713897705
		 172 2.7799999713897705 173 2.7799999713897705 174 2.7799999713897705 175 2.7799999713897705;
createNode animCurveTA -n "J_hipCushion_L_rotateX";
	rename -uid "4681FA95-43A7-A9F7-249A-8F868F6EABF0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -22.705093383789062 2 -22.705093383789062
		 3 -22.705093383789062 4 -22.705093383789062 5 -24.620310809999236 6 -32.218077579992283
		 7 -42.930024202628907 8 -50.181967102050677 9 -51.858097076416023 10 -51.858097076416023
		 11 -51.858097076416023 12 -51.657873262833533 13 -48.359278464521836 14 -41.330559352193596
		 15 -37.239429473876953 16 -37.239429473876953 17 -37.239429473876953 18 -37.16888408660887
		 19 -36.12927642746363 20 -33.617761788957779 21 -29.919372818774981 22 -25.95405040994466
		 23 -22.922617159733147 24 -22.256763458251953 25 -22.256763458251953 26 -22.256763458251953
		 27 -22.256763458251953 28 -22.256763458251953 29 -22.256763458251953 30 -22.256763458251953
		 31 -22.256763458251953 32 -22.256763458251953 33 -22.256763458251953 34 -22.256763458251953
		 38 -9.6122455596923828 39 -14.489306565377193 40 -25.923111199284698 41 -39.225277481078713
		 42 -48.836428028106923 43 -43.084448538367511 44 -27.816642692264555 45 -12.240102452181038
		 46 -10.470707231276258 47 -10.797751007080089 48 -15.879235205694123 49 -31.247835845659623
		 50 -51.408222198486335 51 -51.408222198486335 52 -51.408222198486335 53 -51.408222198486335
		 54 -50.432054073022719 55 -45.289641442084594 56 -37.239429473876953 57 -32.543538328963713
		 58 -28.082481051318325 59 -24.033729225956527 60 -22.256763458251953 61 -22.256763458251953
		 62 -22.256763458251953 63 -22.256763458251953 64 -22.256763458251953 65 -22.256763458251953
		 66 -22.256763458251953 67 -22.256763458251953 68 -22.256763458251953 69 -22.256763458251953
		 70 -22.256763458251953 71 -22.256763458251953 72 -22.256763458251953 73 -22.256763458251953
		 74 -22.256763458251953 75 -22.256763458251953 76 -22.256763458251953 80 -22.705093383789062
		 81 -28.017893457022179 82 -38.886497839859516 83 -48.45125067456253 84 -51.785077007786754
		 85 -49.647338715154362 86 -44.49970034055162 87 -39.411640244114189 88 -38.438427810021736
		 89 -43.308154703179042 90 -49.647230232026381 91 -51.87480392456056 92 -51.91945315534565
		 93 -49.946026320877436 94 -46.467521639606481 95 -43.322498603621199 96 -41.484079763321631
		 97 -40.194409402779229 98 -38.768795344297608 99 -36.36464751125515 100 -31.646926654317944
		 101 -25.641482922122549 102 -22.256763458251953 103 -26.994562143452416 104 -34.177047094126273
		 105 -37.171597556800251 106 -36.148141109670888 107 -33.682185494509675 108 -30.019585829634245
		 109 -26.059922951250723 110 -22.997701282293647 111 -22.256763458251953 112 -22.256763458251953
		 113 -22.256763458251953 114 -22.256763458251953 115 -22.256763458251953 116 -22.256763458251953
		 117 -22.256763458251953 118 -22.256763458251953 119 -22.256763458251953 120 -22.256763458251953
		 121 -22.256763458251953 122 -22.256763458251953 123 -22.256763458251953 127 -22.705093383789062
		 128 -23.708639457498233 129 -26.239037247880908 130 -29.484274577693011 131 -32.754771462807177
		 132 -35.767699432703857 133 -38.761935080930471 134 -42.357100737072287 135 -46.275938570363095
		 136 -49.591861787795828 137 -51.271945154764211 138 -51.408222198486335 139 -51.408222198486335
		 140 -51.408222198486335 141 -51.408222198486335 142 -51.408222198486335 143 -52.78944547421591
		 144 -53.571370415544628 145 -54.143918279482484 146 -61.886595436344265 147 -63.586675761355899
		 148 -60.042754108029747 149 -56.435359910819017 150 -53.899809494548997 151 -47.009875963920884
		 152 -33.501019860488078 153 -22.256763458251953 154 -27.372239488281881 155 -34.817162337760678
		 156 -37.141770065302758 157 -36.301238382770862 158 -34.272400911160901 159 -31.355704548002059
		 160 -27.89630268652424 161 -24.688956698167125 162 -22.607774794448808 163 -22.256763458251953
		 164 -22.256763458251953 165 -22.256763458251953 166 -22.256763458251953 167 -22.256763458251953
		 168 -22.256763458251953 169 -22.256763458251953 170 -22.256763458251953 171 -22.256763458251953
		 172 -22.256763458251953 173 -22.256763458251953 174 -22.256763458251953 175 -22.256763458251953;
createNode animCurveTA -n "J_hipCushion_L_rotateY";
	rename -uid "31372F9B-49FA-36F4-C5D6-1B9B28A63EB3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.8120243549346924 2 -1.8120243549346924
		 3 -1.8120243549346924 4 -1.8120243549346924 5 -1.7074769795447715 6 -1.4041577660398783
		 7 -2.2642770956529259 8 -5.2534154052733681 9 -6.4549903869628906 10 -6.4549903869628906
		 11 -6.4549903869628906 12 -6.2157342478985189 13 -3.1610485743497354 14 -2.0797585181350597
		 15 -2.2490401268005371 16 -2.2490401268005371 17 -2.2490401268005371 18 -2.2516989269256604
		 19 -2.2819413097500796 20 -2.2961159548201935 21 -2.2190446617105604 22 -2.057940739433425
		 23 -1.8960808258579698 24 -1.8555041551589966 25 -1.8555041551589966 26 -1.8555041551589966
		 27 -1.8555041551589966 28 -1.8555041551589966 29 -1.8555041551589966 30 -1.8555041551589966
		 31 -1.8555041551589966 32 -1.8555041551589966 33 -1.8555041551589966 34 -1.8555041551589966
		 38 -0.77058619260787964 39 -0.60081482890960336 40 -0.250158205594672 41 -2.0124023938177693
		 42 -5.3515173726877432 43 -12.394388464664617 44 -15.694359219127829 45 -5.2882659304354469
		 46 9.9116056800936096 47 10.557784519195705 48 -4.7980809255582955 49 -15.201738400597742
		 50 -6.3965353965759277 51 -6.3965353965759277 52 -6.3965353965759277 53 -6.3965353965759277
		 54 -5.629092134706319 55 -2.4227780440048252 56 -2.2490401268005371 57 -2.4913723226067992
		 58 -2.4368970568954449 59 -2.0936583155332631 60 -1.8555041551589966 61 -1.8555041551589966
		 62 -1.8555041551589966 63 -1.8555041551589966 64 -1.8555041551589966 65 -1.8555041551589966
		 66 -1.8555041551589966 67 -1.8555041551589966 68 -1.8555041551589966 69 -1.8555041551589966
		 70 -1.8555041551589966 71 -1.8555041551589966 72 -1.8555041551589966 73 -1.8555041551589966
		 74 -1.8555041551589966 75 -1.8555041551589966 76 -1.8555041551589966 80 -1.8120243549346924
		 81 -1.490356302769102 82 -1.7195206228196529 83 -4.6579567522297873 84 -5.5687253641076566
		 85 -3.2929026436457329 86 -2.1414041050918908 87 -2.0828555511698412 88 -2.1470800731503474
		 89 -2.1748396869566307 90 -3.7772585492442561 91 -6.3859032154083142 92 -4.5052795551061404
		 93 -2.5419379454041802 94 -1.7167874530441689 95 -1.649590672071797 96 -1.7988319552294485
		 97 -1.9664795427095247 98 -2.1302862495445454 99 -2.2616689150698344 100 -2.2735459681129035
		 101 -2.0574163104735645 102 -1.8555041551589966 103 -2.0943928191272625 104 -2.2826077015923012
		 105 -2.2515966583697171 106 -2.281461055308581 107 -2.2969122008873892 108 -2.2218710150450063
		 109 -2.0631857600086434 110 -1.9003464947713899 111 -1.8555041551589966 112 -1.8555041551589966
		 113 -1.8555041551589966 114 -1.8555041551589966 115 -1.8555041551589966 116 -1.8555041551589966
		 117 -1.8555041551589966 118 -1.8555041551589966 119 -1.8555041551589966 120 -1.8555041551589966
		 121 -1.8555041551589966 122 -1.8555041551589966 123 -1.8555041551589966 127 -1.8120243549346924
		 128 -1.9249697322565629 129 -2.1570741259324988 130 -2.3464347446192879 131 -2.3950848119598431
		 132 -2.2990769034697114 133 -2.1331981655205197 134 -2.0585885336285554 135 -2.3923392763225872
		 136 -3.5081093984756326 137 -5.3991594710581055 138 -6.3965353965759277 139 -6.3965353965759277
		 140 -6.3965353965759277 141 -6.3965353965759277 142 -6.3965353965759277 143 -8.4476786828040833
		 144 -14.763802022968592 145 -21.038432973997921 146 -19.474523068072873 147 -18.602033499057587
		 148 -18.90029924760546 149 -16.457845967257558 150 -10.68926007016778 151 -4.9967904486728383
		 152 -1.4227916115478851 153 -1.8555041551589966 154 -2.1098325429976272 155 -2.2895609366966769
		 156 -2.252831112980437 157 -2.2795501658519117 158 -2.29923877256318 159 -2.2610123988215602
		 160 -2.1459502677366036 161 -1.9946005376854139 162 -1.8771228361823122 163 -1.8555041551589966
		 164 -1.8555041551589966 165 -1.8555041551589966 166 -1.8555041551589966 167 -1.8555041551589966
		 168 -1.8555041551589966 169 -1.8555041551589966 170 -1.8555041551589966 171 -1.8555041551589966
		 172 -1.8555041551589966 173 -1.8555041551589966 174 -1.8555041551589966 175 -1.8555041551589966;
createNode animCurveTA -n "J_hipCushion_L_rotateZ";
	rename -uid "9C206313-4C0C-FB72-7D39-25B5F43F7B9A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 3.8284833431243901 2 3.8284833431243901
		 3 3.8284833431243901 4 3.8284833431243901 5 3.8813721208666703 6 3.2601870647072668
		 7 0.16585084659068669 8 -3.1263467979430706 9 -3.8952217102050781 10 -3.8952217102050781
		 11 -3.8952217102050781 12 -3.5259186990880682 13 1.4192671592575352 14 4.9403886141898639
		 15 5.5088520050048828 16 5.5088520050048828 17 5.5088520050048828 18 5.4940810213088955
		 19 5.2879459568517593 20 4.8748127390332767 21 4.4296483102264528 22 4.0830126077576336
		 23 3.854074964616574 24 3.8039565086364746 25 3.8039565086364746 26 3.8039565086364746
		 27 3.8039565086364746 28 3.8039565086364746 29 3.8039565086364746 30 3.8039565086364746
		 31 3.8039565086364746 32 3.8039565086364746 33 3.8039565086364746 34 3.8039565086364746
		 38 3.5159292221069336 39 3.4648173607137718 40 1.3908229619046346 41 -2.9015599012374151
		 42 -4.198358614206291 43 -10.569451771917144 44 -19.651117350333262 45 -24.750409307778224
		 46 -20.80103664016012 47 -20.026464614868075 48 -23.146067488855245 49 -18.164558617811043
		 50 -3.9633793830871582 51 -3.9633793830871582 52 -3.9633793830871582 53 -3.9633793830871582
		 54 -2.576039164279329 55 3.4564127626906158 56 5.5088520050048828 57 5.0963724629951743
		 58 4.4749212434705186 59 3.9771462438422653 60 3.8039565086364746 61 3.8039565086364746
		 62 3.8039565086364746 63 3.8039565086364746 64 3.8039565086364746 65 3.8039565086364746
		 66 3.8039565086364746 67 3.8039565086364746 68 3.8039565086364746 69 3.8039565086364746
		 70 3.8039565086364746 71 3.8039565086364746 72 3.8039565086364746 73 3.8039565086364746
		 74 3.8039565086364746 75 3.8039565086364746 76 3.8039565086364746 80 3.8284833431243901
		 81 3.7183258776272718 82 0.99285631790120199 83 -3.375483038897845 84 -2.3741542146223513
		 85 1.6687991460162932 86 4.4165340484065307 87 5.4503266784609572 88 5.4635681753556016
		 89 4.3088971516335359 90 0.25214619985758668 91 -3.7720046222209733 92 -0.29237517356623699
		 93 3.8325191945753923 94 5.9767469682724261 95 6.5123880257545776 96 6.4127729806790503
		 97 6.1795398912969235 98 5.8445806688074438 99 5.3633344953303412 100 4.6540136759398942
		 101 4.0581999781585836 102 3.8039565086364746 103 4.1819400007432908 104 4.9849171897882689
		 105 5.4946491750253701 106 5.291598015159364 107 4.883549178335941 108 4.440384124254086
		 109 4.0911367439729069 110 3.859664562390372 111 3.8039565086364746 112 3.8039565086364746
		 113 3.8039565086364746 114 3.8039565086364746 115 3.8039565086364746 116 3.8039565086364746
		 117 3.8039565086364746 118 3.8039565086364746 119 3.8039565086364746 120 3.8039565086364746
		 121 3.8039565086364746 122 3.8039565086364746 123 3.8039565086364746 127 3.8284833431243901
		 128 3.9144845382522524 129 4.1627173805616078 130 4.5537906605086285 131 5.0129237389151129
		 132 5.39423657858047 133 5.4789989293635308 134 4.9749130391101222 135 3.4975738126334952
		 136 0.82098322393657075 137 -2.4915200557179449 138 -3.9633793830871582 139 -3.9633793830871582
		 140 -3.9633793830871582 141 -3.9633793830871582 142 -3.9633793830871582 143 -5.196786044001569
		 144 -7.2439178051004456 145 -6.5873551476862922 146 -2.8590449410555667 147 -2.0858768683472935
		 148 -4.1094410659422778 149 -6.0776101045377331 150 -5.5955902838050653 151 -2.1272716731307115
		 152 2.8381101122628385 153 3.8039565086364746 154 4.2148292891646477 155 5.0730175056741542
		 156 5.4882673824522783 157 5.3185719229380206 158 4.9717381140861416 159 4.5808637728597805
		 160 4.2404141177226906 161 3.9859754392094184 162 3.8304478858522821 163 3.8039565086364746
		 164 3.8039565086364746 165 3.8039565086364746 166 3.8039565086364746 167 3.8039565086364746
		 168 3.8039565086364746 169 3.8039565086364746 170 3.8039565086364746 171 3.8039565086364746
		 172 3.8039565086364746 173 3.8039565086364746 174 3.8039565086364746 175 3.8039565086364746;
createNode animCurveTA -n "J_hipCushion_R_rotateX";
	rename -uid "D5C1EFDE-457C-7055-9B06-6CA00CC27CB3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -9.6122455596923828 2 -16.462547899181384
		 3 -28.898948121221999 4 -36.356302611007223 5 -37.452740594743851 6 -35.863647818395044
		 7 -31.917330761351614 8 -27.94701718139655 9 -29.117103474522033 10 -36.40239934944141
		 11 -42.026958863345975 12 -43.035288794585647 13 -42.904154326234547 14 -42.704512328381441
		 15 -42.599372863769531 16 -45.951168641547717 17 -50.813193905772032 18 -51.017672149658097
		 19 -47.578882805464261 20 -42.39670667269116 21 -35.275784646775577 22 -28.387757088863058
		 23 -23.36620863765274 24 -22.256763458251953 25 -22.256763458251953 26 -22.256763458251953
		 27 -22.256763458251953 28 -22.256763458251953 29 -22.256763458251953 30 -22.256763458251953
		 31 -22.256763458251953 32 -22.256763458251953 33 -22.256763458251953 34 -22.256763458251953
		 38 -9.6122455596923828 39 -13.395660982799379 40 -21.60470363902385 41 -29.453866157531543
		 42 -35.026907914479779 43 -41.222216448381943 44 -50.529469877048172 45 -60.632137842294981
		 46 -65.624109084353194 47 -59.109132843017804 48 -47.833543809744775 49 -50.974254141612697
		 50 -51.402662444387296 51 -49.261218191784131 52 -46.326029263528937 53 -43.705504531860292
		 54 -42.599372863769531 55 -42.599372863769531 56 -42.599372863769531 57 -42.053199975062348
		 58 -40.728324187174884 59 -38.92202522073466 60 -36.999998088992321 61 -34.628079552514215
		 62 -31.482991992668261 63 -27.89097885516242 64 -24.599467219175239 65 -22.636999182190184
		 66 -22.256763458251953 67 -22.256763458251953 68 -22.256763458251953 69 -22.256763458251953
		 70 -22.256763458251953 71 -22.256763458251953 72 -22.256763458251953 73 -22.256763458251953
		 74 -22.256763458251953 75 -22.256763458251953 76 -22.256763458251953 80 -9.6122455596923828
		 81 -17.753328237337804 82 -32.692305678503821 83 -41.603152429830523 84 -42.824643526168096
		 85 -39.124107242058834 86 -26.550039445599843 87 -10.910328144467695 88 -7.2376556331612729
		 89 -20.13309143469732 90 -39.124622581773309 91 -52.069575500488313 92 -57.099819671017784
		 93 -60.93490115968396 94 -63.680599131992956 95 -64.949643332763628 96 -53.941490235523155
		 97 -47.375292692297784 98 -51.084868667119203 99 -50.517161258152527 100 -45.806748967933189
		 101 -40.208067230724112 102 -37.239429473876953 103 -41.851483463267989 104 -49.35860266977766
		 105 -50.506870592783798 106 -41.65943854039039 107 -36.005094590920152 108 -26.77101115544637
		 109 -17.374786418272667 110 -10.745652711326636 111 -9.1638755798339844 112 -9.1638755798339844
		 113 -9.1638755798339844 114 -9.1638755798339844 115 -9.1638755798339844 116 -9.1638755798339844
		 117 -9.1638755798339844 118 -9.1638755798339844 119 -9.1638755798339844 120 -9.1638755798339844
		 121 -9.1638755798339844 122 -9.1638755798339844 123 -9.1638755798339844 127 -9.6122455596923828
		 128 -12.780428953934543 129 -20.419573066310335 130 -29.26976225676168 131 -36.177252587957661
		 132 -40.530221560157017 133 -44.754897846794421 134 -50.639357279667415 135 -57.506333825325306
		 136 -63.795255257469904 137 -67.025733574069292 138 -61.55409963523838 139 -49.943029464994162
		 140 -44.882890014648353 141 -50.304452945558566 142 -51.435938657494617 143 -50.133172706604007
		 144 -48.45996819816304 145 -46.226986382147061 146 -43.854084656116946 147 -41.795668962358661
		 148 -40.041706965232308 149 -38.559965459877141 150 -37.592342993867653 151 -37.82902932266483
		 152 -39.862221773737986 153 -42.599372863769531 154 -47.685005130686527 155 -51.77653838985475
		 156 -50.741771697149858 157 -47.769522794246555 158 -43.622074249204374 159 -37.881406297894486
		 160 -31.639528846359589 161 -26.268719838456303 162 -22.840582130866814 163 -22.256763458251953
		 164 -22.256763458251953 165 -22.256763458251953 166 -22.256763458251953 167 -22.256763458251953
		 168 -22.256763458251953 169 -22.256763458251953 170 -22.256763458251953 171 -22.256763458251953
		 172 -22.256763458251953 173 -22.256763458251953 174 -22.256763458251953 175 -22.256763458251953;
createNode animCurveTA -n "J_hipCushion_R_rotateY";
	rename -uid "600EB24C-4F80-8ECA-F091-51BA12DA6CD7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.77058619260787964 2 1.3086458188271066
		 3 2.13004661542969 4 2.3083020351391212 5 2.1720652460931298 6 1.9917574855631983
		 7 1.2060454371584868 8 0.13386503410341313 9 0.27754734152595334 10 1.5446611220915076
		 11 1.8529802820309493 12 1.6558798001697481 13 1.6777398687622369 14 1.7109563765160891
		 15 1.7284125089645386 16 1.8969142971803579 17 3.5299892634664465 18 6.4267006006240921
		 19 5.3118851097627839 20 2.3553281548535629 21 1.1963423445681003 22 1.3873854543063961
		 23 1.7677949158107353 24 1.8555041551589966 25 1.8555041551589966 26 1.8555041551589966
		 27 1.8555041551589966 28 1.8555041551589966 29 1.8555041551589966 30 1.8555041551589966
		 31 1.8555041551589966 32 1.8555041551589966 33 1.8555041551589966 34 1.8555041551589966
		 38 0.77058619260787964 39 1.2505308973751719 40 2.071817306645054 41 2.5196545410156266
		 42 2.373111832181598 43 2.1230936187102221 44 2.8550453985446675 45 6.7600540739954136
		 46 13.941510457090105 47 21.58884193420398 48 24.211786296893141 49 14.436022686844378
		 50 6.3875412994568643 51 3.2938866328827574 52 2.0475462056398528 53 1.741945197582244
		 54 1.7284125089645386 55 1.7284125089645386 56 1.7284125089645386 57 1.7958488358963764
		 58 1.9478540051155824 59 2.1258825678302378 60 2.2580583421577827 61 2.3184952825818743
		 62 2.3003644304068724 63 2.1766135001787803 64 2.0079705358600801 65 1.8821924032848687
		 66 1.8555041551589966 67 1.8555041551589966 68 1.8555041551589966 69 1.8555041551589966
		 70 1.8555041551589966 71 1.8555041551589966 72 1.8555041551589966 73 1.8555041551589966
		 74 1.8555041551589966 75 1.8555041551589966 76 1.8555041551589966 80 0.77058619260787964
		 81 1.2543092015859822 82 2.1007172776779952 83 2.0472593594909965 84 1.8755811219154592
		 85 2.4800595886674777 86 1.5579590797480194 87 0.71227089041958325 88 0.38590820260575953
		 89 -0.40166729544108981 90 2.796886918809387 91 6.6058543205261477 92 10.483686825200413
		 93 14.495739982585224 94 17.279399630469587 95 18.35593712070283 96 24.47765815858126
		 97 22.603428526294095 98 13.080776043050683 99 5.6627748794725798 100 2.5667905025387063
		 101 2.0721126079843182 102 2.2490401268005371 103 2.1049850173166833 104 3.2231885530450319
		 105 6.7497327093598019 106 7.8769746759405983 107 1.6689689130870511 108 -0.66006760986639679
		 109 0.039535134104983355 110 0.70057213711439004 111 0.81165260076522827 112 0.81165260076522827
		 113 0.81165260076522827 114 0.81165260076522827 115 0.81165260076522827 116 0.81165260076522827
		 117 0.81165260076522827 118 0.81165260076522827 119 0.81165260076522827 120 0.81165260076522827
		 121 0.81165260076522827 122 0.81165260076522827 123 0.81165260076522827 127 0.77058619260787964
		 128 1.0900282637200038 129 1.7087141245785233 130 2.2894726585556229 131 2.3582797404682565
		 132 1.9399506708031884 133 1.6184030456159295 134 1.7925992677455187 135 3.1087724995089574
		 136 6.4241109676358708 137 12.097672904650713 138 20.131316689286535 139 25.380084063325612
		 140 23.058596893310494 141 13.240839920999026 142 6.5748794673149185 143 3.8926594997644495
		 144 2.4833441273578711 145 1.8495057011712952 146 1.7009357849596709 147 1.804104708051089
		 148 1.9799979110834629 149 2.1324986693135322 150 2.2208314016044741 151 2.1971513972092787
		 152 2.0107278176188235 153 1.7284125089645386 154 1.980458968510701 155 4.0193454054708129
		 156 6.5311742710789327 157 5.6646422753347574 158 2.8916560101321807 159 1.3154021828327607
		 160 1.1912729972682028 161 1.532512657770843 162 1.808527831418375 163 1.8555041551589966
		 164 1.8555041551589966 165 1.8555041551589966 166 1.8555041551589966 167 1.8555041551589966
		 168 1.8555041551589966 169 1.8555041551589966 170 1.8555041551589966 171 1.8555041551589966
		 172 1.8555041551589966 173 1.8555041551589966 174 1.8555041551589966 175 1.8555041551589966;
createNode animCurveTA -n "J_hipCushion_R_rotateZ";
	rename -uid "657ECF59-4D13-5E93-8B54-60BB5D8FF41E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.5159292221069336 2 -3.3800140988486151
		 3 -3.5786190933184265 4 -5.023029798542785 5 -5.3513951908789794 6 -4.4552238129930704
		 7 -3.2502509639938331 8 -2.8543092403411867 9 -2.7876859459887182 10 -3.5933872240183828
		 11 -5.7159027647810037 12 -6.5363440641225594 13 -6.5276133098006248 14 -6.5142206812732075
		 15 -6.5071091651916504 16 -5.6439281481395165 17 -1.7017712262619078 18 4.3073158178330333
		 19 5.3178421654859491 20 1.9575858211046444 21 -1.7957214338099206 22 -3.5607726966161986
		 23 -3.8547500915267841 24 -3.8039565086364746 25 -3.8039565086364746 26 -3.8039565086364746
		 27 -3.8039565086364746 28 -3.8039565086364746 29 -3.8039565086364746 30 -3.8039565086364746
		 31 -3.8039565086364746 32 -3.8039565086364746 33 -3.8039565086364746 34 -3.8039565086364746
		 38 -3.5159292221069336 39 -3.440597474382848 40 -3.5530965541965998 41 -4.3856835556029914
		 42 -5.2719525736967929 43 -5.2615007408905772 44 -3.5652756086097841 45 -0.5114528259031238
		 46 0.78420688644925174 47 2.9989931011199302 48 7.9988430800851509 49 8.6049256800924425
		 50 3.9487401263532975 51 -1.2775728997335953 52 -4.8767401988262451 53 -6.2481913661956936
		 54 -6.5071091651916504 55 -6.5071091651916504 56 -6.5071091651916504 57 -6.4029632872164575
		 58 -6.1535327499050547 59 -5.8208127178403668 60 -5.4646562694521892 61 -5.0522071959631791
		 62 -4.6104734768908067 63 -4.2467386273322205 64 -3.9779902545879779 65 -3.8319806826920515
		 66 -3.8039565086364746 67 -3.8039565086364746 68 -3.8039565086364746 69 -3.8039565086364746
		 70 -3.8039565086364746 71 -3.8039565086364746 72 -3.8039565086364746 73 -3.8039565086364746
		 74 -3.8039565086364746 75 -3.8039565086364746 76 -3.8039565086364746 80 -3.5159292221069336
		 81 -3.3251067965881047 82 -3.3568041968196551 83 -5.6666139964445481 84 -6.1515284731550262
		 85 -3.6471214966500884 86 -1.5220383968733997 87 -3.1401840335252253 88 -3.5092226106836817
		 89 -0.67637245149390468 90 5.4245513785499986 91 3.9133774280548126 92 4.215074120865995
		 93 3.619809893143993 94 2.2569857314365471 95 1.3823307930302309 96 4.7848339015813961
		 97 8.8898255055858755 98 8.3333294470250276 99 2.790527796761086 100 -2.5100930422153347
		 101 -5.0953104673397034 102 -5.5088520050048828 103 -4.9079518609922541 104 -1.7222786712457525
		 105 4.9501590373048998 106 12.197552665574307 107 8.1212077786490369 108 0.43948450507677206
		 109 -2.9760293290963569 110 -3.5651418606622673 111 -3.5054991245269775 112 -3.5054991245269775
		 113 -3.5054991245269775 114 -3.5054991245269775 115 -3.5054991245269775 116 -3.5054991245269775
		 117 -3.5054991245269775 118 -3.5054991245269775 119 -3.5054991245269775 120 -3.5054991245269775
		 121 -3.5054991245269775 122 -3.5054991245269775 123 -3.5054991245269775 127 -3.5159292221069336
		 128 -3.4787502661773155 129 -3.371367745026554 130 -3.8079693888548269 131 -5.1102733414976544
		 132 -6.1906187219092548 133 -6.4732419817139508 134 -5.9293021204682175 135 -4.484539479308026
		 136 -2.4816008484875742 137 -0.53753442697875298 138 2.3024764549070658 139 6.1680110969713775
		 140 10.103187606811591 141 8.3644039019264387 142 4.1041996649547583 143 -0.04708558363572151
		 144 -3.6214907062590345 145 -5.6397454327989704 146 -6.3899056620835015 147 -6.4143733293187122
		 148 -6.1449093501896126 149 -5.8251666248909091 150 -5.5955941093004515 151 -5.63580211469188
		 152 -6.0497242552954376 153 -6.5071091651916504 154 -5.3955909577799641 155 -0.84682511762644552
		 156 4.6543145026312551 157 5.8233372086840038 158 2.9719829984938673 159 -0.61909622778536777
		 160 -2.9462585364393594 161 -3.7835196998167966 162 -3.8352945101699061 163 -3.8039565086364746
		 164 -3.8039565086364746 165 -3.8039565086364746 166 -3.8039565086364746 167 -3.8039565086364746
		 168 -3.8039565086364746 169 -3.8039565086364746 170 -3.8039565086364746 171 -3.8039565086364746
		 172 -3.8039565086364746 173 -3.8039565086364746 174 -3.8039565086364746 175 -3.8039565086364746;
createNode animCurveTA -n "J_hip_L_rotateX";
	rename -uid "A7825227-47E5-7221-314B-2B8CE044FA5A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -45.490570068359382 2 -45.490570068359382
		 3 -45.490570068359382 4 -45.490570068359382 5 -49.306570513389822 6 -64.466467630352511
		 7 -85.953223890395179 8 -100.82054003906228 9 -104.41378784179688 10 -104.41378784179688
		 11 -104.41378784179688 12 -103.97496908092491 13 -96.890686789512969 14 -82.680785108955604
		 15 -74.518730163574219 16 -74.518730163574219 17 -74.518730163574219 18 -74.378750518798796
		 19 -72.314147968954003 20 -67.314456605124633 21 -59.931839876682716 22 -52.001333005459053
		 23 -45.932497452716419 24 -44.598850250244141 25 -44.598850250244141 26 -44.598850250244141
		 27 -44.598850250244141 28 -44.598850250244141 29 -44.598850250244141 30 -44.598850250244141
		 31 -44.598850250244141 32 -44.598850250244141 33 -44.598850250244141 34 -44.598850250244141
		 38 -19.254596710205078 39 -28.989238650696649 40 -51.836178273842862 41 -78.483906249999222
		 42 -98.085935876211025 43 -87.026564491539744 44 -53.033992299203916 45 -21.422803430674442
		 46 -24.170841753155827 47 -25.052323837280358 48 -29.321541237563505 49 -61.405149641697442
		 50 -103.48853302001953 51 -103.48853302001953 52 -103.48853302001953 53 -103.48853302001953
		 54 -101.42118997605074 55 -90.654597350412075 56 -74.518730163574219 57 -65.18882166004795
		 58 -56.287665217165703 59 -48.170139904751792 60 -44.598850250244141 61 -44.598850250244141
		 62 -44.598850250244141 63 -44.598850250244141 64 -44.598850250244141 65 -44.598850250244141
		 66 -44.598850250244141 67 -44.598850250244141 68 -44.598850250244141 69 -44.598850250244141
		 70 -44.598850250244141 71 -44.598850250244141 72 -44.598850250244141 73 -44.598850250244141
		 74 -44.598850250244141 75 -44.598850250244141 76 -44.598850250244141 80 -45.490570068359382
		 81 -56.076422391136347 82 -77.828736301762646 83 -97.23502345101393 84 -104.11786258264139
		 85 -99.486298899190103 86 -89.02607497114721 87 -78.835854939830597 88 -76.901097987418126
		 89 -86.653536462744597 90 -99.550522018659834 91 -104.43535690307617 92 -104.20926352357215
		 93 -99.95136986078515 94 -92.857863334769107 95 -86.552889916390569 96 -82.90389095546432
		 97 -80.358235949561816 98 -77.544826661544647 99 -72.778379818014514 100 -63.381958355028175
		 101 -51.377213750793722 102 -44.598850250244141 103 -54.081316099536863 104 -68.425676438834657
		 105 -74.384134720490891 106 -72.351625673702728 107 -67.442945724368897 108 -60.132032960792792
		 109 -52.213231485860007 110 -46.082848189373465 111 -44.598850250244141 112 -44.598850250244141
		 113 -44.598850250244141 114 -44.598850250244141 115 -44.598850250244141 116 -44.598850250244141
		 117 -44.598850250244141 118 -44.598850250244141 119 -44.598850250244141 120 -44.598850250244141
		 121 -44.598850250244141 122 -44.598850250244141 123 -44.598850250244141 127 -45.490570068359382
		 128 -47.50505528889861 129 -52.579946379358503 130 -59.075743350325695 131 -65.601090270185423
		 132 -71.592179587461416 133 -77.544470374065156 134 -84.725879524075467 135 -92.619141188864603
		 136 -99.401817211150728 137 -103.04097313131605 138 -103.48853302001953 139 -103.48853302001953
		 140 -103.48853302001953 141 -103.48853302001953 142 -103.48853302001953 143 -106.87582314355029
		 144 -111.74759923989433 145 -117.66231763687283 146 -132.02720413176857 147 -134.58443374903683
		 148 -127.83213963670102 149 -118.77506139120771 150 -110.22049615889203 151 -94.512901368795255
		 152 -67.037342505204975 153 -44.598850250244141 154 -54.836674898117806 155 -69.702142749442814
		 156 -74.324972362109605 157 -72.656177425656921 158 -68.619055678572025 159 -62.801457909499618
		 160 -55.887347616760117 161 -49.469228130189826 162 -45.301920502331811 163 -44.598850250244141
		 164 -44.598850250244141 165 -44.598850250244141 166 -44.598850250244141 167 -44.598850250244141
		 168 -44.598850250244141 169 -44.598850250244141 170 -44.598850250244141 171 -44.598850250244141
		 172 -44.598850250244141 173 -44.598850250244141 174 -44.598850250244141 175 -44.598850250244141;
createNode animCurveTA -n "J_hip_L_rotateY";
	rename -uid "58D91BF3-4665-A6F4-ED70-E5BA5E395F1D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.0024950504302979 2 -2.0024950504302979
		 3 -2.0024950504302979 4 -2.0024950504302979 5 -1.6396893795913419 6 -0.86883132148533149
		 7 -3.8104553233615235 8 -10.99944271087632 9 -13.485391616821289 10 -13.485391616821289
		 11 -13.485391616821289 12 -12.820124700985252 13 -4.2200544643711684 14 -0.38037635045118218
		 15 -0.70161807537078857 16 -0.70161807537078857 17 -0.70161807537078857 18 -0.72231647026539358
		 19 -1.0020088851708799 20 -1.502596827857906 21 -1.9261267090123968 22 -2.1151556580084931
		 23 -2.137543191106952 24 -2.1284618377685547 25 -2.1284618377685547 26 -2.1284618377685547
		 27 -2.1284618377685547 28 -2.1284618377685547 29 -2.1284618377685547 30 -2.1284618377685547
		 31 -2.1284618377685547 32 -2.1284618377685547 33 -2.1284618377685547 34 -2.1284618377685547
		 38 -0.94214785099029541 39 -0.32541865090658245 40 0.066856466503641909 41 -5.3687073850628888
		 42 -11.987011091550306 43 -28.343593115808648 44 -38.088681448644607 45 -15.109689822865544
		 46 15.24139240203815 47 16.547072963714896 48 -15.251883435776042 49 -37.006436774336102
		 50 -13.465778350830078 51 -13.465778350830078 52 -13.465778350830078 53 -13.465778350830078
		 54 -11.205242174478695 55 -1.6953981096166484 56 -0.70161807537078857 57 -1.8393987054218977
		 58 -2.4665479678240043 59 -2.3781659720412214 60 -2.1284618377685547 61 -2.1284618377685547
		 62 -2.1284618377685547 63 -2.1284618377685547 64 -2.1284618377685547 65 -2.1284618377685547
		 66 -2.1284618377685547 67 -2.1284618377685547 68 -2.1284618377685547 69 -2.1284618377685547
		 70 -2.1284618377685547 71 -2.1284618377685547 72 -2.1284618377685547 73 -2.1284618377685547
		 74 -2.1284618377685547 75 -2.1284618377685547 76 -2.1284618377685547 80 -2.0024950504302979
		 81 -1.074596329887314 82 -2.468965687835829 83 -10.241201557407713 84 -10.864150687991334
		 85 -4.1577222068116058 86 -0.58280911958239612 87 -0.2290321922271788 88 -0.43211699734499281
		 89 -0.82769325234694147 90 -6.0410330244981836 91 -13.276186132430997 92 -7.506743775489169
		 93 -1.2507832981249081 94 1.4262879203440504 95 1.6164795576283748 96 1.101843797782438
		 97 0.52154848063393422 98 -0.12734659345440055 99 -0.89206519804641959 100 -1.750606418032008
		 101 -2.1496106817608784 102 -2.1284618377685547 103 -2.046130738719989 104 -1.3571885645555599
		 105 -0.72152032356139295 106 -0.99712778409624325 107 -1.4933858706018059 108 -1.9171272668856241
		 109 -2.1131883843237027 110 -2.1377344546001789 111 -2.1284618377685547 112 -2.1284618377685547
		 113 -2.1284618377685547 114 -2.1284618377685547 115 -2.1284618377685547 116 -2.1284618377685547
		 117 -2.1284618377685547 118 -2.1284618377685547 119 -2.1284618377685547 120 -2.1284618377685547
		 121 -2.1284618377685547 122 -2.1284618377685547 123 -2.1284618377685547 127 -2.0024950504302979
		 128 -2.1097207161674643 129 -2.2463280065466118 130 -2.1406572725205768 131 -1.6896967540366306
		 132 -1.0064112695225063 133 -0.36613192080675572 134 -0.23460504428505932 135 -1.5258270563994027
		 136 -5.1558906492077377 137 -10.708151193546978 138 -13.465778350830078 139 -13.465778350830078
		 140 -13.465778350830078 141 -13.465778350830078 142 -13.465778350830078 143 -17.63287231636043
		 144 -29.035960530995652 145 -37.533970901748681 146 -30.081987881937895 147 -27.767598665068686
		 148 -30.913217362511094 149 -29.987334822781296 150 -21.286912221938028 151 -9.9813769362665727
		 152 -1.0794857173631114 153 -2.1284618377685547 154 -2.0284367815869535 155 -1.2629523273738668
		 156 -0.73057896328162197 157 -0.9632367686098996 158 -1.3932851973088274 159 -1.8021313540105348
		 160 -2.0528104916802876 161 -2.1367997063589947 162 -2.1338522469048598 163 -2.1284618377685547
		 164 -2.1284618377685547 165 -2.1284618377685547 166 -2.1284618377685547 167 -2.1284618377685547
		 168 -2.1284618377685547 169 -2.1284618377685547 170 -2.1284618377685547 171 -2.1284618377685547
		 172 -2.1284618377685547 173 -2.1284618377685547 174 -2.1284618377685547 175 -2.1284618377685547;
createNode animCurveTA -n "J_hip_L_rotateZ";
	rename -uid "CCF244C9-41BB-5B77-7B3D-578067402C11";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 8.0616178512573242 2 8.0616178512573242
		 3 8.0616178512573242 4 8.0616178512573242 5 8.1179308003933297 6 6.7658683880098973
		 7 1.8729962426119378 8 -1.0249630937576228 9 -1.1408811807632446 10 -1.1408811807632446
		 11 -1.1408811807632446 12 -0.74196951939582978 13 4.779088883868166 14 10.023441307598221
		 15 11.255105972290039 16 11.255105972290039 17 11.255105972290039 18 11.23201810073852
		 19 10.903668442721274 20 10.205009223397084 21 9.3763678329574969 22 8.6565848451439162
		 23 8.1445216581124011 24 8.0294780731201172 25 8.0294780731201172 26 8.0294780731201172
		 27 8.0294780731201172 28 8.0294780731201172 29 8.0294780731201172 30 8.0294780731201172
		 31 8.0294780731201172 32 8.0294780731201172 33 8.0294780731201172 34 8.0294780731201172
		 38 7.1115207672119141 39 6.9684660307811592 40 2.8136357428712468 41 -3.756765584945672
		 42 -2.8767358859974799 43 -10.959886772207733 44 -31.328251703904126 45 -48.393465693051908
		 46 -43.754872618510056 47 -42.617588806152227 48 -44.658326090841875 49 -26.556768615752624
		 50 -1.3564999103546143 51 -1.3564999103546143 52 -1.3564999103546143 53 -1.3564999103546143
		 54 0.29461186752043539 55 7.6341408619346378 56 11.255105972290039 57 10.729492643263834
		 58 9.5704561589444896 59 8.4654124839938056 60 8.0294780731201172 61 8.0294780731201172
		 62 8.0294780731201172 63 8.0294780731201172 64 8.0294780731201172 65 8.0294780731201172
		 66 8.0294780731201172 67 8.0294780731201172 68 8.0294780731201172 69 8.0294780731201172
		 70 8.0294780731201172 71 8.0294780731201172 72 8.0294780731201172 73 8.0294780731201172
		 74 8.0294780731201172 75 8.0294780731201172 76 8.0294780731201172 80 8.0616178512573242
		 81 7.7073752628803689 82 2.9514120648311932 83 -2.0643848540045582 84 0.59461062744241011
		 85 5.3187770540344603 86 9.0870938699849368 87 10.982758306143232 88 11.076580232944233
		 89 8.9639997277631629 90 3.368092737090949 91 -0.99674683213231652 92 3.1187820343816219
		 93 8.2763073629667261 94 11.349128557092135 95 12.38223020599937 96 12.407703516418426
		 97 12.167083009509831 98 11.732245050139179 99 11.01460940679887 100 9.803114799549018
		 101 8.6090794960657675 102 8.0294780731201172 103 8.8554396534452824 104 10.383360698352901
		 105 11.232906156693183 106 10.909535526973853 107 10.220709373630632 108 9.3971111321205996
		 109 8.6744534810124723 110 8.1572142230572382 111 8.0294780731201172 112 8.0294780731201172
		 113 8.0294780731201172 114 8.0294780731201172 115 8.0294780731201172 116 8.0294780731201172
		 117 8.0294780731201172 118 8.0294780731201172 119 8.0294780731201172 120 8.0294780731201172
		 121 8.0294780731201172 122 8.0294780731201172 123 8.0294780731201172 127 8.0616178512573242
		 128 8.2748056772971541 129 8.8527361665769781 130 9.6742460349506114 131 10.523652527803906
		 132 11.112011203929679 133 11.084416341094341 134 10.04331661001188 135 7.6625142948701166
		 136 4.0513553795902064 137 0.21132773141397254 138 -1.3564999103546143 139 -1.3564999103546143
		 140 -1.3564999103546143 141 -1.3564999103546143 142 -1.3564999103546143 143 -1.3783912050936979
		 144 1.7072118728503307 145 9.8959578511792756 146 15.413574868314099 147 15.690563434329201
		 148 12.515695831622157 149 6.091015180125142 150 0.39433940525799843 151 0.57443836573815055
		 152 5.9826633878914119 153 8.0294780731201172 154 8.9238435746455149 155 10.540685098836247
		 156 11.223008495704661 157 10.954328460650773 158 10.374396946133405 159 9.6701831437495187
		 160 8.9937269763881655 161 8.4427577837571874 162 8.0903733475305604 163 8.0294780731201172
		 164 8.0294780731201172 165 8.0294780731201172 166 8.0294780731201172 167 8.0294780731201172
		 168 8.0294780731201172 169 8.0294780731201172 170 8.0294780731201172 171 8.0294780731201172
		 172 8.0294780731201172 173 8.0294780731201172 174 8.0294780731201172 175 8.0294780731201172;
createNode animCurveTA -n "J_hip_R_rotateX";
	rename -uid "3C5F61D5-43D2-671F-E2C3-149A93B9EA24";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -19.254596710205078 2 -32.978693170716248
		 3 -57.887688074589384 4 -72.775205919171782 5 -74.940502340816295 6 -71.773738925797545
		 7 -63.85230578275614 8 -55.869765838623181 9 -58.215950796451509 10 -72.831266034017787
		 11 -84.020823673326191 12 -85.979223530905585 13 -85.719938447134837 14 -85.325245571214325
		 15 -85.117408752441406 16 -91.855980947027291 17 -101.84047733766212 18 -102.68840748596172
		 19 -95.479958508452668 20 -84.842373128177357 21 -70.574343827335454 22 -56.809464448573522
		 23 -46.807198292544072 24 -44.598850250244141 25 -44.598850250244141 26 -44.598850250244141
		 27 -44.598850250244141 28 -44.598850250244141 29 -44.598850250244141 30 -44.598850250244141
		 31 -44.598850250244141 32 -44.598850250244141 33 -44.598850250244141 34 -44.598850250244141
		 38 -19.254596710205078 39 -26.846617144643066 40 -43.313863378758086 41 -59.033085403441987
		 42 -70.125494561513662 43 -82.459290832471495 44 -101.15811414350084 45 -122.12614584952604
		 46 -135.34803133319014 47 -128.70898162841829 48 -107.71814748314449 49 -106.00856578821049
		 50 -103.47600379943879 51 -98.709407884714295 52 -92.647420393184944 53 -87.337235717773311
		 54 -85.117408752441406 55 -85.117408752441406 56 -85.117408752441406 57 -84.039062254483923
		 58 -81.422172269107406 59 -77.850911674304754 60 -74.043361757790862 61 -69.328913581458892
		 62 -63.059346050619325 63 -55.879666324168177 64 -49.291780574589588 65 -45.360743766074222
		 66 -44.598850250244141 67 -44.598850250244141 68 -44.598850250244141 69 -44.598850250244141
		 70 -44.598850250244141 71 -44.598850250244141 72 -44.598850250244141 73 -44.598850250244141
		 74 -44.598850250244141 75 -44.598850250244141 76 -44.598850250244141 80 -19.254596710205078
		 81 -35.553863910869026 82 -65.460303774935795 83 -83.194924908398079 84 -85.595891303107848
		 85 -78.326215535754457 86 -53.152672244594442 87 -21.844121655980118 88 -14.48728649446269
		 89 -40.264058018340563 90 -78.186275584330033 91 -104.88892440795905 92 -116.4540246051023
		 93 -126.38179450066912 94 -133.74136893710977 95 -137.01541692286128 96 -121.30110746124127
		 97 -105.11183798767267 98 -105.33203416712757 99 -101.59741610019705 100 -91.715036994032673
		 101 -80.435414191654672 102 -74.518730163574219 103 -83.72351705975457 104 -98.895980063257056
		 105 -101.67021738125331 106 -83.098035837445579 107 -71.645612709916321 108 -53.534485022838417
		 109 -34.732174292668475 110 -21.514739850994808 111 -18.361370086669922 112 -18.361370086669922
		 113 -18.361370086669922 114 -18.361370086669922 115 -18.361370086669922 116 -18.361370086669922
		 117 -18.361370086669922 118 -18.361370086669922 119 -18.361370086669922 120 -18.361370086669922
		 121 -18.361370086669922 122 -18.361370086669922 123 -18.361370086669922 127 -19.254596710205078
		 128 -25.606178724162138 129 -40.914805386865069 130 -58.644956567830555 131 -72.421247067335116
		 132 -81.025186314926529 133 -89.410573340970586 134 -101.19181537633399 135 -115.07923050584564
		 136 -128.28847062383301 137 -136.92364517912571 138 -132.12410051309584 139 -113.98995148113795
		 140 -99.568724792480197 141 -103.87239224489716 142 -103.59780518119186 143 -100.534707308633
		 144 -96.984336593309791 145 -92.40360919186854 146 -87.623638850620878 147 -83.525822583776062
		 148 -80.05643750492392 149 -77.129352751478891 150 -75.21683241786765 151 -75.68476044467694
		 152 -79.70550383991457 153 -85.117408752441406 154 -95.332837731717802 155 -103.84241692777894
		 156 -102.13859747003387 157 -95.881933203288241 158 -87.311788752280222 159 -75.79162554959845
		 160 -63.29902730812023 161 -52.58540343632518 162 -45.76088273046458 163 -44.598850250244141
		 164 -44.598850250244141 165 -44.598850250244141 166 -44.598850250244141 167 -44.598850250244141
		 168 -44.598850250244141 169 -44.598850250244141 170 -44.598850250244141 171 -44.598850250244141
		 172 -44.598850250244141 173 -44.598850250244141 174 -44.598850250244141 175 -44.598850250244141;
createNode animCurveTA -n "J_hip_R_rotateY";
	rename -uid "F7F13F96-4A3F-914B-FF0F-AC993BA70B07";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.94214785099029541 2 1.6007887861290788
		 3 2.231263204943434 4 1.1806757976088886 5 0.63791053327085112 6 0.98904315391289821
		 7 0.50600593791260495 8 -1.0868755254745146 9 -0.84052965862287066 10 0.62568561139268164
		 11 -0.60146353548380926 12 -1.5936725986864486 13 -1.5364558984381831 14 -1.4493017353239113
		 15 -1.4033768177032471 16 -0.82777588604993391 17 4.4463528287307987 18 13.793548326492392
		 19 12.803436938509703 20 5.4293161561025807 21 1.1556738313908066 22 0.92162386222065484
		 23 1.8586943107498777 24 2.1284618377685547 25 2.1284618377685547 26 2.1284618377685547
		 27 2.1284618377685547 28 2.1284618377685547 29 2.1284618377685547 30 2.1284618377685547
		 31 2.1284618377685547 32 2.1284618377685547 33 2.1284618377685547 34 2.1284618377685547
		 38 0.94214785099029541 39 1.6667618388663357 40 2.6748268685713898 41 2.5389754700661107
		 42 1.28282058782373 43 0.26552572929914137 44 1.928976765060086 45 9.5816492211087692
		 46 19.972232511219946 47 33.916294250487994 48 44.854335498216201 49 30.008457175133881
		 50 13.4400818985707 51 4.4780505863614248 52 -0.060038947819036625 53 -1.3146376061439564
		 54 -1.4033768177032471 55 -1.4033768177032471 56 -1.4033768177032471 57 -1.1598139080290499
		 58 -0.59290703291539659 59 0.11934896801505972 60 0.76775705801803507 61 1.3483513367042235
		 62 1.848771884140916 63 2.1065560564143251 64 2.1728200633991124 65 2.1407485886146214
		 66 2.1284618377685547 67 2.1284618377685547 68 2.1284618377685547 69 2.1284618377685547
		 70 2.1284618377685547 71 2.1284618377685547 72 2.1284618377685547 73 2.1284618377685547
		 74 2.1284618377685547 75 2.1284618377685547 76 2.1284618377685547 80 0.94214785099029541
		 81 1.4324624318361185 82 2.0133784399479695 83 -0.18946351851032264 84 -0.93161890171413853
		 85 2.0468629639213747 86 2.213236604907443 87 0.81814045395474166 88 0.33935747165062069
		 89 -0.70572294973832761 90 8.4213745764071835 91 13.721310806274451 92 19.534565781288414
		 93 24.228651213203264 94 26.166599928092008 95 26.42522698804067 96 40.800715078237197
		 97 43.438788612968125 98 27.59562303991898 99 11.41227800822902 100 2.580948946239491
		 101 0.365324234449797 102 0.70161807537078857 103 0.41690104735415506 104 4.028421537261508
		 105 14.81089601177359 106 21.702067317230384 107 7.8185400317740168 108 -0.97660799112383812
		 109 -0.79300312859629052 110 0.72373992481661542 111 1.0534497499465942 112 1.0534497499465942
		 113 1.0534497499465942 114 1.0534497499465942 115 1.0534497499465942 116 1.0534497499465942
		 117 1.0534497499465942 118 1.0534497499465942 119 1.0534497499465942 120 1.0534497499465942
		 121 1.0534497499465942 122 1.0534497499465942 123 1.0534497499465942 127 0.94214785099029541
		 128 1.3818464369232353 129 2.1295773389184487 130 2.4121448701911707 131 1.2349938682404773
		 132 -0.61024444164976832 133 -1.7825971014635469 134 -1.6449229001901318 135 0.98309163387703413
		 136 6.9707688493639264 137 16.057343445468817 138 30.626167474212256 139 44.46103164127895
		 140 45.493813476562487 141 28.043937104118502 142 13.860529698243553 143 6.3478855062808552
		 144 1.4223277477757126 145 -0.93857375414934063 146 -1.4969125655634088 147 -1.126180774141804
		 148 -0.46010630009196646 149 0.1649542556541202 150 0.5628498393372795 151 0.47072346527526199
		 152 -0.32641460438731662 153 -1.4033768177032471 154 -0.663570161283485 155 5.8366964996980908
		 156 14.243251732296205 157 13.773670595889895 158 7.0412203564784432 159 1.9838758706444353
		 160 0.66870461402980541 161 1.2330529308767506 162 1.9831140758147818 163 2.1284618377685547
		 164 2.1284618377685547 165 2.1284618377685547 166 2.1284618377685547 167 2.1284618377685547
		 168 2.1284618377685547 169 2.1284618377685547 170 2.1284618377685547 171 2.1284618377685547
		 172 2.1284618377685547 173 2.1284618377685547 174 2.1284618377685547 175 2.1284618377685547;
createNode animCurveTA -n "J_hip_R_rotateZ";
	rename -uid "AA6371D5-4A53-013B-8390-25A1A452F579";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -7.1115207672119141 2 -6.9988748214617882
		 3 -7.7259404779393854 4 -10.430956992313199 5 -10.919704569212813 6 -9.2309199366398982
		 7 -6.6494522442298871 8 -5.4417308082580647 9 -5.3692260384906287 10 -7.4049953729972824
		 11 -11.198643122755367 12 -12.444267167456296 13 -12.451320559876308 14 -12.461630476357985
		 15 -12.466812133789062 16 -10.9520605616582 17 -5.5674670368262129 18 1.953251846790464
		 19 4.9383189715244242 20 1.7787636690464614 21 -3.9718194811084189 22 -7.3507695635782362
		 23 -8.0958180944530351 24 -8.0294780731201172 25 -8.0294780731201172 26 -8.0294780731201172
		 27 -8.0294780731201172 28 -8.0294780731201172 29 -8.0294780731201172 30 -8.0294780731201172
		 31 -8.0294780731201172 32 -8.0294780731201172 33 -8.0294780731201172 34 -8.0294780731201172
		 38 -7.1115207672119141 39 -7.0806321823888903 40 -7.6216722487178528 41 -9.4357527923583344
		 42 -10.939890935738907 43 -10.61586687058813 44 -8.0867685068051784 45 -6.7479850777087682
		 46 -12.453162140956284 47 -17.40385581970212 48 -9.8632271650834937 49 1.6142894612346852
		 50 1.3401191313355967 51 -4.6352651719489861 52 -9.734995751147272 53 -11.969121913909939
		 54 -12.466812133789062 55 -12.466812133789062 56 -12.466812133789062 57 -12.359093437391877
		 58 -12.084942439324177 59 -11.682717245123809 60 -11.186521020659768 61 -10.525152229824846
		 62 -9.7451376600946773 63 -9.0196461131281094 64 -8.4330007218463283 65 -8.0954251863640128
		 66 -8.0294780731201172 67 -8.0294780731201172 68 -8.0294780731201172 69 -8.0294780731201172
		 70 -8.0294780731201172 71 -8.0294780731201172 72 -8.0294780731201172 73 -8.0294780731201172
		 74 -8.0294780731201172 75 -8.0294780731201172 76 -8.0294780731201172 80 -7.1115207672119141
		 81 -6.8812227000259574 82 -7.2849477343644269 83 -11.254355928739775 84 -11.935593071295287
		 85 -7.9797872982768139 86 -3.5978537338916574 87 -6.3589630467794223 88 -7.0234022243866603
		 89 -1.2248056957538684 90 7.5932234971693475 91 1.0076208770274904 92 -2.7521541890268879
		 93 -8.3817142778523426 94 -13.888882749368673 95 -16.541407526685337 96 -17.739506411300816
		 97 -6.197955017927633 98 2.555668966953268 99 0.044230897678778643 100 -6.1403905392745957
		 101 -10.323635314646234 102 -11.255105972290039 103 -9.9822641358764379 104 -5.3548268412123319
		 105 2.8871196571678626 106 16.292733337147119 107 13.674800892366802 108 1.0822587907538066
		 109 -5.8197911024385069 110 -7.1970410321975207 111 -7.0959658622741699 112 -7.0959658622741699
		 113 -7.0959658622741699 114 -7.0959658622741699 115 -7.0959658622741699 116 -7.0959658622741699
		 117 -7.0959658622741699 118 -7.0959658622741699 119 -7.0959658622741699 120 -7.0959658622741699
		 121 -7.0959658622741699 122 -7.0959658622741699 123 -7.0959658622741699 127 -7.1115207672119141
		 128 -7.113283124716915 129 -7.1292770479084657 130 -8.2461804168422628 131 -10.617461677656777
		 132 -12.147628963373949 133 -12.206841803083618 134 -11.093231736293411 135 -9.5605604898224446
		 136 -9.4269498513085264 137 -12.35780740379675 138 -16.999101159180764 139 -15.59021605253219
		 140 -3.2780632047650751 141 2.771649909944037 142 1.4263271894328904 143 -3.091325406219255
		 144 -7.8954986063572488 145 -10.883437687649225 146 -12.176182212051073 147 -12.395613075535318
		 148 -12.118965593063082 149 -11.706498414812042 150 -11.383256366990055 151 -11.430137135329725
		 152 -11.97562345412962 153 -12.466812133789062 154 -10.519336132550057 155 -4.5651797345960388
		 156 2.4769308175868279 157 5.5128150935372453 158 3.0897099851759542 159 -1.926382457755162
		 160 -6.0836197264178198 161 -7.8525859658693671 162 -8.0735893330476749 163 -8.0294780731201172
		 164 -8.0294780731201172 165 -8.0294780731201172 166 -8.0294780731201172 167 -8.0294780731201172
		 168 -8.0294780731201172 169 -8.0294780731201172 170 -8.0294780731201172 171 -8.0294780731201172
		 172 -8.0294780731201172 173 -8.0294780731201172 174 -8.0294780731201172 175 -8.0294780731201172;
createNode animCurveTA -n "J_jaw_rotateX";
	rename -uid "DEEDED29-4DF2-2BA8-65B2-76810E6FE5A6";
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
	rename -uid "72433B85-4815-BDDF-5511-CD80146666E8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 57.592601776123047 2 57.592601776123047
		 3 57.592601776123047 4 57.592601776123047 5 62.737869887623219 6 81.537867676530837
		 7 104.56167315236544 8 118.93998492431621 9 122.29810333251955 10 122.29810333251955
		 11 122.29810333251955 12 121.0556866271542 13 102.96379958207322 14 78.809917392419422
		 15 65.469161987304688 16 65.469161987304688 17 65.469161987304688 18 65.522838211059579
		 19 66.151816590970867 20 66.591297991892105 21 65.286137424692853 22 62.002630664040396
		 23 58.485649211066097 24 57.592601776123047 25 57.592601776123047 26 57.592601776123047
		 27 57.592601776123047 28 57.592601776123047 29 57.592601776123047 30 57.592601776123047
		 31 57.592601776123047 32 57.592601776123047 33 57.592601776123047 34 57.592601776123047
		 38 58.623542785644524 39 70.517147843536094 40 93.847023893836081 41 113.63572753906217
		 42 121.18859102376311 43 138.72105930752471 44 158.61845312217119 45 165.32369206061324
		 46 162.99749863640153 47 162.37595825195308 48 163.09887950286085 49 154.51753617496917
		 50 122.29810333251955 51 122.29810333251955 52 122.29810333251955 53 122.29810333251955
		 54 117.01228505405973 55 91.546991890458983 56 65.469161987304688 57 58.82134499238456
		 58 57.927614935563533 59 57.845682332564358 60 57.592601776123047 61 57.592601776123047
		 62 57.592601776123047 63 57.592601776123047 64 57.592601776123047 65 57.592601776123047
		 66 57.592601776123047 67 57.592601776123047 68 57.592601776123047 69 57.592601776123047
		 70 57.592601776123047 71 57.592601776123047 72 57.592601776123047 73 57.592601776123047
		 74 57.592601776123047 75 57.592601776123047 76 57.592601776123047 80 57.592601776123047
		 81 72.281599826751943 82 98.699934690679754 83 118.48479464096292 84 117.89761760875153
		 85 103.27827985432711 86 85.924132882640606 87 70.654297181732886 88 67.993670424529213
		 89 84.362064170613095 90 108.03001872375091 91 121.97033882141108 92 111.85622078416783
		 93 94.874933606260754 94 78.267394237728752 95 67.352164795427555 96 63.820917429648283
		 97 63.452174834410307 98 64.488207375909184 99 65.599468972809447 100 65.42137906634089
		 101 61.514647200902246 102 57.592601776123047 103 62.709403373854585 104 66.283127101671141
		 105 65.520773599342419 106 66.141645167282661 107 66.60214850972298 108 65.337557831949113
		 109 62.11518757136345 110 58.579222965104279 111 57.592601776123047 112 57.592601776123047
		 113 57.592601776123047 114 57.592601776123047 115 57.592601776123047 116 57.592601776123047
		 117 57.592601776123047 118 57.592601776123047 119 57.592601776123047 120 57.592601776123047
		 121 57.592601776123047 122 57.592601776123047 123 57.592601776123047 127 57.592601776123047
		 128 58.233946122909046 129 59.511762287269683 130 60.375241877756956 131 60.813953916797878
		 132 62.587570634154154 133 68.519097506805281 134 79.401971537064881 135 92.869313060682302
		 136 106.62016228948235 137 118.11760954744959 138 122.29810333251955 139 122.29810333251955
		 140 122.29810333251955 141 122.29810333251955 142 122.29810333251955 143 126.77689417375832
		 144 137.42180001489891 145 145.35821946186917 146 139.91849774923136 147 138.07426340610473
		 148 140.02253347941817 149 138.37097409950962 150 129.9833848705197 151 113.35094763784554
		 152 85.043564680193199 153 57.592601776123047 154 63.024505046549059 155 66.376277118592043
		 156 65.545480247568918 157 66.094963532788441 158 66.606126278312843 159 66.056980444865943
		 160 63.849754005321849 161 60.641332123182316 162 58.068494648531193 163 57.592601776123047
		 164 57.592601776123047 165 57.592601776123047 166 57.592601776123047 167 57.592601776123047
		 168 57.592601776123047 169 57.592601776123047 170 57.592601776123047 171 57.592601776123047
		 172 57.592601776123047 173 57.592601776123047 174 57.592601776123047 175 57.592601776123047;
createNode animCurveTA -n "J_knee_L_rotateY";
	rename -uid "50789247-4F7C-FC10-90EB-ABB4140C7573";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 3.7064547538757329 2 3.7064547538757329
		 3 3.7064547538757329 4 3.7064547538757329 5 4.0375859082041385 6 5.2474865928931074
		 7 6.7292163414148112 8 7.6545532493591182 9 7.8706698417663565 10 7.8706698417663565
		 11 7.8706698417663565 12 7.7907123736787636 13 6.626383479714427 14 5.0719253693186577
		 15 4.2133622169494629 16 4.2133622169494629 17 4.2133622169494629 18 4.216816581726075
		 19 4.2572951338424971 20 4.2855786160765854 21 4.2015830856559662 22 3.9902681826455431
		 23 3.7639277667618121 24 3.7064547538757329 25 3.7064547538757329 26 3.7064547538757329
		 27 3.7064547538757329 28 3.7064547538757329 29 3.7064547538757329 30 3.7064547538757329
		 31 3.7064547538757329 32 3.7064547538757329 33 3.7064547538757329 34 3.7064547538757329
		 38 3.772802352905273 39 4.5382325230666591 40 6.0396599152907013 41 7.3131903457641387
		 42 7.79926567347845 43 9.0932021710539175 44 9.7660373560701217 45 9.4410503953687233
		 46 9.5537947381556396 47 9.5839200973510756 48 9.5488818301108438 49 9.9647982178001815
		 50 7.8706698417663565 51 7.8706698417663565 52 7.8706698417663565 53 7.8706698417663565
		 54 7.5304934766083065 55 5.8916382408968824 56 4.2133622169494629 57 3.7855322424803828
		 58 3.7280148657892838 59 3.7227419400154322 60 3.7064547538757329 61 3.7064547538757329
		 62 3.7064547538757329 63 3.7064547538757329 64 3.7064547538757329 65 3.7064547538757329
		 66 3.7064547538757329 67 3.7064547538757329 68 3.7064547538757329 69 3.7064547538757329
		 70 3.7064547538757329 71 3.7064547538757329 72 3.7064547538757329 73 3.7064547538757329
		 74 3.7064547538757329 75 3.7064547538757329 76 3.7064547538757329 80 3.7064547538757329
		 81 4.6517861893134995 82 6.3519760301922004 83 7.6252592672194854 84 7.5874704661969394
		 85 6.6466220097108115 86 5.5297708462989732 87 4.5470586855314261 88 4.3758304808585651
		 89 5.42924168134219 90 6.9524269930805671 91 7.8495760917663544 92 7.1986675796265498
		 93 6.1058124551276025 94 5.0370106149568992 95 4.3345452541112675 96 4.1072869625728137
		 97 4.0835558085214494 98 4.150231293111835 99 4.2217482430983564 100 4.210286755840599
		 101 3.9588635141650803 102 3.7064547538757329 103 4.0357538103570798 104 4.265745799919376
		 105 4.2166837124313625 106 4.2566405386797026 107 4.2862769161754724 108 4.2048923229832633
		 109 3.9975119364707692 110 3.7699498459680574 111 3.7064547538757329 112 3.7064547538757329
		 113 3.7064547538757329 114 3.7064547538757329 115 3.7064547538757329 116 3.7064547538757329
		 117 3.7064547538757329 118 3.7064547538757329 119 3.7064547538757329 120 3.7064547538757329
		 121 3.7064547538757329 122 3.7064547538757329 123 3.7064547538757329 127 3.7064547538757329
		 128 3.7477291856286463 129 3.8299648744761967 130 3.8855352663461646 131 3.9137693898275425
		 132 4.0279132043301606 133 4.4096450369100557 134 5.1100277411402706 135 5.9767379349494245
		 136 6.8616936025959561 137 7.6016286278409586 138 7.8706698417663565 139 7.8706698417663565
		 140 7.8706698417663565 141 7.8706698417663565 142 7.8706698417663565 143 8.1589094512803175
		 144 8.8683785951859893 145 9.4239466029794805 146 9.0046553572708294 147 8.8859671499964303
		 148 9.0113512444958452 149 8.905063122464691 150 8.3652674631385331 151 7.2948628692863418
		 152 5.4731008133932626 153 3.7064547538757329 154 4.0560326245203964 155 4.2717405902739296
		 156 4.2182736388511799 157 4.2536362304786852 158 4.2865326605572989 159 4.2511917985975733
		 160 4.1091426679390635 161 3.9026599830206594 162 3.7370813656806146 163 3.7064547538757329
		 164 3.7064547538757329 165 3.7064547538757329 166 3.7064547538757329 167 3.7064547538757329
		 168 3.7064547538757329 169 3.7064547538757329 170 3.7064547538757329 171 3.7064547538757329
		 172 3.7064547538757329 173 3.7064547538757329 174 3.7064547538757329 175 3.7064547538757329;
createNode animCurveTA -n "J_knee_L_rotateZ";
	rename -uid "9CCB0649-4910-8373-D8F9-F192DBA3F71F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -18.53227424621582 2 -18.53227424621582
		 3 -18.53227424621582 4 -18.53227424621582 5 -20.187929466083865 6 -26.237432881253195
		 7 -33.646083487254359 8 -38.272767395019471 9 -39.353351593017578 10 -39.353351593017578
		 11 -39.353351593017578 12 -38.953563999166207 13 -33.131916554519279 14 -25.359626804604858
		 15 -21.066810607910156 16 -21.066810607910156 17 -21.066810607910156 18 -21.084082431793217
		 19 -21.286475517204824 20 -21.427894034057253 21 -21.007916757108415 22 -19.951341651626983
		 23 -18.819639271619366 24 -18.53227424621582 25 -18.53227424621582 26 -18.53227424621582
		 27 -18.53227424621582 28 -18.53227424621582 29 -18.53227424621582 30 -18.53227424621582
		 31 -18.53227424621582 32 -18.53227424621582 33 -18.53227424621582 34 -18.53227424621582
		 38 -18.864011764526367 39 -22.691162615333297 40 -30.198299627329924 41 -36.565951995849495
		 42 -38.99632894961043 43 -43.624648035143871 44 -37.736808439462713 45 -28.201828646290164
		 46 -31.509710524370725 47 -32.393559494018625 48 -31.365553321322619 49 -43.568392763395174
		 50 -39.353351593017578 51 -39.353351593017578 52 -39.353351593017578 53 -39.353351593017578
		 54 -37.652469396663214 55 -29.458191567216385 56 -21.066810607910156 57 -18.927661159418047
		 58 -18.64007362347882 59 -18.613709655367597 60 -18.53227424621582 61 -18.53227424621582
		 62 -18.53227424621582 63 -18.53227424621582 64 -18.53227424621582 65 -18.53227424621582
		 66 -18.53227424621582 67 -18.53227424621582 68 -18.53227424621582 69 -18.53227424621582
		 70 -18.53227424621582 71 -18.53227424621582 72 -18.53227424621582 73 -18.53227424621582
		 74 -18.53227424621582 75 -18.53227424621582 76 -18.53227424621582 80 -18.53227424621582
		 81 -23.258930119053307 82 -31.759881381852264 83 -38.126296955793137 84 -37.937353337463051
		 85 -33.233109378834236 86 -27.648853371070398 87 -22.735293411040818 88 -21.879151927455673
		 89 -27.146207929873796 90 -34.762134488565692 91 -39.247882652282691 92 -35.993337586263401
		 93 -30.529063423587985 94 -25.185052045545479 95 -21.672726538599644 96 -20.536433395171649
		 97 -20.417778088932934 98 -20.751155598646921 99 -21.108741114473673 100 -21.051435087862505
		 101 -19.79431826137359 102 -18.53227424621582 103 -20.178768757401706 104 -21.328728544326061
		 105 -21.083418085319657 106 -21.283202533006669 107 -21.43138553455168 108 -21.024462924751294
		 109 -19.987560564177404 110 -18.849749591467347 111 -18.53227424621582 112 -18.53227424621582
		 113 -18.53227424621582 114 -18.53227424621582 115 -18.53227424621582 116 -18.53227424621582
		 117 -18.53227424621582 118 -18.53227424621582 119 -18.53227424621582 120 -18.53227424621582
		 121 -18.53227424621582 122 -18.53227424621582 123 -18.53227424621582 127 -18.53227424621582
		 128 -18.738646167657805 129 -19.149824840745968 130 -19.427676347782011 131 -19.568846948001674
		 132 -20.139564824916857 133 -22.048225237187872 134 -25.5501394133796 135 -29.88368885611747
		 136 -34.308469032423567 137 -38.008142329454408 138 -39.353351593017578 139 -39.353351593017578
		 140 -39.353351593017578 141 -39.353351593017578 142 -39.353351593017578 143 -40.794546510287674
		 144 -44.176903124128337 145 -46.651772042871315 146 -45.023278514935072 147 -44.429839037142628
		 148 -45.056757868893328 149 -44.525315476904126 150 -41.826338798012131 151 -36.474315805798923
		 152 -27.365503332300136 153 -18.53227424621582 154 -20.280162956622103 155 -21.358702239263632
		 156 -21.091368262466119 157 -21.26818077017013 158 -21.432664733297976 159 -21.255959544761645
		 160 -20.545712739894178 161 -19.513300161921261 162 -18.685407501269367 163 -18.53227424621582
		 164 -18.53227424621582 165 -18.53227424621582 166 -18.53227424621582 167 -18.53227424621582
		 168 -18.53227424621582 169 -18.53227424621582 170 -18.53227424621582 171 -18.53227424621582
		 172 -18.53227424621582 173 -18.53227424621582 174 -18.53227424621582 175 -18.53227424621582;
createNode animCurveTA -n "J_knee_R_rotateX";
	rename -uid "B1D1DE2A-4427-FB57-07BF-488DEB7FDA0C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 58.623542785644524 2 68.852539213842306
		 3 77.054905939413388 4 70.147457452816028 5 67.725070052095163 6 75.561725796290915
		 7 82.760086647805679 8 84.566560241699221 9 85.711791779631611 10 84.715322117617319
		 11 74.135130145111788 12 66.467483520507812 13 66.467483520507812 14 66.467483520507812
		 15 66.467483520507812 16 79.9339802639239 17 104.30231064138628 18 122.89393424987809
		 19 123.05675577839058 20 111.18794139358299 21 93.656380478826833 22 75.474707092268773
		 23 60.985288272909521 24 57.592601776123047 25 57.592601776123047 26 57.592601776123047
		 27 57.592601776123047 28 57.592601776123047 29 57.592601776123047 30 57.592601776123047
		 31 57.592601776123047 32 57.592601776123047 33 57.592601776123047 34 57.592601776123047
		 38 58.623542785644524 39 63.131236373349928 40 68.689990648308594 41 66.883896636963101
		 42 63.793533920288205 43 73.888511709285325 44 94.523160536032435 45 115.2353908633275
		 46 129.96248320652793 47 143.83842834472631 48 152.36812849515798 49 138.78515272471432
		 50 122.25264557611489 51 105.26553983306802 52 86.514183411968574 53 72.167389221191073
		 54 66.467483520507812 55 66.467483520507812 56 66.467483520507812 57 66.265612314866488
		 58 65.845597758974336 59 65.42936023838665 60 65.53939189854448 61 66.002965314359088
		 62 65.566741033073995 63 63.414944771611097 64 60.371013570440176 65 58.07586786902678
		 66 57.592601776123047 67 57.592601776123047 68 57.592601776123047 69 57.592601776123047
		 70 57.592601776123047 71 57.592601776123047 72 57.592601776123047 73 57.592601776123047
		 74 57.592601776123047 75 57.592601776123047 76 57.592601776123047 80 58.623542785644524
		 81 72.205608114946898 82 83.66372332075666 83 74.150355670727507 84 70.800324596431011
		 85 86.438684213586114 86 92.566862483981524 87 75.676616867999812 88 69.608538101585097
		 89 95.247810929871818 90 120.40766948988026 91 122.52690849304203 92 128.23145056751801
		 93 133.31186678300597 94 136.2780517797795 95 137.29024052625775 96 149.50711566626626
		 97 150.58807737259698 98 136.28368108763044 99 118.12426153914774 100 97.11735924753269
		 101 76.3866158394585 102 65.469161987304688 103 78.898831098401118 104 102.77460140421653
		 105 124.23828923541699 106 136.96351360430052 107 125.55022207235473 108 103.25792903178403
		 109 80.99752121412871 110 63.22215706450941 111 58.623542785644524 112 58.623542785644524
		 113 58.623542785644524 114 58.623542785644524 115 58.623542785644524 116 58.623542785644524
		 117 58.623542785644524 118 58.623542785644524 119 58.623542785644524 120 58.623542785644524
		 121 58.623542785644524 122 58.623542785644524 123 58.623542785644524 127 58.623542785644524
		 128 63.551198791562065 129 72.462091242573038 130 76.301661701640384 131 71.837907360021418
		 132 66.09743929286229 133 70.239314797492199 134 83.218368274092256 135 98.221010745301172
		 136 112.81724667167575 137 126.16092014487896 138 140.87655654566552 139 152.70704462868827
		 140 152.66620178222655 141 137.04732735302295 142 122.71913494564866 143 110.14066344806133
		 144 95.443431706602823 145 81.436288998525839 146 70.760693547550616 147 65.5291150464558
		 148 64.398810328970157 149 64.721353760125695 150 65.236817172449449 151 65.334926949604821
		 152 65.211694089552196 153 66.467483520507812 154 84.078315754909056 155 108.38853771514682
		 156 123.59095570749155 157 124.40956294161924 158 114.71294233147641 159 100.46110414282785
		 160 84.501019169359822 161 69.594452091625968 162 59.398980452712756 163 57.592601776123047
		 164 57.592601776123047 165 57.592601776123047 166 57.592601776123047 167 57.592601776123047
		 168 57.592601776123047 169 57.592601776123047 170 57.592601776123047 171 57.592601776123047
		 172 57.592601776123047 173 57.592601776123047 174 57.592601776123047 175 57.592601776123047;
createNode animCurveTA -n "J_knee_R_rotateY";
	rename -uid "5CD1E163-48AC-8CDB-900D-A583E7DE348E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.772802352905273 2 -4.431104272037949
		 3 -4.9589793518428777 4 -4.5144404575589432 5 -4.3585441596412844 6 -4.8628835407538151
		 7 -5.326144052140565 8 -5.4424025573730468 9 -5.5161055258486114 10 -5.451976265380778
		 11 -4.7710728170920342 12 -4.2776103019714355 13 -4.2776103019714355 14 -4.2776103019714355
		 15 -4.2776103019714355 16 -5.1442661800317477 17 -6.712524875076463 18 -7.9090154371261683
		 19 -7.9194942148887417 20 -7.1556599177440399 21 -6.0273908324059375 22 -4.8572829145225427
		 23 -3.9247957977916079 24 -3.7064547538757329 25 -3.7064547538757329 26 -3.7064547538757329
		 27 -3.7064547538757329 28 -3.7064547538757329 29 -3.7064547538757329 30 -3.7064547538757329
		 31 -3.7064547538757329 32 -3.7064547538757329 33 -3.7064547538757329 34 -3.7064547538757329
		 38 -3.772802352905273 39 -4.0629015767979784 40 -4.4206428964186699 41 -4.3044091701507696
		 42 -4.1055246659914735 43 -4.7552012895998956 44 -6.0831737596955904 45 -7.4161389487908638
		 46 -8.3639219979112376 47 -9.3863740539550573 48 -10.068975307109408 49 -8.9700690789052917
		 50 -7.8677443436895809 51 -6.7745150616873966 52 -5.5677442066231926 53 -4.644435901641824
		 54 -4.2776103019714355 55 -4.2776103019714355 56 -4.2776103019714355 57 -4.2646187118900061
		 58 -4.237587719644818 59 -4.2108003722830691 60 -4.2178819385945401 61 -4.2477157798737899
		 62 -4.2196419716911251 63 -4.0811598270377427 64 -3.8852632955020865 65 -3.7375558888227944
		 66 -3.7064547538757329 67 -3.7064547538757329 68 -3.7064547538757329 69 -3.7064547538757329
		 70 -3.7064547538757329 71 -3.7064547538757329 72 -3.7064547538757329 73 -3.7064547538757329
		 74 -3.7064547538757329 75 -3.7064547538757329 76 -3.7064547538757329 80 -3.772802352905273
		 81 -4.6468955432026853 82 -5.384299061055696 83 -4.772052537618424 84 -4.5564565156738794
		 85 -5.5628857769495594 86 -5.9572732905769854 87 -4.8702772406899308 88 -4.4797570735317223
		 89 -6.1298097558775266 90 -7.7490086524596178 91 -7.8853949308395412 92 -8.2525191161673099
		 93 -8.5794765992760755 94 -8.7703697465982611 95 -8.8355102889209398 96 -9.8719423334128233
		 97 -9.9396506282545793 98 -8.7707326300318762 99 -7.6020562805399541 100 -6.2501270602451324
		 101 -4.9159705823943627 102 -4.2133622169494629 103 -5.0776474216154837 104 -6.6142070818689733
		 105 -7.9955333576670862 106 -8.814483521495557 107 -8.079964259992849 108 -6.6453124162542592
		 109 -5.2127114704985429 110 -4.0687526328855741 111 -3.772802352905273 112 -3.772802352905273
		 113 -3.772802352905273 114 -3.772802352905273 115 -3.772802352905273 116 -3.772802352905273
		 117 -3.772802352905273 118 -3.772802352905273 119 -3.772802352905273 120 -3.772802352905273
		 121 -3.772802352905273 122 -3.772802352905273 123 -3.772802352905273 127 -3.772802352905273
		 128 -4.0899289269009271 129 -4.6634017573623527 130 -4.9105029376337761 131 -4.6232319840877825
		 132 -4.2537957562058146 133 -4.5203520603498184 134 -5.355637640907676 135 -6.3211543254766909
		 136 -7.2605161494697263 137 -8.1192672609431327 138 -9.1289594143202688 139 -10.052548767839159
		 140 -10.054528190612794 141 -8.8745269136631286 142 -7.8977659340265518 143 -7.0882607819182564
		 144 -6.1423988300897889 145 -5.2409490974054771 146 -4.5539060556456823 147 -4.2172202221268735
		 148 -4.1444779337121513 149 -4.16523584239276 150 -4.1984092732959857 151 -4.2047232224294504
		 152 -4.1967921262943024 153 -4.2776103019714355 154 -5.4109807474831602 155 -6.9755003001714559
		 156 -7.9538733221618818 157 -8.0065563293780553 158 -7.3825161187036583 159 -6.4653184356129776
		 160 -5.4381840940722013 161 -4.4788507851532664 162 -3.8227066955347482 163 -3.7064547538757329
		 164 -3.7064547538757329 165 -3.7064547538757329 166 -3.7064547538757329 167 -3.7064547538757329
		 168 -3.7064547538757329 169 -3.7064547538757329 170 -3.7064547538757329 171 -3.7064547538757329
		 172 -3.7064547538757329 173 -3.7064547538757329 174 -3.7064547538757329 175 -3.7064547538757329;
createNode animCurveTA -n "J_knee_R_rotateZ";
	rename -uid "A16C92C8-4162-84A6-56F5-E3A107ABAA82";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 18.864011764526367 2 22.155519962388652
		 3 24.794895896381203 4 22.572201810957562 5 21.792721149030239 6 24.314417476568941
		 7 26.630720260702827 8 27.212013122558592 9 27.580528298030078 10 27.259880646755899
		 11 23.855364985409217 12 21.388051986694336 13 21.388051986694336 14 21.388051986694336
		 15 21.388051986694336 16 25.721329932497405 17 33.562623876999901 18 39.545078948974655
		 19 39.597471744916895 20 35.778298946606057 21 30.136953888558313 22 24.286415291966172
		 23 19.623980197776728 24 18.53227424621582 25 18.53227424621582 26 18.53227424621582
		 27 18.53227424621582 28 18.53227424621582 29 18.53227424621582 30 18.53227424621582
		 31 18.53227424621582 32 18.53227424621582 33 18.53227424621582 34 18.53227424621582
		 38 18.864011764526367 39 20.314506930315584 40 22.10321352841903 41 21.522045211792058
		 42 20.527623453776084 43 23.776006497734485 44 30.415868551435754 45 37.08069426711716
		 46 41.819611349078116 47 45.438112792968703 48 46.624901753055809 49 44.245159574547692
		 50 39.338724096798124 51 33.872575785274144 52 27.838721509953118 53 23.222179985046282
		 54 21.388051986694336 55 21.388051986694336 56 21.388051986694336 57 21.323093029646643
		 58 21.187939551898406 59 21.05400243262855 60 21.089409066905787 61 21.238578252733969
		 62 21.098210320816563 63 20.405799612025874 64 19.426316954347588 65 18.687779437911743
		 66 18.53227424621582 67 18.53227424621582 68 18.53227424621582 69 18.53227424621582
		 70 18.53227424621582 71 18.53227424621582 72 18.53227424621582 73 18.53227424621582
		 74 18.53227424621582 75 18.53227424621582 76 18.53227424621582 80 18.864011764526367
		 81 23.234478995132751 82 26.921493941307077 83 23.860262106235229 84 22.782283252021909
		 85 27.814428702604111 86 29.786366266385226 87 24.351385776461441 88 22.398786053250294
		 89 30.649048779387631 90 38.745040986187689 91 39.426976966857922 92 41.262595975189789
		 93 42.897381548211733 94 43.85184819796136 95 44.177553992436877 96 47.625394326570067
		 97 46.631789078031368 98 43.853660463368904 99 38.010283317111757 100 31.250635219991018
		 101 24.579852435134658 102 21.066810607910156 103 25.388237420091919 104 33.071035057108581
		 105 39.97766857555942 106 44.072416653803458 107 40.399822163763481 108 33.226561133465793
		 109 26.063557987102964 110 20.343763230262219 111 18.864011764526367 112 18.864011764526367
		 113 18.864011764526367 114 18.864011764526367 115 18.864011764526367 116 18.864011764526367
		 117 18.864011764526367 118 18.864011764526367 119 18.864011764526367 120 18.864011764526367
		 121 18.864011764526367 122 18.864011764526367 123 18.864011764526367 127 18.864011764526367
		 128 20.449643685214298 129 23.317009246704579 130 24.552514115024607 131 23.116158149978631
		 132 21.268978178021044 133 22.601760602094668 134 26.778187958542308 135 31.605771798279697
		 136 36.302580815859919 137 40.596337340632239 138 44.778315121661926 139 46.142949836594717
		 140 46.201032684326194 141 43.619686278782659 142 39.488831924383263 143 35.44130226169316
		 144 30.711994739133207 145 26.204746121489233 146 22.769530471955065 147 21.086102013609054
		 148 20.722390014930649 149 20.826178462853235 150 20.992045889642771 151 21.023615767427039
		 152 20.983960704474224 153 21.388051986694336 154 27.054902223914386 155 34.877500130737879
		 156 39.769368086582908 157 40.032780756291864 158 36.912581573742628 159 32.326592831992713
		 160 27.19092107016214 161 22.394254385804711 162 19.113533562452627 163 18.53227424621582
		 164 18.53227424621582 165 18.53227424621582 166 18.53227424621582 167 18.53227424621582
		 168 18.53227424621582 169 18.53227424621582 170 18.53227424621582 171 18.53227424621582
		 172 18.53227424621582 173 18.53227424621582 174 18.53227424621582 175 18.53227424621582;
createNode animCurveTA -n "J_lamp_rotateX";
	rename -uid "D711E221-4153-6A0A-2BFD-E3AB376B05F6";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.4000000953674316 2 4.4000000953674316
		 3 4.4000000953674316 4 4.4000000953674316 5 4.4000000953674316 6 4.4000000953674316
		 7 4.4000000953674316 8 4.4000000953674316 9 4.4000000953674316 10 4.4000000953674316
		 11 4.4000000953674316 12 4.4000000953674316 13 4.4000000953674316 14 4.4000000953674316
		 15 4.4000000953674316 16 4.4000000953674316 17 4.4000000953674316 18 4.4000000953674316
		 19 4.4000000953674316 20 4.4000000953674316 21 4.4000000953674316 22 4.4000000953674316
		 23 4.4000000953674316 24 4.4000000953674316 25 4.4000000953674316 26 4.4000000953674316
		 27 4.4000000953674316 28 4.4000000953674316 29 4.4000000953674316 30 4.4000000953674316
		 31 4.4000000953674316 32 4.4000000953674316 33 4.4000000953674316 34 4.4000000953674316
		 38 4.4000000953674316 39 4.4000000953674316 40 4.4000000953674316 41 4.4000000953674316
		 42 4.4000000953674316 43 4.4000000953674316 44 4.4000000953674316 45 4.4000000953674316
		 46 4.4000000953674316 47 4.4000000953674316 48 4.4000000953674316 49 4.4000000953674316
		 50 4.4000000953674316 51 4.4000000953674316 52 4.4000000953674316 53 4.4000000953674316
		 54 4.4000000953674316 55 4.4000000953674316 56 4.4000000953674316 57 4.4000000953674316
		 58 4.4000000953674316 59 4.4000000953674316 60 4.4000000953674316 61 4.4000000953674316
		 62 4.4000000953674316 63 4.4000000953674316 64 4.4000000953674316 65 4.4000000953674316
		 66 4.4000000953674316 67 4.4000000953674316 68 4.4000000953674316 69 4.4000000953674316
		 70 4.4000000953674316 71 4.4000000953674316 72 4.4000000953674316 73 4.4000000953674316
		 74 4.4000000953674316 75 4.4000000953674316 76 4.4000000953674316 80 4.4000000953674316
		 81 4.4000000953674316 82 4.4000000953674316 83 4.4000000953674316 84 4.4000000953674316
		 85 4.4000000953674316 86 4.4000000953674316 87 4.4000000953674316 88 4.4000000953674316
		 89 4.4000000953674316 90 4.4000000953674316 91 4.4000000953674316 92 4.4000000953674316
		 93 4.4000000953674316 94 4.4000000953674316 95 4.4000000953674316 96 4.4000000953674316
		 97 4.4000000953674316 98 4.4000000953674316 99 4.4000000953674316 100 4.4000000953674316
		 101 4.4000000953674316 102 4.4000000953674316 103 4.4000000953674316 104 4.4000000953674316
		 105 4.4000000953674316 106 4.4000000953674316 107 4.4000000953674316 108 4.4000000953674316
		 109 4.4000000953674316 110 4.4000000953674316 111 4.4000000953674316 112 4.4000000953674316
		 113 4.4000000953674316 114 4.4000000953674316 115 4.4000000953674316 116 4.4000000953674316
		 117 4.4000000953674316 118 4.4000000953674316 119 4.4000000953674316 120 4.4000000953674316
		 121 4.4000000953674316 122 4.4000000953674316 123 4.4000000953674316 127 4.4000000953674316
		 128 4.4000000953674316 129 4.4000000953674316 130 4.4000000953674316 131 4.4000000953674316
		 132 4.4000000953674316 133 4.4000000953674316 134 4.4000000953674316 135 4.4000000953674316
		 136 4.4000000953674316 137 4.4000000953674316 138 4.4000000953674316 139 4.4000000953674316
		 140 4.4000000953674316 141 4.4000000953674316 142 4.4000000953674316 143 4.4000000953674316
		 144 4.4000000953674316 145 4.4000000953674316 146 4.4000000953674316 147 4.4000000953674316
		 148 4.4000000953674316 149 4.4000000953674316 150 4.4000000953674316 151 4.4000000953674316
		 152 4.4000000953674316 153 4.4000000953674316 154 4.4000000953674316 155 4.4000000953674316
		 156 4.4000000953674316 157 4.4000000953674316 158 4.4000000953674316 159 4.4000000953674316
		 160 4.4000000953674316 161 4.4000000953674316 162 4.4000000953674316 163 4.4000000953674316
		 164 4.4000000953674316 165 4.4000000953674316 166 4.4000000953674316 167 4.4000000953674316
		 168 4.4000000953674316 169 4.4000000953674316 170 4.4000000953674316 171 4.4000000953674316
		 172 4.4000000953674316 173 4.4000000953674316 174 4.4000000953674316 175 4.4000000953674316;
createNode animCurveTA -n "J_mantle_L_rotateZ";
	rename -uid "88F8B13B-41B5-C076-E8E3-059BD5D5120C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.2000000476837158 2 2.2000000476837158
		 3 2.2000000476837158 4 2.2000000476837158 5 2.2000000476837158 6 2.2000000476837158
		 7 2.2000000476837158 8 2.2000000476837158 9 2.2000000476837158 10 2.2000000476837158
		 11 2.2000000476837158 12 2.2000000476837158 13 2.2000000476837158 14 2.2000000476837158
		 15 2.2000000476837158 16 2.2000000476837158 17 2.2000000476837158 18 2.2000000476837158
		 19 2.2000000476837158 20 2.2000000476837158 21 2.2000000476837158 22 2.2000000476837158
		 23 2.2000000476837158 24 2.2000000476837158 25 2.2000000476837158 26 2.2000000476837158
		 27 2.2000000476837158 28 2.2000000476837158 29 2.2000000476837158 30 2.2000000476837158
		 31 2.2000000476837158 32 2.2000000476837158 33 2.2000000476837158 34 2.2000000476837158
		 38 2.2000000476837158 39 2.2000000476837158 40 2.2000000476837158 41 2.2000000476837158
		 42 2.2000000476837158 43 2.2000000476837158 44 2.2000000476837158 45 2.2000000476837158
		 46 2.2000000476837158 47 2.2000000476837158 48 2.2000000476837158 49 2.2000000476837158
		 50 2.2000000476837158 51 2.2000000476837158 52 2.2000000476837158 53 2.2000000476837158
		 54 2.2000000476837158 55 2.2000000476837158 56 2.2000000476837158 57 2.2000000476837158
		 58 2.2000000476837158 59 2.2000000476837158 60 2.2000000476837158 61 2.2000000476837158
		 62 2.2000000476837158 63 2.2000000476837158 64 2.2000000476837158 65 2.2000000476837158
		 66 2.2000000476837158 67 2.2000000476837158 68 2.2000000476837158 69 2.2000000476837158
		 70 2.2000000476837158 71 2.2000000476837158 72 2.2000000476837158 73 2.2000000476837158
		 74 2.2000000476837158 75 2.2000000476837158 76 2.2000000476837158 80 2.2000000476837158
		 81 2.2000000476837158 82 2.2000000476837158 83 2.2000000476837158 84 2.2000000476837158
		 85 2.2000000476837158 86 2.2000000476837158 87 2.2000000476837158 88 2.2000000476837158
		 89 2.2000000476837158 90 2.2000000476837158 91 2.2000000476837158 92 2.2000000476837158
		 93 2.2000000476837158 94 2.2000000476837158 95 2.2000000476837158 96 2.2000000476837158
		 97 2.2000000476837158 98 2.2000000476837158 99 2.2000000476837158 100 2.2000000476837158
		 101 2.2000000476837158 102 2.2000000476837158 103 2.2000000476837158 104 2.2000000476837158
		 105 2.2000000476837158 106 2.2000000476837158 107 2.2000000476837158 108 2.2000000476837158
		 109 2.2000000476837158 110 2.2000000476837158 111 2.2000000476837158 112 2.2000000476837158
		 113 2.2000000476837158 114 2.2000000476837158 115 2.2000000476837158 116 2.2000000476837158
		 117 2.2000000476837158 118 2.2000000476837158 119 2.2000000476837158 120 2.2000000476837158
		 121 2.2000000476837158 122 2.2000000476837158 123 2.2000000476837158 127 2.2000000476837158
		 128 2.2000000476837158 129 2.2000000476837158 130 2.2000000476837158 131 2.2000000476837158
		 132 2.2000000476837158 133 2.2000000476837158 134 2.2000000476837158 135 2.2000000476837158
		 136 2.2000000476837158 137 2.2000000476837158 138 2.2000000476837158 139 2.2000000476837158
		 140 2.2000000476837158 141 2.2000000476837158 142 2.2000000476837158 143 2.2000000476837158
		 144 2.2000000476837158 145 2.2000000476837158 146 2.2000000476837158 147 2.2000000476837158
		 148 2.2000000476837158 149 2.2000000476837158 150 2.2000000476837158 151 2.2000000476837158
		 152 2.2000000476837158 153 2.2000000476837158 154 2.2000000476837158 155 2.2000000476837158
		 156 2.2000000476837158 157 2.2000000476837158 158 2.2000000476837158 159 2.2000000476837158
		 160 2.2000000476837158 161 2.2000000476837158 162 2.2000000476837158 163 2.2000000476837158
		 164 2.2000000476837158 165 2.2000000476837158 166 2.2000000476837158 167 2.2000000476837158
		 168 2.2000000476837158 169 2.2000000476837158 170 2.2000000476837158 171 2.2000000476837158
		 172 2.2000000476837158 173 2.2000000476837158 174 2.2000000476837158 175 2.2000000476837158;
createNode animCurveTA -n "J_mantle_R_rotateZ";
	rename -uid "E58EE06C-4B0D-A88D-B2DF-43BAEFC40E92";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.2000000476837158 2 -2.2000000476837158
		 3 -2.2000000476837158 4 -2.2000000476837158 5 -2.2000000476837158 6 -2.2000000476837158
		 7 -2.2000000476837158 8 -2.2000000476837158 9 -2.2000000476837158 10 -2.2000000476837158
		 11 -2.2000000476837158 12 -2.2000000476837158 13 -2.2000000476837158 14 -2.2000000476837158
		 15 -2.2000000476837158 16 -2.2000000476837158 17 -2.2000000476837158 18 -2.2000000476837158
		 19 -2.2000000476837158 20 -2.2000000476837158 21 -2.2000000476837158 22 -2.2000000476837158
		 23 -2.2000000476837158 24 -2.2000000476837158 25 -2.2000000476837158 26 -2.2000000476837158
		 27 -2.2000000476837158 28 -2.2000000476837158 29 -2.2000000476837158 30 -2.2000000476837158
		 31 -2.2000000476837158 32 -2.2000000476837158 33 -2.2000000476837158 34 -2.2000000476837158
		 38 -2.2000000476837158 39 -2.2000000476837158 40 -2.2000000476837158 41 -2.2000000476837158
		 42 -2.2000000476837158 43 -2.2000000476837158 44 -2.2000000476837158 45 -2.2000000476837158
		 46 -2.2000000476837158 47 -2.2000000476837158 48 -2.2000000476837158 49 -2.2000000476837158
		 50 -2.2000000476837158 51 -2.2000000476837158 52 -2.2000000476837158 53 -2.2000000476837158
		 54 -2.2000000476837158 55 -2.2000000476837158 56 -2.2000000476837158 57 -2.2000000476837158
		 58 -2.2000000476837158 59 -2.2000000476837158 60 -2.2000000476837158 61 -2.2000000476837158
		 62 -2.2000000476837158 63 -2.2000000476837158 64 -2.2000000476837158 65 -2.2000000476837158
		 66 -2.2000000476837158 67 -2.2000000476837158 68 -2.2000000476837158 69 -2.2000000476837158
		 70 -2.2000000476837158 71 -2.2000000476837158 72 -2.2000000476837158 73 -2.2000000476837158
		 74 -2.2000000476837158 75 -2.2000000476837158 76 -2.2000000476837158 80 -2.2000000476837158
		 81 -2.2000000476837158 82 -2.2000000476837158 83 -2.2000000476837158 84 -2.2000000476837158
		 85 -2.2000000476837158 86 -2.2000000476837158 87 -2.2000000476837158 88 -2.2000000476837158
		 89 -2.2000000476837158 90 -2.2000000476837158 91 -2.2000000476837158 92 -2.2000000476837158
		 93 -2.2000000476837158 94 -2.2000000476837158 95 -2.2000000476837158 96 -2.2000000476837158
		 97 -2.2000000476837158 98 -2.2000000476837158 99 -2.2000000476837158 100 -2.2000000476837158
		 101 -2.2000000476837158 102 -2.2000000476837158 103 -2.2000000476837158 104 -2.2000000476837158
		 105 -2.2000000476837158 106 -2.2000000476837158 107 -2.2000000476837158 108 -2.2000000476837158
		 109 -2.2000000476837158 110 -2.2000000476837158 111 -2.2000000476837158 112 -2.2000000476837158
		 113 -2.2000000476837158 114 -2.2000000476837158 115 -2.2000000476837158 116 -2.2000000476837158
		 117 -2.2000000476837158 118 -2.2000000476837158 119 -2.2000000476837158 120 -2.2000000476837158
		 121 -2.2000000476837158 122 -2.2000000476837158 123 -2.2000000476837158 127 -2.2000000476837158
		 128 -2.2000000476837158 129 -2.2000000476837158 130 -2.2000000476837158 131 -2.2000000476837158
		 132 -2.2000000476837158 133 -2.2000000476837158 134 -2.2000000476837158 135 -2.2000000476837158
		 136 -2.2000000476837158 137 -2.2000000476837158 138 -2.2000000476837158 139 -2.2000000476837158
		 140 -2.2000000476837158 141 -2.2000000476837158 142 -2.2000000476837158 143 -2.2000000476837158
		 144 -2.2000000476837158 145 -2.2000000476837158 146 -2.2000000476837158 147 -2.2000000476837158
		 148 -2.2000000476837158 149 -2.2000000476837158 150 -2.2000000476837158 151 -2.2000000476837158
		 152 -2.2000000476837158 153 -2.2000000476837158 154 -2.2000000476837158 155 -2.2000000476837158
		 156 -2.2000000476837158 157 -2.2000000476837158 158 -2.2000000476837158 159 -2.2000000476837158
		 160 -2.2000000476837158 161 -2.2000000476837158 162 -2.2000000476837158 163 -2.2000000476837158
		 164 -2.2000000476837158 165 -2.2000000476837158 166 -2.2000000476837158 167 -2.2000000476837158
		 168 -2.2000000476837158 169 -2.2000000476837158 170 -2.2000000476837158 171 -2.2000000476837158
		 172 -2.2000000476837158 173 -2.2000000476837158 174 -2.2000000476837158 175 -2.2000000476837158;
createNode animCurveTA -n "J_pelvis_rotateX";
	rename -uid "4AE09F08-41B3-4B89-63E1-918D839D0B28";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.5199999809265137 2 2.5199999809265137
		 3 2.5199999809265137 4 2.5199999809265137 5 2.5199999809265137 6 2.5199999809265137
		 7 2.5199999809265137 8 2.5199999809265137 9 2.5199999809265137 10 2.5199999809265137
		 11 2.5199999809265137 12 2.5022850987673988 13 2.2368565190455834 14 1.8327869240252359
		 15 1.6200000047683716 16 1.6200000047683716 17 1.6200000047683716 18 1.6200000047683716
		 19 1.6200000047683716 20 1.6200000047683716 21 1.6200000047683716 22 1.6200000047683716
		 23 1.6200000047683716 24 1.6200000047683716 25 1.6200000047683716 26 1.6200000047683716
		 27 1.6200000047683716 28 1.6200000047683716 29 1.6200000047683716 30 1.6200000047683716
		 31 1.6200000047683716 32 1.6200000047683716 33 1.6200000047683716 34 1.6200000047683716
		 38 2.5199999809265137 39 2.5199999809265137 40 2.5199999809265137 41 2.5199999809265137
		 42 2.5199999809265137 43 2.5199999809265137 44 2.5199999809265137 45 2.5199999809265137
		 46 2.5199999809265137 47 2.4581249809265158 48 2.1770902638429281 49 1.808730438480888
		 50 1.6200000047683716 51 1.6200000047683716 52 1.6200000047683716 53 1.6200000047683716
		 54 1.6200000047683716 55 1.6200000047683716 56 1.6200000047683716 57 1.6200000047683716
		 58 1.6200000047683716 59 1.6200000047683716 60 1.6200000047683716 61 1.6200000047683716
		 62 1.6200000047683716 63 1.6200000047683716 64 1.6200000047683716 65 1.6200000047683716
		 66 1.6200000047683716 67 1.6200000047683716 68 1.6200000047683716 69 1.6200000047683716
		 70 1.6200000047683716 71 1.6200000047683716 72 1.6200000047683716 73 1.6200000047683716
		 74 1.6200000047683716 75 1.6200000047683716 76 1.6200000047683716 80 2.5199999809265137
		 81 2.5199999809265137 82 2.5199999809265137 83 2.5199999809265137 84 2.5199999809265137
		 85 2.5199999809265137 86 2.5199999809265137 87 2.5199999809265137 88 2.5199999809265137
		 89 2.5199999809265137 90 2.5199999809265137 91 2.5199999809265137 92 2.5199999809265137
		 93 2.5199999809265137 94 2.5199999809265137 95 2.5199999809265137 96 2.3710578957798059
		 97 2.0313741051192946 98 1.7350378316178638 99 1.6200000047683716 100 1.6200000047683716
		 101 1.6200000047683716 102 1.6200000047683716 103 1.6200000047683716 104 1.6200000047683716
		 105 1.6200000047683716 106 1.6200000047683716 107 1.6200000047683716 108 1.6200000047683716
		 109 1.6200000047683716 110 1.6200000047683716 111 1.6200000047683716 112 1.6200000047683716
		 113 1.6200000047683716 114 1.6200000047683716 115 1.6200000047683716 116 1.6200000047683716
		 117 1.6200000047683716 118 1.6200000047683716 119 1.6200000047683716 120 1.6200000047683716
		 121 1.6200000047683716 122 1.6200000047683716 123 1.6200000047683716 127 2.5199999809265137
		 128 2.5199999809265137 129 2.5199999809265137 130 2.5199999809265137 131 2.5199999809265137
		 132 2.5199999809265137 133 2.4953246926673418 134 2.3673514774283531 135 2.1395071075564807
		 136 1.8844636985787482 137 1.6837920357682274 138 1.6200000047683716 139 1.6200000047683716
		 140 1.6200000047683716 141 1.6200000047683716 142 1.6200000047683716 143 1.6200000047683716
		 144 1.6200000047683716 145 1.6200000047683716 146 1.6200000047683716 147 1.6200000047683716
		 148 1.6200000047683716 149 1.6200000047683716 150 1.6200000047683716 151 1.6200000047683716
		 152 1.6200000047683716 153 1.6200000047683716 154 1.6200000047683716 155 1.6200000047683716
		 156 1.6200000047683716 157 1.6200000047683716 158 1.6200000047683716 159 1.6200000047683716
		 160 1.6200000047683716 161 1.6200000047683716 162 1.6200000047683716 163 1.6200000047683716
		 164 1.6200000047683716 165 1.6200000047683716 166 1.6200000047683716 167 1.6200000047683716
		 168 1.6200000047683716 169 1.6200000047683716 170 1.6200000047683716 171 1.6200000047683716
		 172 1.6200000047683716 173 1.6200000047683716 174 1.6200000047683716 175 1.6200000047683716;
createNode animCurveTL -n "J_pelvis_translateY";
	rename -uid "EC0E8C26-4357-7371-A36A-E8BB61CBCF71";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 74.987640380859375 2 74.987640380859375
		 3 74.987640380859375 4 74.987640380859375 5 74.987640380859375 6 74.987640380859375
		 7 74.987640380859375 8 74.987640380859375 9 74.987640380859375 10 74.987640380859375
		 11 74.987640380859375 12 74.987640380859375 13 74.987640380859375 14 74.987640380859375
		 15 74.987640380859375 16 74.987640380859375 17 74.987640380859375 18 74.987640380859375
		 19 74.987640380859375 20 74.987640380859375 21 74.987640380859375 22 74.987640380859375
		 23 74.987640380859375 24 74.987640380859375 25 74.987640380859375 26 74.987640380859375
		 27 74.987640380859375 28 74.987640380859375 29 74.987640380859375 30 74.987640380859375
		 31 74.987640380859375 32 74.987640380859375 33 74.987640380859375 34 74.987640380859375
		 38 74.987640380859375 39 74.987640380859375 40 74.987640380859375 41 74.987640380859375
		 42 74.987640380859375 43 74.987640380859375 44 74.987640380859375 45 74.987640380859375
		 46 74.987640380859375 47 74.987640380859375 48 74.987640380859375 49 74.987640380859375
		 50 74.987640380859375 51 74.987640380859375 52 74.987640380859375 53 74.987640380859375
		 54 74.987640380859375 55 74.987640380859375 56 74.987640380859375 57 74.987640380859375
		 58 74.987640380859375 59 74.987640380859375 60 74.987640380859375 61 74.987640380859375
		 62 74.987640380859375 63 74.987640380859375 64 74.987640380859375 65 74.987640380859375
		 66 74.987640380859375 67 74.987640380859375 68 74.987640380859375 69 74.987640380859375
		 70 74.987640380859375 71 74.987640380859375 72 74.987640380859375 73 74.987640380859375
		 74 74.987640380859375 75 74.987640380859375 76 74.987640380859375 80 74.987640380859375
		 81 74.987640380859375 82 74.987640380859375 83 74.987640380859375 84 74.987640380859375
		 85 74.987640380859375 86 74.987640380859375 87 74.987640380859375 88 74.987640380859375
		 89 74.987640380859375 90 74.987640380859375 91 74.987640380859375 92 74.987640380859375
		 93 74.987640380859375 94 74.987640380859375 95 74.987640380859375 96 74.987640380859375
		 97 74.987640380859375 98 74.987640380859375 99 74.987640380859375 100 74.987640380859375
		 101 74.987640380859375 102 74.987640380859375 103 74.987640380859375 104 74.987640380859375
		 105 74.987640380859375 106 74.987640380859375 107 74.987640380859375 108 74.987640380859375
		 109 74.987640380859375 110 74.987640380859375 111 74.987640380859375 112 74.987640380859375
		 113 74.987640380859375 114 74.987640380859375 115 74.987640380859375 116 74.987640380859375
		 117 74.987640380859375 118 74.987640380859375 119 74.987640380859375 120 74.987640380859375
		 121 74.987640380859375 122 74.987640380859375 123 74.987640380859375 127 74.987640380859375
		 128 74.987640380859375 129 74.987640380859375 130 74.987640380859375 131 74.987640380859375
		 132 74.987640380859375 133 74.987640380859375 134 74.987640380859375 135 74.987640380859375
		 136 74.987640380859375 137 74.987640380859375 138 74.987640380859375 139 74.987640380859375
		 140 74.987640380859375 141 74.987640380859375 142 74.987640380859375 143 74.987640380859375
		 144 74.987640380859375 145 74.987640380859375 146 74.987640380859375 147 74.987640380859375
		 148 74.987640380859375 149 74.987640380859375 150 74.987640380859375 151 74.987640380859375
		 152 74.987640380859375 153 74.987640380859375 154 74.987640380859375 155 74.987640380859375
		 156 74.987640380859375 157 74.987640380859375 158 74.987640380859375 159 74.987640380859375
		 160 74.987640380859375 161 74.987640380859375 162 74.987640380859375 163 74.987640380859375
		 164 74.987640380859375 165 74.987640380859375 166 74.987640380859375 167 74.987640380859375
		 168 74.987640380859375 169 74.987640380859375 170 74.987640380859375 171 74.987640380859375
		 172 74.987640380859375 173 74.987640380859375 174 74.987640380859375 175 74.987640380859375;
createNode animCurveTA -n "J_root_rotateX";
	rename -uid "D41A810B-4B9E-4E35-A4F7-8ABBF4772717";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 720 2 717.09598359441429 3 714.16790336032784
		 4 710.42850252444714 5 705.18374559181871 6 698.57425831658486 7 691.1922795172452
		 8 683.73019238281267 9 676.87938561889769 10 670.74646288325505 11 664.56523594888688
		 12 657.20785344524757 13 646.19896330152255 14 635.17248734112184 15 630 16 632.19355516581629
		 17 636.03143622448977 18 637.96529528808605 19 637.46207993955022 20 636.30577532414031
		 21 634.6698185047228 22 632.81640882772331 23 631.00260232419373 24 630 25 630 26 630
		 27 630 28 630 29 630 30 630 31 630 32 630 33 630 34 630 38 720 39 725.45748537642294
		 40 731.97149449344545 41 740.61854248046836 42 752.3871586710618 43 767.9749974136879
		 44 787.51301175134302 45 810.4870028366812 46 836.01284978700403 47 862.22336914062464
		 48 887.72453054202333 49 911.19566619312445 50 931.56412630934835 51 948.04766664279282
		 52 961.10240549100456 53 971.18037963867221 54 978.97220304071288 55 985.19685858590265
		 56 990.00000000000011 57 991.7502326564661 58 995.46658189111849 59 999.31608438920011
		 60 1000.9495722805724 61 1000.1950504025829 62 998.52611481252643 63 996.13860761868239
		 64 993.50639318349431 65 991.03015426947138 66 990.00000000000011 67 990.00000000000011
		 68 990.00000000000011 69 990.00000000000011 70 990.00000000000011 71 990.00000000000011
		 72 990.00000000000011 73 990.00000000000011 74 990.00000000000011 75 990.00000000000011
		 76 990.00000000000011 80 720 81 722.60773715853543 82 725.6519089006697 83 727.2659665311437
		 84 725.90483752856608 85 722.02026999747352 86 716.35342891472544 87 708.93621291180057
		 88 699.1655301309446 89 685.04100920564338 90 669.27712166268464 91 657.78253479003899
		 92 653.06654982843202 93 651.28673673121148 94 650.56337571210281 95 649.1550085573781
		 96 646.46504517198423 97 643.38181990668897 98 640.31413767309903 99 637.35363934907457
		 100 634.16614831859579 101 631.31845688956128 102 630 103 632.47562994260215 104 636.78533155293383
		 105 638.96246031274609 106 638.40505956268316 107 637.1262177806517 108 635.30322931699686
		 109 633.22960759148634 110 631.18483460406867 111 630 112 630 113 630 114 630 115 630
		 116 630 117 630 118 630 119 630 120 630 121 630 122 630 123 630 127 1080 128 1083.7219471641072
		 129 1087.7787220100356 130 1092.5441138733324 131 1098.3980182693899 132 1105.7021403879178
		 133 1114.7573375476134 134 1125.7221206087909 135 1138.5954666229554 136 1153.2514048810676
		 137 1169.4678969153576 138 1186.9075701944253 139 1205.0528471810478 140 1223.422788085938
		 141 1241.4527706860395 142 1258.6123399190062 143 1274.4098832702637 144 1288.6365248625887
		 145 1301.1381942602663 146 1311.8517469560272 147 1320.820980188694 148 1328.1955755425281
		 149 1334.2258866703266 150 1339.2026075459694 151 1343.3933388398359 152 1346.9766045950546
		 153 1350 154 1351.7892686543364 155 1354.801281568878 156 1355.9639076895162 157 1355.6569888501849
		 158 1354.9507730040259 159 1353.977137714827 160 1352.8196338804075 161 1351.6132892203818
		 162 1350.4855751434122 163 1350 164 1350 165 1350 166 1350 167 1350 168 1350 169 1350
		 170 1350 171 1350 172 1350 173 1350 174 1350 175 1350;
createNode animCurveTA -n "J_root_rotateY";
	rename -uid "C8DDEB52-41ED-8BD9-8EA7-03B4B9CF7510";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.2719064596234579 3 2.5817187073401491
		 4 4.0942879929315845 5 6.0866959604927855 6 8.7353938638525683 7 11.495204861730109
		 8 13.416512268066372 9 13.775955516581641 10 12.445513029925255 11 10.182508689509755
		 12 7.7750491200368765 13 4.6453675977928999 14 1.4861307473109815 15 0 16 0 17 0
		 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0
		 38 0 39 -3.9582413486591057 40 -8.2919539486412468 41 -12.575359592437611 42 -16.296930368741485
		 43 -19.066019021147053 44 -20.979157437399092 45 -22.11365642293293 46 -22.285498405425741
		 47 -21.425937500000021 48 -19.164555075630847 49 -15.805248937864807 50 -11.987212146577697
		 51 -7.2095190628983667 52 -1.900739237882823 53 2.544218750000141 54 4.6114353741498126
		 55 2.6410561224489122 56 0 57 0.31822630180983452 58 0.99392394549995555 59 1.6938312696103166
		 60 1.9908313237404314 61 1.8536455277423476 62 1.5502026931866524 63 1.1161104761240659
		 64 0.63752603336258162 65 0.18730077626752437 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 2.1058307823129927 82 4.2790892857142788 83 6.5198384353742131
		 84 8.898881673923162 85 11.580501549614487 86 14.35673295021866 87 16.756024902402118
		 88 18.228397826318002 89 18.972832228840605 90 18.508917122372949 91 15.772622203826868
		 92 9.6298919079222571 93 1.7418516920994043 94 -5.9117570374085844 95 -11.521648686501631
		 96 -14.080602844166924 97 -14.304692492882451 98 -13.266024612494903 99 -11.236871056722116
		 100 -7.2075738284135262 101 -2.4472298486459487 102 0 103 0 104 0 105 0 106 0 107 0
		 108 0 109 0 110 0 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 2.0023269472644332 129 4.0730241736701513 130 6.1979262976256821
		 131 8.3588236017945849 132 10.533951063924057 133 12.798909977749483 134 15.415943865276596
		 135 18.232637230228338 136 20.78265740721551 137 22.53545384615051 138 22.832075855215429
		 139 21.516307791641779 140 18.858961822509716 141 15.265152274196183 142 11.140196425428934
		 143 5.8229766258874402 144 -0.62092684870819592 145 -6.8833796044941398 146 -11.836727138508282
		 147 -14.698183726615603 148 -15.508817645262694 149 -14.869463825626045 150 -13.326572612191994
		 151 -10.17596037971362 152 -4.5873868410120435 153 0 154 0 155 0 156 0 157 0 158 0
		 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateX";
	rename -uid "B1B8968B-4EAF-20FE-FE23-C2AF9410B347";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0.0093769374316832604 3 0.054441352441184421
		 4 0.29583273460371751 5 1.1022687323380196 6 2.8964026563984904 7 5.6929253985328572
		 8 8.7018261032103705 9 10.664924672578307 10 10.920106440865363 11 9.9330135344995032
		 12 8.369648873906268 13 5.4980937274154993 14 1.8560115190089086 15 0 16 0 17 0 18 0
		 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 0.46117989256747255 40 2.1134253370873237 41 5.4479152679441665 42 10.685003945258307
		 43 17.211988216209612 44 23.449342098521392 45 26.788577865267214 46 23.733589972159901
		 47 15.015073242187656 48 3.8173387108989796 49 -5.1938222747175162 50 -9.3481167549803708
		 51 -7.8239016464903504 52 -2.7577506284660593 53 2.7730003833772598 54 5.7154277588439424
		 55 3.391086821243658 56 0 57 0.41597339274058176 58 1.2932537305259151 59 2.1861655858341829
		 60 2.5575965997069847 61 2.387081256754545 62 2.0061596188147899 63 1.4517671061015542
		 64 0.83263723187454985 65 0.24504791352078781 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 -0.16442091930751665 82 -0.68872449174920458 83 -1.3497574273022486
		 84 -1.6290801533592818 85 -1.1667962472067703 86 0.30824091580166169 87 3.0215511594392357
		 88 7.0238588302633946 89 12.427343414720081 90 16.769853673032245 91 16.419421339034997
		 92 9.937074505818579 93 0.63694869520056918 94 -8.5533372053002044 95 -15.281502372371893
		 96 -18.408817377718872 97 -18.706848179065574 98 -17.390870501174277 99 -14.754788310781498
		 100 -9.500322221938827 101 -3.2330269198160257 102 0 103 0 104 0 105 0 106 0 107 0
		 108 0 109 0 110 0 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 -0.19411364440611131 129 -0.81602275880596986 130 -1.9736144834609515
		 131 -3.8157144041226401 132 -6.5052982750565986 133 -10.226170946076341 134 -15.203974317876245
		 135 -21.089722235167461 136 -26.680093304533344 137 -30.098355830646558 138 -29.191626650898055
		 139 -23.975725593980552 140 -16.075695533752295 141 -7.9751120413304086 142 -1.9007184110888957
		 143 0.336115019474303 144 -1.8822238885677662 145 -7.1696893759801181 146 -13.058151137284039
		 147 -17.307479101985969 148 -19.099858352686621 149 -18.830254208516791 150 -17.154126390466672
		 151 -13.216690900507075 152 -6.0065602351117358 153 0 154 0 155 0 156 0 157 0 158 0
		 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateY";
	rename -uid "E9AF59DF-4048-3B01-0945-D4B92D04B79D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.0574135558272246e-06 2 0.92185199136606899
		 3 2.5177444548205488 4 5.6937483748733033 5 11.874063776295465 6 21.74838019969436
		 7 33.258945749351142 8 41.594853973388581 9 43.718088804715606 10 42.647463608411627
		 11 38.983956080391728 12 35.198364646158616 13 34.024128034704439 14 34.583496159786741
		 15 39.162307739257812 16 36.908796049676504 17 34.751434819334428 18 35.940005455017072
		 19 35.603515420196295 20 34.731708123527142 21 35.485104157206116 22 37.704637769482375
		 23 39.768711975222061 24 40.862307739257815 25 40.811046466925838 26 40.663445515908947
		 27 40.437307739257811 28 40.159908690274705 29 39.864706788240923 30 39.58730773925781
		 31 39.361169962606681 32 39.21356901158979 33 39.162307739257812 34 39.162307739257812
		 38 -1.0574135558272246e-06 39 23.866131590439768 40 47.235326605169512 41 70.763911056517784
		 42 95.892547723749786 43 124.72290716573801 44 158.78538957777397 45 196.95782715171092
		 46 233.06518623126129 47 258.48840576171847 48 267.64852809494658 49 259.14339044413083
		 50 236.01360013744016 51 203.19232751985845 52 167.11963961477272 53 131.10265762328953
		 54 96.586284665709698 55 62.989675987386164 56 39.162307739257812 57 37.374208232378763
		 58 36.226174942667633 59 40.163537975795869 60 42.21428173207903 61 41.009950023065699
		 62 38.516954675869314 63 35.743639956494263 64 37.062757566476122 65 39.776757278013299
		 66 40.85071484715013 67 40.75986042778333 68 40.58799707513969 69 40.353748850212838
		 70 40.082500182909293 71 39.803645075188136 72 39.547401804853749 73 39.341538306270877
		 74 39.208363083812273 75 39.162307739257812 76 39.162307739257812 80 -1.0574135558272246e-06
		 81 -1.8937978417378243 82 -4.4144436779688165 83 -4.3141362350554857 84 1.3474891260060895
		 85 12.927300914227454 86 28.565263612770472 87 46.410555564070307 88 65.140834783388797
		 89 88.626807865788479 90 115.75485491054644 91 136.36685836792 92 144.80830090841678
		 93 147.02329296665522 94 144.83048318586924 95 139.78481991019305 96 134.36139886338421
		 97 124.50141066893742 98 110.99862625018834 99 94.117268959378791 100 72.928308915482091
		 101 50.688583945789482 102 39.162307739257812 103 37.046216665183849 104 39.744897912619095
		 105 43.525577864229788 106 42.545031778653318 107 40.307649002446603 108 37.108729283499997
		 109 37.111457847614915 110 39.466527298028872 111 40.820705778108696 112 40.862307739257815
		 113 40.820705778108696 114 40.699972184476515 115 40.511925203706411 116 40.274972184476518
		 117 40.012307739257814 118 39.74964329403911 119 39.512690274809209 120 39.324643294039106
		 121 39.203909700406932 122 39.162307739257812 123 39.162307739257812 127 -1.0574135558272246e-06
		 128 18.244873901601988 129 36.12757558325044 130 53.787811195633722 131 71.555339231284449
		 132 89.970573661898101 133 109.79905402830852 134 131.82272737810428 135 156.39845927877741
		 136 183.27432086543467 137 211.32618622807948 138 238.05055455120194 139 260.77324551464864
		 140 276.90887353515649 141 284.45461196595107 142 282.74487929694556 143 272.01751103106238
		 144 254.69796584955716 145 232.96013539727818 146 208.55969951248011 147 182.76440631783674
		 148 156.38018366178102 149 130.02415734591816 150 104.1089519664624 151 78.438519932249037
		 152 54.402871516506998 153 39.162307739257812 154 38.633652603470622 155 45.98894965324493
		 156 50.267285806170278 157 49.000052788739204 158 46.22346534908111 159 42.422847107072883
		 160 38.114905818206118 161 38.951968317717906 162 40.274603001322859 163 40.852813941549172
		 164 40.852813941549172 165 40.778131276974868 166 40.635401830313164 167 40.437307739257811
		 168 40.201450533120678 169 39.948787159709354 170 39.701767868546376 171 39.482341407677886
		 172 39.310004781089219 173 39.200070854339593 174 39.162307739257812 175 39.162307739257812;
createNode animCurveTL -n "J_root_translateZ";
	rename -uid "49B06E84-4A65-A8B6-D0E5-57A9197852CE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 6.3648960462275967 3 13.761291886317643
		 4 21.410440161232078 5 28.505804655674005 6 34.681822916904373 7 39.279156339877865
		 8 41.670824493408169 9 41.614885950611338 10 38.888207727022746 11 34.942389633936408
		 12 31.380931169019775 13 28.156827931995323 14 23.801048428993905 15 20.987638473510742
		 16 19.527526611837928 17 16.45348674405389 18 13.941943817138656 19 12.722149577105228
		 20 11.780753675459907 21 11.089950148523256 22 10.578487459928002 23 10.203681734283261
		 24 9.9876375198364258 25 10.138405967871655 26 10.572526412038981 27 11.237637519836426
		 28 12.053517075669101 29 12.921757964003751 30 13.737637519836426 31 14.402748627633871
		 32 14.836869071801196 33 14.987637519836426 34 14.987637519836426 38 0 39 -2.9873867770198115
		 40 -6.9960043345388012 41 -11.934151935577267 42 -17.043764190652556 43 -20.421524763911254
		 44 -18.585821153086194 45 -6.9927209209563657 46 20.02883856390666 47 60.061403503417324
		 48 107.91667968774043 49 156.39989956087078 50 198.79197225080006 51 231.04852128356396
		 52 254.38924921955197 53 270.47259155273485 54 281.67194954878971 55 290.04312220010274
		 56 294.98764038085938 57 295.99933043754498 58 298.16401186143565 59 300.63467492002081
		 60 302.97492380711572 61 305.26492594747009 62 307.54116106382355 63 309.5859626156477
		 64 311.26882881860007 65 312.52812107069235 66 312.94672429106754 67 312.62606163447884
		 68 312.01948509573663 69 311.19272665481827 70 310.23537841727637 71 309.25118391943698
		 72 308.3467959064921 73 307.62021885267018 74 307.15018865575746 75 306.98764038085938
		 76 306.98764038085938 80 0 81 -1.2862166021545269 82 -2.5132442130990871 83 -1.2954706667645581
		 84 4.273197663047565 85 13.508312033918779 86 25.086485107225286 87 38.367558655798014
		 88 53.190092907937739 89 70.725294389947905 90 86.580671607751626 91 95.925951004028349
		 92 99.650079294792675 93 100.32477618701738 94 98.239277105104406 95 94.536903574496776
		 96 90.066570026173565 97 84.909036727085024 98 79.560451017495652 99 74.128772795534346
		 100 67.993325625604982 101 62.010924682765527 102 58.987636566162109 103 55.829992446055947
		 104 49.482121143965763 105 44.408575968662412 106 41.886589127117652 107 39.836726984515479
		 108 38.163187856665687 109 36.68392477381844 110 35.268445650617707 111 34.158938759129072
		 112 33.987636566162109 113 34.158938759129072 114 34.656077085849795 115 35.430388183138454
		 116 36.406077085849795 117 37.487636566162109 118 38.569196046474424 119 39.544884949185764
		 120 40.319196046474424 121 40.816334373195147 122 40.987636566162109 123 40.987636566162109
		 127 0 128 -1.4177440724119834 129 -3.3097189903590181 130 -5.6762477468030372 131 -8.4166345325147311
		 132 -11.249426692352939 133 -13.602884607489333 134 -14.500950098918043 135 -12.549123760138816
		 136 -6.1843222704886198 137 6.1507124626863448 138 25.814440302530965 139 52.460171155060756
		 140 85.515750976563112 141 123.06991247451013 142 162.17059550034932 143 199.56579274036528
		 144 232.81645760457229 145 260.42154068900493 146 282.25952368864893 147 299.37686376720643
		 148 313.05179722012338 149 324.1634176098957 150 333.24102440542964 151 340.84129335852458
		 152 347.18419141336642 153 350.98764038085938 154 354.35788194337675 155 360.42520584112884
		 156 364.44771405870983 157 366.78165853803978 158 368.81884495062963 159 370.59020320526679
		 160 372.06566022782101 161 373.29199208985432 162 374.33703553495752 163 374.94296368575988
		 164 374.94296368575988 165 374.59151585246906 166 373.91984786817869 167 372.98764038085938
		 168 371.87772411668465 169 370.68872000651368 170 369.52627628339377 171 368.49368117342442
		 172 367.68268528359539 173 367.16534915771479 174 366.98764038085938 175 366.98764038085938;
createNode animCurveTA -n "J_shoulder_L_rotateX";
	rename -uid "17264FE2-4B37-A5D0-0185-A294F72FED41";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -49.779457092285163 2 -53.28494403045034
		 3 -60.434794235580064 4 -66.951331882785041 5 -68.899894714355469 6 -68.899894714355469
		 7 -68.899894714355469 8 -68.899894714355469 9 -68.899894714355469 10 -68.899894714355469
		 11 -68.899894714355469 12 -68.617800125277725 13 -64.655495780059368 14 -60.473247744229383
		 15 -59.324321746826172 16 -57.540625739097614 17 -55.608616844060457 18 -52.671800582885545
		 19 -45.127973199766615 20 -33.734902147294704 21 -20.670002741809839 22 -9.3207562245117472
		 23 -2.1167823635801777 24 -0.73521840572357178 25 -0.73521840572357178 26 -0.73521840572357178
		 27 -0.73521840572357178 28 -0.73521840572357178 29 -0.73521840572357178 30 -0.73521840572357178
		 31 -0.73521840572357178 32 -0.73521840572357178 33 -0.73521840572357178 34 -0.73521840572357178
		 38 -66.475418090820312 39 -67.516106229989703 40 -68.094809712351577 41 -68.508696136474597
		 42 -68.809916464487713 43 -68.899894714355469 44 -68.899894714355469 45 -68.899894714355469
		 46 -68.899894714355469 47 -67.794261779785202 48 -63.03454757375134 49 -57.439113591612781
		 50 -54.899234771728516 51 -54.899234771728516 52 -54.899234771728516 53 -54.899234771728516
		 54 -54.801791976085362 55 -54.282749057030166 56 -53.437088012695312 57 -50.837017556372039
		 58 -48.435445859967366 59 -46.909660573735479 60 -44.727989759354216 61 -36.93960379896361
		 62 -24.788942793505633 63 -12.058184885391119 64 -3.1956749760088394 65 -0.87691672162436873
		 66 -0.73521840572357178 67 -0.73521840572357178 68 -0.73521840572357178 69 -0.73521840572357178
		 70 -0.73521840572357178 71 -0.73521840572357178 72 -0.73521840572357178 73 -0.73521840572357178
		 74 -0.73521840572357178 75 -0.73521840572357178 76 -0.73521840572357178 80 -40.012805938720703
		 81 -49.425943200329058 82 -59.585585066080064 83 -66.685614932313356 84 -68.899894714355469
		 85 -68.899894714355469 86 -68.899894714355469 87 -68.899894714355469 88 -68.899894714355469
		 89 -68.899894714355469 90 -68.899894714355469 91 -68.899894714355469 92 -68.899894714355469
		 93 -68.899894714355469 94 -68.899894714355469 95 -68.899894714355469 96 -68.50571843611138
		 97 -67.683176583335538 98 -67.046833830554476 99 -66.398555072135665 100 -65.45885002966628
		 101 -70.014402632940474 102 -76.200027465820312 103 -76.200027465820312 104 -76.200027465820312
		 105 -75.840112030165486 106 -70.926133973734593 107 -60.185638741134738 108 -44.326339837656533
		 109 -29.178945470829607 110 -20.285809016477572 111 -18.619682312011719 112 -18.619682312011719
		 113 -18.619682312011719 114 -18.619682312011719 115 -18.619682312011719 116 -18.619682312011719
		 117 -18.619682312011719 118 -18.619682312011719 119 -18.619682312011719 120 -18.619682312011719
		 121 -18.619682312011719 122 -18.619682312011719 123 -18.619682312011719 127 -66.360267639160156
		 128 -65.11183693516017 129 -64.765604301485112 130 -65.616472020149203 131 -67.145462472461574
		 132 -68.459991702196533 133 -68.833494344925398 134 -68.498120617302092 135 -67.934496426893759
		 136 -67.356742792402031 137 -66.94463786358736 138 -66.454413826352152 139 -63.79105866636548
		 140 -59.648495056152271 141 -56.310486593891923 142 -54.934356651127722 143 -54.899234771728516
		 144 -54.899234771728516 145 -54.899234771728516 146 -54.899234771728516 147 -54.899234771728516
		 148 -54.899234771728516 149 -54.899234771728516 150 -54.899234771728516 151 -54.782897879980034
		 152 -54.31978287797719 153 -53.437088012695312 154 -49.025950498032891 155 -45.854612517849887
		 156 -45.047688744530419 157 -42.221460354066899 158 -36.414317369298935 159 -29.751977522559638
		 160 -24.028959028453254 161 -20.436721974635649 162 -18.83055947711193 163 -18.619682312011719
		 164 -18.619682312011719 165 -18.619682312011719 166 -18.619682312011719 167 -18.619682312011719
		 168 -18.619682312011719 169 -18.619682312011719 170 -18.619682312011719 171 -18.619682312011719
		 172 -18.619682312011719 173 -18.619682312011719 174 -18.619682312011719 175 -18.619682312011719;
createNode animCurveTA -n "J_shoulder_L_rotateY";
	rename -uid "11FE7A6C-466D-1570-0238-E0AD4B67B4F9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 11.011977195739746 2 14.12044721489214
		 3 19.435678836438278 4 23.577780685241578 5 24.72435188293457 6 24.72435188293457
		 7 24.72435188293457 8 24.72435188293457 9 24.72435188293457 10 24.72435188293457
		 11 24.72435188293457 12 25.116099031472775 13 30.99581308739506 14 40.004611182057097
		 15 44.669017791748047 16 40.145921612861279 17 31.805610404812491 18 26.552490730285623
		 19 26.775101026642066 20 29.246584307773585 21 32.943885638728368 22 36.464278864075567
		 23 38.693562656843753 24 39.117591857910156 25 39.117591857910156 26 39.117591857910156
		 27 39.117591857910156 28 39.117591857910156 29 39.117591857910156 30 39.117591857910156
		 31 39.117591857910156 32 39.117591857910156 33 39.117591857910156 34 39.117591857910156
		 38 15.630700111389158 39 17.03997676797627 40 19.649399470413581 41 22.3945043563842
		 42 24.231295099894243 43 24.72435188293457 44 24.72435188293457 45 24.72435188293457
		 46 24.72435188293457 47 25.367988510131809 48 28.370192955128999 49 32.445123160868135
		 50 34.571235656738281 51 34.571235656738281 52 34.571235656738281 53 34.571235656738281
		 54 33.871577277735256 55 30.451126796693124 56 26.633409500122074 57 26.659262599346636
		 58 27.615897354771523 59 27.745081775796649 60 27.17852524433814 61 25.88997757374511
		 62 29.416662300768305 63 38.823043124218081 64 41.443770640358622 65 39.687900360141441
		 66 39.117591857910156 67 39.117591857910156 68 39.117591857910156 69 39.117591857910156
		 70 39.117591857910156 71 39.117591857910156 72 39.117591857910156 73 39.117591857910156
		 74 39.117591857910156 75 39.117591857910156 76 39.117591857910156 80 21.849998474121094
		 81 22.939095135276872 82 24.487497402957509 83 24.820124169993562 84 24.72435188293457
		 85 24.72435188293457 86 24.72435188293457 87 24.72435188293457 88 24.72435188293457
		 89 24.72435188293457 90 24.72435188293457 91 24.72435188293457 92 24.72435188293457
		 93 24.72435188293457 94 24.72435188293457 95 24.72435188293457 96 24.02888705159528
		 97 22.414470089901133 98 20.974991779011134 99 22.463848916650676 100 33.433748836500683
		 101 46.429245295978774 102 49.797416687011719 103 49.797416687011719 104 49.797416687011719
		 105 49.915733834480768 106 51.037497010265099 107 50.5354866071023 108 44.837201641926143
		 109 34.201414362252372 110 24.132226125986499 111 21.600925445556644 112 21.600925445556644
		 113 21.600925445556644 114 21.600925445556644 115 21.600925445556644 116 21.600925445556644
		 117 21.600925445556644 118 21.600925445556644 119 21.600925445556644 120 21.600925445556644
		 121 21.600925445556644 122 21.600925445556644 123 21.600925445556644 127 7.3603081703186026
		 128 10.923143357614917 129 14.97014977698559 130 18.810049340396457 131 22.011864127064349
		 132 24.088652781591918 133 24.609532106579568 134 24.010777125715375 135 22.932384575617586
		 136 21.705132004465455 137 20.722978697589472 138 20.758617588099902 139 23.414080112321038
		 140 28.018473266601646 141 32.40235806893822 142 34.514604809621595 143 34.571235656738281
		 144 34.571235656738281 145 34.571235656738281 146 34.571235656738281 147 34.571235656738281
		 148 34.571235656738281 149 34.571235656738281 150 34.571235656738281 151 33.58516925670731
		 152 30.341918115177887 153 26.633409500122074 154 27.777974682704045 155 28.367716130600485
		 156 27.144039647002625 157 25.828310538359986 158 24.106127939637027 159 23.359785270630095
		 160 23.17870604044726 161 22.532085202360651 162 21.762500499251754 163 21.600925445556644
		 164 21.600925445556644 165 21.600925445556644 166 21.600925445556644 167 21.600925445556644
		 168 21.600925445556644 169 21.600925445556644 170 21.600925445556644 171 21.600925445556644
		 172 21.600925445556644 173 21.600925445556644 174 21.600925445556644 175 21.600925445556644;
createNode animCurveTA -n "J_shoulder_L_rotateZ";
	rename -uid "C9E6F827-4206-1FE7-0C96-1380444518A1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.3975628614425659 2 1.9002947924802902
		 3 2.6178772023645145 4 2.9713180141955169 5 1.7175145160686558 6 -0.086845389492230751
		 7 -1.3355011866888162 8 -1.7811412811279297 9 -1.3355011866888162 10 -0.086845389492230751
		 11 1.717514516068654 12 3.582762387722402 13 3.3744162681980994 14 1.8666338377560334
		 15 0.86433774232864391 16 1.8709920647603582 17 2.74934451486798 18 1.4281895847320019
		 19 -1.9830670004672382 20 -5.4595667303619466 21 -7.5395988079358363 22 -7.6374745204505876
		 23 -6.8243364837368024 24 -6.6942248344421387 25 -6.422841627978725 26 -5.6414248284775406
		 27 -4.4442248344421396 28 -2.9756416339433249 29 -1.4128080349409537 30 0.055775165557861772
		 31 1.2529751595932617 32 2.0343919590944481 33 2.3057751655578613 34 2.3057751655578613
		 38 8.0458269119262713 39 8.0273956629639933 40 6.9438223255199727 41 5.1756623172760161
		 42 3.1898387911094543 43 1.350617830537419 44 -0.2811412811279288 45 -1.6113634967228183
		 46 -2.4796043850574705 47 -3.2002483558654617 48 -4.5767009641943677 49 -5.4251153575706565
		 50 -4.7642276287078866 51 -3.132468517042537 52 -1.3959867403732362 53 0.2357723712921147
		 54 1.6891892254076371 55 3.1312259004154628 56 3.8954927921295166 57 3.3263501020149913
		 58 2.414943235436513 59 1.8504930968886066 60 0.53158359321698123 61 -5.3636845195187979
		 62 -13.904222251541187 63 -14.172945885803536 64 -9.7877133691079372 65 -7.9155489778554742
		 66 -7.6260313514557518 67 -7.0915935904745844 68 -6.0806326925708465 69 -4.7027019577069877
		 70 -3.1071215618038011 71 -1.4667973987381444 72 0.040515956169994372 73 1.2514777125398284
		 74 2.0348613740610348 75 2.3057751655578613 76 2.3057751655578613 80 0.056791499257087701
		 81 1.7809772720329851 82 3.3734052025868566 83 4.4956654088080166 84 4.0036412903824452
		 85 2.5015903293751389 86 0.93612710836900259 87 -0.5659238526383028 88 -1.882875317826997
		 89 -2.9080357116994247 90 -3.5583526360076658 91 -3.7811412811279301 92 -3.5583526360076672
		 93 -2.9080357116994247 94 -1.882875317826999 95 -0.56592385263830902 96 1.2932324767529046
		 97 3.6371591860004342 98 5.7831103328198594 99 6.8714569957568727 100 5.3469189888560544
		 101 2.98310238684323 102 3.9299623966217037 103 3.6607732362450487 104 2.8795558656839146
		 105 1.3426544615086726 106 -3.8103407283796735 107 -9.0606923743027235 108 -10.509858030629287
		 109 -10.277264822292114 110 -10.631011755081454 111 -11.322459775895013 112 -11.591648936271667
		 113 -11.322459775895011 114 -10.541242405333881 115 -9.324467823880271 116 -7.7912424053338789
		 117 -6.0916489362716684 118 -4.3920554672094578 119 -2.8588300486630658 120 -1.6420554672094572
		 121 -0.86083809664832323 122 -0.59164893627166759 123 -0.59164893627166759 127 4.5552101135253906
		 128 4.4801895375306406 129 4.3076332492676395 130 4.1122024488458555 131 3.8022332216241708
		 132 3.1412793014127205 133 2.0017786668746407 134 0.86054281727002024 135 -0.016336589072517782
		 136 -0.73031333493801398 137 -1.3845306239798632 138 -2.257059314845721 139 -4.107286770551176
		 140 -6.4362237815857322 141 -8.1739187474459847 142 -8.553190330565986 143 -7.7552921177344922
		 144 -6.6726161090948217 145 -5.3918569509631009 146 -3.9874477102398274 147 -2.5410075471759477
		 148 -1.1365983064526723 149 0.14416085167904757 150 1.226836860318719 151 2.225538419361734
		 152 3.280091265105876 153 3.8954927921295166 154 2.989300427005595 155 2.5635171615389467
		 156 2.1982517974843496 157 -0.56984305841094018 158 -4.6216677543378406 159 -8.3129180764431929
		 160 -10.453066181370188 161 -11.449099125385452 162 -12.063623838805457 163 -12.524633893622438
		 164 -12.524633893622438 165 -11.997462143686183 166 -10.989960167250626 167 -9.5916489362716693
		 168 -7.9267745400095553 169 -6.1432683747531271 170 -4.399602790073299 171 -2.8507101251192677
		 172 -1.6342162903756983 173 -0.85821210155482408 174 -0.59164893627166759 175 -0.59164893627166759;
createNode animCurveTA -n "J_shoulder_R_rotateX";
	rename -uid "50987B73-41D5-5C01-D05D-0D8C2F9030D3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -49.779457092285163 2 -46.402163154238721
		 3 -39.3975294810799 4 -33.728004934224899 5 -34.697133602260905 6 -43.752391548667781
		 7 -56.74513557356866 8 -66.265268859863127 9 -68.529910447701312 10 -66.251506916198579
		 11 -62.49123231813207 12 -57.379109939146815 13 -43.870072673866112 14 -26.662466948548207
		 15 -18.619682312011719 16 -18.619682312011719 17 -18.619682312011719 18 -18.619682312011719
		 19 -18.619682312011719 20 -18.619682312011719 21 -18.619682312011719 22 -18.619682312011719
		 23 -18.619682312011719 24 -18.619682312011719 25 -18.619682312011719 26 -18.619682312011719
		 27 -18.619682312011719 28 -18.619682312011719 29 -18.619682312011719 30 -18.619682312011719
		 31 -18.619682312011719 32 -18.619682312011719 33 -18.619682312011719 34 -18.619682312011719
		 38 -49.779457092285163 39 -51.071227598871502 40 -52.098706651129675 41 -52.823081588745112
		 42 -53.179305140177412 43 -52.187594099163114 44 -47.990209154738999 45 -41.562040745534141
		 46 -35.368688943438165 47 -32.131675796508794 48 -34.349866930869162 49 -40.560310724355517
		 50 -44.530860988980479 51 -40.830330266660319 52 -35.158172117882174 53 -31.784910240173286
		 54 -33.183393348426961 55 -44.661532332265018 56 -59.324321746826172 57 -55.300710405430586
		 58 -49.605407600370235 59 -48.098487868795601 60 -48.617403638816953 61 -45.249298521781469
		 62 -38.884637926322313 63 -31.110780524687268 64 -23.867178176483581 65 -19.479952273332277
		 66 -18.619682312011719 67 -18.619682312011719 68 -18.619682312011719 69 -18.619682312011719
		 70 -18.619682312011719 71 -18.619682312011719 72 -18.619682312011719 73 -18.619682312011719
		 74 -18.619682312011719 75 -18.619682312011719 76 -18.619682312011719 80 -40.012805938720703
		 81 -38.533757026805262 82 -35.314911117894326 83 -32.985400235425828 84 -32.466489274550455
		 85 -33.450009528468229 86 -36.311472236712753 87 -41.656736660782087 88 -49.913189474627799
		 89 -63.923976108891289 90 -77.861167664109601 91 -84.070151901245083 92 -78.377603929175805
		 93 -66.911827475785799 94 -54.428953299387473 95 -47.610507539457011 96 -46.668253949596746
		 97 -45.67583078543349 98 -44.850064175090019 99 -43.146656624489069 100 -35.377941826695846
		 101 -24.517592253117254 102 -18.619682312011719 103 -22.481409583977438 104 -36.247335861730264
		 105 -45.154243920846831 106 -41.772079426016049 107 -34.923223929523587 108 -27.347725717009329
		 109 -21.819480069218912 110 -19.090188051632492 111 -18.619682312011719 112 -18.619682312011719
		 113 -18.619682312011719 114 -18.619682312011719 115 -18.619682312011719 116 -18.619682312011719
		 117 -18.619682312011719 118 -18.619682312011719 119 -18.619682312011719 120 -18.619682312011719
		 121 -18.619682312011719 122 -18.619682312011719 123 -18.619682312011719 127 -49.779457092285163
		 128 -54.535481405822374 129 -58.827184725683701 130 -62.469160669449998 131 -65.235772726834313
		 132 -66.858846043100144 133 -66.161835663772777 134 -60.527025082231162 135 -51.200732985574618
		 136 -41.202361314229215 137 -33.39014782970051 138 -30.896200180053711 139 -30.896200180053711
		 140 -30.896200180053711 141 -30.896200180053711 142 -30.896200180053711 143 -36.806672931262362
		 144 -51.58007270719996 145 -68.163636987001851 146 -79.16979402493449 147 -81.08812946269633
		 148 -75.820024235491502 149 -66.575290532457686 150 -54.248824593646518 151 -36.310228303006063
		 152 -12.677831061934889 153 -0.73521840572357178 154 -4.4316024746575851 155 -13.866796120408658
		 156 -18.619682312011719 157 -18.619682312011719 158 -18.619682312011719 159 -18.619682312011719
		 160 -18.619682312011719 161 -18.619682312011719 162 -18.619682312011719 163 -18.619682312011719
		 164 -18.619682312011719 165 -18.619682312011719 166 -18.619682312011719 167 -18.619682312011719
		 168 -18.619682312011719 169 -18.619682312011719 170 -18.619682312011719 171 -18.619682312011719
		 172 -18.619682312011719 173 -18.619682312011719 174 -18.619682312011719 175 -18.619682312011719;
createNode animCurveTA -n "J_shoulder_R_rotateY";
	rename -uid "AF0EE0C2-469C-3FF6-CA96-9E8080CC7CDF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -11.011977195739746 2 -12.867674846701084
		 3 -16.790330930564 4 -20.543775875781726 5 -22.538463507521758 6 -23.430994914599843
		 7 -23.933674490357738 8 -24.391315765380842 9 -26.061628788829605 10 -30.219264591822864
		 11 -35.130179484685293 12 -38.069837018061627 13 -35.3376269055777 14 -27.290020031948526
		 15 -21.600925445556644 16 -21.600925445556644 17 -21.600925445556644 18 -21.600925445556644
		 19 -21.600925445556644 20 -21.600925445556644 21 -21.600925445556644 22 -21.600925445556644
		 23 -21.600925445556644 24 -21.600925445556644 25 -21.600925445556644 26 -21.600925445556644
		 27 -21.600925445556644 28 -21.600925445556644 29 -21.600925445556644 30 -21.600925445556644
		 31 -21.600925445556644 32 -21.600925445556644 33 -21.600925445556644 34 -21.600925445556644
		 38 -11.011977195739746 39 -10.53785710801397 40 -10.538585417218757 41 -10.767237796783439
		 42 -10.957302081108097 43 -11.522663293094906 44 -13.792787357787628 45 -17.251525472783673
		 46 -20.44634541354608 47 -22.715890045165985 48 -24.443559546723659 49 -25.51321070042432
		 50 -26.02513189912985 51 -24.817545161054969 52 -22.6438140861551 53 -20.483557014465273
		 54 -22.226891332229506 55 -35.050302623865804 56 -44.669017791748047 57 -39.471682021672628
		 58 -27.40387787390674 59 -14.037233526146682 60 -7.813657512588585 61 -9.2474257713045329
		 62 -12.450885414190004 63 -16.175891084052903 64 -19.389012453251844 65 -21.240857582080146
		 66 -21.600925445556644 67 -21.600925445556644 68 -21.600925445556644 69 -21.600925445556644
		 70 -21.600925445556644 71 -21.600925445556644 72 -21.600925445556644 73 -21.600925445556644
		 74 -21.600925445556644 75 -21.600925445556644 76 -21.600925445556644 80 -21.849998474121094
		 81 -21.932722394156627 82 -22.163974712354801 83 -22.106099183770262 84 -22.262188087567178
		 85 -23.486463236954723 86 -25.291457373414712 87 -27.021828478696371 88 -28.666530894332976
		 89 -29.107266507803192 90 -27.182203054307234 91 -25.363205623626712 92 -26.452810520344851
		 93 -27.770321979346761 94 -28.293339424326312 95 -28.379730399601318 96 -28.013493098742281
		 97 -27.138858839443788 98 -26.344680368595387 99 -25.728610076073881 100 -24.154855549416631
		 101 -22.348136158784222 102 -21.600925445556644 103 -23.172755760903268 104 -24.438647592108307
		 105 -27.200220956632055 106 -25.68723605898445 107 -23.829718671729772 108 -23.313668294002408
		 109 -22.874124196260173 110 -21.928481627036128 111 -21.600925445556644 112 -21.600925445556644
		 113 -21.600925445556644 114 -21.600925445556644 115 -21.600925445556644 116 -21.600925445556644
		 117 -21.600925445556644 118 -21.600925445556644 119 -21.600925445556644 120 -21.600925445556644
		 121 -21.600925445556644 122 -21.600925445556644 123 -21.600925445556644 127 -11.011977195739746
		 128 -9.1430722929459094 129 -7.8885476073018266 130 -7.1447943978102906 131 -6.7933484921994607
		 132 -6.6979964588158794 133 -7.1356736656861175 134 -9.2716698963788922 135 -12.702152857011589
		 136 -16.15365248680094 137 -18.67506282723679 138 -19.450010299682617 139 -19.450010299682617
		 140 -19.450010299682617 141 -19.450010299682617 142 -19.450010299682617 143 -19.718628231729781
		 144 -19.84159223913823 145 -19.92196986551512 146 -19.807031091281349 147 -20.127144205103086
		 148 -21.674461996409455 149 -23.679707104157412 150 -25.248556783814795 151 -28.403874383919398
		 152 -35.293958119697358 153 -39.117591857910156 154 -34.025147320932582 155 -25.093811309136317
		 156 -21.600925445556644 157 -21.600925445556644 158 -21.600925445556644 159 -21.600925445556644
		 160 -21.600925445556644 161 -21.600925445556644 162 -21.600925445556644 163 -21.600925445556644
		 164 -21.600925445556644 165 -21.600925445556644 166 -21.600925445556644 167 -21.600925445556644
		 168 -21.600925445556644 169 -21.600925445556644 170 -21.600925445556644 171 -21.600925445556644
		 172 -21.600925445556644 173 -21.600925445556644 174 -21.600925445556644 175 -21.600925445556644;
createNode animCurveTA -n "J_shoulder_R_rotateZ";
	rename -uid "05F04665-4184-E4E6-55EC-5EAFE43666DB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.3975628614425659 2 -0.35544016918245791
		 3 1.8465138231087628 4 4.1382081352788127 5 5.8169368114049176 6 6.0865886181703557
		 7 3.9400359588532514 8 0.84606089782720961 9 -0.12500229833109344 10 0.79474664498452796
		 11 2.3142036556515579 12 3.5342635081476979 13 3.2133424093958616 14 1.3815608458637607
		 15 0.59164893627166759 16 0.80272476352098809 17 1.4104933853552444 18 2.341648936271667
		 19 3.4838803144374104 20 4.6994175581059237 21 5.8416489362716666 22 6.7728044871880897
		 23 7.3805731090223459 24 7.5916489362716684 25 7.3805731090223459 26 6.7728044871880906
		 27 5.8416489362716684 28 4.6994175581059237 29 3.4838803144374126 30 2.341648936271667
		 31 1.410493385355245 32 0.80272476352098898 33 0.59164893627166759 34 0.59164893627166759
		 38 -1.3975628614425659 39 -1.3907536579873854 40 -0.83535391403598891 41 0.17209857463836653
		 42 1.485264126843342 43 3.143751395976579 44 5.3391171746188819 45 7.528325821538508
		 46 9.0653426943664979 47 9.5990944862365755 48 8.4575105175097729 49 5.4108263052461174
		 50 2.6117543883436491 51 2.4215373955992998 52 2.4016540841971952 53 1.7290270055830579
		 54 0.84003423696418522 55 0.027436310087594229 56 -0.86433774232864391 57 -1.2422980631210239
		 58 -1.4592069064719861 59 -0.73096511603427716 60 0.64992983406891769 61 2.5975412138713558
		 62 4.7247611029795289 63 6.4905009300516605 64 7.7680187331643715 65 8.477017293541957
		 66 8.5370941498825559 67 8.1095439410976233 68 7.3007752227746332 69 6.1984306348835467
		 70 4.9219663181609974 71 3.609706987708472 72 2.4038563037819607 73 1.4350868986860936
		 74 0.80837996946912927 75 0.59164893627166759 76 0.59164893627166759 80 -0.056791499257087701
		 81 0.59418010187738601 82 1.8999721843577926 83 3.1358804175388522 84 4.3041716148233071
		 85 5.5161172056504792 86 6.5676735412411018 87 6.7932272662991871 88 5.5079233083377526
		 89 2.2351564419943721 90 -2.7653287481061728 91 -6.0247659206390196 92 -2.847541100292128
		 93 1.642212290695273 94 4.5245883565048128 95 5.0961813408889372 96 3.593153992360171
		 97 1.4568047281258272 98 -0.48982140977405209 99 -1.4780441023018984 100 -0.52348848018126704
		 101 0.55868165571689232 102 0.59164893627166759 103 1.5919444915097216 104 -0.23165231213692272
		 105 -2.6483380106228003 106 0.058364318458751459 107 4.0812315228770562 108 7.1804600226622801
		 109 8.4152180019806515 110 8.8728102685603307 111 9.3714032595998589 112 9.5916489362716675
		 113 9.3714032595998571 114 8.7322254109589323 115 7.7366825715877976 116 6.4822254109589306
		 117 5.0916489362716684 118 3.7010724615844057 119 2.4466153009555391 120 1.4510724615844046
		 121 0.81189461294347676 122 0.59164893627166759 123 0.59164893627166759 127 -1.3975628614425659
		 128 -2.3932490384942038 129 -3.1810229973759205 130 -3.6758252662542987 131 -3.7624925659133033
		 132 -3.3137566545474417 133 -1.9366507461723368 134 0.97928477507242728 135 4.3832545977090955
		 136 7.0104361232159533 137 8.5571027498242564 138 9.338627212013435 139 9.766056170877647
		 140 9.9113470837473869 141 9.766056170877647 142 9.3386272120134386 143 8.2578977153329944
		 144 4.6116939732261013 145 -2.2655369785166615 146 -9.1527770201127883 147 -11.833276027328491
		 148 -10.676718619664216 149 -8.1760081272782497 150 -5.0489554443826865 151 -1.3574861009633208
		 152 1.3858830160418143 153 -2.3057751655578613 154 -0.86175954048213987 155 1.3465872233585912
		 156 2.4741999269779997 157 3.7649438144396914 158 5.2179984683395455 159 6.7042536060532392
		 160 8.0916489362716675 161 9.2569082954207964 162 10.096493275783764 163 10.53580306739731
		 164 10.53580306739731 165 10.096493275783764 166 9.2569082954207982 167 8.0916489362716675
		 168 6.7042536060532409 169 5.2179984683395499 170 3.7649438144396941 171 2.4741999269780006
		 172 1.460455064691693 173 0.81378490734096465 174 0.59164893627166759 175 0.59164893627166759;
createNode animCurveTA -n "J_spine_rotateX";
	rename -uid "E0234F2C-487C-127B-CBA0-BF842619EAD0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7 2 7 3 7 4 7 5 7 6 7 7 7 8 7 9 7 10 7
		 11 7 12 6.9507920040585454 13 6.2134904780558431 14 5.0910746549221981 15 4.5 16 4.5
		 17 4.5 18 4.5 19 4.5 20 4.5 21 4.5 22 4.5 23 4.5 24 4.5 25 4.5 26 4.5 27 4.5 28 4.5
		 29 4.5 30 4.5 31 4.5 32 4.5 33 4.5 34 4.5 38 7 39 7 40 7 41 7 42 7 43 7 44 7 45 7
		 46 7 47 6.8281250000000071 48 6.0474730947066329 49 5.0242512356505431 50 4.5 51 4.5
		 52 4.5 53 4.5 54 4.5 55 4.5 56 4.5 57 4.5 58 4.5 59 4.5 60 4.5 61 4.5 62 4.5 63 4.5
		 64 4.5 65 4.5 66 4.5 67 4.5 68 4.5 69 4.5 70 4.5 71 4.5 72 4.5 73 4.5 74 4.5 75 4.5
		 76 4.5 80 7 81 7 82 7 83 7 84 7 85 7 86 7 87 7 88 7 89 7 90 7 91 7 92 7 93 7 94 7
		 95 7 96 6.5862719892644375 97 5.6427060081845646 98 4.8195495190263671 99 4.5 100 4.5
		 101 4.5 102 4.5 103 4.5 104 4.5 105 4.5 106 4.5 107 4.5 108 4.5 109 4.5 110 4.5 111 4.5
		 112 4.5 113 4.5 114 4.5 115 4.5 116 4.5 117 4.5 118 4.5 119 4.5 120 4.5 121 4.5 122 4.5
		 123 4.5 127 7 128 7 129 7 130 7 131 7 132 7 133 6.9314575522235877 134 6.5759764731530286
		 135 5.943075484204674 136 5.2346212868180029 137 4.6772000354133105 138 4.5 139 4.5
		 140 4.5 141 4.5 142 4.5 143 4.5 144 4.5 145 4.5 146 4.5 147 4.5 148 4.5 149 4.5 150 4.5
		 151 4.5 152 4.5 153 4.5 154 4.5 155 4.5 156 4.5 157 4.5 158 4.5 159 4.5 160 4.5 161 4.5
		 162 4.5 163 4.5 164 4.5 165 4.5 166 4.5 167 4.5 168 4.5 169 4.5 170 4.5 171 4.5 172 4.5
		 173 4.5 174 4.5 175 4.5;
createNode animCurveTA -n "J_toe_L_rotateX";
	rename -uid "2A663D7F-4B9C-B501-6998-7183191BB525";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0 3 0 4 0 5 -0.12034400928571275 6 -0.61744356902849151
		 7 -1.3400929743791443 8 -1.8652160358428878 9 -2 10 -2 11 -2 12 -1.8326927911728574
		 13 0.67413258356592543 14 4.4903457384157992 15 6.5 16 6.5 17 6.5 18 6.4585391082763568
		 19 5.8701371361260604 20 4.5914915715487421 21 2.9406266119843329 22 1.3589958084326887
		 23 0.23687775958278437 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 -0.036775389192990372 40 -0.21099614967283628 41 -0.63248001933095599 42 -1.4255920372407083
		 43 -2.9055275919366204 44 -5.4009786936883355 45 -8.3178119082807296 46 -10.401713408255217
		 47 -10.381250000000025 48 -7.5709031409438765 49 -3.8873044483419545 50 -2 51 -2
		 52 -2 53 -2 54 -1.1743001700683526 55 2.7585038265307076 56 6.5 57 5.4657644114984176
		 58 3.2697471746781104 59 0.99504854078339922 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0 81 -0.3488793314200912 82 -1.0959369419642835
		 83 -1.768724755527221 84 -1.6351275198228474 85 0.13930500500032117 86 3.015973221797752
		 87 5.646804863238807 88 6.1266573992878772 89 3.603040557238598 90 -0.074521756749621221
		 91 -1.9919555544853198 92 -1.7095618435162663 93 -1.0544221836553551 94 -0.14633779162068106
		 95 0.89967855682930231 96 2.4398647530022499 97 4.4214206751612641 98 5.9418536367923114
		 99 6.1679555126096037 100 4.2816469386413472 101 1.5105478474213758 102 0 103 1.7879549585459593
		 104 4.9005172326743835 105 6.4601338673124458 106 5.8806410597818095 107 4.6215501296677299
		 108 2.9836008846567199 109 1.399017626924604 110 0.26414756175058196 111 0 112 0
		 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0 122 0 123 0 127 0 128 0.47926815157670383
		 129 1.7129879346309054 130 3.3553489108018457 131 4.9875920311020545 132 6.1365457075712539
		 133 6.2669553951736647 134 5.058319393378488 135 2.9064564933254387 136 0.49771263038488373
		 137 -1.3975191495521886 138 -2 139 -2 140 -2 141 -2 142 -2 143 -2.1637347510712468
		 144 -2.5267873688125526 145 -2.9137626702254353 146 -3.1728155825636803 147 -3.2081089764030635
		 148 -3.0378327923058133 149 -2.7260202830649796 150 -2.3152251275510309 151 -1.7835396072491219
		 152 -1.0321620695152933 153 0 154 2.6986835166407395 155 5.5230829689596508 156 6.4423179996029925
		 157 5.960963607104028 158 4.9085948201347085 159 3.5530496103068008 160 2.1119774765566932
		 161 0.88205900990690922 162 0.12447367309363634 163 0 164 0 165 0 166 0 167 0 168 0
		 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_toe_R_rotateX";
	rename -uid "511E5375-4FCE-BE5E-9999-C2AD609E334C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.1689000850340221 3 3.6756655373087548
		 4 5.8530628520939887 5 6.3760558379059251 6 5.8330417198581284 7 4.9255143052282913
		 8 3.9556160392761495 9 3.0612462199723818 10 2.1014613375536961 11 1.2948688739137746
		 12 1 13 1 14 1 15 1 16 0.17741681281889088 17 -1.2617885841836851 18 -1.9872428059577911
		 19 -1.8061961164453226 20 -1.4127665521423931 21 -0.90480816726661151 22 -0.41815254873816188
		 23 -0.072885460622582374 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 0.72945781554525224 40 2.4932823765358649 41 4.5666398906707144 42 6.0742325921853713
		 43 5.9401189852311846 44 3.6506352679426057 45 0.23273077325436337 46 -2.45176001998676
		 47 -3.2078906250000014 48 -2.981895154057717 49 -2.5557909109933186 50 -1.9976515764509513
		 51 -1.1106919817242846 52 -0.065233451583789973 53 0.71207031250001651 54 1 55 1
		 56 1 57 1.8751223680586475 58 3.7332909693341669 59 5.6580358715994672 60 6.4562959764960572
		 61 5.8172178531568903 62 4.4749634054793912 63 2.7571897645289418 64 1.1528757398956235
		 65 0.18861979581870414 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0
		 81 0.1744396657100456 82 0.54796847098214174 83 0.88436237776361049 84 0.94689262579655109
		 85 0.67640775372048001 86 0.19165488997865918 87 -0.36844283609213269 88 -0.84296961685035976
		 89 -1.253645845295815 90 -1.6479367892932271 91 -2.0153888940811182 92 -2.4052004948393226
		 93 -2.7972829257533776 94 -3.1024206322357633 95 -3.2406343950732666 96 -3.2267932710193419
		 97 -3.0474185035342436 98 -2.5911666101987789 99 -1.4836889924889396 100 1.2820982062450594
		 101 4.7114117456334217 102 6.5 103 4.1619050542091305 104 0.091631311118113415 105 -1.9877335009146089
		 106 -1.8094280915036756 107 -1.4220153346860982 108 -0.91803102331867015 109 -0.43046695368540067
		 110 -0.081276169269684839 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0
		 121 0 122 0 123 0 127 0 128 0.0737335606400574 129 0.26353659857256739 130 0.516207520725949
		 131 0.76732179923153776 132 0.94408395154991986 133 0.8834776975868327 134 0.27915974281350764
		 135 -0.79677172465532065 136 -2.0011436082464562 137 -2.9487595747760942 138 -3.2354220569552439
		 139 -3.1135838817272865 140 -2.8489120082855175 141 -2.4724034030708055 142 -2.0156489419470756
		 143 -1.5153363206088568 144 -0.96013594144807157 145 -0.30320128852116857 146 0.49625667143187907
		 147 1.6213835166878878 148 3.2234924881288807 149 4.9066879276408093 150 6.0698491449033583
		 151 5.8361880848583265 152 3.6289254783420009 153 1 154 -0.65494351750860813 155 -1.7223354022123953
		 156 -1.9822517131488964 157 -1.8341425406538943 158 -1.5103368483727113 159 -1.0932460213650188
		 160 -0.64983924563011231 161 -0.2714027728420752 162 -0.038299593370402459 163 0
		 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_twist_L_rotateX";
	rename -uid "56973727-4AF2-D30E-3213-DE9D14BB0315";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 34.872940063476562 2 37.463374149140868
		 3 39.983088102554817 4 40.587269160030651 5 40.494388580322266 6 40.494388580322266
		 7 40.494388580322266 8 40.494388580322266 9 40.494388580322266 10 40.494388580322266
		 11 40.494388580322266 12 40.574084055151275 13 41.647000175407932 14 42.433127928578131
		 15 42.369636535644531 16 42.197989245949962 17 41.27907063515331 18 40.179366600036609
		 19 40.020798890775559 20 39.582603573748862 21 37.756376179557314 22 34.597432999802251
		 23 31.629407998655921 24 30.935220718383789 25 30.935220718383789 26 30.935220718383789
		 27 30.935220718383789 28 30.935220718383789 29 30.935220718383789 30 30.935220718383789
		 31 30.935220718383789 32 30.935220718383789 33 30.935220718383789 34 30.935220718383789
		 38 42.993598937988281 39 43.04026287550505 40 42.450386931133934 41 41.510210418701206
		 42 40.728418524424221 43 40.494388580322266 44 40.494388580322266 45 40.494388580322266
		 46 40.494388580322266 47 40.516757507324222 48 40.445507421104274 49 39.989781209157456
		 50 39.604598999023438 51 39.604598999023438 52 39.604598999023438 53 39.604598999023438
		 54 39.610375352275611 55 39.703735000493587 56 40.214401245117188 57 44.242397698013384
		 58 50.940619643172724 59 57.92999797495068 60 62.208877672915598 61 63.429646646110385
		 62 61.003487644137202 63 50.646802317366912 64 39.103591141384882 65 32.25112434349488
		 66 30.935220718383789 67 30.935220718383789 68 30.935220718383789 69 30.935220718383789
		 70 30.935220718383789 71 30.935220718383789 72 30.935220718383789 73 30.935220718383789
		 74 30.935220718383789 75 30.935220718383789 76 30.935220718383789 80 48.992713928222663
		 81 48.176127532978349 82 45.03841938107356 83 41.701824910981266 84 40.494388580322266
		 85 40.494388580322266 86 40.494388580322266 87 40.494388580322266 88 40.494388580322266
		 89 40.494388580322266 90 40.494388580322266 91 40.494388580322266 92 40.494388580322266
		 93 40.494388580322266 94 40.494388580322266 95 40.494388580322266 96 40.245347929957759
		 97 39.658047759532955 98 39.125102905409676 99 38.941646807248901 100 38.527428625181507
		 101 35.69405626160755 102 33.657550811767578 103 33.657550811767578 104 33.657550811767578
		 105 33.763707676712357 106 35.365055851936383 107 39.008206311996304 108 42.870834824511796
		 109 43.689099133913231 110 41.877361844893237 111 41.164718627929688 112 41.164718627929688
		 113 41.164718627929688 114 41.164718627929688 115 41.164718627929688 116 41.164718627929688
		 117 41.164718627929688 118 41.164718627929688 119 41.164718627929688 120 41.164718627929688
		 121 41.164718627929688 122 41.164718627929688 123 41.164718627929688 127 24.361186981201172
		 128 28.096817216182071 129 32.126899371168371 130 35.757879388162024 131 38.498999341982646
		 132 40.060472229869987 133 40.453407234683326 134 40.238592284118226 135 39.847670499319939
		 136 39.396627760069734 137 39.030939293905178 138 38.974940359388064 139 39.365237307548526
		 140 39.73160119628907 141 39.72823727047524 142 39.608651495012296 143 39.604598999023438
		 144 39.604598999023438 145 39.604598999023438 146 39.604598999023438 147 39.604598999023438
		 148 39.604598999023438 149 39.604598999023438 150 39.604598999023438 151 39.594926982157894
		 152 39.668394462757369 153 40.214401245117188 154 47.50031773611277 155 57.976243971292874
		 156 61.930602522689469 157 61.210798433247028 158 58.944057769622958 159 54.970591053873434
		 160 49.716880762447317 161 44.797004118890243 162 41.680040016304076 163 41.164718627929688
		 164 41.164718627929688 165 41.164718627929688 166 41.164718627929688 167 41.164718627929688
		 168 41.164718627929688 169 41.164718627929688 170 41.164718627929688 171 41.164718627929688
		 172 41.164718627929688 173 41.164718627929688 174 41.164718627929688 175 41.164718627929688;
createNode animCurveTA -n "J_twist_L_rotateY";
	rename -uid "A46E6A67-4ABE-4F06-84C6-0095FF35F86D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 14.487735748291017 2 16.179061205104915
		 3 19.226698838453 4 21.749572136973875 5 22.420061111450195 6 22.420061111450195
		 7 22.420061111450195 8 22.420061111450195 9 22.420061111450195 10 22.420061111450195
		 11 22.420061111450195 12 22.381084826532668 13 21.732029305832757 14 20.278252315209844
		 15 19.149301528930664 16 18.971158658823189 17 18.514513464129696 18 17.26455344009393
		 19 14.757775038911403 20 10.806101549278713 21 5.923598427987308 22 1.5298448740574357
		 23 -1.3866738037865209 24 -1.9809274673461916 25 -1.9809274673461916 26 -1.9809274673461916
		 27 -1.9809274673461916 28 -1.9809274673461916 29 -1.9809274673461916 30 -1.9809274673461916
		 31 -1.9809274673461916 32 -1.9809274673461916 33 -1.9809274673461916 34 -1.9809274673461916
		 38 22.844806671142578 39 23.323350694727733 40 23.333621126489579 41 22.978512268066421
		 42 22.562266389528897 43 22.420061111450195 44 22.420061111450195 45 22.420061111450195
		 46 22.420061111450195 47 22.066622161865251 48 20.355978475200885 49 17.895731193990205
		 50 16.538578033447266 51 16.538578033447266 52 16.538578033447266 53 16.538578033447266
		 54 16.613426423981046 55 16.995657584385011 56 17.524126052856445 57 18.700073609081308
		 58 19.814386271814129 59 19.918073623885906 60 18.132589572201653 61 11.623592260205037
		 62 4.4761411465763743 63 1.8630734667049291 64 -0.38396019375818002 65 -1.7266863683497304
		 66 -1.9809274673461916 67 -1.9809274673461916 68 -1.9809274673461916 69 -1.9809274673461916
		 70 -1.9809274673461916 71 -1.9809274673461916 72 -1.9809274673461916 73 -1.9809274673461916
		 74 -1.9809274673461916 75 -1.9809274673461916 76 -1.9809274673461916 80 13.508359909057617
		 81 17.782163024857862 82 21.256987692066595 83 22.390601184984455 84 22.420061111450195
		 85 22.420061111450195 86 22.420061111450195 87 22.420061111450195 88 22.420061111450195
		 89 22.420061111450195 90 22.420061111450195 91 22.420061111450195 92 22.420061111450195
		 93 22.420061111450195 94 22.420061111450195 95 22.420061111450195 96 22.244355846367718
		 97 21.830834584009096 98 21.453822321105168 99 21.057555242441136 100 18.990613446162847
		 101 12.970903106076282 102 5.9859733581542969 103 5.9859733581542969 104 5.9859733581542969
		 105 6.294177659710491 106 9.7694847068744792 107 13.297960499780523 108 13.001353160814769
		 109 9.8022912344770958 110 7.2438974293827432 111 6.7845458984375 112 6.7845458984375
		 113 6.7845458984375 114 6.7845458984375 115 6.7845458984375 116 6.7845458984375 117 6.7845458984375
		 118 6.7845458984375 119 6.7845458984375 120 6.7845458984375 121 6.7845458984375 122 6.7845458984375
		 123 6.7845458984375 127 8.8170680999755859 128 11.851307577386054 129 14.931625173135785
		 130 17.809676117892938 131 20.278377489015444 132 21.916412678319567 133 22.391115785825011
		 134 22.239655397687635 135 21.964479948642307 136 21.646397647721443 137 21.386832603946026
		 138 21.223029766309846 139 20.547006411211829 140 19.102824295043916 141 17.449155463332197
		 142 16.562978766670021 143 16.538578033447266 144 16.538578033447266 145 16.538578033447266
		 146 16.538578033447266 147 16.538578033447266 148 16.538578033447266 149 16.538578033447266
		 150 16.538578033447266 151 16.637132513682872 152 16.990709213107628 153 17.524126052856445
		 154 19.028521734237625 155 19.306668445898556 156 18.438939628685439 157 16.375099404471165
		 158 12.794390147520605 159 9.7098054290324374 160 7.9319637880013145 161 7.1235980082348993
		 162 6.8220160833516097 163 6.7845458984375 164 6.7845458984375 165 6.7845458984375
		 166 6.7845458984375 167 6.7845458984375 168 6.7845458984375 169 6.7845458984375 170 6.7845458984375
		 171 6.7845458984375 172 6.7845458984375 173 6.7845458984375 174 6.7845458984375 175 6.7845458984375;
createNode animCurveTA -n "J_twist_L_rotateZ";
	rename -uid "788B9FC6-4564-AB2F-478C-A6A0FDCB88B3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.38771072030067444 2 -0.78132086883597551
		 3 -3.1831761236739338 4 -6.3980339914676359 5 -7.5618019104003897 6 -7.5618019104003897
		 7 -7.5618019104003897 8 -7.5618019104003897 9 -7.5618019104003897 10 -7.5618019104003897
		 11 -7.5618019104003897 12 -7.6575872539306369 13 -9.3089952666247715 14 -13.324779939101642
		 15 -16.195732116699219 16 -13.53391665356382 17 -9.4554696719792108 18 -6.8914298362731401
		 19 -5.2497247308748278 20 -4.385025971234656 21 -5.302506172439247 22 -7.4795483402652616
		 23 -9.3886639159552967 24 -9.8056764602661133 25 -9.8056764602661133 26 -9.8056764602661133
		 27 -9.8056764602661133 28 -9.8056764602661133 29 -9.8056764602661133 30 -9.8056764602661133
		 31 -9.8056764602661133 32 -9.8056764602661133 33 -9.8056764602661133 34 -9.8056764602661133
		 38 0.39267674088478088 39 -0.52856637760812097 40 -2.6420709471442696 41 -5.1690410804747779
		 42 -7.0329015887578734 43 -7.5618019104003897 44 -7.5618019104003897 45 -7.5618019104003897
		 46 -7.5618019104003897 47 -7.759678459167473 48 -8.9428990639545471 49 -11.08296039748914
		 50 -12.418340682983398 51 -12.418340682983398 52 -12.418340682983398 53 -12.418340682983398
		 54 -12.003289061394032 55 -9.9015202645792542 56 -7.1019463539123535 57 -2.6190649081377062
		 58 4.0199655952424065 59 11.654788857139163 60 16.867377799056875 61 17.517768797154332
		 62 10.95182287856518 63 -0.80197030428493599 64 -7.4831955040290064 65 -9.5262703778488493
		 66 -9.8056764602661133 67 -9.8056764602661133 68 -9.8056764602661133 69 -9.8056764602661133
		 70 -9.8056764602661133 71 -9.8056764602661133 72 -9.8056764602661133 73 -9.8056764602661133
		 74 -9.8056764602661133 75 -9.8056764602661133 76 -9.8056764602661133 80 8.0122165679931641
		 81 5.2986728090738744 82 -0.57646299777045096 83 -5.8021694662113523 84 -7.5618019104003897
		 85 -7.5618019104003897 86 -7.5618019104003897 87 -7.5618019104003897 88 -7.5618019104003897
		 89 -7.5618019104003897 90 -7.5618019104003897 91 -7.5618019104003897 92 -7.5618019104003897
		 93 -7.5618019104003897 94 -7.5618019104003897 95 -7.5618019104003897 96 -7.7378229695497804
		 97 -8.1560655132645472 98 -8.5382570351637916 99 -9.6465412955965544 100 -15.732798903292176
		 101 -27.135337234451743 102 -33.361061096191406 103 -33.361061096191406 104 -33.361061096191406
		 105 -33.171016429468054 106 -30.239573663983954 107 -23.074122767487321 108 -12.929279905013489
		 109 -3.391613427956834 110 2.7227628342933445 111 4.0120253562927246 112 4.0120253562927246
		 113 4.0120253562927246 114 4.0120253562927246 115 4.0120253562927246 116 4.0120253562927246
		 117 4.0120253562927246 118 4.0120253562927246 119 4.0120253562927246 120 4.0120253562927246
		 121 4.0120253562927246 122 4.0120253562927246 123 4.0120253562927246 127 -11.127144813537598
		 128 -10.258741610351914 129 -9.2098724317878755 130 -8.3129870301414197 131 -7.7760901863562699
		 132 -7.5879913956766236 133 -7.590718291405917 134 -7.7426981657897596 135 -8.0206607839440736
		 136 -8.3432578069482322 137 -8.605978395634768 138 -8.7122672256259648 139 -8.9971559550080986
		 140 -9.9794248657226792 141 -11.479760233254686 142 -12.392510958595354 143 -12.418340682983398
		 144 -12.418340682983398 145 -12.418340682983398 146 -12.418340682983398 147 -12.418340682983398
		 148 -12.418340682983398 149 -12.418340682983398 150 -12.418340682983398 151 -11.855687405060676
		 152 -9.8845817211513261 153 -7.1019463539123535 154 0.3224269186706813 155 11.320521291091563
		 156 16.633335317610886 157 16.356188928570052 158 14.780323295572606 159 11.745543757973028
		 160 8.2608622781841188 161 5.6402226171262724 162 4.2276499549685749 163 4.0120253562927246
		 164 4.0120253562927246 165 4.0120253562927246 166 4.0120253562927246 167 4.0120253562927246
		 168 4.0120253562927246 169 4.0120253562927246 170 4.0120253562927246 171 4.0120253562927246
		 172 4.0120253562927246 173 4.0120253562927246 174 4.0120253562927246 175 4.0120253562927246;
createNode animCurveTA -n "J_twist_R_rotateX";
	rename -uid "F5FD5F49-4B26-89A4-D0D0-13997F4AE1C8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.8684238822076005e-14 2 -0.30740060363983895
		 3 -1.3365075200101915 4 -3.9084802312152296 5 -7.1946993138186981 6 -9.4290735362683247
		 7 -12.623158587467854 8 -17.93788751220686 9 -22.762660609874519 10 -25.371933498488012
		 11 -27.035055732037751 12 -30.099176957052666 13 -35.453422952447518 14 -40.434238801956155
		 15 -42.420787811279297 16 -41.223587923088871 17 -39.447684776890021 18 -38.593389434814462
		 19 -38.942559955548269 20 -39.70104944537124 21 -40.679697422807699 22 -41.616510812548562
		 23 -42.280654978589958 24 -42.420787811279297 25 -42.420787811279297 26 -42.420787811279297
		 27 -42.420787811279297 28 -42.420787811279297 29 -42.420787811279297 30 -42.420787811279297
		 31 -42.420787811279297 32 -42.420787811279297 33 -42.420787811279297 34 -42.420787811279297
		 38 -2.8684238822076005e-14 39 6.3919984353918657 40 10.138621994135292 41 12.991427192687878
		 42 17.000733177821072 43 24.147527474619444 44 34.60812947359512 45 46.606110226170387
		 46 58.101593088628078 47 69.037519531249828 48 82.353713081826967 49 -55.37857193120977
		 50 -72.265959002359125 51 -64.211190741966888 52 -57.220827209213354 53 -52.306391143798727
		 54 -49.562760432055576 55 -44.854312417575137 56 -38.757129669189453 57 -38.904933781714668
		 58 -38.723487392185476 59 -38.187108941953987 60 -38.345944780758465 61 -38.938666913051989
		 62 -39.698628241960684 63 -40.757685996240447 64 -41.765070258646553 65 -42.320766455664938
		 66 -42.420787811279297 67 -42.420787811279297 68 -42.420787811279297 69 -42.420787811279297
		 70 -42.420787811279297 71 -42.420787811279297 72 -42.420787811279297 73 -42.420787811279297
		 74 -42.420787811279297 75 -42.420787811279297 76 -42.420787811279297 80 1.5644742581500184e-14
		 81 4.3882733036701662 82 5.0665067256518803 83 3.9870393508804236 84 2.9731645277016794
		 85 0.94020348127418785 86 -2.6249421193162772 87 -7.1348906904580032 88 -12.410772240697383
		 89 -18.704745683808586 90 -24.006924065761886 91 -27.633424758911143 92 -28.540781340369566
		 93 -28.919385136087755 94 -29.882147186723728 95 -31.177681598154912 96 -32.915580061893117
		 97 -34.953378278300796 98 -36.452454467380925 99 -37.166061216847432 100 -38.345903123754958
		 101 -40.807690082731725 102 -42.420787811279297 103 -38.331473812648142 104 -33.989137261504162
		 105 -34.514590915636134 106 -34.003288297653185 107 -34.148632833597617 108 -36.393947716927038
		 109 -39.529680429705088 110 -41.883005192808525 111 -42.420787811279297 112 -42.420787811279297
		 113 -42.420787811279297 114 -42.420787811279297 115 -42.420787811279297 116 -42.420787811279297
		 117 -42.420787811279297 118 -42.420787811279297 119 -42.420787811279297 120 -42.420787811279297
		 121 -42.420787811279297 122 -42.420787811279297 123 -42.420787811279297 127 6.162324780502066e-15
		 128 4.653702207020137 129 7.0566178102818062 130 8.1470817898892918 131 9.0743278614696941
		 132 11.124250170061316 133 15.486354016183153 134 22.102253806237659 135 29.655262774479446
		 136 37.319330360003406 137 44.948256721107263 138 52.978119981617773 139 62.469670615877433
		 140 72.731350524902524 141 82.088773354974876 142 89.283631436095064 143 -82.18039190837321
		 144 -70.662548722350778 145 -59.277041979776655 146 -51.100026196183073 147 -47.78994549869681
		 148 -48.388543932953738 149 -49.271609940830544 150 -47.573474129029769 151 -43.9073699947878
		 152 -41.444022643254762 153 -43.866069793701172 154 -42.372479341883327 155 -39.902854741725754
		 156 -39.790910052735761 157 -40.747845569054313 158 -41.440011837055891 159 -41.925988247199939
		 160 -42.218503217210575 161 -42.364704796027162 162 -42.416315210550017 163 -42.420787811279297
		 164 -42.420787811279297 165 -42.420787811279297 166 -42.420787811279297 167 -42.420787811279297
		 168 -42.420787811279297 169 -42.420787811279297 170 -42.420787811279297 171 -42.420787811279297
		 172 -42.420787811279297 173 -42.420787811279297 174 -42.420787811279297 175 -42.420787811279297;
createNode animCurveTA -n "J_twist_R_rotateY";
	rename -uid "57AF76C7-493F-EFC8-CCFE-3785955F440E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.5902773592947552e-15 2 -0.34448110790884995
		 3 0.42191480508320933 4 1.2712451347920619 5 1.0554003749071639 6 0.16398785257469708
		 7 -0.77610226473495458 8 -1.1066488399505661 9 -1.561741855013562 10 -3.7360204377844672
		 11 -6.07078192296889 12 -5.6310240096369641 13 1.1489132405279667 14 10.473831160608569
		 15 14.921167373657225 16 14.250052854291036 17 13.776867605462362 18 13.616078126907352
		 19 13.73131126856074 20 13.984235369502283 21 14.315890198103824 22 14.639172532422609
		 23 14.871695781646132 24 14.921167373657225 25 14.921167373657225 26 14.921167373657225
		 27 14.921167373657225 28 14.921167373657225 29 14.921167373657225 30 14.921167373657225
		 31 14.921167373657225 32 14.921167373657225 33 14.921167373657225 34 14.921167373657225
		 38 1.5902773592947552e-15 39 -1.4189048507491362 40 -2.9067614924883118 41 -4.6149486351012534
		 42 -6.6802803748449664 43 -9.3339756026155651 44 -12.62390126302607 45 -16.102022826421781
		 46 -19.208591924942979 47 -21.665032348632788 48 -24.202357567543885 49 20.758060092481177
		 50 26.43474288402324 51 20.494532896773848 52 13.887093347371163 53 10.723814182281458
		 54 7.9765425825370757 55 -2.2629392065542171 56 -12.159401893615723 57 -8.4831931159550429
		 58 -1.2768646974027511 59 4.9216874661906722 60 7.1611881233526811 61 7.8150049251926159
		 62 9.4333332204932123 63 11.596647199415326 64 13.586034126810814 65 14.711040732197631
		 66 14.921167373657225 67 14.921167373657225 68 14.921167373657225 69 14.921167373657225
		 70 14.921167373657225 71 14.921167373657225 72 14.921167373657225 73 14.921167373657225
		 74 14.921167373657225 75 14.921167373657225 76 14.921167373657225 80 4.7708321837633839e-15
		 81 -0.88589056836974001 82 -1.0651608435266786 83 -1.0112023268536119 84 -0.61246028907796979
		 85 0.86984686816187418 86 2.2675342318298988 87 1.4517475206390131 88 -1.7555541946242614
		 89 -3.675453663660238 90 -3.4565055322615579 91 -2.6341960221528833 92 0.88495872357673366
		 93 7.6610056223034348 94 14.452243690269901 95 17.920209708514356 96 18.453992378427881
		 97 18.866879529044727 98 19.098968817282696 99 18.872712221340258 100 17.734519335550576
		 101 15.804274369307914 102 14.921167373657225 103 18.335973546495314 104 22.208268158030403
		 105 22.241720023970217 106 22.496168401547845 107 22.087434465966254 108 20.075849940035624
		 109 17.409768378588662 110 15.386159993951843 111 14.921167373657225 112 14.921167373657225
		 113 14.921167373657225 114 14.921167373657225 115 14.921167373657225 116 14.921167373657225
		 117 14.921167373657225 118 14.921167373657225 119 14.921167373657225 120 14.921167373657225
		 121 14.921167373657225 122 14.921167373657225 123 14.921167373657225 127 -3.1805547185895103e-15
		 128 -0.90519360271548222 129 -1.2562547417827916 130 -1.251066597277162 131 -1.0799838279956466
		 132 -0.87920358329940718 133 -1.0440473263578913 134 -2.3705995946969005 135 -4.2166145707845848
		 136 -5.6639236845628744 137 -6.6047015406647445 138 -7.3182445079840219 139 -7.5040358543396009
		 140 -7.5996441764831584 141 -8.7275671825204419 142 -11.880992517730066 143 9.8043422464643175
		 144 9.9588575221558528 145 7.4497569400221737 146 3.8353210613150228 147 2.9576499162068473
		 148 6.788823878505065 149 13.201477107594146 150 18.818678503544874 151 18.147217106424204
		 152 7.9682614805431697 153 -0.98417973518371582 154 3.7155911772496646 155 11.312094317266068
		 156 14.003983581758675 157 14.25562727723236 158 14.46951742081861 159 14.647044379036039
		 160 14.781069232330839 161 14.869803682340649 162 14.914793290324763 163 14.921167373657225
		 164 14.921167373657225 165 14.921167373657225 166 14.921167373657225 167 14.921167373657225
		 168 14.921167373657225 169 14.921167373657225 170 14.921167373657225 171 14.921167373657225
		 172 14.921167373657225 173 14.921167373657225 174 14.921167373657225 175 14.921167373657225;
createNode animCurveTA -n "J_twist_R_rotateZ";
	rename -uid "6D809F47-433A-B19B-45C3-C988F7FD47E8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.3854160918816919e-15 2 0.42023007767703369
		 3 0.83735670072147239 4 1.8229708514299983 5 2.2155039468677105 6 0.56396071498279576
		 7 -1.5330008173819969 8 -2.6361494178771734 9 -3.7002867807195239 10 -5.2259969616597353
		 11 -6.2872370897608603 12 -6.0424841415748078 13 -4.3095317362803076 14 -1.0833249086956767
		 15 1.0856564044952393 16 1.6522171539037804 17 1.5916596989437011 18 1.4498510539531704
		 19 1.4137205787282823 20 1.337213540255618 21 1.242535401629653 22 1.1563080377049584
		 23 1.0977104095374643 24 1.0856564044952393 25 1.0856564044952393 26 1.0856564044952393
		 27 1.0856564044952393 28 1.0856564044952393 29 1.0856564044952393 30 1.0856564044952393
		 31 1.0856564044952393 32 1.0856564044952393 33 1.0856564044952393 34 1.0856564044952393
		 38 -2.3854160918816919e-15 39 -0.12459270072513724 40 -0.95424863843181951 41 -2.4095226287841185
		 42 -4.2730751382510688 43 -6.6517524177680505 44 -10.268136541891973 45 -14.691435156685907
		 46 -18.619124141176425 47 -22.049221954345647 48 -27.453811447936658 49 -25.773664392442281
		 50 -24.319557140078107 51 -20.328352215264225 52 -13.249164764166125 53 -7.1078397846220582
		 54 -5.7609874555622724 55 -10.681133907182014 56 -16.097949981689453 57 -15.024166986724067
		 58 -12.923724715012188 59 -11.145223286151831 60 -9.7087951331373397 61 -8.1681389179473047
		 62 -6.4116238379016366 63 -4.0257944250783222 64 -1.3004122671455554 65 0.66865359424046311
		 66 1.0856564044952393 67 1.0856564044952393 68 1.0856564044952393 69 1.0856564044952393
		 70 1.0856564044952393 71 1.0856564044952393 72 1.0856564044952393 73 1.0856564044952393
		 74 1.0856564044952393 75 1.0856564044952393 76 1.0856564044952393 80 -2.3854160918816919e-15
		 81 0.40039407164087559 82 1.978131080722165 83 3.4521311614008794 84 4.0070114997422612
		 85 4.4848929757329765 86 5.7832925598667888 87 6.960583057817157 88 4.9727609444060805
		 89 -2.749327445079123 90 -11.402790111828926 91 -15.334685707092289 92 -15.649152776648398
		 93 -14.540108739949339 94 -11.594357884473862 95 -9.2995381748103867 96 -9.4427242417724955
		 97 -10.49220596111951 98 -11.568504321232123 99 -11.531597419268405 100 -7.9437791387434498
		 101 -2.268656253360521 102 1.0856564044952393 103 1.1020260508562145 104 -0.76002019385224096
		 105 -3.075321129265479 106 -2.1000469842489049 107 -0.56400598504060029 108 0.37331980426669703
		 109 0.74997207170785218 110 1.0054947175448414 111 1.0856564044952393 112 1.0856564044952393
		 113 1.0856564044952393 114 1.0856564044952393 115 1.0856564044952393 116 1.0856564044952393
		 117 1.0856564044952393 118 1.0856564044952393 119 1.0856564044952393 120 1.0856564044952393
		 121 1.0856564044952393 122 1.0856564044952393 123 1.0856564044952393 127 -1.9878467785277827e-15
		 128 2.0436305696951158 129 4.3112009906445214 130 6.4807061719549459 131 8.2808880706105725
		 132 9.4567836692122267 133 9.7926045517957956 134 9.3605988610715105 135 8.6420790247686234
		 136 8.0812529663018147 137 7.7174142583778975 138 6.8483302248759657 139 4.6339086643287093
		 140 0.98782819271080435 141 -3.5211836255519438 142 -7.7713795490817059 143 -19.267419409138768
		 144 -29.716410609437233 145 -37.497703671299725 146 -40.387810170635881 147 -39.449153241387918
		 148 -35.009124903498581 149 -27.751486405226725 150 -19.750936922159905 151 -11.491756407660896
		 152 -1.1760615846034759 153 10.652536392211914 154 6.6189563114515408 155 2.218902287179243
		 156 1.3821701896428846 157 1.4099247219310636 158 1.3802614130213051 159 1.3145409958931249
		 160 1.2286583632068571 161 1.1475814757792633 162 1.0946649233642081 163 1.0856564044952393
		 164 1.0856564044952393 165 1.0856564044952393 166 1.0856564044952393 167 1.0856564044952393
		 168 1.0856564044952393 169 1.0856564044952393 170 1.0856564044952393 171 1.0856564044952393
		 172 1.0856564044952393 173 1.0856564044952393 174 1.0856564044952393 175 1.0856564044952393;
createNode animCurveTA -n "J_umbrella_rotateX";
	rename -uid "F849BD15-4CA5-6410-B859-B28DF7FFD70D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 32.900001525878906 2 32.900001525878906
		 3 32.900001525878906 4 32.900001525878906 5 32.900001525878906 6 32.900001525878906
		 7 32.900001525878906 8 32.900001525878906 9 32.900001525878906 10 32.900001525878906
		 11 32.900001525878906 12 33.751496631174852 13 46.50976108932452 14 65.932041554120033
		 15 76.160003662109375 16 63.804802298288152 17 42.187935744655199 18 31.10000038146973
		 19 31.10000038146973 20 31.10000038146973 21 31.10000038146973 22 31.10000038146973
		 23 31.10000038146973 24 31.10000038146973 25 31.10000038146973 26 31.10000038146973
		 27 31.10000038146973 28 31.10000038146973 29 31.10000038146973 30 31.10000038146973
		 31 31.10000038146973 32 31.10000038146973 33 31.10000038146973 34 31.10000038146973
		 38 32.900001525878906 39 32.900001525878906 40 32.900001525878906 41 32.900001525878906
		 42 32.900001525878906 43 32.900001525878906 44 32.900001525878906 45 32.900001525878906
		 46 32.900001525878906 47 32.776251525878912 48 32.21418115637254 49 31.477461211822494
		 50 31.10000038146973 51 31.10000038146973 52 31.10000038146973 53 31.10000038146973
		 54 35.477181025075168 55 56.325669898890013 56 76.160003662109375 57 68.990363770426015
		 58 53.766894583733865 59 37.997982330516358 60 31.10000038146973 61 31.10000038146973
		 62 31.10000038146973 63 31.10000038146973 64 31.10000038146973 65 31.10000038146973
		 66 31.10000038146973 67 31.10000038146973 68 31.10000038146973 69 31.10000038146973
		 70 31.10000038146973 71 31.10000038146973 72 31.10000038146973 73 31.10000038146973
		 74 31.10000038146973 75 31.10000038146973 76 31.10000038146973 80 32.900001525878906
		 81 32.900001525878906 82 32.900001525878906 83 32.900001525878906 84 32.900001525878906
		 85 32.900001525878906 86 32.900001525878906 87 32.900001525878906 88 32.900001525878906
		 89 32.900001525878906 90 32.900001525878906 91 32.900001525878906 92 32.900001525878906
		 93 32.900001525878906 94 32.900001525878906 95 32.900001525878906 96 32.602117317128332
		 97 31.922748373519838 98 31.330076035168709 99 33.401835277589868 100 46.47830738293009
		 101 65.688415996460819 102 76.160003662109375 103 63.765347854399884 104 42.188106970750923
		 105 31.10000038146973 106 31.10000038146973 107 31.10000038146973 108 31.10000038146973
		 109 31.10000038146973 110 31.10000038146973 111 31.10000038146973 112 31.10000038146973
		 113 31.10000038146973 114 31.10000038146973 115 31.10000038146973 116 31.10000038146973
		 117 31.10000038146973 118 31.10000038146973 119 31.10000038146973 120 31.10000038146973
		 121 31.10000038146973 122 31.10000038146973 123 31.10000038146973 127 32.900001525878906
		 128 32.900001525878906 129 32.900001525878906 130 32.900001525878906 131 32.900001525878906
		 132 32.900001525878906 133 32.850650243394227 134 32.59470334952217 135 32.139014654568271
		 136 31.628928143160717 137 31.227584443469439 138 31.10000038146973 139 31.10000038146973
		 140 31.10000038146973 141 31.10000038146973 142 31.10000038146973 143 31.10000038146973
		 144 31.10000038146973 145 31.10000038146973 146 31.10000038146973 147 31.10000038146973
		 148 31.10000038146973 149 31.10000038146973 150 31.10000038146973 151 37.342371962025048
		 152 57.079294654025752 153 76.160003662109375 154 62.72259410105351 155 40.102375553007384
		 156 31.10000038146973 157 31.10000038146973 158 31.10000038146973 159 31.10000038146973
		 160 31.10000038146973 161 31.10000038146973 162 31.10000038146973 163 31.10000038146973
		 164 31.10000038146973 165 31.10000038146973 166 31.10000038146973 167 31.10000038146973
		 168 31.10000038146973 169 31.10000038146973 170 31.10000038146973 171 31.10000038146973
		 172 31.10000038146973 173 31.10000038146973 174 31.10000038146973 175 31.10000038146973;
createNode animCurveTA -n "J_umbrella_rotateY";
	rename -uid "78103EA3-4111-BAFF-5F29-989E4CCE06EF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0.50999999046325684 2 0.50999999046325684
		 3 0.50999999046325684 4 0.50999999046325684 5 0.50999999046325684 6 0.50999999046325684
		 7 0.50999999046325684 8 0.50999999046325684 9 0.50999999046325684 10 0.50999999046325684
		 11 0.50999999046325684 12 0.50999999046325684 13 0.50999999046325684 14 0.50999999046325684
		 15 0.50999999046325684 16 0.50999999046325684 17 0.50999999046325684 18 0.50999999046325684
		 19 0.50999999046325684 20 0.50999999046325684 21 0.50999999046325684 22 0.50999999046325684
		 23 0.50999999046325684 24 0.50999999046325684 25 0.50999999046325684 26 0.50999999046325684
		 27 0.50999999046325684 28 0.50999999046325684 29 0.50999999046325684 30 0.50999999046325684
		 31 0.50999999046325684 32 0.50999999046325684 33 0.50999999046325684 34 0.50999999046325684
		 38 0.50999999046325684 39 0.50999999046325684 40 0.50999999046325684 41 0.50999999046325684
		 42 0.50999999046325684 43 0.50999999046325684 44 0.50999999046325684 45 0.50999999046325684
		 46 0.50999999046325684 47 0.50999999046325684 48 0.50999999046325684 49 0.50999999046325684
		 50 0.50999999046325684 51 0.50999999046325684 52 0.50999999046325684 53 0.50999999046325684
		 54 0.50999999046325684 55 0.50999999046325684 56 0.50999999046325684 57 0.50999999046325684
		 58 0.50999999046325684 59 0.50999999046325684 60 0.50999999046325684 61 0.50999999046325684
		 62 0.50999999046325684 63 0.50999999046325684 64 0.50999999046325684 65 0.50999999046325684
		 66 0.50999999046325684 67 0.50999999046325684 68 0.50999999046325684 69 0.50999999046325684
		 70 0.50999999046325684 71 0.50999999046325684 72 0.50999999046325684 73 0.50999999046325684
		 74 0.50999999046325684 75 0.50999999046325684 76 0.50999999046325684 80 0.50999999046325684
		 81 0.50999999046325684 82 0.50999999046325684 83 0.50999999046325684 84 0.50999999046325684
		 85 0.50999999046325684 86 0.50999999046325684 87 0.50999999046325684 88 0.50999999046325684
		 89 0.50999999046325684 90 0.50999999046325684 91 0.50999999046325684 92 0.50999999046325684
		 93 0.50999999046325684 94 0.50999999046325684 95 0.50999999046325684 96 0.50999999046325684
		 97 0.50999999046325684 98 0.50999999046325684 99 0.50999999046325684 100 0.50999999046325684
		 101 0.50999999046325684 102 0.50999999046325684 103 0.50999999046325684 104 0.50999999046325684
		 105 0.50999999046325684 106 0.50999999046325684 107 0.50999999046325684 108 0.50999999046325684
		 109 0.50999999046325684 110 0.50999999046325684 111 0.50999999046325684 112 0.50999999046325684
		 113 0.50999999046325684 114 0.50999999046325684 115 0.50999999046325684 116 0.50999999046325684
		 117 0.50999999046325684 118 0.50999999046325684 119 0.50999999046325684 120 0.50999999046325684
		 121 0.50999999046325684 122 0.50999999046325684 123 0.50999999046325684 127 0.50999999046325684
		 128 0.50999999046325684 129 0.50999999046325684 130 0.50999999046325684 131 0.50999999046325684
		 132 0.50999999046325684 133 0.50999999046325684 134 0.50999999046325684 135 0.50999999046325684
		 136 0.50999999046325684 137 0.50999999046325684 138 0.50999999046325684 139 0.50999999046325684
		 140 0.50999999046325684 141 0.50999999046325684 142 0.50999999046325684 143 0.50999999046325684
		 144 0.50999999046325684 145 0.50999999046325684 146 0.50999999046325684 147 0.50999999046325684
		 148 0.50999999046325684 149 0.50999999046325684 150 0.50999999046325684 151 0.50999999046325684
		 152 0.50999999046325684 153 0.50999999046325684 154 0.50999999046325684 155 0.50999999046325684
		 156 0.50999999046325684 157 0.50999999046325684 158 0.50999999046325684 159 0.50999999046325684
		 160 0.50999999046325684 161 0.50999999046325684 162 0.50999999046325684 163 0.50999999046325684
		 164 0.50999999046325684 165 0.50999999046325684 166 0.50999999046325684 167 0.50999999046325684
		 168 0.50999999046325684 169 0.50999999046325684 170 0.50999999046325684 171 0.50999999046325684
		 172 0.50999999046325684 173 0.50999999046325684 174 0.50999999046325684 175 0.50999999046325684;
createNode animCurveTA -n "J_wrist_L_rotateX";
	rename -uid "57F3DCD7-4BD4-82E0-3102-888BB547B03C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 72.904869079589844 2 79.139489913629049
		 3 86.197080920589343 4 89.149228305060859 5 89.382591247558594 6 89.382591247558594
		 7 89.382591247558594 8 89.382591247558594 9 89.382591247558594 10 89.382591247558594
		 11 89.382591247558594 12 89.503858974223249 13 90.941911921909877 14 90.470447122573859
		 15 88.615493774414062 16 88.817320609734992 17 87.376494215284055 18 84.62993911743159
		 19 83.1309262597415 20 80.691146355502454 21 75.725963809892534 22 68.924979400251942
		 23 63.072511137748236 24 61.751548767089844 25 61.751548767089844 26 61.751548767089844
		 27 61.751548767089844 28 61.751548767089844 29 61.751548767089844 30 61.751548767089844
		 31 61.751548767089844 32 61.751548767089844 33 61.751548767089844 34 61.751548767089844
		 38 96.191940307617188 39 96.763522490488427 40 95.363663960151968 41 92.630884094238382
		 42 90.153530658721863 43 89.382591247558594 44 89.382591247558594 45 89.382591247558594
		 46 89.382591247558594 47 89.046166076660171 48 87.106016514505654 49 83.770574084788066
		 50 81.765922546386719 51 81.765922546386719 52 81.765922546386719 53 81.765922546386719
		 54 81.919668110853905 55 82.829063288630323 56 84.828849792480469 57 94.761400289562019
		 58 109.32970902391091 59 122.07245603541978 60 127.93781547650835 61 127.26842451189002
		 62 121.70273536417442 63 101.31309775640646 64 77.996647201461045 65 64.346704276775654
		 66 61.751548767089844 67 61.751548767089844 68 61.751548767089844 69 61.751548767089844
		 70 61.751548767089844 71 61.751548767089844 72 61.751548767089844 73 61.751548767089844
		 74 61.751548767089844 75 61.751548767089844 76 61.751548767089844 80 101.12874603271484
		 81 102.28585665378432 82 98.789797551768189 83 92.325207365905214 84 89.382591247558594
		 85 89.382591247558594 86 89.382591247558594 87 89.382591247558594 88 89.382591247558594
		 89 89.382591247558594 90 89.382591247558594 91 89.382591247558594 92 89.382591247558594
		 93 89.382591247558594 94 89.382591247558594 95 89.382591247558594 96 88.610170611686428
		 97 86.797207956087107 98 85.159623477403827 99 84.109098446774638 100 79.968513794821561
		 101 67.011029341334307 102 60.905017852783203 103 60.905017852783203 104 60.905017852783203
		 105 61.119479280685916 106 64.999652676548379 107 75.799624540539867 108 86.957108509907101
		 109 88.812503218462737 110 84.675090210778421 111 83.146133422851562 112 83.146133422851562
		 113 83.146133422851562 114 83.146133422851562 115 83.146133422851562 116 83.146133422851562
		 117 83.146133422851562 118 83.146133422851562 119 83.146133422851562 120 83.146133422851562
		 121 83.146133422851562 122 83.146133422851562 123 83.146133422851562 127 47.795967102050781
		 128 56.027020569509013 129 65.636584826310823 130 75.082793909886945 131 82.955225964426447
		 132 87.909250476895508 133 89.255350699538269 134 88.589487836357662 135 87.381537332038548
		 136 85.993049802235277 137 84.870920736984331 138 84.574555297806143 139 84.812880836214347
		 140 84.283546264648422 141 82.805887034273439 142 81.795086558744202 143 81.765922546386719
		 144 81.765922546386719 145 81.765922546386719 146 81.765922546386719 147 81.765922546386719
		 148 81.765922546386719 149 81.765922546386719 150 81.765922546386719 151 81.934672870149441
		 152 82.750659593997398 153 84.828849792480469 154 101.7570570568933 155 121.74982312426961
		 156 127.61234301532697 157 125.13188959664377 158 119.38285862750755 159 110.90109568793744
		 160 100.31509749243862 161 90.449691051561146 162 84.183983798812065 163 83.146133422851562
		 164 83.146133422851562 165 83.146133422851562 166 83.146133422851562 167 83.146133422851562
		 168 83.146133422851562 169 83.146133422851562 170 83.146133422851562 171 83.146133422851562
		 172 83.146133422851562 173 83.146133422851562 174 83.146133422851562 175 83.146133422851562;
createNode animCurveTA -n "J_wrist_L_rotateY";
	rename -uid "2F68C16F-465C-CF3E-2C75-68892D2919D1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 26.395158767700195 2 29.18143338479803
		 3 35.484102267304479 4 41.754016126629523 5 43.680709838867188 6 43.680709838867188
		 7 43.680709838867188 8 43.680709838867188 9 43.680709838867188 10 43.680709838867188
		 11 43.680709838867188 12 43.66909336839403 13 43.566403090613221 14 43.873579955470802
		 15 43.968780517578125 16 41.854388431549104 17 38.375273981444664 18 34.644546318054047
		 19 29.270021519135522 20 21.864261700216598 21 13.833509551110049 22 7.0028740817003747
		 23 2.3505774458654751 24 1.3621362447738647 25 1.3621362447738647 26 1.3621362447738647
		 27 1.3621362447738647 28 1.3621362447738647 29 1.3621362447738647 30 1.3621362447738647
		 31 1.3621362447738647 32 1.3621362447738647 33 1.3621362447738647 34 1.3621362447738647
		 38 37.988174438476562 39 39.388689180666084 40 41.135567836703061 41 42.657317733764614
		 42 43.493026501973482 43 43.680709838867188 44 43.680709838867188 45 43.680709838867188
		 46 43.680709838867188 47 43.233468933105485 48 41.211990723094161 49 38.516591897088745
		 50 37.065494537353516 51 37.065494537353516 52 37.065494537353516 53 37.065494537353516
		 54 36.92636624453025 55 36.214795252332856 56 35.224536895751953 57 33.258284085401719
		 58 27.999546107142677 59 19.391960880756038 60 10.893710283743456 61 0.99813623927323569
		 62 -2.9355548835765708 63 3.4650213937532746 64 3.973718387841926 65 1.8902487608980072
		 66 1.3621362447738647 67 1.3621362447738647 68 1.3621362447738647 69 1.3621362447738647
		 70 1.3621362447738647 71 1.3621362447738647 72 1.3621362447738647 73 1.3621362447738647
		 74 1.3621362447738647 75 1.3621362447738647 76 1.3621362447738647 80 15.931838989257812
		 81 24.900821040235755 82 35.631329084600708 83 42.121010707560103 84 43.680709838867188
		 85 43.680709838867188 86 43.680709838867188 87 43.680709838867188 88 43.680709838867188
		 89 43.680709838867188 90 43.680709838867188 91 43.680709838867188 92 43.680709838867188
		 93 43.680709838867188 94 43.680709838867188 95 43.680709838867188 96 43.563200372708891
		 97 43.272759179841913 98 42.989586870871442 99 43.075791863279285 100 43.222567163389684
		 101 38.650612559545465 102 28.321510314941406 103 28.321510314941406 104 28.321510314941406
		 105 28.830800603482253 106 34.303239697286173 107 37.777179465209528 108 31.209850139212442
		 109 19.181296297556887 110 10.772604577836612 111 9.2024440765380859 112 9.2024440765380859
		 113 9.2024440765380859 114 9.2024440765380859 115 9.2024440765380859 116 9.2024440765380859
		 117 9.2024440765380859 118 9.2024440765380859 119 9.2024440765380859 120 9.2024440765380859
		 121 9.2024440765380859 122 9.2024440765380859 123 9.2024440765380859 127 21.366870880126953
		 128 27.091613703600949 129 32.41198299549405 130 36.932927614117908 131 40.580233421025753
		 132 42.952542874420558 133 43.661520261999698 134 43.559723648071284 135 43.368855790868103
		 136 43.137006140708941 137 42.937250280842491 138 42.740818345648925 139 41.733024733407156
		 140 39.885058441162073 141 38.028992872581973 142 37.091026895555494 143 37.065494537353516
		 144 37.065494537353516 145 37.065494537353516 146 37.065494537353516 147 37.065494537353516
		 148 37.065494537353516 149 37.065494537353516 150 37.065494537353516 151 36.873082598295319
		 152 36.195513201061551 153 35.224536895751953 154 30.671895562628006 155 18.818880121347579
		 156 11.616308055782023 157 9.3567035639228191 158 6.426981910184149 159 5.5065863339775385
		 160 6.6516042714317605 161 8.1281646630411046 162 9.0546616327357086 163 9.2024440765380859
		 164 9.2024440765380859 165 9.2024440765380859 166 9.2024440765380859 167 9.2024440765380859
		 168 9.2024440765380859 169 9.2024440765380859 170 9.2024440765380859 171 9.2024440765380859
		 172 9.2024440765380859 173 9.2024440765380859 174 9.2024440765380859 175 9.2024440765380859;
createNode animCurveTA -n "J_wrist_L_rotateZ";
	rename -uid "A1E37258-4035-CFD8-DD2B-ABAA8AEB913D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 8.4528331756591797 2 9.7375785244792485
		 3 9.0059116589280119 4 6.1843871471187954 5 4.8268961906433114 6 4.8268961906433114
		 7 4.8268961906433114 8 4.8268961906433114 9 4.8268961906433114 10 4.8268961906433114
		 11 4.8268961906433114 12 4.6414350292566695 13 1.3324916338283863 14 -7.4098001715017281
		 15 -14.093852996826172 16 -9.3539820423297222 17 -2.6820294738569563 18 0.37246640786531943
		 19 1.0848368140954723 20 -0.55775675953579051 21 -5.8426236853424092 22 -12.783012143817547
		 23 -18.112257251123197 24 -19.233758926391602 25 -19.233758926391602 26 -19.233758926391602
		 27 -19.233758926391602 28 -19.233758926391602 29 -19.233758926391602 30 -19.233758926391602
		 31 -19.233758926391602 32 -19.233758926391602 33 -19.233758926391602 34 -19.233758926391602
		 38 20.377628326416016 39 19.446260634527725 40 15.621543416597483 41 10.330148391723805
		 42 6.0845785906313878 43 4.8268961906433114 44 4.8268961906433114 45 4.8268961906433114
		 46 4.8268961906433114 47 4.042701396942169 48 -0.14133765721077826 49 -6.864602286167063
		 50 -10.792788505554199 51 -10.792788505554199 52 -10.792788505554199 53 -10.792788505554199
		 54 -9.9441931871787315 55 -5.6276011287417207 56 0.23911555111408236 57 10.623348848979997
		 58 24.042122055057472 59 35.966604021788037 60 41.172539638756021 61 35.74934685173816
		 62 20.169862591552231 63 -0.011990713789516678 64 -13.552352999387557 65 -18.503148329331005
		 66 -19.233758926391602 67 -19.233758926391602 68 -19.233758926391602 69 -19.233758926391602
		 70 -19.233758926391602 71 -19.233758926391602 72 -19.233758926391602 73 -19.233758926391602
		 74 -19.233758926391602 75 -19.233758926391602 76 -19.233758926391602 80 24.021438598632812
		 81 23.691207224381028 82 17.274995568624593 83 8.5074315909482241 84 4.8268961906433114
		 85 4.8268961906433114 86 4.8268961906433114 87 4.8268961906433114 88 4.8268961906433114
		 89 4.8268961906433114 90 4.8268961906433114 91 4.8268961906433114 92 4.8268961906433114
		 93 4.8268961906433114 94 4.8268961906433114 95 4.8268961906433114 96 4.164931067050893
		 97 2.6051044162895689 98 1.1898115073645816 99 -1.4540648104628016 100 -15.440713924002377
		 101 -44.153179767926751 102 -60.199558258056634 103 -60.199558258056634 104 -60.199558258056634
		 105 -59.688140738764524 106 -51.975564769267841 107 -34.194664642895901 108 -13.477686595925263
		 109 1.2051901780397443 110 9.7001637108560352 111 11.583272933959961 112 11.583272933959961
		 113 11.583272933959961 114 11.583272933959961 115 11.583272933959961 116 11.583272933959961
		 117 11.583272933959961 118 11.583272933959961 119 11.583272933959961 120 11.583272933959961
		 121 11.583272933959961 122 11.583272933959961 123 11.583272933959961 127 -17.941680908203125
		 128 -13.930458399208408 129 -8.7928510517128355 130 -3.4857369061509513 131 1.0609026187498676
		 132 3.9600949218647998 133 4.7179366408197261 134 4.1470298850649643 135 3.1086709302131905
		 136 1.9109273035399297 137 0.93971135160791019 138 0.52737262808138918 139 -0.56155872620376246
		 140 -3.7374119071961163 141 -8.1505396428638104 142 -10.720758804794109 143 -10.792788505554199
		 144 -10.792788505554199 145 -10.792788505554199 146 -10.792788505554199 147 -10.792788505554199
		 148 -10.792788505554199 149 -10.792788505554199 150 -10.792788505554199 151 -9.6520240036194984
		 152 -5.6169174592136519 153 0.23911555111408236 154 16.544629346396746 155 34.785792335539796
		 156 41.177488924582825 157 38.833107205334052 158 33.446594675213362 159 26.476424434963445
		 160 19.70503560397902 161 14.73112128587408 162 12.005883519419207 163 11.583272933959961
		 164 11.583272933959961 165 11.583272933959961 166 11.583272933959961 167 11.583272933959961
		 168 11.583272933959961 169 11.583272933959961 170 11.583272933959961 171 11.583272933959961
		 172 11.583272933959961 173 11.583272933959961 174 11.583272933959961 175 11.583272933959961;
createNode animCurveTA -n "J_wrist_R_rotateX";
	rename -uid "ED5171AA-4FDC-EF89-8734-439775497170";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 720 2 719.38288378075845 3 717.33501241613874
		 4 712.2233652130177 5 705.65317976176959 6 701.1473723602295 7 694.77443530932578
		 8 684.17622363281282 9 674.57213516261322 10 669.44095917946947 11 666.10898913169387
		 12 659.89588814420097 13 648.97842575945208 14 637.24925308134129 15 631.35662841796875
		 16 634.23013191153075 17 638.12338725498739 18 639.94701672363283 19 639.16941744076485
		 20 637.47614146156047 21 635.28298202852022 22 633.17426781834706 23 631.67390532720651
		 24 631.35662841796875 25 631.35662841796875 26 631.35662841796875 27 631.35662841796875
		 28 631.35662841796875 29 631.35662841796875 30 631.35662841796875 31 631.35662841796875
		 32 631.35662841796875 33 631.35662841796875 34 631.35662841796875 38 720 39 732.79384088690097
		 40 740.36554554011536 41 746.28952514648415 42 754.76155132039435 43 769.9308340035011
		 44 792.2123675017059 45 817.36753756111784 46 840.41989363918094 47 861.15191894531222
		 48 884.66177981598526 49 909.62359675255516 50 930.63524129304324 51 947.85277142559812
		 52 963.26002065230341 53 973.54278320312517 54 979.52622220305273 55 990.72453639968603
		 56 1002.787841796875 57 1002.9300690222499 58 1003.2549282022075 59 1003.3728608462276
		 60 1002.4540587282246 61 1001.046448658846 62 999.00070219224165 63 996.08424364743939
		 64 993.25005875373381 65 991.64842027430632 66 991.35662841796864 67 991.35662841796864
		 68 991.35662841796864 69 991.35662841796864 70 991.35662841796864 71 991.35662841796864
		 72 991.35662841796864 73 991.35662841796864 74 991.35662841796864 75 991.35662841796864
		 76 991.35662841796864 80 720 81 728.77155900864375 82 730.09632898221696 83 727.90844547245774
		 84 725.89781727319837 85 721.95080771398227 86 714.98897461158094 87 705.94817741861152
		 88 695.09500645353387 89 682.6966291194841 90 672.82850473367591 91 665.98405761718743
		 92 663.59471299305085 93 660.89663195310311 94 656.07909248141846 95 651.60011646091675
		 96 647.72754417315628 97 643.29050994146451 98 640.11129020576743 99 638.87616995654457
		 100 637.41327088647972 101 633.93587783086866 102 631.35662841796875 103 637.664061118924
		 104 643.49642853208798 105 641.99799452645436 106 642.99191673496784 107 643.31925887225918
		 108 640.3952107023382 109 635.79205723166967 110 632.1950269203445 111 631.35662841796875
		 112 631.35662841796875 113 631.35662841796875 114 631.35662841796875 115 631.35662841796875
		 116 631.35662841796875 117 631.35662841796875 118 631.35662841796875 119 631.35662841796875
		 120 631.35662841796875 121 631.35662841796875 122 631.35662841796875 123 631.35662841796875
		 127 1080 128 1089.2740653375115 129 1094.0060075197805 130 1096.1112494589358 131 1097.9099850174782
		 132 1101.9675061306077 133 1110.6120204811355 134 1123.7105409824089 135 1138.8691915171094
		 136 1154.4981536778034 137 1170.1838546137906 138 1186.773302416846 139 1206.1220461164205
		 140 1226.6175654296878 141 1245.0899168639414 142 1259.4381542957335 143 1277.1148726109093
		 144 1302.1677673974089 145 1266.8921703298124 146 1164.832272161211 147 1171.1167490617404
		 148 1249.2115371769573 149 1341.1904465993764 150 1339.6420365739161 151 1345.7674631673078
		 152 1355.8075616549538 153 1352.7037353515625 154 1355.2231669695586 155 1358.2381713275522
		 156 1357.2853809479175 157 1355.1884765526906 158 1353.6471862920644 159 1352.5448662050728
		 160 1351.8619439318393 161 1351.5053951349064 162 1351.3700382530576 163 1351.356689453125
		 164 1351.356689453125 165 1351.356689453125 166 1351.356689453125 167 1351.356689453125
		 168 1351.356689453125 169 1351.356689453125 170 1351.356689453125 171 1351.356689453125
		 172 1351.356689453125 173 1351.356689453125 174 1351.356689453125 175 1351.356689453125;
createNode animCurveTA -n "J_wrist_R_rotateY";
	rename -uid "57C7664A-486C-27B2-FBB8-489A655CB6D5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 5.1684012430074095e-14 2 -0.68646359170618032
		 3 0.86680068616477413 4 2.6743302552527868 5 2.3756591669076785 6 0.41181654879820656
		 7 -1.8727880940527359 8 -2.9806648025512636 9 -4.4388559721601313 10 -9.3448997853147464
		 11 -14.325011884476892 12 -13.535311630181326 13 -0.45656901050931487 14 17.62319906328155
		 15 26.382972717285156 16 25.831943074421019 17 25.241611611054864 18 24.990028869628908
		 19 25.11827375807081 20 25.39607899450445 21 25.752908281298716 22 26.092680270443971
		 23 26.332500349096698 24 26.382972717285156 25 26.382972717285156 26 26.382972717285156
		 27 26.382972717285156 28 26.382972717285156 29 26.382972717285156 30 26.382972717285156
		 31 26.382972717285156 32 26.382972717285156 33 26.382972717285156 34 26.382972717285156
		 38 5.1684012430074095e-14 39 -2.8131648905988893 40 -5.59249435005054 41 -8.5432684707640547
		 42 -11.732598384062587 43 -14.876643203698974 44 -16.645092150741672 45 -15.692539208756033
		 46 -12.475692745499602 47 -7.8925058937073658 48 -0.084646257058089161 49 6.6128246006349478
		 50 9.795543595790841 51 10.008639716608153 52 9.7638121572480934 53 11.443206329345777
		 54 8.5816971765229635 55 -11.403587813703897 56 -31.619939804077148 57 -24.438734896562014
		 58 -10.310478386022853 59 1.8560121194565888 60 6.65766092544676 61 8.655599932874944
		 62 12.454287049228608 63 17.554660493933167 64 22.600642879276688 65 25.757494676599745
		 66 26.382972717285156 67 26.382972717285156 68 26.382972717285156 69 26.382972717285156
		 70 26.382972717285156 71 26.382972717285156 72 26.382972717285156 73 26.382972717285156
		 74 26.382972717285156 75 26.382972717285156 76 26.382972717285156 80 -5.2479152750847802e-14
		 81 -1.8008570721843491 82 -2.2969988158707104 83 -2.2562072219897247 84 -1.4295921242626284
		 85 1.6700719796669909 86 4.7960323363810993 87 3.7441430395690305 88 -2.4732589997544032
		 89 -8.1803872454414837 90 -11.250613934775631 91 -11.968340253829927 92 -5.7729842978940811
		 93 7.1203103923787943 94 20.621560562578516 95 27.622186323102831 96 27.906345565083878
		 97 27.271665704250374 98 26.436058113665826 99 25.831282086930308 100 25.944699472472784
		 101 25.872360635712045 102 26.382972717285156 103 32.956476189136637 104 39.329877304751918
		 105 37.769444531542923 106 38.963086551121336 107 39.200618080667894 108 35.831021138526957
		 109 30.88608286233508 110 27.202237301586475 111 26.382972717285156 112 26.382972717285156
		 113 26.382972717285156 114 26.382972717285156 115 26.382972717285156 116 26.382972717285156
		 117 26.382972717285156 118 26.382972717285156 119 26.382972717285156 120 26.382972717285156
		 121 26.382972717285156 122 26.382972717285156 123 26.382972717285156 127 7.076733947106173e-14
		 128 -1.9733772705786385 129 -3.0295645226094332 130 -3.4001503934908879 131 -3.4415588517438414
		 132 -3.5527337458751989 133 -4.6291550139905304 134 -8.0177577769222275 135 -12.088994120428662
		 136 -15.033102323872543 137 -16.713148757754535 138 -17.125990632846293 139 -14.969890122754231
		 140 -10.676124366760172 141 -6.3310988908729708 142 -4.1565751484749773 143 -7.7542463066066718
		 144 -14.290118219584402 145 -64.923156005101788 146 -155.83683077016173 147 -156.73902481836836
		 148 -90.252352937256092 149 0.39785189836350682 150 15.634061118676653 151 21.738663787333383
		 152 13.17811512251118 153 5.6701269149780273 154 10.959632749341431 155 21.329875139321004
		 156 25.446524012122826 157 25.752788918580336 158 25.987905013918876 159 26.164388507097758
		 160 26.281875800113291 161 26.349660394082264 162 26.37934696241625 163 26.382972717285156
		 164 26.382972717285156 165 26.382972717285156 166 26.382972717285156 167 26.382972717285156
		 168 26.382972717285156 169 26.382972717285156 170 26.382972717285156 171 26.382972717285156
		 172 26.382972717285156 173 26.382972717285156 174 26.382972717285156 175 26.382972717285156;
createNode animCurveTA -n "J_wrist_R_rotateZ";
	rename -uid "FB6C21D8-48E8-62DB-942A-1FB7A9280A5D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -360 2 -359.15818427302565 3 -358.3400449728673
		 4 -356.44742299640416 5 -355.71106365342695 6 -358.90252438681472 7 -362.8559730325037
		 8 -364.80225488281246 9 -366.49719773496247 10 -368.36418267452473 11 -369.18034465621122
		 12 -368.52037140126134 13 -368.61872380447386 14 -369.08653350300693 15 -369.21438598632812
		 16 -367.37486371402349 17 -366.70348563992246 18 -366.64498706054684 19 -366.87686005642951
		 20 -367.38219694517744 21 -368.03776111522336 22 -368.66920880622604 23 -369.11917792858719
		 24 -369.21438598632812 25 -369.21438598632812 26 -369.21438598632812 27 -369.21438598632812
		 28 -369.21438598632812 29 -369.21438598632812 30 -369.21438598632812 31 -369.21438598632812
		 32 -369.21438598632812 33 -369.21438598632812 34 -369.21438598632812 38 -360 39 -360.40926297357782
		 40 -362.41665644177277 41 -365.83860473632797 42 -370.44675414021833 43 -376.85881795697662
		 44 -386.45562834058467 45 -397.21758456898374 46 -405.24038964851525 47 -410.16424682617179
		 48 -414.69594498941848 49 -417.62022552700427 50 -417.29411147308406 51 -407.91436232115228
		 52 -392.26248518672656 53 -380.15690612792946 54 -375.92132449579555 55 -376.90394881532643
		 56 -381.455810546875 57 -381.75212229527585 58 -382.31729278720161 59 -382.9563704171473
		 60 -381.83119112450726 61 -379.54473364070969 62 -377.59978879708012 63 -375.12532090623051
		 64 -372.10078867600902 65 -369.73494529607348 66 -369.21438598632812 67 -369.21438598632812
		 68 -369.21438598632812 69 -369.21438598632812 70 -369.21438598632812 71 -369.21438598632812
		 72 -369.21438598632812 73 -369.21438598632812 74 -369.21438598632812 75 -369.21438598632812
		 76 -369.21438598632812 80 -360 81 -359.26827239956486 82 -356.14426739474709 83 -353.17257019445196
		 84 -352.02560936129822 85 -351.03114342171813 86 -348.53735624190091 87 -346.29587689458106
		 88 -349.73403305891878 89 -364.12936195455239 90 -380.51936020443731 91 -387.89579925537112
		 92 -389.89238986954723 93 -391.16933668445404 94 -389.94218947286015 95 -388.47639123928298
		 96 -389.4701328694091 97 -392.04033289409807 98 -394.35608054242812 99 -394.15157829969752
		 100 -386.92271630150969 101 -375.56102242242713 102 -369.21438598632812 103 -371.34184299033035
		 104 -377.41558753780458 105 -381.92421930663443 106 -380.23420388684951 107 -376.95390286587048
		 108 -373.81972396916757 109 -371.41232442375758 110 -369.65545200794247 111 -369.21438598632812
		 112 -369.21438598632812 113 -369.21438598632812 114 -369.21438598632812 115 -369.21438598632812
		 116 -369.21438598632812 117 -369.21438598632812 118 -369.21438598632812 119 -369.21438598632812
		 120 -369.21438598632812 121 -369.21438598632812 122 -369.21438598632812 123 -369.21438598632812
		 127 -360 128 -355.9924455488557 129 -351.56039399293638 130 -347.2732572977884 131 -343.70189485204776
		 132 -341.42312020863648 133 -341.05033678353243 134 -342.85194743170717 135 -345.88861255404402
		 136 -348.88095132446267 137 -351.49627332200805 138 -354.94976531428364 139 -359.93711951119559
		 140 -365.95984545898449 141 -372.6132611444695 142 -379.76493815226155 143 -391.82413637760703
		 144 -409.56973258762076 145 -363.99397492696619 146 -250.55335212106118 147 -249.84737054316216
		 148 -325.90700642823964 149 -415.97638802921534 150 -407.88073156022068 151 -394.1060439631263
		 152 -367.557974153739 153 -340.95989990234375 154 -350.99079456920958 155 -363.76001312006764
		 156 -367.33758260314318 157 -367.70419538561504 158 -368.08922532634347 159 -368.4643542328659
		 160 -368.79617349248355 161 -369.04829754323373 162 -369.1920041638848 163 -369.21438598632812
		 164 -369.21438598632812 165 -369.21438598632812 166 -369.21438598632812 167 -369.21438598632812
		 168 -369.21438598632812 169 -369.21438598632812 170 -369.21438598632812 171 -369.21438598632812
		 172 -369.21438598632812 173 -369.21438598632812 174 -369.21438598632812 175 -369.21438598632812;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "B13001E4-4804-7B5C-6938-F6AEAAF47087";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "DF3D58D6-4724-339B-C2A3-5C9E73EDD193";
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
connectAttr "J_head.s" "J_pin.is";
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
connectAttr "J_grip_L.s" "J_umbrella.is";
connectAttr "J_umbrella_rotateX.o" "J_umbrella.rx";
connectAttr "J_umbrella_rotateY.o" "J_umbrella.ry";
connectAttr "J_umbrella.s" "J_rib0.is";
connectAttr "J_umbrella.s" "J_rib1.is";
connectAttr "J_umbrella.s" "J_rib2.is";
connectAttr "J_umbrella.s" "J_rib3.is";
connectAttr "J_umbrella.s" "J_rib4.is";
connectAttr "J_umbrella.s" "J_rib5.is";
connectAttr "J_umbrella.s" "J_rib6.is";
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
connectAttr "J_shoulder_L.s" "J_mantle_L.is";
connectAttr "J_mantle_L_rotateZ.o" "J_mantle_L.rz";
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
connectAttr "J_shoulder_R.s" "J_mantle_R.is";
connectAttr "J_mantle_R_rotateZ.o" "J_mantle_R.rz";
connectAttr "J_chest.s" "J_cape.is";
connectAttr "J_cape_rotateX.o" "J_cape.rx";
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
connectAttr "J_pelvis.s" "J_lamp.is";
connectAttr "J_lamp_rotateX.o" "J_lamp.rx";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of 07_TingYu.ma

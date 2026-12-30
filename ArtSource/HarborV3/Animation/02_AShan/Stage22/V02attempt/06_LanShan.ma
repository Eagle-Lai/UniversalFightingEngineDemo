//Maya ASCII 2025 scene
//Name: 06_LanShan.ma
//Last modified: Tue, Dec 29, 2026 05:48:22 PM
//Codeset: 936
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "B051B83F-483E-6315-8152-B29765EEB071";
createNode transform -s -n "persp";
	rename -uid "F3EBB9FF-43F0-D284-DCE3-B9873AB77B30";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "31F544E1-4FA9-1660-F6F4-A18DD736E836";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "80510FDF-4D9A-F24D-BB89-9DB4BF71E5C0";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "42E98C21-4A86-6415-723B-429606363A34";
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
	rename -uid "245DAA3D-4A40-2B1F-FB80-46B0BF1C83DE";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "F03815A0-4FCD-3968-0768-1E9024D57224";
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
	rename -uid "0ACEBCBC-4D55-FF75-2390-419229664EAD";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "4DF4512D-4D3B-C79B-0623-23B1A1627D52";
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
	rename -uid "44A7BE76-42B8-F44A-9746-72944593238F";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_pelvis" -p "J_root";
	rename -uid "CC89CD02-42B2-7658-ED6D-F1B5FFC60F38";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_spine" -p "J_pelvis";
	rename -uid "AF02337A-44B7-225D-6D52-FEA53FCC2785";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 16.216323852539062 4.4408920985006262e-16 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_chest" -p "J_spine";
	rename -uid "7D2A3156-4658-351E-9EE7-1B97C40975F9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 18.191967010498047 0.63180482387542725 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_neck" -p "J_chest";
	rename -uid "73556E12-4F42-1B9B-ADEC-AC8FA61C2787";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 24.077781677246094 0.22063025832176208 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_head" -p "J_neck";
	rename -uid "728AC996-438C-A740-460B-2198BA2339A2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 7.7230615615844727 2.7979927062988281 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_L" -p "J_head";
	rename -uid "70ABFEE2-49C0-E41E-067A-73AE2CF45666";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 7.3860993385314941 14.823344230651855 14.381081581115723 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_R" -p "J_head";
	rename -uid "35A11D15-4C4A-FB7A-43A2-93BF5161829C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -7.3860993385314941 14.823344230651855 14.381081581115723 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_jaw" -p "J_head";
	rename -uid "AE8956C4-4AA5-191C-B32B-E08DCBE40E1C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 4 7 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_snout" -p "J_head";
	rename -uid "FE3F38BD-4A95-6A7F-ED2E-A49684E51AB4";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 9.4957923889160156 16.349571228027344 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.7;
	setAttr ".fbxID" 5;
createNode joint -n "J_whisker_L" -p "J_head";
	rename -uid "6994CC50-4209-3BE4-22A7-60A2496780DB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 5.0143241882324219 7.9025745391845703 23.928354263305664 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.7;
	setAttr ".fbxID" 5;
createNode joint -n "J_whisker_R" -p "J_head";
	rename -uid "5F4607AE-4B7B-0BBD-12DC-05A565280347";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -5.0143241882324219 7.9025745391845703 23.928354263305664 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.7;
	setAttr ".fbxID" 5;
createNode joint -n "J_tusk_L" -p "J_head";
	rename -uid "A6FC348F-4F40-8649-74F3-5CB84B874047";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.206298828125 5.6361002922058105 20.949846267700195 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.7;
	setAttr ".fbxID" 5;
createNode joint -n "J_tusk_R" -p "J_head";
	rename -uid "10CC38AC-4ECB-5084-DFD1-3095FD33CE10";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.206298828125 5.6361002922058105 20.949846267700195 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.7;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_L" -p "J_chest";
	rename -uid "C49E9890-4D91-AB8C-13E8-11BB6DD5E233";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.6595935821533203 21.985725402832031 -0.052148967981338501 ;
	setAttr ".r" -type "double3" -7.7651483189823946e-19 -2.0653247833251953 1.8600000143051147 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_L" -p "J_clavicle_L";
	rename -uid "DD489620-4E7E-3218-95EB-51AD87196EEE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 20.526636123657227 -4.4456195831298828 -0.57965582609176636 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_L" -p "J_shoulder_L";
	rename -uid "51EB0273-4C3E-906C-F09A-D390B03A3DFB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 17.148988723754883 -33.094539642333984 -0.80229181051254272 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_L" -p "J_elbow_L";
	rename -uid "EE58BA57-4870-76EB-2462-1E97F3B3498A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 15.544404029846191 -28.581645965576172 7.4211993217468262 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_L" -p "J_wrist_L";
	rename -uid "69BCD68B-4ABE-3A21-AB42-C18341A375EF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 4.6751608848571777 -8.5962638854980469 2.2320122718811035 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_L" -p "J_palm_L";
	rename -uid "017D7C05-46CF-12B4-E196-52B8164A9F2B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_L" -p "J_palm_L";
	rename -uid "9C8F88F2-400A-5ED2-1E10-E98AE1C19C1B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.7781097888946533 1.5375072956085205 3.5699167251586914 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_L" -p "J_index1_L";
	rename -uid "A0B5071A-4524-AC43-D61A-AEABD605FEB5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.40928077697753906 -3.2623472213745117 1.4965428113937378 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_L" -p "J_index2_L";
	rename -uid "0F1B1FA9-45DC-00B6-FF15-9A82E0A110CE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.4482307434082031 -1.1888504028320312 1.8486342430114746 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_L" -p "J_palm_L";
	rename -uid "3904A90A-4EB0-1968-133D-5DA4D0C2C408";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.91636872291564941 -0.090765692293643951 1.3491369485855103 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_L" -p "J_middle1_L";
	rename -uid "E129584A-423C-7AFE-CF56-009740252E9A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.41396045684814453 -3.256134033203125 1.4841980934143066 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_L" -p "J_middle2_L";
	rename -uid "8CB50717-454E-7024-A832-A5BD0B9A3BCC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.3568000793457031 -1.1181173324584961 2.0252788066864014 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_L" -p "J_palm_L";
	rename -uid "6BFA737E-4B2F-463E-D0FD-50BE2ED2D5B9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.32671809196472168 -1.0171830654144287 -1.0537538528442383 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_L" -p "J_ringFinger1_L";
	rename -uid "D369E6DC-44DC-002D-CFE0-4FBA67AF678F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.41160297393798828 -3.2587337493896484 1.4793956279754639 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_L" -p "J_ringFinger2_L";
	rename -uid "4D2FEE7C-4D5C-93ED-8F6E-32B5BE0F8801";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.2766604423522949 -1.0298070907592773 2.1963016986846924 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_L" -p "J_palm_L";
	rename -uid "04767A2E-41CA-D28D-2DBD-0ABE25F2A09C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.8323314189910889 -1.4604136943817139 -3.582036018371582 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_L" -p "J_little1_L";
	rename -uid "CFC05994-40A3-6606-367D-AC854C03AF5F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.40240001678466797 -3.2699346542358398 1.4825360774993896 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_L" -p "J_little2_L";
	rename -uid "B1A75372-455B-D8A6-BA1B-FAA6A9B50F5C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.2065920829772949 -0.92259883880615234 2.3642771244049072 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_L" -p "J_palm_L";
	rename -uid "94E1679E-41A1-EC2A-D20C-73ACE8702307";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.1256372928619385 6.6429886817932129 3.2172985076904297 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_L" -p "J_thumb1_L";
	rename -uid "4E787F24-476C-B58B-2769-EA8C17F56627";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.3613429069519043 -1.0001354217529297 2.7483911514282227 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_L" -p "J_thumb2_L";
	rename -uid "92662E5E-4FB0-ECBA-D8F1-2BB945BF97C1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.98053073883056641 -3.0676679611206055 1.8494467735290527 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_L" -p "J_elbow_L";
	rename -uid "6630F795-4378-4770-29B4-80938CA92F24";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.6375303268432617 -17.720621109008789 4.6011438369750977 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_L" -p "J_shoulder_L";
	rename -uid "E2884834-4650-C11D-9738-F8A2164F91D5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 17.148988723754883 -33.094539642333984 -0.80229181051254272 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_R" -p "J_chest";
	rename -uid "C70B3B52-4722-714D-19C1-E7BA834F537B";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.6595935821533203 21.985725402832031 -0.052148967981338501 ;
	setAttr ".r" -type "double3" 6.2160588922501002e-18 2.0653247833251953 -1.8600000143051147 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_R" -p "J_clavicle_R";
	rename -uid "DA87AEC5-45BD-E6D2-7FC0-B9B71607AF48";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -20.526636123657227 -4.4456195831298828 -0.57965582609176636 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_R" -p "J_shoulder_R";
	rename -uid "5E0AC046-407F-5D1E-24BA-57B16A3D4125";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -17.148988723754883 -33.094539642333984 -0.80229181051254272 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_R" -p "J_elbow_R";
	rename -uid "AEDDA088-4CB8-95C7-A57D-DDB10CC8323A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -15.544404029846191 -28.581645965576172 7.4211993217468262 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_R" -p "J_wrist_R";
	rename -uid "FF5D39B2-4780-280D-6A5A-2891E8EBB15C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -4.6751608848571777 -8.5962638854980469 2.2320122718811035 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_R" -p "J_palm_R";
	rename -uid "E90DC598-4717-F16D-6B7A-5EA04D0802AD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 8.8817841970012523e-15 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_R" -p "J_palm_R";
	rename -uid "B247385C-4099-A3A9-B8BB-3AB9CC46DEEE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.7781097888946533 1.5375072956085205 3.5699167251586914 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_R" -p "J_index1_R";
	rename -uid "ED814184-4C9E-834D-CB85-F2A752A626DE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.40928077697753906 -3.2623472213745117 1.4965428113937378 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_R" -p "J_index2_R";
	rename -uid "24B8ACEB-4D0D-9C73-EC26-EDB45BF978E6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.4482307434082031 -1.1888504028320312 1.8486342430114746 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_R" -p "J_palm_R";
	rename -uid "ECB6340A-467F-CECF-FE68-F4A31F9A481C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.91636872291564941 -0.090765692293643951 1.3491369485855103 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_R" -p "J_middle1_R";
	rename -uid "B9C465D8-4010-94F1-9A77-C695E6C1F310";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.41396045684814453 -3.256134033203125 1.4841980934143066 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_R" -p "J_middle2_R";
	rename -uid "BD188BAE-41E6-9058-3F79-568860CB42C5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.3568000793457031 -1.1181173324584961 2.0252785682678223 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_R" -p "J_palm_R";
	rename -uid "786FE65C-409A-4520-2ADE-138D2D2E3592";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.32671809196472168 -1.0171830654144287 -1.0537538528442383 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_R" -p "J_ringFinger1_R";
	rename -uid "D0E396A4-4970-9833-DA86-A8A33915AECD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.41160297393798828 -3.2587337493896484 1.4793956279754639 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_R" -p "J_ringFinger2_R";
	rename -uid "8A92E71E-4E1F-D6B9-CA84-2FB52C475142";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.2766604423522949 -1.0298070907592773 2.1963016986846924 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_R" -p "J_palm_R";
	rename -uid "6D09E946-4C93-B41B-D7BA-CFAD3FC03A4C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.8323314189910889 -1.4604136943817139 -3.582036018371582 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_R" -p "J_little1_R";
	rename -uid "C697267F-4CB1-D575-824B-82B30C6D8061";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.40240001678466797 -3.2699346542358398 1.4825360774993896 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_R" -p "J_little2_R";
	rename -uid "4FE11BC9-4E60-FA24-5058-B69B2EBC0638";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.2065920829772949 -0.92259883880615234 2.3642771244049072 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_R" -p "J_palm_R";
	rename -uid "E66E147A-46F1-278A-28D3-7EA93214C026";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.1256372928619385 6.6429886817932129 3.2172985076904297 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_R" -p "J_thumb1_R";
	rename -uid "8DF0640A-47E6-30F3-390A-FBA5D014C200";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.3613429069519043 -1.0001354217529297 2.7483911514282227 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_R" -p "J_thumb2_R";
	rename -uid "5AA38D48-4AE5-B62F-1A41-E7B75CEB90D0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.98053073883056641 -3.0676679611206055 1.8494467735290527 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_R" -p "J_elbow_R";
	rename -uid "69C74EF4-43ED-6D55-76C7-4AA8DBF2B376";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.6375303268432617 -17.720621109008789 4.6011438369750977 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_R" -p "J_shoulder_R";
	rename -uid "DC046C6D-4999-05AB-C6D5-6D92348E5ABC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -17.148988723754883 -33.094539642333984 -0.80229181051254272 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_winch" -p "J_chest";
	rename -uid "05F7915C-4399-ABCA-4953-43BD6A7E7DA5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 -0.93266427516937256 -42.531494140625 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_anchor" -p "J_chest";
	rename -uid "7F858CD1-4BE9-C204-EF49-7F86D9806213";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -26.703281402587891 -37.291526794433594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope00" -p "J_chest";
	rename -uid "5ADD8F4B-4C19-0BFD-F753-EF92C4F7D06D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -26.703281402587891 -37.291526794433594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope01" -p "J_chest";
	rename -uid "0B023714-466D-A7B7-AA80-2B941914EEAF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -26.86994743347168 -37.451248168945312 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope02" -p "J_chest";
	rename -uid "3A861F34-4441-B1C9-F4DF-AD859FAD282B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -27.036615371704102 -37.597084045410156 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope03" -p "J_chest";
	rename -uid "33B84F32-4CE6-BC1E-783C-4092D2139CA6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -27.203281402587891 -37.729026794433594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope04" -p "J_chest";
	rename -uid "81208AA3-414A-4CAA-715D-B8AF2D768748";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -27.36994743347168 -37.847084045410156 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope05" -p "J_chest";
	rename -uid "783D3964-47B4-9F17-50F0-89B18C2F48DE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -27.536615371704102 -37.951248168945312 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope06" -p "J_chest";
	rename -uid "E2AEA0AE-4F49-9A5F-67F2-ABA82795CEB9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -27.703281402587891 -38.041526794433594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope07" -p "J_chest";
	rename -uid "227C5953-4824-38E3-87AD-25B5D4D294B9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -27.86994743347168 -38.117916107177734 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope08" -p "J_chest";
	rename -uid "8B57FED7-4EDD-21CC-AE57-4387893402A8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -28.036615371704102 -38.180416107177734 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope09" -p "J_chest";
	rename -uid "C5323E3E-4C36-2EA0-D285-088DEEE091D2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -28.203281402587891 -38.229026794433594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope10" -p "J_chest";
	rename -uid "FA55C42F-47B8-1332-DFD8-27AEE7DFD4C5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -28.36994743347168 -38.263748168945312 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope11" -p "J_chest";
	rename -uid "A23DD6B1-4557-E90C-AF52-7CA486E27174";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -28.536615371704102 -38.284584045410156 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_rope12" -p "J_chest";
	rename -uid "6BBA9BCB-4310-070D-301C-7295853FD3F1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 18.974201202392578 -28.703281402587891 -38.291526794433594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.28000000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_L" -p "J_pelvis";
	rename -uid "038BCDBA-4D91-CB50-508D-A19B0F2A43BB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 13.137528419494629 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_L" -p "J_hip_L";
	rename -uid "F183AB00-4383-1014-703D-DAA70F7CE761";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 5.8166155815124512 -48.037223815917969 2.6074485778808594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_L" -p "J_knee_L";
	rename -uid "0726D163-4E08-B39C-E195-13A318E0B5CD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.7105996608734131 -44.226337432861328 -2.6074485778808594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_L" -p "J_ankle_L";
	rename -uid "20854793-425D-C296-5599-12949D95750F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 -7.1704831123352051 14.928284645080566 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_L" -p "J_pelvis";
	rename -uid "0331A70F-48A8-1C2E-5635-BD9E526F23E6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 13.137528419494629 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_R" -p "J_pelvis";
	rename -uid "B7889EE4-44D3-6027-1857-38AD1151C1C5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -13.137528419494629 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_R" -p "J_hip_R";
	rename -uid "DC5A9DE9-4FA4-237F-7554-DFA4520EC7AE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -5.8166155815124512 -48.037223815917969 2.6074485778808594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_R" -p "J_knee_R";
	rename -uid "D7D58233-4DD2-F58E-CE3F-6D9C09F34CD5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.7105996608734131 -44.226337432861328 -2.6074485778808594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_R" -p "J_ankle_R";
	rename -uid "B8031F1B-4C3C-1B59-9C9E-1C994A4FD694";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.5527136788005009e-15 -7.1704831123352051 14.928284645080566 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_R" -p "J_pelvis";
	rename -uid "2D0A2B51-489B-BA40-2A93-909E053C9DB0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -13.137528419494629 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "DC731510-4D4F-7C13-B7C6-118A6D7DFA49";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "A75B67F7-4784-E19C-BC44-A6A19DBE917C";
createNode displayLayer -n "defaultLayer";
	rename -uid "349209F3-40AC-DB76-358C-FAA2A5342852";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "B00B76BC-4B49-A0F8-956C-A580E6D0B8DC";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "E61DC919-4985-D254-BA7C-A2BA64BE9EE9";
	setAttr ".g" yes;
createNode animCurveTA -n "J_ankle_L_rotateX";
	rename -uid "A781A67D-4210-571C-FA01-ACBC3C01FC47";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -14.747466087341309 2 -14.747466087341309
		 3 -14.747466087341309 4 -14.747466087341309 5 -16.229251255717031 6 -20.644092270902071
		 7 -25.148652740212455 8 -30.466129562377809 9 -32.5478515625 10 -32.5478515625 11 -32.5478515625
		 12 -31.753838871435075 13 -21.889502330200955 14 -20.390289750877688 15 -20.806613922119141
		 16 -20.806613922119141 17 -20.806613922119141 18 -20.838642627716062 19 -21.213288789350148
		 20 -21.439286895407303 21 -20.454881947390913 22 -18.029078043760872 23 -15.414116400034242
		 24 -14.747466087341309 25 -14.747466087341309 26 -14.747466087341309 27 -14.747466087341309
		 28 -14.747466087341309 29 -14.747466087341309 30 -14.747466087341309 31 -14.747466087341309
		 32 -14.747466087341309 33 -14.747466087341309 34 -14.747466087341309 38 -40.913600921630859
		 39 -44.237205762480386 40 -47.761212262387176 41 -46.169212036132876 42 -37.796457067489946
		 43 -61.357684750574521 44 -102.08770234957871 45 -113.88324609956277 46 -110.2793636802103
		 47 -109.11622741699229 48 -114.88250093018277 49 -112.61112218325478 50 -32.5478515625
		 51 -32.5478515625 52 -32.5478515625 53 -32.5478515625 54 -30.321224502965599 55 -21.053514412081977
		 56 -20.806613922119141 57 -18.314250257605593 58 -17.152758216257837 59 -15.670304350621866
		 60 -14.747466087341309 61 -14.747466087341309 62 -14.747466087341309 63 -14.747466087341309
		 64 -14.747466087341309 65 -14.747466087341309 66 -14.747466087341309 67 -14.747466087341309
		 68 -14.747466087341309 69 -14.747466087341309 70 -14.747466087341309 71 -14.747466087341309
		 72 -14.747466087341309 73 -14.747466087341309 74 -14.747466087341309 75 -14.747466087341309
		 76 -14.747466087341309 80 -14.747466087341309 81 -19.328259507972412 82 -26.332391088230242
		 83 -32.756456638355644 84 -27.607754050086164 85 -18.192199406810325 86 -17.556833451098324
		 87 -19.949634849587252 88 -20.738173497751454 89 -20.385391361569873 90 -23.574489454037543
		 91 -32.056695842742855 92 -18.393590025606994 93 -2.1958880373532206 94 7.8618749283212859
		 95 10.383515594678258 96 4.8448520118738507 97 -4.8441107405438899 98 -14.594296659378816
		 99 -21.315892321813617 100 -22.668831947352619 101 -18.69424471758667 102 -14.747466087341309
		 103 -18.549491914661534 104 -21.244495785992164 105 -20.837410669947154 106 -21.207236682925906
		 107 -21.448070693200133 108 -20.492854880186979 109 -18.112556979211824 110 -15.483822812208539
		 111 -14.747466087341309 112 -14.747466087341309 113 -14.747466087341309 114 -14.747466087341309
		 115 -14.747466087341309 116 -14.747466087341309 117 -14.747466087341309 118 -14.747466087341309
		 119 -14.747466087341309 120 -14.747466087341309 121 -14.747466087341309 122 -14.747466087341309
		 123 -14.747466087341309 127 -14.747466087341309 128 -15.483168944032791 129 -17.044371901031234
		 130 -18.378811221090292 131 -19.090764486711041 132 -19.830760707856804 133 -21.248283403325257
		 134 -21.93504259849081 135 -21.782875267454553 136 -23.295760318619912 137 -28.765928160487359
		 138 -32.5478515625 139 -32.5478515625 140 -32.5478515625 141 -32.5478515625 142 -32.5478515625
		 143 -37.596386056763656 144 -50.970418107905019 145 -56.963556896193573 146 -46.81986662463261
		 147 -43.163658719004424 148 -49.076785983221981 149 -50.496387881721681 150 -41.656297399734783
		 151 -29.271733559103271 152 -19.808725590909408 153 -14.747466087341309 154 -21.823515612164361
		 155 -22.610089848333512 156 -20.852142092769647 157 -21.179999075373015 158 -21.465071967227928
		 159 -21.023478411492835 160 -19.395307041074158 161 -17.019054826181762 162 -15.102821429155298
		 163 -14.747466087341309 164 -14.747466087341309 165 -14.747466087341309 166 -14.747466087341309
		 167 -14.747466087341309 168 -14.747466087341309 169 -14.747466087341309 170 -14.747466087341309
		 171 -14.747466087341309 172 -14.747466087341309 173 -14.747466087341309 174 -14.747466087341309
		 175 -14.747466087341309;
createNode animCurveTA -n "J_ankle_L_rotateY";
	rename -uid "9809FB53-4CA1-5A15-F7F7-9D8114332B2A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 19.521329879760742 2 19.521329879760742
		 3 19.521329879760742 4 19.521329879760742 5 21.26224190480615 6 28.843097985642007
		 7 40.838666574899712 8 49.315199951171785 9 51.090938568115234 10 51.090938568115234
		 11 51.090938568115234 12 50.497354303856156 13 41.963799197469072 14 31.436848852566349
		 15 26.771656036376953 16 26.771656036376953 17 26.771656036376953 18 26.768813289642331
		 19 26.671814135517398 20 26.061531419612923 21 24.470642087951031 22 22.119791799366045
		 23 20.01495733958523 24 19.521329879760742 25 19.521329879760742 26 19.521329879760742
		 27 19.521329879760742 28 19.521329879760742 29 19.521329879760742 30 19.521329879760742
		 31 19.521329879760742 32 19.521329879760742 33 19.521329879760742 34 19.521329879760742
		 38 13.358753204345703 39 18.036211314608448 40 30.27239605096953 41 43.90268524169916
		 42 50.046200988769471 43 49.998044356767906 44 36.526044319405656 45 38.977458740649482
		 46 53.257474867484973 47 53.898583679199163 48 39.999142538985168 49 33.970272049232399
		 50 51.090938568115234 51 51.090938568115234 52 51.090938568115234 53 51.090938568115234
		 54 48.592299669213723 55 36.859095933388964 56 26.771656036376953 57 24.070003072607268
		 58 22.419679896199014 59 20.561915674744842 60 19.521329879760742 61 19.521329879760742
		 62 19.521329879760742 63 19.521329879760742 64 19.521329879760742 65 19.521329879760742
		 66 19.521329879760742 67 19.521329879760742 68 19.521329879760742 69 19.521329879760742
		 70 19.521329879760742 71 19.521329879760742 72 19.521329879760742 73 19.521329879760742
		 74 19.521329879760742 75 19.521329879760742 76 19.521329879760742 80 19.521329879760742
		 81 24.667956006325099 82 37.100867338793577 83 48.743105237305585 84 49.118674009167421
		 85 42.269492262966722 86 34.429374461936327 87 28.517702619494251 88 27.622816793791284
		 89 33.752126744005146 90 44.387051283092063 91 50.948749542236314 92 46.436636878054145
		 93 38.781186062154411 94 32.069671530521624 95 28.123764000878072 96 26.883418515571933
		 97 26.670399279821488 98 26.777853549509633 99 26.565835354532535 100 25.122241331217246
		 101 21.901571577163008 102 19.521329879760742 103 22.686362891683746 104 26.122288777370844
		 105 26.768922633553036 106 26.673996672749521 107 26.085027381191445 108 24.519445479923366
		 109 22.190462902062606 110 20.068877755025635 111 19.521329879760742 112 19.521329879760742
		 113 19.521329879760742 114 19.521329879760742 115 19.521329879760742 116 19.521329879760742
		 117 19.521329879760742 118 19.521329879760742 119 19.521329879760742 120 19.521329879760742
		 121 19.521329879760742 122 19.521329879760742 123 19.521329879760742 127 19.521329879760742
		 128 20.192715468455308 129 21.70089250664644 130 23.236776409011284 131 24.421967887755969
		 132 25.629130877472054 133 27.839569896589371 134 31.840495432224419 135 37.386569578487084
		 136 43.74968002537333 137 49.276877724735087 138 51.090938568115234 139 51.090938568115234
		 140 51.090938568115234 141 51.090938568115234 142 51.090938568115234 143 52.890226100785384
		 144 53.128074131693289 145 49.330259240536478 146 49.099713539580911 147 49.771412674105903
		 148 50.110720596868184 149 52.11291531835775 150 52.980047894983841 151 45.966091855702807
		 152 30.592869521181569 153 19.521329879760742 154 22.911038747255528 155 26.350537190417803
		 156 26.768397379800575 157 26.704022967741608 158 26.266323931213943 159 25.182030169534023
		 160 23.34849669310513 161 21.271028332333174 162 19.782754333327411 163 19.521329879760742
		 164 19.521329879760742 165 19.521329879760742 166 19.521329879760742 167 19.521329879760742
		 168 19.521329879760742 169 19.521329879760742 170 19.521329879760742 171 19.521329879760742
		 172 19.521329879760742 173 19.521329879760742 174 19.521329879760742 175 19.521329879760742;
createNode animCurveTA -n "J_ankle_L_rotateZ";
	rename -uid "29377A11-48CD-9AC6-6067-EEA1CD15F138";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.7916827201843262 2 2.7916827201843262
		 3 2.7916827201843262 4 2.7916827201843262 5 2.3218182057010388 6 -0.9469800123038804
		 7 -10.705429812440068 8 -24.823308227538774 9 -29.780858993530273 10 -29.780858993530273
		 11 -29.780858993530273 12 -28.535196786488548 13 -12.012477154695176 14 -1.2387145580704366
		 15 1.8095188140869141 16 1.8095188140869141 17 1.8095188140869141 18 1.7984845452308658
		 19 1.6687260875087651 20 1.5752408861391196 21 1.8068191002500342 22 2.2962220752810993
		 23 2.7072994931011793 24 2.7916827201843262 25 2.7916827201843262 26 2.7916827201843262
		 27 2.7916827201843262 28 2.7916827201843262 29 2.7916827201843262 30 2.7916827201843262
		 31 2.7916827201843262 32 2.7916827201843262 33 2.7916827201843262 34 2.7916827201843262
		 38 2.2305350303649902 39 1.631789986273668 40 -3.4848022437497725 41 -15.913377361297504
		 42 -26.880674998283208 43 -55.481469948831005 44 -78.346282720695569 45 -62.501094389000976
		 46 -44.672223371372802 47 -43.47030227661142 48 -65.336850976311808 49 -88.868076719225812
		 50 -29.780858993530273 51 -29.780858993530273 52 -29.780858993530273 53 -29.780858993530273
		 54 -25.388666056944185 55 -6.0987774256786293 56 1.8095188140869141 57 2.7026621522248604
		 58 2.673538402896757 59 2.6951521842394541 60 2.7916827201843262 61 2.7916827201843262
		 62 2.7916827201843262 63 2.7916827201843262 64 2.7916827201843262 65 2.7916827201843262
		 66 2.7916827201843262 67 2.7916827201843262 68 2.7916827201843262 69 2.7916827201843262
		 70 2.7916827201843262 71 2.7916827201843262 72 2.7916827201843262 73 2.7916827201843262
		 74 2.7916827201843262 75 2.7916827201843262 76 2.7916827201843262 80 2.7916827201843262
		 81 1.0628935246360687 82 -7.3937108631005772 83 -23.27964891439397 84 -25.072468254005031
		 85 -12.550791839130799 86 -3.690863491107232 87 0.80243911632164011 88 1.2883132662987833
		 89 -3.3042859739165586 90 -15.675788685928993 91 -29.409455680847113 92 -19.305903816744166
		 93 -8.2247141517813471 94 -1.6646444206215569 95 1.2251190116497281 96 1.983748606207216
		 97 2.1161234404359539 98 1.977738309363523 99 1.7798165666465078 100 1.7686174994261075
		 101 2.3541254049965241 102 2.7916827201843262 103 2.1794894066015122 104 1.6355461166158416
		 105 1.7989089692900986 106 1.670828878575138 107 1.5732336647473024 108 1.7978061916551926
		 109 2.2816432394592123 110 2.6972573761076308 111 2.7916827201843262 112 2.7916827201843262
		 113 2.7916827201843262 114 2.7916827201843262 115 2.7916827201843262 116 2.7916827201843262
		 117 2.7916827201843262 118 2.7916827201843262 119 2.7916827201843262 120 2.7916827201843262
		 121 2.7916827201843262 122 2.7916827201843262 123 2.7916827201843262 127 2.7916827201843262
		 128 2.6987901518770672 129 2.5121487011825363 130 2.4075456479647932 131 2.4199835512816499
		 132 2.2380154215547692 133 1.1861674299602145 134 -1.5062455527271659 135 -6.4224609465833584
		 136 -14.223493705000386 137 -24.586934734607187 138 -29.780858993530273 139 -29.780858993530273
		 140 -29.780858993530273 141 -29.780858993530273 142 -29.780858993530273 143 -38.002937275341381
		 144 -59.339653653400497 145 -75.891125144731419 146 -75.218203714847547 147 -73.324899502189808
		 148 -73.329014678546343 149 -65.340267730128758 150 -46.118387509873614 151 -22.441105621811559
		 152 -2.3590620538876017 153 2.7916827201843262 154 2.1326714664298176 155 1.6193437644685242
		 156 1.7938402083828848 157 1.6805574270124941 158 1.5738002898542045 159 1.6724621605280126
		 160 2.038106814638081 161 2.4696718746302082 162 2.7476434029490782 163 2.7916827201843262
		 164 2.7916827201843262 165 2.7916827201843262 166 2.7916827201843262 167 2.7916827201843262
		 168 2.7916827201843262 169 2.7916827201843262 170 2.7916827201843262 171 2.7916827201843262
		 172 2.7916827201843262 173 2.7916827201843262 174 2.7916827201843262 175 2.7916827201843262;
createNode animCurveTA -n "J_ankle_R_rotateX";
	rename -uid "2DFB2640-4FAC-FBB8-F4A7-458C07FFB68D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -40.913600921630859 2 -43.905209497672352
		 3 -39.713619279899902 4 -26.214990497337496 5 -23.320252303628742 6 -33.028174495441206
		 7 -44.584280808688753 8 -49.456390838623037 9 -45.074967341092346 10 -27.294228939351378
		 11 -1.5078391498586814 12 10.467764854431152 13 10.467764854431152 14 10.467764854431152
		 15 10.467764854431152 16 4.4051491490276824 17 -11.166092309387519 18 -34.084449653625434
		 19 -39.903052213483967 20 -33.072925502654641 21 -26.55984757595575 22 -20.961806666772326
		 23 -16.029664942601897 24 -14.747466087341309 25 -14.747466087341309 26 -14.747466087341309
		 27 -14.747466087341309 28 -14.747466087341309 29 -14.747466087341309 30 -14.747466087341309
		 31 -14.747466087341309 32 -14.747466087341309 33 -14.747466087341309 34 -14.747466087341309
		 38 -40.913600921630859 39 -41.714093428835582 40 -39.554679874886965 41 -30.836350021362385
		 42 -22.446781668981014 43 -21.433406462001923 44 -19.478731159184218 45 -17.321002207541973
		 46 -28.559494252528374 47 -58.04199249267603 48 -86.777775708782627 49 -59.087860085234098
		 50 -32.500741117726719 51 -15.500776763382323 52 -1.6995202890017576 53 7.1712257480621471
		 54 10.467764854431152 55 10.467764854431152 56 10.467764854431152 57 6.1395139943232113
		 58 -3.3853307850899617 59 -14.121663316932128 60 -21.175781479157536 61 -23.735622938623255
		 62 -23.926530547605896 63 -21.512820649202954 64 -17.979365536144822 65 -15.313250120653171
		 66 -14.747466087341309 67 -14.747466087341309 68 -14.747466087341309 69 -14.747466087341309
		 70 -14.747466087341309 71 -14.747466087341309 72 -14.747466087341309 73 -14.747466087341309
		 74 -14.747466087341309 75 -14.747466087341309 76 -14.747466087341309 80 -40.913600921630859
		 81 -41.147456059339021 82 -27.612618708755381 83 -0.88220045772531608 84 5.1327659077312013
		 85 -19.559842169548826 86 -48.098929713773806 87 -55.638723627985776 88 -53.89942073205701
		 89 -56.064728446687965 90 -51.784286298694965 91 -32.601393508911144 92 -34.661873499344807
		 93 -38.730429305984813 94 -40.762468036993837 95 -41.10181303785285 96 -60.573047406624639
		 97 -84.368647423244468 98 -52.67454695314278 99 -30.291857194277956 100 -20.973635183378143
		 101 -20.412234998089922 102 -20.806613922119141 103 -18.053083949342092 104 -16.95591298534595
		 105 -36.961860147081971 106 -68.053761277641527 107 -62.837614433100399 108 -52.610013125964578
		 109 -47.432247660604467 110 -42.460624957376645 111 -40.913600921630859 112 -40.913600921630859
		 113 -40.913600921630859 114 -40.913600921630859 115 -40.913600921630859 116 -40.913600921630859
		 117 -40.913600921630859 118 -40.913600921630859 119 -40.913600921630859 120 -40.913600921630859
		 121 -40.913600921630859 122 -40.913600921630859 123 -40.913600921630859 127 -40.913600921630859
		 128 -40.643079756581066 129 -36.956552701114127 130 -25.681450295933185 131 -8.3121856326472265
		 132 6.1544168488020548 133 9.8885551293873242 134 8.3023417411596565 135 6.3860826896289042
		 136 0.37633789139118301 137 -16.710000086505616 138 -49.796647042696151 139 -81.2999410016198
		 140 -92.03145886230476 141 -58.126940284275378 142 -33.164215709754892 143 -18.810082327314927
		 144 -5.0698850915258564 145 5.136308662506341 146 9.9444005433503513 147 7.4922228076536879
		 148 -1.0358272907559201 149 -11.018085272266688 150 -18.137124474965848 151 -16.853046364676221
		 152 -3.9339272774072307 153 10.467764854431152 154 6.0462083544015517 155 -12.994977803976079
		 156 -35.601259285274693 157 -41.543744978246245 158 -35.277808649294997 159 -28.935732125729082
		 160 -23.911567463534258 161 -19.100842885083082 162 -15.444569212579383 163 -14.747466087341309
		 164 -14.747466087341309 165 -14.747466087341309 166 -14.747466087341309 167 -14.747466087341309
		 168 -14.747466087341309 169 -14.747466087341309 170 -14.747466087341309 171 -14.747466087341309
		 172 -14.747466087341309 173 -14.747466087341309 174 -14.747466087341309 175 -14.747466087341309;
createNode animCurveTA -n "J_ankle_R_rotateY";
	rename -uid "304F563F-4149-6E3D-6390-F5ADAB3EEBC9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -13.358753204345703 2 -19.510384580028333
		 3 -27.512996135750644 4 -27.882574494802178 5 -27.280847413822915 6 -28.769067023055847
		 7 -28.786734751149936 8 -26.680772262573292 9 -27.655769820308127 10 -31.099488957708413
		 11 -29.834861500328081 12 -27.813867568969727 13 -27.813867568969727 14 -27.813867568969727
		 15 -27.813867568969727 16 -32.68519875319663 17 -43.015366461539848 18 -51.277130851745611
		 19 -50.782218226685877 20 -43.817508698471549 21 -33.920160002051738 22 -25.709826266655238
		 23 -20.539968433834243 24 -19.521329879760742 25 -19.521329879760742 26 -19.521329879760742
		 27 -19.521329879760742 28 -19.521329879760742 29 -19.521329879760742 30 -19.521329879760742
		 31 -19.521329879760742 32 -19.521329879760742 33 -19.521329879760742 34 -19.521329879760742
		 38 -13.358753204345703 39 -16.741175205428579 40 -22.538898471086334 41 -25.252634620666502
		 42 -25.845580427487636 43 -30.09096265986966 44 -39.517932854866594 45 -50.519055718869446
		 46 -53.065943553259608 47 -39.98297698974595 48 -28.897001933492 49 -50.335522461847553
		 50 -51.068632956095882 51 -42.847173276400085 52 -34.851002362724842 53 -29.66230159759521
		 54 -27.813867568969727 55 -27.813867568969727 56 -27.813867568969727 57 -27.699722467093238
		 58 -27.42835826195828 59 -27.062986890150587 60 -26.733556187160975 61 -26.248622184480929
		 62 -25.162541762523922 63 -23.292233976410337 64 -21.201925620619143 65 -19.803513760676182
		 66 -19.521329879760742 67 -19.521329879760742 68 -19.521329879760742 69 -19.521329879760742
		 70 -19.521329879760742 71 -19.521329879760742 72 -19.521329879760742 73 -19.521329879760742
		 74 -19.521329879760742 75 -19.521329879760742 76 -19.521329879760742 80 -13.358753204345703
		 81 -20.850189466146457 82 -30.686500775456427 83 -30.073274537843897 84 -29.266046783577018
		 85 -33.997725851985102 86 -31.825952878545763 87 -18.66035686765408 88 -14.727784262791769
		 89 -28.88914536740586 90 -47.098884976465079 91 -51.210230255126966 92 -53.659538297208798
		 93 -53.390572191465488 94 -51.338269296563396 95 -49.950565949464341 96 -43.869427159019132
		 97 -32.481826745044764 98 -53.140904903483211 99 -49.002809037383955 100 -38.841175418475878
		 101 -30.378498201256768 102 -26.771656036376953 103 -31.64588586467621 104 -42.054189906418742
		 105 -51.588758320857053 106 -54.091447380781176 107 -49.158123204080383 108 -34.356043166506048
		 109 -22.023411646239623 110 -14.836715974801308 111 -13.358753204345703 112 -13.358753204345703
		 113 -13.358753204345703 114 -13.358753204345703 115 -13.358753204345703 116 -13.358753204345703
		 117 -13.358753204345703 118 -13.358753204345703 119 -13.358753204345703 120 -13.358753204345703
		 121 -13.358753204345703 122 -13.358753204345703 123 -13.358753204345703 127 -13.358753204345703
		 128 -16.30765337931366 129 -22.610557843323399 130 -27.500448500173412 131 -28.290935364648593
		 132 -27.382967586068052 133 -29.292495698612615 134 -34.768154438408075 135 -42.085056989664984
		 136 -49.570858356884713 137 -53.380615066971139 138 -44.451588355438048 139 -27.528068522044631
		 140 -29.839084091186539 141 -49.446983730912784 142 -51.214166076138007 143 -45.178752367700916
		 144 -38.577751390924412 145 -33.079368866156592 146 -29.277551153392196 147 -27.44234979208959
		 148 -26.890306958295856 149 -26.772611733884226 150 -26.766194333918239 151 -26.825580886172595
		 152 -27.096045384272429 153 -27.813867568969727 154 -34.413185514463116 155 -44.93591650858356
		 156 -51.514030503345978 157 -51.44367048583711 158 -45.860338388830584 159 -37.46861100115737
		 160 -29.450636259439101 161 -23.444261954986317 162 -20.052579811475706 163 -19.521329879760742
		 164 -19.521329879760742 165 -19.521329879760742 166 -19.521329879760742 167 -19.521329879760742
		 168 -19.521329879760742 169 -19.521329879760742 170 -19.521329879760742 171 -19.521329879760742
		 172 -19.521329879760742 173 -19.521329879760742 174 -19.521329879760742 175 -19.521329879760742;
createNode animCurveTA -n "J_ankle_R_rotateZ";
	rename -uid "ACEA2926-453F-8F4E-015E-1FB743637902";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.2305350303649902 2 -1.1372842439696813
		 3 0.85504644619585746 4 -0.69167701391709291 5 -1.3828535123775523 6 0.10211057454209123
		 7 0.84399672121813119 8 -0.19826532304284147 9 0.3483155008016029 10 2.0585269927069891
		 11 0.20477261286398596 12 -1.4322934150695801 13 -1.4322934150695801 14 -1.4322934150695801
		 15 -1.4322934150695801 16 2.2556132416605772 17 13.758850914108629 18 30.342576595306376
		 19 28.20104598461387 20 14.334837693187239 21 4.2502225551305566 22 -0.64105642388664374
		 23 -2.5483359377704553 24 -2.7916827201843262 25 -2.7916827201843262 26 -2.7916827201843262
		 27 -2.7916827201843262 28 -2.7916827201843262 29 -2.7916827201843262 30 -2.7916827201843262
		 31 -2.7916827201843262 32 -2.7916827201843262 33 -2.7916827201843262 34 -2.7916827201843262
		 38 -2.2305350303649902 39 -1.6968544121752085 40 -0.59403070287467363 41 -0.89336665868758069
		 42 -1.8636969978213345 43 0.1055131780109608 44 7.7837994852711692 45 25.80406720230182
		 46 55.80046960528518 47 83.131114501953277 48 95.556419050664303 49 61.828408289237622
		 50 29.734682445571078 51 13.542661385440711 52 4.3086505524789978 53 -0.12556521326304015
		 54 -1.4322934150695801 55 -1.4322934150695801 56 -1.4322934150695801 57 -1.5104460506982551
		 58 -1.6645759179742119 59 -1.8026881606192602 60 -1.7946757136313696 61 -1.691925825446235
		 62 -1.7554941583342685 63 -2.0927253587185164 64 -2.498718497208793 65 -2.7458076645905276
		 66 -2.7916827201843262 67 -2.7916827201843262 68 -2.7916827201843262 69 -2.7916827201843262
		 70 -2.7916827201843262 71 -2.7916827201843262 72 -2.7916827201843262 73 -2.7916827201843262
		 74 -2.7916827201843262 75 -2.7916827201843262 76 -2.7916827201843262 80 -2.2305350303649902
		 81 -0.68102895678047348 82 2.8024681723075315 83 0.53279660756083824 84 -0.2687606376028418
		 85 4.6430179329681218 86 5.1068444676930485 87 -0.797551966832588 88 -1.7699232010292483
		 89 3.9685623321553001 90 22.768811400587754 91 30.305743503570628 92 43.971714872139664
		 93 58.56568955586053 94 68.624123650919032 95 72.565875352781632 96 84.71461984563031
		 97 91.402871698424718 98 55.467336862237921 99 25.914311654629781 100 8.5799355382049214
		 101 0.61712740282576362 102 -1.8095188140869141 103 1.4718350914611391 104 12.12821722278832
		 105 32.34568219161757 106 46.548130218573966 107 25.334680721889065 108 5.8772722177312904
		 109 -0.66936356266040309 110 -2.1845862342013724 111 -2.2305350303649902 112 -2.2305350303649902
		 113 -2.2305350303649902 114 -2.2305350303649902 115 -2.2305350303649902 116 -2.2305350303649902
		 117 -2.2305350303649902 118 -2.2305350303649902 119 -2.2305350303649902 120 -2.2305350303649902
		 121 -2.2305350303649902 122 -2.2305350303649902 123 -2.2305350303649902 127 -2.2305350303649902
		 128 -1.7811911799938303 129 -0.19288421771508119 130 1.1025396276205988 131 0.14234391401593255
		 132 -1.354772679031804 133 -0.54124781530448518 134 3.396579482788959 135 11.197988109075354
		 136 25.470404948745809 137 49.140365949528373 138 78.270863484769649 139 95.386709921700586
		 140 94.868446289062504 141 58.650496941952888 142 30.540026105201772 143 17.027066342081437
		 144 8.1428272718486721 145 2.6232586150625536 146 -0.42897138426427245 147 -1.6337448712620819
		 148 -1.9034531525923895 149 -1.8967210423132892 150 -1.8383981520504669 151 -1.8149764327173736
		 152 -1.7684484365262132 153 -1.4322934150695801 154 3.7669425443517981 155 16.508748430449625
		 156 31.14690251029019 157 30.024924174019247 158 17.481062256827975 159 7.072056345185401
		 160 1.2539688875166712 161 -1.5971391478097263 162 -2.6706349257534896 163 -2.7916827201843262
		 164 -2.7916827201843262 165 -2.7916827201843262 166 -2.7916827201843262 167 -2.7916827201843262
		 168 -2.7916827201843262 169 -2.7916827201843262 170 -2.7916827201843262 171 -2.7916827201843262
		 172 -2.7916827201843262 173 -2.7916827201843262 174 -2.7916827201843262 175 -2.7916827201843262;
createNode animCurveTA -n "J_chest_rotateX";
	rename -uid "709102A3-44BA-333C-7722-CE9D52109A6D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.4800000190734863 2 4.4800000190734863
		 3 4.4800000190734863 4 4.4800000190734863 5 4.4800000190734863 6 4.4800000190734863
		 7 4.4800000190734863 8 4.4800000190734863 9 4.4800000190734863 10 4.4800000190734863
		 11 4.4800000190734863 12 4.4233123997845096 13 3.5739409558517137 14 2.2809180132667684
		 15 1.6000000238418579 16 1.6000000238418579 17 1.6000000238418579 18 1.6000000238418579
		 19 1.6000000238418579 20 1.6000000238418579 21 1.6000000238418579 22 1.6000000238418579
		 23 1.6000000238418579 24 1.6000000238418579 25 1.6000000238418579 26 1.6000000238418579
		 27 1.6000000238418579 28 1.6000000238418579 29 1.6000000238418579 30 1.6000000238418579
		 31 1.6000000238418579 32 1.6000000238418579 33 1.6000000238418579 34 1.6000000238418579
		 38 4.4800000190734863 39 4.4800000190734863 40 4.4800000190734863 41 4.4800000190734863
		 42 4.4800000190734863 43 4.4800000190734863 44 4.4800000190734863 45 4.4800000190734863
		 46 4.4800000190734863 47 4.2820001029968235 48 3.3826890527849112 49 2.2039373772685558
		 50 1.6000000238418579 51 1.6000000238418579 52 1.6000000238418579 53 1.6000000238418579
		 54 1.6000000238418579 55 1.6000000238418579 56 1.6000000238418579 57 1.6000000238418579
		 58 1.6000000238418579 59 1.6000000238418579 60 1.6000000238418579 61 1.6000000238418579
		 62 1.6000000238418579 63 1.6000000238418579 64 1.6000000238418579 65 1.6000000238418579
		 66 1.6000000238418579 67 1.6000000238418579 68 1.6000000238418579 69 1.6000000238418579
		 70 1.6000000238418579 71 1.6000000238418579 72 1.6000000238418579 73 1.6000000238418579
		 74 1.6000000238418579 75 1.6000000238418579 76 1.6000000238418579 80 4.4800000190734863
		 81 4.4800000190734863 82 4.4800000190734863 83 4.4800000190734863 84 4.4800000190734863
		 85 4.4800000190734863 86 4.4800000190734863 87 4.4800000190734863 88 4.4800000190734863
		 89 4.4800000190734863 90 4.4800000190734863 91 4.4800000190734863 92 4.4800000190734863
		 93 4.4800000190734863 94 4.4800000190734863 95 4.4800000190734863 96 4.0033855347750995
		 97 2.916397282090919 98 1.9681210112489584 99 1.6000000238418579 100 1.6000000238418579
		 101 1.6000000238418579 102 1.6000000238418579 103 1.6000000238418579 104 1.6000000238418579
		 105 1.6000000238418579 106 1.6000000238418579 107 1.6000000238418579 108 1.6000000238418579
		 109 1.6000000238418579 110 1.6000000238418579 111 1.6000000238418579 112 1.6000000238418579
		 113 1.6000000238418579 114 1.6000000238418579 115 1.6000000238418579 116 1.6000000238418579
		 117 1.6000000238418579 118 1.6000000238418579 119 1.6000000238418579 120 1.6000000238418579
		 121 1.6000000238418579 122 1.6000000238418579 123 1.6000000238418579 127 4.4800000190734863
		 128 4.4800000190734863 129 4.4800000190734863 130 4.4800000190734863 131 4.4800000190734863
		 132 4.4800000190734863 133 4.4010390966441326 134 3.9915248324789947 135 3.2624229043597417
		 136 2.4462837250998861 137 1.8041347511796946 138 1.6000000238418579 139 1.6000000238418579
		 140 1.6000000238418579 141 1.6000000238418579 142 1.6000000238418579 143 1.6000000238418579
		 144 1.6000000238418579 145 1.6000000238418579 146 1.6000000238418579 147 1.6000000238418579
		 148 1.6000000238418579 149 1.6000000238418579 150 1.6000000238418579 151 1.6000000238418579
		 152 1.6000000238418579 153 1.6000000238418579 154 1.6000000238418579 155 1.6000000238418579
		 156 1.6000000238418579 157 1.6000000238418579 158 1.6000000238418579 159 1.6000000238418579
		 160 1.6000000238418579 161 1.6000000238418579 162 1.6000000238418579 163 1.6000000238418579
		 164 1.6000000238418579 165 1.6000000238418579 166 1.6000000238418579 167 1.6000000238418579
		 168 1.6000000238418579 169 1.6000000238418579 170 1.6000000238418579 171 1.6000000238418579
		 172 1.6000000238418579 173 1.6000000238418579 174 1.6000000238418579 175 1.6000000238418579;
createNode animCurveTA -n "J_clavicle_L_rotateY";
	rename -uid "856B2142-47E2-10AA-93C6-118B760BC5BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.0653247833251953 2 -2.0076792553784886
		 3 -1.8372171127522399 4 -1.5546250501881169 5 -1.1463013876483663 6 -0.59276825801072064
		 7 0.032863739810857093 8 0.59424123525618089 9 0.98895927906859382 10 1.2137238709943854
		 11 1.345526221734124 12 1.4621671883193224 13 1.5770761203914907 14 1.655051427600335
		 15 1.685389518737793 16 1.0776839869784607 17 0.01443202640313024 18 -0.49940507107973214
		 19 -0.051846394890002562 20 0.92073561367673917 21 2.1764402203545457 22 3.3794828264126471
		 23 4.2330045964644905 24 4.4131817817687988 25 4.4131817817687988 26 4.4131817817687988
		 27 4.4131817817687988 28 4.4131817817687988 29 4.4131817817687988 30 4.4131817817687988
		 31 4.4131817817687988 32 4.4131817817687988 33 4.4131817817687988 34 4.4131817817687988
		 38 -2.4062988758087158 39 -3.5108863162009079 40 -4.3583114764277058 41 -4.9349230480194066
		 42 -5.2306857404708822 43 -5.1193698836279271 44 -4.3612281589556625 45 -3.1332486239582664
		 46 -1.8878481942933274 47 -1.0216629290580717 48 -0.4978675830937398 49 -0.12456729082582434
		 50 0.2271884609707526 51 0.65659034824835072 52 1.0704210129923581 53 1.3532935976982119
		 54 1.2607536104364974 55 0.34257394786804918 56 -0.5309416651725769 57 -0.1576838356354775
		 58 0.68213942809218198 59 1.6742314904958495 60 2.4266568678112628 61 2.9483150030082661
		 62 3.4498513472700556 63 3.8790607153378005 64 4.2093913351942067 65 4.3819069136557536
		 66 4.4131817817687988 67 4.4131817817687988 68 4.4131817817687988 69 4.4131817817687988
		 70 4.4131817817687988 71 4.4131817817687988 72 4.4131817817687988 73 4.4131817817687988
		 74 4.4131817817687988 75 4.4131817817687988 76 4.4131817817687988 80 0.32149344682693481
		 81 -0.12327175928692512 82 -0.59470668253408876 83 -1.0194229796029592 84 -1.3373844429542419
		 85 -1.5681906315611347 86 -1.7369377762791347 87 -1.8365776742416984 88 -1.6882112003880609
		 89 -0.52199717962650583 90 1.1774782734579388 91 2.0657256841659541 92 2.0107464076777806
		 93 1.8806999799169268 94 1.6955792396261673 95 1.4748477006819196 96 1.1356506624648077
		 97 0.69278220641648258 98 0.35154042629452759 99 0.37895286678206874 100 1.2477437250153931
		 101 2.5240486991121545 102 3.2197725772857666 103 3.2197725772857666 104 3.2197725772857666
		 105 3.2093161943129136 106 3.0573225303909615 107 2.7270783403000851 108 2.2974644889213196
		 109 1.881847701537366 110 1.5841851567275289 111 1.5149025917053223 112 1.5149025917053223
		 113 1.5149025917053223 114 1.5149025917053223 115 1.5149025917053223 116 1.5149025917053223
		 117 1.5149025917053223 118 1.5149025917053223 119 1.5149025917053223 120 1.5149025917053223
		 121 1.5149025917053223 122 1.5149025917053223 123 1.5149025917053223 127 -3.0882468223571782
		 128 -2.9906673703485649 129 -2.7272574688444586 130 -2.3474989668226751 131 -1.9132009311397951
		 132 -1.4947248268520859 133 -1.1511002861662751 134 -0.86698931620883213 135 -0.60123507907492302
		 136 -0.33375178163710917 137 -0.04189284971817981 138 0.31638536012710994 139 0.81594241649977939
		 140 1.3822621974945106 141 1.8502744355632379 142 2.06170282669517 143 1.6331521414454582
		 144 0.6705491336614845 145 -0.35548292531669934 146 -1.0423394360533955 147 -1.0584415961428959
		 148 -0.40291255798873621 149 0.50151271493460559 150 1.1875053559465727 151 1.1786095080881909
		 152 0.30938387464227379 153 -0.5309416651725769 154 0.33335839902730419 155 1.788300855939861
		 156 2.3597729911785956 157 2.2966462738223017 158 2.1586346473720197 159 1.9808631649646311
		 160 1.7918753809958303 161 1.6305791503479894 162 1.5312265258098943 163 1.5149025917053223
		 164 1.5149025917053223 165 1.5149025917053223 166 1.5149025917053223 167 1.5149025917053223
		 168 1.5149025917053223 169 1.5149025917053223 170 1.5149025917053223 171 1.5149025917053223
		 172 1.5149025917053223 173 1.5149025917053223 174 1.5149025917053223 175 1.5149025917053223;
createNode animCurveTA -n "J_clavicle_L_rotateZ";
	rename -uid "9C90549B-4CFD-EF54-78F5-56A4359262D7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.8600000143051147 2 1.8600000143051147
		 3 1.8600000143051147 4 1.8600000143051147 5 1.8600000143051147 6 1.8600000143051147
		 7 1.8600000143051147 8 1.8600000143051147 9 1.8600000143051147 10 1.8600000143051147
		 11 1.8600000143051147 12 1.873028133199838 13 2.0682332557227037 14 2.3653999104682266
		 15 2.5218908786773682 16 2.3404040608202226 17 2.0228717438128503 18 1.8600000143051147
		 19 1.8600000143051147 20 1.8600000143051147 21 1.8600000143051147 22 1.8600000143051147
		 23 1.8600000143051147 24 1.8600000143051147 25 1.8600000143051147 26 1.8600000143051147
		 27 1.8600000143051147 28 1.8600000143051147 29 1.8600000143051147 30 1.8600000143051147
		 31 1.8600000143051147 32 1.8600000143051147 33 1.8600000143051147 34 1.8600000143051147
		 38 2.0806303024291992 39 2.0558701336985949 40 1.996000404522124 41 1.9256242895126348
		 42 1.8744518697063139 43 1.8600000143051147 44 1.8600000143051147 45 1.8600000143051147
		 46 1.8600000143051147 47 1.8600000143051147 48 1.8600000143051147 49 1.8600000143051147
		 50 1.8600000143051147 51 1.8600000143051147 52 1.8600000143051147 53 1.8600000143051147
		 54 1.8600000143051147 55 1.8600000143051147 56 1.8600000143051147 57 2.1057362780706841
		 58 2.6275138784772549 59 3.1679864880807482 60 3.3940276401261902 61 3.2421814859983837
		 62 2.9232594375298167 63 2.515113279529976 64 2.1339253198994075 65 1.9048164085770132
		 66 1.8600000143051147 67 1.8600000143051147 68 1.8600000143051147 69 1.8600000143051147
		 70 1.8600000143051147 71 1.8600000143051147 72 1.8600000143051147 73 1.8600000143051147
		 74 1.8600000143051147 75 1.8600000143051147 76 1.8600000143051147 80 1.8600000143051147
		 81 1.8600000143051147 82 1.8600000143051147 83 1.8600000143051147 84 1.8663430285441636
		 85 1.9119590831923046 86 2.041828309704302 87 2.3017820713471342 88 2.8171101859116621
		 89 3.8154927950325068 90 4.9407517196988309 91 5.4682999372482275 92 4.8461519502393235
		 93 3.6537023321418709 94 2.4895534321354527 95 1.9012941013782954 96 1.8600000143051147
		 97 1.8600000143051147 98 1.8600000143051147 99 1.9276237891227135 100 2.3117870006036179
		 101 2.876145230545879 102 3.183781623840332 103 3.183781623840332 104 3.183781623840332
		 105 3.1756625168937815 106 3.0576436361117025 107 2.8012187642257422 108 2.4676362085677934
		 109 2.144922213041053 110 1.9137959602406258 111 1.8600000143051147 112 1.8600000143051147
		 113 1.8600000143051147 114 1.8600000143051147 115 1.8600000143051147 116 1.8600000143051147
		 117 1.8600000143051147 118 1.8600000143051147 119 1.8600000143051147 120 1.8600000143051147
		 121 1.8600000143051147 122 1.8600000143051147 123 1.8600000143051147 127 1.8600000143051147
		 128 1.8600000143051147 129 1.8600000143051147 130 1.8600000143051147 131 1.8600000143051147
		 132 1.8600000143051147 133 1.8600000143051147 134 1.8600000143051147 135 1.8600000143051147
		 136 1.8600000143051147 137 1.8600000143051147 138 1.8600000143051147 139 1.8600000143051147
		 140 1.8600000143051147 141 1.8600000143051147 142 1.8600000143051147 143 1.8600000143051147
		 144 1.8600000143051147 145 1.8600000143051147 146 1.8600000143051147 147 1.8600000143051147
		 148 1.8600000143051147 149 1.8600000143051147 150 1.8600000143051147 151 1.8600000143051147
		 152 1.8600000143051147 153 1.8600000143051147 154 2.3205612745866948 155 3.0958592611429481
		 156 3.3907064856539177 157 3.2763356556778853 158 3.0262909954716335 159 2.7042111007585392
		 160 2.3618096942814462 161 2.0695788215100768 162 1.8895751258333517 163 1.8600000143051147
		 164 1.8600000143051147 165 1.8600000143051147 166 1.8600000143051147 167 1.8600000143051147
		 168 1.8600000143051147 169 1.8600000143051147 170 1.8600000143051147 171 1.8600000143051147
		 172 1.8600000143051147 173 1.8600000143051147 174 1.8600000143051147 175 1.8600000143051147;
createNode animCurveTA -n "J_clavicle_R_rotateY";
	rename -uid "7DE56CC6-4A8A-5EA7-4A02-8880AB89FEED";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.0653247833251953 2 1.6532703717955088
		 3 0.7695986882330067 4 0.002034141050509238 5 -0.10045611356527837 6 0.41820788286175326
		 7 1.1722061788179154 8 1.7201093130111613 9 1.7084993123943872 10 1.1135138144861254
		 11 0.28826668464141081 12 -0.38799642571131099 13 -0.91764921295218571 14 -1.3369211819828757
		 15 -1.5149025917053223 16 -1.5149025917053223 17 -1.5149025917053223 18 -1.5149025917053223
		 19 -1.5149025917053223 20 -1.5149025917053223 21 -1.5149025917053223 22 -1.5149025917053223
		 23 -1.5149025917053223 24 -1.5149025917053223 25 -1.5149025917053223 26 -1.5149025917053223
		 27 -1.5149025917053223 28 -1.5149025917053223 29 -1.5149025917053223 30 -1.5149025917053223
		 31 -1.5149025917053223 32 -1.5149025917053223 33 -1.5149025917053223 34 -1.5149025917053223
		 38 2.0653247833251953 39 2.2079084609657729 40 2.2945217416955517 41 2.3369408321380614
		 42 2.3502997569640476 43 2.2350462974012992 44 1.7412820380453697 45 0.94858993636022026
		 46 0.16368396673443664 47 -0.35598296999931522 48 -0.64484564560272006 49 -0.79479067164036143
		 50 -0.83948054791277071 51 -0.71814247813653598 52 -0.49165408261566207 53 -0.30082188278436633
		 54 -0.36778548114706955 55 -1.0430103570596725 56 -1.685389518737793 57 -1.0886015858288771
		 58 0.17857283039610736 59 1.4911490022466953 60 2.0412524193288126 61 1.6892454658357385
		 62 0.94992611343196387 63 0.0037691778075614095 64 -0.87989373432700002 65 -1.4110099974350685
		 66 -1.5149025917053223 67 -1.5149025917053223 68 -1.5149025917053223 69 -1.5149025917053223
		 70 -1.5149025917053223 71 -1.5149025917053223 72 -1.5149025917053223 73 -1.5149025917053223
		 74 -1.5149025917053223 75 -1.5149025917053223 76 -1.5149025917053223 80 -0.32149344682693481
		 81 -0.26479845852124784 82 -0.23649762395010998 83 -0.22712472807045797 84 -0.25236678634213949
		 85 -0.38049192498890544 86 -0.5882053953293882 87 -0.77816792801022439 88 -0.7049855813446535
		 89 0.20611914247772409 90 1.5338343071129317 91 2.2130346417427043 92 1.6866650462154618
		 93 0.67779107723577237 94 -0.30713915737783903 95 -0.80483701889224168 96 -0.83977395296096802
		 97 -0.83977395296096802 98 -0.83977395296096802 99 -0.8647069158002606 100 -1.0134296724106477
		 101 -1.271070910081973 102 -1.5149025917053223 103 -1.8674180302960508 104 -2.2163119836151601
		 105 -2.3621094695782787 106 -2.2861125209501818 107 -2.1209903467934144 108 -1.9061834211040314
		 109 -1.6983750870166994 110 -1.549543870101779 111 -1.5149025917053223 112 -1.5149025917053223
		 113 -1.5149025917053223 114 -1.5149025917053223 115 -1.5149025917053223 116 -1.5149025917053223
		 117 -1.5149025917053223 118 -1.5149025917053223 119 -1.5149025917053223 120 -1.5149025917053223
		 121 -1.5149025917053223 122 -1.5149025917053223 123 -1.5149025917053223 127 2.0653247833251953
		 128 2.5682122870318516 129 2.9660287148134401 130 3.2596930955862269 131 3.453730432121223
		 132 3.5539394306461412 133 3.4749202653745366 134 2.9338395467810052 135 1.9704960793690043
		 136 0.89215240869349421 137 0.043697231166869827 138 -0.22602070868015289 139 -0.22602070868015289
		 140 -0.22602070868015289 141 -0.22602070868015289 142 -0.22602070868015289 143 0.095555839119272873
		 144 0.80859513398719041 145 1.5686188599956843 146 2.0774014107137933 147 2.1074851266941441
		 148 1.6346940654318443 149 0.82525749281184224 150 -0.14489260151078937 151 -1.4114957210574828
		 152 -3.1344046808677914 153 -4.4131817817687988 154 -3.5488817990418089 155 -2.0939393202610055
		 156 -1.5149025917053223 157 -1.5149025917053223 158 -1.5149025917053223 159 -1.5149025917053223
		 160 -1.5149025917053223 161 -1.5149025917053223 162 -1.5149025917053223 163 -1.5149025917053223
		 164 -1.5149025917053223 165 -1.5149025917053223 166 -1.5149025917053223 167 -1.5149025917053223
		 168 -1.5149025917053223 169 -1.5149025917053223 170 -1.5149025917053223 171 -1.5149025917053223
		 172 -1.5149025917053223 173 -1.5149025917053223 174 -1.5149025917053223 175 -1.5149025917053223;
createNode animCurveTA -n "J_clavicle_R_rotateZ";
	rename -uid "47AED969-42E9-E99D-450E-828489C5524A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.8600000143051147 2 -1.8600000143051147
		 3 -1.8600000143051147 4 -1.8600000143051147 5 -1.9061996360539792 6 -2.0970345810534625
		 7 -2.374457260866349 8 -2.576050230026242 9 -2.5561183756440906 10 -2.2943622382273046
		 11 -1.9874019382179373 12 -1.8600000143051147 13 -1.8600000143051147 14 -1.8600000143051147
		 15 -1.8600000143051147 16 -1.8600000143051147 17 -1.8600000143051147 18 -1.8600000143051147
		 19 -1.8600000143051147 20 -1.8600000143051147 21 -1.8600000143051147 22 -1.8600000143051147
		 23 -1.8600000143051147 24 -1.8600000143051147 25 -1.8600000143051147 26 -1.8600000143051147
		 27 -1.8600000143051147 28 -1.8600000143051147 29 -1.8600000143051147 30 -1.8600000143051147
		 31 -1.8600000143051147 32 -1.8600000143051147 33 -1.8600000143051147 34 -1.8600000143051147
		 38 -1.8600000143051147 39 -1.8600000143051147 40 -1.8600000143051147 41 -1.8600000143051147
		 42 -1.8600000143051147 43 -1.8600000143051147 44 -1.8600000143051147 45 -1.8600000143051147
		 46 -1.8600000143051147 47 -1.8600000143051147 48 -1.8600000143051147 49 -1.8600000143051147
		 50 -1.8600000143051147 51 -1.8600000143051147 52 -1.8600000143051147 53 -1.8600000143051147
		 54 -1.9242968467421304 55 -2.2305423395803916 56 -2.5218908786773682 57 -2.4165752746189115
		 58 -2.1929562274736667 59 -1.9613251140135917 60 -1.8600000143051147 61 -1.8600000143051147
		 62 -1.8600000143051147 63 -1.8600000143051147 64 -1.8600000143051147 65 -1.8600000143051147
		 66 -1.8600000143051147 67 -1.8600000143051147 68 -1.8600000143051147 69 -1.8600000143051147
		 70 -1.8600000143051147 71 -1.8600000143051147 72 -1.8600000143051147 73 -1.8600000143051147
		 74 -1.8600000143051147 75 -1.8600000143051147 76 -1.8600000143051147 80 -1.8600000143051147
		 81 -1.8600000143051147 82 -1.8600000143051147 83 -1.8600000143051147 84 -1.8600000143051147
		 85 -1.8600000143051147 86 -1.8600000143051147 87 -1.8600000143051147 88 -2.0611782378369332
		 89 -3.4210467675869567 90 -5.4027267191531951 91 -6.4164667606353722 92 -5.6308339766902566
		 93 -4.1250401469880842 94 -2.6549834936133405 95 -1.912145091883235 96 -1.8600000143051147
		 97 -1.8600000143051147 98 -1.8600000143051147 99 -1.8600000143051147 100 -1.8600000143051147
		 101 -1.8600000143051147 102 -1.8600000143051147 103 -2.2848213412676497 104 -3.0243717521550715
		 105 -3.3949395013174843 106 -3.2572509125534985 107 -2.9580886672867996 108 -2.5689089365580249
		 109 -2.1924091868522217 110 -1.9227619601257016 111 -1.8600000143051147 112 -1.8600000143051147
		 113 -1.8600000143051147 114 -1.8600000143051147 115 -1.8600000143051147 116 -1.8600000143051147
		 117 -1.8600000143051147 118 -1.8600000143051147 119 -1.8600000143051147 120 -1.8600000143051147
		 121 -1.8600000143051147 122 -1.8600000143051147 123 -1.8600000143051147 127 -1.8600000143051147
		 128 -1.8600000143051147 129 -1.8600000143051147 130 -1.8600000143051147 131 -1.8600000143051147
		 132 -1.8600000143051147 133 -1.8600000143051147 134 -1.8600000143051147 135 -1.8600000143051147
		 136 -1.8600000143051147 137 -1.8600000143051147 138 -1.8600000143051147 139 -1.8600000143051147
		 140 -1.8600000143051147 141 -1.8600000143051147 142 -1.8600000143051147 143 -2.4599608918428295
		 144 -3.790268488825951 145 -5.208234215404298 146 -6.1574630844240312 147 -6.1204961621404488
		 148 -5.0086674654872807 149 -3.4746913086802151 150 -2.3111938908752347 151 -1.8600000143051147
		 152 -1.8600000143051147 153 -1.8600000143051147 154 -1.8600000143051147 155 -1.8600000143051147
		 156 -1.8600000143051147 157 -1.8600000143051147 158 -1.8600000143051147 159 -1.8600000143051147
		 160 -1.8600000143051147 161 -1.8600000143051147 162 -1.8600000143051147 163 -1.8600000143051147
		 164 -1.8600000143051147 165 -1.8600000143051147 166 -1.8600000143051147 167 -1.8600000143051147
		 168 -1.8600000143051147 169 -1.8600000143051147 170 -1.8600000143051147 171 -1.8600000143051147
		 172 -1.8600000143051147 173 -1.8600000143051147 174 -1.8600000143051147 175 -1.8600000143051147;
createNode animCurveTA -n "J_elbowCushion_L_rotateX";
	rename -uid "F161E17D-4BBD-89BE-255C-32AA207984D5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -35.133056640625 2 -36.149000781104682
		 3 -37.515352132281514 4 -38.720929817736582 5 -40.171515516910439 6 -42.135824951273989
		 7 -44.084093237396793 8 -45.414847473144505 9 -45.470042357472352 10 -42.838651380926542
		 11 -37.990320075125894 12 -35.583173028809696 13 -36.634625461919015 14 -38.082995824424579
		 15 -39.338665008544922 16 -39.403692452737225 17 -37.446962350494985 18 -36.199846687316892
		 19 -37.53973587323204 20 -39.575277537697836 21 -41.003397350488044 22 -41.264148270881094
		 23 -40.86552992645575 24 -40.715457916259766 25 -40.715457916259766 26 -40.715457916259766
		 27 -40.715457916259766 28 -40.715457916259766 29 -40.715457916259766 30 -40.715457916259766
		 31 -40.715457916259766 32 -40.715457916259766 33 -40.715457916259766 34 -40.715457916259766
		 38 -36.32916259765625 39 -31.184264026301243 40 -26.346506642691764 41 -21.83837661743167
		 42 -18.441122146924403 43 -18.474832004605428 44 -23.168858725622453 45 -29.439948229004656
		 46 -34.366490674886563 47 -37.416803131103528 48 -38.744055366243643 49 -38.695275078355046
		 50 -38.896759414173353 51 -40.131566897450668 52 -38.872550664720059 53 -35.236237792968737
		 54 -33.430066327257236 55 -35.135499905936548 56 -36.087467193603516 57 -39.12443258518104
		 58 -42.853677072168125 59 -45.804043221376347 60 -47.332915732714589 61 -48.133198841484237
		 62 -48.33649387377784 63 -46.972827235513776 64 -44.039327957289579 65 -41.331071648622036
		 66 -40.715457916259766 67 -40.715457916259766 68 -40.715457916259766 69 -40.715457916259766
		 70 -40.715457916259766 71 -40.715457916259766 72 -40.715457916259766 73 -40.715457916259766
		 74 -40.715457916259766 75 -40.715457916259766 76 -40.715457916259766 80 -45.351768493652344
		 81 -43.992856366376472 82 -41.496086209126894 83 -38.28966200504172 84 -36.405969157368148
		 85 -35.892672410527055 86 -35.730882307007199 87 -35.632071692797602 88 -35.982543493934223
		 89 -38.655819038235414 90 -40.914413192943677 91 -40.629200363159171 92 -39.297283690763976
		 93 -37.98459955087165 94 -36.662804894397041 95 -35.603251350641251 96 -37.385842511913388
		 97 -39.803107660157345 98 -39.589666621432002 99 -39.312525320948339 100 -40.402029566197172
		 101 -36.708472897325336 102 -30.925939559936527 103 -30.925939559936527 104 -30.925939559936527
		 105 -31.156361699773335 106 -34.251911281551628 107 -39.417866979251933 108 -43.268658852426384
		 109 -44.293049064740032 110 -43.501799691427337 111 -43.11932373046875 112 -43.11932373046875
		 113 -43.11932373046875 114 -43.11932373046875 115 -43.11932373046875 116 -43.11932373046875
		 117 -43.11932373046875 118 -43.11932373046875 119 -43.11932373046875 120 -43.11932373046875
		 121 -43.11932373046875 122 -43.11932373046875 123 -43.11932373046875 127 -25.826074600219727
		 128 -27.192834344348064 129 -29.252553911400462 130 -31.584037685803775 131 -33.821427224991282
		 132 -35.679290724585613 133 -36.964781443837559 134 -37.705976641285176 135 -38.011794250799682
		 136 -38.019337900706702 137 -38.170211904462505 138 -39.305471164169845 139 -41.604581928253225
		 140 -44.114873870849628 141 -45.941724495963925 142 -46.703881918826049 143 -45.773826107842609
		 144 -42.894835835940285 145 -38.622880700542844 146 -34.546646594665468 147 -32.634440260095658
		 148 -32.776077422978936 149 -33.166136118188206 150 -33.156138743609795 151 -33.56394203840469
		 152 -35.08589316017774 153 -36.087467193603516 154 -41.063111040060257 155 -45.893052874869966
		 156 -47.288487453032509 157 -47.487072611434115 158 -47.438456970064003 159 -46.948041018580085
		 160 -45.855876091791664 161 -44.427633970391994 162 -43.320932638096963 163 -43.11932373046875
		 164 -43.11932373046875 165 -43.11932373046875 166 -43.11932373046875 167 -43.11932373046875
		 168 -43.11932373046875 169 -43.11932373046875 170 -43.11932373046875 171 -43.11932373046875
		 172 -43.11932373046875 173 -43.11932373046875 174 -43.11932373046875 175 -43.11932373046875;
createNode animCurveTA -n "J_elbowCushion_L_rotateY";
	rename -uid "4C3B479F-4C7C-1DB5-A013-1985CB593BDA";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -20.913869857788086 2 -21.673314646091594
		 3 -22.723156601862062 4 -23.680879816785172 5 -24.881710349416259 6 -26.600766119190567
		 7 -28.453778535607707 8 -29.850999923706031 9 -29.911756242717217 10 -27.277542346385026
		 11 -23.101494918875122 12 -21.248364449058272 13 -22.043444638626955 14 -23.169719600589904
		 15 -24.181262969970703 16 -24.237837855879107 17 -22.67397129049105 18 -21.711320026397701
		 19 -22.743814944651632 20 -24.37943625564559 21 -25.58851551514903 22 -25.815171461300782
		 23 -25.467804288377565 24 -25.338340759277344 25 -25.338340759277344 26 -25.338340759277344
		 27 -25.338340759277344 28 -25.338340759277344 29 -25.338340759277344 30 -25.338340759277344
		 31 -25.338340759277344 32 -25.338340759277344 33 -25.338340759277344 34 -25.338340759277344
		 38 -21.808752059936523 39 -18.112504343073383 40 -14.921324614631773 41 -12.123171348571795
		 42 -10.098688123385152 43 -10.119349999418427 44 -12.942058098783331 45 -16.932794815115326
		 46 -20.363608137291294 47 -22.651797561645516 48 -23.697709874372102 49 -23.657631509868466
		 50 -23.820519125052893 51 -24.841707983939017 52 -23.824950055479171 53 -21.000449371337883
		 54 -19.682640777185675 55 -20.916675516186906 56 -21.625967025756836 57 -24.027244068773442
		 58 -27.300302471254881 59 -30.309714068879853 60 -32.199377230611788 61 -33.441920645655436
		 62 -33.796049533915351 63 -31.767676423077649 64 -28.426298745858443 65 -25.876892320087968
		 66 -25.338340759277344 67 -25.338340759277344 68 -25.338340759277344 69 -25.338340759277344
		 70 -25.338340759277344 71 -25.338340759277344 72 -25.338340759277344 73 -25.338340759277344
		 74 -25.338340759277344 75 -25.338340759277344 76 -25.338340759277344 80 -29.776718139648434
		 81 -28.364696628318338 82 -26.037091260535391 83 -23.342127877044021 84 -21.867911884761995
		 85 -21.479510034507634 86 -21.358148768329297 87 -21.284307513139684 88 -21.551921864904507
		 89 -23.647129173612107 90 -25.513924519995459 91 -25.265054607391352 92 -24.150075069995154
		 93 -23.093333339895537 94 -22.065080513153756 95 -21.263386036437392 96 -22.622229007028388
		 97 -24.565782481999623 98 -24.389742224776011 99 -24.16936730292699 100 -25.09497909746203
		 101 -22.128465473311358 102 -17.932449340820312 103 -17.932449340820312 104 -17.932449340820312
		 105 -18.091371148009689 106 -20.284322883435653 107 -24.265912698834946 108 -27.665971501747769
		 109 -28.661469738700763 110 -27.876162095043945 111 -27.507871627807617 112 -27.507871627807617
		 113 -27.507871627807617 114 -27.507871627807617 115 -27.507871627807617 116 -27.507871627807617
		 117 -27.507871627807617 118 -27.507871627807617 119 -27.507871627807617 120 -27.507871627807617
		 121 -27.507871627807617 122 -27.507871627807617 123 -27.507871627807617 127 -14.583928108215332
		 128 -15.457766947853282 129 -16.806452444580113 130 -18.385644295219631 131 -19.961503933720042
		 132 -21.322263876160765 133 -22.295945480323983 134 -22.871160905799087 135 -23.111653596780737
		 136 -23.117584044184003 137 -23.237483782585787 138 -24.161248175808424 139 -26.138089554650495
		 140 -28.508650024414081 141 -30.455108497358438 142 -31.359220848450025 143 -30.26915064995632
		 144 -27.345536901456253 145 -23.644009281327151 146 -20.499858050375558 147 -19.115273847276661
		 148 -19.215481264508504 149 -19.490640192776311 150 -19.483577419023124 151 -19.778892276836896
		 152 -20.880537103163142 153 -21.625967025756836 154 -25.708997514995627 155 -30.421853068802545
		 156 -32.129443765495914 157 -32.408827268543696 158 -32.339812820009634 159 -31.675485956121459
		 160 -30.346595236768536 161 -28.804155379290485 162 -27.700925824012881 163 -27.507871627807617
		 164 -27.507871627807617 165 -27.507871627807617 166 -27.507871627807617 167 -27.507871627807617
		 168 -27.507871627807617 169 -27.507871627807617 170 -27.507871627807617 171 -27.507871627807617
		 172 -27.507871627807617 173 -27.507871627807617 174 -27.507871627807617 175 -27.507871627807617;
createNode animCurveTA -n "J_elbowCushion_L_rotateZ";
	rename -uid "ABEA0C69-4885-67F9-E8D3-2F9D29562EA8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.2494802474975586 2 -4.7696788100028558
		 3 -5.5497184439569347 4 -6.3297806083580443 5 -7.416666864254859 6 -9.1900068696055488
		 7 -11.469231207903524 8 -13.535218887329055 9 -13.632532129002701 10 -10.047172575567
		 11 -5.8611114575546388 12 -4.4744496925047539 13 -5.0383540165169185 14 -5.904004898820598
		 15 -6.7583661079406738 16 -6.8155196789125698 17 -5.520606003002233 18 -4.7956704378128023
		 19 -5.5691696985108265 20 -6.942751459774315 21 -8.0973660505089473 22 -8.3272745993348174
		 23 -7.972967596078405 24 -7.8439068794250488 25 -7.8439068794250488 26 -7.8439068794250488
		 27 -7.8439068794250488 28 -7.8439068794250488 29 -7.8439068794250488 30 -7.8439068794250488
		 31 -7.8439068794250488 32 -7.8439068794250488 33 -7.8439068794250488 34 -7.8439068794250488
		 38 -4.8640022277832031 39 -2.6323334456488596 40 -1.2650738912565012 41 -0.41939159110188895
		 42 0.014738338574760403 43 0.0090131457693773086 44 -0.65226403333628968 45 -2.0672503327122973
		 46 -3.9193864510971594 47 -5.5061932373046947 48 -6.340032782565582 49 -6.3044860051979814
		 50 -6.4432892642872979 51 -7.3646960138447435 52 -6.498147568071766 53 -4.3279388570785482
		 54 -3.4914432667542559 55 -4.2534345442153825 56 -4.7343645095825195 57 -6.6713031755835974
		 58 -10.090828205849755 59 -14.352247122599101 60 -18.019285051928062 61 -21.283088496052539
		 62 -22.337779400468683 63 -17.229548801625199 64 -11.479304321012961 65 -8.3981047300142784
		 66 -7.8439068794250488 67 -7.8439068794250488 68 -7.8439068794250488 69 -7.8439068794250488
		 70 -7.8439068794250488 71 -7.8439068794250488 72 -7.8439068794250488 73 -7.8439068794250488
		 74 -7.8439068794250488 75 -7.8439068794250488 76 -7.8439068794250488 80 -13.40311336517334
		 81 -11.353025573824114 82 -8.5985624107761129 83 -6.061929432857192 84 -4.9082275463042615
		 85 -4.6322949115621785 86 -4.5483008814283776 87 -4.4977841539772196 88 -4.6930267021599255
		 89 -6.3419616869450834 90 -8.027882933636322 91 -7.7733669042587232 92 -6.7368440762324386
		 93 -5.8455694074503119 94 -5.0543512510805284 95 -4.48476226979008 96 -5.4718010442131169
		 97 -7.1061756403673257 98 -6.9484103327884128 99 -6.7694513304898161 100 -7.6594552932041076
		 101 -5.1579880757701249 102 -2.5352418422698975 103 -2.5352418422698975 104 -2.5352418422698975
		 105 -2.6177008586087984 106 -3.8772385112919934 107 -6.8785431125709513 108 -10.469625646196254
		 109 -11.746289447265417 110 -10.699851051825259 111 -10.236852645874023 112 -10.236852645874023
		 113 -10.236852645874023 114 -10.236852645874023 115 -10.236852645874023 116 -10.236852645874023
		 117 -10.236852645874023 118 -10.236852645874023 119 -10.236852645874023 120 -10.236852645874023
		 121 -10.236852645874023 122 -10.236852645874023 123 -10.236852645874023 127 -1.132769823074341
		 128 -1.4507360443703838 129 -2.0076485136846092 130 -2.7690138120290202 131 -3.6547745721257101
		 132 -4.5293773880775055 133 -5.2233858809381992 134 -5.662897266323065 135 -5.8534337128181857
		 136 -5.8581313095433369 137 -5.955842301237336 138 -6.7568755066494735 139 -8.7192992802177667
		 140 -11.603641220092793 141 -14.569897338162365 142 -16.2081362706463 143 -14.265835024527181
		 144 -10.155576347317119 145 -6.3887568140650481 146 -4.0153425568056278 147 -3.1581636567024547
		 148 -3.2153773797908647 149 -3.3708280121008962 150 -3.3668143918204052 151 -3.5495832642863174
		 152 -4.2306323282730833 153 -4.7343645095825195 154 -8.3814902761505987 155 -14.568772819969793
		 156 -17.834335539482069 157 -18.478797885366848 158 -18.31773988500095 159 -16.859554692494608
		 160 -14.357593789116887 161 -11.960205230834532 162 -10.476879343251786 163 -10.236852645874023
		 164 -10.236852645874023 165 -10.236852645874023 166 -10.236852645874023 167 -10.236852645874023
		 168 -10.236852645874023 169 -10.236852645874023 170 -10.236852645874023 171 -10.236852645874023
		 172 -10.236852645874023 173 -10.236852645874023 174 -10.236852645874023 175 -10.236852645874023;
createNode animCurveTA -n "J_elbowCushion_R_rotateX";
	rename -uid "F2396272-4587-DEDA-E035-43A0AEB2DFD8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -35.133056640625 2 -36.768854537029668
		 3 -39.718629033896462 4 -41.611723051826978 5 -41.831426169888495 6 -41.24876008204054
		 7 -39.321656971704428 8 -36.598823577880921 9 -35.581690791704219 10 -36.637553547173141
		 11 -38.359227490668403 12 -39.912103252177374 13 -42.519199598584905 14 -43.644516629004968
		 15 -43.11932373046875 16 -43.11932373046875 17 -43.11932373046875 18 -43.11932373046875
		 19 -43.11932373046875 20 -43.11932373046875 21 -43.11932373046875 22 -43.11932373046875
		 23 -43.11932373046875 24 -43.11932373046875 25 -43.11932373046875 26 -43.11932373046875
		 27 -43.11932373046875 28 -43.11932373046875 29 -43.11932373046875 30 -43.11932373046875
		 31 -43.11932373046875 32 -43.11932373046875 33 -43.11932373046875 34 -43.11932373046875
		 38 -35.133056640625 39 -34.563924256402615 40 -34.244281513525507 41 -34.063648529052735
		 42 -33.927194985707608 43 -34.275076229116515 44 -36.078169819922699 45 -38.751161097935238
		 46 -40.988764840773165 47 -42.433562622070319 48 -43.566271358509468 49 -43.795378628010653
		 50 -43.483728018488193 51 -43.081215138065566 52 -41.680223593964854 53 -39.821852416992186
		 54 -39.391929911581052 55 -41.208052993287893 56 -39.338665008544922 57 -40.237206195704793
		 58 -39.370823394587319 59 -34.422269510979632 60 -30.674156811208139 61 -32.120920995673394
		 62 -35.256757079591523 63 -38.719151283935659 64 -41.464233494291491 65 -42.866352783538865
		 66 -43.11932373046875 67 -43.11932373046875 68 -43.11932373046875 69 -43.11932373046875
		 70 -43.11932373046875 71 -43.11932373046875 72 -43.11932373046875 73 -43.11932373046875
		 74 -43.11932373046875 75 -43.11932373046875 76 -43.11932373046875 80 -45.351768493652344
		 81 -44.894636690092725 82 -43.844166203430724 83 -42.548125265114969 84 -42.135127326640955
		 85 -43.062709353112865 86 -44.524216157473674 87 -45.622589132347883 88 -45.464082304737197
		 89 -42.361013683795925 90 -36.49276117446788 91 -32.836685752868668 92 -35.999456005051023
		 93 -40.939823177235404 94 -44.45987251185236 95 -45.773483352787629 96 -45.504932389470191
		 97 -44.640907225154685 98 -43.820588899696766 99 -43.581601703475108 100 -43.927639046364099
		 101 -43.627614055361072 102 -43.11932373046875 103 -45.56011769573054 104 -47.25939504045045
		 105 -47.237757148548049 106 -47.308587617976322 107 -47.194849370153591 108 -46.454949989737294
		 109 -45.024633809342674 110 -43.530369398454432 111 -43.11932373046875 112 -43.11932373046875
		 113 -43.11932373046875 114 -43.11932373046875 115 -43.11932373046875 116 -43.11932373046875
		 117 -43.11932373046875 118 -43.11932373046875 119 -43.11932373046875 120 -43.11932373046875
		 121 -43.11932373046875 122 -43.11932373046875 123 -43.11932373046875 127 -35.133056640625
		 128 -33.141616392233026 129 -31.531805511606002 130 -30.339099091818557 131 -29.564599828079444
		 132 -29.181054405194569 133 -29.51307398521983 134 -31.534105008495104 135 -34.550004214272221
		 136 -37.110088821002471 137 -38.5479359223648 138 -38.892745971679688 139 -38.892745971679688
		 140 -38.892745971679688 141 -38.892745971679688 142 -38.892745971679688 143 -39.206507701056353
		 144 -38.111778682098993 145 -34.224057129319867 146 -29.939822749758239 147 -29.176076075959372
		 148 -32.251071057728431 149 -36.797677297884185 150 -41.05338117512396 151 -43.834189979301826
		 152 -44.129374150785452 153 -40.715457916259766 154 -42.357795921925806 155 -43.37987355495634
		 156 -43.11932373046875 157 -43.11932373046875 158 -43.11932373046875 159 -43.11932373046875
		 160 -43.11932373046875 161 -43.11932373046875 162 -43.11932373046875 163 -43.11932373046875
		 164 -43.11932373046875 165 -43.11932373046875 166 -43.11932373046875 167 -43.11932373046875
		 168 -43.11932373046875 169 -43.11932373046875 170 -43.11932373046875 171 -43.11932373046875
		 172 -43.11932373046875 173 -43.11932373046875 174 -43.11932373046875 175 -43.11932373046875;
createNode animCurveTA -n "J_elbowCushion_R_rotateY";
	rename -uid "FB0C2E6A-4E11-A240-D3B1-C494986AAFAD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 20.913869857788086 2 22.148847444495384
		 3 24.504945745263846 4 26.123449414825778 5 26.318757253215423 6 25.802394179616677
		 7 24.172437843107069 8 22.019693405151415 9 21.246746525480631 10 22.045648199102516
		 11 23.388477745713029 12 24.664426090381621 13 26.949082103150271 14 28.015195722453452
		 15 27.507871627807617 16 27.507871627807617 17 27.507871627807617 18 27.507871627807617
		 19 27.507871627807617 20 27.507871627807617 21 27.507871627807617 22 27.507871627807617
		 23 27.507871627807617 24 27.507871627807617 25 27.507871627807617 26 27.507871627807617
		 27 27.507871627807617 28 27.507871627807617 29 27.507871627807617 30 27.507871627807617
		 31 27.507871627807617 32 27.507871627807617 33 27.507871627807617 34 27.507871627807617
		 38 20.913869857788086 39 20.496221175510055 40 20.263798474957337 41 20.133117179870606
		 42 20.034714913050337 43 20.287148832113544 44 21.624669397376849 45 23.703542257399757
		 46 25.578871971942934 47 26.871834487915045 48 27.942060912998368 49 28.162716688681623
		 50 27.857905072552807 51 27.47481788521397 52 26.193642937575866 53 24.584592247009276
		 54 24.239232516528816 55 25.773124662000349 56 24.181262969970703 57 24.930780189570928
		 58 24.225837488417781 59 20.420999585560448 60 17.761259808554936 61 18.76081114545163
		 62 21.0065970516529 63 23.690571328768954 64 25.996576864622071 65 27.269340338269064
		 66 27.507871627807617 67 27.507871627807617 68 27.507871627807617 69 27.507871627807617
		 70 27.507871627807617 71 27.507871627807617 72 27.507871627807617 73 27.507871627807617
		 74 27.507871627807617 75 27.507871627807617 76 27.507871627807617 80 29.776718139648434
		 81 29.286027381276593 82 28.215990583385747 83 26.974257409969962 84 26.593688205394614
		 85 27.461465711275746 86 28.905273555610449 87 30.077067193498412 88 29.917495064823811
		 89 26.880446760693374 90 21.976211000210515 91 19.258897018432627 92 21.592871589978543
		 93 25.590875304914604 94 28.865039477641897 95 30.250018312330141 96 29.946363316076955
		 97 29.021047029041103 98 28.188282912461933 99 27.95410678941375 100 28.294015441362554
		 101 27.99875048728217 102 27.507871627807617 103 30.056192496027247 104 32.095014478665632
		 105 32.058937594477015 106 32.156654486349652 107 32.002153308498613 108 31.055641366258769
		 109 29.431946397755421 110 27.904514699202835 111 27.507871627807617 112 27.507871627807617
		 113 27.507871627807617 114 27.507871627807617 115 27.507871627807617 116 27.507871627807617
		 117 27.507871627807617 118 27.507871627807617 119 27.507871627807617 120 27.507871627807617
		 121 27.507871627807617 122 27.507871627807617 123 27.507871627807617 127 20.913869857788086
		 128 19.473359747614246 129 18.348011364817634 130 17.534206412102101 131 17.013932683229445
		 132 16.758526211305544 133 16.981002424626947 134 18.358806996922922 135 20.497199045541347
		 136 22.411114540236376 137 23.539000483289055 138 23.817197799682621 139 23.817197799682621
		 140 23.817197799682621 141 23.817197799682621 142 23.817197799682621 143 24.073084284782411
		 144 23.207228613396147 145 20.284821337941576 146 17.274350158416485 147 16.759727603570138
		 148 18.877489852978307 149 22.224328256560888 150 25.691020260509219 151 28.210536877262342
		 152 28.548325445841758 153 25.338340759277344 154 26.806377835080752 155 27.757600167436657
		 156 27.507871627807617 157 27.507871627807617 158 27.507871627807617 159 27.507871627807617
		 160 27.507871627807617 161 27.507871627807617 162 27.507871627807617 163 27.507871627807617
		 164 27.507871627807617 165 27.507871627807617 166 27.507871627807617 167 27.507871627807617
		 168 27.507871627807617 169 27.507871627807617 170 27.507871627807617 171 27.507871627807617
		 172 27.507871627807617 173 27.507871627807617 174 27.507871627807617 175 27.507871627807617;
createNode animCurveTA -n "J_elbowCushion_R_rotateZ";
	rename -uid "0F3F60A1-44DB-496C-EE50-4499DBC42ACD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.2494802474975586 2 5.1217255344261199
		 3 7.0720331431153491 4 8.6542966217313619 5 8.8624881652913903 6 8.3157302550758843
		 7 6.7615722750291765 8 5.0284625320434913 9 4.4722686175410038 10 5.0397809038938792
		 11 6.0805544197356678 12 7.2151517436699359 13 9.5800937220028981 14 10.878558912325884
		 15 10.236852645874023 16 10.236852645874023 17 10.236852645874023 18 10.236852645874023
		 19 10.236852645874023 20 10.236852645874023 21 10.236852645874023 22 10.236852645874023
		 23 10.236852645874023 24 10.236852645874023 25 10.236852645874023 26 10.236852645874023
		 27 10.236852645874023 28 10.236852645874023 29 10.236852645874023 30 10.236852645874023
		 31 10.236852645874023 32 10.236852645874023 33 10.236852645874023 34 10.236852645874023
		 38 4.2494802474975586 39 3.9795433464976804 40 3.8337399698751278 41 3.7531283378601081
		 42 3.6930837752421715 43 3.8503644997163162 44 4.7453346152370592 45 6.3451364445588814
		 46 8.0947916661075112 47 9.4948942565918042 48 10.792139732066484 49 11.069631768199862
		 50 10.674742500884186 51 10.203891384414264 52 8.7502876290723446 53 7.1304955291748024
		 54 6.8422369913114371 55 8.2996995911914926 56 6.7583661079406738 57 7.4489055640223096
		 58 6.8381280838430039 59 3.9917666307578679 60 2.4514183744348212 61 2.9736813398040205
		 62 4.3134413856097487 63 6.3624779884043008 64 8.5284998900488826 65 9.9492336057826023
		 66 10.236852645874023 67 10.236852645874023 68 10.236852645874023 69 10.236852645874023
		 70 10.236852645874023 71 10.236852645874023 72 10.236852645874023 73 10.236852645874023
		 74 10.236852645874023 75 10.236852645874023 76 10.236852645874023 80 13.40311336517334
		 81 12.65009056211855 82 11.15236838628565 83 9.6051775009615863 84 9.1672708492798058
		 85 10.197897401920804 86 12.108331501329831 87 13.890060911713807 88 13.673937616336922
		 89 9.6877542031145811 90 5.0800476800263619 91 3.2412998318672241 92 4.7825467019950887
		 93 8.2319670629827222 94 12.115670855832356 95 14.185783414384527 96 13.677504695783671
		 97 12.262482140035848 98 11.105026636593193 99 10.8005685460097 100 11.244604160295053
		 101 10.857466071219681 102 10.236852645874023 103 13.994281554387507 104 17.773739471641534
		 105 17.674332195666373 106 17.893899155684881 107 17.553799804703715 108 15.636086267735278
		 109 12.890552809144367 110 10.737630227306283 111 10.236852645874023 112 10.236852645874023
		 113 10.236852645874023 114 10.236852645874023 115 10.236852645874023 116 10.236852645874023
		 117 10.236852645874023 118 10.236852645874023 119 10.236852645874023 120 10.236852645874023
		 121 10.236852645874023 122 10.236852645874023 123 10.236852645874023 127 4.2494802474975586
		 128 3.3611025517498159 129 2.7461593445445258 130 2.3417688727475192 131 2.0997956824526183
		 132 1.9855670995235859 133 2.0878957479682856 134 2.7705449016207773 135 4.0030327179349889
		 136 5.316299995269123 137 6.2044505366044369 138 6.4402875900268555 139 6.4402875900268555
		 140 6.4402875900268555 141 6.4402875900268555 142 6.4402875900268555 143 6.6632374419484863
		 144 5.9653740348856976 145 3.9197195998908851 146 2.237915254213215 147 1.9953012318208725
		 148 3.0902647394635507 149 5.2921997508838885 150 8.3414689517994773 151 11.157016133842415
		 152 11.713336655035707 153 7.8439068794250488 154 9.4299693634923791 155 10.547914084771854
		 156 10.236852645874023 157 10.236852645874023 158 10.236852645874023 159 10.236852645874023
		 160 10.236852645874023 161 10.236852645874023 162 10.236852645874023 163 10.236852645874023
		 164 10.236852645874023 165 10.236852645874023 166 10.236852645874023 167 10.236852645874023
		 168 10.236852645874023 169 10.236852645874023 170 10.236852645874023 171 10.236852645874023
		 172 10.236852645874023 173 10.236852645874023 174 10.236852645874023 175 10.236852645874023;
createNode animCurveTA -n "J_elbow_L_rotateX";
	rename -uid "8BD6EC93-4E68-5CAE-9EDB-0089E0F4BA5C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -76.817398071289062 2 -79.882178239727196
		 3 -84.566032987854499 4 -89.316219593004178 5 -95.163080760081868 6 -102.97620117827125
		 7 -111.23788289328765 8 -117.47083404541004 9 -117.4396886439141 10 -105.71577066781528
		 11 -88.508616312067645 12 -80.367278849638879 13 -82.069672384813956 14 -85.382612885581025
		 15 -88.848609924316406 16 -89.245646325853158 17 -83.961769414858381 18 -81.223514297485337
		 19 -85.993225146660279 20 -93.117163749269679 21 -98.677797542662788 22 -100.34415617882911
		 23 -99.533098714686702 24 -99.219757080078125 25 -99.038834942435855 26 -98.517890409435054
		 27 -97.719757080078125 28 -96.740701613078912 29 -95.698812547077338 30 -94.719757080078125
		 31 -93.921623750721196 32 -93.400679217720395 33 -93.219757080078125 34 -93.219757080078125
		 38 -80.079170227050781 39 -66.875932658272419 40 -55.918497922457881 41 -46.615935668945383
		 42 -40.239682149916632 43 -41.356092735324225 44 -52.574139823498498 45 -67.749681251296522
		 46 -80.647140242697503 47 -89.179392395019562 48 -92.863166174351107 49 -92.192173756740047
		 50 -92.000655290240459 51 -94.855726761168967 52 -90.023579902678264 53 -78.638916931152323
		 54 -73.060099578360024 55 -77.0092703352678 56 -79.411346435546875 57 -88.466188139067157
		 58 -101.5784312399884 59 -114.92792337257696 60 -124.85687036165641 61 -132.86513225112506
		 62 -135.9934108775262 63 -125.62638091996446 64 -111.10876444246979 65 -101.24765617485025
		 66 -99.17884099028629 67 -98.858178333697595 68 -98.251601794955349 69 -97.424843354037037
		 70 -96.467495116495115 71 -95.483300618655733 72 -94.57891260571084 73 -93.852335551888942
		 74 -93.382305354976225 75 -93.219757080078125 76 -93.219757080078125 80 -111.13135528564453
		 81 -105.29249891801977 82 -96.405681536636152 83 -86.768393904820783 84 -82.050017623868939
		 85 -81.450026560523582 86 -81.861329979757357 87 -82.411569649890978 88 -84.10997154362164
		 89 -92.404910263800573 90 -99.774897537073542 91 -98.941708755493153 92 -94.613983903960474
		 93 -90.328265692000002 94 -85.983984801832293 95 -82.335833661488138 96 -86.491995112432363
		 97 -92.865796959831314 98 -91.386239125563179 99 -89.853393461667025 100 -92.804285778746888
		 101 -81.392504695667782 102 -66.046722412109375 103 -66.193552863223914 104 -66.619671428984546
		 105 -67.855638119784146 106 -76.614301437000833 107 -92.195667699486265 108 -106.27555750533594
		 109 -111.15005466461281 110 -108.59290524375767 111 -107.53448973931515 112 -107.68132019042969
		 113 -107.53448973931515 114 -107.10837117355453 115 -106.4446759473071 116 -105.60837117355453
		 117 -104.68132019042969 118 -103.75426920730484 119 -102.91796443355227 120 -102.25426920730484
		 121 -101.82815064154423 122 -101.6813201904297 123 -101.6813201904297 127 -54.004249572753906
		 128 -57.235895191465872 129 -62.341246485707444 130 -68.433059834950853 131 -74.661801306040459
		 132 -80.242002537314221 133 -84.503551708901938 134 -87.342438433573292 135 -88.932478845006997
		 136 -89.594755096058947 137 -90.580147178850666 138 -94.440324649787698 139 -102.24598126140832
		 140 -111.81877606201179 141 -120.10237832961968 142 -124.02024182769163 143 -118.61218628198898
		 144 -105.83401870813829 145 -90.958931056448733 146 -78.685859311633251 147 -72.945876497018176
		 148 -72.605431302689155 149 -72.958065999806649 150 -72.391235634311045 151 -73.050129561567587
		 152 -76.784520914214923 153 -79.411346435546875 154 -94.896436973368196 155 -114.62021001487113
		 156 -123.32650934687145 157 -125.56051902739848 158 -126.06941034848279 159 -123.58484303388317
		 160 -118.17215670387768 161 -112.19456023940664 162 -108.15995014811323 163 -107.64781266910508
		 164 -107.64781266910508 165 -107.38422679413695 166 -106.88047580591916 167 -106.1813201904297
		 168 -105.34888299229863 169 -104.45712990967041 170 -103.5852971173305 171 -102.81085078485349
		 172 -102.2026038674817 173 -101.81460177307126 174 -101.6813201904297 175 -101.6813201904297;
createNode animCurveTA -n "J_elbow_L_rotateY";
	rename -uid "DC414597-46B9-BCA8-0FAD-4BAF04C14B11";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -39.97381591796875 2 -41.414049910980026
		 3 -43.418232835322065 4 -45.264145690608224 5 -47.61193727122361 6 -51.051723785570573
		 7 -54.917711544682334 8 -58.006583587646425 9 -58.144975833057586 10 -52.477325983235552
		 11 -44.149120768316699 12 -40.607342107850698 13 -42.119185646193444 14 -44.276336545710642
		 15 -46.234554290771484 16 -46.347012941564763 17 -43.32633239874545 18 -41.486086921691886
		 19 -43.458646770866494 20 -46.623589115379623 21 -49.007727233106557 22 -49.459529017907414
		 23 -48.766389979797154 24 -48.509185791015632 25 -48.509185791015632 26 -48.509185791015632
		 27 -48.509185791015632 28 -48.509185791015632 29 -48.509185791015632 30 -48.509185791015632
		 31 -48.509185791015632 32 -48.509185791015632 33 -48.509185791015632 34 -48.509185791015632
		 38 -41.671161651611328 39 -34.706382586185626 40 -28.733329220768333 41 -23.47718341827396
		 42 -19.649668822606483 43 -19.688447958899108 44 -25.016557969148529 45 -32.498195760713855
		 46 -38.938617624701259 47 -43.284435882568374 48 -45.295526080695971 49 -45.217444672234201
		 50 -45.53311352284755 51 -47.528296088281941 52 -45.555939140734992 53 -40.141128463745105
		 54 -37.653382042826465 55 -39.979516060362016 56 -41.323642730712891 57 -45.950967574804039
		 58 -52.529652030256976 59 -59.098294372217921 60 -63.794448085201012 61 -67.449589831605294
		 62 -68.57928285716828 63 -62.754325428198705 64 -54.884079551112933 65 -49.585745332314019
		 66 -48.509185791015632 67 -48.509185791015632 68 -48.509185791015632 69 -48.509185791015632
		 70 -48.509185791015632 71 -48.509185791015632 72 -48.509185791015632 73 -48.509185791015632
		 74 -48.509185791015632 75 -48.509185791015632 76 -48.509185791015632 80 -57.829925537109375
		 81 -54.728297748792706 82 -49.919237966775924 83 -44.613256356213348 84 -41.7841276947333
		 85 -41.045566237851872 86 -40.815257408059374 87 -40.675245926136881 88 -41.18524444405886
		 89 -45.210736552082764 90 -48.861304758777464 91 -48.364497756957995 92 -46.175695798080795
		 93 -44.130104088056676 94 -42.160434079171843 95 -40.635831381393949 96 -43.224939822582954
		 97 -46.986043938000996 98 -46.642462231370047 99 -46.218613868194296 100 -48.04516622241664
		 101 -42.291349740482637 102 -34.369033813476562 103 -34.369033813476562 104 -34.369033813476562
		 105 -34.66682906260295 106 -38.789421999522609 107 -46.415153138965188 108 -53.25955588223821
		 109 -55.360930679528892 110 -53.684882396912109 111 -52.912368774414062 112 -52.912368774414062
		 113 -52.912368774414062 114 -52.912368774414062 115 -52.912368774414062 116 -52.912368774414062
		 117 -52.912368774414062 118 -52.912368774414062 119 -52.912368774414062 120 -52.912368774414062
		 121 -52.912368774414062 122 -52.912368774414062 123 -52.912368774414062 127 -28.102437973022461
		 128 -29.738739214575947 129 -32.261979204922262 130 -35.218215395504053 131 -38.177797592914033
		 132 -40.748351104337289 133 -42.600542754299802 134 -43.701482724351955 135 -44.163491671912524
		 136 -44.174883023398259 137 -44.405959997688015 138 -46.200910616931587 139 -50.129320720263983
		 140 -55.065396087646519 141 -59.421335931894575 142 -61.593545003770927 143 -58.99312051595966
		 144 -52.625383789315705 145 -45.218002997917431 146 -39.196820398680998 147 -36.586226288905763
		 148 -36.774477333672209 149 -37.291215724078974 150 -37.277949279405625 151 -37.834610254842403
		 152 -39.9113464535045 153 -41.323642730712891 154 -49.312333158327704 155 -59.374175095577428
		 156 -63.58819783112304 157 -64.34771055674554 158 -64.158849540037352 159 -62.401896508372538
		 160 -59.152094546353759 161 -55.677683410766171 162 -53.316035104329885 163 -52.912368774414062
		 164 -52.912368774414062 165 -52.912368774414062 166 -52.912368774414062 167 -52.912368774414062
		 168 -52.912368774414062 169 -52.912368774414062 170 -52.912368774414062 171 -52.912368774414062
		 172 -52.912368774414062 173 -52.912368774414062 174 -52.912368774414062 175 -52.912368774414062;
createNode animCurveTA -n "J_elbow_L_rotateZ";
	rename -uid "F26EFE0C-416B-7D1B-2D37-5BB2AE5EE625";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 6.9480905532836914 2 7.1984259955347811
		 3 7.5467847125055929 4 7.8676341682238711 5 8.2757180287923173 6 8.8736078371320239
		 7 9.5455795387248514 8 10.082474555969227 9 10.106529306810737 10 9.1214006973440007
		 11 7.6738256141543308 12 7.0582076222860115 13 7.3209901459728091 14 7.6959376719800758
		 15 8.0363063812255859 16 8.0558539745807529 17 7.5308112452614004 18 7.2109470510482776
		 19 7.5538097643839963 20 8.1039279989101463 21 8.5183290465757899 22 8.5968597074094255
		 23 8.4763801442522571 24 8.4316749572753906 25 8.4316749572753906 26 8.4316749572753906
		 27 8.4316749572753906 28 8.4316749572753906 29 8.4316749572753906 30 8.4316749572753906
		 31 8.4316749572753906 32 8.4316749572753906 33 8.4316749572753906 34 8.4316749572753906
		 38 7.2431159019470224 39 6.0325262058239408 40 4.9943131213001291 41 4.0807108640670835
		 42 3.4154274649222822 43 3.4221679392274398 44 4.348278718312593 45 5.6487075811113474
		 46 6.7681561307132609 47 7.5235291862487816 48 7.8730887259950464 49 7.8595170045713978
		 50 7.9143853188185567 51 8.2611801331931236 52 7.9183529894660065 53 6.9771720504760726
		 54 6.5447615508449362 55 6.9490813409746846 56 7.1827116012573233 57 7.9870148375460133
		 58 9.1304958124306452 59 10.272230850823059 60 11.088498255127135 61 11.723820941934788
		 62 11.920179229329232 63 10.907708174301639 64 9.5397330054580021 65 8.6187979750487234
		 66 8.4316749572753906 67 8.4316749572753906 68 8.4316749572753906 69 8.4316749572753906
		 70 8.4316749572753906 71 8.4316749572753906 72 8.4316749572753906 73 8.4316749572753906
		 74 8.4316749572753906 75 8.4316749572753906 76 8.4316749572753906 80 10.05176830291748
		 81 9.5126557284573252 82 8.6767639335266207 83 7.7544996942265483 84 7.2627515068784065
		 85 7.1343775468602466 86 7.094345861521302 87 7.0700101312325927 88 7.1586559156445002
		 89 7.8583513092952115 90 8.4928783958319158 91 8.4065251827239962 92 8.0260763717530956
		 93 7.6705199527797276 94 7.3281598044451384 95 7.0631595283302744 96 7.5131875799991619
		 97 8.1669278921115982 98 8.1072075309798013 99 8.0335362219469779 100 8.3510201161025339
		 101 7.3509145549365673 102 5.9738888740539551 103 5.9738888740539551 104 5.9738888740539551
		 105 6.0256504940652107 106 6.7422235168984939 107 8.0676982114477269 108 9.2573647211064287
		 109 9.6226170192283842 110 9.3312932807880227 111 9.1970186233520508 112 9.1970186233520508
		 113 9.1970186233520508 114 9.1970186233520508 115 9.1970186233520508 116 9.1970186233520508
		 117 9.1970186233520508 118 9.1970186233520508 119 9.1970186233520508 120 9.1970186233520508
		 121 9.1970186233520508 122 9.1970186233520508 123 9.1970186233520508 127 4.8846540451049805
		 128 5.1690694981278078 129 5.6076495396283956 130 6.1214904733954949 131 6.6359131832362053
		 132 7.0827169071950777 133 7.4046575962706527 134 7.5960186425423135 135 7.6763230990925617
		 136 7.6783031446763452 137 7.7184676238195005 138 8.0304590819009931 139 8.7132797190121405
		 140 9.5712488021850639 141 10.328381170005594 142 10.705945913129103 143 10.253950151205073
		 144 9.1471358524618029 145 7.8596142344264024 146 6.8130359438627304 147 6.3592725283248077
		 148 6.3919937707575025 149 6.4818115743143219 150 6.4795055513424531 151 6.5762618370883308
		 152 6.9372319504095588 153 7.1827116012573233 154 8.5712745553887757 155 10.32018385694948
		 156 11.052648611562185 157 11.184664924729438 158 11.151836544064031 159 10.846450465319508
		 160 10.281582571677616 161 9.6776745247232672 162 9.2671821552344706 163 9.1970186233520508
		 164 9.1970186233520508 165 9.1970186233520508 166 9.1970186233520508 167 9.1970186233520508
		 168 9.1970186233520508 169 9.1970186233520508 170 9.1970186233520508 171 9.1970186233520508
		 172 9.1970186233520508 173 9.1970186233520508 174 9.1970186233520508 175 9.1970186233520508;
createNode animCurveTA -n "J_elbow_R_rotateX";
	rename -uid "46E83A67-40DF-A449-4F97-DB82E5AE1068";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -76.817398071289062 2 -80.883857498824298
		 3 -88.384024782248716 4 -92.738988108900486 5 -91.491995429577969 6 -87.692457499446206
		 7 -80.267493443664279 8 -71.856129028320495 9 -69.47416800538204 10 -73.64223373729078
		 11 -80.393334633162766 12 -87.178443286392593 13 -97.775145753169284 14 -103.2841863519384
		 15 -101.6813201904297 16 -101.40993698396628 17 -100.62852018446509 18 -99.431320190429702
		 19 -97.962736989930875 20 -96.3999033909285 21 -94.931320190429702 22 -93.734120196394286
		 23 -92.952703396893099 24 -92.681320190429702 25 -92.952703396893099 26 -93.734120196394286
		 27 -94.931320190429702 28 -96.3999033909285 29 -97.962736989930875 30 -99.431320190429702
		 31 -100.62852018446509 32 -101.40993698396628 33 -101.6813201904297 34 -101.6813201904297
		 38 -76.817398071289062 39 -75.029698409886365 40 -73.405828791073446 41 -71.735353088378915
		 42 -69.910579056377827 43 -69.262422429407778 44 -72.661122327441333 45 -79.118598833674284
		 46 -85.417704716100388 47 -90.168079223632844 48 -94.711520164021309 49 -96.382435153740531
		 50 -96.340249600274191 51 -96.274156486506683 52 -92.806523561096157 53 -88.117996673583988
		 54 -88.034185335114046 55 -94.624233456710499 56 -88.848609924316406 57 -91.42786972395028
		 58 -88.091457423408386 59 -73.011270145265229 60 -62.035564659427351 61 -64.159466449997694
		 62 -70.847687333132839 63 -79.486335950055278 64 -87.295954247377452 65 -91.792186165888722
		 66 -92.742694325117441 67 -93.223688310000483 68 -94.133553118113852 69 -95.373690779491326
		 70 -96.809713135804202 71 -98.286004882563276 72 -99.642586901980607 73 -100.73245248271346
		 74 -101.43749777808254 75 -101.6813201904297 76 -101.6813201904297 80 -111.13135528564453
		 81 -108.83650738392376 82 -103.84462873049094 83 -98.011836365974375 84 -95.435770257933584
		 85 -97.651818051614399 86 -102.28264748367924 87 -106.08296961697754 88 -104.34945921380292
		 89 -91.072624942089419 90 -71.921882661997785 91 -61.826320648193395 92 -70.504031757753893
		 93 -85.997996701069226 94 -99.870781955074634 95 -106.86054680867096 96 -106.73630999048345
		 97 -104.03818960323831 98 -101.80509371675437 99 -101.92941447934858 100 -104.15374815300775
		 101 -103.48086819042142 102 -101.6813201904297 103 -112.29639372357674 104 -121.18158717617818
		 105 -119.97708086369138 106 -119.22559208892436 107 -117.04870380613106 108 -111.0468858965388
		 109 -102.51922197265216 110 -95.141569078551342 111 -92.901565867101496 112 -92.681320190429702
		 113 -92.901565867101496 114 -93.540743715742423 115 -94.536286555113563 116 -95.790743715742423
		 117 -97.181320190429702 118 -98.571896665116952 119 -99.826353825745812 120 -100.82189666511695
		 121 -101.46107451375788 122 -101.6813201904297 123 -101.6813201904297 127 -76.817398071289062
		 128 -71.46915431050752 129 -67.027040412136415 130 -63.482485368149163 131 -60.799734250770463
		 132 -58.921000499394431 133 -58.667585027394161 134 -62.54151305272358 135 -69.215535120120776
		 136 -75.234461706181591 137 -78.58454465017563 138 -79.003629952431652 139 -78.61894388945386
		 140 -78.488182067871094 141 -78.61894388945386 142 -79.003629952431652 143 -80.575701285547666
		 144 -78.18329115597156 145 -68.458257994791424 146 -58.638178136761155 147 -57.87218751693532
		 148 -66.557577208691015 149 -79.716058522866419 150 -93.546710568476357 151 -104.03319189888673
		 152 -105.89922471241259 153 -93.219757080078125 154 -98.719115805240648 155 -101.90336145352248
		 156 -99.987024298793983 157 -98.825354800078472 158 -97.517605611568598 159 -96.179975987626278
		 160 -94.931320190429702 161 -93.882586767195477 162 -93.126960284868815 163 -92.731581472416607
		 164 -92.731581472416607 165 -93.126960284868815 166 -93.882586767195477 167 -94.931320190429702
		 168 -96.179975987626278 169 -97.517605611568598 170 -98.825354800078458 171 -99.987024298793983
		 172 -100.89939467485166 173 -101.48139781646732 174 -101.6813201904297 175 -101.6813201904297;
createNode animCurveTA -n "J_elbow_R_rotateY";
	rename -uid "C99B9FD6-4A12-0D54-B2B6-C7BDCAEE7D68";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 39.97381591796875 2 42.321802210697527
		 3 46.874462929881474 4 50.079616298281444 5 50.472863317496106 6 49.434625518832938
		 7 46.220629084123296 8 42.075469299316502 9 40.60405927406525 10 42.123246077724069
		 11 44.697402092064337 12 47.186053653415442 13 51.761364208357762 14 53.978356943811697
		 15 52.912368774414062 16 52.912368774414062 17 52.912368774414062 18 52.912368774414062
		 19 52.912368774414062 20 52.912368774414062 21 52.912368774414062 22 52.912368774414062
		 23 52.912368774414062 24 52.912368774414062 25 52.912368774414062 26 52.912368774414062
		 27 52.912368774414062 28 52.912368774414062 29 52.912368774414062 30 52.912368774414062
		 31 52.912368774414062 32 52.912368774414062 33 52.912368774414062 34 52.912368774414062
		 38 39.97381591796875 39 39.184768115773494 40 38.746374984222193 41 38.500092620849607
		 42 38.314741024017337 43 38.790715667456965 44 41.323525289613407 45 45.306825255517197
		 46 48.991344988149848 47 51.604540710449228 48 53.82761014756381 49 54.290486507376848
		 50 53.645540376663185 51 52.846933081038138 52 50.229206673550749 53 47.025203247070309
		 54 46.3585992169413 55 49.381262750995489 56 46.234554290771484 57 47.703615733568363
		 58 46.33431752487116 59 39.054111980954104 60 34.048564397049589 61 35.922011360869163
		 62 40.149664263829038 63 45.290329747774216 64 49.827726856153824 65 52.417749323771936
		 66 52.912368774414062 67 52.912368774414062 68 52.912368774414062 69 52.912368774414062
		 70 52.912368774414062 71 52.912368774414062 72 52.912368774414062 73 52.912368774414062
		 74 52.912368774414062 75 52.912368774414062 76 52.912368774414062 80 57.829925537109375
		 81 56.730601036167464 82 54.409832977328989 83 51.811071119859911 84 51.031255701181834
		 85 52.823945774779048 86 55.900228721811651 87 58.517330965119953 88 58.175962926211
		 89 51.703511185266535 90 42.014830420026847 91 36.856212615966818 92 41.277019682809616
		 93 49.062805158615006 94 55.845373299455986 95 58.921962029821998 96 58.217799422643637
		 97 56.147253049555268 98 54.345694270863824 99 53.849678744465294 100 54.570691466834269
		 101 53.943663001514643 102 52.912368774414062 103 58.550793926453061 104 63.507036005730534
		 105 63.398297424608344 106 63.660024738924847 107 63.250852507237667 108 60.851276885298645
		 109 57.06648608107794 110 53.745401356898228 111 52.912368774414062 112 52.912368774414062
		 113 52.912368774414062 114 52.912368774414062 115 52.912368774414062 116 52.912368774414062
		 117 52.912368774414062 118 52.912368774414062 119 52.912368774414062 120 52.912368774414062
		 121 52.912368774414062 122 52.912368774414062 123 52.912368774414062 127 39.97381591796875
		 128 37.2587734167723 129 35.147392889115295 130 33.623578068228824 131 32.650090155598257
		 132 32.172301281740886 133 32.588544866560284 134 35.168955885906612 135 39.190062305226647
		 136 42.822011878149922 137 44.987858667130368 138 45.526622772216797 139 45.526622772216797
		 140 45.526622772216797 141 45.526622772216797 142 45.526622772216797 143 46.024005887031564
		 144 44.356508147197637 145 38.795993643478518 146 33.137760415517533 147 32.174640354605771
		 148 36.146180787631536 149 42.493661388431377 150 49.268234426177358 151 54.404450286539223
		 152 55.175306795506224 153 48.509185791015632 154 51.474947799355022 155 53.434805715774992
		 156 52.912368774414062 157 52.912368774414062 158 52.912368774414062 159 52.912368774414062
		 160 52.912368774414062 161 52.912368774414062 162 52.912368774414062 163 52.912368774414062
		 164 52.912368774414062 165 52.912368774414062 166 52.912368774414062 167 52.912368774414062
		 168 52.912368774414062 169 52.912368774414062 170 52.912368774414062 171 52.912368774414062
		 172 52.912368774414062 173 52.912368774414062 174 52.912368774414062 175 52.912368774414062;
createNode animCurveTA -n "J_elbow_R_rotateZ";
	rename -uid "19A87774-46E6-095B-4AB1-CBA0EAE73E3A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -6.9480905532836914 2 -7.3562077423926127
		 3 -8.1475333263655312 4 -8.7046403485098693 5 -8.7729929323699185 6 -8.5925301645057619
		 7 -8.0338871927074926 8 -7.3133913040161298 9 -7.057636394104585 10 -7.3216956020664634
		 11 -7.769124997716375 12 -8.2016932143435319 13 -8.996955620459163 14 -9.3823041871421218
		 15 -9.1970186233520508 16 -9.1970186233520508 17 -9.1970186233520508 18 -9.1970186233520508
		 19 -9.1970186233520508 20 -9.1970186233520508 21 -9.1970186233520508 22 -9.1970186233520508
		 23 -9.1970186233520508 24 -9.1970186233520508 25 -9.1970186233520508 26 -9.1970186233520508
		 27 -9.1970186233520508 28 -9.1970186233520508 29 -9.1970186233520508 30 -9.1970186233520508
		 31 -9.1970186233520508 32 -9.1970186233520508 33 -9.1970186233520508 34 -9.1970186233520508
		 38 -6.9480905532836914 39 -6.8109410282791067 40 -6.7347413957808273 41 -6.6919337368011478
		 42 -6.6597164417902635 43 -6.7424483006953322 44 -7.1826915237360316 45 -7.8750526325978294
		 46 -8.5154818615803887 47 -8.9696967697143588 48 -9.3561019658628819 49 -9.4365571757068434
		 50 -9.3244554423718196 51 -9.1856445176723049 52 -8.7306417596453656 53 -8.1737348079681382
		 54 -8.0578680034219055 55 -8.5832554454025107 56 -8.0363063812255859 57 -8.2916530915855553
		 58 -8.0536471953400337 59 -6.7882307902161143 60 -5.9181863146047196 61 -6.2438216316992001
		 62 -6.9786550662720206 63 -7.8721856940784107 64 -8.6608576910653863 65 -9.1110453411997607
		 66 -9.1970186233520508 67 -9.1970186233520508 68 -9.1970186233520508 69 -9.1970186233520508
		 70 -9.1970186233520508 71 -9.1970186233520508 72 -9.1970186233520508 73 -9.1970186233520508
		 74 -9.1970186233520508 75 -9.1970186233520508 76 -9.1970186233520508 80 -10.05176830291748
		 81 -9.8606880182850905 82 -9.4573020546010582 83 -9.0055951144176252 84 -8.8700508557793238
		 85 -9.1816492331692992 86 -9.7163558661451113 87 -10.171250863853764 88 -10.111915296117871
		 89 -8.9868992137093926 90 -7.3028516256774543 91 -6.406200599670413 92 -7.1746079282399764
		 93 -8.5279021448691505 94 -9.7068213117544389 95 -10.241582023163229 96 -10.119187375444946
		 97 -9.7592929767710803 98 -9.4461531035048623 99 -9.3599378879508155 100 -9.4852611200987891
		 101 -9.3762734553359834 102 -9.1970186233520508 103 -10.177067215685934 104 -11.038541223667918
		 105 -11.019640813968619 106 -11.06513306101731 107 -10.994012245165653 108 -10.576927940229981
		 109 -9.9190705012593963 110 -9.3418127695151796 111 -9.1970186233520508 112 -9.1970186233520508
		 113 -9.1970186233520508 114 -9.1970186233520508 115 -9.1970186233520508 116 -9.1970186233520508
		 117 -9.1970186233520508 118 -9.1970186233520508 119 -9.1970186233520508 120 -9.1970186233520508
		 121 -9.1970186233520508 122 -9.1970186233520508 123 -9.1970186233520508 127 -6.9480905532836914
		 128 -6.4761722227870422 129 -6.1091802370181334 130 -5.8443168586147918 131 -5.6751091401285052
		 132 -5.5920617526360124 133 -5.6644114843943525 134 -6.1129281984705521 135 -6.8118608992373497
		 136 -7.4431523199081555 137 -7.8196113695873271 138 -7.913257122039794 139 -7.913257122039794
		 140 -7.913257122039794 141 -7.913257122039794 142 -7.913257122039794 143 -7.999710138831821
		 144 -7.7098723420399615 145 -6.7433653976053689 146 -5.759874013673282 147 -5.5924681982633215
		 148 -6.2827857993208784 149 -7.3860799638142574 150 -8.5636092683417591 151 -9.4563659193227867
		 152 -9.5903527042614325 153 -8.4316749572753906 154 -8.9471712955666298 155 -9.2878263126749552
		 156 -9.1970186233520508 157 -9.1970186233520508 158 -9.1970186233520508 159 -9.1970186233520508
		 160 -9.1970186233520508 161 -9.1970186233520508 162 -9.1970186233520508 163 -9.1970186233520508
		 164 -9.1970186233520508 165 -9.1970186233520508 166 -9.1970186233520508 167 -9.1970186233520508
		 168 -9.1970186233520508 169 -9.1970186233520508 170 -9.1970186233520508 171 -9.1970186233520508
		 172 -9.1970186233520508 173 -9.1970186233520508 174 -9.1970186233520508 175 -9.1970186233520508;
createNode animCurveTA -n "J_head_rotateX";
	rename -uid "20C7880D-48B1-0C4B-6470-5E843D3104BF";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.11999999731779099 2 -0.11999999731779099
		 3 -0.11999999731779099 4 -0.11999999731779099 5 -0.11999999731779099 6 -0.11999999731779099
		 7 -0.11999999731779099 8 -0.11999999731779099 9 -0.11999999731779099 10 -0.11999999731779099
		 11 -0.11999999731779099 12 -0.017253686790865187 13 1.5222320382425583 14 3.8658359468822479
		 15 5.0999999046325684 16 5.0999999046325684 17 5.0999999046325684 18 5.0999999046325684
		 19 5.0999999046325684 20 5.0999999046325684 21 5.0999999046325684 22 5.0999999046325684
		 23 5.0999999046325684 24 5.0999999046325684 25 5.0999999046325684 26 5.0999999046325684
		 27 5.0999999046325684 28 5.0999999046325684 29 5.0999999046325684 30 5.0999999046325684
		 31 5.0999999046325684 32 5.0999999046325684 33 5.0999999046325684 34 5.0999999046325684
		 38 -0.11999999731779099 39 -0.11999999731779099 40 -0.11999999731779099 41 -0.11999999731779099
		 42 -0.11999999731779099 43 -0.11999999731779099 44 -0.11999999731779099 45 -0.11999999731779099
		 46 -0.11999999731779099 47 0.2388750046491675 48 1.8688761869640402 49 4.0053635825216896
		 50 5.0999999046325684 51 5.0999999046325684 52 5.0999999046325684 53 5.0999999046325684
		 54 5.0999999046325684 55 5.0999999046325684 56 5.0999999046325684 57 5.0999999046325684
		 58 5.0999999046325684 59 5.0999999046325684 60 5.0999999046325684 61 5.0999999046325684
		 62 5.0999999046325684 63 5.0999999046325684 64 5.0999999046325684 65 5.0999999046325684
		 66 5.0999999046325684 67 5.0999999046325684 68 5.0999999046325684 69 5.0999999046325684
		 70 5.0999999046325684 71 5.0999999046325684 72 5.0999999046325684 73 5.0999999046325684
		 74 5.0999999046325684 75 5.0999999046325684 76 5.0999999046325684 80 -0.11999999731779099
		 81 -0.11999999731779099 82 -0.11999999731779099 83 -0.11999999731779099 84 -0.11999999731779099
		 85 -0.11999999731779099 86 -0.11999999731779099 87 -0.11999999731779099 88 -0.11999999731779099
		 89 -0.11999999731779099 90 -0.11999999731779099 91 -0.11999999731779099 92 -0.11999999731779099
		 93 -0.11999999731779099 94 -0.11999999731779099 95 -0.11999999731779099 96 0.74386409363246087
		 97 2.7140298870702693 98 4.4327807429505892 99 5.0999999046325684 100 5.0999999046325684
		 101 5.0999999046325684 102 5.0999999046325684 103 5.0999999046325684 104 5.0999999046325684
		 105 5.0999999046325684 106 5.0999999046325684 107 5.0999999046325684 108 5.0999999046325684
		 109 5.0999999046325684 110 5.0999999046325684 111 5.0999999046325684 112 5.0999999046325684
		 113 5.0999999046325684 114 5.0999999046325684 115 5.0999999046325684 116 5.0999999046325684
		 117 5.0999999046325684 118 5.0999999046325684 119 5.0999999046325684 120 5.0999999046325684
		 121 5.0999999046325684 122 5.0999999046325684 123 5.0999999046325684 127 -0.11999999731779099
		 128 -0.11999999731779099 129 -0.11999999731779099 130 -0.11999999731779099 131 -0.11999999731779099
		 132 -0.11999999731779099 133 0.023116815227143036 134 0.76536146617990308 135 2.0868584597056103
		 136 3.5661105993305262 137 4.7300056685568093 138 5.0999999046325684 139 5.0999999046325684
		 140 5.0999999046325684 141 5.0999999046325684 142 5.0999999046325684 143 5.0999999046325684
		 144 5.0999999046325684 145 5.0999999046325684 146 5.0999999046325684 147 5.0999999046325684
		 148 5.0999999046325684 149 5.0999999046325684 150 5.0999999046325684 151 5.0999999046325684
		 152 5.0999999046325684 153 5.0999999046325684 154 5.0999999046325684 155 5.0999999046325684
		 156 5.0999999046325684 157 5.0999999046325684 158 5.0999999046325684 159 5.0999999046325684
		 160 5.0999999046325684 161 5.0999999046325684 162 5.0999999046325684 163 5.0999999046325684
		 164 5.0999999046325684 165 5.0999999046325684 166 5.0999999046325684 167 5.0999999046325684
		 168 5.0999999046325684 169 5.0999999046325684 170 5.0999999046325684 171 5.0999999046325684
		 172 5.0999999046325684 173 5.0999999046325684 174 5.0999999046325684 175 5.0999999046325684;
createNode animCurveTA -n "J_hipCushion_L_rotateX";
	rename -uid "37AD3974-467F-C3DE-5D8D-5EA3AF480268";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -20.520048141479492 2 -20.520048141479492
		 3 -20.520048141479492 4 -20.520048141479492 5 -22.435726850739176 6 -29.937130162460178
		 7 -40.439414818267331 8 -47.751276214599514 9 -49.516788482666016 10 -49.516788482666016
		 11 -49.516788482666016 12 -49.286010542470535 13 -45.620879666805024 14 -38.633544762728199
		 15 -34.543869018554688 16 -34.543869018554688 17 -34.543869018554688 18 -34.473746513366706
		 19 -33.441332327336717 20 -30.953278545631033 21 -27.297524295990225 22 -23.377603855363329
		 23 -20.374463168131246 24 -19.713226318359375 25 -19.713226318359375 26 -19.713226318359375
		 27 -19.713226318359375 28 -19.713226318359375 29 -19.713226318359375 30 -19.713226318359375
		 31 -19.713226318359375 32 -19.713226318359375 33 -19.713226318359375 34 -19.713226318359375
		 38 -7.7468628883361816 39 -12.594951369030943 40 -23.825175374540866 41 -36.937055358886639
		 42 -46.527083937326886 43 -46.054479602950195 44 -33.931426198109335 45 -23.190848708379953
		 46 -17.046716148730049 47 -16.77493293762209 48 -23.536573033225928 49 -32.96526676973523
		 50 -48.701320648193359 51 -48.701320648193359 52 -48.701320648193359 53 -48.701320648193359
		 54 -47.679255193943831 55 -42.376122123874183 56 -34.543869018554688 57 -29.872195238515612
		 58 -25.449149262775475 59 -21.458906663802249 60 -19.713226318359375 61 -19.713226318359375
		 62 -19.713226318359375 63 -19.713226318359375 64 -19.713226318359375 65 -19.713226318359375
		 66 -19.713226318359375 67 -19.713226318359375 68 -19.713226318359375 69 -19.713226318359375
		 70 -19.713226318359375 71 -19.713226318359375 72 -19.713226318359375 73 -19.713226318359375
		 74 -19.713226318359375 75 -19.713226318359375 76 -19.713226318359375 80 -20.520048141479492
		 81 -25.813061931924825 82 -36.490870602267094 83 -46.051318662215273 84 -49.309441151768169
		 85 -47.004239127642414 86 -41.997578479627379 87 -37.045439773287129 88 -36.084234481865039
		 89 -40.82717710750444 90 -47.029673817858495 91 -49.520231437683108 92 -49.283017971030709
		 93 -47.301357012294623 94 -43.981934328698777 95 -40.93383151632915 96 -39.062187927158519
		 97 -37.646961502234127 98 -36.110572877209201 99 -33.676884549458919 100 -29.004251626948935
		 101 -23.067190199806632 102 -19.713226318359375 103 -24.405653319125229 104 -31.508157126966797
		 105 -34.47644371774733 106 -33.460059106486185 107 -31.016991538351075 108 -27.396538886159458
		 109 -23.482377899040173 110 -20.448915970974255 111 -19.713226318359375 112 -19.713226318359375
		 113 -19.713226318359375 114 -19.713226318359375 115 -19.713226318359375 116 -19.713226318359375
		 117 -19.713226318359375 118 -19.713226318359375 119 -19.713226318359375 120 -19.713226318359375
		 121 -19.713226318359375 122 -19.713226318359375 123 -19.713226318359375 127 -20.520048141479492
		 128 -21.509618762892075 129 -24.005691627822724 130 -27.210484998854586 131 -30.448561525593821
		 132 -33.440294343987205 133 -36.393895704024537 134 -39.857099285618801 135 -43.555885265914789
		 136 -46.684624869619164 137 -48.416406940294785 138 -48.701320648193359 139 -48.701320648193359
		 140 -48.701320648193359 141 -48.701320648193359 142 -48.701320648193359 143 -50.397342844963042
		 144 -53.3684066714072 145 -56.563692428027665 146 -60.575210946632907 147 -61.518819066842397
		 148 -59.083938239078087 149 -55.734450319596661 150 -51.926940552901186 151 -44.299968489033873
		 152 -30.809940998988864 153 -19.713226318359375 154 -24.77901231532525 155 -32.141343984302068
		 156 -34.446782273089809 157 -33.611822717087605 158 -31.60115035860067 159 -28.716630893601014
		 160 -25.298261031845019 161 -22.125429645642939 162 -20.061890009643257 163 -19.713226318359375
		 164 -19.713226318359375 165 -19.713226318359375 166 -19.713226318359375 167 -19.713226318359375
		 168 -19.713226318359375 169 -19.713226318359375 170 -19.713226318359375 171 -19.713226318359375
		 172 -19.713226318359375 173 -19.713226318359375 174 -19.713226318359375 175 -19.713226318359375;
createNode animCurveTA -n "J_hipCushion_L_rotateY";
	rename -uid "1B98DC94-4DDD-4766-6A17-739186FA33C1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.6859791278839111 2 -2.6859791278839111
		 3 -2.6859791278839111 4 -2.6859791278839111 5 -2.6454757448464221 6 -2.5323430432059975
		 7 -3.2936652210330171 8 -5.6302097702025833 9 -6.5580587387084961 10 -6.5580587387084961
		 11 -6.5580587387084961 12 -6.3849453807801249 13 -4.184160171538565 14 -3.4822002404076695
		 15 -3.685657262802124 16 -3.685657262802124 17 -3.685657262802124 18 -3.6857794799804684
		 19 -3.6800527685388014 20 -3.6142388436393875 21 -3.4218688008043272 22 -3.1230351095735793
		 23 -2.8408016931442983 24 -2.7714376449584961 25 -2.7714376449584961 26 -2.7714376449584961
		 27 -2.7714376449584961 28 -2.7714376449584961 29 -2.7714376449584961 30 -2.7714376449584961
		 31 -2.7714376449584961 32 -2.7714376449584961 33 -2.7714376449584961 34 -2.7714376449584961
		 38 -1.2209756374359133 39 -1.3236448546968349 40 -1.425409190394082 41 -3.0086642503738168
		 42 -5.6685919040043613 43 -9.6681313855301347 44 -11.996001263526018 45 -1.7693691382896284
		 46 10.651679412634575 47 11.126050262451127 48 -2.0748713944788095 49 -13.321015876599775
		 50 -6.552116870880127 51 -6.552116870880127 52 -6.552116870880127 53 -6.552116870880127
		 54 -6.0034362667312156 55 -3.7229127231933647 56 -3.685657262802124 57 -3.8198653456299079
		 58 -3.6044923468370111 59 -3.0917685763598777 60 -2.7714376449584961 61 -2.7714376449584961
		 62 -2.7714376449584961 63 -2.7714376449584961 64 -2.7714376449584961 65 -2.7714376449584961
		 66 -2.7714376449584961 67 -2.7714376449584961 68 -2.7714376449584961 69 -2.7714376449584961
		 70 -2.7714376449584961 71 -2.7714376449584961 72 -2.7714376449584961 73 -2.7714376449584961
		 74 -2.7714376449584961 75 -2.7714376449584961 76 -2.7714376449584961 80 -2.6859791278839111
		 81 -2.5237056515984184 82 -2.8009960988121305 83 -5.1194689133925602 84 -5.9285151290261036
		 85 -4.2765565587099612 86 -3.441889862543873 87 -3.4515437798475723 88 -3.5102223529343299
		 89 -3.4657320494128734 90 -4.6114313642417306 91 -6.509860348701471 92 -5.1787986825392336
		 93 -3.7398580798875849 94 -3.1566785171741518 95 -3.1539040444173976 96 -3.3055041841493575
		 97 -3.4723240298529476 98 -3.6115702997300096 99 -3.6703193359764268 100 -3.5298427372147034
		 101 -3.1108855668987605 102 -2.7714376449584961 103 -3.1936578767968657 104 -3.618560016880636
		 105 -3.6857747789974113 106 -3.6802143862609351 107 -3.6170116566801753 108 -3.4278623857558985
		 109 -3.1322952323195077 110 -2.8481676993143021 111 -2.7714376449584961 112 -2.7714376449584961
		 113 -2.7714376449584961 114 -2.7714376449584961 115 -2.7714376449584961 116 -2.7714376449584961
		 117 -2.7714376449584961 118 -2.7714376449584961 119 -2.7714376449584961 120 -2.7714376449584961
		 121 -2.7714376449584961 122 -2.7714376449584961 123 -2.7714376449584961 127 -2.6859791278839111
		 128 -2.8433465463835295 129 -3.1786849636532786 130 -3.4867559544691389 131 -3.643594502937936
		 132 -3.6290347693797718 133 -3.5024314525429472 134 -3.4187005104337418 135 -3.6490573507520039
		 136 -4.4745704020432289 137 -5.8512942692454919 138 -6.552116870880127 139 -6.552116870880127
		 140 -6.552116870880127 141 -6.552116870880127 142 -6.552116870880127 143 -8.0979023641347503
		 144 -12.376199428484414 145 -16.561156244274702 146 -17.208907176375384 147 -16.876050030823464
		 148 -16.459183614774609 149 -14.106117839999285 150 -9.7962890677408883 151 -5.4541470932791336
		 152 -2.6172005501955145 153 -2.7714376449584961 154 -3.2222409346981564 155 -3.6453712358174624
		 156 -3.6859178862888995 157 -3.6832226327210664 158 -3.6377173568379311 159 -3.509410790909004
		 160 -3.2814466589010105 161 -3.011397023678434 162 -2.8083385612664573 163 -2.7714376449584961
		 164 -2.7714376449584961 165 -2.7714376449584961 166 -2.7714376449584961 167 -2.7714376449584961
		 168 -2.7714376449584961 169 -2.7714376449584961 170 -2.7714376449584961 171 -2.7714376449584961
		 172 -2.7714376449584961 173 -2.7714376449584961 174 -2.7714376449584961 175 -2.7714376449584961;
createNode animCurveTA -n "J_hipCushion_L_rotateZ";
	rename -uid "C460215A-4289-0BE6-94D6-228727763418";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.2280745506286621 2 4.2280745506286621
		 3 4.2280745506286621 4 4.2280745506286621 5 4.4812342475614217 6 4.7449288152583975
		 7 3.2118948360587547 8 1.2330332002640025 9 0.78998500108718872 10 0.78998500108718872
		 11 0.78998500108718872 12 1.0584278254064021 13 4.597565553511969 14 6.6877885576218974
		 15 6.6645841598510751 16 6.6645841598510751 17 6.6645841598510751 18 6.6473588104248051
		 19 6.4030903748967285 20 5.8830427860420977 21 5.2502497002890021 22 4.6740289253876277
		 23 4.2574980565074334 24 4.1651096343994141 25 4.1651096343994141 26 4.1651096343994141
		 27 4.1651096343994141 28 4.1651096343994141 29 4.1651096343994141 30 4.1651096343994141
		 31 4.1651096343994141 32 4.1651096343994141 33 4.1651096343994141 34 4.1651096343994141
		 38 3.7333197593688965 39 4.100351624019698 40 3.2576151601582852 41 0.71935545176268312
		 42 0.34182961906738335 43 -4.2220949082208854 44 -13.398470493418909 45 -16.192135693452776
		 46 -12.388993801087359 47 -11.968540458679225 48 -15.651400630617671 49 -13.729661253362265
		 50 0.64818704128265381 51 0.64818704128265381 52 0.64818704128265381 53 0.64818704128265381
		 54 1.6482040471491846 55 5.8994168059241803 56 6.6645841598510751 57 5.8680548201892613
		 58 5.0377122601765532 59 4.3973633193544046 60 4.1651096343994141 61 4.1651096343994141
		 62 4.1651096343994141 63 4.1651096343994141 64 4.1651096343994141 65 4.1651096343994141
		 66 4.1651096343994141 67 4.1651096343994141 68 4.1651096343994141 69 4.1651096343994141
		 70 4.1651096343994141 71 4.1651096343994141 72 4.1651096343994141 73 4.1651096343994141
		 74 4.1651096343994141 75 4.1651096343994141 76 4.1651096343994141 80 4.2280745506286621
		 81 4.7219321868250308 82 3.5585496264195968 83 0.90624659113002992 84 1.9595180634663592
		 85 4.9260487641211865 86 6.6073889914023187 87 6.8828434112850525 88 6.7818084330437145
		 89 6.4016046663285531 90 3.8065393694055896 91 0.88611676394940708 92 3.5892845762540331
		 93 6.6760729176146336 94 8.017461397477156 95 8.0808545455665026 96 7.7899566506325808
		 97 7.4649711876398017 98 7.0638264111608846 99 6.4807316983622147 100 5.5523838530085543
		 101 4.6267400016671205 102 4.1651096343994141 103 4.8311053599897633 104 6.0135741386924497
		 105 6.6480213692966776 106 6.4074494546694423 107 5.8948564508766115 108 5.2663278084500709
		 109 4.6886044072877793 110 4.2677971831397983 111 4.1651096343994141 112 4.1651096343994141
		 113 4.1651096343994141 114 4.1651096343994141 115 4.1651096343994141 116 4.1651096343994141
		 117 4.1651096343994141 118 4.1651096343994141 119 4.1651096343994141 120 4.1651096343994141
		 121 4.1651096343994141 122 4.1651096343994141 123 4.1651096343994141 127 4.2280745506286621
		 128 4.3614564875826485 129 4.7268211159474918 130 5.2621868071497175 131 5.8731954304831397
		 132 6.4421190477783847 133 6.8267511300174988 134 6.8219818803047634 135 6.0469403189134772
		 136 4.2252712355936817 137 1.7660206727729246 138 0.64818704128265381 139 0.64818704128265381
		 140 0.64818704128265381 141 0.64818704128265381 142 0.64818704128265381 143 -0.15277470973817869
		 144 -1.2358578942533693 145 -0.02979977300887194 146 3.0660684565129452 147 3.7890663205271649
		 148 1.8444373733104369 149 -0.15542603273965133 150 -0.2863280086540721 151 1.7345647135153301
		 152 4.5072898657532763 153 4.1651096343994141 154 4.8858933087745582 155 6.1320513165678028
		 156 6.6406249673135429 157 6.4406169754195766 158 6.0097637817885978 159 5.4785756050881442
		 160 4.9471239285019024 161 4.4997594444240843 162 4.2139228491434411 163 4.1651096343994141
		 164 4.1651096343994141 165 4.1651096343994141 166 4.1651096343994141 167 4.1651096343994141
		 168 4.1651096343994141 169 4.1651096343994141 170 4.1651096343994141 171 4.1651096343994141
		 172 4.1651096343994141 173 4.1651096343994141 174 4.1651096343994141 175 4.1651096343994141;
createNode animCurveTA -n "J_hipCushion_R_rotateX";
	rename -uid "8CACBE65-46D2-2332-5752-069E550CE664";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -7.7468628883361816 2 -14.491275533611313
		 3 -26.677418901745451 4 -34.019610441829123 5 -35.110909402508305 6 -33.528345802511552
		 7 -29.650552149620239 8 -25.781624160766668 9 -26.922755741779405 10 -34.04289988468463
		 11 -39.61677281507832 12 -40.646822755327022 13 -40.411937050955629 14 -40.054289187840048
		 15 -39.86590576171875 16 -43.101314207758378 17 -47.775008516155978 18 -48.364805137634285
		 19 -45.050111511425179 20 -39.614975257416155 21 -32.570936654825722 22 -25.816614860048045
		 23 -20.831594231988284 24 -19.713226318359375 25 -19.713226318359375 26 -19.713226318359375
		 27 -19.713226318359375 28 -19.713226318359375 29 -19.713226318359375 30 -19.713226318359375
		 31 -19.713226318359375 32 -19.713226318359375 33 -19.713226318359375 34 -19.713226318359375
		 38 -7.7468628883361816 39 -11.459914534980745 40 -19.497234604349259 41 -27.195314140319784
		 42 -32.703120137532395 43 -38.817219156745111 44 -47.890543144291044 45 -57.773435617459761
		 46 -63.028806820764018 47 -57.708234405517501 48 -47.536913000038595 49 -50.266888172996325
		 50 -48.694774109431606 51 -46.243726667126843 52 -43.423314341577523 53 -40.932570877075193
		 54 -39.86590576171875 55 -39.86590576171875 56 -39.86590576171875 57 -39.323938420195155
		 58 -38.008754186824916 59 -36.215091759428709 60 -34.306214661614447 61 -31.953904889437577
		 62 -28.841666216924921 63 -25.291393212330547 64 -22.035645119255918 65 -20.09059214428979
		 66 -19.713226318359375 67 -19.713226318359375 68 -19.713226318359375 69 -19.713226318359375
		 70 -19.713226318359375 71 -19.713226318359375 72 -19.713226318359375 73 -19.713226318359375
		 74 -19.713226318359375 75 -19.713226318359375 76 -19.713226318359375 80 -7.7468628883361816
		 81 -15.768515585062556 82 -30.397124466061562 83 -39.194053123662279 84 -40.420632880230343
		 85 -36.712874237245394 86 -24.415078068918966 87 -9.1476131320487131 88 -5.5488069939540221
		 89 -18.219297813038445 90 -37.118515616331216 91 -49.736380958557163 92 -54.995066595302958
		 93 -59.085616769132109 94 -61.823649099847898 95 -62.971073500034755 96 -57.859207607775367
		 97 -47.139022086347879 98 -50.76925540280503 99 -47.757108372098024 100 -42.865907045205454
		 101 -37.448971339634532 102 -34.543869018554688 103 -39.057830253036613 104 -46.35005698877778
		 105 -48.050376440189332 106 -41.578473578078423 107 -34.030662743424038 108 -24.33881283924612
		 109 -15.094870633446449 110 -8.5277399676252141 111 -6.9400424957275391 112 -6.9400424957275391
		 113 -6.9400424957275391 114 -6.9400424957275391 115 -6.9400424957275391 116 -6.9400424957275391
		 117 -6.9400424957275391 118 -6.9400424957275391 119 -6.9400424957275391 120 -6.9400424957275391
		 121 -6.9400424957275391 122 -6.9400424957275391 123 -6.9400424957275391 127 -7.7468628883361816
		 128 -10.86800372543369 129 -18.35964569885622 130 -27.026178995520748 131 -33.829141552475861
		 132 -38.160698751154293 133 -42.328362994640123 134 -48.00754094555915 135 -54.539941313758234
		 136 -60.499744055339391 137 -63.703035977470634 138 -59.51406144181837 139 -49.273549383027138
		 140 -44.681636901855434 141 -49.01997985265497 142 -48.773281037758863 143 -47.122409612519419
		 144 -45.46882170487104 145 -43.362753913632886 146 -41.087552511769886 147 -39.069678017106995
		 148 -37.329103005798473 149 -35.855788903124456 150 -34.894264527768499 151 -35.129449341592327
		 152 -37.148571635499302 153 -39.86590576171875 154 -44.783401091861116 155 -48.719314568149734
		 156 -48.146917352687765 157 -45.318375587747191 158 -40.881321169838579 159 -35.122438425616295
		 160 -29.012617881914437 161 -23.724232853687536 162 -20.302845885117833 163 -19.713226318359375
		 164 -19.713226318359375 165 -19.713226318359375 166 -19.713226318359375 167 -19.713226318359375
		 168 -19.713226318359375 169 -19.713226318359375 170 -19.713226318359375 171 -19.713226318359375
		 172 -19.713226318359375 173 -19.713226318359375 174 -19.713226318359375 175 -19.713226318359375;
createNode animCurveTA -n "J_hipCushion_R_rotateY";
	rename -uid "6F139A79-49ED-CDC3-59DE-1B91E828F030";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.2209756374359133 2 2.0923161655932101
		 3 3.2902477296931569 4 3.6218013687413544 5 3.5140516312752847 6 3.2442671081743182
		 7 2.3348051330448372 8 1.1448438730240089 9 1.3206970930837731 10 2.7566844712179175
		 11 3.2579598350792538 12 3.1652014036725986 13 3.2128558139247581 14 3.2851018198643409
		 15 3.3229730129241943 16 3.3957631219865845 17 4.555091458065184 18 6.5439007368087774
		 19 5.5396267162610533 20 3.2976721694095392 21 2.3996210746334388 22 2.4977915529443528
		 23 2.7236565652550486 24 2.7714376449584961 25 2.7714376449584961 26 2.7714376449584961
		 27 2.7714376449584961 28 2.7714376449584961 29 2.7714376449584961 30 2.7714376449584961
		 31 2.7714376449584961 32 2.7714376449584961 33 2.7714376449584961 34 2.7714376449584961
		 38 1.2209756374359133 39 1.8909387804439075 40 3.02599137306257 41 3.6853953647613524
		 42 3.6816853922605595 43 3.4877460668991258 44 4.0443274966235156 45 7.2206791056677941
		 46 13.203353657539985 47 19.830268173217817 48 22.231914066660121 49 12.58814390811621
		 50 6.5456358933845511 51 4.320927644134481 52 3.466972510554351 53 3.3028679895401001
		 54 3.3229730129241943 55 3.3229730129241943 56 3.3229730129241943 57 3.3752947316936091
		 58 3.4898140069092181 59 3.6150535291250852 60 3.6868281194742032 61 3.6709398865115879
		 62 3.554806437230436 63 3.3122324213060161 64 3.0217125667373153 65 2.8146918898547173
		 66 2.7714376449584961 67 2.7714376449584961 68 2.7714376449584961 69 2.7714376449584961
		 70 2.7714376449584961 71 2.7714376449584961 72 2.7714376449584961 73 2.7714376449584961
		 74 2.7714376449584961 75 2.7714376449584961 76 2.7714376449584961 80 1.2209756374359133
		 81 2.1102216680634882 82 3.3532835795517468 83 3.4614687908314106 84 3.3437733934744682
		 85 3.8282212210966651 86 2.8530283791039723 87 1.4993760790812807 88 0.96024855602819015
		 89 0.79035126098519071 90 3.5268515089612738 91 6.6809737205505542 92 9.8467955065061474
		 93 13.197811195756668 94 15.696239180336606 95 16.752573139772117 96 19.394803913774933
		 97 20.589114822660111 98 10.970960507709529 99 6.0173295656613535 100 3.7761601115154981
		 101 3.4969422981568714 102 3.685657262802124 103 3.5189148974613271 104 4.2826025383360964
		 105 6.7215672081404776 106 6.587262696525884 107 2.3895184769558115 108 0.66743903488503631
		 109 1.0108581852801393 110 1.2858637945009317 111 1.2991918325424194 112 1.2991918325424194
		 113 1.2991918325424194 114 1.2991918325424194 115 1.2991918325424194 116 1.2991918325424194
		 117 1.2991918325424194 118 1.2991918325424194 119 1.2991918325424194 120 1.2991918325424194
		 121 1.2991918325424194 122 1.2991918325424194 123 1.2991918325424194 127 1.2209756374359133
		 128 1.7124463822798841 129 2.6599989929144368 130 3.4715651435075521 131 3.6829497840349759
		 132 3.3920193259537728 133 3.1230344232764766 134 3.2413698092285479 135 4.3267879582923383
		 136 7.128643192734109 137 11.916983114821532 138 18.498804210981039 139 23.280895582267185
		 140 21.031095962524393 141 11.900538072840348 142 6.6779516789399231 143 4.7513961060047256
		 144 3.7650634387670867 145 3.3452910955836184 146 3.2809621032826151 147 3.3835763746017502
		 148 3.5161427235208014 149 3.6181344133381339 150 3.670770155390306 151 3.6537951491069629
		 152 3.5327399685942389 153 3.3229730129241943 154 3.4482412883677918 155 4.9176828548928091
		 156 6.5951748868243207 157 5.7834258186930647 158 3.6932951320070084 159 2.493231629382588
		 160 2.3722696507575147 161 2.5834985098349197 162 2.7456192357609068 163 2.7714376449584961
		 164 2.7714376449584961 165 2.7714376449584961 166 2.7714376449584961 167 2.7714376449584961
		 168 2.7714376449584961 169 2.7714376449584961 170 2.7714376449584961 171 2.7714376449584961
		 172 2.7714376449584961 173 2.7714376449584961 174 2.7714376449584961 175 2.7714376449584961;
createNode animCurveTA -n "J_hipCushion_R_rotateZ";
	rename -uid "9C71AEC9-4181-437A-E9B6-63A6284D5D70";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.7333197593688965 2 -4.0004437946916456
		 3 -4.8008085911724594 4 -6.3031432176562987 5 -6.6078171500470333 6 -5.8597166133352987
		 7 -4.7490417134190164 8 -4.289192314147952 9 -4.3080888635045786 10 -5.3357314068703561
		 11 -7.3628656726812123 12 -8.0659756192844743 13 -8.0400339520318145 14 -8.0001503774025
		 15 -7.9789223670959473 16 -7.6787585506195581 17 -5.0265941104353367 18 -0.36095535290242248
		 19 0.65971991134207963 20 -1.5256893711765727 21 -3.9050148560591968 22 -4.6558279518513448
		 23 -4.3389382119081459 24 -4.1651096343994141 25 -4.1651096343994141 26 -4.1651096343994141
		 27 -4.1651096343994141 28 -4.1651096343994141 29 -4.1651096343994141 30 -4.1651096343994141
		 31 -4.1651096343994141 32 -4.1651096343994141 33 -4.1651096343994141 34 -4.1651096343994141
		 38 -3.7333197593688965 39 -3.8290918724893706 40 -4.2699962286276456 41 -5.2835217952728186
		 42 -6.3130056783357986 43 -6.9109757234575699 44 -6.5085210560016806 45 -5.1550156201732591
		 46 -5.0222032732943314 47 -2.1923762845992671 48 4.0629403361609029 49 2.9002121496911943
		 50 -0.65913002943010124 51 -4.5559718068990156 52 -7.126305900935419 53 -7.9137582206726078
		 54 -7.9789223670959473 55 -7.9789223670959473 56 -7.9789223670959473 57 -7.8384567491963599
		 58 -7.5043686012670392 59 -7.0637888712664099 60 -6.6100542636379931 61 -6.0935586150470975
		 62 -5.5021602971472765 63 -4.9437448019348791 64 -4.4824413451400353 65 -4.2166509030090289
		 66 -4.1651096343994141 67 -4.1651096343994141 68 -4.1651096343994141 69 -4.1651096343994141
		 70 -4.1651096343994141 71 -4.1651096343994141 72 -4.1651096343994141 73 -4.1651096343994141
		 74 -4.1651096343994141 75 -4.1651096343994141 76 -4.1651096343994141 80 -3.7333197593688965
		 81 -4.0755223258449957 82 -4.9550634214707703 83 -7.3112042374108164 84 -7.781229651371639
		 85 -5.660376580512013 86 -3.3506666216213739 87 -3.9199308998487408 88 -4.0753549796257698
		 89 -2.589047109889588 90 1.1016847505803078 91 -0.79612241089344105 92 -1.0761319600470929
		 93 -2.0944855992290043 94 -3.6916433662043393 95 -4.6690621960448899 96 -1.2629109799846991
		 97 4.7175890383620924 98 2.2206710629705277 99 -1.4886571244904661 100 -5.2173085621222315
		 101 -6.6925063613766724 102 -6.6645841598510751 103 -6.6913459273820068 104 -4.8940029127536944
		 105 0.10742787393302364 106 5.3511366999127956 107 3.1898957408120632 108 -2.0065197223975901
		 109 -4.0282245315970204 110 -3.9116076115195493 111 -3.7049813270568843 112 -3.7049813270568843
		 113 -3.7049813270568843 114 -3.7049813270568843 115 -3.7049813270568843 116 -3.7049813270568843
		 117 -3.7049813270568843 118 -3.7049813270568843 119 -3.7049813270568843 120 -3.7049813270568843
		 121 -3.7049813270568843 122 -3.7049813270568843 123 -3.7049813270568843 127 -3.7333197593688965
		 128 -3.8679196358213557 129 -4.1739074436308474 130 -4.9884844373095323 131 -6.4067802354882017
		 132 -7.555822434196239 133 -8.210196903684519 134 -8.4335364995164941 135 -8.0496071097929836
		 136 -7.2346676966803223 137 -6.2284739400720257 138 -3.1349328854262697 139 2.2619937142091926
		 140 6.3274732284546191 141 3.0738243840071768 142 -0.54937647590975958 143 -3.6614706946270523
		 144 -6.3429132185999597 145 -7.7136231135884064 146 -8.0349015244713851 147 -7.8175741277669566
		 148 -7.4213040706685538 149 -7.0287936749646809 150 -6.7625887708019219 151 -6.8180567450292244
		 152 -7.3349174841630225 153 -7.9789223670959473 154 -7.6651403700206435 155 -4.4356285761344276
		 156 -0.080372877810224466 157 1.0203540206163071 158 -0.83645030473848914 159 -3.1965252551294641
		 160 -4.4937964101368806 161 -4.6117053159676029 162 -4.2611066697227686 163 -4.1651096343994141
		 164 -4.1651096343994141 165 -4.1651096343994141 166 -4.1651096343994141 167 -4.1651096343994141
		 168 -4.1651096343994141 169 -4.1651096343994141 170 -4.1651096343994141 171 -4.1651096343994141
		 172 -4.1651096343994141 173 -4.1651096343994141 174 -4.1651096343994141 175 -4.1651096343994141;
createNode animCurveTA -n "J_hip_L_rotateX";
	rename -uid "3ED63961-48D6-10CB-B105-E3B9A7BAA656";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -41.215057373046875 2 -41.215057373046875
		 3 -41.215057373046875 4 -41.215057373046875 5 -45.037835809681759 6 -59.998233736582591
		 7 -81.07195119844792 8 -96.072594665527149 9 -99.802055358886733 10 -99.802055358886733
		 11 -99.802055358886733 12 -99.303596694459614 13 -91.50837123421212 14 -77.418964162982306
		 15 -69.311080932617188 16 -69.311080932617188 17 -69.311080932617188 18 -69.171884613037108
		 19 -67.12023156609834 20 -62.160205337605511 21 -54.844664364034763 22 -46.978052444384964
		 23 -40.94177438937075 24 -39.611774444580078 25 -39.611774444580078 26 -39.611774444580078
		 27 -39.611774444580078 28 -39.611774444580078 29 -39.611774444580078 30 -39.611774444580078
		 31 -39.611774444580078 32 -39.611774444580078 33 -39.611774444580078 34 -39.611774444580078
		 38 -15.560088157653809 39 -25.256664210781754 40 -47.697135969188992 41 -74.047828674316236
		 42 -93.619701466877871 43 -93.442217841654823 44 -67.481395864953484 45 -45.231851631424298
		 46 -36.643312447945291 47 -36.238571014404314 48 -46.324476328090981 49 -66.027455541406482
		 50 -98.165397644042969 51 -98.165397644042969 52 -98.165397644042969 53 -98.165397644042969
		 54 -96.007275288147071 55 -84.933931081266252 56 -69.311080932617188 57 -60.037029131337853
		 58 -51.181030294068215 59 -43.139435620745921 60 -39.611774444580078 61 -39.611774444580078
		 62 -39.611774444580078 63 -39.611774444580078 64 -39.611774444580078 65 -39.611774444580078
		 66 -39.611774444580078 67 -39.611774444580078 68 -39.611774444580078 69 -39.611774444580078
		 70 -39.611774444580078 71 -39.611774444580078 72 -39.611774444580078 73 -39.611774444580078
		 74 -39.611774444580078 75 -39.611774444580078 76 -39.611774444580078 80 -41.215057373046875
		 81 -51.768119342145603 82 -73.126617434842174 83 -92.575646912613749 84 -99.24131426174138
		 85 -94.272910930224768 86 -84.112501619770441 87 -74.247053657453947 88 -72.346184297522711
		 89 -81.794380770118863 90 -94.407719349066568 91 -99.79749870300293 92 -99.007303051847984
		 93 -94.708015621775758 94 -87.952169563134504 95 -81.886751228682897 96 -78.201750064090817
		 97 -75.426556436220793 98 -72.405918024387461 99 -67.58428938652888 100 -58.262550525324706
		 101 -46.356327149754598 102 -39.611774444580078 103 -49.039588062656087 104 -63.263398870468158
		 105 -69.177238684771027 106 -67.157463513646803 107 -62.287542309212817 108 -55.043017955197769
		 109 -47.188563107276458 110 -41.091476480062369 111 -39.611774444580078 112 -39.611774444580078
		 113 -39.611774444580078 114 -39.611774444580078 115 -39.611774444580078 116 -39.611774444580078
		 117 -39.611774444580078 118 -39.611774444580078 119 -39.611774444580078 120 -39.611774444580078
		 121 -39.611774444580078 122 -39.611774444580078 123 -39.611774444580078 127 -41.215057373046875
		 128 -43.210792210909695 129 -48.239680678232915 130 -54.680434030318622 131 -61.158777771023694
		 132 -67.10889325287863 133 -72.959751283198059 134 -79.840259980908911 135 -87.266432434451886
		 136 -93.685049559457099 137 -97.437954040644115 138 -98.165397644042969 139 -98.165397644042969
		 140 -98.165397644042969 141 -98.165397644042969 142 -98.165397644042969 143 -102.00769838033398
		 144 -109.76836284734095 145 -118.54047164094361 146 -126.72894511809645 147 -128.26916291651435
		 148 -123.37222258649543 149 -115.43911914816667 150 -105.77836633768845 151 -89.184557414619377
		 152 -61.749736337353511 153 -39.611774444580078 154 -49.788881578734255 155 -64.52863685989351
		 156 -69.118387063629783 157 -67.459706427733096 158 -63.453650415366987 159 -57.687955210606212
		 160 -50.834947139730318 161 -44.462072640365484 162 -40.313103957954702 163 -39.611774444580078
		 164 -39.611774444580078 165 -39.611774444580078 166 -39.611774444580078 167 -39.611774444580078
		 168 -39.611774444580078 169 -39.611774444580078 170 -39.611774444580078 171 -39.611774444580078
		 172 -39.611774444580078 173 -39.611774444580078 174 -39.611774444580078 175 -39.611774444580078;
createNode animCurveTA -n "J_hip_L_rotateY";
	rename -uid "46350BE2-46D4-7F4D-BC90-60AD188C2D0A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.7117183208465576 2 -3.7117183208465576
		 3 -3.7117183208465576 4 -3.7117183208465576 5 -3.3668936536436718 6 -2.3513609653285927
		 7 -3.7093370628232631 8 -8.4726498146056173 9 -10.181375503540039 10 -10.181375503540039
		 11 -10.181375503540039 12 -9.7175510663498681 13 -3.8254292438199844 14 -2.0142872973948034
		 15 -2.9244413375854492 16 -2.9244413375854492 17 -2.9244413375854492 18 -2.9436151995658864
		 19 -3.2034921171841493 20 -3.6683808226183974 21 -4.0372562168241508 22 -4.1203647927424933
		 23 -4.0128618553787678 24 -3.9674968719482417 25 -3.9674968719482417 26 -3.9674968719482417
		 27 -3.9674968719482417 28 -3.9674968719482417 29 -3.9674968719482417 30 -3.9674968719482417
		 31 -3.9674968719482417 32 -3.9674968719482417 33 -3.9674968719482417 34 -3.9674968719482417
		 38 -1.925189256668091 39 -1.7216237452049441 40 -1.4484778822010822 41 -4.9384477329253729
		 42 -9.2677370751698245 43 -19.289021394373012 44 -29.026248852321118 45 -9.6434891600320007
		 46 16.875618947679847 47 17.983398513793848 48 -10.049316523970941 49 -31.731199272540241
		 50 -10.357115745544434 51 -10.357115745544434 52 -10.357115745544434 53 -10.357115745544434
		 54 -8.8183899924056934 55 -2.4953786937606459 56 -2.9244413375854492 57 -4.1833268920568418
		 58 -4.6684204471476214 59 -4.3456994791359387 60 -3.9674968719482417 61 -3.9674968719482417
		 62 -3.9674968719482417 63 -3.9674968719482417 64 -3.9674968719482417 65 -3.9674968719482417
		 66 -3.9674968719482417 67 -3.9674968719482417 68 -3.9674968719482417 69 -3.9674968719482417
		 70 -3.9674968719482417 71 -3.9674968719482417 72 -3.9674968719482417 73 -3.9674968719482417
		 74 -3.9674968719482417 75 -3.9674968719482417 76 -3.9674968719482417 80 -3.7117183208465576
		 81 -2.7379854000961865 82 -2.9504829817818576 83 -7.9803396311807946 84 -8.281022549181575
		 85 -3.5823195665944714 86 -1.5739733485821792 87 -2.0454157612883237 88 -2.3376334240744221
		 89 -1.9052671561528531 90 -4.9645475831736912 91 -10.028783392906169 92 -5.8172795147419318
		 93 -1.3660916160217305 94 0.14259211530757698 95 -0.23328575482112429 96 -0.95106458321669596
		 97 -1.6468779169377867 98 -2.3477363715131303 99 -3.1034253922003265 100 -3.8895571554730943
		 101 -4.145315138357029 102 -3.9674968719482417 103 -4.0728153870799106 104 -3.5301289720444036
		 105 -2.9428776927642062 106 -3.1989502663931675 107 -3.6599892280478881 108 -4.0299169632365714
		 109 -4.1223147672520204 110 -4.0166598516394512 111 -3.9674968719482417 112 -3.9674968719482417
		 113 -3.9674968719482417 114 -3.9674968719482417 115 -3.9674968719482417 116 -3.9674968719482417
		 117 -3.9674968719482417 118 -3.9674968719482417 119 -3.9674968719482417 120 -3.9674968719482417
		 121 -3.9674968719482417 122 -3.9674968719482417 123 -3.9674968719482417 127 -3.7117183208465576
		 128 -3.8807097994855395 129 -4.1473058842661832 130 -4.1644941961334538 131 -3.7882008056736898
		 132 -3.0876217745544801 133 -2.2554687103162716 134 -1.6619188708545392 135 -2.1207840466046277
		 136 -4.456506946538239 137 -8.3874956094610305 138 -10.357115745544434 139 -10.357115745544434
		 140 -10.357115745544434 141 -10.357115745544434 142 -10.357115745544434 143 -13.305278452328205
		 144 -20.475207360633991 145 -25.042326608312386 146 -22.238971688907952 147 -20.881242319655261
		 148 -22.657411926814518 149 -21.717137550648317 150 -15.860595658609956 151 -8.1199659444575438
		 152 -2.5407087938171302 153 -3.9674968719482417 154 -4.0652936361774685 155 -3.444530327299439
		 156 -2.9512561241650852 157 -3.1672723667117824 158 -3.5676895420294867 159 -3.9376745981601444
		 160 -4.1193881986498013 161 -4.0941441875422493 162 -3.992370616747408 163 -3.9674968719482417
		 164 -3.9674968719482417 165 -3.9674968719482417 166 -3.9674968719482417 167 -3.9674968719482417
		 168 -3.9674968719482417 169 -3.9674968719482417 170 -3.9674968719482417 171 -3.9674968719482417
		 172 -3.9674968719482417 173 -3.9674968719482417 174 -3.9674968719482417 175 -3.9674968719482417;
createNode animCurveTA -n "J_hip_L_rotateZ";
	rename -uid "83A67012-46E1-C5DB-4838-2BB425294C0E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 9.1374120712280273 2 9.1374120712280273
		 3 9.1374120712280273 4 9.1374120712280273 5 9.6344406947712606 6 10.114934944042133
		 7 7.8265927786328628 8 6.2977955665588343 9 6.3732538223266602 10 6.3732538223266602
		 11 6.3732538223266602 12 6.6804461853942732 13 10.839016503606642 14 14.085391846870888
		 15 14.250912666320801 16 14.250912666320801 17 14.250912666320801 18 14.220487506866457
		 19 13.781749939285994 20 12.796361870923819 21 11.495789424761647 22 10.214303216683204
		 23 9.2472170331851125 24 9.0300436019897461 25 9.0300436019897461 26 9.0300436019897461
		 27 9.0300436019897461 28 9.0300436019897461 29 9.0300436019897461 30 9.0300436019897461
		 31 9.0300436019897461 32 9.0300436019897461 33 9.0300436019897461 34 9.0300436019897461
		 38 7.5987935066223136 39 8.3908029337014458 40 6.8518038818510005 41 3.18718676567077
		 42 4.7517388429640741 43 -0.23224935672860433 44 -18.32454128354523 45 -30.499789818380837
		 46 -27.8881908402062 47 -27.239011688232452 48 -29.111445726063756 49 -18.113939176622615
		 50 6.0814599990844727 51 6.0814599990844727 52 6.0814599990844727 53 6.0814599990844727
		 54 7.3422235797571291 55 12.771820220791524 56 14.250912666320801 57 12.868299102216342
		 58 11.149229636232908 59 9.6337576665927109 60 9.0300436019897461 61 9.0300436019897461
		 62 9.0300436019897461 63 9.0300436019897461 64 9.0300436019897461 65 9.0300436019897461
		 66 9.0300436019897461 67 9.0300436019897461 68 9.0300436019897461 69 9.0300436019897461
		 70 9.0300436019897461 71 9.0300436019897461 72 9.0300436019897461 73 9.0300436019897461
		 74 9.0300436019897461 75 9.0300436019897461 76 9.0300436019897461 80 9.1374120712280273
		 81 10.07553454639716 82 8.1561094812197474 83 5.2833900537316563 84 7.7979469863249289
		 85 11.457827347101832 86 13.830047749528262 87 14.457997820231384 88 14.330606394973742
		 89 13.520214153664451 90 9.8323239216880953 91 6.4932269096374675 92 9.8989437724611449
		 93 13.971924151403522 94 15.979737601207637 95 16.248015268082522 96 15.919922621558317
		 97 15.496241059757413 98 14.900468837559622 99 13.908150477477522 100 12.12419043933048
		 101 10.113582483473298 102 9.0300436019897461 103 10.556113004689299 104 13.03277796104571
		 105 14.221657785554322 106 13.789637444189617 107 12.819935160473896 108 11.529789958407278
		 109 10.247850509919278 110 9.2713138390009178 111 9.0300436019897461 112 9.0300436019897461
		 113 9.0300436019897461 114 9.0300436019897461 115 9.0300436019897461 116 9.0300436019897461
		 117 9.0300436019897461 118 9.0300436019897461 119 9.0300436019897461 120 9.0300436019897461
		 121 9.0300436019897461 122 9.0300436019897461 123 9.0300436019897461 127 9.1374120712280273
		 128 9.4708351123868084 129 10.349409377160105 130 11.548354955532494 131 12.791790683678224
		 132 13.821496095430261 133 14.398880722141591 134 14.25000605651959 135 12.954921552895271
		 136 10.404889014346196 137 7.3701393299625941 138 6.0814599990844727 139 6.0814599990844727
		 140 6.0814599990844727 141 6.0814599990844727 142 6.0814599990844727 143 6.1766125525746878
		 144 8.6410720516267361 145 15.116681482588302 146 20.829325630443449 147 21.561030025791954
		 148 18.097026316192601 149 12.341897358877224 150 7.6821272232507853 151 7.1160241492933869
		 152 9.6951758915039932 153 9.0300436019897461 154 10.678080512217944 155 13.268143405844512
		 156 14.208682395657716 157 13.85138292826641 158 13.043420993691798 159 11.980651575539783
		 160 10.833357979995874 161 9.8128271440766284 162 9.1448515930451482 163 9.0300436019897461
		 164 9.0300436019897461 165 9.0300436019897461 166 9.0300436019897461 167 9.0300436019897461
		 168 9.0300436019897461 169 9.0300436019897461 170 9.0300436019897461 171 9.0300436019897461
		 172 9.0300436019897461 173 9.0300436019897461 174 9.0300436019897461 175 9.0300436019897461;
createNode animCurveTA -n "J_hip_R_rotateX";
	rename -uid "E908CFAE-40E3-1FFB-A87C-93B02D46EF16";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -15.560088157653809 2 -29.110324613143074
		 3 -53.583199740420177 4 -68.263185055116509 5 -70.413909302546045 6 -67.237061265196246
		 7 -59.405844502017722 8 -51.576467163086065 9 -53.870077820862051 10 -68.209235972863638
		 11 -79.315599677514101 12 -81.318461240398634 13 -80.859754513740512 14 -80.161417796076577
		 15 -79.79364013671875 16 -86.2529993870602 17 -95.847708863472519 18 -97.483633682250996
		 19 -90.613739855435611 20 -79.420531235915448 21 -65.248745149940305 22 -51.771751374685728
		 23 -41.842851153847278 24 -39.611774444580078 25 -39.611774444580078 26 -39.611774444580078
		 27 -39.611774444580078 28 -39.611774444580078 29 -39.611774444580078 30 -39.611774444580078
		 31 -39.611774444580078 32 -39.611774444580078 33 -39.611774444580078 34 -39.611774444580078
		 38 -15.560088157653809 39 -23.032770218026879 40 -39.210539499523513 41 -54.676711196899326
		 42 -65.649733338037819 43 -77.776741166052744 44 -95.93563840895952 45 -116.30265554913349
		 46 -129.02745295169726 47 -123.41726135253896 48 -104.90632048042428 49 -103.75507276548662
		 50 -98.150918009712441 51 -92.770639780317026 52 -86.930686249843234 53 -81.914616241455079
		 54 -79.79364013671875 55 -79.79364013671875 56 -79.79364013671875 57 -78.730599249761923
		 58 -76.147170820106524 59 -72.614656381412473 60 -68.839148392755192 61 -64.160410591787141
		 62 -57.944075326627676 63 -50.825228935441125 64 -44.283790343586311 65 -40.371189646331622
		 66 -39.611774444580078 67 -39.611774444580078 68 -39.611774444580078 69 -39.611774444580078
		 70 -39.611774444580078 71 -39.611774444580078 72 -39.611774444580078 73 -39.611774444580078
		 74 -39.611774444580078 75 -39.611774444580078 76 -39.611774444580078 80 -15.560088157653809
		 81 -31.664386271980547 82 -61.009849220991072 83 -78.506755638674022 84 -80.908889131714702
		 85 -73.654914633569163 86 -49.004044177897221 87 -18.382227683602725 88 -11.152929873859367
		 89 -36.462139245819081 90 -74.419455923449107 91 -100.27781639099128 92 -111.82278603877181
		 93 -121.45043433691195 94 -128.12711560791692 95 -130.91838374859947 96 -123.23119951815842
		 97 -102.76000327836901 98 -103.83631563769225 99 -96.169203222781036 100 -85.937863188406254
		 101 -75.063197205861499 102 -69.311080932617188 103 -78.269672802165971 104 -92.96975828078655
		 105 -96.871623815127805 106 -83.544491840158216 107 -68.023791903935262 108 -48.681942214039722
		 109 -30.225301268142925 110 -17.127004920025374 111 -13.95319938659668 112 -13.95319938659668
		 113 -13.95319938659668 114 -13.95319938659668 115 -13.95319938659668 116 -13.95319938659668
		 117 -13.95319938659668 118 -13.95319938659668 119 -13.95319938659668 120 -13.95319938659668
		 121 -13.95319938659668 122 -13.95319938659668 123 -13.95319938659668 127 -15.560088157653809
		 128 -21.835655748118867 129 -36.896057496000886 130 -54.307937671124257 131 -67.890866349207357
		 132 -76.431500658281593 133 -84.647971276199058 134 -95.943337115644638 135 -109.10783863388771
		 136 -121.54006456075423 137 -129.56070592130934 138 -125.76887109397639 139 -109.78408850261123
		 140 -97.444925720214755 141 -100.80278282139858 142 -98.346921249824476 143 -94.616557167598216
		 144 -91.079247982265287 145 -86.763679927923263 146 -82.213374312897102 147 -78.227035854521262
		 148 -74.802551243704158 149 -71.901162157632825 150 -70.003733509336186 151 -70.466913899905009
		 152 -74.448907430188186 153 -79.79364013671875 154 -89.606429385496725 155 -97.811570375117981
		 156 -97.054518419544763 157 -91.180794382254248 158 -81.996689029275089 159 -70.358560824069755
		 160 -58.138097455826035 161 -47.604688730069562 162 -40.788181349163928 163 -39.611774444580078
		 164 -39.611774444580078 165 -39.611774444580078 166 -39.611774444580078 167 -39.611774444580078
		 168 -39.611774444580078 169 -39.611774444580078 170 -39.611774444580078 171 -39.611774444580078
		 172 -39.611774444580078 173 -39.611774444580078 174 -39.611774444580078 175 -39.611774444580078;
createNode animCurveTA -n "J_hip_R_rotateY";
	rename -uid "9D8CB9DF-4E09-D794-FD48-AA84044C0697";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.925189256668091 2 3.099295574305013
		 3 4.0275231707430335 4 3.0762107928970819 5 2.5719449700470896 6 2.6960309539309528
		 7 2.003851382508187 8 0.30682215976718669 9 0.53817579407924454 10 2.0137783607010959
		 11 1.058409953717971 12 0.3033719519775151 13 0.43701195248057451 14 0.64040797765248803
		 15 0.74748170375823975 16 0.62579562587681281 17 3.8857941890590477 18 10.585516059875479
		 19 9.8961162903917863 20 4.870624163738519 21 2.3267884411687358 22 2.71184799224707
		 23 3.7178164827985865 24 3.9674968719482417 25 3.9674968719482417 26 3.9674968719482417
		 27 3.9674968719482417 28 3.9674968719482417 29 3.9674968719482417 30 3.9674968719482417
		 31 3.9674968719482417 32 3.9674968719482417 33 3.9674968719482417 34 3.9674968719482417
		 38 1.925189256668091 39 2.9762803614518671 40 4.4292115441901476 41 4.5177883911132897
		 42 3.3431871035496892 43 1.8578202000092519 44 1.9153852315739801 45 6.6496956432886787
		 46 14.36025516042292 47 27.508242034912225 48 38.958325116624671 49 22.682369583820673
		 50 10.338884404630708 51 4.0089100294195292 52 1.0803651949730819 53 0.60312967777252258
		 54 0.74748170375823975 55 0.74748170375823975 56 0.74748170375823975 57 1.0061867773850177
		 58 1.6028070815393953 59 2.3405560114705959 60 2.9877802290366984 61 3.5399572507629666
		 62 3.9980479108443845 63 4.1775724834398353 64 4.1293460967254898 65 4.0011189894530235
		 66 3.9674968719482417 67 3.9674968719482417 68 3.9674968719482417 69 3.9674968719482417
		 70 3.9674968719482417 71 3.9674968719482417 72 3.9674968719482417 73 3.9674968719482417
		 74 3.9674968719482417 75 3.9674968719482417 76 3.9674968719482417 80 1.925189256668091
		 81 3.0149628051231576 82 3.6827397348284792 83 1.5071906605544003 84 0.83214458986782136
		 85 3.4497427731089712 86 3.9898991229273664 87 2.3533197241352628 88 1.518089797554349
		 89 0.90716742977553178 90 7.0071717817183474 91 10.347117614746116 92 14.442768513647883
		 93 17.807824337862751 94 19.267269997432933 95 19.512488466973206 96 27.584531754822901
		 97 37.209258190790699 98 19.471723571387219 99 8.9434499091917097 100 2.9989547040490891
		 101 2.1899778464436412 102 2.9244413375854492 103 2.0298341387279217 104 3.6941189242976518
		 105 11.242073586163453 106 14.986331653492794 107 6.186719831658742 108 0.49924882980361329
		 109 0.94120040260224769 110 1.9736977119782262 111 2.1386263370513916 112 2.1386263370513916
		 113 2.1386263370513916 114 2.1386263370513916 115 2.1386263370513916 116 2.1386263370513916
		 117 2.1386263370513916 118 2.1386263370513916 119 2.1386263370513916 120 2.1386263370513916
		 121 2.1386263370513916 122 2.1386263370513916 123 2.1386263370513916 127 1.925189256668091
		 128 2.6610746144262771 129 3.8596036616516085 130 4.2735855816908019 131 3.1512491925063713
		 132 1.374158817366294 133 -0.10559229023331601 134 -0.86310862369277896 135 0.25821413066832494
		 136 4.2725538542718748 137 11.373201309916858 138 24.306665975361415 139 38.610762310028115
		 140 39.571310699462892 141 21.905198567191942 142 10.630082349241404 143 5.2853592968242875
		 144 1.8760007276587214 145 0.47471873964701505 146 0.46325735187238087 147 1.0692924022961452
		 148 1.7946793269594217 149 2.4150762345085415 150 2.7948629878722913 151 2.6985446906465884
		 152 1.900668009022767 153 0.74748170375823975 154 0.49476214305968058 155 4.8116118936103565
		 156 10.899698053567567 157 10.558084446668616 158 5.9377001481420866 159 2.6957027599038028
		 160 2.2661550491044697 161 3.0840971480933383 162 3.8338312702268196 163 3.9674968719482417
		 164 3.9674968719482417 165 3.9674968719482417 166 3.9674968719482417 167 3.9674968719482417
		 168 3.9674968719482417 169 3.9674968719482417 170 3.9674968719482417 171 3.9674968719482417
		 172 3.9674968719482417 173 3.9674968719482417 174 3.9674968719482417 175 3.9674968719482417;
createNode animCurveTA -n "J_hip_R_rotateZ";
	rename -uid "76A3D73C-4F15-9BA3-54C9-988F9A0B28B1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -7.5987935066223136 2 -8.4086011331778874
		 3 -10.562130753346967 4 -13.556161063369068 5 -14.039115123728905 6 -12.540384813291746
		 7 -10.036539561403874 8 -8.6522849349975708 9 -8.7575470728934892 10 -11.304904405044487
		 11 -15.10862744300546 12 -16.245042944037181 13 -16.241963655948638 14 -16.235510180161924
		 15 -16.231088638305668 16 -15.61202810509953 17 -11.820061226202473 18 -5.5690088248253051
		 19 -2.8596390909157456 20 -4.8365494756576997 21 -8.5000312786091587 22 -9.9339524765245795
		 23 -9.3706868076000056 24 -9.0300436019897461 25 -9.0300436019897461 26 -9.0300436019897461
		 27 -9.0300436019897461 28 -9.0300436019897461 29 -9.0300436019897461 30 -9.0300436019897461
		 31 -9.0300436019897461 32 -9.0300436019897461 33 -9.0300436019897461 34 -9.0300436019897461
		 38 -7.5987935066223136 39 -7.9647738603750851 40 -9.3168823026216874 41 -11.672601032257065
		 42 -13.609753538290619 43 -14.46537503957139 44 -13.888748626932795 45 -14.072179801058601
		 46 -19.544079944801148 47 -22.195305709838856 48 -13.424450348946289 49 -5.7072943774692577
		 50 -6.0945641350293336 51 -10.852994443029772 52 -14.688940410500495 53 -16.053864059448244
		 54 -16.231088638305668 55 -16.231088638305668 56 -16.231088638305668 57 -16.038936311429048
		 58 -15.564780978596955 59 -14.901052804333833 60 -14.154318632401582 61 -13.21425420144138
		 62 -12.048686620413863 63 -10.839935978014847 64 -9.7817978957599561 65 -9.1529919390410779
		 66 -9.0300436019897461 67 -9.0300436019897461 68 -9.0300436019897461 69 -9.0300436019897461
		 70 -9.0300436019897461 71 -9.0300436019897461 72 -9.0300436019897461 73 -9.0300436019897461
		 74 -9.0300436019897461 75 -9.0300436019897461 76 -9.0300436019897461 80 -7.5987935066223136
		 81 -8.5810184007753438 82 -10.90194652136733 83 -15.158318440143761 84 -15.869766595415518
		 85 -12.439966830898264 86 -7.5929324630247628 87 -8.0321186390701573 88 -8.2170486855446061
		 89 -5.3191181328746717 90 -0.35303773167788011 91 -6.5019447326660327 92 -10.053315970999455
		 93 -15.106543713813661 94 -20.166792479536173 95 -22.726769246249766 96 -20.467872238455222
		 97 -10.402140296498898 98 -5.3856073749462805 99 -7.0748147491985955 100 -11.63339642905053
		 101 -14.133019401459464 102 -14.250912666320801 103 -14.104806221976579 104 -11.415233160365188
		 105 -4.8717427842182452 106 4.9612884120536513 107 4.4429615614375919 108 -4.1378854891243746
		 109 -8.1735698086615329 110 -7.9714171758760486 111 -7.5418152809143066 112 -7.5418152809143066
		 113 -7.5418152809143066 114 -7.5418152809143066 115 -7.5418152809143066 116 -7.5418152809143066
		 117 -7.5418152809143066 118 -7.5418152809143066 119 -7.5418152809143066 120 -7.5418152809143066
		 121 -7.5418152809143066 122 -7.5418152809143066 123 -7.5418152809143066 127 -7.5987935066223136
		 128 -7.9928106990882153 129 -8.981967773925664 130 -11.017043217327263 131 -13.777524374106315
		 132 -15.583224618777095 133 -16.36804011979882 134 -16.478790174159872 135 -16.25824625450494
		 136 -17.044244897501837 137 -19.936862314465078 138 -22.253901323119777 139 -18.35514972209911
		 140 -7.1043989257811635 141 -4.410281882041291 142 -6.030136210279764 143 -9.6632622722216617
		 144 -13.484707430254778 145 -15.618783543213688 146 -16.242349641819388 147 -16.014904382609185
		 148 -15.45262509593184 149 -14.847038105549853 150 -14.415067368411286 151 -14.498307183387732
		 152 -15.310270186218277 153 -16.231088638305668 154 -15.545630999850561 155 -11.091048870459828
		 156 -5.1247097256704039 157 -2.4328830478099044 158 -3.9273339041747382 159 -7.2542354258246391
		 160 -9.5777461452183932 161 -9.8752372690670338 162 -9.2186087310184366 163 -9.0300436019897461
		 164 -9.0300436019897461 165 -9.0300436019897461 166 -9.0300436019897461 167 -9.0300436019897461
		 168 -9.0300436019897461 169 -9.0300436019897461 170 -9.0300436019897461 171 -9.0300436019897461
		 172 -9.0300436019897461 173 -9.0300436019897461 174 -9.0300436019897461 175 -9.0300436019897461;
createNode animCurveTA -n "J_jaw_rotateX";
	rename -uid "81C7EFA3-4AA4-9BA3-466A-57B70BCF344C";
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
	rename -uid "0E658D90-4057-1A28-D8FA-42BB8470D348";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 51.224819183349609 2 51.224819183349609
		 3 51.224819183349609 4 51.224819183349609 5 56.563673886068919 6 75.678793571505523
		 7 98.430630387260607 8 112.24617980957014 9 115.42205810546876 10 115.42205810546876
		 11 115.42205810546876 12 114.25786533949302 13 97.170311612673345 14 73.403819729844031
		 15 59.910724639892578 16 59.910724639892578 17 59.910724639892578 18 59.960749603271488
		 19 60.536575323387055 20 60.853240630832659 21 59.37355886631925 22 55.882555583983013
		 23 52.169348359918907 24 51.224819183349609 25 51.224819183349609 26 51.224819183349609
		 27 51.224819183349609 28 51.224819183349609 29 51.224819183349609 30 51.224819183349609
		 31 51.224819183349609 32 51.224819183349609 33 51.224819183349609 34 51.224819183349609
		 38 52.287189483642578 39 64.485803936805851 40 87.686163845672908 41 106.79834167480463
		 42 114.19213591766351 43 127.18923570573173 44 148.92484489923612 45 156.20317761977833
		 46 154.50620033338768 47 154.04050964355469 48 154.53690507285447 49 148.21242430873787
		 50 115.42205810546876 51 115.42205810546876 52 115.42205810546876 53 115.42205810546876
		 54 110.40043424603705 55 86.025740738986215 56 59.910724639892578 57 52.901835020276145
		 58 51.771243166728894 59 51.538003540476979 60 51.224819183349609 61 51.224819183349609
		 62 51.224819183349609 63 51.224819183349609 64 51.224819183349609 65 51.224819183349609
		 66 51.224819183349609 67 51.224819183349609 68 51.224819183349609 69 51.224819183349609
		 70 51.224819183349609 71 51.224819183349609 72 51.224819183349609 73 51.224819183349609
		 74 51.224819183349609 75 51.224819183349609 76 51.224819183349609 80 51.224819183349609
		 81 66.343924500108756 82 92.631257839611521 83 111.71623932673012 84 111.37106290596685
		 85 97.54619766167869 86 80.528703686704489 87 65.204085367747808 88 62.47518275137498
		 89 78.902669406540539 90 102.03893370975149 91 115.12420730590817 92 105.78794684932667
		 93 89.50545281948385 94 73.126144574499392 95 62.125682492056747 96 58.477812921335904
		 97 58.039076492332285 98 59.007404334496492 99 59.997466681811261 100 59.584435617599361
		 101 55.3721023611796 102 51.224819183349609 103 56.64003115980961 104 60.573130582348831
		 105 59.958825434276037 106 60.527363385711396 107 60.867129360752038 108 59.429710657301413
		 109 56.001374439706609 110 52.268154292567282 111 51.224819183349609 112 51.224819183349609
		 113 51.224819183349609 114 51.224819183349609 115 51.224819183349609 116 51.224819183349609
		 117 51.224819183349609 118 51.224819183349609 119 51.224819183349609 120 51.224819183349609
		 121 51.224819183349609 122 51.224819183349609 123 51.224819183349609 127 51.224819183349609
		 128 51.917129029585361 129 53.31573806060738 130 54.326512300505925 131 54.926373434767441
		 132 56.887667808308763 133 63.020863556351102 134 74.021594324436364 135 87.389349505755462
		 136 100.7609468296599 137 111.61471097148191 138 115.42205810546876 139 115.42205810546876
		 140 115.42205810546876 141 115.42205810546876 142 115.42205810546876 143 119.52436821883057
		 144 127.99656348786365 145 133.59636749464801 146 132.41304593878377 147 131.40633816933146
		 148 132.00347862983236 149 129.72091977286817 150 122.39651987151696 151 106.75583164200501
		 152 79.104033976726711 153 51.224819183349609 154 56.974944770404321 155 60.696687832021354
		 156 59.981983407051381 157 60.488296580167052 158 60.899428635130121 159 60.212352630840662
		 160 57.836323226130766 161 54.445345409354388 162 51.728294139077057 163 51.224819183349609
		 164 51.224819183349609 165 51.224819183349609 166 51.224819183349609 167 51.224819183349609
		 168 51.224819183349609 169 51.224819183349609 170 51.224819183349609 171 51.224819183349609
		 172 51.224819183349609 173 51.224819183349609 174 51.224819183349609 175 51.224819183349609;
createNode animCurveTA -n "J_knee_L_rotateY";
	rename -uid "0EA07D6D-4DB9-42FD-ED2B-398505584934";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 5.2895197868347168 2 5.2895197868347168
		 3 5.2895197868347168 4 5.2895197868347168 5 5.8408142780377856 6 7.8146583596509815
		 7 10.164032776807421 8 11.590638008117656 9 11.918581962585449 10 11.918581962585449
		 11 11.918581962585449 12 11.798366408377252 13 10.033890840164169 14 7.5797425578662443
		 15 6.1864333152770996 16 6.1864333152770996 17 6.1864333152770996 18 6.1915989866256727
		 19 6.2510595976965755 20 6.2837583126780538 21 6.130965331282952 22 5.770481477892516
		 23 5.3870521013428547 24 5.2895197868347168 25 5.2895197868347168 26 5.2895197868347168
		 27 5.2895197868347168 28 5.2895197868347168 29 5.2895197868347168 30 5.2895197868347168
		 31 5.2895197868347168 32 5.2895197868347168 33 5.2895197868347168 34 5.2895197868347168
		 38 5.3992204666137695 39 6.6588604054913221 40 9.0545494164221179 41 11.028089656829827
		 42 11.791579284667961 43 13.133671457594676 44 17.443537389773141 45 20.072608028697292
		 46 19.289018089881562 47 19.073981246948247 48 19.303193539444273 49 16.382817974579552
		 50 11.918581962585449 51 11.918581962585449 52 11.918581962585449 53 11.918581962585449
		 54 11.400044756509795 55 8.8830928419002007 56 6.1864333152770996 57 5.4626894351122326
		 58 5.3459435992986979 59 5.3218590862957802 60 5.2895197868347168 61 5.2895197868347168
		 62 5.2895197868347168 63 5.2895197868347168 64 5.2895197868347168 65 5.2895197868347168
		 66 5.2895197868347168 67 5.2895197868347168 68 5.2895197868347168 69 5.2895197868347168
		 70 5.2895197868347168 71 5.2895197868347168 72 5.2895197868347168 73 5.2895197868347168
		 74 5.2895197868347168 75 5.2895197868347168 76 5.2895197868347168 80 5.2895197868347168
		 81 6.8507311508412441 82 9.5651837300828486 83 11.535915586173942 84 11.500272590108471
		 85 10.072704985071191 86 8.3154640767444619 87 6.7330307071306352 88 6.4512415889063641
		 89 8.1475583434025864 90 10.536628900905075 91 11.887825632095334 92 10.923755213138197
		 93 9.2424106662898069 94 7.5510694175340234 95 6.4151521322021772 96 6.0384699184189037
		 97 5.9931656680646404 98 6.0931558276840621 99 6.1953903984634229 100 6.1527405656255842
		 101 5.717771482439276 102 5.2895197868347168 103 5.84869875510371 104 6.2548340495419348
		 105 6.1914002933337979 106 6.2501083617210389 107 6.2851924725756758 108 6.136763604963515
		 109 5.7827508076210421 110 5.3972549105793481 111 5.2895197868347168 112 5.2895197868347168
		 113 5.2895197868347168 114 5.2895197868347168 115 5.2895197868347168 116 5.2895197868347168
		 117 5.2895197868347168 118 5.2895197868347168 119 5.2895197868347168 120 5.2895197868347168
		 121 5.2895197868347168 122 5.2895197868347168 123 5.2895197868347168 127 5.2895197868347168
		 128 5.3610079940143862 129 5.505429840932897 130 5.609802937872554 131 5.6717451098192315
		 132 5.8742702293509392 133 6.5075888721766635 134 7.6435341254772826 135 9.0239002011661711
		 136 10.404662715469117 137 11.525432145498234 138 11.918581962585449 139 11.918581962585449
		 140 11.918581962585449 141 11.918581962585449 142 11.918581962585449 143 12.342190764325
		 144 13.217036493701977 145 13.795277092992043 146 13.673086451990262 147 13.569133038674085
		 148 13.630794731468571 149 13.395095213180893 150 12.638770923155898 151 11.023700031468666
		 152 8.1683517491943078 153 5.2895197868347168 154 5.8832822034318486 155 6.2675927232511972
		 156 6.1937916365304364 157 6.2460742195518248 158 6.2885278659260191 159 6.217579664066939
		 160 5.9722291807556669 161 5.6220735423358121 162 5.3415086735551842 163 5.2895197868347168
		 164 5.2895197868347168 165 5.2895197868347168 166 5.2895197868347168 167 5.2895197868347168
		 168 5.2895197868347168 169 5.2895197868347168 170 5.2895197868347168 171 5.2895197868347168
		 172 5.2895197868347168 173 5.2895197868347168 174 5.2895197868347168 175 5.2895197868347168;
createNode animCurveTA -n "J_knee_L_rotateZ";
	rename -uid "E6879632-4AE4-A11A-39F3-499256CF1429";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -16.821529388427734 2 -16.821529388427734
		 3 -16.821529388427734 4 -16.821529388427734 5 -18.574734937809794 6 -24.851879021610301
		 7 -32.323269530494137 8 -36.860105743408141 9 -37.903022766113281 10 -37.903022766113281
		 11 -37.903022766113281 12 -37.520717511420273 13 -31.909395796196527 14 -24.104809053849237
		 15 -19.673860549926758 16 -19.673860549926758 17 -19.673860549926758 18 -19.690288028717042
		 19 -19.879381410803106 20 -19.983370083735103 21 -19.497462678933644 22 -18.351065144052296
		 23 -17.131697667699278 24 -16.821529388427734 25 -16.821529388427734 26 -16.821529388427734
		 27 -16.821529388427734 28 -16.821529388427734 29 -16.821529388427734 30 -16.821529388427734
		 31 -16.821529388427734 32 -16.821529388427734 33 -16.821529388427734 34 -16.821529388427734
		 38 -17.17039680480957 39 -21.176253333529644 40 -28.794933292239975 41 -35.071110305786107
		 42 -37.499132146199528 43 -41.767203097648114 44 -38.241800814407924 45 -29.737973759242564
		 46 -32.919461701318504 47 -33.79253837585447 48 -32.861905447059783 49 -44.719033228446115
		 50 -37.903022766113281 51 -37.903022766113281 52 -37.903022766113281 53 -37.903022766113281
		 54 -36.253990269745209 55 -28.249674697594003 56 -19.673860549926758 57 -17.372236771082385
		 58 -17.000966629089952 59 -16.924373082919999 60 -16.821529388427734 61 -16.821529388427734
		 62 -16.821529388427734 63 -16.821529388427734 64 -16.821529388427734 65 -16.821529388427734
		 66 -16.821529388427734 67 -16.821529388427734 68 -16.821529388427734 69 -16.821529388427734
		 70 -16.821529388427734 71 -16.821529388427734 72 -16.821529388427734 73 -16.821529388427734
		 74 -16.821529388427734 75 -16.821529388427734 76 -16.821529388427734 80 -16.821529388427734
		 81 -21.78643365318197 82 -30.418834074957001 83 -36.686080774466205 84 -36.572730509258456
		 85 -32.03283286908853 86 -26.444521571020712 87 -21.412127559914907 88 -20.515993356527108
		 89 -25.9105547962359 90 -33.508186099077669 91 -37.805212593078608 92 -34.73931168281058
		 93 -29.392363865108791 94 -24.013623665595524 95 -20.401222631186887 96 -19.203310944279846
		 97 -19.059236829337621 98 -19.377222481766527 99 -19.702345378551353 100 -19.566711491816712
		 101 -18.183439715249222 102 -16.821529388427734 103 -18.599809376317616 104 -19.891386004916669
		 105 -19.689656159281732 106 -19.876356330156323 107 -19.98793098031339 108 -19.515902129421427
		 109 -18.390083610378966 110 -17.164144244888213 111 -16.821529388427734 112 -16.821529388427734
		 113 -16.821529388427734 114 -16.821529388427734 115 -16.821529388427734 116 -16.821529388427734
		 117 -16.821529388427734 118 -16.821529388427734 119 -16.821529388427734 120 -16.821529388427734
		 121 -16.821529388427734 122 -16.821529388427734 123 -16.821529388427734 127 -16.821529388427734
		 128 -17.048873031927606 129 -17.508157614908246 130 -17.840081465743022 131 -18.037068586382738
		 132 -18.681130075316808 133 -20.69518698584875 134 -24.307676045424287 135 -28.697463880663044
		 136 -33.088514868532002 137 -36.652740935963017 138 -37.903022766113281 139 -37.903022766113281
		 140 -37.903022766113281 141 -37.903022766113281 142 -37.903022766113281 143 -39.250163104329765
		 144 -42.032314959425435 145 -43.871215459953369 146 -43.482629399411529 147 -43.152040894735428
		 148 -43.348135035855428 149 -42.59857284808156 150 -40.193339953383578 151 -35.057152558309724
		 152 -25.976680754841563 153 -16.821529388427734 154 -18.70979045211865 155 -19.931960572648201
		 156 -19.697260523856901 157 -19.863526783279013 158 -19.998537514547913 159 -19.772909874818758
		 160 -18.992654752382624 161 -17.879104929712355 162 -16.986863496803096 163 -16.821529388427734
		 164 -16.821529388427734 165 -16.821529388427734 166 -16.821529388427734 167 -16.821529388427734
		 168 -16.821529388427734 169 -16.821529388427734 170 -16.821529388427734 171 -16.821529388427734
		 172 -16.821529388427734 173 -16.821529388427734 174 -16.821529388427734 175 -16.821529388427734;
createNode animCurveTA -n "J_knee_R_rotateX";
	rename -uid "DFEC1272-4AB2-E378-EDCE-079D28E0DA98";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 52.287189483642578 2 62.787258147155399
		 3 71.199592632896866 4 64.536026369456337 5 62.163820864466622 6 69.91469350457163
		 7 76.915724199917818 8 78.611413635253911 9 79.761412398617239 10 78.988385332957392
		 11 68.796488493478151 12 61.228214263916009 13 61.228214263916009 14 61.228214263916009
		 15 61.228214263916009 16 74.744400960300112 17 98.608780854828709 18 115.91521240234374
		 19 115.78374112314118 20 104.65416112569562 21 87.683720716671374 22 69.570002011247055
		 23 54.763958755804524 24 51.224819183349609 25 51.224819183349609 26 51.224819183349609
		 27 51.224819183349609 28 51.224819183349609 29 51.224819183349609 30 51.224819183349609
		 31 51.224819183349609 32 51.224819183349609 33 51.224819183349609 34 51.224819183349609
		 38 52.287189483642578 39 56.926080161613669 40 62.63335915150283 41 60.965465316772502
		 42 58.069673542658371 43 68.488233471316804 44 89.252056810963126 45 109.77781776770742
		 46 124.16859679911732 47 138.05120788574229 48 147.07596570953058 49 130.33437977806386
		 50 115.37958704485172 51 99.43515498818185 52 81.211607948744273 53 66.967809677123995
		 54 61.228214263916009 55 61.228214263916009 56 61.228214263916009 57 60.992145954524581
		 58 60.490425411535782 59 59.966134958510509 60 59.968461632809664 61 60.311229790784871
		 62 59.72360767634386 63 57.394748183994849 64 54.165592426183295 65 51.73679198496194
		 66 51.224819183349609 67 51.224819183349609 68 51.224819183349609 69 51.224819183349609
		 70 51.224819183349609 71 51.224819183349609 72 51.224819183349609 73 51.224819183349609
		 74 51.224819183349609 75 51.224819183349609 76 51.224819183349609 80 52.287189483642578
		 81 66.18926193625272 82 77.845520581245452 83 68.781476853607415 84 65.521448219208466
		 85 80.774700541691033 86 86.52504879278392 87 69.838211799154649 88 63.727310898563459
		 89 88.971615156543507 90 112.89261553467558 91 115.6494464874268 92 121.3172190065611
		 93 126.43544841407589 94 129.68452209282569 95 130.94211172461996 96 137.3919603505426
		 97 144.70512408301934 98 126.7497515300698 99 111.4716091649845 100 91.429905299718726
		 101 70.951888116428009 102 59.910724639892578 103 73.496387399322998 104 97.071555836638652
		 105 116.97099183029054 106 126.07318709639139 107 117.16028394718879 108 96.771442718651826
		 109 75.016880334477861 110 57.045364178021913 111 52.287189483642578 112 52.287189483642578
		 113 52.287189483642578 114 52.287189483642578 115 52.287189483642578 116 52.287189483642578
		 117 52.287189483642578 118 52.287189483642578 119 52.287189483642578 120 52.287189483642578
		 121 52.287189483642578 122 52.287189483642578 123 52.287189483642578 127 52.287189483642578
		 128 57.364935885682158 129 66.442197892412779 130 70.424965975609027 131 66.20089190611381
		 132 60.690710524539533 133 65.088244738765454 134 78.274738316127284 135 93.315379402277514
		 136 107.80229920196567 137 120.83239952311217 138 134.82732355190529 139 147.41233050482614
		 140 147.2082907714844 141 129.34713741066116 142 115.78827158011252 143 104.10152067238958
		 144 89.995736015274773 145 76.249579754076919 146 65.578691884250006 147 60.235347913625276
		 148 58.991582214160836 149 59.229164733366098 150 59.695135298850595 151 59.808077176888787
		 152 59.7986726406318 153 61.228214263916009 154 78.910011595778087 155 102.56323529560014
		 156 116.50728958065977 157 116.99036329142251 158 107.97864581499611 159 94.339445526502445
		 160 78.631047127101027 161 63.608756090280963 162 53.112981214789258 163 51.224819183349609
		 164 51.224819183349609 165 51.224819183349609 166 51.224819183349609 167 51.224819183349609
		 168 51.224819183349609 169 51.224819183349609 170 51.224819183349609 171 51.224819183349609
		 172 51.224819183349609 173 51.224819183349609 174 51.224819183349609 175 51.224819183349609;
createNode animCurveTA -n "J_knee_R_rotateY";
	rename -uid "0389B133-4333-FBF8-D15F-2DB396FBEFFC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -5.3992204666137695 2 -6.4834669309992403
		 3 -7.3521320503353875 4 -6.6640460731092972 5 -6.4190901945571976 6 -7.2194523629332998
		 7 -7.942384495937902 8 -8.1174830856323243 9 -8.2362327702333271 10 -8.1564094751428584
		 11 -7.1039852508578107 12 -6.3224787712097168 13 -6.3224787712097168 14 -6.3224787712097168
		 15 -6.3224787712097168 16 -7.7181713951972748 17 -10.182428389082169 18 -11.96950555038452
		 19 -11.955929744805619 20 -10.806679377223359 21 -9.0542975259735794 22 -7.1838587343974414
		 23 -5.6549739744387475 24 -5.2895197868347168 25 -5.2895197868347168 26 -5.2895197868347168
		 27 -5.2895197868347168 28 -5.2895197868347168 29 -5.2895197868347168 30 -5.2895197868347168
		 31 -5.2895197868347168 32 -5.2895197868347168 33 -5.2895197868347168 34 -5.2895197868347168
		 38 -5.3992204666137695 39 -5.8782366186056008 40 -6.4675750988064955 41 -6.2953467082977346
		 42 -5.9963248302936432 43 -7.0721545534104955 44 -9.2162450732171362 45 -11.335752759453365
		 46 -12.821757201414526 47 -14.537632789611829 48 -15.858050831473605 49 -13.565155303098699
		 50 -11.914196364822798 51 -10.267760684715242 52 -8.3859809784224133 53 -6.9151539802551243
		 54 -6.3224787712097168 55 -6.3224787712097168 56 -6.3224787712097168 57 -6.2981021246614093
		 58 -6.2462938471391904 59 -6.1921553238557312 60 -6.1923953425219267 61 -6.2277902119500297
		 62 -6.1671116484225212 63 -5.9266314256635217 64 -5.5931863614947233 65 -5.3423861934944066
		 66 -5.2895197868347168 67 -5.2895197868347168 68 -5.2895197868347168 69 -5.2895197868347168
		 70 -5.2895197868347168 71 -5.2895197868347168 72 -5.2895197868347168 73 -5.2895197868347168
		 74 -5.2895197868347168 75 -5.2895197868347168 76 -5.2895197868347168 80 -5.3992204666137695
		 81 -6.834760870003791 82 -8.038396312832834 83 -7.1024352649624598 84 -6.7658017998941888
		 85 -8.3408658251912549 86 -8.9346516440940551 87 -7.2115545920936608 88 -6.5805374301921313
		 89 -9.187286259047232 90 -11.65738968722474 91 -11.942062282562258 92 -12.527321434949938
		 93 -13.055834580532139 94 -13.391336267138422 95 -13.521196080296622 96 -14.203622584014516
		 97 -15.476540264345337 98 -13.088290012410701 99 -11.51065519432799 100 -9.4411314937269637
		 101 -7.326553475459435 102 -6.1864333152770996 103 -7.58930076576251 104 -10.023693348668065
		 105 -12.078526280066184 106 -13.018426695857729 107 -12.098072452202533 108 -9.9927032937484537
		 109 -7.7463084335197427 110 -5.8905536895260688 111 -5.3992204666137695 112 -5.3992204666137695
		 113 -5.3992204666137695 114 -5.3992204666137695 115 -5.3992204666137695 116 -5.3992204666137695
		 117 -5.3992204666137695 118 -5.3992204666137695 119 -5.3992204666137695 120 -5.3992204666137695
		 121 -5.3992204666137695 122 -5.3992204666137695 123 -5.3992204666137695 127 -5.3992204666137695
		 128 -5.9235533882549589 129 -6.8608795585691054 130 -7.2721432951214435 131 -6.8359620310483704
		 132 -6.2669754485881226 133 -6.7210689513263819 134 -8.0827177040982452 135 -9.6358269392641311
		 136 -11.131759061643088 137 -12.477258082001786 138 -14.09047381304002 139 -16.013367892163142
		 140 -15.919150993347165 141 -13.481100215171194 142 -11.956397474739047 143 -10.749613606350776
		 144 -9.2930383998739838 145 -7.8735980268412797 146 -6.771712861000271 147 -6.2199545563082301
		 148 -6.0915221499228966 149 -6.1160549117460556 150 -6.1641713463110586 151 -6.1758338375002353
		 152 -6.1748627440653694 153 -6.3224787712097168 154 -8.1483164418125007 155 -10.590769167501048
		 156 -12.030643703013046 157 -12.080526755230766 158 -11.149968854405028 159 -9.7415733387072763
		 160 -8.1195100371914783 161 -6.5682950701093183 162 -5.4844927162069794 163 -5.2895197868347168
		 164 -5.2895197868347168 165 -5.2895197868347168 166 -5.2895197868347168 167 -5.2895197868347168
		 168 -5.2895197868347168 169 -5.2895197868347168 170 -5.2895197868347168 171 -5.2895197868347168
		 172 -5.2895197868347168 173 -5.2895197868347168 174 -5.2895197868347168 175 -5.2895197868347168;
createNode animCurveTA -n "J_knee_R_rotateZ";
	rename -uid "D399B6A6-4A68-BD7C-0145-89A29718652D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 17.17039680480957 2 20.618473730749027
		 3 23.380970729248808 4 21.192746214553551 5 20.413746422483015 6 22.959027368426231
		 7 25.258069032313866 8 25.8149093170166 9 26.192554216620046 10 25.938702275648403
		 11 22.591824302057002 12 20.10650634765625 13 20.10650634765625 14 20.10650634765625
		 15 20.10650634765625 16 24.545035371279447 17 32.381771813490019 18 38.064967445373533
		 19 38.02179334866274 20 34.366990198945508 21 28.794132716575554 22 22.845833582837511
		 23 17.983732833343282 24 16.821529388427734 25 16.821529388427734 26 16.821529388427734
		 27 16.821529388427734 28 16.821529388427734 29 16.821529388427734 30 16.821529388427734
		 31 16.821529388427734 32 16.821529388427734 33 16.821529388427734 34 16.821529388427734
		 38 17.17039680480957 39 18.693744101602206 40 20.567936473593409 41 20.020222434997578
		 42 19.069284796078964 43 22.490597220037074 44 29.309151991338211 45 36.049527533498669
		 46 40.775262982381427 47 44.775835113525417 48 46.849658041185258 49 42.5601052116277
		 50 37.889075850077901 51 32.653142263813898 52 26.668778602587089 53 21.991309471130361
		 54 20.10650634765625 55 20.10650634765625 56 20.10650634765625 57 20.028983940697042
		 58 19.86422584869424 59 19.692057109438643 60 19.69282048899138 61 19.805381265114764
		 62 19.61241489058774 63 18.847648077091382 64 17.787237662891958 65 16.989654145106972
		 66 16.821529388427734 67 16.821529388427734 68 16.821529388427734 69 16.821529388427734
		 70 16.821529388427734 71 16.821529388427734 72 16.821529388427734 73 16.821529388427734
		 74 16.821529388427734 75 16.821529388427734 76 16.821529388427734 80 17.17039680480957
		 81 21.735645461663129 82 25.563400785957075 83 22.586893820048985 84 21.516345857341268
		 85 26.525304055317772 86 28.413638820709014 87 22.933911475940683 88 20.927175172845509
		 89 29.217058694686209 90 37.07238533858385 91 37.977693939208997 92 39.838911699752423
		 93 41.519667659963872 94 42.586617542844238 95 42.999593561668782 96 45.088702572640905
		 97 46.577232201894091 98 41.62288186585495 99 36.605749168182058 100 30.024327108130176
		 101 23.299627254349904 102 19.673860549926758 103 24.135205296000613 104 31.876966732930171
		 105 38.411671064873119 106 41.400704638481137 107 38.473830505189419 108 31.778415357407255
		 109 24.634515897867637 110 18.732914500632312 111 17.17039680480957 112 17.17039680480957
		 113 17.17039680480957 114 17.17039680480957 115 17.17039680480957 116 17.17039680480957
		 117 17.17039680480957 118 17.17039680480957 119 17.17039680480957 120 17.17039680480957
		 121 17.17039680480957 122 17.17039680480957 123 17.17039680480957 127 17.17039680480957
		 128 18.837859450865686 129 21.818708517987695 130 23.126592100676252 131 21.739465949353708
		 132 19.929997733273463 133 21.374087253938775 134 25.704351365381378 135 30.643490603344816
		 136 35.400797151701894 137 39.679703709908864 138 43.871357595057873 139 46.219050254140562
		 140 46.601582916259773 141 42.257486050031901 142 38.02328210668184 143 34.185510994025684
		 144 29.553366207844665 145 25.039316592161377 146 21.535143116235719 147 19.780462558712276
		 148 19.372026657347778 149 19.450045478073921 150 19.603064043485389 151 19.640152234126919
		 152 19.637063345111148 153 20.10650634765625 154 25.912965504675554 155 33.68036098723168
		 156 38.259396542189059 157 38.418032249961577 158 35.458707192281452 159 30.979781109358136
		 160 25.821357204962794 161 20.888242789214971 162 17.441574245070097 163 16.821529388427734
		 164 16.821529388427734 165 16.821529388427734 166 16.821529388427734 167 16.821529388427734
		 168 16.821529388427734 169 16.821529388427734 170 16.821529388427734 171 16.821529388427734
		 172 16.821529388427734 173 16.821529388427734 174 16.821529388427734 175 16.821529388427734;
createNode animCurveTA -n "J_pelvis_rotateX";
	rename -uid "05B8D08E-40E5-C951-8927-FC8BCE7AA793";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.5199999809265137 2 2.5199999809265137
		 3 2.5199999809265137 4 2.5199999809265137 5 2.5199999809265137 6 2.5199999809265137
		 7 2.5199999809265137 8 2.5199999809265137 9 2.5199999809265137 10 2.5199999809265137
		 11 2.5199999809265137 12 2.4881131894199151 13 2.0103417073381546 14 1.28301647430537
		 15 0.8999999761581422 16 0.8999999761581422 17 0.8999999761581422 18 0.8999999761581422
		 19 0.8999999761581422 20 0.8999999761581422 21 0.8999999761581422 22 0.8999999761581422
		 23 0.8999999761581422 24 0.8999999761581422 25 0.8999999761581422 26 0.8999999761581422
		 27 0.8999999761581422 28 0.8999999761581422 29 0.8999999761581422 30 0.8999999761581422
		 31 0.8999999761581422 32 0.8999999761581422 33 0.8999999761581422 34 0.8999999761581422
		 38 2.5199999809265137 39 2.5199999809265137 40 2.5199999809265137 41 2.5199999809265137
		 42 2.5199999809265137 43 2.5199999809265137 44 2.5199999809265137 45 2.5199999809265137
		 46 2.5199999809265137 47 2.408625001907347 48 1.9027626002157119 49 1.239714846902352
		 50 0.8999999761581422 51 0.8999999761581422 52 0.8999999761581422 53 0.8999999761581422
		 54 0.8999999761581422 55 0.8999999761581422 56 0.8999999761581422 57 0.8999999761581422
		 58 0.8999999761581422 59 0.8999999761581422 60 0.8999999761581422 61 0.8999999761581422
		 62 0.8999999761581422 63 0.8999999761581422 64 0.8999999761581422 65 0.8999999761581422
		 66 0.8999999761581422 67 0.8999999761581422 68 0.8999999761581422 69 0.8999999761581422
		 70 0.8999999761581422 71 0.8999999761581422 72 0.8999999761581422 73 0.8999999761581422
		 74 0.8999999761581422 75 0.8999999761581422 76 0.8999999761581422 80 2.5199999809265137
		 81 2.5199999809265137 82 2.5199999809265137 83 2.5199999809265137 84 2.5199999809265137
		 85 2.5199999809265137 86 2.5199999809265137 87 2.5199999809265137 88 2.5199999809265137
		 89 2.5199999809265137 90 2.5199999809265137 91 2.5199999809265137 92 2.5199999809265137
		 93 2.5199999809265137 94 2.5199999809265137 95 2.5199999809265137 96 2.25190427790998
		 97 1.6404735326412143 98 1.1070681229984869 99 0.8999999761581422 100 0.8999999761581422
		 101 0.8999999761581422 102 0.8999999761581422 103 0.8999999761581422 104 0.8999999761581422
		 105 0.8999999761581422 106 0.8999999761581422 107 0.8999999761581422 108 0.8999999761581422
		 109 0.8999999761581422 110 0.8999999761581422 111 0.8999999761581422 112 0.8999999761581422
		 113 0.8999999761581422 114 0.8999999761581422 115 0.8999999761581422 116 0.8999999761581422
		 117 0.8999999761581422 118 0.8999999761581422 119 0.8999999761581422 120 0.8999999761581422
		 121 0.8999999761581422 122 0.8999999761581422 123 0.8999999761581422 127 2.5199999809265137
		 128 2.5199999809265137 129 2.5199999809265137 130 2.5199999809265137 131 2.5199999809265137
		 132 2.5199999809265137 133 2.4755844620600018 134 2.2452326500302262 135 1.8351128907234058
		 136 1.3760346932538816 137 1.0148257460270316 138 0.8999999761581422 139 0.8999999761581422
		 140 0.8999999761581422 141 0.8999999761581422 142 0.8999999761581422 143 0.8999999761581422
		 144 0.8999999761581422 145 0.8999999761581422 146 0.8999999761581422 147 0.8999999761581422
		 148 0.8999999761581422 149 0.8999999761581422 150 0.8999999761581422 151 0.8999999761581422
		 152 0.8999999761581422 153 0.8999999761581422 154 0.8999999761581422 155 0.8999999761581422
		 156 0.8999999761581422 157 0.8999999761581422 158 0.8999999761581422 159 0.8999999761581422
		 160 0.8999999761581422 161 0.8999999761581422 162 0.8999999761581422 163 0.8999999761581422
		 164 0.8999999761581422 165 0.8999999761581422 166 0.8999999761581422 167 0.8999999761581422
		 168 0.8999999761581422 169 0.8999999761581422 170 0.8999999761581422 171 0.8999999761581422
		 172 0.8999999761581422 173 0.8999999761581422 174 0.8999999761581422 175 0.8999999761581422;
createNode animCurveTL -n "J_pelvis_translateY";
	rename -uid "FD1B391A-49C1-B0AE-A910-D7AC516DD598";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 88.295074462890625 2 88.295074462890625
		 3 88.295074462890625 4 88.295074462890625 5 88.295074462890625 6 88.295074462890625
		 7 88.295074462890625 8 88.295074462890625 9 88.295074462890625 10 88.295074462890625
		 11 88.295074462890625 12 88.295074462890625 13 88.295074462890625 14 88.295074462890625
		 15 88.295074462890625 16 88.295074462890625 17 88.295074462890625 18 88.295074462890625
		 19 88.295074462890625 20 88.295074462890625 21 88.295074462890625 22 88.295074462890625
		 23 88.295074462890625 24 88.295074462890625 25 88.295074462890625 26 88.295074462890625
		 27 88.295074462890625 28 88.295074462890625 29 88.295074462890625 30 88.295074462890625
		 31 88.295074462890625 32 88.295074462890625 33 88.295074462890625 34 88.295074462890625
		 38 88.295074462890625 39 88.295074462890625 40 88.295074462890625 41 88.295074462890625
		 42 88.295074462890625 43 88.295074462890625 44 88.295074462890625 45 88.295074462890625
		 46 88.295074462890625 47 88.295074462890625 48 88.295074462890625 49 88.295074462890625
		 50 88.295074462890625 51 88.295074462890625 52 88.295074462890625 53 88.295074462890625
		 54 88.295074462890625 55 88.295074462890625 56 88.295074462890625 57 88.295074462890625
		 58 88.295074462890625 59 88.295074462890625 60 88.295074462890625 61 88.295074462890625
		 62 88.295074462890625 63 88.295074462890625 64 88.295074462890625 65 88.295074462890625
		 66 88.295074462890625 67 88.295074462890625 68 88.295074462890625 69 88.295074462890625
		 70 88.295074462890625 71 88.295074462890625 72 88.295074462890625 73 88.295074462890625
		 74 88.295074462890625 75 88.295074462890625 76 88.295074462890625 80 88.295074462890625
		 81 88.295074462890625 82 88.295074462890625 83 88.295074462890625 84 88.295074462890625
		 85 88.295074462890625 86 88.295074462890625 87 88.295074462890625 88 88.295074462890625
		 89 88.295074462890625 90 88.295074462890625 91 88.295074462890625 92 88.295074462890625
		 93 88.295074462890625 94 88.295074462890625 95 88.295074462890625 96 88.295074462890625
		 97 88.295074462890625 98 88.295074462890625 99 88.295074462890625 100 88.295074462890625
		 101 88.295074462890625 102 88.295074462890625 103 88.295074462890625 104 88.295074462890625
		 105 88.295074462890625 106 88.295074462890625 107 88.295074462890625 108 88.295074462890625
		 109 88.295074462890625 110 88.295074462890625 111 88.295074462890625 112 88.295074462890625
		 113 88.295074462890625 114 88.295074462890625 115 88.295074462890625 116 88.295074462890625
		 117 88.295074462890625 118 88.295074462890625 119 88.295074462890625 120 88.295074462890625
		 121 88.295074462890625 122 88.295074462890625 123 88.295074462890625 127 88.295074462890625
		 128 88.295074462890625 129 88.295074462890625 130 88.295074462890625 131 88.295074462890625
		 132 88.295074462890625 133 88.295074462890625 134 88.295074462890625 135 88.295074462890625
		 136 88.295074462890625 137 88.295074462890625 138 88.295074462890625 139 88.295074462890625
		 140 88.295074462890625 141 88.295074462890625 142 88.295074462890625 143 88.295074462890625
		 144 88.295074462890625 145 88.295074462890625 146 88.295074462890625 147 88.295074462890625
		 148 88.295074462890625 149 88.295074462890625 150 88.295074462890625 151 88.295074462890625
		 152 88.295074462890625 153 88.295074462890625 154 88.295074462890625 155 88.295074462890625
		 156 88.295074462890625 157 88.295074462890625 158 88.295074462890625 159 88.295074462890625
		 160 88.295074462890625 161 88.295074462890625 162 88.295074462890625 163 88.295074462890625
		 164 88.295074462890625 165 88.295074462890625 166 88.295074462890625 167 88.295074462890625
		 168 88.295074462890625 169 88.295074462890625 170 88.295074462890625 171 88.295074462890625
		 172 88.295074462890625 173 88.295074462890625 174 88.295074462890625 175 88.295074462890625;
createNode animCurveTA -n "J_root_rotateX";
	rename -uid "AD17DAFE-4872-1359-6642-EFA6D69D358C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 360 2 357.09601201852809 3 354.16790336032778
		 4 350.4285025244472 5 345.18374559181882 6 338.5742583165852 7 331.19227680432073
		 8 323.73017260742205 9 316.87938561889763 10 310.74646288325505 11 304.56523594888699
		 12 297.20785112832499 13 286.1989397997171 14 275.1725151714403 15 270 16 272.19355516581646
		 17 276.03143622448982 18 277.96530096435549 19 277.46208966804039 20 276.30580584171844
		 21 274.66982501242768 22 272.81640132945574 23 271.00260303782767 24 270 25 270 26 270
		 27 270 28 270 29 270 30 270 31 270 32 270 33 270 34 270 38 360 39 365.45745587088135
		 40 371.9714944934459 41 380.61854919433591 42 392.38717789204867 43 407.97499741368659
		 44 427.51303491548316 45 450.4870033731263 46 476.0128673174591 47 502.22335205078144
		 48 527.72453054202367 49 551.19566619312536 50 571.56412630934983 51 588.04766664279236
		 52 601.10240549100502 53 611.18037963867187 54 618.97220304071345 55 625.19685858590253
		 56 630 57 631.75023265646587 58 635.46658189111815 59 639.3160843892 60 640.9495722805724
		 61 640.19505040258286 62 638.52611481252666 63 636.13860761868216 64 633.5063931834942
		 65 631.03015426947138 66 630 67 630 68 630 69 630 70 630 71 630 72 630 73 630 74 630
		 75 630 76 630 80 360 81 362.60773715853531 82 365.65190890066964 83 367.2659665311437
		 84 365.90483752856613 85 362.02026999747352 86 356.35342891472538 87 348.93624236593456
		 88 339.16552155229999 89 325.04101145950625 90 309.27712790175178 91 297.78253326416012
		 92 293.06651931085389 93 291.28672203745163 94 290.56335375500373 95 289.15500521667639
		 96 286.46507486914288 97 283.38181990668886 98 280.31413767309903 99 277.35363333596996
		 100 274.16612300003464 101 271.31845688956128 102 270 103 272.47562994260198 104 276.78533155293371
		 105 278.96246577068251 106 278.4050495752607 107 277.12624254622432 108 275.3032065227145
		 109 273.22957707390816 110 271.18483249736971 111 270 112 270 113 270 114 270 115 270
		 116 270 117 270 118 270 119 270 120 270 121 270 122 270 123 270 127 720 128 723.72200791868863
		 129 727.77872309447309 130 732.54416669028126 131 738.39797475594241 132 745.70218646131218
		 133 754.75733754761382 134 765.72212060879042 135 778.59542516801798 136 793.25144837733706
		 137 809.46795268701032 138 826.90750915927049 139 845.05283835274861 140 863.42277392578137
		 141 881.4527096508823 142 898.61227888384917 143 914.40988327026378 144 928.63652486258741
		 145 941.13817383066805 146 951.8517355148939 147 960.82101395104849 148 968.19557554252799
		 149 974.22586048616688 150 979.20259162186619 151 983.39339987499216 152 986.97665628586333
		 153 990.00000000000011 154 991.78926865433664 155 994.80128156887747 156 995.96393094487098
		 157 995.65693588874444 158 994.95074078724679 159 993.97718915809571 160 992.81968359162215
		 161 991.61328922038183 162 990.48552495995352 163 990.00000000000011 164 990.00000000000011
		 165 990.00000000000011 166 990.00000000000011 167 990.00000000000011 168 990.00000000000011
		 169 990.00000000000011 170 990.00000000000011 171 990.00000000000011 172 990.00000000000011
		 173 990.00000000000011 174 990.00000000000011 175 990.00000000000011;
createNode animCurveTA -n "J_root_rotateY";
	rename -uid "4519CE27-4975-7385-4ED5-A29C68BFA5C7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.2719064596234579 3 2.5817187073401491
		 4 4.0942879929315845 5 6.0866959604927269 6 8.7353938638524475 7 11.495204861730109
		 8 13.416512268066372 9 13.775955516581641 10 12.445513029925255 11 10.182508689509755
		 12 7.7750491200368765 13 4.6453675977927187 14 1.4861307473109815 15 0 16 0 17 0
		 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0
		 38 0 39 -3.9582413486590986 40 -8.2919539486414777 41 -12.575359592437714 42 -16.296930368741251
		 43 -19.066019021146889 44 -20.979157437399149 45 -22.11365642293293 46 -22.285498405425731
		 47 -21.425937499999993 48 -19.164555075630805 49 -15.805248937864672 50 -11.987212146577253
		 51 -7.2095190628986003 52 -1.9007392378826229 53 2.5442187500000104 54 4.6114353741496403
		 55 2.641056122449053 56 0 57 0.31822630180981393 58 0.99392394549990837 59 1.6938312696102849
		 60 1.9908313237404343 61 1.8536455277423436 62 1.5502026931866528 63 1.1161104761240386
		 64 0.63752603336256619 65 0.18730077626753436 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 2.1058307823129394 82 4.2790892857142788 83 6.5198384353741599
		 84 8.8988816739231531 85 11.580501549614549 86 14.356732950218673 87 16.756024902402118
		 88 18.22839782631803 89 18.972832228840613 90 18.508917122372949 91 15.772622203826876
		 92 9.6298919079222571 93 1.7418516920997638 94 -5.9117570374084201 95 -11.521648686501397
		 96 -14.080602844166917 97 -14.304692492882404 98 -13.266024612494869 99 -11.236871056722221
		 100 -7.2075738284133815 101 -2.4472298486460216 102 0 103 0 104 0 105 0 106 0 107 0
		 108 0 109 0 110 0 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 2.0023269472644327 129 4.0730241736700457 130 6.197926297625675
		 131 8.3588236017944944 132 10.533951063924031 133 12.798909977749528 134 15.415943865276526
		 135 18.232637230228423 136 20.782657407215716 137 22.535453846150514 138 22.832075855215361
		 139 21.51630779164174 140 18.858961822509745 141 15.265152274196391 142 11.140196425429119
		 143 5.8229766258874731 144 -0.62092684870764092 145 -6.8833796044940474 146 -11.836727138508362
		 147 -14.698183726615651 148 -15.508817645262695 149 -14.869463825626013 150 -13.326572612191926
		 151 -10.175960379713873 152 -4.5873868410120879 153 0 154 0 155 0 156 0 157 0 158 0
		 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateX";
	rename -uid "49A68AEC-412A-FF5E-BF15-A4A056FFD799";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 -0.054124530425813736 3 -0.18365262317590253
		 4 -0.16327333018511325 5 0.49342307615852321 6 2.3420975226157954 7 5.4523059422804376
		 8 8.9300056610106502 9 11.306644921537666 10 11.789701785833453 11 10.891286895964896
		 12 9.3433365458637958 13 6.2260398113624573 14 2.1202168750388823 15 0 16 0 17 0
		 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0
		 38 0 39 0.50333758003542595 40 2.3345274763640584 41 6.085696439742998 42 12.037418455733157
		 43 19.494160881061205 44 26.623656568037479 45 30.380414267982651 46 26.669017512045237
		 47 16.36361309051507 48 3.2183932956035992 49 -7.2776382027220974 50 -11.994095292704419
		 51 -9.9846414921899864 52 -3.7909107017609154 53 2.9360865211486971 54 6.5757474298574863
		 55 3.9531908845251245 56 0 57 0.48979276530873372 58 1.5227567799399231 59 2.5741262914574756
		 60 3.0114722512850962 61 2.8106968882862353 62 2.3621761468056963 63 1.7094001318485386
		 64 0.98039846110823281 65 0.28853452048853045 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 -0.22025420952660757 82 -0.91540673663729333 83 -1.8163998664721843
		 84 -2.302854371790259 85 -1.9382410166562263 86 -0.38873624780285199 87 2.6263743061220861
		 88 7.1813756153467754 89 13.421119044337919 90 18.456454008118385 91 18.017178058624232
		 92 10.411119035950207 93 -0.46161852574549611 94 -11.160176123298093 95 -18.924771251236351
		 96 -22.427355494628792 97 -22.590980795549044 98 -20.861757617361359 99 -17.600309733535067
		 100 -11.290725632260017 101 -3.8334202651123599 102 0 103 0 104 0 105 0 106 0 107 0
		 108 0 109 0 110 0 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 -0.24768255580663417 129 -1.0362089859783767 130 -2.4893431245479301
		 131 -4.7770843813879091 132 -8.0844294735879654 133 -12.61963881831506 134 -18.639445714887827
		 135 -25.723711951051666 136 -32.44662182515372 137 -36.590237880592973 138 -35.612712520450891
		 139 -29.527439352930802 140 -20.244576950073171 141 -10.687328895573616 142 -3.4787109663499187
		 143 -0.75481104923653008 144 -3.2480811651378034 145 -9.3334063721937071 146 -16.11282070227599
		 147 -20.957607367956228 148 -22.914041244343668 149 -22.456130234821845 150 -20.36381517980724
		 151 -15.637521438858059 152 -7.0916159525223943 153 0 154 0 155 0 156 0 157 0 158 0
		 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateY";
	rename -uid "6FC4510B-4D92-D15C-2B4E-A89A8CDA1765";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.8073971407138743e-05 2 1.4460784805316831
		 3 3.6411895570897261 4 7.2765428192418256 5 13.671749503710839 6 23.692825141291358
		 7 35.375226761945022 8 43.888772644042866 9 46.180686579588169 10 44.955292870513446
		 11 40.834985655190302 12 36.551263809529154 13 36.781348120615235 14 49.85294133077268
		 15 61.942249298095703 16 57.169816651810031 17 48.710015805201614 18 44.523192970275872
		 19 45.956424250079898 20 48.894175908408741 21 52.877534800822971 22 57.250518205025386
		 23 61.403536332287281 24 63.642249298095706 25 63.590988025763728 26 63.443387074746838
		 27 63.217249298095702 28 62.939850249112595 29 62.644648347078814 30 62.3672492980957
		 31 62.141111521444572 32 61.993510570427681 33 61.942249298095703 34 61.942249298095703
		 38 -2.8073971407138743e-05 39 22.972937204504742 40 45.728881520013196 41 69.117736053466615
		 42 94.926211023823384 43 125.72127129294449 44 163.40939106013536 45 206.79574942467377
		 46 248.85515140857055 47 279.3797509765626 48 291.74828436225351 49 284.30645810389944
		 50 260.63777548163188 51 226.5679361693384 52 189.34588449352319 53 152.58923263549792
		 54 117.76876874298974 55 84.321267691101397 56 61.942249298095703 57 58.146980662591183
		 58 49.963279304584638 59 41.35558029411073 60 39.686604799958253 61 40.151640547614619
		 62 43.996801306413325 63 49.698388892938169 64 55.808978386815554 65 61.378412488878055
		 66 63.63065640598802 67 63.539801986621221 68 63.36793863397758 69 63.133690409050729
		 70 62.862441741747183 71 62.583586634026027 72 62.327343363691639 73 62.121479865108768
		 74 61.988304642650164 75 61.942249298095703 76 61.942249298095703 80 -2.8073971407138743e-05
		 81 -2.2632368425305862 82 -5.1400903983318038 83 -5.3479322572773764 84 0.053699798415617894
		 85 11.444579625275582 86 27.041731470875323 87 45.12623684944694 88 64.685250992887816
		 89 90.202800409738629 90 120.31604797202108 91 143.24488525390632 92 152.26655802474707
		 93 154.21650185885065 94 151.33996967367185 95 145.84915484250621 96 140.20050453056629
		 97 129.87965822067039 98 115.68580074734614 99 97.898312778937893 100 76.465362747403347
		 101 59.005628767555173 102 61.942249298095703 103 56.53179319735321 104 46.952689291587355
		 105 42.147495987387458 106 43.671899484952171 107 46.872841315063503 108 51.28442399923992
		 109 56.178706939872704 110 60.892268798967677 111 63.600647336946587 112 63.642249298095706
		 113 63.600647336946587 114 63.479913743314405 115 63.291866762544302 116 63.054913743314408
		 117 62.792249298095705 118 62.529584852877001 119 62.2926318336471 120 62.104584852876997
		 121 61.983851259244823 122 61.942249298095703 123 61.942249298095703 127 -2.8073971407138743e-05
		 128 17.75823270277607 129 35.244907995442965 130 52.651486792957861 131 70.392196507377406
		 132 89.133873944685263 133 109.80803719420395 134 133.3687465340553 135 160.29096634116055
		 136 190.34025056697496 137 222.26558963091531 138 253.20742296063088 139 279.98447372692226
		 140 299.54432861328132 141 309.51530016836847 142 309.0897997676351 143 298.53710982853102
		 144 280.65477023882374 145 257.97448954278508 146 232.53846029263403 147 205.8129999281503
		 148 178.70393914932524 149 151.85424097790451 150 125.65755758071367 151 99.865596101788753
		 152 76.01029895995535 153 61.942249298095703 154 58.054750284623196 155 51.451771318145845
		 156 49.105209408422034 157 49.912013773241803 158 51.756527576565404 159 54.199505917596056
		 160 57.019205849300413 161 59.885765980438315 162 62.500704231003539 163 63.632755500387063
		 164 63.632755500387063 165 63.558072835812759 166 63.415343389151055 167 63.217249298095702
		 168 62.981392091958568 169 62.728728718547245 170 62.481709427384267 171 62.262282966515777
		 172 62.08994633992711 173 61.980012413177484 174 61.942249298095703 175 61.942249298095703;
createNode animCurveTL -n "J_root_translateZ";
	rename -uid "C878FB14-4CAB-10C9-0313-8C894B4CB11E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 7.0229890521535703 3 15.051437286508406
		 4 23.491432305573831 5 31.689720224444539 6 39.22228811268657 7 45.255087655559869
		 8 48.998461791992113 9 50.136710907679237 10 48.467846740332725 11 45.531285097298898
		 12 42.968063966781983 13 40.803347069761955 14 37.028340965067251 15 34.295074462890625
		 16 32.821758776763289 17 29.684313210575333 18 27.120981986999514 19 25.916768430190125
		 20 25.007348881751401 21 24.352793832445627 22 23.869192682447483 23 23.509023790596601
		 24 23.295074462890625 25 23.445842910925855 26 23.879963355093182 27 24.545074462890625
		 28 25.360954018723298 29 26.229194907057948 30 27.045074462890625 31 27.710185570688068
		 32 28.144306014855395 33 28.295074462890625 34 28.295074462890625 38 0 39 -4.2360221499168604
		 40 -9.6710259207697487 41 -16.380038013458208 42 -23.658987605906187 43 -29.424479679966687
		 44 -29.641613108894418 45 -18.920346189790457 46 9.5141353248524716 47 53.048554077148701
		 48 105.73167571750493 49 159.27178045710824 50 205.93512067903885 51 241.09620301536037
		 52 266.17921317616896 53 283.13996459960941 54 294.72677453161049 55 303.29477774025025
		 56 308.29507446289062 57 309.29768021826993 58 311.40341239317837 59 313.75840599016942
		 60 316.03218955055297 61 318.35501390971797 62 320.6966277670698 63 322.81297519472878
		 64 324.54974593604982 65 325.83225760384562 66 326.25415837309879 67 325.93349571651009
		 68 325.32691917776788 69 324.50016073684952 70 323.54281249930762 71 322.55861800146823
		 72 321.65422998852335 73 320.92765293470143 74 320.45762273778871 75 320.29507446289062
		 76 320.29507446289062 80 0 81 -1.9032871728415683 82 -3.8674264799155758 83 -3.0710563620814795
		 84 2.7449664521712163 85 12.790045459927342 86 25.561535188844651 87 40.387062731504237
		 88 57.172122962332011 89 77.338267053033633 90 95.726767300051051 91 106.6531734466553
		 92 111.11753744548983 93 112.14461754890405 94 110.12160072873557 95 106.42562091243025
		 96 102.10177963907122 97 97.194594807544647 98 92.125190368021435 99 86.962309330570605
		 100 81.101879843351384 101 75.288740876759263 102 72.295074462890625 103 69.120628079621994
		 104 62.692625028625216 105 57.55352386060332 106 55.050943437630217 107 53.040994757246807
		 108 51.413071164150232 109 49.969443259984104 110 48.572833839148501 111 47.466376655857587
		 112 47.295074462890625 113 47.466376655857587 114 47.96351498257831 115 48.73782607986697
		 116 49.71351498257831 117 50.795074462890625 118 51.87663394320294 119 52.85232284591428
		 120 53.62663394320294 121 54.123772269923663 122 54.295074462890625 123 54.295074462890625
		 127 0 128 -2.2735078677610323 129 -5.0763240790638697 130 -8.4829330658339153 131 -12.455129493509093
		 132 -16.743556625011159 133 -20.746260805145781 134 -23.350588558047463 135 -22.931048129612652
		 136 -17.65207216880777 137 -5.6692745894240701 138 14.643255939936532 139 42.934233126127971
		 140 78.609862304687752 141 119.5351182997871 142 162.34800035576015 143 203.30521704579306
		 144 239.56811142576359 145 269.41924946484039 146 292.75236550724958 147 310.81525233065645
		 148 325.10530635131698 149 336.63830207905039 150 346.01421707629225 151 353.85829321899354
		 152 360.42707194463298 153 364.29507446289062 154 367.65675292904393 155 373.68499658520943
		 156 377.68311372240146 157 380.02428877071446 158 382.07647923956023 159 383.86547535731762
		 160 385.35683441836818 161 386.59390768076338 162 387.64389250721729 163 388.25039776779113
		 164 388.25039776779113 165 387.89894993450031 166 387.22728195020994 167 386.29507446289062
		 168 385.1851581987159 169 383.99615408854493 170 382.83371036542502 171 381.80111525545567
		 172 380.99011936562664 173 380.47278323974604 174 380.29507446289062 175 380.29507446289062;
createNode animCurveTA -n "J_shoulder_L_rotateX";
	rename -uid "F4321044-4C26-5AE9-EDB3-88832F83E0F9";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -38.827007293701172 2 -39.778327812869541
		 3 -40.222087678520062 4 -40.705900625204563 5 -41.193677998056224 6 -41.784767202990373
		 7 -42.389339785209323 8 -42.14376397705081 9 -40.633824107371254 10 -40.181180009154239
		 11 -42.005359390154993 12 -43.029895788085675 13 -40.905461278847199 14 -38.331243845745021
		 15 -37.228561401367188 16 -37.089457566645677 17 -37.130427975790838 18 -35.027157211303731
		 19 -27.96526572191004 20 -16.663931132001121 21 -2.657484006354367 22 10.263696493971416
		 23 18.727163574728046 24 20.386695861816406 25 20.386695861816406 26 20.386695861816406
		 27 20.386695861816406 28 20.386695861816406 29 20.386695861816406 30 20.386695861816406
		 31 20.386695861816406 32 20.386695861816406 33 20.386695861816406 34 20.386695861816406
		 38 -62.041481018066399 39 -63.928260919973148 40 -63.127627780012482 41 -61.791463928222669
		 42 -60.943646443049133 43 -59.046000133323126 44 -53.636862191673785 45 -47.145522611864649
		 46 -42.047951607955575 47 -37.201251983642543 48 -29.423092476581903 49 -21.244442263588567
		 50 -16.30923559291023 51 -17.375974182197023 52 -24.739066792325968 53 -32.97834159851076
		 54 -36.065231205544492 55 -35.227183321174294 56 -35.732540130615234 57 -36.167989576469481
		 58 -38.542980859814776 59 -42.410177689036495 60 -43.344335796966085 61 -33.007596964154686
		 62 -12.541279117556865 63 7.0870349794031684 64 17.461734849664595 65 20.111887670305322
		 66 20.386695861816406 67 20.386695861816406 68 20.386695861816406 69 20.386695861816406
		 70 20.386695861816406 71 20.386695861816406 72 20.386695861816406 73 20.386695861816406
		 74 20.386695861816406 75 20.386695861816406 76 20.386695861816406 80 -34.961284637451172
		 81 -36.248222727108981 82 -36.89733445896421 83 -38.355454045931502 84 -40.193174659352728
		 85 -42.934892468546551 86 -46.821976050730456 87 -51.102131057855985 88 -54.444151498629118
		 89 -55.942905638329833 90 -57.559493664376618 91 -58.534868240356438 92 -56.060629386759125
		 93 -52.0793187395278 94 -47.667060339168607 95 -43.555543138859264 96 -35.332956775589103
		 97 -23.587135804834784 98 -17.55532035271326 99 -16.778361974768035 100 -21.146023351213532
		 101 -33.970598808697169 102 -41.60308837890625 103 -41.60308837890625 104 -41.60308837890625
		 105 -41.399072759224445 106 -38.314691551821582 107 -30.626324960586135 108 -19.426470825582133
		 109 -10.969701686953206 110 -7.9389192717886479 111 -7.6144771575927743 112 -7.6144771575927743
		 113 -7.6144771575927743 114 -7.6144771575927743 115 -7.6144771575927743 116 -7.6144771575927743
		 117 -7.6144771575927743 118 -7.6144771575927743 119 -7.6144771575927743 120 -7.6144771575927743
		 121 -7.6144771575927743 122 -7.6144771575927743 123 -7.6144771575927743 127 -41.334953308105469
		 128 -42.086293824468299 129 -42.136021000673992 130 -41.785903415274468 131 -41.17681711942646
		 132 -40.264093483233978 133 -38.546399724110422 134 -34.846136988633326 135 -29.441432939994051
		 136 -23.7281222306659 137 -18.927278472586575 138 -15.920127636296339 139 -14.299655477489724
		 140 -13.898832572937014 141 -14.652377718682558 142 -15.763805848824703 143 -19.155083850656183
		 144 -24.689096831462681 145 -29.867624579155496 146 -33.604887626224645 147 -35.067938456671591
		 148 -35.093525508121566 149 -35.334071861340085 150 -35.929482926213019 151 -35.986121394082801
		 152 -35.289349597574088 153 -35.732540130615234 154 -36.412849515645703 155 -40.819940648169627
		 156 -43.841705308841213 157 -40.827178934154041 158 -33.102854492014714 159 -23.732402074803229
		 160 -15.663312008048461 161 -10.487536582563603 162 -7.9756537805803678 163 -7.6144771575927743
		 164 -7.6144771575927743 165 -7.6144771575927743 166 -7.6144771575927743 167 -7.6144771575927743
		 168 -7.6144771575927743 169 -7.6144771575927743 170 -7.6144771575927743 171 -7.6144771575927743
		 172 -7.6144771575927743 173 -7.6144771575927743 174 -7.6144771575927743 175 -7.6144771575927743;
createNode animCurveTA -n "J_shoulder_L_rotateY";
	rename -uid "632DF854-41FA-5C94-EACC-91A6D7C702F7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -18.277236938476562 2 -14.29830183136866
		 3 -6.1202394326681375 4 2.441414857063839 5 8.3618352043969715 6 12.504979875002469
		 7 16.042945112410006 8 19.756205123901239 9 27.279329735237507 10 39.001089764747604
		 11 45.063926356179401 12 46.13247059175918 13 44.560206278800834 14 40.851559438355139
		 15 37.978733062744141 16 31.624402297092654 17 21.785330247859488 18 15.69454267311097
		 19 14.882822409839044 20 15.802318641926968 21 16.799622666332173 22 16.390724925545598
		 23 14.987013642885243 24 14.54099655151367 25 14.54099655151367 26 14.54099655151367
		 27 14.54099655151367 28 14.54099655151367 29 14.54099655151367 30 14.54099655151367
		 31 14.54099655151367 32 14.54099655151367 33 14.54099655151367 34 14.54099655151367
		 38 -12.036340713500977 39 -13.272129779858654 40 -14.177027343626754 41 -14.4981439781189
		 42 -13.766876510461225 43 -10.79999043461836 44 -4.2133485398867574 45 5.0171677926769496
		 46 13.753817351153891 47 17.212838592529287 48 11.592560052341204 49 1.8536641053572027
		 50 -2.9304665139371444 51 8.4242245011256536 52 25.692126891992601 53 35.163863143920906
		 54 35.542927913081805 55 26.865949981281041 56 15.892986297607422 57 14.438607423718286
		 58 15.682196452544613 59 17.788660669910637 60 19.500535987357701 61 19.516593268550164
		 62 20.951801951586773 63 22.879941963008456 64 19.27118488547756 65 15.372358215688424
		 66 14.54099655151367 67 14.54099655151367 68 14.54099655151367 69 14.54099655151367
		 70 14.54099655151367 71 14.54099655151367 72 14.54099655151367 73 14.54099655151367
		 74 14.54099655151367 75 14.54099655151367 76 14.54099655151367 80 -3.2910845279693608
		 81 2.3142587890522233 82 11.593616132259349 83 16.961299387119261 84 17.462627571975293
		 85 16.969372542006628 86 17.355158869891749 87 18.387492793238877 88 21.117034768080217
		 89 31.57283378973786 90 46.918048485918312 91 55.300597763061518 92 54.74444260950154
		 93 52.74242654200966 94 49.841673244138953 95 46.540169128870509 96 39.477757838161686
		 97 22.504354627288404 98 4.3543673686917881 99 0.87354644112722613 100 21.168820883895215
		 101 44.515320323308238 102 49.425811767578125 103 49.425811767578125 104 49.425811767578125
		 105 49.419153767288947 106 48.965484090873176 107 45.041251917897412 108 32.276117250098665
		 109 12.46214020180542 110 -3.4920536686521255 111 -7.1195836067199707 112 -7.1195836067199707
		 113 -7.1195836067199707 114 -7.1195836067199707 115 -7.1195836067199707 116 -7.1195836067199707
		 117 -7.1195836067199707 118 -7.1195836067199707 119 -7.1195836067199707 120 -7.1195836067199707
		 121 -7.1195836067199707 122 -7.1195836067199707 123 -7.1195836067199707 127 1.8580721616744995
		 128 3.9651059514362226 129 6.834556275378235 130 10.140647478166422 131 13.468855343330892
		 132 16.311724419770535 133 17.684634350595022 134 15.948347542743283 135 11.284526303977348
		 136 5.2435155876192354 137 -0.28586896192166356 138 -3.1738018173909301 139 -4.0455419808626267
		 140 -4.6599834556579642 141 -5.6926068411118278 142 -6.4239426213855468 143 -2.8184028531228367
		 144 2.7165996046022673 145 6.1750685151778777 146 8.4614870079269355 147 12.680172724086427
		 148 20.509537191172182 149 29.208958327548963 150 35.145644698410656 151 34.824228234398959
		 152 26.508997456068865 153 15.892986297607422 154 16.242940511629723 155 19.699981448601637
		 156 18.308380394303114 157 13.008629285857765 158 7.1949675054545796 159 2.4156526918063381
		 160 -1.3872638126243191 161 -4.6490565227108966 162 -6.7650860883978856 163 -7.1195836067199707
		 164 -7.1195836067199707 165 -7.1195836067199707 166 -7.1195836067199707 167 -7.1195836067199707
		 168 -7.1195836067199707 169 -7.1195836067199707 170 -7.1195836067199707 171 -7.1195836067199707
		 172 -7.1195836067199707 173 -7.1195836067199707 174 -7.1195836067199707 175 -7.1195836067199707;
createNode animCurveTA -n "J_shoulder_L_rotateZ";
	rename -uid "B43EFC6E-4771-6E46-C469-9B91272F385D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 8.6763715744018555 2 8.8107308811590741
		 3 8.1751804217655586 4 6.8148599524902567 5 4.9416035754758632 6 3.0272990072045456
		 7 1.5074010371852999 8 0.60642503356935507 9 0.23140102584664746 10 0.44091874545104215
		 11 1.8818785685869432 12 3.9861556426168403 13 7.5969567877805071 14 11.527881186015005
		 15 13.097975730895996 16 12.95819324774542 17 12.283842852511459 18 10.183609630584725
		 19 6.7323389690114315 20 3.5136795411498225 21 1.7599843210950974 22 1.3727275079784036
		 23 1.3494735088561551 24 1.2184762954711914 25 1.489859501934605 26 2.2712763014357895
		 27 3.4684762954711905 28 4.9370594959700052 29 6.4998930949723768 30 7.9684762954711923
		 31 9.1656762895065924 32 9.9470930890077778 33 10.218476295471191 34 10.218476295471191
		 38 17.204086303710938 39 19.074678232378897 40 18.502578572053469 41 16.619692039489752
		 42 14.416857927379361 43 11.818398093963815 44 8.0026576427975229 45 4.1382317612503972
		 46 1.3292337604507836 47 -0.30657733917236918 48 -0.9819723732205965 49 -1.367192979351203
		 50 -0.98818832830583769 51 2.318528465784941 52 6.3081106495778192 53 9.6875655364990276
		 54 11.956505683565625 55 12.654830543754256 56 12.669266700744631 57 12.037887340409322
		 58 10.871414711289914 59 9.5574609185571759 60 8.0509899246848509 61 4.1785269761530879
		 62 -0.40123873039518898 63 0.86779413316909526 64 1.8610684048779425 65 0.59191524778566418
		 66 0.28666977845757913 67 0.8211075394387457 68 1.8320684373424836 69 3.2099991722063423
		 70 4.805579568109529 71 6.4459037311751857 72 7.9532170860833249 73 9.1641788424531576
		 74 9.947562503974364 75 10.218476295471191 76 10.218476295471191 80 7.6151652336120597
		 81 8.2534596937643823 82 8.3654811786946635 83 7.862262719546484 84 7.1022006872138004
		 85 6.5518298086841842 86 6.3891835194917865 87 6.4975548214231242 88 6.1633321177882134
		 89 3.7100079701690603 90 -0.19906333624513728 91 -2.601948165893555 92 -2.2940496925083522
		 93 -1.8084438348605334 94 -1.0612212272953734 95 -0.35520161437195608 96 1.1183960434399598
		 97 3.5972455077602521 98 4.2306607410080357 99 5.0714047894173522 100 8.3173415075076473
		 101 10.901158112934247 102 13.641590118408203 103 13.372400958031548 104 12.591183587470415
		 105 11.256408589425352 106 8.2416651992416607 107 4.7371695419849944 108 2.3408823915683623
		 109 -0.55726044994005264 110 -3.8887504641316015 111 -5.3184496946038138 112 -5.5876388549804688
		 113 -5.318449694603812 114 -4.5372323240426802 115 -3.3204577425890722 116 -1.7872323240426802
		 117 -0.087638854980469652 118 1.6119546140817405 119 3.1451800326281329 120 4.3619546140817418
		 121 5.1431719846428754 122 5.4123611450195312 123 5.4123611450195312 127 9.7996730804443359
		 128 10.189991303641543 129 9.9901225635680841 130 9.2621904535753252 131 8.0696537640692458
		 132 6.4834615639777438 133 4.6199794494090565 134 2.6578524852724925 135 0.66391419993120593
		 136 -1.4148810734880479 137 -3.4347132976646533 138 -4.8402167369384648 139 -5.483727730294266
		 140 -5.8134252510070823 141 -6.0025493670468615 142 -5.701749395235848 143 -3.7101398060858686
		 144 -0.76048307333370602 145 2.0541519116263842 146 4.5435042756314825 147 6.6376113822385765
		 148 8.5080081485157866 149 10.205835246982389 150 11.555394015710114 151 12.428646574435982
		 152 12.780513362098503 153 12.669266700744631 154 11.761747895388741 155 10.551584210255639
		 156 9.6189082530496108 157 7.0624405344568215 158 3.2548674755673286 159 -0.33990791368364359
		 160 -2.8510787611307675 161 -4.6484495353493536 162 -5.937493585703967 163 -6.5206238123312392
		 164 -6.5206238123312392 165 -5.9934520623949847 166 -4.985950085959427 167 -3.587638854980471
		 168 -1.9227644587183574 169 -0.13925829346192842 170 1.6044072912178997 171 3.153299956171931
		 172 4.3697937909155007 173 5.1457979797363746 174 5.4123611450195312 175 5.4123611450195312;
createNode animCurveTA -n "J_shoulder_R_rotateX";
	rename -uid "25B02955-41A8-9B01-FE85-8A911FC21C9A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -38.827007293701172 2 -35.362431121359037
		 3 -27.867784751565843 4 -21.185783112282571 5 -21.447569652545251 6 -30.957094201615515
		 7 -44.095679355465514 8 -52.26327822875966 9 -53.121370086875942 10 -49.845967288039944
		 11 -45.025211161902135 12 -39.020811992168241 13 -26.261319880604251 14 -12.465372122652715
		 15 -7.6144771575927743 16 -7.6144771575927743 17 -7.6144771575927743 18 -7.6144771575927743
		 19 -7.6144771575927743 20 -7.6144771575927743 21 -7.6144771575927743 22 -7.6144771575927743
		 23 -7.6144771575927743 24 -7.6144771575927743 25 -7.6144771575927743 26 -7.6144771575927743
		 27 -7.6144771575927743 28 -7.6144771575927743 29 -7.6144771575927743 30 -7.6144771575927743
		 31 -7.6144771575927743 32 -7.6144771575927743 33 -7.6144771575927743 34 -7.6144771575927743
		 38 -38.827007293701172 39 -39.481462537953639 40 -39.438558809838312 41 -38.968470611572279
		 42 -38.356514037450175 43 -37.05646337991513 44 -33.403830017174137 45 -27.794799948348555
		 46 -22.078399577243008 47 -19.344000549316409 48 -23.19941267762389 49 -31.178037675103411
		 50 -35.679675171806586 51 -30.961806327600872 52 -23.188379809866106 53 -17.957088584899896
		 54 -17.913292225072251 55 -26.083912547013888 56 -37.228561401367188 57 -34.926607118314607
		 58 -32.333929312131865 59 -33.311535647620936 60 -34.550375242200857 61 -31.400613221616094
		 62 -25.842328850243419 63 -19.074310508817973 64 -12.582858432379336 65 -8.4500238750114569
		 66 -7.6144771575927743 67 -7.6144771575927743 68 -7.6144771575927743 69 -7.6144771575927743
		 70 -7.6144771575927743 71 -7.6144771575927743 72 -7.6144771575927743 73 -7.6144771575927743
		 74 -7.6144771575927743 75 -7.6144771575927743 76 -7.6144771575927743 80 -34.961284637451172
		 81 -31.81869820179578 82 -25.438938857606495 83 -20.608155250330348 84 -19.486036510285878
		 85 -21.429142783786183 86 -26.177592974755211 87 -34.111630159300084 88 -44.486140468295716
		 89 -57.398941194140185 90 -67.171605242012404 91 -70.864827728271479 92 -67.31159023465753
		 93 -59.189662109999553 94 -48.665157340027001 95 -42.05215867210412 96 -40.498351899263824
		 97 -38.225734477951399 98 -36.375528610557112 99 -34.233869936028469 100 -25.986046971804456
		 101 -14.005553521088293 102 -7.6144771575927743 103 -13.63745003636507 104 -32.392755677923901
		 105 -43.793601142314031 106 -39.576667838948126 107 -30.513589354135519 108 -20.083834820154571
		 109 -12.401371471259065 110 -8.381420394697999 111 -7.6144771575927743 112 -7.6144771575927743
		 113 -7.6144771575927743 114 -7.6144771575927743 115 -7.6144771575927743 116 -7.6144771575927743
		 117 -7.6144771575927743 118 -7.6144771575927743 119 -7.6144771575927743 120 -7.6144771575927743
		 121 -7.6144771575927743 122 -7.6144771575927743 123 -7.6144771575927743 127 -38.827007293701172
		 128 -43.213529837647059 129 -47.088376832280794 130 -50.295496617555571 131 -52.669677495323889
		 132 -54.035982843525538 133 -53.259279383445239 134 -47.424204610811579 135 -37.489480349730407
		 136 -26.874098624706036 137 -18.812785898702504 138 -16.308343887329102 139 -16.308343887329102
		 140 -16.308343887329102 141 -16.308343887329102 142 -16.308343887329102 143 -23.132859687668791
		 144 -38.880638889331763 145 -54.489884897653674 146 -63.574950237872677 147 -65.146775316757413
		 148 -61.544040368644474 149 -54.730061158452585 150 -44.477712321256938 151 -25.447231336607416
		 152 4.206662423059087 153 20.386695861816406 154 14.197536040691196 155 -0.63587158203374738
		 156 -7.6144771575927743 157 -7.6144771575927743 158 -7.6144771575927743 159 -7.6144771575927743
		 160 -7.6144771575927743 161 -7.6144771575927743 162 -7.6144771575927743 163 -7.6144771575927743
		 164 -7.6144771575927743 165 -7.6144771575927743 166 -7.6144771575927743 167 -7.6144771575927743
		 168 -7.6144771575927743 169 -7.6144771575927743 170 -7.6144771575927743 171 -7.6144771575927743
		 172 -7.6144771575927743 173 -7.6144771575927743 174 -7.6144771575927743 175 -7.6144771575927743;
createNode animCurveTA -n "J_shoulder_R_rotateY";
	rename -uid "43F8B6D5-4580-C69D-929A-0FAE10531B94";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 18.277236938476562 2 15.620100913664089
		 3 9.1151292095394663 4 1.4258658183772051 5 -4.9092591619260961 6 -10.665502292875555
		 7 -15.296379279658868 8 -18.293169876098563 9 -21.242279701753468 10 -26.007621047019196
		 11 -31.263771235740133 12 -33.763576504269309 13 -24.707638565275658 14 -4.8038145515043897
		 15 7.1195836067199707 16 7.1195836067199707 17 7.1195836067199707 18 7.1195836067199707
		 19 7.1195836067199707 20 7.1195836067199707 21 7.1195836067199707 22 7.1195836067199707
		 23 7.1195836067199707 24 7.1195836067199707 25 7.1195836067199707 26 7.1195836067199707
		 27 7.1195836067199707 28 7.1195836067199707 29 7.1195836067199707 30 7.1195836067199707
		 31 7.1195836067199707 32 7.1195836067199707 33 7.1195836067199707 34 7.1195836067199707
		 38 18.277236938476562 39 17.81589240857533 40 16.231030581889424 41 14.043814296722431
		 42 11.853697776794498 43 9.8118855100801845 44 7.068983848194657 45 3.5684927430185778
		 46 -0.054959304850609146 47 -3.9269406509399656 48 -9.0756351839158853 49 -13.401063901974252
		 50 -15.029653970457176 51 -11.554760482858034 52 -5.0186684756840556 53 0.66524702273310166
		 54 -1.5019653366271066 55 -22.152631623238491 56 -37.978733062744141 57 -29.391625629653646
		 58 -8.4711585174790507 59 13.639217785613328 60 22.96843819616117 61 21.635699075406876
		 62 18.355442220895505 63 14.037198255211679 64 10.007600983715808 65 7.5925960615550885
		 66 7.1195836067199707 67 7.1195836067199707 68 7.1195836067199707 69 7.1195836067199707
		 70 7.1195836067199707 71 7.1195836067199707 72 7.1195836067199707 73 7.1195836067199707
		 74 7.1195836067199707 75 7.1195836067199707 76 7.1195836067199707 80 3.2910845279693608
		 81 2.4412407076064713 82 0.71251348698246153 83 -1.0409723879665624 84 -3.3665120633637793
		 85 -7.3406123057794757 86 -12.57481950968705 87 -18.041615422015223 88 -22.641361424069821
		 89 -24.216655770136384 90 -22.708661707044431 91 -21.369065761566162 92 -21.771102756514843
		 93 -22.252799799022217 94 -22.229445137553473 95 -21.985396033418422 96 -20.845909520160596
		 97 -18.251654137883854 98 -15.944160514458501 99 -14.004034014435968 100 -7.9659297545310155
		 101 1.5607979221924952 102 7.1195836067199707 103 0.2067893412953194 104 -11.841680486962927
		 105 -19.238717411561897 106 -16.163701904211734 107 -10.355662877148694 108 -4.1071006971953476
		 109 1.7030470336929009 110 6.0708345577720504 111 7.1195836067199707 112 7.1195836067199707
		 113 7.1195836067199707 114 7.1195836067199707 115 7.1195836067199707 116 7.1195836067199707
		 117 7.1195836067199707 118 7.1195836067199707 119 7.1195836067199707 120 7.1195836067199707
		 121 7.1195836067199707 122 7.1195836067199707 123 7.1195836067199707 127 18.277236938476562
		 128 19.963208847464273 129 21.062548755275142 130 21.672207201666566 131 21.925005413546042
		 132 21.972901990124974 133 21.538234686105415 134 19.198058342862282 135 14.648188904319456
		 136 9.0988945080551549 137 4.4727313986952932 138 2.9588711261749272 139 2.9588711261749272
		 140 2.9588711261749272 141 2.9588711261749272 142 2.9588711261749272 143 0.28754030773260991
		 144 -4.2045665942652501 145 -7.6776904668532087 146 -9.5654929467269394 147 -10.328577475531572
		 148 -11.311919076880653 149 -12.829751216187793 150 -14.256074082673827 151 -15.919994853755234
		 152 -17.657735865070695 153 -14.54099655151367 154 -7.7673963892292806 155 2.9370871100768174
		 156 7.1195836067199707 157 7.1195836067199707 158 7.1195836067199707 159 7.1195836067199707
		 160 7.1195836067199707 161 7.1195836067199707 162 7.1195836067199707 163 7.1195836067199707
		 164 7.1195836067199707 165 7.1195836067199707 166 7.1195836067199707 167 7.1195836067199707
		 168 7.1195836067199707 169 7.1195836067199707 170 7.1195836067199707 171 7.1195836067199707
		 172 7.1195836067199707 173 7.1195836067199707 174 7.1195836067199707 175 7.1195836067199707;
createNode animCurveTA -n "J_shoulder_R_rotateZ";
	rename -uid "29CD58E5-4AB2-5985-54F8-5BBE4F926D7E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -8.6763715744018555 2 -7.5133913560040329
		 3 -5.3566260535572932 4 -3.545061953574324 5 -2.3097846307573082 6 -2.1829569378729836
		 7 -4.2793984773599476 8 -7.3448648834227903 9 -8.3505724197945561 10 -7.7577915947491789
		 11 -6.7900289894288495 12 -6.124070627680128 13 -6.7386896221019192 14 -6.8655506228497591
		 15 -5.4123611450195312 16 -5.2012853177702105 17 -4.5935166959359544 18 -3.6623611450195312
		 19 -2.5201297668537883 20 -1.3045925231852751 21 -0.16236114501953214 22 0.76879440589689096
		 23 1.3765630277311471 24 1.5876388549804688 25 1.3765630277311471 26 0.76879440589689185
		 27 -0.16236114501953036 28 -1.3045925231852751 29 -2.5201297668537861 30 -3.6623611450195312
		 31 -4.5935166959359535 32 -5.2012853177702096 33 -5.4123611450195312 34 -5.4123611450195312
		 38 -8.6763715744018555 39 -8.7185227533620999 40 -8.1696094655854381 41 -7.1402347755432132
		 42 -5.8009704405604552 43 -4.147069566491937 44 -2.0183802323487248 45 0.040658564566904865
		 46 1.3067797300006196 47 1.4699200820922824 48 -0.031729019211134357 49 -3.1817489425769603
		 50 -5.9643513799281029 51 -6.0293278415677571 52 -5.4335305367156597 53 -5.1643254852294902
		 54 -6.2412324851428904 55 -10.0888387520606 56 -13.097975730895996 57 -12.101305712793556
		 58 -9.6460565831913456 59 -6.5328414592158479 60 -4.2486557604213715 61 -2.1451531643610977
		 62 0.065665498567017089 63 1.6346620648837433 64 2.4097759191637378 65 2.5983317408037232
		 66 2.533084068591358 67 2.1055338598064246 68 1.2967651414834345 69 0.19442055359234803
		 70 -1.0820437631302013 71 -2.3943030935827267 72 -3.6001537775092385 73 -4.5689231826051051
		 74 -5.1956301118220694 75 -5.4123611450195312 76 -5.4123611450195312 80 -7.6151652336120597
		 81 -7.0708525672087088 82 -5.9624930988913132 83 -4.8177550274661778 84 -3.766520360140559
		 85 -2.8773069516497913 86 -2.0885280961365451 87 -1.706792706625798 88 -2.4996009835624173
		 89 -5.566905768330809 90 -10.639596540413571 91 -13.515934562683093 92 -10.627825491147126
		 93 -6.1190075948940468 94 -3.2705849625357697 95 -3.0039546665221026 96 -4.6626326766406905
		 97 -7.0063777108196987 98 -9.0512049757761091 99 -10.017520253229039 100 -8.7270573332455754
		 101 -6.6059015866200426 102 -5.4123611450195312 103 -6.1269846646799451 104 -8.3675224927834044
		 105 -10.048752161630848 106 -7.6513049587899244 107 -4.1840937115925048 108 -1.1551633661829408
		 109 0.95947714750121793 110 2.5560663892626589 111 3.3673931783086601 112 3.5876388549804683
		 113 3.3673931783086584 114 2.7282153296677336 115 1.7326724902965989 116 0.47821532966773184
		 117 -0.91236114501953036 118 -2.3029376197067934 119 -3.5573947803356596 120 -4.5529376197067943
		 121 -5.1921154683477218 122 -5.4123611450195312 123 -5.4123611450195312 127 -8.6763715744018555
		 128 -9.943020929815038 129 -10.954068381662173 130 -11.583336802666388 131 -11.719084890656335
		 132 -11.272780703804781 133 -9.8113249879999742 134 -6.4474406285446557 135 -2.3451033562139214
		 136 0.6878420257763409 137 2.2111200286966213 138 2.9198009374396321 139 3.347229896303844
		 140 3.492520809173584 141 3.347229896303844 142 2.9198009374396356 143 1.3405342496768808
		 144 -2.7466076607824359 145 -9.6349683500286041 146 -16.164838071269919 147 -18.819137013566888
		 148 -18.326055245340093 149 -16.359118738174388 150 -13.467252449028413 151 -10.714391095455738
		 152 -9.4748279259911357 153 -10.218476295471191 154 -8.7619751281588449 155 -5.3652115926069657
		 156 -3.529810154313199 157 -2.2390662668515069 158 -0.78601161295165323 159 0.70024352476204044
		 160 2.0876388549804679 161 3.2528982141295977 162 4.0924831944925657 163 4.5317929861061117
		 164 4.5317929861061117 165 4.0924831944925657 166 3.2528982141295999 167 2.0876388549804696
		 168 0.70024352476204221 169 -0.78601161295164879 170 -2.2390662668515047 171 -3.5298101543131981
		 172 -4.5435550165995053 173 -5.1902251739502336 174 -5.4123611450195312 175 -5.4123611450195312;
createNode animCurveTA -n "J_snout_rotateX";
	rename -uid "2AC0EF1D-4FDC-8DBE-9FEC-0489BA1E4725";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 3.0999999046325684 2 3.0999999046325684
		 3 3.0999999046325684 4 3.0999999046325684 5 3.0999999046325684 6 3.0999999046325684
		 7 3.0999999046325684 8 3.0999999046325684 9 3.0999999046325684 10 3.0999999046325684
		 11 3.0999999046325684 12 3.0999999046325684 13 3.0999999046325684 14 3.0999999046325684
		 15 3.0999999046325684 16 3.0999999046325684 17 3.0999999046325684 18 3.0999999046325684
		 19 3.0999999046325684 20 3.0999999046325684 21 3.0999999046325684 22 3.0999999046325684
		 23 3.0999999046325684 24 3.0999999046325684 25 3.0999999046325684 26 3.0999999046325684
		 27 3.0999999046325684 28 3.0999999046325684 29 3.0999999046325684 30 3.0999999046325684
		 31 3.0999999046325684 32 3.0999999046325684 33 3.0999999046325684 34 3.0999999046325684
		 38 3.0999999046325684 39 3.0999999046325684 40 3.0999999046325684 41 3.0999999046325684
		 42 3.0999999046325684 43 3.0999999046325684 44 3.0999999046325684 45 3.0999999046325684
		 46 3.0999999046325684 47 3.0999999046325684 48 3.0999999046325684 49 3.0999999046325684
		 50 3.0999999046325684 51 3.0999999046325684 52 3.0999999046325684 53 3.0999999046325684
		 54 3.0999999046325684 55 3.0999999046325684 56 3.0999999046325684 57 3.0999999046325684
		 58 3.0999999046325684 59 3.0999999046325684 60 3.0999999046325684 61 3.0999999046325684
		 62 3.0999999046325684 63 3.0999999046325684 64 3.0999999046325684 65 3.0999999046325684
		 66 3.0999999046325684 67 3.0999999046325684 68 3.0999999046325684 69 3.0999999046325684
		 70 3.0999999046325684 71 3.0999999046325684 72 3.0999999046325684 73 3.0999999046325684
		 74 3.0999999046325684 75 3.0999999046325684 76 3.0999999046325684 80 3.0999999046325684
		 81 3.0999999046325684 82 3.0999999046325684 83 3.0999999046325684 84 3.0999999046325684
		 85 3.0999999046325684 86 3.0999999046325684 87 3.0999999046325684 88 3.0999999046325684
		 89 3.0999999046325684 90 3.0999999046325684 91 3.0999999046325684 92 3.0999999046325684
		 93 3.0999999046325684 94 3.0999999046325684 95 3.0999999046325684 96 3.0999999046325684
		 97 3.0999999046325684 98 3.0999999046325684 99 3.0999999046325684 100 3.0999999046325684
		 101 3.0999999046325684 102 3.0999999046325684 103 3.0999999046325684 104 3.0999999046325684
		 105 3.0999999046325684 106 3.0999999046325684 107 3.0999999046325684 108 3.0999999046325684
		 109 3.0999999046325684 110 3.0999999046325684 111 3.0999999046325684 112 3.0999999046325684
		 113 3.0999999046325684 114 3.0999999046325684 115 3.0999999046325684 116 3.0999999046325684
		 117 3.0999999046325684 118 3.0999999046325684 119 3.0999999046325684 120 3.0999999046325684
		 121 3.0999999046325684 122 3.0999999046325684 123 3.0999999046325684 127 3.0999999046325684
		 128 3.0999999046325684 129 3.0999999046325684 130 3.0999999046325684 131 3.0999999046325684
		 132 3.0999999046325684 133 3.0999999046325684 134 3.0999999046325684 135 3.0999999046325684
		 136 3.0999999046325684 137 3.0999999046325684 138 3.0999999046325684 139 3.0999999046325684
		 140 3.0999999046325684 141 3.0999999046325684 142 3.0999999046325684 143 3.0999999046325684
		 144 3.0999999046325684 145 3.0999999046325684 146 3.0999999046325684 147 3.0999999046325684
		 148 3.0999999046325684 149 3.0999999046325684 150 3.0999999046325684 151 3.0999999046325684
		 152 3.0999999046325684 153 3.0999999046325684 154 3.0999999046325684 155 3.0999999046325684
		 156 3.0999999046325684 157 3.0999999046325684 158 3.0999999046325684 159 3.0999999046325684
		 160 3.0999999046325684 161 3.0999999046325684 162 3.0999999046325684 163 3.0999999046325684
		 164 3.0999999046325684 165 3.0999999046325684 166 3.0999999046325684 167 3.0999999046325684
		 168 3.0999999046325684 169 3.0999999046325684 170 3.0999999046325684 171 3.0999999046325684
		 172 3.0999999046325684 173 3.0999999046325684 174 3.0999999046325684 175 3.0999999046325684;
createNode animCurveTA -n "J_spine_rotateX";
	rename -uid "2F4A5BC6-4BA1-8ADE-4168-EBA08A106CA7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7 2 7 3 7 4 7 5 7 6 7 7 7 8 7 9 7 10 7
		 11 7 12 6.9114256073053824 13 5.5842828879057658 14 3.5639345962843207 15 2.5 16 2.5
		 17 2.5 18 2.5 19 2.5 20 2.5 21 2.5 22 2.5 23 2.5 24 2.5 25 2.5 26 2.5 27 2.5 28 2.5
		 29 2.5 30 2.5 31 2.5 32 2.5 33 2.5 34 2.5 38 7 39 7 40 7 41 7 42 7 43 7 44 7 45 7
		 46 7 47 6.6906249999999954 48 5.2854515704719098 49 3.4436522241709073 50 2.5 51 2.5
		 52 2.5 53 2.5 54 2.5 55 2.5 56 2.5 57 2.5 58 2.5 59 2.5 60 2.5 61 2.5 62 2.5 63 2.5
		 64 2.5 65 2.5 66 2.5 67 2.5 68 2.5 69 2.5 70 2.5 71 2.5 72 2.5 73 2.5 74 2.5 75 2.5
		 76 2.5 80 7 81 7 82 7 83 7 84 7 85 7 86 7 87 7 88 7 89 7 90 7 91 7 92 7 93 7 94 7
		 95 7 96 6.2552895806760276 97 4.5568708147321333 98 3.0751891342474451 99 2.5 100 2.5
		 101 2.5 102 2.5 103 2.5 104 2.5 105 2.5 106 2.5 107 2.5 108 2.5 109 2.5 110 2.5 111 2.5
		 112 2.5 113 2.5 114 2.5 115 2.5 116 2.5 117 2.5 118 2.5 119 2.5 120 2.5 121 2.5 122 2.5
		 123 2.5 127 7 128 7 129 7 130 7 131 7 132 7 133 6.8766233822125518 134 6.2367573746661735
		 135 5.0975358715683754 136 3.8223185204352377 137 2.8189603831375765 138 2.5 139 2.5
		 140 2.5 141 2.5 142 2.5 143 2.5 144 2.5 145 2.5 146 2.5 147 2.5 148 2.5 149 2.5 150 2.5
		 151 2.5 152 2.5 153 2.5 154 2.5 155 2.5 156 2.5 157 2.5 158 2.5 159 2.5 160 2.5 161 2.5
		 162 2.5 163 2.5 164 2.5 165 2.5 166 2.5 167 2.5 168 2.5 169 2.5 170 2.5 171 2.5 172 2.5
		 173 2.5 174 2.5 175 2.5;
createNode animCurveTA -n "J_toe_L_rotateX";
	rename -uid "5A0CA458-480E-4C68-2FB1-0BADDD81CC8A";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0 3 0 4 0 5 -0.12034400928570634 6 -0.61744356902846487
		 7 -1.3400929743791443 8 -1.8652160358428878 9 -2 10 -2 11 -2 12 -1.8326927911728574
		 13 0.67413258356614347 14 4.4903457384157992 15 6.5 16 6.5 17 6.5 18 6.4585391082763683
		 19 5.870137136126071 20 4.5914915715487421 21 2.9406266119843329 22 1.3589958084326887
		 23 0.23687775958278437 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 -0.036775389192990129 40 -0.2109961496728556 41 -0.63248001933097353 42 -1.4255920372406292
		 43 -2.9055275919364845 44 -5.4009786936884296 45 -8.3178119082807331 46 -10.401713408255249
		 47 -10.381249999999991 48 -7.5709031409438188 49 -3.8873044483418155 50 -2 51 -2
		 52 -2 53 -2 54 -1.1743001700679874 55 2.7585038265305082 56 6.5 57 5.4657644114984842
		 58 3.2697471746782631 59 0.99504854078350213 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0 81 -0.34887933142007288 82 -1.0959369419642835
		 83 -1.7687247555272125 84 -1.6351275198228516 85 0.13930500500037743 86 3.0159732217977653
		 87 5.646804863238807 88 6.1266573992878426 89 3.6030405572385198 90 -0.074521756749621221
		 91 -1.99195555448532 92 -1.7095618435162663 93 -1.0544221836553904 94 -0.14633779162070282
		 95 0.89967855682925357 96 2.4398647530022037 97 4.4214206751613485 98 5.9418536367923265
		 99 6.1679555126096481 100 4.2816469386412637 101 1.5105478474214207 102 0 103 1.7879549585458998
		 104 4.900517232674324 105 6.460133867312452 106 5.8806410597818255 107 4.6215501296677299
		 108 2.9836008846567199 109 1.3990176269245811 110 0.26414756175058085 111 0 112 0
		 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0 122 0 123 0 127 0 128 0.4792681515767036
		 129 1.7129879346308234 130 3.3553489108018399 131 4.9875920311019994 132 6.1365457075712477
		 133 6.2669553951736532 134 5.0583193933785315 135 2.9064564933253645 136 0.49771263038468139
		 137 -1.3975191495521899 138 -2 139 -2 140 -2 141 -2 142 -2 143 -2.1637347510712455
		 144 -2.526787368812518 145 -2.9137626702254296 146 -3.172815582563683 147 -3.2081089764030608
		 148 -3.0378327923058208 149 -2.7260202830649702 150 -2.3152251275510145 151 -1.7835396072491518
		 152 -1.0321620695153029 153 0 154 2.6986835166408736 155 5.5230829689595424 156 6.442317999602988
		 157 5.9609636071040493 158 4.9085948201346898 159 3.5530496103068079 160 2.1119774765567021
		 161 0.88205900990689245 162 0.12447367309362969 163 0 164 0 165 0 166 0 167 0 168 0
		 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_toe_R_rotateX";
	rename -uid "DEA9DEB8-48A3-AEE1-F0C7-8894349C5B4E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.1689000850340221 3 3.6756655373087548
		 4 5.8530628520939887 5 6.3760558379059313 6 5.8330417198581568 7 4.9255143052282913
		 8 3.9556160392761495 9 3.0612462199723818 10 2.1014613375536961 11 1.2948688739137746
		 12 1 13 1 14 1 15 1 16 0.1774168128188359 17 -1.2617885841836851 18 -1.9872428059577947
		 19 -1.806196116445326 20 -1.4127665521423931 21 -0.90480816726661151 22 -0.41815254873816188
		 23 -0.072885460622582374 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 0.72945781554524936 40 2.4932823765359782 41 4.5666398906707624 42 6.0742325921853135
		 43 5.9401189852312681 44 3.6506352679425071 45 0.23273077325436059 46 -2.4517600199868022
		 47 -3.2078906249999992 48 -2.9818951540577121 49 -2.5557909109933008 50 -1.9976515764508693
		 51 -1.110691981724331 52 -0.065233451583752877 53 0.71207031250000119 54 1 55 1 56 1
		 57 1.8751223680585911 58 3.7332909693340377 59 5.6580358715993793 60 6.4562959764960697
		 61 5.8172178531568726 62 4.474963405479393 63 2.757189764528841 64 1.1528757398955753
		 65 0.18861979581871421 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0
		 81 0.17443966571003644 82 0.54796847098214174 83 0.88436237776360627 84 0.94689262579655165
		 85 0.67640775372047124 86 0.19165488997865687 87 -0.36844283609213269 88 -0.84296961685036853
		 89 -1.2536458452958235 90 -1.6479367892932271 91 -2.0153888940811178 92 -2.4052004948393226
		 93 -2.7972829257533616 94 -3.1024206322357575 95 -3.2406343950732621 96 -3.2267932710193459
		 97 -3.0474185035342241 98 -2.5911666101987634 99 -1.4836889924890098 100 1.2820982062451631
		 101 4.7114117456333684 102 6.5 103 4.1619050542092086 104 0.091631311118191339 105 -1.9877335009146104
		 106 -1.8094280915036804 107 -1.4220153346860982 108 -0.91803102331867015 109 -0.43046695368539356
		 110 -0.081276169269684465 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0
		 121 0 122 0 123 0 127 0 128 0.073733560640057372 129 0.26353659857255485 130 0.51620752072594811
		 131 0.76732179923152921 132 0.94408395154991886 133 0.88347769758682648 134 0.27915974281352923
		 135 -0.79677172465535762 136 -2.0011436082465575 137 -2.9487595747760951 138 -3.2354220569552381
		 139 -3.1135838817272825 140 -2.8489120082855206 141 -2.4724034030708273 142 -2.0156489419470964
		 143 -1.5153363206088597 144 -0.9601359414481242 145 -0.30320128852118072 146 0.49625667143189744
		 147 1.6213835166879287 148 3.2234924881288269 149 4.9066879276408448 150 6.0698491449033805
		 151 5.8361880848584198 152 3.6289254783420262 153 1 154 -0.65494351750866708 155 -1.7223354022123603
		 156 -1.9822517131488955 157 -1.8341425406539007 158 -1.5103368483727053 159 -1.093246021365021
		 160 -0.64983924563011497 161 -0.27140277284206998 162 -0.038299593370400405 163 0
		 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_tusk_L_rotateX";
	rename -uid "8CEC182F-4883-6B67-DEC8-F5A382E46E5C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.8600000143051147 2 -1.8600000143051147
		 3 -1.8600000143051147 4 -1.8600000143051147 5 -1.8600000143051147 6 -1.8600000143051147
		 7 -1.8600000143051147 8 -1.8600000143051147 9 -1.8600000143051147 10 -1.8600000143051147
		 11 -1.8600000143051147 12 -1.8600000143051147 13 -1.8600000143051147 14 -1.8600000143051147
		 15 -1.8600000143051147 16 -1.8600000143051147 17 -1.8600000143051147 18 -1.8600000143051147
		 19 -1.8600000143051147 20 -1.8600000143051147 21 -1.8600000143051147 22 -1.8600000143051147
		 23 -1.8600000143051147 24 -1.8600000143051147 25 -1.8600000143051147 26 -1.8600000143051147
		 27 -1.8600000143051147 28 -1.8600000143051147 29 -1.8600000143051147 30 -1.8600000143051147
		 31 -1.8600000143051147 32 -1.8600000143051147 33 -1.8600000143051147 34 -1.8600000143051147
		 38 -1.8600000143051147 39 -1.8600000143051147 40 -1.8600000143051147 41 -1.8600000143051147
		 42 -1.8600000143051147 43 -1.8600000143051147 44 -1.8600000143051147 45 -1.8600000143051147
		 46 -1.8600000143051147 47 -1.8600000143051147 48 -1.8600000143051147 49 -1.8600000143051147
		 50 -1.8600000143051147 51 -1.8600000143051147 52 -1.8600000143051147 53 -1.8600000143051147
		 54 -1.8600000143051147 55 -1.8600000143051147 56 -1.8600000143051147 57 -1.8600000143051147
		 58 -1.8600000143051147 59 -1.8600000143051147 60 -1.8600000143051147 61 -1.8600000143051147
		 62 -1.8600000143051147 63 -1.8600000143051147 64 -1.8600000143051147 65 -1.8600000143051147
		 66 -1.8600000143051147 67 -1.8600000143051147 68 -1.8600000143051147 69 -1.8600000143051147
		 70 -1.8600000143051147 71 -1.8600000143051147 72 -1.8600000143051147 73 -1.8600000143051147
		 74 -1.8600000143051147 75 -1.8600000143051147 76 -1.8600000143051147 80 -1.8600000143051147
		 81 -1.8600000143051147 82 -1.8600000143051147 83 -1.8600000143051147 84 -1.8600000143051147
		 85 -1.8600000143051147 86 -1.8600000143051147 87 -1.8600000143051147 88 -1.8600000143051147
		 89 -1.8600000143051147 90 -1.8600000143051147 91 -1.8600000143051147 92 -1.8600000143051147
		 93 -1.8600000143051147 94 -1.8600000143051147 95 -1.8600000143051147 96 -1.8600000143051147
		 97 -1.8600000143051147 98 -1.8600000143051147 99 -1.8600000143051147 100 -1.8600000143051147
		 101 -1.8600000143051147 102 -1.8600000143051147 103 -1.8600000143051147 104 -1.8600000143051147
		 105 -1.8600000143051147 106 -1.8600000143051147 107 -1.8600000143051147 108 -1.8600000143051147
		 109 -1.8600000143051147 110 -1.8600000143051147 111 -1.8600000143051147 112 -1.8600000143051147
		 113 -1.8600000143051147 114 -1.8600000143051147 115 -1.8600000143051147 116 -1.8600000143051147
		 117 -1.8600000143051147 118 -1.8600000143051147 119 -1.8600000143051147 120 -1.8600000143051147
		 121 -1.8600000143051147 122 -1.8600000143051147 123 -1.8600000143051147 127 -1.8600000143051147
		 128 -1.8600000143051147 129 -1.8600000143051147 130 -1.8600000143051147 131 -1.8600000143051147
		 132 -1.8600000143051147 133 -1.8600000143051147 134 -1.8600000143051147 135 -1.8600000143051147
		 136 -1.8600000143051147 137 -1.8600000143051147 138 -1.8600000143051147 139 -1.8600000143051147
		 140 -1.8600000143051147 141 -1.8600000143051147 142 -1.8600000143051147 143 -1.8600000143051147
		 144 -1.8600000143051147 145 -1.8600000143051147 146 -1.8600000143051147 147 -1.8600000143051147
		 148 -1.8600000143051147 149 -1.8600000143051147 150 -1.8600000143051147 151 -1.8600000143051147
		 152 -1.8600000143051147 153 -1.8600000143051147 154 -1.8600000143051147 155 -1.8600000143051147
		 156 -1.8600000143051147 157 -1.8600000143051147 158 -1.8600000143051147 159 -1.8600000143051147
		 160 -1.8600000143051147 161 -1.8600000143051147 162 -1.8600000143051147 163 -1.8600000143051147
		 164 -1.8600000143051147 165 -1.8600000143051147 166 -1.8600000143051147 167 -1.8600000143051147
		 168 -1.8600000143051147 169 -1.8600000143051147 170 -1.8600000143051147 171 -1.8600000143051147
		 172 -1.8600000143051147 173 -1.8600000143051147 174 -1.8600000143051147 175 -1.8600000143051147;
createNode animCurveTA -n "J_tusk_R_rotateX";
	rename -uid "9B99F7D0-4FB3-E613-41BB-1BAEFD433088";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.8600000143051147 2 -1.8600000143051147
		 3 -1.8600000143051147 4 -1.8600000143051147 5 -1.8600000143051147 6 -1.8600000143051147
		 7 -1.8600000143051147 8 -1.8600000143051147 9 -1.8600000143051147 10 -1.8600000143051147
		 11 -1.8600000143051147 12 -1.8600000143051147 13 -1.8600000143051147 14 -1.8600000143051147
		 15 -1.8600000143051147 16 -1.8600000143051147 17 -1.8600000143051147 18 -1.8600000143051147
		 19 -1.8600000143051147 20 -1.8600000143051147 21 -1.8600000143051147 22 -1.8600000143051147
		 23 -1.8600000143051147 24 -1.8600000143051147 25 -1.8600000143051147 26 -1.8600000143051147
		 27 -1.8600000143051147 28 -1.8600000143051147 29 -1.8600000143051147 30 -1.8600000143051147
		 31 -1.8600000143051147 32 -1.8600000143051147 33 -1.8600000143051147 34 -1.8600000143051147
		 38 -1.8600000143051147 39 -1.8600000143051147 40 -1.8600000143051147 41 -1.8600000143051147
		 42 -1.8600000143051147 43 -1.8600000143051147 44 -1.8600000143051147 45 -1.8600000143051147
		 46 -1.8600000143051147 47 -1.8600000143051147 48 -1.8600000143051147 49 -1.8600000143051147
		 50 -1.8600000143051147 51 -1.8600000143051147 52 -1.8600000143051147 53 -1.8600000143051147
		 54 -1.8600000143051147 55 -1.8600000143051147 56 -1.8600000143051147 57 -1.8600000143051147
		 58 -1.8600000143051147 59 -1.8600000143051147 60 -1.8600000143051147 61 -1.8600000143051147
		 62 -1.8600000143051147 63 -1.8600000143051147 64 -1.8600000143051147 65 -1.8600000143051147
		 66 -1.8600000143051147 67 -1.8600000143051147 68 -1.8600000143051147 69 -1.8600000143051147
		 70 -1.8600000143051147 71 -1.8600000143051147 72 -1.8600000143051147 73 -1.8600000143051147
		 74 -1.8600000143051147 75 -1.8600000143051147 76 -1.8600000143051147 80 -1.8600000143051147
		 81 -1.8600000143051147 82 -1.8600000143051147 83 -1.8600000143051147 84 -1.8600000143051147
		 85 -1.8600000143051147 86 -1.8600000143051147 87 -1.8600000143051147 88 -1.8600000143051147
		 89 -1.8600000143051147 90 -1.8600000143051147 91 -1.8600000143051147 92 -1.8600000143051147
		 93 -1.8600000143051147 94 -1.8600000143051147 95 -1.8600000143051147 96 -1.8600000143051147
		 97 -1.8600000143051147 98 -1.8600000143051147 99 -1.8600000143051147 100 -1.8600000143051147
		 101 -1.8600000143051147 102 -1.8600000143051147 103 -1.8600000143051147 104 -1.8600000143051147
		 105 -1.8600000143051147 106 -1.8600000143051147 107 -1.8600000143051147 108 -1.8600000143051147
		 109 -1.8600000143051147 110 -1.8600000143051147 111 -1.8600000143051147 112 -1.8600000143051147
		 113 -1.8600000143051147 114 -1.8600000143051147 115 -1.8600000143051147 116 -1.8600000143051147
		 117 -1.8600000143051147 118 -1.8600000143051147 119 -1.8600000143051147 120 -1.8600000143051147
		 121 -1.8600000143051147 122 -1.8600000143051147 123 -1.8600000143051147 127 -1.8600000143051147
		 128 -1.8600000143051147 129 -1.8600000143051147 130 -1.8600000143051147 131 -1.8600000143051147
		 132 -1.8600000143051147 133 -1.8600000143051147 134 -1.8600000143051147 135 -1.8600000143051147
		 136 -1.8600000143051147 137 -1.8600000143051147 138 -1.8600000143051147 139 -1.8600000143051147
		 140 -1.8600000143051147 141 -1.8600000143051147 142 -1.8600000143051147 143 -1.8600000143051147
		 144 -1.8600000143051147 145 -1.8600000143051147 146 -1.8600000143051147 147 -1.8600000143051147
		 148 -1.8600000143051147 149 -1.8600000143051147 150 -1.8600000143051147 151 -1.8600000143051147
		 152 -1.8600000143051147 153 -1.8600000143051147 154 -1.8600000143051147 155 -1.8600000143051147
		 156 -1.8600000143051147 157 -1.8600000143051147 158 -1.8600000143051147 159 -1.8600000143051147
		 160 -1.8600000143051147 161 -1.8600000143051147 162 -1.8600000143051147 163 -1.8600000143051147
		 164 -1.8600000143051147 165 -1.8600000143051147 166 -1.8600000143051147 167 -1.8600000143051147
		 168 -1.8600000143051147 169 -1.8600000143051147 170 -1.8600000143051147 171 -1.8600000143051147
		 172 -1.8600000143051147 173 -1.8600000143051147 174 -1.8600000143051147 175 -1.8600000143051147;
createNode animCurveTA -n "J_twist_L_rotateX";
	rename -uid "F645E217-49D6-99F8-A89E-2489D6744319";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.464029533726225e-14 2 0.54606788831016551
		 3 0.091830964136598067 4 -1.3186337188580952 5 -2.6413213516964489 6 -3.7211977584979032
		 7 -4.7689925303905047 8 -6.0770716323852012 9 -10.483024401580252 10 -18.353942878048919
		 11 -21.263836045451725 12 -19.56576565119202 13 -22.410057196140514 14 -28.858511442223346
		 15 -32.166534423828125 16 -32.124683743727466 17 -32.421545127012294 18 -32.047051818847656
		 19 -31.732844487628157 20 -32.502298520569902 21 -34.899685848273336 22 -38.317594930626129
		 23 -41.245328476639841 24 -41.91314697265625 25 -41.91314697265625 26 -41.91314697265625
		 27 -41.91314697265625 28 -41.91314697265625 29 -41.91314697265625 30 -41.91314697265625
		 31 -41.91314697265625 32 -41.91314697265625 33 -41.91314697265625 34 -41.91314697265625
		 38 -9.471894263661431e-15 39 -0.78180740631990131 40 0.83209646719309704 41 3.841917638778658
		 42 8.0340785602726896 43 13.541475261286225 44 20.090576263692167 45 27.15558232386574
		 46 35.116531248400769 47 48.080410156250103 48 -31.91884206353653 49 -74.590526058741943
		 50 -67.771485871541842 51 -59.133989965278282 52 -48.642634604849725 53 -39.746897811889632
		 54 -35.027484733218238 55 -35.179932530675607 56 -35.489837646484375 57 -33.997982287022516
		 58 -29.769829199038526 59 -23.969546204708134 60 -19.90691587471801 61 -18.913838530209606
		 62 -23.358079445566393 63 -33.149960621610063 64 -39.26743465061088 65 -41.540145246569004
		 66 -41.91314697265625 67 -41.91314697265625 68 -41.91314697265625 69 -41.91314697265625
		 70 -41.91314697265625 71 -41.91314697265625 72 -41.91314697265625 73 -41.91314697265625
		 74 -41.91314697265625 75 -41.91314697265625 76 -41.91314697265625 80 2.8527546620679906e-15
		 81 2.3298359841502738 82 3.6548821025086271 83 4.5229062535527627 84 4.7259186472098031
		 85 4.5646262633447732 86 4.0797222447035493 87 2.8370575726519074 88 0.86185973796837323
		 89 -1.409751410252301 90 -5.3216259488708273 91 -10.490582323074362 92 -13.942486792039306
		 93 -16.376596994584478 94 -20.270126809327795 95 -26.367119860099226 96 -32.630309204114525
		 97 -35.024074698062158 98 -33.98269467526066 99 -34.896844457678107 100 -38.66065065962929
		 101 -32.329458029270313 102 -23.672883987426761 103 -22.019777156742265 104 -20.590421239635571
		 105 -22.269069269798226 106 -27.349741931472494 107 -33.129601151818342 108 -36.284437087015235
		 109 -33.842940553541901 110 -28.870175297915583 111 -27.442058563232422 112 -27.442058563232422
		 113 -27.442058563232422 114 -27.442058563232422 115 -27.442058563232422 116 -27.442058563232422
		 117 -27.442058563232422 118 -27.442058563232422 119 -27.442058563232422 120 -27.442058563232422
		 121 -27.442058563232422 122 -27.442058563232422 123 -27.442058563232422 127 -1.410318835727651e-14
		 128 4.3137224175246836 129 7.1454507838894878 130 8.9604911198684682 131 10.392739609262172
		 132 12.18858333335678 133 14.968767885395501 134 18.55079347389897 135 22.218389034480488
		 136 25.327904844352243 137 27.837693205950188 138 32.249434664397306 139 42.552668564660493
		 140 58.543291320800904 141 73.438735115602199 142 83.5487283750778 143 -83.029110710144096
		 144 -76.836767378852755 145 -66.288610735903049 146 -56.863798130964703 147 -49.380260112282357
		 148 -43.960984153630712 149 -40.313442665854232 150 -37.624930352901906 151 -35.821894284511103
		 152 -35.401876043335925 153 -35.489837646484375 154 -33.188865743302941 155 -27.317801064484925
		 156 -22.271979184026652 157 -19.525085360884656 158 -18.347896653618132 159 -19.660202158146184
		 160 -22.812934723013896 161 -25.625803129003973 162 -27.19996885524478 163 -27.442058563232422
		 164 -27.442058563232422 165 -27.442058563232422 166 -27.442058563232422 167 -27.442058563232422
		 168 -27.442058563232422 169 -27.442058563232422 170 -27.442058563232422 171 -27.442058563232422
		 172 -27.442058563232422 173 -27.442058563232422 174 -27.442058563232422 175 -27.442058563232422;
createNode animCurveTA -n "J_twist_L_rotateY";
	rename -uid "56F1B3F8-4C25-DD52-7E42-DEB494C0D8DD";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.2394418817836522e-14 2 -0.064183075857232597
		 3 -1.4324633446509747 4 -3.4329710123153223 5 -5.7145928270821083 6 -8.6138567871280127
		 7 -12.229743323406346 8 -16.16235602569569 9 -17.55544574547546 10 -11.072489150443365
		 11 -1.1836406003277786 12 4.4578399019703649 13 4.5659356432981824 14 1.5031802588829211
		 15 -1.3829652070999146 16 -4.9571391109789049 17 -9.2863766073840335 18 -11.117191652297974
		 19 -11.073564068015736 20 -11.708541966851067 21 -12.906460470916844 22 -14.145715106563108
		 23 -15.002937899965819 24 -15.177611351013184 25 -15.177611351013184 26 -15.177611351013184
		 27 -15.177611351013184 28 -15.177611351013184 29 -15.177611351013184 30 -15.177611351013184
		 31 -15.177611351013184 32 -15.177611351013184 33 -15.177611351013184 34 -15.177611351013184
		 38 -1.1229386832293381e-15 39 2.9862104387516464 40 5.08192441195051 41 5.8877079296112074
		 42 5.5925676453908366 43 6.927644888467027 44 12.368978062984958 45 20.257806804215726
		 46 27.831401946210505 47 35.290339355468795 48 9.8773589735266079 49 -20.371269130799355
		 50 -29.672284206708071 51 -21.356357560796408 52 -5.9919638672312008 53 6.7479834461212373
		 54 9.9568662895733748 55 0.84563896726136245 56 -11.373077392578125 57 -20.084643129665064
		 58 -27.583748621097079 59 -32.244415671046852 60 -34.415427085646144 61 -36.889236020380174
		 62 -37.250911251035689 63 -29.365327112910602 64 -20.565439615918706 65 -15.976157251432218
		 66 -15.177611351013184 67 -15.177611351013184 68 -15.177611351013184 69 -15.177611351013184
		 70 -15.177611351013184 71 -15.177611351013184 72 -15.177611351013184 73 -15.177611351013184
		 74 -15.177611351013184 75 -15.177611351013184 76 -15.177611351013184 80 7.6235870575896113e-15
		 81 1.2927034185411199 82 1.7423574103510797 83 1.9096748713941187 84 1.4303014312135134
		 85 -0.17603485353667567 86 -2.523704431925696 87 -4.9802056421065561 88 -7.173049307055412
		 89 -9.7182575476072284 90 -10.772456551596019 91 -9.6618538618087619 92 -6.1684150043480592
		 93 0.32846674822119148 94 7.474141192422354 95 11.540670239227129 96 5.7929744802020648
		 97 -8.868507477286391 98 -20.255702749756754 99 -21.784801240399016 100 -8.4220055054483396
		 101 14.084804828110071 102 21.778457641601562 103 20.713611194386779 104 20.210646217967376
		 105 18.710527609574562 106 13.77247838687898 107 3.3937360279348767 108 -12.792969879177354
		 109 -27.952139110104554 110 -35.676042717057776 111 -36.893882751464851 112 -36.893882751464851
		 113 -36.893882751464851 114 -36.893882751464851 115 -36.893882751464851 116 -36.893882751464851
		 117 -36.893882751464851 118 -36.893882751464851 119 -36.893882751464851 120 -36.893882751464851
		 121 -36.893882751464851 122 -36.893882751464851 123 -36.893882751464851 127 -2.5772237805237602e-14
		 128 0.98786729790022454 129 2.2370437025562437 130 3.7676368625791157 131 5.5563312314679916
		 132 7.5742308003066521 133 10.157981611109145 134 14.569229347021418 135 21.321311262456785
		 136 29.822311939103457 137 38.648064363927205 138 46.088087695190154 139 53.102303515161921
		 140 57.72724978637698 141 59.181146826643484 142 62.037387150527579 143 -71.111285481180701
		 144 -45.889558850209575 145 -22.576586199782454 146 -7.897179776103469 147 0.11703491654425924
		 148 6.1787791882541425 149 11.656731169922084 150 15.550484834765932 151 13.786125470644999
		 152 2.5346476786294354 153 -11.373077392578125 154 -23.454214441602822 155 -32.489194486394069
		 156 -36.102519454615432 157 -38.626843920446589 158 -40.699248671536552 159 -41.468691802551952
		 160 -40.493986033290433 161 -38.632129699672973 162 -37.158678906142299 163 -36.893882751464851
		 164 -36.893882751464851 165 -36.893882751464851 166 -36.893882751464851 167 -36.893882751464851
		 168 -36.893882751464851 169 -36.893882751464851 170 -36.893882751464851 171 -36.893882751464851
		 172 -36.893882751464851 173 -36.893882751464851 174 -36.893882751464851 175 -36.893882751464851;
createNode animCurveTA -n "J_twist_L_rotateZ";
	rename -uid "DCD6DDF5-4F62-F3C8-2D81-B38F5F233E34";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -9.8694644240482875e-15 2 0.54695133400369256
		 3 1.7799840143998518 4 3.3023559524534876 5 4.9847736001183138 6 6.4417385129417291
		 7 7.5063627884967667 8 8.7121507339477038 9 11.994003625259415 10 17.962893250933778
		 11 22.157563615818436 12 23.639868170757723 13 26.322273679597171 14 30.091765386016981
		 15 32.267299652099609 16 31.373268815546552 17 28.667275861720622 18 26.612181312561042
		 19 25.000226837892964 20 22.509819092330478 21 19.452452174915802 22 16.792239159928272
		 23 15.300422202973134 24 15.060103416442873 25 15.060103416442873 26 15.060103416442873
		 27 15.060103416442873 28 15.060103416442873 29 15.060103416442873 30 15.060103416442873
		 31 15.060103416442873 32 15.060103416442873 33 15.060103416442873 34 15.060103416442873
		 38 -3.2779997711218092e-16 39 -3.4679950811832527 40 -6.8457575992363671 41 -11.163469924926723
		 42 -15.624325663407516 43 -18.981232731609037 44 -21.705745201603921 45 -25.359239256566838
		 46 -30.36021661420418 47 -30.338308181762656 48 20.648000682924607 49 43.832026610393896
		 50 44.359478823888828 51 42.687037573950633 52 38.485132682203414 53 34.712267532348626
		 54 32.480938696815848 55 31.417580500087013 56 29.668783187866214 57 26.792279657347649
		 58 21.603570540162316 59 15.680307417633655 60 12.454246919151885 61 11.430487915214217
		 62 12.15631708246833 63 15.576322198624538 64 16.47093606860054 65 15.399931285575937
		 66 15.060103416442873 67 15.060103416442873 68 15.060103416442873 69 15.060103416442873
		 70 15.060103416442873 71 15.060103416442873 72 15.060103416442873 73 15.060103416442873
		 74 15.060103416442873 75 15.060103416442873 76 15.060103416442873 80 -5.09863181676843e-15
		 81 -0.63247186965359081 82 -1.325094053350391 83 -0.25156284419603087 84 2.6132936648475038
		 85 5.1110931321986817 86 6.5852074808105288 87 8.1812748389827536 88 12.215013770169941
		 89 19.639702649683368 90 26.827895348975531 91 29.483896732330315 92 27.616889818957869
		 93 24.781252381727846 94 21.727625508093499 95 18.515405575886096 96 17.003010541492579
		 97 17.203795781873517 98 16.636002427376042 99 16.604990379323677 100 20.840648930680985
		 101 25.960790981224577 102 27.706514358520508 103 27.834545143993534 104 26.854291877681707
		 105 25.053414921809221 106 23.7769563938209 107 22.565322875242646 108 20.419002631323679
		 109 17.519000997439537 110 14.623232330610991 111 13.826603889465334 112 13.826603889465334
		 113 13.826603889465334 114 13.826603889465334 115 13.826603889465334 116 13.826603889465334
		 117 13.826603889465334 118 13.826603889465334 119 13.826603889465334 120 13.826603889465334
		 121 13.826603889465334 122 13.826603889465334 123 13.826603889465334 127 -1.464029533726225e-14
		 128 -0.91459923067502258 129 -1.5980713187094189 130 -2.0201550906556971 131 -2.1802147199695003
		 132 -2.1474904075990753 133 -1.6783984352879986 134 0.3068928668661271 135 3.217607532493941
		 136 5.2257220653125582 137 5.76163272510985 138 8.7889911455572189 139 21.894340650524811
		 140 45.031962799072438 141 67.909257867749062 142 79.82790792426907 143 60.832727663448871
		 144 58.8270487890181 145 49.142765148042898 146 39.308689699820071 147 33.683328504990548
		 148 30.515207914975171 149 27.662843363535607 150 25.482538674004203 151 25.231903602991782
		 152 27.62303058722393 153 29.668783187866214 154 26.582390802058995 155 18.884707190007756
		 156 13.547244733377411 157 10.263169730487309 158 7.8851227961877886 159 7.8466809553151373
		 160 10.032774046582412 161 12.327278473316408 162 13.631218514794401 163 13.826603889465334
		 164 13.826603889465334 165 13.826603889465334 166 13.826603889465334 167 13.826603889465334
		 168 13.826603889465334 169 13.826603889465334 170 13.826603889465334 171 13.826603889465334
		 172 13.826603889465334 173 13.826603889465334 174 13.826603889465334 175 13.826603889465334;
createNode animCurveTA -n "J_twist_R_rotateX";
	rename -uid "8AB32474-4A8E-8215-12CD-E9811E6E5303";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.5374667644850746e-14 2 -0.35571593510374827
		 3 -0.82387488652770424 4 -2.7800840451392648 5 -5.6494519277604498 6 -7.8590162747884902
		 7 -10.923974128340323 8 -15.592035171508645 9 -19.689558173691271 10 -21.834836655342677
		 11 -23.33496148711971 12 -26.26481457022264 13 -29.668478737252109 14 -29.70418338662753
		 15 -27.442058563232422 16 -26.144436338023223 17 -24.781176402014122 18 -24.195176143646236
		 19 -24.489988376953153 20 -25.131337675115692 21 -25.960772683092511 22 -26.756898149783925
		 23 -27.322550750914075 24 -27.442058563232422 25 -27.442058563232422 26 -27.442058563232422
		 27 -27.442058563232422 28 -27.442058563232422 29 -27.442058563232422 30 -27.442058563232422
		 31 -27.442058563232422 32 -27.442058563232422 33 -27.442058563232422 34 -27.442058563232422
		 38 -2.5374667644850746e-14 39 3.3861848195996003 40 5.9338473599922965 41 8.2496343708038129
		 42 11.169930556774018 43 15.495773788254935 44 21.465848099030673 45 28.971816731459331
		 46 37.781424827635647 47 49.776707763671965 48 72.070849569457337 49 -49.385284333113333
		 50 -63.143083031972154 51 -59.527312781528551 52 -53.674098123200032 53 -45.602317886352523
		 54 -41.296663538991169 55 -38.930607082406055 56 -32.166534423828125 57 -33.003937941320906
		 58 -32.124060223848716 59 -28.302829334103389 60 -26.304929167768588 61 -26.21791257959482
		 62 -25.995021930347502 63 -26.154276677155991 64 -26.725265218603365 65 -27.306160906309987
		 66 -27.442058563232422 67 -27.442058563232422 68 -27.442058563232422 69 -27.442058563232422
		 70 -27.442058563232422 71 -27.442058563232422 72 -27.442058563232422 73 -27.442058563232422
		 74 -27.442058563232422 75 -27.442058563232422 76 -27.442058563232422 80 1.6370112798408561e-14
		 81 2.1796312822781685 82 2.4927287504257922 83 1.7334948118461802 84 0.78837302483669058
		 85 -0.62273754492008038 86 -3.2086138472348669 87 -7.4033602266651597 88 -12.794961307785938
		 89 -18.367135942892151 90 -20.945341199074491 91 -21.126501655578611 92 -20.433959091019467
		 93 -19.471466353325628 94 -18.932546448204793 95 -18.82835716537797 96 -19.777712958783511
		 97 -21.93077945113183 98 -23.891555725211195 99 -24.998329732771623 100 -25.611018026726583
		 101 -26.436869566440567 102 -27.442058563232422 103 -25.133106134891541 104 -21.573220181607873
		 105 -21.829345842867482 106 -21.36833852337088 107 -21.314836803575766 108 -23.018535205265291
		 109 -25.451646497544786 110 -27.1006058961453 111 -27.442058563232422 112 -27.442058563232422
		 113 -27.442058563232422 114 -27.442058563232422 115 -27.442058563232422 116 -27.442058563232422
		 117 -27.442058563232422 118 -27.442058563232422 119 -27.442058563232422 120 -27.442058563232422
		 121 -27.442058563232422 122 -27.442058563232422 123 -27.442058563232422 127 -1.887402011752342e-14
		 128 1.6826652934319339 129 2.1430699890508338 130 2.1169205333013696 131 2.3273024179062713
		 132 3.471806062766015 133 6.1274218494328947 134 10.355701126903108 135 15.622237189530143
		 136 21.20307206882762 137 26.977122767543268 138 34.445482443219504 139 45.378918378693967
		 140 58.397504699707113 141 70.428078213409066 142 77.593085597232729 143 -76.439158646447453
		 144 -61.930690735882223 145 -48.392825992477256 146 -40.893187597216375 147 -39.654398807201261
		 148 -41.264139951433478 149 -40.516167146312895 150 -36.274769307929567 151 -33.666227800974212
		 152 -37.353975640378039 153 -41.91314697265625 154 -37.84455819801078 155 -28.690017084530634
		 156 -25.148539738834302 157 -25.833342782361171 158 -26.384388708583355 159 -26.820894902863476
		 160 -27.134386146109115 161 -27.33260465205932 162 -27.42892617946417 163 -27.442058563232422
		 164 -27.442058563232422 165 -27.442058563232422 166 -27.442058563232422 167 -27.442058563232422
		 168 -27.442058563232422 169 -27.442058563232422 170 -27.442058563232422 171 -27.442058563232422
		 172 -27.442058563232422 173 -27.442058563232422 174 -27.442058563232422 175 -27.442058563232422;
createNode animCurveTA -n "J_twist_R_rotateY";
	rename -uid "0A4F4D61-4F14-2CC7-1099-59B8AC90C8BB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.6706914945610203e-14 2 0.19231024426688642
		 3 1.8155040079824287 4 3.8625022434037071 5 4.4881953778169557 6 3.6712169483942971
		 7 3.2004669881779217 8 4.3866980056762115 9 5.6300247320222514 10 4.7048341648363596
		 11 3.1345933496343763 12 4.4231616149874835 13 16.137411329218864 14 31.410012412693987
		 15 36.893882751464851 16 35.559087467519568 17 34.398876461846484 18 33.951589385986324
		 19 34.217322435057881 20 34.796339938929293 21 35.547131375434439 22 36.270001885834205
		 23 36.784926069026092 24 36.893882751464851 25 36.893882751464851 26 36.893882751464851
		 27 36.893882751464851 28 36.893882751464851 29 36.893882751464851 30 36.893882751464851
		 31 36.893882751464851 32 36.893882751464851 33 36.893882751464851 34 36.893882751464851
		 38 2.6706914945610203e-14 39 -2.7575207857982229 40 -5.978543659738274 41 -9.7909986877441071
		 42 -14.533443525632041 43 -21.061876587878047 44 -30.419352837565906 45 -41.532373222506635
		 46 -51.519566606065816 47 -59.105946350097689 48 -66.58733076899405 49 29.474774560656662
		 50 42.610651320775133 51 34.807166264857571 52 28.954351420415499 53 28.420372581481939
		 54 26.609690238102647 55 14.544752675151097 56 1.3829652070999146 57 6.9392305501829723
		 58 17.407217876408144 59 24.908731114061442 60 27.321249188734559 61 28.129257267484878
		 62 29.818461949520358 63 32.26094612318402 64 34.835865564711227 65 36.545275158444234
		 66 36.893882751464851 67 36.893882751464851 68 36.893882751464851 69 36.893882751464851
		 70 36.893882751464851 71 36.893882751464851 72 36.893882751464851 73 36.893882751464851
		 74 36.893882751464851 75 36.893882751464851 76 36.893882751464851 80 -5.09863181676843e-15
		 81 -1.8364224964090381 82 -2.2518564902352436 83 -2.3587535190622826 84 -2.1904304979573315
		 85 -0.87194176767362097 86 1.6106648169649795 87 3.8522835110279856 88 4.592201668630854
		 89 5.0505983446599272 90 6.4921577397733135 91 7.6400078058242915 92 10.670776129548248
		 93 17.203636898554404 94 24.694741126335419 95 28.949457452457747 96 29.457078567281059
		 97 29.874044321264538 98 30.243877272062562 99 30.916746063245348 100 33.298529137802767
		 101 35.838994826135163 102 36.893882751464851 103 39.067505726327695 104 37.57486061405973
		 105 34.438696709871294 106 35.794024189914971 107 37.917370064967351 108 38.925896278301877
		 109 38.339670606600187 110 37.220450166300054 111 36.893882751464851 112 36.893882751464851
		 113 36.893882751464851 114 36.893882751464851 115 36.893882751464851 116 36.893882751464851
		 117 36.893882751464851 118 36.893882751464851 119 36.893882751464851 120 36.893882751464851
		 121 36.893882751464851 122 36.893882751464851 123 36.893882751464851 127 4.6733872900497626e-16
		 128 -3.8361804910896438 129 -6.4081210327052904 130 -8.2516836186148392 131 -9.7126985129560008
		 132 -10.978210627610958 133 -12.331190475618779 134 -14.736282073611315 135 -18.975852817515968
		 136 -24.616415414060995 137 -30.429772356468774 138 -36.01631388275986 139 -42.288913461140361
		 140 -49.087707641601618 141 -55.384621006517762 142 -60.859551807503976 143 30.715369343008305
		 144 30.954291023118234 145 27.239509673942546 146 23.10232892692331 147 21.510651529907371
		 148 22.387128016223748 149 26.031914395840882 150 31.316893181671968 151 31.9198799126927
		 152 23.209078032640349 153 15.177611351013184 154 22.210360084794907 155 32.092105529528723
		 156 34.833030231157935 157 35.408026737383437 158 35.891992897604595 159 36.28978934194766
		 160 36.586916170444617 161 36.781872944101998 162 36.880041526346787 163 36.893882751464851
		 164 36.893882751464851 165 36.893882751464851 166 36.893882751464851 167 36.893882751464851
		 168 36.893882751464851 169 36.893882751464851 170 36.893882751464851 171 36.893882751464851
		 172 36.893882751464851 173 36.893882751464851 174 36.893882751464851 175 36.893882751464851;
createNode animCurveTA -n "J_twist_R_rotateZ";
	rename -uid "1FA750D5-468F-0862-DF79-0895B1FA3499";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7.6235870575896113e-15 2 -0.3448961385861547
		 3 -0.25987090575145305 4 0.52298468826270861 5 0.5244191808841312 6 -1.7415148317393885
		 7 -5.2833586857983423 8 -8.7690730934142103 9 -12.094231467880293 10 -15.342906424515945
		 11 -17.500294205384201 12 -17.942204497240024 13 -17.637859143529575 14 -16.026506208512263
		 15 -13.826603889465334 16 -12.511741890322163 17 -11.77078552861116 18 -11.565621353149414
		 19 -11.768593810293133 20 -12.211686572582543 21 -12.787934540112802 22 -13.344647125475674
		 23 -13.7423209402026 24 -13.826603889465334 25 -13.826603889465334 26 -13.826603889465334
		 27 -13.826603889465334 28 -13.826603889465334 29 -13.826603889465334 30 -13.826603889465334
		 31 -13.826603889465334 32 -13.826603889465334 33 -13.826603889465334 34 -13.826603889465334
		 38 7.6235870575896113e-15 39 -0.82221863815730711 40 -1.3603720902533147 41 -1.9375061297416627
		 42 -2.9426208204030524 43 -5.1891980614706821 44 -9.2531537384338574 45 -13.644542378847236
		 46 -16.732802455049782 47 -21.36942108154301 48 -36.04129854652863 49 -55.656549399745828
		 50 -51.909421222187106 51 -46.769198539621982 52 -36.979930945065497 53 -28.701984405517571
		 54 -26.518016545970454 55 -29.439478018244841 56 -32.267299652099609 57 -31.375817943800048
		 58 -27.947731298411085 59 -22.827751652951207 60 -20.038477341874124 61 -19.065568961435417
		 62 -17.786840266681867 63 -16.348184160283619 64 -14.94753431094545 65 -14.018867090362674
		 66 -13.826603889465334 67 -13.826603889465334 68 -13.826603889465334 69 -13.826603889465334
		 70 -13.826603889465334 71 -13.826603889465334 72 -13.826603889465334 73 -13.826603889465334
		 74 -13.826603889465334 75 -13.826603889465334 76 -13.826603889465334 80 9.213864311005248e-15
		 81 0.31183862389648415 82 1.6904430257369307 83 3.5151291749398395 84 4.6843363871055388
		 85 4.556874738060289 86 4.2423868623406307 87 4.2697315642663645 88 1.0400898612606004
		 89 -8.5893989509791169 90 -19.365378058937665 91 -24.267718029022213 92 -23.300695181898519
		 93 -20.892530688785413 94 -17.767284295476202 95 -15.869635446297893 96 -16.812069615912264
		 97 -19.283728204738541 98 -21.395799325672147 99 -21.57054979432041 100 -18.594683871321944
		 101 -15.196529234931603 102 -13.826603889465334 103 -11.078780654814802 104 -10.686113021364021
		 105 -13.363180676917642 106 -12.136706467926507 107 -10.441828773438928 108 -10.464784463478189
		 109 -12.05784087552505 110 -13.501709550649929 111 -13.826603889465334 112 -13.826603889465334
		 113 -13.826603889465334 114 -13.826603889465334 115 -13.826603889465334 116 -13.826603889465334
		 117 -13.826603889465334 118 -13.826603889465334 119 -13.826603889465334 120 -13.826603889465334
		 121 -13.826603889465334 122 -13.826603889465334 123 -13.826603889465334 127 -2.2591683298406329e-14
		 128 3.4901411440699288 129 6.3626970537718188 130 8.3728249326185864 131 9.564985492587498
		 132 10.178571436252712 133 10.176572645387671 134 8.7725415318677165 135 7.2984858632270111
		 136 8.4026619395699242 137 12.505975857997406 138 15.29493352233226 139 12.909206303528267
		 140 4.9713366537093417 141 -6.6397876354556189 142 -16.392514513299332 143 -59.337153273991198
		 144 -56.895585384563596 145 -54.202974374518114 146 -52.662162056713683 147 -50.847793367703751
		 148 -45.213161831816727 149 -36.409310008596265 150 -29.77164007159881 151 -27.137281745372182
		 152 -23.685681639341247 153 -15.060103416442873 154 -17.697095644645962 155 -15.248981195842434
		 156 -12.168419274079552 157 -12.483927878521738 158 -12.81927495466609 159 -13.150128286458605
		 160 -13.446838397704012 161 -13.674934685947942 162 -13.806054547369886 163 -13.826603889465334
		 164 -13.826603889465334 165 -13.826603889465334 166 -13.826603889465334 167 -13.826603889465334
		 168 -13.826603889465334 169 -13.826603889465334 170 -13.826603889465334 171 -13.826603889465334
		 172 -13.826603889465334 173 -13.826603889465334 174 -13.826603889465334 175 -13.826603889465334;
createNode animCurveTA -n "J_whisker_L_rotateX";
	rename -uid "1A894193-4985-A53F-5674-97BD5B339F3E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 5.5799999237060547 2 5.5799999237060547
		 3 5.5799999237060547 4 5.5799999237060547 5 5.5799999237060547 6 5.5799999237060547
		 7 5.5799999237060547 8 5.5799999237060547 9 5.5799999237060547 10 5.5799999237060547
		 11 5.5799999237060547 12 5.5799999237060547 13 5.5799999237060547 14 5.5799999237060547
		 15 5.5799999237060547 16 5.5799999237060547 17 5.5799999237060547 18 5.5799999237060547
		 19 5.5799999237060547 20 5.5799999237060547 21 5.5799999237060547 22 5.5799999237060547
		 23 5.5799999237060547 24 5.5799999237060547 25 5.5799999237060547 26 5.5799999237060547
		 27 5.5799999237060547 28 5.5799999237060547 29 5.5799999237060547 30 5.5799999237060547
		 31 5.5799999237060547 32 5.5799999237060547 33 5.5799999237060547 34 5.5799999237060547
		 38 5.5799999237060547 39 5.5799999237060547 40 5.5799999237060547 41 5.5799999237060547
		 42 5.5799999237060547 43 5.5799999237060547 44 5.5799999237060547 45 5.5799999237060547
		 46 5.5799999237060547 47 5.5799999237060547 48 5.5799999237060547 49 5.5799999237060547
		 50 5.5799999237060547 51 5.5799999237060547 52 5.5799999237060547 53 5.5799999237060547
		 54 5.5799999237060547 55 5.5799999237060547 56 5.5799999237060547 57 5.5799999237060547
		 58 5.5799999237060547 59 5.5799999237060547 60 5.5799999237060547 61 5.5799999237060547
		 62 5.5799999237060547 63 5.5799999237060547 64 5.5799999237060547 65 5.5799999237060547
		 66 5.5799999237060547 67 5.5799999237060547 68 5.5799999237060547 69 5.5799999237060547
		 70 5.5799999237060547 71 5.5799999237060547 72 5.5799999237060547 73 5.5799999237060547
		 74 5.5799999237060547 75 5.5799999237060547 76 5.5799999237060547 80 5.5799999237060547
		 81 5.5799999237060547 82 5.5799999237060547 83 5.5799999237060547 84 5.5799999237060547
		 85 5.5799999237060547 86 5.5799999237060547 87 5.5799999237060547 88 5.5799999237060547
		 89 5.5799999237060547 90 5.5799999237060547 91 5.5799999237060547 92 5.5799999237060547
		 93 5.5799999237060547 94 5.5799999237060547 95 5.5799999237060547 96 5.5799999237060547
		 97 5.5799999237060547 98 5.5799999237060547 99 5.5799999237060547 100 5.5799999237060547
		 101 5.5799999237060547 102 5.5799999237060547 103 5.5799999237060547 104 5.5799999237060547
		 105 5.5799999237060547 106 5.5799999237060547 107 5.5799999237060547 108 5.5799999237060547
		 109 5.5799999237060547 110 5.5799999237060547 111 5.5799999237060547 112 5.5799999237060547
		 113 5.5799999237060547 114 5.5799999237060547 115 5.5799999237060547 116 5.5799999237060547
		 117 5.5799999237060547 118 5.5799999237060547 119 5.5799999237060547 120 5.5799999237060547
		 121 5.5799999237060547 122 5.5799999237060547 123 5.5799999237060547 127 5.5799999237060547
		 128 5.5799999237060547 129 5.5799999237060547 130 5.5799999237060547 131 5.5799999237060547
		 132 5.5799999237060547 133 5.5799999237060547 134 5.5799999237060547 135 5.5799999237060547
		 136 5.5799999237060547 137 5.5799999237060547 138 5.5799999237060547 139 5.5799999237060547
		 140 5.5799999237060547 141 5.5799999237060547 142 5.5799999237060547 143 5.5799999237060547
		 144 5.5799999237060547 145 5.5799999237060547 146 5.5799999237060547 147 5.5799999237060547
		 148 5.5799999237060547 149 5.5799999237060547 150 5.5799999237060547 151 5.5799999237060547
		 152 5.5799999237060547 153 5.5799999237060547 154 5.5799999237060547 155 5.5799999237060547
		 156 5.5799999237060547 157 5.5799999237060547 158 5.5799999237060547 159 5.5799999237060547
		 160 5.5799999237060547 161 5.5799999237060547 162 5.5799999237060547 163 5.5799999237060547
		 164 5.5799999237060547 165 5.5799999237060547 166 5.5799999237060547 167 5.5799999237060547
		 168 5.5799999237060547 169 5.5799999237060547 170 5.5799999237060547 171 5.5799999237060547
		 172 5.5799999237060547 173 5.5799999237060547 174 5.5799999237060547 175 5.5799999237060547;
createNode animCurveTA -n "J_whisker_L_rotateY";
	rename -uid "340CFFB3-4596-37F2-7664-AC8C26517EE0";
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
createNode animCurveTA -n "J_whisker_R_rotateX";
	rename -uid "6531D813-42A8-1E8E-2D84-8AB6C591D544";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 5.5799999237060547 2 5.5799999237060547
		 3 5.5799999237060547 4 5.5799999237060547 5 5.5799999237060547 6 5.5799999237060547
		 7 5.5799999237060547 8 5.5799999237060547 9 5.5799999237060547 10 5.5799999237060547
		 11 5.5799999237060547 12 5.5799999237060547 13 5.5799999237060547 14 5.5799999237060547
		 15 5.5799999237060547 16 5.5799999237060547 17 5.5799999237060547 18 5.5799999237060547
		 19 5.5799999237060547 20 5.5799999237060547 21 5.5799999237060547 22 5.5799999237060547
		 23 5.5799999237060547 24 5.5799999237060547 25 5.5799999237060547 26 5.5799999237060547
		 27 5.5799999237060547 28 5.5799999237060547 29 5.5799999237060547 30 5.5799999237060547
		 31 5.5799999237060547 32 5.5799999237060547 33 5.5799999237060547 34 5.5799999237060547
		 38 5.5799999237060547 39 5.5799999237060547 40 5.5799999237060547 41 5.5799999237060547
		 42 5.5799999237060547 43 5.5799999237060547 44 5.5799999237060547 45 5.5799999237060547
		 46 5.5799999237060547 47 5.5799999237060547 48 5.5799999237060547 49 5.5799999237060547
		 50 5.5799999237060547 51 5.5799999237060547 52 5.5799999237060547 53 5.5799999237060547
		 54 5.5799999237060547 55 5.5799999237060547 56 5.5799999237060547 57 5.5799999237060547
		 58 5.5799999237060547 59 5.5799999237060547 60 5.5799999237060547 61 5.5799999237060547
		 62 5.5799999237060547 63 5.5799999237060547 64 5.5799999237060547 65 5.5799999237060547
		 66 5.5799999237060547 67 5.5799999237060547 68 5.5799999237060547 69 5.5799999237060547
		 70 5.5799999237060547 71 5.5799999237060547 72 5.5799999237060547 73 5.5799999237060547
		 74 5.5799999237060547 75 5.5799999237060547 76 5.5799999237060547 80 5.5799999237060547
		 81 5.5799999237060547 82 5.5799999237060547 83 5.5799999237060547 84 5.5799999237060547
		 85 5.5799999237060547 86 5.5799999237060547 87 5.5799999237060547 88 5.5799999237060547
		 89 5.5799999237060547 90 5.5799999237060547 91 5.5799999237060547 92 5.5799999237060547
		 93 5.5799999237060547 94 5.5799999237060547 95 5.5799999237060547 96 5.5799999237060547
		 97 5.5799999237060547 98 5.5799999237060547 99 5.5799999237060547 100 5.5799999237060547
		 101 5.5799999237060547 102 5.5799999237060547 103 5.5799999237060547 104 5.5799999237060547
		 105 5.5799999237060547 106 5.5799999237060547 107 5.5799999237060547 108 5.5799999237060547
		 109 5.5799999237060547 110 5.5799999237060547 111 5.5799999237060547 112 5.5799999237060547
		 113 5.5799999237060547 114 5.5799999237060547 115 5.5799999237060547 116 5.5799999237060547
		 117 5.5799999237060547 118 5.5799999237060547 119 5.5799999237060547 120 5.5799999237060547
		 121 5.5799999237060547 122 5.5799999237060547 123 5.5799999237060547 127 5.5799999237060547
		 128 5.5799999237060547 129 5.5799999237060547 130 5.5799999237060547 131 5.5799999237060547
		 132 5.5799999237060547 133 5.5799999237060547 134 5.5799999237060547 135 5.5799999237060547
		 136 5.5799999237060547 137 5.5799999237060547 138 5.5799999237060547 139 5.5799999237060547
		 140 5.5799999237060547 141 5.5799999237060547 142 5.5799999237060547 143 5.5799999237060547
		 144 5.5799999237060547 145 5.5799999237060547 146 5.5799999237060547 147 5.5799999237060547
		 148 5.5799999237060547 149 5.5799999237060547 150 5.5799999237060547 151 5.5799999237060547
		 152 5.5799999237060547 153 5.5799999237060547 154 5.5799999237060547 155 5.5799999237060547
		 156 5.5799999237060547 157 5.5799999237060547 158 5.5799999237060547 159 5.5799999237060547
		 160 5.5799999237060547 161 5.5799999237060547 162 5.5799999237060547 163 5.5799999237060547
		 164 5.5799999237060547 165 5.5799999237060547 166 5.5799999237060547 167 5.5799999237060547
		 168 5.5799999237060547 169 5.5799999237060547 170 5.5799999237060547 171 5.5799999237060547
		 172 5.5799999237060547 173 5.5799999237060547 174 5.5799999237060547 175 5.5799999237060547;
createNode animCurveTA -n "J_whisker_R_rotateY";
	rename -uid "02CE3665-4BCE-D150-4BF5-3BAE6756ADD1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.7200000286102295 2 -3.7200000286102295
		 3 -3.7200000286102295 4 -3.7200000286102295 5 -3.7200000286102295 6 -3.7200000286102295
		 7 -3.7200000286102295 8 -3.7200000286102295 9 -3.7200000286102295 10 -3.7200000286102295
		 11 -3.7200000286102295 12 -3.7200000286102295 13 -3.7200000286102295 14 -3.7200000286102295
		 15 -3.7200000286102295 16 -3.7200000286102295 17 -3.7200000286102295 18 -3.7200000286102295
		 19 -3.7200000286102295 20 -3.7200000286102295 21 -3.7200000286102295 22 -3.7200000286102295
		 23 -3.7200000286102295 24 -3.7200000286102295 25 -3.7200000286102295 26 -3.7200000286102295
		 27 -3.7200000286102295 28 -3.7200000286102295 29 -3.7200000286102295 30 -3.7200000286102295
		 31 -3.7200000286102295 32 -3.7200000286102295 33 -3.7200000286102295 34 -3.7200000286102295
		 38 -3.7200000286102295 39 -3.7200000286102295 40 -3.7200000286102295 41 -3.7200000286102295
		 42 -3.7200000286102295 43 -3.7200000286102295 44 -3.7200000286102295 45 -3.7200000286102295
		 46 -3.7200000286102295 47 -3.7200000286102295 48 -3.7200000286102295 49 -3.7200000286102295
		 50 -3.7200000286102295 51 -3.7200000286102295 52 -3.7200000286102295 53 -3.7200000286102295
		 54 -3.7200000286102295 55 -3.7200000286102295 56 -3.7200000286102295 57 -3.7200000286102295
		 58 -3.7200000286102295 59 -3.7200000286102295 60 -3.7200000286102295 61 -3.7200000286102295
		 62 -3.7200000286102295 63 -3.7200000286102295 64 -3.7200000286102295 65 -3.7200000286102295
		 66 -3.7200000286102295 67 -3.7200000286102295 68 -3.7200000286102295 69 -3.7200000286102295
		 70 -3.7200000286102295 71 -3.7200000286102295 72 -3.7200000286102295 73 -3.7200000286102295
		 74 -3.7200000286102295 75 -3.7200000286102295 76 -3.7200000286102295 80 -3.7200000286102295
		 81 -3.7200000286102295 82 -3.7200000286102295 83 -3.7200000286102295 84 -3.7200000286102295
		 85 -3.7200000286102295 86 -3.7200000286102295 87 -3.7200000286102295 88 -3.7200000286102295
		 89 -3.7200000286102295 90 -3.7200000286102295 91 -3.7200000286102295 92 -3.7200000286102295
		 93 -3.7200000286102295 94 -3.7200000286102295 95 -3.7200000286102295 96 -3.7200000286102295
		 97 -3.7200000286102295 98 -3.7200000286102295 99 -3.7200000286102295 100 -3.7200000286102295
		 101 -3.7200000286102295 102 -3.7200000286102295 103 -3.7200000286102295 104 -3.7200000286102295
		 105 -3.7200000286102295 106 -3.7200000286102295 107 -3.7200000286102295 108 -3.7200000286102295
		 109 -3.7200000286102295 110 -3.7200000286102295 111 -3.7200000286102295 112 -3.7200000286102295
		 113 -3.7200000286102295 114 -3.7200000286102295 115 -3.7200000286102295 116 -3.7200000286102295
		 117 -3.7200000286102295 118 -3.7200000286102295 119 -3.7200000286102295 120 -3.7200000286102295
		 121 -3.7200000286102295 122 -3.7200000286102295 123 -3.7200000286102295 127 -3.7200000286102295
		 128 -3.7200000286102295 129 -3.7200000286102295 130 -3.7200000286102295 131 -3.7200000286102295
		 132 -3.7200000286102295 133 -3.7200000286102295 134 -3.7200000286102295 135 -3.7200000286102295
		 136 -3.7200000286102295 137 -3.7200000286102295 138 -3.7200000286102295 139 -3.7200000286102295
		 140 -3.7200000286102295 141 -3.7200000286102295 142 -3.7200000286102295 143 -3.7200000286102295
		 144 -3.7200000286102295 145 -3.7200000286102295 146 -3.7200000286102295 147 -3.7200000286102295
		 148 -3.7200000286102295 149 -3.7200000286102295 150 -3.7200000286102295 151 -3.7200000286102295
		 152 -3.7200000286102295 153 -3.7200000286102295 154 -3.7200000286102295 155 -3.7200000286102295
		 156 -3.7200000286102295 157 -3.7200000286102295 158 -3.7200000286102295 159 -3.7200000286102295
		 160 -3.7200000286102295 161 -3.7200000286102295 162 -3.7200000286102295 163 -3.7200000286102295
		 164 -3.7200000286102295 165 -3.7200000286102295 166 -3.7200000286102295 167 -3.7200000286102295
		 168 -3.7200000286102295 169 -3.7200000286102295 170 -3.7200000286102295 171 -3.7200000286102295
		 172 -3.7200000286102295 173 -3.7200000286102295 174 -3.7200000286102295 175 -3.7200000286102295;
createNode animCurveTA -n "J_wrist_L_rotateX";
	rename -uid "8088ED7E-459C-A0CE-B81C-648F408E224F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 540 2 541.09018929368619 3 540.13303803704696
		 4 537.14693814499526 5 534.16844335945279 6 531.44082672664103 7 528.43276602915046
		 8 524.28086718750023 9 513.73738855882266 10 500.22692227027517 11 498.53013545639658
		 12 503.82363270997013 13 498.85068452072096 14 486.17240394638998 15 479.32745361328119
		 16 477.77071210265643 17 474.76337832517038 18 474.26430303955078 19 474.7110193761709
		 20 472.70888113085431 21 467.29388930056064 22 459.8901046103652 23 453.66287042007963
		 24 452.25482177734375 25 452.25482177734375 26 452.25482177734375 27 452.25482177734375
		 28 452.25482177734375 29 452.25482177734375 30 452.25482177734375 31 452.25482177734375
		 32 452.25482177734375 33 452.25482177734375 34 452.25482177734375 38 540 39 538.24959594716188
		 40 541.04607457593045 41 546.50789062499996 42 554.37150851440401 43 564.46949135900968
		 44 575.8568750995455 45 588.49525626129343 46 608.44629027767553 47 672.56553222656305
		 48 740.58811929570459 49 756.65369695095137 50 765.11004996454199 51 783.92703328331152
		 52 808.13658013687666 53 827.40973632812506 54 836.72144390993697 55 833.87904176174868
		 56 828.14923095703125 57 824.43175047224395 58 823.93460600976221 59 828.12584354634191
		 60 832.49256608015821 61 828.09667071034949 62 817.81944243969565 63 814.63811168756297
		 64 813.46682798268841 65 812.50506451781916 66 812.25482177734375 67 812.25482177734375
		 68 812.25482177734375 69 812.25482177734375 70 812.25482177734375 71 812.25482177734375
		 72 812.25482177734375 73 812.25482177734375 74 812.25482177734375 75 812.25482177734375
		 76 812.25482177734375 80 540 81 544.64675189673494 82 547.27402311815536 83 549.04341575882063
		 84 549.50432980408959 85 549.0855800771908 86 547.85068547644585 87 544.95760285669451
		 88 540.12322090180089 89 533.74140106489222 90 524.69299340205282 91 515.33237152099628
		 92 510.73470764659692 93 508.68022283535925 94 502.65326854762907 95 489.86191995885434
		 96 476.42220576124129 97 468.50669554755797 98 463.88362731762317 99 460.40293632849875
		 100 461.43353904010485 101 461.56124347686995 102 321.69345092773438 103 325.26089827852832
		 104 327.68142577886255 105 502.3898325707961 106 489.92223773711072 107 476.3420315617671
		 108 464.43590336271535 109 455.44484389251915 110 451.25711531113609 111 450.91070556640625
		 112 450.91070556640625 113 450.91070556640625 114 450.91070556640625 115 450.91070556640625
		 116 450.91070556640625 117 450.91070556640625 118 450.91070556640625 119 450.91070556640625
		 120 450.91070556640625 121 450.91070556640625 122 450.91070556640625 123 450.91070556640625
		 127 900 128 908.61311624674863 129 914.24335693317846 130 917.84538852029914 131 920.724448722528
		 132 924.42960528953688 133 930.42492188006031 134 939.27499066286668 135 951.32832206858427
		 136 968.41581696428625 137 987.88742200267666 138 848.89518408039726 139 869.14255185808474
		 140 873.92443896484372 141 872.59314062806243 142 876.48148807292057 143 897.70410970415367
		 144 928.05683201085242 145 893.67574313842476 146 792.31703687893628 147 806.48818785588276
		 148 816.85993838392017 149 823.29232962713445 150 827.76641902456481 151 831.41269764582319
		 152 832.57019075868561 153 828.14923095703125 154 822.50609999997914 155 820.83473335764359
		 156 822.99079918014115 157 821.39990983363577 158 815.66455292674482 159 809.34231204727064
		 160 807.69744242090758 161 809.15355457695171 162 810.64257534821195 163 810.91070556640636
		 164 810.91070556640636 165 810.91070556640636 166 810.91070556640636 167 810.91070556640636
		 168 810.91070556640636 169 810.91070556640636 170 810.91070556640636 171 810.91070556640636
		 172 810.91070556640636 173 810.91070556640636 174 810.91070556640636 175 810.91070556640636;
createNode animCurveTA -n "J_wrist_L_rotateY";
	rename -uid "99954B86-43DC-7B11-78E5-7EBEC00F5D67";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 540 2 540.13327111401202 3 542.8628154972622
		 4 546.77439465822511 5 551.16221380695686 6 556.72228333336955 7 563.64912257644755
		 8 570.99888134765604 9 571.87541478168725 10 555.31607203884494 11 534.35559485558736
		 12 523.8862289733886 13 521.74176377977642 14 523.27522591602553 15 525.92266845703125
		 16 532.62379318603223 17 541.3561063618564 18 545.77700585937498 19 546.72312563043704
		 20 548.85889400274573 21 551.70825290975756 22 554.14939390278516 23 555.47852566777453
		 24 555.6859130859375 25 555.6859130859375 26 555.6859130859375 27 555.6859130859375
		 28 555.6859130859375 29 555.6859130859375 30 555.6859130859375 31 555.6859130859375
		 32 555.6859130859375 33 555.6859130859375 34 555.6859130859375 38 540 39 534.07882160633108
		 40 529.75970384631501 41 527.56195556640625 42 526.84556217447914 43 522.2377296688835
		 44 509.1950752578008 45 491.01109107275744 46 473.02478973140859 47 466.70078125000003
		 48 491.74079519879143 49 524.58082393186942 50 538.94680093529098 51 535.06021829729661
		 52 521.49197390632889 53 506.9110668945313 54 504.37924576916356 55 520.98167737812844
		 56 542.81982421875 57 559.41244786211917 58 576.42180175262206 59 590.18550283626621
		 60 597.52985913750251 61 602.04670481031781 62 599.36638855167314 63 581.06335298405838
		 64 564.36147366037176 65 556.88172796716492 66 555.6859130859375 67 555.6859130859375
		 68 555.6859130859375 69 555.6859130859375 70 555.6859130859375 71 555.6859130859375
		 72 555.6859130859375 73 555.6859130859375 74 555.6859130859375 75 555.6859130859375
		 76 555.6859130859375 80 540 81 537.38919742189785 82 536.4358223500933 83 536.16976874215266
		 84 537.3595829382657 85 540.75516402907601 86 545.49090857032206 87 550.30673759927549
		 88 554.3193541690282 89 558.25858679962164 90 557.7799568293824 91 552.68898925781252
		 92 545.03675049806452 93 532.59233518110022 94 518.51282694415647 95 510.24831050791062
		 96 520.30994710494042 97 545.93928003765302 98 566.06112236578292 99 568.10366166427559
		 100 541.43691595985786 101 492.83691777002377 102 411.40380859375 103 408.80037309732239
		 104 407.10826090741324 105 495.55666778428213 106 503.72128459058484 107 521.70852237950544
		 108 550.25896377706215 109 577.32737717006967 110 592.43886073189037 111 595.27093505859375
		 112 595.27093505859375 113 595.27093505859375 114 595.27093505859375 115 595.27093505859375
		 116 595.27093505859375 117 595.27093505859375 118 595.27093505859375 119 595.27093505859375
		 120 595.27093505859375 121 595.27093505859375 122 595.27093505859375 123 595.27093505859375
		 127 540 128 537.95809927461596 129 535.34499363635837 130 532.19747885451022 131 528.58796736516103
		 132 524.57505169641422 133 519.63065276891996 134 511.88162042942173 135 500.84983297293513
		 136 487.93931881277877 137 475.20284658976999 138 421.09994750322579 139 405.39435517447293
		 140 382.74076416015606 141 363.39650975314356 142 354.54979666926607 143 355.24449369594032
		 144 362.59560205838443 145 420.99516031919097 146 519.77261947227009 147 514.76927215804528
		 148 508.72347855517319 149 502.03983389145975 150 497.01728958382887 151 500.76764469606047
		 152 519.79834040775427 153 542.81982421875 154 565.11012093545321 155 586.48879006937204
		 156 597.71020561903345 157 604.57413767169783 158 609.07257702403183 159 608.91488962108576
		 160 604.47345681119134 161 599.2894083342261 162 595.84844629778183 163 595.27093505859375
		 164 595.27093505859375 165 595.27093505859375 166 595.27093505859375 167 595.27093505859375
		 168 595.27093505859375 169 595.27093505859375 170 595.27093505859375 171 595.27093505859375
		 172 595.27093505859375 173 595.27093505859375 174 595.27093505859375 175 595.27093505859375;
createNode animCurveTA -n "J_wrist_L_rotateZ";
	rename -uid "55F07F24-4D3C-0AEC-9BA8-9FB02B1EE842";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 180 2 181.09363897248355 3 183.5654768863601
		 4 186.71277351754384 5 190.31759337725609 6 193.67688163621074 7 196.61776431480715
		 8 200.49610632324203 9 208.98863973082953 10 219.01176055036279 11 223.31218265351797
		 12 225.04491154522808 13 229.7893700730462 14 236.52624017871148 15 240.88912963867188
		 16 240.7040281276897 17 237.7911125142623 18 235.1208206176758 19 232.18849377402486
		 20 228.0045272257409 21 223.18934023684557 22 219.31702063049912 23 217.38383090090591
		 24 217.11451721191409 25 217.11451721191409 26 217.11451721191409 27 217.11451721191409
		 28 217.11451721191409 29 217.11451721191409 30 217.11451721191409 31 217.11451721191409
		 32 217.11451721191409 33 217.11451721191409 34 217.11451721191409 38 180 39 173.0100910646737
		 40 166.30364258196533 41 157.90269287109382 42 149.40264001464868 43 143.62087879073229
		 44 140.35552545290574 45 136.95808912295391 46 137.02628295879614 47 180.40042724609424
		 48 235.85718012249265 49 255.50208524482116 50 267.84500868733716 51 262.4654022387291
		 52 249.53451251205126 53 240.17363708496089 54 236.8099242907673 55 237.80213912566819
		 56 240.34689331054688 57 242.11643920305474 58 241.42367642616748 59 237.34858428799382
		 60 234.56696904325165 61 238.96935822794399 62 242.77149106758787 63 234.08109509405787
		 64 224.56166164991814 65 218.3850112703868 66 217.11451721191409 67 217.11451721191409
		 68 217.11451721191409 69 217.11451721191409 70 217.11451721191409 71 217.11451721191409
		 72 217.11451721191409 73 217.11451721191409 74 217.11451721191409 75 217.11451721191409
		 76 217.11451721191409 80 180 81 178.7881968454179 82 177.46224059091298 83 179.64766349260501
		 84 185.33792986406601 85 190.19537660474194 86 193.00170686400671 87 196.20581250093412
		 88 204.64306325636102 89 220.36516539211664 90 235.61461849457248 91 240.83926239013672
		 92 236.01158590417327 93 228.62316921620152 94 220.41789011972128 95 211.11348415022488
		 96 208.70351830514917 97 216.63127200262892 98 224.32192411850912 99 226.10976681186398
		 100 223.36739305664892 101 204.74731282393387 102 50.977008819580078 103 52.243677849497125
		 104 50.717890954277145 105 225.57155697550093 106 221.09835759966714 107 220.37957826774624
		 108 225.05232891033458 109 235.33137461821883 110 243.86430359436861 111 245.39726257324219
		 112 245.39726257324219 113 245.39726257324219 114 245.39726257324219 115 245.39726257324219
		 116 245.39726257324219 117 245.39726257324219 118 245.39726257324219 119 245.39726257324219
		 120 245.39726257324219 121 245.39726257324219 122 245.39726257324219 123 245.39726257324219
		 127 180 128 178.24767079808768 129 177.0922272576702 130 176.56462598492499 131 176.6701137340377
		 132 177.36523875738646 133 179.45821605374218 134 186.00108044350554 135 197.46223788426855
		 136 213.30959450149572 137 229.78825784916893 138 88.349210678873618 139 112.7264625072483
		 140 129.03221850585953 141 141.78720373705085 142 148.84978893728956 143 138.79254595729304
		 144 115.48341353286112 145 149.59196024070027 146 248.37224027442923 147 237.0834263499772
		 148 230.23877193026627 149 223.52524214172354 150 218.48265741264572 151 219.61052785759875
		 152 229.78940745497727 153 240.34689331054688 154 245.35434009311965 155 244.31248649846296
		 156 241.86361275349182 157 242.62774448503771 158 246.3545366723846 159 250.35414730286109
		 160 250.2647841844753 161 247.80539348874774 162 245.76225941199996 163 245.39726257324219
		 164 245.39726257324219 165 245.39726257324219 166 245.39726257324219 167 245.39726257324219
		 168 245.39726257324219 169 245.39726257324219 170 245.39726257324219 171 245.39726257324219
		 172 245.39726257324219 173 245.39726257324219 174 245.39726257324219 175 245.39726257324219;
createNode animCurveTA -n "J_wrist_R_rotateX";
	rename -uid "D1451167-4F21-55F2-D35C-8A9C566C8135";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -180 2 -180.71268807090712 3 -181.65488958607898
		 4 -185.54313507296129 5 -191.30837988623153 6 -195.86533400263093 7 -202.13286612375731
		 8 -211.75024816894501 9 -220.21896653826045 10 -224.1453811180024 11 -226.51945518149813
		 12 -232.68686450424991 13 -245.42195529474589 14 -261.76457723936738 15 -269.08929443359375
		 16 -263.14150490729645 17 -257.49761530070396 18 -255.21532586669923 19 -256.47300116764768
		 20 -259.21497229301036 21 -262.76646737394526 22 -266.17063667427118 23 -268.58140083883893
		 24 -269.08929443359375 25 -269.08929443359375 26 -269.08929443359375 27 -269.08929443359375
		 28 -269.08929443359375 29 -269.08929443359375 30 -269.08929443359375 31 -269.08929443359375
		 32 -269.08929443359375 33 -269.08929443359375 34 -269.08929443359375 38 -180 39 -173.17449176061723
		 40 -167.88293762479489 41 -162.75359680175782 42 -155.58078918965688 43 -142.70719954744376
		 44 -117.42366228481185 45 -251.07974303825316 46 -214.45290804650844 47 -190.36942749023427
		 48 -170.99784942494583 49 -151.33166461578671 50 -134.75378657141158 51 -146.76104872975043
		 52 -294.63005052880516 53 -283.6419165039062 54 -275.39686379392435 55 -260.23265153822661
		 56 -240.67253112792969 57 -244.86373729250388 58 -250.01711712026267 59 -249.93842329142046
		 60 -248.98828150420934 61 -249.86671095182459 62 -251.85077932137204 63 -256.32681334808899
		 64 -262.68278218697526 65 -267.92047823380454 66 -269.08929443359375 67 -269.08929443359375
		 68 -269.08929443359375 69 -269.08929443359375 70 -269.08929443359375 71 -269.08929443359375
		 72 -269.08929443359375 73 -269.08929443359375 74 -269.08929443359375 75 -269.08929443359375
		 76 -269.08929443359375 80 -180 81 -175.64784724053231 82 -175.07669934177397 83 -176.67698601865445
		 84 -178.60250607481458 85 -181.31643665647186 86 -186.29635587361392 87 -194.55536643047708
		 88 -205.61183251656641 89 -217.32854941994802 90 -222.90908424937973 91 -223.59296722412111
		 92 -223.84544686541915 93 -226.0096615330832 94 -231.20987702954224 95 -235.83630914680325
		 96 -238.77817653960921 97 -244.2209477220263 98 -248.83427036725263 99 -252.08267205457611
		 100 -257.49956542761146 101 -264.49559454963315 102 -269.08929443359375 103 -271.343778599019
		 104 -259.58807163581065 105 -251.81062988962444 106 -254.04767021519797 107 -259.91300721566859
		 108 -266.78121250209676 109 -269.58238216093935 110 -269.34850328198905 111 -269.08929443359375
		 112 -269.08929443359375 113 -269.08929443359375 114 -269.08929443359375 115 -269.08929443359375
		 116 -269.08929443359375 117 -269.08929443359375 118 -269.08929443359375 119 -269.08929443359375
		 120 -269.08929443359375 121 -269.08929443359375 122 -269.08929443359375 123 -269.08929443359375
		 127 -180 128 -176.86266379515993 129 -176.41349286617876 130 -176.97176065659033
		 131 -176.97797099985394 132 -174.98471412648323 133 -169.72288315464846 134 -160.64642149093521
		 135 -148.38327956530503 136 -134.07514991651229 137 -116.40247472150004 138 -80.436553502557544
		 139 -104.14698510851515 140 -174.55448083496077 141 -160.34162108647783 142 -153.68715284300839
		 143 -141.31933265713303 144 -119.90708103427816 145 -97.829339164539391 146 -83.579586141839286
		 147 -80.961156600932696 148 -86.024398578838543 149 -13.5633480286281 150 88.17752177255008
		 151 90.673556134227155 152 95.044703953671615 153 92.25482177734375 154 94.389748821790548
		 155 98.999203946470288 156 100.66682207888329 157 97.853505675611032 158 95.529935565951732
		 159 93.654885478571146 160 92.284652242401023 161 91.404940973836545 162 90.970850441290409
		 163 90.91070556640625 164 90.91070556640625 165 90.91070556640625 166 90.91070556640625
		 167 90.91070556640625 168 90.91070556640625 169 90.91070556640625 170 90.91070556640625
		 171 90.91070556640625 172 90.91070556640625 173 90.91070556640625 174 90.91070556640625
		 175 90.91070556640625;
createNode animCurveTA -n "J_wrist_R_rotateY";
	rename -uid "F7B2F3F8-4B53-CD4E-D5C0-42B978251B03";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -180 2 -180.38246261658966 3 -183.62904357462529
		 4 -187.75160066821954 5 -188.99816913472387 6 -187.05786833354415 7 -185.31147919919539
		 8 -186.15600671386713 9 -186.71545775900734 10 -183.26090662088845 11 -179.0512876137584
		 12 -180.33404742486164 13 -200.12717892183665 14 -225.5241578143372 15 -235.27091979980469
		 16 -235.40945475171534 17 -235.21499638148717 18 -235.07531329345701 19 -235.14154161110704
		 20 -235.25217089518077 21 -235.32739676012309 22 -235.32658434631711 23 -235.28473405773136
		 24 -235.27091979980469 25 -235.27091979980469 26 -235.27091979980469 27 -235.27091979980469
		 28 -235.27091979980469 29 -235.27091979980469 30 -235.27091979980469 31 -235.27091979980469
		 32 -235.27091979980469 33 -235.27091979980469 34 -235.27091979980469 38 -180 39 -174.53987320688469
		 40 -168.22296442724706 41 -160.82814849853523 42 -151.91055513763462 43 -140.68760667523273
		 44 -127.9599795073164 45 -59.646676198947389 46 -51.426007181318496 47 -38.646679000854405
		 48 -19.262456817916121 49 -0.28367455145645631 50 8.7503096994842391 51 27.15862590009753
		 52 167.42329325648709 53 156.76570281982418 54 155.24895208340618 55 173.75651937523611
		 56 194.07731628417969 57 184.42912063710207 58 164.56933909902818 59 147.52631898607544
		 60 141.0392387402074 61 139.17740205227597 62 135.75067726591982 63 131.46357370590673
		 64 127.48447804684545 65 125.16831103529246 66 124.72908782958983 67 124.72908782958983
		 68 124.72908782958983 69 124.72908782958983 70 124.72908782958983 71 124.72908782958983
		 72 124.72908782958983 73 124.72908782958983 74 124.72908782958983 75 124.72908782958983
		 76 124.72908782958983 80 -180 81 -176.31622252757532 82 -175.42819971466065 83 -175.18555914333888
		 84 -175.56325973993421 85 -178.30554240139818 86 -183.45011908476047 87 -188.20965282595884
		 88 -189.18363040358355 89 -186.91977936520868 90 -185.35631708025122 91 -185.5961563110352
		 92 -191.78182007273202 93 -204.93043495055588 94 -219.6637737624954 95 -227.78668584745756
		 96 -227.61292063758489 97 -225.68342277663095 98 -223.84236750104475 99 -224.02376945407366
		 100 -228.7801522999718 101 -233.73940839585802 102 -235.27091979980469 103 -240.92133722678977
		 104 -241.75536833364785 105 -235.92217652612806 106 -238.77343944917405 107 -242.54007753034838
		 108 -242.56619573571081 109 -239.30428128767988 110 -236.06866230493665 111 -235.27091979980469
		 112 -235.27091979980469 113 -235.27091979980469 114 -235.27091979980469 115 -235.27091979980469
		 116 -235.27091979980469 117 -235.27091979980469 118 -235.27091979980469 119 -235.27091979980469
		 120 -235.27091979980469 121 -235.27091979980469 122 -235.27091979980469 123 -235.27091979980469
		 127 180 128 187.76683530550551 129 193.0118651620125 130 196.72177465159871 131 199.67569277305992
		 132 202.39209107644209 133 205.50238981493482 134 210.65976090619355 135 219.11931339581164
		 136 230.45021790586227 137 242.66150491266833 138 250.80495524524508 139 271.79701442718618
		 140 308.25799218750012 141 324.00833455160955 142 334.25871538567031 143 343.11741900852735
		 144 354.58429349237537 145 361.6065244676239 146 362.92456186936823 147 362.86313387898042
		 148 366.52726674122727 149 431.57486204887124 150 508.14598855139269 151 504.13381558481848
		 152 515.59870641062219 153 524.3140869140625 154 513.31358163283448 155 492.42523382443835
		 156 484.68118799312094 157 484.56011153684346 158 484.52802866228581 159 484.55248186539632
		 160 484.61264808667761 161 484.67762391051463 162 484.72159303195457 163 484.72909545898443
		 164 484.72909545898443 165 484.72909545898443 166 484.72909545898443 167 484.72909545898443
		 168 484.72909545898443 169 484.72909545898443 170 484.72909545898443 171 484.72909545898443
		 172 484.72909545898443 173 484.72909545898443 174 484.72909545898443 175 484.72909545898443;
createNode animCurveTA -n "J_wrist_R_rotateZ";
	rename -uid "DA882593-464A-CB5C-E911-3BB092D6E28D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -180 2 -180.69136285441911 3 -180.55282856781625
		 4 -179.15257299009954 5 -179.3922781456863 6 -183.97631507873518 7 -191.096208076983
		 8 -198.44656787109352 9 -205.43746690451684 10 -211.34349852992082 11 -214.80128426130128
		 12 -216.08184022778889 13 -222.98856842667772 14 -237.64370800080584 15 -245.39726257324219
		 16 -239.42334171554003 17 -234.85611745421738 18 -233.23243695068362 19 -234.33209805301738
		 20 -236.73221562502334 21 -239.84547641524483 22 -242.83338871858558 23 -244.95097986208341
		 24 -245.39726257324219 25 -245.39726257324219 26 -245.39726257324219 27 -245.39726257324219
		 28 -245.39726257324219 29 -245.39726257324219 30 -245.39726257324219 31 -245.39726257324219
		 32 -245.39726257324219 33 -245.39726257324219 34 -245.39726257324219 38 -180 39 -181.81376872267691
		 40 -183.38036503531015 41 -185.4646380615234 42 -189.41864423624654 43 -198.92779959713641
		 44 -221.23765403469915 45 -82.345203891470931 46 -108.73927418679601 47 -118.89978332519532
		 48 -121.54687039451213 49 -119.4636592232451 50 -113.05655221702906 51 -122.03666110860073
		 52 -262.79886487771381 53 -252.42872283935546 54 -248.24761636347344 55 -241.92044292574516
		 56 -240.88912963867188 57 -241.58768825979951 58 -242.14471159137028 59 -240.04716546428449
		 60 -237.81291064235145 61 -237.1546570162092 62 -237.34542505178644 63 -239.11217478849449
		 64 -242.11812697264611 65 -244.7871851163008 66 -245.39726257324219 67 -245.39726257324219
		 68 -245.39726257324219 69 -245.39726257324219 70 -245.39726257324219 71 -245.39726257324219
		 72 -245.39726257324219 73 -245.39726257324219 74 -245.39726257324219 75 -245.39726257324219
		 76 -245.39726257324219 80 -180 81 -179.44617357180718 82 -176.71462738609316 83 -173.03331168901349
		 84 -170.65345767912572 85 -170.88487305532183 86 -171.62058437451213 87 -171.96601929800846
		 88 -178.93574495633439 89 -198.33754630480007 90 -219.82377151567786 91 -229.73283538818359
		 92 -229.33711216847425 93 -228.65292238635109 94 -229.15262131428233 95 -230.63658892915686
		 96 -233.56350991339906 97 -239.55305045899894 98 -244.42013934228856 99 -246.02880886695502
		 100 -245.19234716538671 101 -244.89877218155635 102 -245.39726257324219 103 -247.03009396751563
		 104 -240.77106589984243 105 -237.08576182131867 106 -238.04197846548897 107 -241.13133116037665
		 108 -245.09829262207319 109 -246.37710765355948 110 -245.70683278793547 111 -245.39726257324219
		 112 -245.39726257324219 113 -245.39726257324219 114 -245.39726257324219 115 -245.39726257324219
		 116 -245.39726257324219 117 -245.39726257324219 118 -245.39726257324219 119 -245.39726257324219
		 120 -245.39726257324219 121 -245.39726257324219 122 -245.39726257324219 123 -245.39726257324219
		 127 -180 128 -173.11091650888903 129 -167.39807428391131 130 -163.29844336911938
		 131 -160.8500227657824 132 -159.76082148406621 133 -160.36244383685445 134 -164.68971039690297
		 135 -170.80449082927316 136 -174.19101876558582 137 -175.65788268060092 138 -194.72405581701523
		 139 -156.32938079152424 140 -75.646036254882915 141 -86.212062644997076 142 -94.800450220062388
		 143 -103.70386279051637 144 -109.41875689847126 145 -109.33978633257811 146 -106.82978335048713
		 147 -103.08217167970436 148 -93.856660304945166 149 -160.41813925040745 150 -260.01666099497743
		 151 -257.5335004452038 152 -239.68082468358506 153 -217.11451721191409 154 -228.60280192944805
		 155 -237.34658511637986 156 -236.74702308283042 157 -238.92155237906323 158 -240.87106436261027
		 159 -242.56181092327142 160 -243.90121037398876 161 -244.83106366945773 162 -245.32443382924919
		 163 -245.39726257324219 164 -245.39726257324219 165 -245.39726257324219 166 -245.39726257324219
		 167 -245.39726257324219 168 -245.39726257324219 169 -245.39726257324219 170 -245.39726257324219
		 171 -245.39726257324219 172 -245.39726257324219 173 -245.39726257324219 174 -245.39726257324219
		 175 -245.39726257324219;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "563459EA-4EA3-AECB-1C0C-589373B2DD0E";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "8071CE76-4B73-C2CC-C5E9-C3B6D09B786B";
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
connectAttr "J_head.s" "J_snout.is";
connectAttr "J_snout_rotateX.o" "J_snout.rx";
connectAttr "J_head.s" "J_whisker_L.is";
connectAttr "J_whisker_L_rotateX.o" "J_whisker_L.rx";
connectAttr "J_whisker_L_rotateY.o" "J_whisker_L.ry";
connectAttr "J_head.s" "J_whisker_R.is";
connectAttr "J_whisker_R_rotateX.o" "J_whisker_R.rx";
connectAttr "J_whisker_R_rotateY.o" "J_whisker_R.ry";
connectAttr "J_head.s" "J_tusk_L.is";
connectAttr "J_tusk_L_rotateX.o" "J_tusk_L.rx";
connectAttr "J_head.s" "J_tusk_R.is";
connectAttr "J_tusk_R_rotateX.o" "J_tusk_R.rx";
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
connectAttr "J_chest.s" "J_winch.is";
connectAttr "J_chest.s" "J_anchor.is";
connectAttr "J_chest.s" "J_rope00.is";
connectAttr "J_chest.s" "J_rope01.is";
connectAttr "J_chest.s" "J_rope02.is";
connectAttr "J_chest.s" "J_rope03.is";
connectAttr "J_chest.s" "J_rope04.is";
connectAttr "J_chest.s" "J_rope05.is";
connectAttr "J_chest.s" "J_rope06.is";
connectAttr "J_chest.s" "J_rope07.is";
connectAttr "J_chest.s" "J_rope08.is";
connectAttr "J_chest.s" "J_rope09.is";
connectAttr "J_chest.s" "J_rope10.is";
connectAttr "J_chest.s" "J_rope11.is";
connectAttr "J_chest.s" "J_rope12.is";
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
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of 06_LanShan.ma

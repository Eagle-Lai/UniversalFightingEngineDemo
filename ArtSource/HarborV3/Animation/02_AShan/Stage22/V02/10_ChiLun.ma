//Maya ASCII 2025 scene
//Name: 10_ChiLun.ma
//Last modified: Tue, Dec 29, 2026 05:48:56 PM
//Codeset: 936
requires maya "2025";
currentUnit -l centimeter -a degree -t ntscf;
fileInfo "application" "maya";
fileInfo "product" "Maya 2025";
fileInfo "version" "2025";
fileInfo "cutIdentifier" "202402161156-0caf8d1269";
fileInfo "osv" "Windows 11 Home China v2009 (Build: 26300)";
fileInfo "UUID" "DBD079FB-43DB-642D-82C5-C2AE15D728C2";
createNode transform -s -n "persp";
	rename -uid "D889803F-4453-9B06-6AAF-A6A51D80E8A1";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 28 21 28 ;
	setAttr ".r" -type "double3" -27.938352729602379 44.999999999999972 -5.172681101354183e-14 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "B3BC599E-42A7-D0AA-E41B-7186312457AD";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999993;
	setAttr ".coi" 44.82186966202994;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "D06C08BA-4A74-9026-09D8-03A60CF1745C";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "1AE1D723-447D-6977-379C-669E72E81B5F";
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
	rename -uid "9EE777F6-45A7-C36F-604A-0BA205560E15";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "3506D358-4F01-DAF0-336A-6299E5C45D58";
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
	rename -uid "73CCADB4-4529-9219-E12A-54901E13910A";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "F436A18D-4D85-43B1-F137-01B71B141649";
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
	rename -uid "426F3D46-431C-A8C5-908F-4DB6053FDF37";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_pelvis" -p "J_root";
	rename -uid "B7B53A57-4282-3138-3B71-1896C6622A8E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_spine" -p "J_pelvis";
	rename -uid "94AE6D4B-4085-AA57-6C0B-48B55FF068DF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 14.539607048034668 4.4408920985006262e-16 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_chest" -p "J_spine";
	rename -uid "B6F5C890-4C25-B194-F13F-0293399A3DDF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 26.669559478759766 0.64325505495071411 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_neck" -p "J_chest";
	rename -uid "2599AE7E-49A3-F9FC-9406-7A839237A037";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 18.347064971923828 0.2246287614107132 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_head" -p "J_neck";
	rename -uid "F733E8CC-4F70-A37B-ABF8-3D91A2B278AE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 9.2210102081298828 -0.15315596759319305 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_L" -p "J_head";
	rename -uid "AC1A4631-40A9-4A3D-EF55-A886E630E77C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.4000000953674316 7.3000001907348633 11 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_eye_R" -p "J_head";
	rename -uid "2A4218C2-4658-EB29-B316-49ACB08B0945";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.4000000953674316 7.3000001907348633 11 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_jaw" -p "J_head";
	rename -uid "BEE83453-4D31-7A83-3FC9-E4BCA785DC33";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 4 7 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_L" -p "J_chest";
	rename -uid "12B9363C-4191-0712-12B1-79811EDB741D";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 7.5148530006408691 16.752935409545898 -0.05309407040476799 ;
	setAttr ".r" -type "double3" 1.5531469373122861e-18 -1.4460761547088623 1.8600000143051147 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_L" -p "J_clavicle_L";
	rename -uid "6E3CEE85-4F0D-D159-49E6-E2A559BE7308";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 15.969062805175781 -3.3875241279602051 -0.5901610255241394 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_L" -p "J_shoulder_L";
	rename -uid "300C21A4-4BDD-67BD-4C4A-8FB49B514BE6";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 17.970300674438477 -28.333854675292969 -0.28589072823524475 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_L" -p "J_elbow_L";
	rename -uid "E71C2764-499A-3DEA-AF2D-2995E8EECF41";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 10.312501907348633 -27.241342544555664 7.1268582344055176 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_L" -p "J_wrist_L";
	rename -uid "4D282A57-4988-6AA0-2E96-1F94A2EFA188";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.7936112880706787 -7.3795595169067383 1.9306343793869019 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_L" -p "J_palm_L";
	rename -uid "4363B434-4649-3B2D-A883-D5BBED6EA528";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -7.1054273576010019e-15 0 -1.0658141036401503e-14 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_L" -p "J_palm_L";
	rename -uid "3460A7A5-4448-EB5D-DE7B-85AB2E1DB5D3";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.4685958623886108 1.0200809240341187 2.9448461532592773 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_L" -p "J_index1_L";
	rename -uid "14328C05-4546-4636-C470-AE8003BA9B15";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.05438232421875 -2.6568136215209961 1.2161562442779541 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_L" -p "J_index2_L";
	rename -uid "2225D5A2-4367-29DB-B9E8-C39C30B9CC91";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.9454607963562012 -0.59398078918457031 1.3870165348052979 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_L" -p "J_palm_L";
	rename -uid "102AE840-42A9-D2A4-9929-08949AF2BAA5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.67731988430023193 -0.20129072666168213 1.1189181804656982 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_L" -p "J_middle1_L";
	rename -uid "59272954-40B1-8CB4-76DB-A6A45CCAB0E8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.049608707427978516 -2.6523332595825195 1.2063279151916504 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_L" -p "J_middle2_L";
	rename -uid "EDC7FE6B-4936-D1E7-2FBB-D09161AD010E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.870232105255127 -0.54635810852050781 1.5328329801559448 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_L" -p "J_palm_L";
	rename -uid "21DD3A34-4FD7-D54D-3769-2DBF201C150D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.34181463718414307 -0.82050859928131104 -0.86452871561050415 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_L" -p "J_ringFinger1_L";
	rename -uid "213850A7-49FB-3BF3-4DFB-FCBF5D331DE1";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.051620006561279297 -2.6541872024536133 1.2023662328720093 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_L" -p "J_ringFinger2_L";
	rename -uid "33E0BA1C-4274-411C-1FD1-3A9F3177A651";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.8020720481872559 -0.48347568511962891 1.6737937927246094 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_L" -p "J_palm_L";
	rename -uid "E9CDA8D6-4302-6B45-FBCF-ACAC7C367915";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.5178066492080688 -1.0251833200454712 -2.9564323425292969 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_L" -p "J_little1_L";
	rename -uid "CB6FFDCE-4DE5-3BD4-B440-02AC5AD35D3C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.060256004333496094 -2.6622171401977539 1.2046012878417969 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_L" -p "J_little2_L";
	rename -uid "1F59CDA1-4ABB-1620-A379-A48CB72207BB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.7399468421936035 -0.40438938140869141 1.8120200634002686 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_L" -p "J_palm_L";
	rename -uid "C2D9626C-46D8-5750-62AA-7FB1070D754B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.9851409196853638 5.7601971626281738 2.2196636199951172 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_L" -p "J_thumb1_L";
	rename -uid "29C532CC-4F3A-09BE-D9EA-0BB99AB6B9DE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.16037559509277344 -0.97261810302734375 2.5321781635284424 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_L" -p "J_thumb2_L";
	rename -uid "CEAD08E1-4EA9-1EC8-3C88-5E8F1357F9FD";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.1599574089050293 -2.3563356399536133 1.4593946933746338 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_L" -p "J_elbow_L";
	rename -uid "654D11EE-4E5B-5406-D5C4-5593F8AFBDD7";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 6.3937511444091797 -16.889631271362305 4.4186520576477051 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_rotor_L" -p "J_elbow_L";
	rename -uid "B4593961-4C49-CAC6-39E2-0791E141FA74";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.3394508361816406 0.7974320650100708 -0.73821157217025757 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_brake_L" -p "J_elbow_L";
	rename -uid "7933F760-45FE-6D81-08F4-118A7036EF68";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 16.10588264465332 0.7974320650100708 -0.73821139335632324 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_L" -p "J_shoulder_L";
	rename -uid "65B7D008-4CC3-A41B-1D07-5D981DA5B8DC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 17.970300674438477 -28.333854675292969 -0.28589072823524475 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_clavicle_R" -p "J_chest";
	rename -uid "DD4A9F7B-41F6-6455-003D-019B95058417";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -7.5148530006408691 16.752935409545898 -0.05309407040476799 ;
	setAttr ".r" -type "double3" 1.5531469373122861e-18 1.4460761547088623 -1.8600000143051147 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_shoulder_R" -p "J_clavicle_R";
	rename -uid "8C78D74B-4932-635F-2C7B-4AB10535B291";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -15.969062805175781 -3.3875241279602051 -0.5901610255241394 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbow_R" -p "J_shoulder_R";
	rename -uid "4D59F905-4E2C-E7AD-B164-8F9DE230E506";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -17.970300674438477 -28.333854675292969 -0.28589114546775818 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_wrist_R" -p "J_elbow_R";
	rename -uid "EF53F6CF-434C-6EF8-05ED-77B0AB51DA24";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -10.312501907348633 -27.241342544555664 7.1268577575683594 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_palm_R" -p "J_wrist_R";
	rename -uid "36BEC0D1-4B82-0C76-31B5-90AACFF22AF2";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.7936112880706787 -7.3795595169067383 1.9306343793869019 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.84000000000000019;
	setAttr ".fbxID" 5;
createNode joint -n "J_grip_R" -p "J_palm_R";
	rename -uid "8FFA5681-4D9E-12E8-AA03-C6AEE80703DD";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 7.1054273576010019e-15 0 3.5527136788005009e-15 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_index1_R" -p "J_palm_R";
	rename -uid "E378EE3B-4007-5E7C-4293-94A0F26EB161";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -1.4685958623886108 1.0200809240341187 2.9448461532592773 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index2_R" -p "J_index1_R";
	rename -uid "50D71A70-41D5-7E20-7D97-D48DC400A5B9";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.05438232421875 -2.6568136215209961 1.2161562442779541 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_index3_R" -p "J_index2_R";
	rename -uid "130596FD-4578-8094-188B-E3B15714D1D8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.9454607963562012 -0.59398078918457031 1.3870165348052979 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle1_R" -p "J_palm_R";
	rename -uid "4A56708F-46D5-3572-F902-6588E4F403FB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.67731988430023193 -0.20129072666168213 1.1189181804656982 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle2_R" -p "J_middle1_R";
	rename -uid "D749EA26-45FC-A5F7-6AD4-CF910D8A3E8C";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.049608707427978516 -2.6523332595825195 1.2063279151916504 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_middle3_R" -p "J_middle2_R";
	rename -uid "1C463BD2-4625-1E27-5928-16B3D96EBEC4";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.870232105255127 -0.54635810852050781 1.5328329801559448 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger1_R" -p "J_palm_R";
	rename -uid "8A5143F8-492F-5757-FDD2-23B8C735A55E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.34181463718414307 -0.82050859928131104 -0.86452871561050415 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger2_R" -p "J_ringFinger1_R";
	rename -uid "52AC01EE-4A81-782E-D9FB-928FE9157D9D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.051620006561279297 -2.6541872024536133 1.2023662328720093 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_ringFinger3_R" -p "J_ringFinger2_R";
	rename -uid "517ADB63-4CAE-367D-0C4F-868009583457";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.8020720481872559 -0.48347568511962891 1.6737937927246094 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little1_R" -p "J_palm_R";
	rename -uid "EC9FCAFD-4CFF-0A0A-CAD5-D897167DAC15";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.5178066492080688 -1.0251833200454712 -2.9564323425292969 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little2_R" -p "J_little1_R";
	rename -uid "7453C132-4AED-6D2C-95E4-77833E1AFE1B";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0.060256004333496094 -2.6622171401977539 1.2046012878417969 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_little3_R" -p "J_little2_R";
	rename -uid "46BC47BE-4EE5-445C-C80B-4D8260FA37DE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.7399468421936035 -0.40438938140869141 1.8120200634002686 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb1_R" -p "J_palm_R";
	rename -uid "E6C6D8CC-449E-D147-233A-428279E0A736";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.9851409196853638 5.7601971626281738 2.2196636199951172 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb2_R" -p "J_thumb1_R";
	rename -uid "4908C40F-4A9E-6BAF-F43E-E4950823BCC8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -0.16037559509277344 -0.97261810302734375 2.5321781635284424 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_thumb3_R" -p "J_thumb2_R";
	rename -uid "7C97AF5A-4BAC-74D8-9744-54A6049DCDB0";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 1.1599574089050293 -2.3563356399536133 1.4593946933746338 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.40600000000000008;
	setAttr ".fbxID" 5;
createNode joint -n "J_twist_R" -p "J_elbow_R";
	rename -uid "D50761B7-48C1-0D5B-A567-2B969AB8CECC";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -6.3937511444091797 -16.889631271362305 4.4186520576477051 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_rotor_R" -p "J_elbow_R";
	rename -uid "BA80AA23-476B-D8C4-7D51-C4AC33835F47";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.3394508361816406 0.7974320650100708 -0.73821181058883667 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_elbowCushion_R" -p "J_shoulder_R";
	rename -uid "A4F9932F-4317-2A14-201D-5092FBBF031D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -17.970300674438477 -28.333854675292969 -0.28589114546775818 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_L" -p "J_pelvis";
	rename -uid "A19F5EA3-46CF-43B1-F768-109AECE5EA3E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 10.82302188873291 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_L" -p "J_hip_L";
	rename -uid "4CBFABD9-4993-4029-104B-A9A53039E997";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 4.5640478134155273 -44.415229797363281 2.5525994300842285 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_L" -p "J_knee_L";
	rename -uid "5BE4AC58-48BC-62A2-AA8A-BF8A4B0201CE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 2.58323073387146 -41.35211181640625 -2.5525994300842285 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_L" -p "J_ankle_L";
	rename -uid "E3602DD6-4565-603E-EF18-D4A521243C13";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.5527136788005009e-15 -6.7031264305114746 12.895977973937988 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_heel_wheel_L" -p "J_ankle_L";
	rename -uid "93EA6EAD-40F8-026A-14DE-D3B44EA5955D";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 6.9461336135864258 -4.4313125610351562 -7.021690845489502 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_heel_brake_L" -p "J_ankle_L";
	rename -uid "60634A0F-476C-F976-5408-38BFFDD61838";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 6.9910597801208496 1.0108294486999512 -10.404396057128906 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_L" -p "J_pelvis";
	rename -uid "2031EBCD-4062-D38F-8ED9-099CA97BD5D8";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 10.82302188873291 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_hip_R" -p "J_pelvis";
	rename -uid "AF210789-4930-6134-28A4-1EA8830BDF7F";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -10.82302188873291 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_knee_R" -p "J_hip_R";
	rename -uid "7904FCF1-40FE-8F11-E2D4-589A958211E5";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -4.5640478134155273 -44.415229797363281 2.5525994300842285 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_ankle_R" -p "J_knee_R";
	rename -uid "F260B3B5-40D7-7DFB-4D10-53B88E42E1BB";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -2.58323073387146 -41.35211181640625 -2.5525994300842285 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_toe_R" -p "J_ankle_R";
	rename -uid "6CDAC203-4665-4E5B-682A-9A8248149C07";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 0 -6.7031264305114746 12.895977973937988 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_heel_wheel_R" -p "J_ankle_R";
	rename -uid "8B21D027-44CA-CE08-4925-EE994322B2DF";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -6.9461336135864258 -4.4313125610351562 -7.021690845489502 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_heel_brake_R" -p "J_ankle_R";
	rename -uid "3DD60130-476D-10F0-BF95-499416791842";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -6.9012079238891602 1.0108294486999512 -10.404396057128906 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.4;
	setAttr ".fbxID" 5;
createNode joint -n "J_hipCushion_R" -p "J_pelvis";
	rename -uid "2C00A8ED-49CD-36C9-9CC4-D0A4A0C4DD8A";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -10.82302188873291 0 0 ;
	setAttr ".ssc" no;
	setAttr ".radi" 1.1200000000000003;
	setAttr ".fbxID" 5;
createNode joint -n "J_cooler_1" -p "J_pelvis";
	rename -uid "5F950330-49D9-F8A5-A986-4EBA131ECAAE";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 9.8460855484008789 9.7713508605957031 12.450592994689941 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_cooler_2" -p "J_pelvis";
	rename -uid "22DB6701-4C0F-1431-848B-3BBF5F1FCD83";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" 3.3962869644165039 9.7713508605957031 13.932646751403809 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_cooler_3" -p "J_pelvis";
	rename -uid "B3192783-47ED-BE03-C125-B9B552D2C95E";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -3.3646113872528076 9.7713508605957031 13.741830825805664 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode joint -n "J_cooler_4" -p "J_pelvis";
	rename -uid "334D6815-4C65-F925-D28E-899CD92860A4";
	addAttr -is true -ci true -k true -sn "liw" -ln "lockInfluenceWeights" -min 0 -max 
		1 -at "bool";
	addAttr -ci true -h true -sn "fbxID" -ln "filmboxTypeID" -at "short";
	setAttr ".t" -type "double3" -9.939976692199707 9.7713508605957031 12.62514591217041 ;
	setAttr ".ssc" no;
	setAttr ".radi" 0.56000000000000016;
	setAttr ".fbxID" 5;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "3E9EE08D-4988-8C33-6468-14A0FBA19150";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode displayLayerManager -n "layerManager";
	rename -uid "A2C67C35-46FD-7848-DEF4-889923B998F4";
createNode displayLayer -n "defaultLayer";
	rename -uid "BA2565A9-46AC-102C-A415-E081B414F41F";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "90381348-400C-41C5-F59D-CCA2AEBF3EF7";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "42914463-4A34-F9E5-3423-A48AE824FFE7";
	setAttr ".g" yes;
createNode animCurveTA -n "J_ankle_L_rotateX";
	rename -uid "3FD93241-4A9F-44DD-EBD9-FEA81A6F692F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -15.393586158752441 2 -15.393586158752441
		 3 -15.393586158752441 4 -15.393586158752441 5 -16.742023005158345 6 -20.780245023625096
		 7 -25.471393978819457 8 -33.058341445922657 9 -36.384914398193359 10 -36.384914398193359
		 11 -36.384914398193359 12 -35.258105467299785 13 -21.312395185129919 14 -19.605905155142956
		 15 -20.324504852294922 16 -20.324504852294922 17 -20.324504852294922 18 -20.362367343902587
		 19 -20.82308588275616 20 -21.253448882041333 21 -20.553692691502139 22 -18.413562544203913
		 23 -16.012560114974207 24 -15.393586158752441 25 -15.393586158752441 26 -15.393586158752441
		 27 -15.393586158752441 28 -15.393586158752441 29 -15.393586158752441 30 -15.393586158752441
		 31 -15.393586158752441 32 -15.393586158752441 33 -15.393586158752441 34 -15.393586158752441
		 38 -42.171283721923828 39 -45.301112855460374 40 -48.84991940893444 41 -48.652099075317587
		 42 -41.670837451298631 43 -75.853800401864504 44 -109.47684681299425 45 -122.49363750514968
		 46 -123.68534809751608 47 -122.25541931152328 48 -122.03067429100794 49 -113.23458475062351
		 50 -36.384914398193359 51 -36.384914398193359 52 -36.384914398193359 53 -36.384914398193359
		 54 -33.220620823593684 55 -20.124945986475272 56 -20.324504852294922 57 -18.228913510312807
		 58 -17.401698922656799 59 -16.198714470984935 60 -15.393586158752441 61 -15.393586158752441
		 62 -15.393586158752441 63 -15.393586158752441 64 -15.393586158752441 65 -15.393586158752441
		 66 -15.393586158752441 67 -15.393586158752441 68 -15.393586158752441 69 -15.393586158752441
		 70 -15.393586158752441 71 -15.393586158752441 72 -15.393586158752441 73 -15.393586158752441
		 74 -15.393586158752441 75 -15.393586158752441 76 -15.393586158752441 80 -15.393586158752441
		 81 -19.6529044426041 82 -26.759177143506058 83 -35.452337628708378 84 -29.833825005090599
		 85 -17.535354162866657 86 -16.601377989970086 87 -19.321889814454668 88 -20.195179108377232
		 89 -19.55136393221299 90 -23.530305595526972 91 -35.745053577422993 92 -18.659221391497805
		 93 -0.89565241523683237 94 9.1066729448984987 95 11.338703344517823 96 5.634828826431586
		 97 -4.1457653464661357 98 -13.994803070924595 99 -20.904657838049403 100 -22.631791896041666
		 101 -19.100649395613392 102 -15.393586158752441 103 -18.857661003190703 104 -21.011047711737305
		 105 -20.360910994361863 106 -20.815471132125182 107 -21.257147429158088 108 -20.584124022307847
		 109 -18.489585623377891 110 -16.076956598088877 111 -15.393586158752441 112 -15.393586158752441
		 113 -15.393586158752441 114 -15.393586158752441 115 -15.393586158752441 116 -15.393586158752441
		 117 -15.393586158752441 118 -15.393586158752441 119 -15.393586158752441 120 -15.393586158752441
		 121 -15.393586158752441 122 -15.393586158752441 123 -15.393586158752441 127 -15.393586158752441
		 128 -16.060985677334699 129 -17.447180914986742 130 -18.549025197977919 131 -19.014810866364829
		 132 -19.512389283358626 133 -20.675301641132553 134 -21.084990379696809 135 -20.785747002552977
		 136 -22.807763560294926 137 -30.585239154453127 138 -36.384914398193359 139 -36.384914398193359
		 140 -36.384914398193359 141 -36.384914398193359 142 -36.384914398193359 143 -44.675416721343886
		 144 -69.295365938658591 145 -83.406773600065648 146 -66.566983520649231 147 -60.153813338807581
		 148 -72.587073161416953 149 -72.036184191076273 150 -52.467855671153316 151 -32.05411426982775
		 152 -19.933474396352807 153 -15.393586158752441 154 -22.104482738152516 155 -22.326107651042243
		 156 -20.378104811213454 157 -20.775581614772495 158 -21.226809612236053 159 -21.014566338893506
		 160 -19.641801171392022 161 -17.492705342830476 162 -15.723749404453102 163 -15.393586158752441
		 164 -15.393586158752441 165 -15.393586158752441 166 -15.393586158752441 167 -15.393586158752441
		 168 -15.393586158752441 169 -15.393586158752441 170 -15.393586158752441 171 -15.393586158752441
		 172 -15.393586158752441 173 -15.393586158752441 174 -15.393586158752441 175 -15.393586158752441;
createNode animCurveTA -n "J_ankle_L_rotateY";
	rename -uid "DEF34CE2-4201-D8AA-D779-94B757AAED07";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 20.798435211181641 2 20.798435211181641
		 3 20.798435211181641 4 20.798435211181641 5 22.658134242790933 6 30.738330193927993
		 7 43.674414628184437 8 52.883484222412008 9 54.724372863769538 10 54.724372863769538
		 11 54.724372863769538 12 54.049513562727803 13 44.374404886790266 14 32.635341914828984
		 15 27.562116622924805 16 27.562116622924805 17 27.562116622924805 18 27.56660087585449
		 19 27.568179281911071 20 27.133251617044007 21 25.689960824880501 22 23.400083723451793
		 23 21.296569463347211 24 20.798435211181641 25 20.798435211181641 26 20.798435211181641
		 27 20.798435211181641 28 20.798435211181641 29 20.798435211181641 30 20.798435211181641
		 31 20.798435211181641 32 20.798435211181641 33 20.798435211181641 34 20.798435211181641
		 38 15.014410972595215 39 19.990719908848931 40 33.017235749387183 41 47.628959884643272
		 42 53.821142600377463 43 42.10156499178855 44 28.055892325359281 45 30.516700992091511
		 46 48.533618896260172 47 49.607827148437707 48 33.279571770562001 49 31.090392673871772
		 50 54.724372863769538 51 54.724372863769538 52 54.724372863769538 53 54.724372863769538
		 54 51.882345550056584 55 38.596377248831878 56 27.562116622924805 57 24.865454579791191
		 58 23.428041022813183 59 21.766635788265475 60 20.798435211181641 61 20.798435211181641
		 62 20.798435211181641 63 20.798435211181641 64 20.798435211181641 65 20.798435211181641
		 66 20.798435211181641 67 20.798435211181641 68 20.798435211181641 69 20.798435211181641
		 70 20.798435211181641 71 20.798435211181641 72 20.798435211181641 73 20.798435211181641
		 74 20.798435211181641 75 20.798435211181641 76 20.798435211181641 80 20.798435211181641
		 81 26.318309249807786 82 39.722920343331509 83 52.403162159368229 84 52.455323356226337
		 85 44.611604741641592 86 35.859955479547338 87 29.439690641189141 88 28.486084334664511
		 89 35.192593252211417 90 47.144828461780193 91 54.562061500549291 92 49.344918544556819
		 93 40.434953919569381 94 32.877081398456099 95 28.575116718265487 96 27.299554468044629
		 97 27.159059000866755 98 27.41499745984142 99 27.41732707473858 100 26.252362893406321
		 101 23.177519449619989 102 20.798435211181641 103 23.94326925888846 104 27.143070953197263
		 105 27.566428392760606 106 27.568645073635235 107 27.15352518841523 108 25.735644706675796
		 109 23.470284747538965 110 21.350723913734484 111 20.798435211181641 112 20.798435211181641
		 113 20.798435211181641 114 20.798435211181641 115 20.798435211181641 116 20.798435211181641
		 117 20.798435211181641 118 20.798435211181641 119 20.798435211181641 120 20.798435211181641
		 121 20.798435211181641 122 20.798435211181641 123 20.798435211181641 127 20.798435211181641
		 128 21.44895539833572 129 22.889053712322653 130 24.296912227958224 131 25.31778497329298
		 132 26.415799047729564 133 28.704920803689614 134 33.025645545751757 135 39.138992959795807
		 136 46.345063670839124 137 52.719307336539615 138 54.724372863769538 139 54.724372863769538
		 140 54.724372863769538 141 54.724372863769538 142 54.724372863769538 143 56.048308008875175
		 144 48.792976575319457 145 30.942412648951958 146 38.727609541780879 147 43.904628979170887
		 148 38.439072407362467 149 44.005324964591274 150 54.544170352308115 151 49.189149800314475
		 152 32.61118066691688 153 20.798435211181641 154 24.162245526015184 155 27.338375115407615
		 156 27.569117211417275 157 27.58682939179171 158 27.299802141586131 159 26.358432561665975
		 160 24.610283430295766 161 22.556288825018104 162 21.062429998757896 163 20.798435211181641
		 164 20.798435211181641 165 20.798435211181641 166 20.798435211181641 167 20.798435211181641
		 168 20.798435211181641 169 20.798435211181641 170 20.798435211181641 171 20.798435211181641
		 172 20.798435211181641 173 20.798435211181641 174 20.798435211181641 175 20.798435211181641;
createNode animCurveTA -n "J_ankle_L_rotateZ";
	rename -uid "791468AD-4022-6418-DA30-A6AB4E941975";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.8757181167602539 2 2.8757181167602539
		 3 2.8757181167602539 4 2.8757181167602539 5 2.3480696237028353 6 -1.182600179761502
		 7 -11.918278965813551 8 -28.869624374389282 9 -35.202800750732422 10 -35.202800750732422
		 11 -35.202800750732422 12 -33.594702782428662 13 -12.54584851508652 14 -0.88334344441735146
		 15 2.2218372821807861 16 2.2218372821807861 17 2.2218372821807861 18 2.2070433716773996
		 19 2.0243257086693687 20 1.8239368420869717 21 1.9489883344794268 22 2.3847477428142763
		 23 2.7888355661614188 24 2.8757181167602539 25 2.8757181167602539 26 2.8757181167602539
		 27 2.8757181167602539 28 2.8757181167602539 29 2.8757181167602539 30 2.8757181167602539
		 31 2.8757181167602539 32 2.8757181167602539 33 2.8757181167602539 34 2.8757181167602539
		 38 2.1063830852508545 39 1.2729263882302442 40 -4.6071876139217052 41 -19.201008415221619
		 42 -32.150199126243827 43 -69.1632069023333 44 -86.803506722768518 45 -70.183155191640836
		 46 -56.330524645127831 47 -54.99979415893533 48 -72.552623889347842 49 -92.37366825232121
		 50 -35.202800750732422 51 -35.202800750732422 52 -35.202800750732422 53 -35.202800750732422
		 54 -29.738134432196581 55 -5.9629599264967545 56 2.2218372821807861 57 3.0301766580906819
		 58 2.8854767644668837 59 2.8120171761908099 60 2.8757181167602539 61 2.8757181167602539
		 62 2.8757181167602539 63 2.8757181167602539 64 2.8757181167602539 65 2.8757181167602539
		 66 2.8757181167602539 67 2.8757181167602539 68 2.8757181167602539 69 2.8757181167602539
		 70 2.8757181167602539 71 2.8757181167602539 72 2.8757181167602539 73 2.8757181167602539
		 74 2.8757181167602539 75 2.8757181167602539 76 2.8757181167602539 80 2.8757181167602539
		 81 0.9534269483106288 82 -8.4508692279593731 83 -27.329864786473845 84 -28.811101086312032
		 85 -13.05488048333477 86 -3.3861547212728995 87 1.2117966960948179 88 1.6932638276996643
		 89 -3.0528745495682501 90 -16.884968770144564 91 -34.679117012023845 92 -20.994689115929752
		 93 -7.9375681956364916 94 -1.0257551108367835 95 1.8470259233909398 96 2.5598993481705752
		 97 2.6557294088460139 98 2.4600926156151504 99 2.1557021031079633 100 1.97279777565374
		 101 2.444431297041127 102 2.8757181167602539 103 2.287354308265193 104 1.913923361482569
		 105 2.2076124072546239 106 2.0273707499621128 107 1.8241404360684816 108 1.9423820869599779
		 109 2.3707591530871142 110 2.7787488057828234 111 2.8757181167602539 112 2.8757181167602539
		 113 2.8757181167602539 114 2.8757181167602539 115 2.8757181167602539 116 2.8757181167602539
		 117 2.8757181167602539 118 2.8757181167602539 119 2.8757181167602539 120 2.8757181167602539
		 121 2.8757181167602539 122 2.8757181167602539 123 2.8757181167602539 127 2.8757181167602539
		 128 2.7918331271093755 129 2.6403423429827892 130 2.6072793646389916 131 2.7131938320142894
		 132 2.6132941199516866 133 1.600074951054957 134 -1.1234395081882611 135 -6.2662548169849206
		 136 -14.969537576930268 137 -27.932704819732713 138 -35.202800750732422 139 -35.202800750732422
		 140 -35.202800750732422 141 -35.202800750732422 142 -35.202800750732422 143 -46.732097089631075
		 144 -78.066405122914546 145 -99.788911417403185 146 -94.6360527629854 147 -91.147641570694077
		 148 -96.138554836351005 149 -86.680592448585102 150 -58.482945531977251 151 -26.475147375269803
		 152 -2.6957347172962272 153 2.8757181167602539 154 2.2455710414691965 155 1.9198830456760074
		 156 2.2009269029800196 157 2.0441507123893143 158 1.8473411385031799 159 1.8480575935484302
		 160 2.1448804181423875 161 2.551691812885045 162 2.8301915264827038 163 2.8757181167602539
		 164 2.8757181167602539 165 2.8757181167602539 166 2.8757181167602539 167 2.8757181167602539
		 168 2.8757181167602539 169 2.8757181167602539 170 2.8757181167602539 171 2.8757181167602539
		 172 2.8757181167602539 173 2.8757181167602539 174 2.8757181167602539 175 2.8757181167602539;
createNode animCurveTA -n "J_ankle_R_rotateX";
	rename -uid "012CEB74-42B5-5CFE-346B-A2A64D94A4B0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -42.171283721923828 2 -44.8567409932662
		 3 -39.991241921813618 4 -25.851552988621425 5 -22.859518957897969 6 -32.750030501825094
		 7 -44.752957383450919 8 -49.978933074951165 9 -45.540173950231178 10 -27.120539219749002
		 11 -0.67723734064177576 12 11.395627021789551 13 11.395627021789551 14 11.395627021789551
		 15 11.395627021789551 16 5.6218973576452953 17 -10.368429719940297 18 -38.455445106506268
		 19 -45.198907563102601 20 -34.481627640300857 21 -26.795639042496791 22 -21.255642976881646
		 23 -16.59078258965318 24 -15.393586158752441 25 -15.393586158752441 26 -15.393586158752441
		 27 -15.393586158752441 28 -15.393586158752441 29 -15.393586158752441 30 -15.393586158752441
		 31 -15.393586158752441 32 -15.393586158752441 33 -15.393586158752441 34 -15.393586158752441
		 38 -42.171283721923828 39 -42.801027801007642 40 -40.235478490738764 41 -30.999588279724495
		 42 -22.182476425488645 43 -20.64343908170456 44 -17.903774597174568 45 -15.662421252399765
		 46 -33.074447716092884 47 -65.081800537108975 48 -85.511815080077483 49 -76.154363210056161
		 50 -36.324724519481336 51 -14.970257770387748 52 -0.52829518996407188 53 8.2059334754945699
		 54 11.395627021789551 55 11.395627021789551 56 11.395627021789551 57 7.0208563858447786
		 58 -2.6155603658082764 59 -13.5016864836828 60 -20.713271947135819 61 -23.466160369055537
		 62 -23.905406457959391 63 -21.758302719607791 64 -18.459074988182842 65 -15.932151244665857
		 66 -15.393586158752441 67 -15.393586158752441 68 -15.393586158752441 69 -15.393586158752441
		 70 -15.393586158752441 71 -15.393586158752441 72 -15.393586158752441 73 -15.393586158752441
		 74 -15.393586158752441 75 -15.393586158752441 76 -15.393586158752441 80 -42.171283721923828
		 81 -42.059032847164872 82 -27.735549891721888 83 -0.093201189801735279 84 6.0414663296244138
		 85 -19.240651622975026 86 -48.968308959895054 87 -56.851840897190364 88 -55.196345796312549
		 89 -57.778287062022201 90 -57.553651956477104 91 -36.540728187561058 92 -41.399884968181865
		 93 -48.783528588340602 94 -53.087077873559295 95 -54.748832834073482 96 -77.526225056291139
		 97 -87.343240649359572 98 -79.815098609318611 99 -33.239599131811161 100 -20.28867414596132
		 101 -19.710921665146245 102 -20.324504852294922 103 -17.225155769542706 104 -16.186331996737746
		 105 -43.174414798216795 106 -100.95233116340732 107 -72.975660008377048 108 -54.370658071326559
		 109 -48.47714255609327 110 -43.64038871763195 111 -42.171283721923828 112 -42.171283721923828
		 113 -42.171283721923828 114 -42.171283721923828 115 -42.171283721923828 116 -42.171283721923828
		 117 -42.171283721923828 118 -42.171283721923828 119 -42.171283721923828 120 -42.171283721923828
		 121 -42.171283721923828 122 -42.171283721923828 123 -42.171283721923828 127 -42.171283721923828
		 128 -41.756595732435905 129 -37.738185665403485 130 -25.9399799266501 131 -7.9875113863136304
		 132 6.8603675910699558 133 10.994498716213679 134 10.064052965177172 135 9.0298403060023436
		 136 3.5478167019661075 137 -16.827914016216003 138 -59.954166412136715 139 -79.877950409480519
		 140 -90.950482849121315 141 -69.552572598307506 142 -37.420903887524368 143 -18.797021784731388
		 144 -3.9083819286394643 145 6.3747799253541491 146 10.9939719175307 147 8.3472130073565438
		 148 -0.33298473134196654 149 -10.433929325987405 150 -17.627950997999648 151 -16.324293805911317
		 152 -3.2410018550796349 153 11.395627021789551 154 7.4084141065194906 155 -12.433589939507184
		 156 -40.558493313125616 157 -47.728997711340611 158 -37.477418937657255 159 -29.322605899199324
		 160 -24.115478422082269 161 -19.488393714719958 162 -16.044562060445358 163 -15.393586158752441
		 164 -15.393586158752441 165 -15.393586158752441 166 -15.393586158752441 167 -15.393586158752441
		 168 -15.393586158752441 169 -15.393586158752441 170 -15.393586158752441 171 -15.393586158752441
		 172 -15.393586158752441 173 -15.393586158752441 174 -15.393586158752441 175 -15.393586158752441;
createNode animCurveTA -n "J_ankle_R_rotateY";
	rename -uid "A1E2E9A3-4721-0624-0686-03994C14E62D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -15.014410972595215 2 -21.351899837935086
		 3 -29.280685737376334 4 -28.976020795145754 5 -28.19387576226476 6 -30.157375340376515
		 7 -30.73990335834921 8 -28.911067977905319 9 -29.892618974182806 10 -32.919308595808211
		 11 -30.74094939799534 12 -28.24079704284668 13 -28.24079704284668 14 -28.24079704284668
		 15 -28.24079704284668 16 -33.610924067429423 17 -45.34065672232191 18 -54.931725570678701
		 19 -54.677722395663416 20 -47.244057427847459 21 -36.342751812116006 22 -27.463549286024843
		 23 -21.900300479259904 24 -20.798435211181641 25 -20.798435211181641 26 -20.798435211181641
		 27 -20.798435211181641 28 -20.798435211181641 29 -20.798435211181641 30 -20.798435211181641
		 31 -20.798435211181641 32 -20.798435211181641 33 -20.798435211181641 34 -20.798435211181641
		 38 -15.014410972595215 39 -18.45649851052778 40 -24.224131458386228 41 -26.561677970886244
		 42 -26.727212166468366 43 -31.071790668959004 44 -41.132734863825931 45 -53.260096789510179
		 46 -54.88020384030002 47 -38.499365615845051 48 -28.716359751905632 49 -49.062047545689644
		 50 -54.698996838751917 51 -45.331225881337708 52 -36.141577738775112 53 -30.301525955200077
		 54 -28.24079704284668 55 -28.24079704284668 56 -28.24079704284668 57 -28.161866318866508
		 58 -27.976643294769069 59 -27.730035951210517 60 -27.543305316697978 61 -27.233307581959963
		 62 -26.312062760048182 63 -24.537265043718577 64 -22.481062761545257 65 -21.08223437580525
		 66 -20.798435211181641 67 -20.798435211181641 68 -20.798435211181641 69 -20.798435211181641
		 70 -20.798435211181641 71 -20.798435211181641 72 -20.798435211181641 73 -20.798435211181641
		 74 -20.798435211181641 75 -20.798435211181641 76 -20.798435211181641 80 -15.014410972595215
		 81 -22.775579543733624 82 -32.594946341923269 83 -31.008196472529733 84 -29.938004280356211
		 85 -35.753082667311737 86 -34.403363540148291 87 -20.820854724621384 88 -16.741621512161018
		 89 -31.921614615696317 90 -51.212879750292529 91 -54.823830795288096 92 -56.561574028247065
		 93 -54.484284006833903 94 -50.065870174260247 95 -47.026830249693937 96 -28.49222874474361
		 97 -30.884357529878702 98 -45.14917450596991 99 -52.369184817061075 100 -40.930863832276188
		 101 -31.511245219707437 102 -27.562116622924805 103 -32.826369930919462 104 -44.360364704320489
		 105 -54.918461179198069 106 -49.769522999252381 107 -53.639752543147786 108 -37.718501347629392
		 109 -24.321514393021637 110 -16.610329698724883 111 -15.014410972595215 112 -15.014410972595215
		 113 -15.014410972595215 114 -15.014410972595215 115 -15.014410972595215 116 -15.014410972595215
		 117 -15.014410972595215 118 -15.014410972595215 119 -15.014410972595215 120 -15.014410972595215
		 121 -15.014410972595215 122 -15.014410972595215 123 -15.014410972595215 127 -15.014410972595215
		 128 -18.049019723945595 129 -24.469252874877359 130 -29.210342271640176 131 -29.456549613317573
		 132 -27.986543894511495 133 -29.780463727619345 134 -35.525626306339042 135 -43.378932069023804
		 136 -51.837111218179452 137 -56.390646633031508 138 -42.252338899823435 139 -27.69008836235319
		 140 -29.153654510498086 141 -50.453203821575251 142 -54.763956795183141 143 -48.020028620583709
		 144 -40.327412732814857 145 -34.055234911086558 146 -29.829626795642273 147 -27.888001192141608
		 148 -27.420022285646322 149 -27.431239532227416 150 -27.520447993774802 151 -27.566406724165898
		 152 -27.679134406780719 153 -28.24079704284668 154 -35.459391628550456 155 -47.532485023920493
		 156 -55.175754937984472 157 -55.354944845744505 158 -49.50891822352547 159 -40.232643157851911
		 160 -31.499464164437196 161 -25.030104188444746 162 -21.373943816733213 163 -20.798435211181641
		 164 -20.798435211181641 165 -20.798435211181641 166 -20.798435211181641 167 -20.798435211181641
		 168 -20.798435211181641 169 -20.798435211181641 170 -20.798435211181641 171 -20.798435211181641
		 172 -20.798435211181641 173 -20.798435211181641 174 -20.798435211181641 175 -20.798435211181641;
createNode animCurveTA -n "J_ankle_R_rotateZ";
	rename -uid "C25401CA-4035-9316-8D83-158DDE099721";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.1063830852508545 2 -0.85744619228076702
		 3 1.049136721799282 4 -0.96286399364308106 5 -1.7483275418519173 6 -0.02102944093629755
		 7 1.1250073126906333 8 0.31355182075503046 9 0.86423020989433696 10 2.2059596317892058
		 11 -0.24517890054506172 12 -2.049445629119873 13 -2.049445629119873 14 -2.049445629119873
		 15 -2.049445629119873 16 1.669958581308514 17 14.211669164030056 18 36.274292411804161
		 19 34.848195666819493 20 16.717181335686409 21 4.9094019250563168 22 -0.47662470848305172
		 23 -2.5922491368488276 24 -2.8757181167602539 25 -2.8757181167602539 26 -2.8757181167602539
		 27 -2.8757181167602539 28 -2.8757181167602539 29 -2.8757181167602539 30 -2.8757181167602539
		 31 -2.8757181167602539 32 -2.8757181167602539 33 -2.8757181167602539 34 -2.8757181167602539
		 38 -2.1063830852508545 39 -1.5076105492952563 40 -0.41182398838833306 41 -0.96419263482087847
		 42 -2.1933813603321735 43 -0.35601984366844946 44 7.2082228907816805 45 25.984021076852702
		 46 62.551586322580143 47 93.165559387206827 48 98.867983088785365 49 80.327825482778366
		 50 35.142545408500169 51 14.217265938519947 52 3.8906683574470828 53 -0.72749947547920191
		 54 -2.049445629119873 55 -2.049445629119873 56 -2.049445629119873 57 -2.1069818512884568
		 58 -2.2116152024796261 59 -2.2826074091664399 60 -2.1962754186740483 61 -1.9921508316969461
		 62 -1.9467786265289295 63 -2.2097761245984029 64 -2.5841764953200164 65 -2.8289566838923799
		 66 -2.8757181167602539 67 -2.8757181167602539 68 -2.8757181167602539 69 -2.8757181167602539
		 70 -2.8757181167602539 71 -2.8757181167602539 72 -2.8757181167602539 73 -2.8757181167602539
		 74 -2.8757181167602539 75 -2.8757181167602539 76 -2.8757181167602539 80 -2.1063830852508545
		 81 -0.33234462355390715 82 3.0891632193246026 83 0.11254176886391071 84 -0.81170205016858143
		 85 4.7783199756793078 86 6.0316671978575993 87 -0.25174923339362049 88 -1.3570011704918288
		 89 5.5153231368107329 90 29.335532895632717 91 35.844409561157327 92 52.634840119092665
		 93 70.645286727326763 94 82.780111851958438 95 87.769658752743055 96 100.45255339259199
		 97 98.139149937175517 98 81.823025341972325 99 30.336606699281692 100 8.8115704863985052
		 101 0.27164225233094486 102 -2.2218372821807861 103 1.0997648144976555 104 12.520202127334935
		 105 40.017520117346727 106 78.149436409133401 107 35.962086493971526 108 7.7996159007520909
		 109 -0.043775805310473384 110 -1.9713150013194487 111 -2.1063830852508545 112 -2.1063830852508545
		 113 -2.1063830852508545 114 -2.1063830852508545 115 -2.1063830852508545 116 -2.1063830852508545
		 117 -2.1063830852508545 118 -2.1063830852508545 119 -2.1063830852508545 120 -2.1063830852508545
		 121 -2.1063830852508545 122 -2.1063830852508545 123 -2.1063830852508545 127 -2.1063830852508545
		 128 -1.5744350752119143 129 0.11957411681465742 130 1.2829036670095373 131 -0.057880593411384205
		 132 -1.8514556544682554 133 -1.2259844863325251 134 2.4367080441724447 135 9.8350088925344572
		 136 24.151857873472842 137 51.648967118822434 138 90.760168523038558 139 98.784821537562777
		 140 98.162787048339851 141 72.045464715071432 142 36.374271313916466 143 18.346974394151193
		 144 7.969638761392666 145 2.0505420343300234 146 -1.0607185288493313 147 -2.2238497635111627
		 148 -2.4305273575144155 149 -2.3646626080502671 150 -2.265896157711746 151 -2.2503641037525401
		 152 -2.2826408381131604 153 -2.049445629119873 154 3.1639901655118483 155 17.317533744494476
		 156 37.647761187154188 157 37.571660837025625 158 20.753499362554841 159 8.0851627672154276
		 160 1.6022479900363666 161 -1.5256120280636052 162 -2.7334921187709753 163 -2.8757181167602539
		 164 -2.8757181167602539 165 -2.8757181167602539 166 -2.8757181167602539 167 -2.8757181167602539
		 168 -2.8757181167602539 169 -2.8757181167602539 170 -2.8757181167602539 171 -2.8757181167602539
		 172 -2.8757181167602539 173 -2.8757181167602539 174 -2.8757181167602539 175 -2.8757181167602539;
createNode animCurveTA -n "J_brake_L_rotateX";
	rename -uid "D4AA726A-484D-072D-4A9E-25B5C2BF3470";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -18 2 -18 3 -18 4 -18 5 -18 6 -18 7 -18
		 8 -18 9 -18 10 -18 11 -18 12 -18 13 -18 14 -18 15 -18 16 -18 17 -18 18 -18 19 -18
		 20 -18 21 -18 22 -18 23 -18 24 -18 25 -18 26 -18 27 -18 28 -18 29 -18 30 -18 31 -18
		 32 -18 33 -18 34 -18 38 -18 39 -18 40 -18 41 -18 42 -18 43 -18 44 -18 45 -18 46 -18
		 47 -18 48 -18 49 -18 50 -18 51 -18 52 -18 53 -18 54 -18 55 -18 56 -18 57 -18 58 -18
		 59 -18 60 -18 61 -18 62 -18 63 -18 64 -18 65 -18 66 -18 67 -18 68 -18 69 -18 70 -18
		 71 -18 72 -18 73 -18 74 -18 75 -18 76 -18 80 -18 81 -18 82 -18 83 -18 84 -18 85 -18
		 86 -18 87 -18 88 -18 89 -18 90 -18 91 -18 92 -18 93 -18 94 -18 95 -18 96 -18 97 -18
		 98 -18 99 -18 100 -18 101 -18 102 -18 103 -18 104 -18 105 -18 106 -18 107 -18 108 -18
		 109 -18 110 -18 111 -18 112 -18 113 -18 114 -18 115 -18 116 -18 117 -18 118 -18 119 -18
		 120 -18 121 -18 122 -18 123 -18 127 -18 128 -18 129 -18 130 -18 131 -18 132 -18 133 -18
		 134 -18 135 -18 136 -18 137 -18 138 -18 139 -18 140 -18 141 -18 142 -18 143 -18 144 -18
		 145 -18 146 -18 147 -18 148 -18 149 -18 150 -18 151 -18 152 -18 153 -18 154 -18 155 -18
		 156 -18 157 -18 158 -18 159 -18 160 -18 161 -18 162 -18 163 -18 164 -18 165 -18 166 -18
		 167 -18 168 -18 169 -18 170 -18 171 -18 172 -18 173 -18 174 -18 175 -18;
createNode animCurveTA -n "J_chest_rotateX";
	rename -uid "9B8CD129-44CB-7DD8-FD65-168489A9A671";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.4800000190734863 2 4.4800000190734863
		 3 4.4800000190734863 4 4.4800000190734863 5 4.4800000190734863 6 4.4800000190734863
		 7 4.4800000190734863 8 4.4800000190734863 9 4.4800000190734863 10 4.4800000190734863
		 11 4.4800000190734863 12 4.4296110261611688 13 3.674614223769693 14 2.5252605733159905
		 15 1.9199999570846558 16 1.9199999570846558 17 1.9199999570846558 18 1.9199999570846558
		 19 1.9199999570846558 20 1.9199999570846558 21 1.9199999570846558 22 1.9199999570846558
		 23 1.9199999570846558 24 1.9199999570846558 25 1.9199999570846558 26 1.9199999570846558
		 27 1.9199999570846558 28 1.9199999570846558 29 1.9199999570846558 30 1.9199999570846558
		 31 1.9199999570846558 32 1.9199999570846558 33 1.9199999570846558 34 1.9199999570846558
		 38 4.4800000190734863 39 4.4800000190734863 40 4.4800000190734863 41 4.4800000190734863
		 42 4.4800000190734863 43 4.4800000190734863 44 4.4800000190734863 45 4.4800000190734863
		 46 4.4800000190734863 47 4.3039999771118245 48 3.5046124537484387 49 2.4568332163436555
		 50 1.9199999570846558 51 1.9199999570846558 52 1.9199999570846558 53 1.9199999570846558
		 54 1.9199999570846558 55 1.9199999570846558 56 1.9199999570846558 57 1.9199999570846558
		 58 1.9199999570846558 59 1.9199999570846558 60 1.9199999570846558 61 1.9199999570846558
		 62 1.9199999570846558 63 1.9199999570846558 64 1.9199999570846558 65 1.9199999570846558
		 66 1.9199999570846558 67 1.9199999570846558 68 1.9199999570846558 69 1.9199999570846558
		 70 1.9199999570846558 71 1.9199999570846558 72 1.9199999570846558 73 1.9199999570846558
		 74 1.9199999570846558 75 1.9199999570846558 76 1.9199999570846558 80 4.4800000190734863
		 81 4.4800000190734863 82 4.4800000190734863 83 4.4800000190734863 84 4.4800000190734863
		 85 4.4800000190734863 86 4.4800000190734863 87 4.4800000190734863 88 4.4800000190734863
		 89 4.4800000190734863 90 4.4800000190734863 91 4.4800000190734863 92 4.4800000190734863
		 93 4.4800000190734863 94 4.4800000190734863 95 4.4800000190734863 96 4.0563424440458382
		 97 3.090130985776578 98 2.2472186450639007 99 1.9199999570846558 100 1.9199999570846558
		 101 1.9199999570846558 102 1.9199999570846558 103 1.9199999570846558 104 1.9199999570846558
		 105 1.9199999570846558 106 1.9199999570846558 107 1.9199999570846558 108 1.9199999570846558
		 109 1.9199999570846558 110 1.9199999570846558 111 1.9199999570846558 112 1.9199999570846558
		 113 1.9199999570846558 114 1.9199999570846558 115 1.9199999570846558 116 1.9199999570846558
		 117 1.9199999570846558 118 1.9199999570846558 119 1.9199999570846558 120 1.9199999570846558
		 121 1.9199999570846558 122 1.9199999570846558 123 1.9199999570846558 127 4.4800000190734863
		 128 4.4800000190734863 129 4.4800000190734863 130 4.4800000190734863 131 4.4800000190734863
		 132 4.4800000190734863 133 4.4098124932492686 134 4.0457998155801587 135 3.3977093129152327
		 136 2.6722523270505265 137 2.1014530607259716 138 1.9199999570846558 139 1.9199999570846558
		 140 1.9199999570846558 141 1.9199999570846558 142 1.9199999570846558 143 1.9199999570846558
		 144 1.9199999570846558 145 1.9199999570846558 146 1.9199999570846558 147 1.9199999570846558
		 148 1.9199999570846558 149 1.9199999570846558 150 1.9199999570846558 151 1.9199999570846558
		 152 1.9199999570846558 153 1.9199999570846558 154 1.9199999570846558 155 1.9199999570846558
		 156 1.9199999570846558 157 1.9199999570846558 158 1.9199999570846558 159 1.9199999570846558
		 160 1.9199999570846558 161 1.9199999570846558 162 1.9199999570846558 163 1.9199999570846558
		 164 1.9199999570846558 165 1.9199999570846558 166 1.9199999570846558 167 1.9199999570846558
		 168 1.9199999570846558 169 1.9199999570846558 170 1.9199999570846558 171 1.9199999570846558
		 172 1.9199999570846558 173 1.9199999570846558 174 1.9199999570846558 175 1.9199999570846558;
createNode animCurveTA -n "J_clavicle_L_rotateY";
	rename -uid "852C5CC5-491A-0903-302A-3A98B28383E3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.4460761547088623 2 -1.3924572091459413
		 3 -1.2339019112638598 4 -0.97104912864976189 5 -0.5912470709576555 6 -0.076378608679907672
		 7 0.50555258147387427 8 1.0277174963950979 9 1.3948641935988293 10 1.6039288329127306
		 11 1.7265247785087148 12 1.8350182550662044 13 1.9419007732591484 14 2.0144294595633236
		 15 2.0426483154296875 16 1.4773914674964199 17 0.48840833286970675 18 0.010463119767605229
		 19 0.42675952571944631 20 1.3314059905397655 21 2.4993987364153969 22 3.6184081765648557
		 23 4.4123108863424667 24 4.5799026489257812 25 4.5799026489257812 26 4.5799026489257812
		 27 4.5799026489257812 28 4.5799026489257812 29 4.5799026489257812 30 4.5799026489257812
		 31 4.5799026489257812 32 4.5799026489257812 33 4.5799026489257812 34 4.5799026489257812
		 38 -1.7632328271865845 39 -2.790664209510803 40 -3.5788962642866653 41 -4.1152307987213019
		 42 -4.3903343496322682 43 -4.3312321323555647 44 -3.8154681550487526 45 -2.9818872049940852
		 46 -2.1413640846541901 47 -1.5492154836654726 48 -1.1527051284234338 49 -0.89477532485234923
		 50 -0.79907625913619995 51 -0.79907625913619995 52 -0.79907625913619995 53 -0.79907625913619995
		 54 -0.74740520578763947 55 -0.47158904383552758 56 -0.01887061819434166 57 0.65495245729080476
		 58 1.4086452539782428 59 2.1431725001092117 60 2.7321375867894844 61 3.2173576466307137
		 62 3.6838612953866372 63 4.0830901558024975 64 4.3903471504729517 65 4.5508120849181219
		 66 4.5799026489257812 67 4.5799026489257812 68 4.5799026489257812 69 4.5799026489257812
		 70 4.5799026489257812 71 4.5799026489257812 72 4.5799026489257812 73 4.5799026489257812
		 74 4.5799026489257812 75 4.5799026489257812 76 4.5799026489257812 80 0.77402132749557495
		 81 0.052965613832020135 82 -0.82299891642377598 83 -1.4962505273150888 84 -1.7109797684104264
		 85 -1.6936040587034968 86 -1.6274149567448877 87 -1.4708879645564152 88 -1.0527597782349003
		 89 0.12830320991130481 90 1.6252839182466707 91 2.3786308884620664 92 2.3300681042150173
		 93 2.2142824403856438 94 2.0477107948400288 95 1.846470575167513 96 1.532422376501126
		 97 1.120290276762983 98 0.80227395436142612 99 0.82746716798183406 100 1.6355723818827066
		 101 2.8227268205796054 102 3.4698538780212402 103 3.4698538780212402 104 3.4698538780212402
		 105 3.4601278778165567 106 3.318750914096829 107 3.0115744637244832 108 2.6119695069125921
		 109 2.2253837749503975 110 1.948513184129181 111 1.8840700387954712 112 1.8840700387954712
		 113 1.8840700387954712 114 1.8840700387954712 115 1.8840700387954712 116 1.8840700387954712
		 117 1.8840700387954712 118 1.8840700387954712 119 1.8840700387954712 120 1.8840700387954712
		 121 1.8840700387954712 122 1.8840700387954712 123 1.8840700387954712 127 -2.3975465297698975
		 128 -2.382550827686885 129 -2.3325794726644613 130 -2.2389887451147366 131 -2.0930688650413853
		 132 -1.8854622778764838 133 -1.5807184947631818 134 -1.1016436835195049 135 -0.4946913967277739
		 136 0.10610990109344237 137 0.54940950578230541 138 0.64892154496997667 139 0.37342033293098181
		 140 -0.10789413261414477 141 -0.56937295533053445 142 -0.79306712102226362 143 -0.79907625913619995
		 144 -0.79907625913619995 145 -0.79907625913619995 146 -0.79907625913619995 147 -0.79907625913619995
		 148 -0.79907625913619995 149 -0.79907625913619995 150 -0.79907625913619995 151 -0.73112006195790846
		 152 -0.47191060074878488 153 -0.01887061819434166 154 1.0959826407076294 155 2.2699269428796729
		 156 2.6699257005493662 157 2.6112084040776575 158 2.4828369708572127 159 2.3174829398136154
		 160 2.1416960654595298 161 1.9916665617779525 162 1.8992537694401079 163 1.8840700387954712
		 164 1.8840700387954712 165 1.8840700387954712 166 1.8840700387954712 167 1.8840700387954712
		 168 1.8840700387954712 169 1.8840700387954712 170 1.8840700387954712 171 1.8840700387954712
		 172 1.8840700387954712 173 1.8840700387954712 174 1.8840700387954712 175 1.8840700387954712;
createNode animCurveTA -n "J_clavicle_L_rotateZ";
	rename -uid "B21AFE8C-4D23-71AA-CD66-438BCDCB9C9D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.8600000143051147 2 1.8600000143051147
		 3 1.8600000143051147 4 1.8600000143051147 5 1.8600000143051147 6 1.8600000143051147
		 7 1.8600000143051147 8 1.8600000143051147 9 1.8600000143051147 10 1.8600000143051147
		 11 1.8600000143051147 12 1.8721181256634267 13 2.0536882160348657 14 2.3300974837456416
		 15 2.4756572246551514 16 2.3068474645669279 17 2.0114950397707956 18 1.8600000143051147
		 19 1.8600000143051147 20 1.8600000143051147 21 1.8600000143051147 22 1.8600000143051147
		 23 1.8600000143051147 24 1.8600000143051147 25 1.8600000143051147 26 1.8600000143051147
		 27 1.8600000143051147 28 1.8600000143051147 29 1.8600000143051147 30 1.8600000143051147
		 31 1.8600000143051147 32 1.8600000143051147 33 1.8600000143051147 34 1.8600000143051147
		 38 2.0652191638946533 39 2.0421886250411165 40 1.9865007131545733 41 1.9210403847694417
		 42 1.8734423924287151 43 1.8600000143051147 44 1.8600000143051147 45 1.8600000143051147
		 46 1.8600000143051147 47 1.8600000143051147 48 1.8600000143051147 49 1.8600000143051147
		 50 1.8600000143051147 51 1.8600000143051147 52 1.8600000143051147 53 1.8600000143051147
		 54 1.8600000143051147 55 1.8600000143051147 56 1.8600000143051147 57 2.0885713509749158
		 58 2.5739026322413672 59 3.0766226999370589 60 3.2868747631988535 61 3.1456351381199803
		 62 2.8489901393781749 63 2.4693532323959109 64 2.1147914795836136 65 1.9016859913267621
		 66 1.8600000143051147 67 1.8600000143051147 68 1.8600000143051147 69 1.8600000143051147
		 70 1.8600000143051147 71 1.8600000143051147 72 1.8600000143051147 73 1.8600000143051147
		 74 1.8600000143051147 75 1.8600000143051147 76 1.8600000143051147 80 1.8600000143051147
		 81 1.8600000143051147 82 1.8600000143051147 83 1.8600000143051147 84 1.8658999479919873
		 85 1.908329658093703 86 2.0291275511821407 87 2.2709231999090695 88 2.7502554438589404
		 89 3.6789001939634516 90 4.7255591112746398 91 5.2162580728530852 92 4.6375672741996583
		 93 3.5284111886776257 94 2.445578663703206 95 1.8984096664806123 96 1.8600000143051147
		 97 1.8600000143051147 98 1.8600000143051147 99 1.9229002135128404 100 2.2802293775387601
		 101 2.8051670191685396 102 3.0913145542144775 103 3.0913145542144775 104 3.0913145542144775
		 105 3.0837626036226129 106 2.9739876186613508 107 2.7354742000473 108 2.4251925573800088
		 109 2.1250201650476828 110 1.9100382158620441 111 1.8600000143051147 112 1.8600000143051147
		 113 1.8600000143051147 114 1.8600000143051147 115 1.8600000143051147 116 1.8600000143051147
		 117 1.8600000143051147 118 1.8600000143051147 119 1.8600000143051147 120 1.8600000143051147
		 121 1.8600000143051147 122 1.8600000143051147 123 1.8600000143051147 127 1.8600000143051147
		 128 1.8600000143051147 129 1.8600000143051147 130 1.8600000143051147 131 1.8600000143051147
		 132 1.8600000143051147 133 1.8600000143051147 134 1.8600000143051147 135 1.8600000143051147
		 136 1.8600000143051147 137 1.8600000143051147 138 1.8600000143051147 139 1.8600000143051147
		 140 1.8600000143051147 141 1.8600000143051147 142 1.8600000143051147 143 1.8600000143051147
		 144 1.8600000143051147 145 1.8600000143051147 146 1.8600000143051147 147 1.8600000143051147
		 148 1.8600000143051147 149 1.8600000143051147 150 1.8600000143051147 151 1.8600000143051147
		 152 1.8600000143051147 153 1.8600000143051147 154 2.2883907672760584 155 3.0095336393750589
		 156 3.2837855623675662 157 3.1774038080722042 158 2.944824890222479 159 2.6452422733133534
		 160 2.326757957980953 161 2.0549396225870908 162 1.8875093708155923 163 1.8600000143051147
		 164 1.8600000143051147 165 1.8600000143051147 166 1.8600000143051147 167 1.8600000143051147
		 168 1.8600000143051147 169 1.8600000143051147 170 1.8600000143051147 171 1.8600000143051147
		 172 1.8600000143051147 173 1.8600000143051147 174 1.8600000143051147 175 1.8600000143051147;
createNode animCurveTA -n "J_clavicle_R_rotateY";
	rename -uid "598F429C-472B-45F6-AC90-A991C9370E24";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.4460761547088623 2 1.0628038627485001
		 3 0.2408572997711331 4 -0.47309235496233226 5 -0.56842359637672835 6 -0.085988599145595521
		 7 0.61534245054022674 8 1.1249742107391281 9 1.1141751469926724 10 0.56074975330990162
		 11 -0.20685333210253107 12 -0.83587899595393367 13 -1.3285351603904076 14 -1.7185207367539392
		 15 -1.8840700387954712 16 -1.8840700387954712 17 -1.8840700387954712 18 -1.8840700387954712
		 19 -1.8840700387954712 20 -1.8840700387954712 21 -1.8840700387954712 22 -1.8840700387954712
		 23 -1.8840700387954712 24 -1.8840700387954712 25 -1.8840700387954712 26 -1.8840700387954712
		 27 -1.8840700387954712 28 -1.8840700387954712 29 -1.8840700387954712 30 -1.8840700387954712
		 31 -1.8840700387954712 32 -1.8840700387954712 33 -1.8840700387954712 34 -1.8840700387954712
		 38 1.4460761547088623 39 1.5787000897883561 40 1.6592634607620378 41 1.6987196207046504
		 42 1.7111454260150594 43 1.6039424026532858 44 1.1446679443181917 45 0.40734591215478294
		 46 -0.32273387539666493 47 -0.80610174655913847 48 -1.074787184743845 49 -1.2142584508113057
		 50 -1.2558266714045045 51 -1.1429642056474485 52 -0.93229613764311081 53 -0.75479368805884917
		 54 -0.81707986254333254 55 -1.4451398734699858 56 -2.0426483154296875 57 -1.4875464315801246
		 58 -0.308885002424446 59 0.91200683077858424 60 1.4236852556512622 61 1.0962662086262014
		 62 0.40858874501146819 63 -0.47147851748651898 64 -1.2934170245671623 65 -1.787434386747079
		 66 -1.8840700387954712 67 -1.8840700387954712 68 -1.8840700387954712 69 -1.8840700387954712
		 70 -1.8840700387954712 71 -1.8840700387954712 72 -1.8840700387954712 73 -1.8840700387954712
		 74 -1.8840700387954712 75 -1.8840700387954712 76 -1.8840700387954712 80 -0.77402132749557495
		 81 -0.72128653801995291 82 -0.69496252317300822 83 -0.68624432924577383 84 -0.70972321433031482
		 85 -0.82889871954583139 86 -1.022103279942683 87 -1.1987967942320563 88 -1.130726263863383
		 89 -0.28326279709875141 90 0.95171063667090694 91 1.5834683716297127 92 1.0938660414402877
		 93 0.15546253478878699 94 -0.76066969015388108 95 -1.2236030171683081 96 -1.2560995817184448
		 97 -1.2560995817184448 98 -1.2560995817184448 99 -1.2792909756189306 100 -1.4176253982121367
		 101 -1.657270164936784 102 -1.8840700387954712 103 -2.2119621649992758 104 -2.5364855547958953
		 105 -2.6720989200214333 106 -2.6014105360507949 107 -2.447822310864622 108 -2.248019743418511
		 109 -2.0547269664775789 110 -1.9162916155769727 111 -1.8840700387954712 112 -1.8840700387954712
		 113 -1.8840700387954712 114 -1.8840700387954712 115 -1.8840700387954712 116 -1.8840700387954712
		 117 -1.8840700387954712 118 -1.8840700387954712 119 -1.8840700387954712 120 -1.8840700387954712
		 121 -1.8840700387954712 122 -1.8840700387954712 123 -1.8840700387954712 127 1.4460761547088623
		 128 1.9138364748814667 129 2.2838652494666429 130 2.5570171671568507 131 2.7375007909809095
		 132 2.8307100351602847 133 2.7572104090660017 134 2.2539245460601238 135 1.3578712416369323
		 136 0.35485056637925594 137 -0.43433945683039926 138 -0.68521744012832642 139 -0.68521744012832642
		 140 -0.68521744012832642 141 -0.68521744012832642 142 -0.68521744012832642 143 -0.50893942837310857
		 144 -0.11807411663016215 145 0.29854658854763266 146 0.57744493892895099 147 0.62211547814913382
		 148 0.47259493677607295 149 0.21660998103670492 150 -0.090200755647723049 151 -0.4725925528277175
		 152 -0.98008961389716154 153 -1.440050482749939 154 -1.7132636744209628 155 -1.8549355249589421
		 156 -1.8840700387954712 157 -1.8840700387954712 158 -1.8840700387954712 159 -1.8840700387954712
		 160 -1.8840700387954712 161 -1.8840700387954712 162 -1.8840700387954712 163 -1.8840700387954712
		 164 -1.8840700387954712 165 -1.8840700387954712 166 -1.8840700387954712 167 -1.8840700387954712
		 168 -1.8840700387954712 169 -1.8840700387954712 170 -1.8840700387954712 171 -1.8840700387954712
		 172 -1.8840700387954712 173 -1.8840700387954712 174 -1.8840700387954712 175 -1.8840700387954712;
createNode animCurveTA -n "J_clavicle_R_rotateZ";
	rename -uid "AF40E0EC-4DAD-6766-55C5-FC90DD636D12";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.8600000143051147 2 -1.8600000143051147
		 3 -1.8600000143051147 4 -1.8600000143051147 5 -1.9029725859156079 6 -2.0804774429915138
		 7 -2.3385220463196816 8 -2.5260336627960176 9 -2.5074940136259545 10 -2.2640217533098368
		 11 -1.9785028362051142 12 -1.8600000143051147 13 -1.8600000143051147 14 -1.8600000143051147
		 15 -1.8600000143051147 16 -1.8600000143051147 17 -1.8600000143051147 18 -1.8600000143051147
		 19 -1.8600000143051147 20 -1.8600000143051147 21 -1.8600000143051147 22 -1.8600000143051147
		 23 -1.8600000143051147 24 -1.8600000143051147 25 -1.8600000143051147 26 -1.8600000143051147
		 27 -1.8600000143051147 28 -1.8600000143051147 29 -1.8600000143051147 30 -1.8600000143051147
		 31 -1.8600000143051147 32 -1.8600000143051147 33 -1.8600000143051147 34 -1.8600000143051147
		 38 -1.8600000143051147 39 -1.8600000143051147 40 -1.8600000143051147 41 -1.8600000143051147
		 42 -1.8600000143051147 43 -1.8600000143051147 44 -1.8600000143051147 45 -1.8600000143051147
		 46 -1.8600000143051147 47 -1.8600000143051147 48 -1.8600000143051147 49 -1.8600000143051147
		 50 -1.8600000143051147 51 -1.8600000143051147 52 -1.8600000143051147 53 -1.8600000143051147
		 54 -1.9198056561229273 55 -2.2046596313946178 56 -2.4756572246551514 57 -2.3776981465960367
		 58 -2.1696990623542964 59 -1.9542475600723028 60 -1.8600000143051147 61 -1.8600000143051147
		 62 -1.8600000143051147 63 -1.8600000143051147 64 -1.8600000143051147 65 -1.8600000143051147
		 66 -1.8600000143051147 67 -1.8600000143051147 68 -1.8600000143051147 69 -1.8600000143051147
		 70 -1.8600000143051147 71 -1.8600000143051147 72 -1.8600000143051147 73 -1.8600000143051147
		 74 -1.8600000143051147 75 -1.8600000143051147 76 -1.8600000143051147 80 -1.8600000143051147
		 81 -1.8600000143051147 82 -1.8600000143051147 83 -1.8600000143051147 84 -1.8600000143051147
		 85 -1.8600000143051147 86 -1.8600000143051147 87 -1.8600000143051147 88 -2.047125815258374
		 89 -3.3120065318492387 90 -5.1552650870880736 91 -6.0981946229934652 92 -5.367438734968502
		 93 -3.9668256219497273 94 -2.5994534291823381 95 -1.9085027352947079 96 -1.8600000143051147
		 97 -1.8600000143051147 98 -1.8600000143051147 99 -1.8600000143051147 100 -1.8600000143051147
		 101 -1.8600000143051147 102 -1.8600000143051147 103 -2.2551472929874334 104 -2.9430395845138437
		 105 -3.2877229826775731 106 -3.1596521731487313 107 -2.8813864177705693 108 -2.5193911654252785
		 109 -2.1691902234805736 110 -1.9183779887366481 111 -1.8600000143051147 112 -1.8600000143051147
		 113 -1.8600000143051147 114 -1.8600000143051147 115 -1.8600000143051147 116 -1.8600000143051147
		 117 -1.8600000143051147 118 -1.8600000143051147 119 -1.8600000143051147 120 -1.8600000143051147
		 121 -1.8600000143051147 122 -1.8600000143051147 123 -1.8600000143051147 127 -1.8600000143051147
		 128 -1.8600000143051147 129 -1.8600000143051147 130 -1.8600000143051147 131 -1.8600000143051147
		 132 -1.8600000143051147 133 -1.8600000143051147 134 -1.8600000143051147 135 -1.8600000143051147
		 136 -1.8600000143051147 137 -1.8600000143051147 138 -1.8600000143051147 139 -1.8600000143051147
		 140 -1.8600000143051147 141 -1.8600000143051147 142 -1.8600000143051147 143 -1.978771839282341
		 144 -2.2421273350695539 145 -2.5228361678407332 146 -2.7107511590065383 147 -2.7034329859332673
		 148 -2.4833287985464789 149 -2.179653826352896 150 -1.9493210805099563 151 -1.8600000143051147
		 152 -1.8600000143051147 153 -1.8600000143051147 154 -1.8600000143051147 155 -1.8600000143051147
		 156 -1.8600000143051147 157 -1.8600000143051147 158 -1.8600000143051147 159 -1.8600000143051147
		 160 -1.8600000143051147 161 -1.8600000143051147 162 -1.8600000143051147 163 -1.8600000143051147
		 164 -1.8600000143051147 165 -1.8600000143051147 166 -1.8600000143051147 167 -1.8600000143051147
		 168 -1.8600000143051147 169 -1.8600000143051147 170 -1.8600000143051147 171 -1.8600000143051147
		 172 -1.8600000143051147 173 -1.8600000143051147 174 -1.8600000143051147 175 -1.8600000143051147;
createNode animCurveTA -n "J_elbowCushion_L_rotateX";
	rename -uid "8911B314-417B-7081-F528-B58DB678EBE5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -27.835027694702148 2 -28.909745498812935
		 3 -30.199501610532131 4 -31.351190838905453 5 -33.438386138452181 6 -37.631198316131176
		 7 -47.362644634139741 8 -49.906115814208995 9 -50.050272318145836 10 -37.651087171703601
		 11 -26.885554708793808 12 -23.506875263009775 13 -24.984955751861925 14 -27.231844417883412
		 15 -29.330375671386719 16 -29.91639224514908 17 -27.677426465053923 18 -26.347469055175775
		 19 -28.225434278716794 20 -31.267683411723095 21 -33.726459736335812 22 -34.158394893686783
		 23 -33.326025208648431 24 -33.034488677978516 25 -33.034488677978516 26 -33.034488677978516
		 27 -33.034488677978516 28 -33.034488677978516 29 -33.034488677978516 30 -33.034488677978516
		 31 -33.034488677978516 32 -33.034488677978516 33 -33.034488677978516 34 -33.034488677978516
		 38 -29.512311935424808 39 -23.175569789875112 40 -17.968834873893705 41 -13.283633308410787
		 42 -9.6495181860922781 43 -9.1470275173269009 44 -12.784310738579643 45 -18.208955990590617
		 46 -23.100620379544292 47 -26.254090805053682 48 -27.528654761810657 49 -27.314812200852828
		 50 -26.799028396606445 51 -26.799028396606445 52 -26.799028396606445 53 -26.799028396606445
		 54 -26.686441016599417 55 -26.21568497225703 56 -26.187435150146484 57 -31.252877102449915
		 58 -42.606091073160151 59 -49.414995818527359 60 -48.442793289982518 61 -47.718190308668213
		 62 -47.598268189994648 63 -48.951615880061077 64 -42.442105603267187 65 -34.255269610906048
		 66 -33.034488677978516 67 -33.034488677978516 68 -33.034488677978516 69 -33.034488677978516
		 70 -33.034488677978516 71 -33.034488677978516 72 -33.034488677978516 73 -33.034488677978516
		 74 -33.034488677978516 75 -33.034488677978516 76 -33.034488677978516 80 -49.418735504150391
		 81 -46.380113654647104 82 -32.905583055410823 83 -27.273904600078609 84 -25.659347753492334
		 85 -26.294675178367253 86 -26.778406282115952 87 -26.269958216608799 88 -25.979457973328532
		 89 -28.693774109319847 90 -31.429302238737669 91 -30.823509025573721 92 -28.56520069122152
		 93 -26.592330901060727 94 -24.80983251374672 95 -23.516861032510295 96 -26.272428667196461
		 97 -31.148430542151146 98 -32.3262139540481 99 -32.200752365508066 100 -32.570034257984709
		 101 -25.086189838136846 102 -17.614927291870117 103 -17.614927291870117 104 -17.614927291870117
		 105 -17.886292824611406 106 -21.646709735240343 107 -29.025626337922322 108 -38.430319400052632
		 109 -49.126488483727329 110 -47.787607761928065 111 -46.482212066650391 112 -46.482212066650391
		 113 -46.482212066650391 114 -46.482212066650391 115 -46.482212066650391 116 -46.482212066650391
		 117 -46.482212066650391 118 -46.482212066650391 119 -46.482212066650391 120 -46.482212066650391
		 121 -46.482212066650391 122 -46.482212066650391 123 -46.482212066650391 127 -15.345114707946777
		 128 -16.42035783270909 129 -18.373250798094109 130 -20.58074193310572 131 -22.619583738886664
		 132 -24.396956272803166 133 -26.072037764098361 134 -27.823703628436203 135 -29.530675062702535
		 136 -30.91865902437474 137 -31.713075164653819 138 -31.667210258432821 139 -30.895874708039418
		 140 -29.453628097534146 141 -27.756088587597898 142 -26.824812977763248 143 -26.799028396606445
		 144 -26.799028396606445 145 -26.799028396606445 146 -26.799028396606445 147 -26.799028396606445
		 148 -26.799028396606445 149 -26.799028396606445 150 -26.799028396606445 151 -26.602965273823848
		 152 -26.106099662547209 153 -26.187435150146484 154 -35.676985723224092 155 -48.398553169847567
		 156 -48.455133817192653 157 -48.170758930104107 158 -48.108407133040785 159 -48.438947474267209
		 160 -49.19085186496072 161 -50.049801008993256 162 -47.527480185054628 163 -46.482212066650391
		 164 -46.482212066650391 165 -46.482212066650391 166 -46.482212066650391 167 -46.482212066650391
		 168 -46.482212066650391 169 -46.482212066650391 170 -46.482212066650391 171 -46.482212066650391
		 172 -46.482212066650391 173 -46.482212066650391 174 -46.482212066650391 175 -46.482212066650391;
createNode animCurveTA -n "J_elbowCushion_L_rotateY";
	rename -uid "4E5A81E2-42A8-2609-EC17-799E0C87D3CC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -10.576409339904785 2 -10.761437044961113
		 3 -10.964928170250394 4 -11.128430301635042 5 -11.37861265960397 6 -11.729456977120458
		 7 -12.894797827615164 8 -16.687666030883737 9 -16.105412971355538 10 -12.197578459708422
		 11 -10.389455945820218 12 -9.6797508044437528 13 -10.010055738125544 14 -10.463213466109059
		 15 -10.83071804046631 16 -10.920950352790395 17 -10.543057732426387 18 -10.294811525344848
		 19 -10.641429426672497 20 -11.115091906081251 21 -11.416596281185843 22 -11.462891712350098
		 23 -11.374397699930237 24 -11.341394424438477 25 -11.341394424438477 26 -11.341394424438477
		 27 -11.341394424438477 28 -11.341394424438477 29 -11.341394424438477 30 -11.341394424438477
		 31 -11.341394424438477 32 -11.341394424438477 33 -11.341394424438477 34 -11.341394424438477
		 38 -10.859756469726562 39 -9.5968128323027848 40 -8.1609753436588353 41 -6.543114814758356
		 42 -5.0705906336307089 43 -4.8525529585172835 44 -6.3475056360448665 45 -8.2453733954139086
		 46 -9.5737325797100929 47 -10.272504577636711 48 -10.520478340002949 49 -10.481185173032241
		 50 -10.383749961853027 51 -10.383749961853027 52 -10.383749961853027 53 -10.383749961853027
		 54 -10.361661006181418 55 -10.269286546984498 56 -10.263633728027344 57 -11.081598659450538
		 58 -12.727371030664884 59 -17.923597934647724 60 -22.190254284156492 61 -24.748911799508608
		 62 -25.167654106733753 63 -20.290687055515125 64 -12.612695911277614 65 -11.468540695784034
		 66 -11.341394424438477 67 -11.341394424438477 68 -11.341394424438477 69 -11.341394424438477
		 70 -11.341394424438477 71 -11.341394424438477 72 -11.341394424438477 73 -11.341394424438477
		 74 -11.341394424438477 75 -11.341394424438477 76 -11.341394424438477 80 -18.582279205322266
		 81 -12.50515929142022 82 -11.301407292689561 83 -10.46684214862432 84 -10.155887179799629
		 85 -10.284250323974355 86 -10.379719865676902 87 -10.280002028990767 88 -10.218790211604963
		 89 -10.711484947450321 90 -11.138026302094771 91 -11.055868196487424 92 -10.700573040952488
		 93 -10.339806358215343 94 -9.9728992768582749 95 -9.6822457920762979 96 -10.27678632129615
		 97 -11.100984254195577 98 -11.256363841579887 99 -11.23666765084883 100 -11.231070222007208
		 101 -9.9926478998433712 102 -8.0632467269897461 103 -8.0632467269897461 104 -8.0632467269897461
		 105 -8.1458657290923462 106 -9.1991183088507213 107 -10.750614585006719 108 -11.739177085623854
		 109 -13.64263601295961 110 -12.929372651752191 111 -12.259092330932617 112 -12.259092330932617
		 113 -12.259092330932617 114 -12.259092330932617 115 -12.259092330932617 116 -12.259092330932617
		 117 -12.259092330932617 118 -12.259092330932617 119 -12.259092330932617 120 -12.259092330932617
		 121 -12.259092330932617 122 -12.259092330932617 123 -12.259092330932617 127 -7.3107976913452148
		 128 -7.6765189121815451 129 -8.297622322488424 130 -8.9347960651468163 131 -9.4647095022481516
		 132 -9.8818476059525935 133 -10.237045601476616 134 -10.570597072030406 135 -10.859979527580483
		 136 -11.06946742425645 137 -11.178565757305039 138 -11.172292805470176 139 -11.065732389688492
		 140 -10.847395675659175 141 -10.560086654174485 142 -10.388605754912303 143 -10.383749961853027
		 144 -10.383749961853027 145 -10.383749961853027 146 -10.383749961853027 147 -10.383749961853027
		 148 -10.383749961853027 149 -10.383749961853027 150 -10.383749961853027 151 -10.345123725118276
		 152 -10.24729377877388 153 -10.263633728027344 154 -11.444374931624109 155 -17.938183468449079
		 156 -22.148960779879342 157 -23.165772807592472 158 -23.386623809696868 159 -22.206024705045884
		 160 -19.440502196388223 161 -16.113293348629913 162 -12.786783941800916 163 -12.259092330932617
		 164 -12.259092330932617 165 -12.259092330932617 166 -12.259092330932617 167 -12.259092330932617
		 168 -12.259092330932617 169 -12.259092330932617 170 -12.259092330932617 171 -12.259092330932617
		 172 -12.259092330932617 173 -12.259092330932617 174 -12.259092330932617 175 -12.259092330932617;
createNode animCurveTA -n "J_elbowCushion_L_rotateZ";
	rename -uid "0E88BBA7-42EC-3087-36B4-B4BA720D5F60";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -26.61808967590332 2 -27.662601392940601
		 3 -28.917809272425547 4 -30.040357726878078 5 -32.079192016016094 6 -36.190077544280314
		 7 -45.931351282100238 8 -48.805630401611339 9 -48.909573097592293 10 -36.298554366244574
		 11 -25.697440391089593 12 -22.424928272928529 13 -23.85484046823645 14 -26.032700083168166
		 15 -28.071695327758793 16 -28.642220888028291 17 -26.465477737971689 18 -25.17462490844726
		 19 -26.997719464778847 20 -29.959107297547824 21 -32.360246906341303 22 -32.782706660749142
		 23 -31.968521003009574 24 -31.68355560302734 25 -31.68355560302734 26 -31.68355560302734
		 27 -31.68355560302734 28 -31.68355560302734 29 -31.68355560302734 30 -31.68355560302734
		 31 -31.68355560302734 32 -31.68355560302734 33 -31.68355560302734 34 -31.68355560302734
		 38 -28.248725891113281 39 -22.105145032767531 40 -17.089987935603137 41 -12.601334629058973
		 42 -9.1345113925138168 43 -8.6560905636721959 44 -12.124551588394095 45 -17.319916950563581
		 46 -22.033182797113106 47 -25.084418716430633 48 -26.320614034876499 49 -26.113005053724585
		 50 -25.612493515014648 51 -25.612493515014648 52 -25.612493515014648 53 -25.612493515014648
		 54 -25.50331198968691 55 -25.046798060290666 56 -25.019412994384766 57 -29.947727572744665
		 58 -41.245088101115243 59 -48.393419741951689 60 -47.705991876349145 61 -47.141116788202424
		 62 -47.047006678685037 63 -48.089922387259278 64 -41.004247858743753 65 -32.877930382830669
		 66 -31.68355560302734 67 -31.68355560302734 68 -31.68355560302734 69 -31.68355560302734
		 70 -31.68355560302734 71 -31.68355560302734 72 -31.68355560302734 73 -31.68355560302734
		 74 -31.68355560302734 75 -31.68355560302734 76 -31.68355560302734 80 -48.446418762207031
		 81 -44.924084682788532 82 -31.559985521060835 83 -26.073892647506479 84 -24.507661116846553
		 85 -25.123444799958431 86 -25.592493518489558 87 -25.099422400143695 88 -24.818078841041505
		 89 -27.453863836590202 90 -30.116633761787924 91 -29.52580528259276 92 -27.327878733359224
		 93 -25.412345824525413 94 -23.685253899283918 95 -22.434566371691478 96 -25.102150011208451
		 97 -29.84260161944799 98 -30.991711900998144 99 -30.869612780921322 100 -31.235035958322754
		 101 -23.9560346865653 102 -16.749170303344727 103 -16.749170303344727 104 -16.749170303344727
		 105 -17.009946415910949 106 -20.630687681930493 107 -27.778106514180568 108 -36.979543535493661
		 109 -47.783620890169665 110 -46.365965084270606 111 -44.988868713378906 112 -44.988868713378906
		 113 -44.988868713378906 114 -44.988868713378906 115 -44.988868713378906 116 -44.988868713378906
		 117 -44.988868713378906 118 -44.988868713378906 119 -44.988868713378906 120 -44.988868713378906
		 121 -44.988868713378906 122 -44.988868713378906 123 -44.988868713378906 127 -14.572423934936523
		 128 -15.6029127669042 129 -17.47764068348156 130 -19.601642626167123 131 -21.567950500465653
		 132 -23.285732281585915 133 -24.90785001965201 134 -26.607428859165701 135 -28.266843383068853
		 136 -29.618539526258122 137 -30.393202596525761 138 -30.34847649763314 139 -29.596378285544258
		 140 -28.191901901245092 141 -26.541614429074865 142 -25.637515932900552 143 -25.612493515014648
		 144 -25.612493515014648 145 -25.612493515014648 146 -25.612493515014648 147 -25.612493515014648
		 148 -25.612493515014648 149 -25.612493515014648 150 -25.612493515014648 151 -25.422375654484114
		 152 -24.940571588308636 153 -25.019412994384766 154 -34.286619934949215 155 -47.372747157674496
		 156 -47.715907634937857 157 -47.495930428118932 158 -47.447424792014012 159 -47.703286855399206
		 160 -48.27539294130947 161 -48.909860479637061 162 -46.090411307438721 163 -44.988868713378906
		 164 -44.988868713378906 165 -44.988868713378906 166 -44.988868713378906 167 -44.988868713378906
		 168 -44.988868713378906 169 -44.988868713378906 170 -44.988868713378906 171 -44.988868713378906
		 172 -44.988868713378906 173 -44.988868713378906 174 -44.988868713378906 175 -44.988868713378906;
createNode animCurveTA -n "J_elbowCushion_R_rotateX";
	rename -uid "33C51DAE-4E94-EE51-7BB2-C09FEE9BB1AC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -27.835027694702148 2 -29.872412136882353
		 3 -34.155107352840794 4 -37.383472629191942 5 -37.152307143453015 6 -35.192415138653409
		 7 -31.269968674625726 8 -27.085729171753016 9 -25.485609908423459 10 -26.456462016799836
		 11 -28.411613203838581 12 -30.654092110385793 13 -37.243315871988372 14 -46.68006375092876
		 15 -46.482200622558594 16 -46.482200622558594 17 -46.482200622558594 18 -46.482200622558594
		 19 -46.482200622558594 20 -46.482200622558594 21 -46.482200622558594 22 -46.482200622558594
		 23 -46.482200622558594 24 -46.482200622558594 25 -46.482200622558594 26 -46.482200622558594
		 27 -46.482200622558594 28 -46.482200622558594 29 -46.482200622558594 30 -46.482200622558594
		 31 -46.482200622558594 32 -46.482200622558594 33 -46.482200622558594 34 -46.482200622558594
		 38 -27.835027694702148 39 -27.052629062860188 40 -26.500478719935131 41 -26.07190269470216
		 42 -25.699265866279585 43 -25.944759088252713 44 -28.066272646083245 45 -31.721289229308955
		 46 -35.685107005295976 47 -39.352152557372989 48 -44.927330216786913 49 -46.256576292933296
		 50 -42.555162303107217 51 -40.953804749371891 52 -36.967842658672346 53 -33.278187828063878
		 54 -32.321204835392265 55 -33.95184440042523 56 -29.330375671386719 57 -31.488625509982302
		 58 -31.853783620668803 59 -26.577262506630717 60 -22.791919229929157 61 -24.312110515594366
		 62 -27.87104420671329 63 -32.739293444915447 64 -38.16916167424629 65 -44.263182086604147
		 66 -46.482200622558594 67 -46.482200622558594 68 -46.482200622558594 69 -46.482200622558594
		 70 -46.482200622558594 71 -46.482200622558594 72 -46.482200622558594 73 -46.482200622558594
		 74 -46.482200622558594 75 -46.482200622558594 76 -46.482200622558594 80 -49.397167205810554
		 81 -49.729887496992056 82 -49.047635420117672 83 -40.293710437307624 84 -38.211178832865059
		 85 -42.375189077750242 86 -49.177892117978715 87 -49.763279648021779 88 -49.625337134340185
		 89 -40.871876671260281 90 -27.440883932608212 91 -22.845093345642109 92 -26.752253739322132
		 93 -34.907764984585292 94 -46.943211551684449 95 -49.707066771088819 96 -49.870380423766399
		 97 -49.819736492066134 98 -45.699797094919312 99 -43.645988125353469 100 -48.201429201826734
		 101 -48.567223606336654 102 -46.482200622558594 103 -49.380835531254185 104 -48.349034016949787
		 105 -48.489841458164911 106 -48.383138158185147 107 -48.382513903277257 108 -48.85391496896419
		 109 -49.729671326501013 110 -48.546960931012457 111 -46.482200622558594 112 -46.482200622558594
		 113 -46.482200622558594 114 -46.482200622558594 115 -46.482200622558594 116 -46.482200622558594
		 117 -46.482200622558594 118 -46.482200622558594 119 -46.482200622558594 120 -46.482200622558594
		 121 -46.482200622558594 122 -46.482200622558594 123 -46.482200622558594 127 -27.835027694702148
		 128 -25.51071119638376 129 -23.763629676857729 130 -22.526636787146142 131 -21.744075837332353
		 132 -21.361756745435756 133 -21.67563210483716 134 -23.660059285793121 135 -26.800128490734895
		 136 -29.68087091929555 137 -31.376609501741363 138 -31.776556015014652 139 -31.776556015014652
		 140 -31.776556015014652 141 -31.776556015014652 142 -31.776556015014652 143 -32.33916378811427
		 144 -32.500929239586036 145 -31.110780689666036 146 -29.417067513529148 147 -29.062486651425417
		 148 -30.084365554031038 149 -31.843452658110714 150 -33.967548253618894 151 -36.442865906185155
		 152 -39.210865446337245 153 -40.85980224609375 154 -43.344527282289746 155 -46.14178537989639
		 156 -46.482200622558594 157 -46.482200622558594 158 -46.482200622558594 159 -46.482200622558594
		 160 -46.482200622558594 161 -46.482200622558594 162 -46.482200622558594 163 -46.482200622558594
		 164 -46.482200622558594 165 -46.482200622558594 166 -46.482200622558594 167 -46.482200622558594
		 168 -46.482200622558594 169 -46.482200622558594 170 -46.482200622558594 171 -46.482200622558594
		 172 -46.482200622558594 173 -46.482200622558594 174 -46.482200622558594 175 -46.482200622558594;
createNode animCurveTA -n "J_elbowCushion_R_rotateY";
	rename -uid "0B60BA4E-4743-BB47-BFFD-AA80720B0697";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 10.576409339904785 2 10.910195788428899
		 3 11.450157049286133 4 11.726718603929291 5 11.710634172488232 6 11.558799524434979
		 7 11.112389819113584 8 10.430375320434587 9 10.119896128967101 10 10.315492344881811
		 11 10.677245259791816 12 11.018164756025598 13 11.71554874340128 14 12.359634574802554
		 15 12.259092330932617 16 12.259092330932617 17 12.259092330932617 18 12.259092330932617
		 19 12.259092330932617 20 12.259092330932617 21 12.259092330932617 22 12.259092330932617
		 23 12.259092330932617 24 12.259092330932617 25 12.259092330932617 26 12.259092330932617
		 27 12.259092330932617 28 12.259092330932617 29 12.259092330932617 30 12.259092330932617
		 31 12.259092330932617 32 12.259092330932617 33 12.259092330932617 34 12.259092330932617
		 38 10.576409339904785 39 10.432107624873824 40 10.325613837626516 41 10.240283966064455
		 42 10.164206369400022 43 10.213686239438811 44 10.61129518688778 45 11.178589122486809
		 46 11.596414985537924 47 11.809169578552243 48 12.250139440108278 49 12.143915703934084
		 50 11.889262724320094 51 11.865077761536954 52 11.684727622920976 53 11.36521411895751
		 54 11.248648090677206 55 11.424162443102606 56 10.83071804046631 57 11.144671489585026
		 58 11.188217823416183 59 10.315108374649123 60 9.5089466686362361 61 9.85962240826351
		 62 10.581420770444018 63 11.287762234265678 64 11.762651651605037 65 12.007730871238289
		 66 12.259092330932617 67 12.259092330932617 68 12.259092330932617 69 12.259092330932617
		 70 12.259092330932617 71 12.259092330932617 72 12.259092330932617 73 12.259092330932617
		 74 12.259092330932617 75 12.259092330932617 76 12.259092330932617 80 18.575675964355469
		 81 17.312909914006504 82 14.552498994060791 83 11.845270021513208 84 11.77369689730884
		 85 11.835445854764405 86 14.669874442898871 87 17.187481261662068 88 16.528219776353975
		 89 12.496882691980559 90 10.447939234896968 91 9.520445919036872 92 10.333193549956595
		 93 11.437749329149751 94 14.66617236497463 95 17.400024146843922 96 16.774805632326935
		 97 14.706592072191675 98 12.15692627379684 99 12.120459504069119 100 13.124431929989726
		 101 13.304993279831736 102 12.259092330932617 103 18.599748983480577 104 22.397911394622081
		 105 21.896999382388842 106 22.277688993590225 107 22.279603729159657 108 20.57991398441224
		 109 17.306880551367453 110 13.414369486721242 111 12.259092330932617 112 12.259092330932617
		 113 12.259092330932617 114 12.259092330932617 115 12.259092330932617 116 12.259092330932617
		 117 12.259092330932617 118 12.259092330932617 119 12.259092330932617 120 12.259092330932617
		 121 12.259092330932617 122 12.259092330932617 123 12.259092330932617 127 10.576409339904785
		 128 10.125008496041223 129 9.7402579762797679 130 9.4436910748907525 131 9.2457825853382598
		 132 9.1461866088692023 133 9.226355876150178 134 9.7060456026816713 135 10.372852149587468
		 136 10.882226282187842 137 11.133646238902392 138 11.186878204345703 139 11.186878204345703
		 140 11.186878204345703 141 11.186878204345703 142 11.186878204345703 143 11.258263029745645
		 144 11.277163708485707 145 11.092237794987195 146 10.842988108052285 147 10.786683133632952
		 148 10.944770383287448 149 11.188640123136187 150 11.435214708438936 151 11.649197601748575
		 152 11.81845175826712 153 11.871723175048828 154 11.871797981979899 155 12.119825754498148
		 156 12.259092330932617 157 12.259092330932617 158 12.259092330932617 159 12.259092330932617
		 160 12.259092330932617 161 12.259092330932617 162 12.259092330932617 163 12.259092330932617
		 164 12.259092330932617 165 12.259092330932617 166 12.259092330932617 167 12.259092330932617
		 168 12.259092330932617 169 12.259092330932617 170 12.259092330932617 171 12.259092330932617
		 172 12.259092330932617 173 12.259092330932617 174 12.259092330932617 175 12.259092330932617;
createNode animCurveTA -n "J_elbowCushion_R_rotateZ";
	rename -uid "3E945F22-498A-F630-8CFA-2493E7CBDB48";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 26.61808967590332 2 28.599784701963685
		 3 32.780747728834477 4 35.945331578888876 5 35.718356069375048 6 33.795550969668867
		 7 29.96161185811982 8 25.891369598388756 9 24.33934412184297 10 25.280379982941835
		 11 27.178326820232442 12 29.362003046931147 13 35.822165923255191 14 45.197219385322263
		 15 44.988857269287109 16 44.988857269287109 17 44.988857269287109 18 44.988857269287109
		 19 44.988857269287109 20 44.988857269287109 21 44.988857269287109 22 44.988857269287109
		 23 44.988857269287109 24 44.988857269287109 25 44.988857269287109 26 44.988857269287109
		 27 44.988857269287109 28 44.988857269287109 29 44.988857269287109 30 44.988857269287109
		 31 44.988857269287109 32 44.988857269287109 33 44.988857269287109 34 44.988857269287109
		 38 26.61808967590332 39 25.858543660674776 40 25.322937514175369 41 24.907434539794938
		 42 24.546329877217595 43 24.784281027130561 44 26.843273351750341 45 30.401315810223291
		 46 34.27897912756427 47 37.884137420654241 48 43.445786237638437 49 44.751370435549333
		 50 41.044399556023819 51 39.462681885130387 52 35.538575136807644 53 31.922133369445717
		 54 30.987515431559899 55 32.582302311361936 56 28.071695327758793 57 30.174630609204257
		 58 30.531343998130374 59 25.399685213443952 60 21.734194764393546 61 23.203924294860879
		 62 26.653197370104198 63 31.396991549250785 64 36.718752092804024 65 42.753662710360288
		 66 44.988857269287109 67 44.988857269287109 68 44.988857269287109 69 44.988857269287109
		 70 44.988857269287109 71 44.988857269287109 72 44.988857269287109 73 44.988857269287109
		 74 44.988857269287109 75 44.988857269287109 76 44.988857269287109 80 48.467536926269531
		 81 48.704003279154009 82 47.798692498172628 83 38.811759926056446 84 36.759161349225181
		 85 40.872309248729522 86 47.929478022987283 87 48.727946449396569 88 48.531574349864016
		 89 39.529060919985042 90 26.240569104171819 91 21.785667514801045 92 25.570829205692228
		 93 33.526278199934119 94 45.709208383062617 95 48.687874349204861 96 48.802974413090006
		 97 48.579921250683896 98 44.199653844499331 99 42.155615177569771 100 46.801268250763812
		 101 47.187766008604115 102 44.988857269287109 103 48.448714769266076 104 47.692561162306333
		 105 47.799343451772422 106 47.718675544670653 107 47.71813096670391 108 48.070632293443289
		 109 48.702659471109612 110 47.176197237001837 111 44.988857269287109 112 44.988857269287109
		 113 44.988857269287109 114 44.988857269287109 115 44.988857269287109 116 44.988857269287109
		 117 44.988857269287109 118 44.988857269287109 119 44.988857269287109 120 44.988857269287109
		 121 44.988857269287109 122 44.988857269287109 123 44.988857269287109 127 26.61808967590332
		 128 24.363671323455215 129 22.673051505144716 130 21.478053581479468 131 20.722897910730346
		 132 20.354201852162682 133 20.657021579117998 134 22.573776363450595 135 25.614533001067517
		 136 28.413148552485708 137 30.06498093916445 138 30.455144882202148 139 30.455144882202148
		 140 30.455144882202148 141 30.455144882202148 142 30.455144882202148 143 31.004328067166465
		 144 31.162391048191292 145 29.806226475073348 146 28.156193506291952 147 27.81114515707602
		 148 28.805945752863956 149 30.521093501601882 150 32.596771504538346 151 35.02301987275635
		 152 37.743362934631577 153 39.368961334228516 154 41.827364627633614 155 44.634281439502253
		 156 44.988857269287109 157 44.988857269287109 158 44.988857269287109 159 44.988857269287109
		 160 44.988857269287109 161 44.988857269287109 162 44.988857269287109 163 44.988857269287109
		 164 44.988857269287109 165 44.988857269287109 166 44.988857269287109 167 44.988857269287109
		 168 44.988857269287109 169 44.988857269287109 170 44.988857269287109 171 44.988857269287109
		 172 44.988857269287109 173 44.988857269287109 174 44.988857269287109 175 44.988857269287109;
createNode animCurveTA -n "J_elbow_L_rotateX";
	rename -uid "94A4B18D-453B-9E7D-F816-D8BA35B67236";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -50.476253509521484 2 -52.577068409869959
		 3 -55.563457482461551 4 -58.679341054152303 5 -63.455131202365521 6 -71.483913801322473
		 7 -87.48411724857192 8 -91.075212036132839 9 -91.076187062757654 10 -71.271742139479997
		 11 -52.536756157516749 12 -45.4563462135336 13 -46.778483456686651 14 -49.755608585015914
		 15 -52.984115600585938 16 -54.14244023718863 17 -50.910022650033078 18 -49.464895469665514
		 19 -53.609263116901538 20 -59.728299220263352 21 -64.764402050477244 22 -66.271458581007593
		 23 -65.426662505883968 24 -65.128101348876953 25 -64.947179211234669 26 -64.426234678233882
		 27 -63.628101348876946 28 -62.64904588187774 29 -61.607156815876166 30 -60.628101348876946
		 31 -59.82996801952001 32 -59.309023486519223 33 -59.128101348876946 34 -59.128101348876946
		 38 -53.288150787353516 39 -42.733481304638111 40 -34.193942716185532 41 -26.630796852112073
		 42 -20.976443973252589 43 -21.090929353250043 44 -28.72403049552663 45 -39.219622422126122
		 46 -48.239882835033661 47 -53.804541625976519 48 -55.779298553795286 49 -54.898028880269713
		 50 -53.229248046875 51 -52.250192579875794 52 -51.208303513874213 53 -50.229248046875
		 54 -49.240587701222168 55 -47.922993890715986 56 -47.694206237792969 57 -56.327498907480454
		 58 -74.811948674278639 59 -85.549389021987196 60 -84.505790802505416 61 -84.163435481410673
		 62 -84.903356422580032 63 -88.25272035000468 64 -79.795147862091099 65 -67.088730446538804
		 66 -65.087185259085118 67 -64.766522602496408 68 -64.159946063754177 69 -63.333187622835858
		 70 -62.375839385293943 71 -61.391644887454547 72 -60.487256874509676 73 -59.760679820687756
		 74 -59.290649623775039 75 -59.128101348876946 76 -59.128101348876946 80 -84.10272216796875
		 81 -80.415675636922344 82 -59.377884899270896 83 -50.562409213382665 84 -48.551878584044317
		 85 -50.44848681191003 86 -52.121301915376662 87 -52.080201447214407 88 -52.304472676452043
		 89 -57.433908697045169 90 -62.354274934236102 91 -61.471755790710418 92 -57.579301240836031
		 93 -53.901245396947552 94 -50.315531397963582 95 -47.38736940018012 96 -51.262938884559986
		 97 -58.583935360544928 98 -59.714221758664095 99 -58.786427099953116 100 -58.807517173930208
		 101 -45.919221395948775 102 -32.876461029052734 103 -33.023291480167273 104 -33.449410045927891
		 105 -34.590144613931656 106 -41.979930236882254 107 -55.456860547008922 108 -71.80912387820733
		 109 -89.093837411894384 110 -87.844459256536354 111 -86.396214592830773 112 -86.543045043945327
		 113 -86.396214592830773 114 -85.970096027070156 115 -85.306400800822729 116 -84.470096027070156
		 117 -83.543045043945312 118 -82.615994060820469 119 -81.779689287067896 120 -81.115994060820469
		 121 -80.689875495059852 122 -80.543045043945312 123 -80.543045043945312 127 -28.846847534179688
		 128 -30.84894573221484 129 -34.555390493486158 130 -38.824890068367502 131 -42.893932989698342
		 132 -46.582532076289574 133 -50.135002186935026 134 -53.816621713739536 135 -57.381097798025628
		 136 -60.334046753097915 137 -62.192824067773941 138 -62.527614917868092 139 -61.504549299667374
		 140 -59.188368103027294 141 -56.255013665655689 142 -54.429131822793025 143 -53.974780291388299
		 144 -53.433442287068466 145 -52.793062708002608 146 -52.090858087640967 147 -51.367638006109033
		 148 -50.665433385747392 149 -50.025053806681534 150 -49.483715802361701 151 -48.740997991568953
		 152 -47.643514937174679 153 -47.694206237792969 154 -63.496453036898416 155 -83.147168819307325
		 156 -83.393337447147289 157 -83.641495784243645 158 -84.398883517121931 159 -85.901784265169695
		 160 -88.161009423132626 161 -90.56861311610291 162 -87.748870951339057 163 -86.509537522620704
		 164 -86.509537522620704 165 -86.245951647652589 166 -85.742200659434786 167 -85.043045043945312
		 168 -84.210607845814252 169 -83.318854763186039 170 -82.447021970846123 171 -81.672575638369111
		 172 -81.064328720997324 173 -80.676326626586885 174 -80.543045043945312 175 -80.543045043945312;
createNode animCurveTA -n "J_elbow_L_rotateY";
	rename -uid "A93DA97F-433E-A786-A2BA-2C8DCDE45EAC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -31.534517288208008 2 -32.661370445095777
		 3 -34.007032283452141 4 -35.202144752573837 5 -37.351665455626815 6 -41.616062190532539
		 7 -53.214463072384156 8 -62.436306488037026 9 -61.601455356494192 10 -42.724926078264161
		 11 -30.530522655062068 12 -26.94121629807416 13 -28.518709480864739 14 -30.898694876709747
		 15 -33.101280212402344 16 -33.7119014242814 17 -31.367025077644637 18 -29.965571365356443
		 19 -31.943068047615892 20 -35.11496457918323 21 -37.649562344651606 22 -38.092453788405365
		 23 -37.239221970240344 24 -36.939670562744148 25 -36.939670562744148 26 -36.939670562744148
		 27 -36.939670562744148 28 -36.939670562744148 29 -36.939670562744148 30 -36.939670562744148
		 31 -36.939670562744148 32 -36.939670562744148 33 -36.939670562744148 34 -36.939670562744148
		 38 -33.291221618652344 39 -26.584271266976174 40 -20.923828396472878 41 -15.700204486847085
		 42 -11.556051975409074 43 -10.976666167378504 44 -15.133712244371038 45 -21.192099070439181
		 46 -26.501959193819893 47 -29.865393142700167 48 -31.212131372626914 49 -30.987019661037312
		 50 -30.443092346191406 51 -30.443092346191406 52 -30.443092346191406 53 -30.443092346191406
		 54 -30.324062709237424 55 -29.826364878644746 56 -29.79646110534668 57 -35.0884722314565
		 58 -48.4255416829903 59 -64.03380316661368 60 -70.371144782844951 61 -74.086680097385184
		 62 -74.695661139118428 63 -67.630118078889168 64 -47.726338609920234 65 -38.190113978312851
		 66 -36.939670562744148 67 -36.939670562744148 68 -36.939670562744148 69 -36.939670562744148
		 70 -36.939670562744148 71 -36.939670562744148 72 -36.939670562744148 73 -36.939670562744148
		 74 -36.939670562744148 75 -36.939670562744148 76 -36.939670562744148 80 -65.160163879394531
		 81 -51.577650793193463 82 -36.798192290952969 83 -30.941475396172585 84 -29.236644452639979
		 85 -29.90968081445433 86 -30.421295612953141 87 -29.883767723258671 88 -29.575106042871624
		 89 -32.430327879531127 90 -35.282668910524499 91 -34.655403137207017 92 -32.29955335852808
		 93 -30.223333155387859 94 -28.332535082512926 95 -26.951971350981268 96 -29.885042582871808
		 97 -34.992216906661085 98 -36.210200541807687 99 -36.0793441102294 100 -36.44185985085128
		 101 -28.61163980756476 102 -20.539230346679688 103 -20.539230346679688 104 -20.539230346679688
		 105 -20.837255511381226 106 -24.931472139699213 107 -32.771880154554502 108 -42.40862228862931
		 109 -56.396692682603472 110 -53.730463605848406 111 -51.184974670410156 112 -51.184974670410156
		 113 -51.184974670410156 114 -51.184974670410156 115 -51.184974670410156 116 -51.184974670410156
		 117 -51.184974670410156 118 -51.184974670410156 119 -51.184974670410156 120 -51.184974670410156
		 121 -51.184974670410156 122 -51.184974670410156 123 -51.184974670410156 127 -18.021768569946289
		 128 -19.218098423257114 129 -21.373440912506297 130 -23.784102472520971 131 -25.98799990553119
		 132 -27.892341617537163 133 -29.673017514903524 134 -31.521245839644411 135 -33.309418444137094
		 136 -34.754175026621056 137 -35.577233072640944 138 -35.529721709637442 139 -34.730352364267617
		 140 -33.228882843017551 141 -31.450761409595682 142 -30.470278372232592 143 -30.443092346191406
		 144 -30.443092346191406 145 -30.443092346191406 146 -30.443092346191406 147 -30.443092346191406
		 148 -30.443092346191406 149 -30.443092346191406 150 -30.443092346191406 151 -30.23575277843684
		 152 -29.71033129523401 153 -29.79646110534668 154 -39.585485214910804 155 -62.998852658661633
		 156 -70.310758456911316 157 -71.784828628335731 158 -72.105381746817628 159 -70.393616454130935
		 160 -66.397355067162351 161 -61.612172696055268 162 -53.206311054560658 163 -51.184974670410156
		 164 -51.184974670410156 165 -51.184974670410156 166 -51.184974670410156 167 -51.184974670410156
		 168 -51.184974670410156 169 -51.184974670410156 170 -51.184974670410156 171 -51.184974670410156
		 172 -51.184974670410156 173 -51.184974670410156 174 -51.184974670410156 175 -51.184974670410156;
createNode animCurveTA -n "J_elbow_L_rotateZ";
	rename -uid "98518DE1-4B02-FE06-B172-31A5EC9BA332";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -47.497241973876953 2 -49.194508478073857
		 3 -51.221339880787646 4 -53.021416782064549 5 -56.259021644173878 6 -62.682046195438701
		 7 -77.139596176257697 8 -80.708573608398453 9 -80.946184585052265 10 -62.585084009283811
		 11 -45.985028242983709 12 -40.578819731128497 13 -42.95483933585043 14 -46.539566775652801
		 15 -49.857093811035156 16 -50.776811910215628 17 -47.244963601832453 18 -45.13409716796874
		 19 -48.112602146946578 20 -52.890106065779321 21 -56.707712823191429 22 -57.374793775418979
		 23 -56.089657447776112 24 -55.638473510742188 25 -55.638473510742188 26 -55.638473510742188
		 27 -55.638473510742188 28 -55.638473510742188 29 -55.638473510742188 30 -55.638473510742188
		 31 -55.638473510742188 32 -55.638473510742188 33 -55.638473510742188 34 -55.638473510742188
		 38 -50.143184661865234 39 -40.04118628993325 40 -31.515438348935696 41 -23.647625045776611
		 42 -17.40570791117333 43 -16.533037977648547 44 -22.794374409130445 45 -31.919507397191744
		 46 -39.917210512543789 47 -44.98320983886714 48 -47.011663183124639 49 -46.672602170019779
		 50 -45.853340148925781 51 -45.853340148925781 52 -45.853340148925781 53 -45.853340148925781
		 54 -45.674058270927972 55 -44.924427650159714 56 -44.87938308715821 57 -52.850200435492887
		 58 -69.99847927813731 59 -79.958039752609835 60 -78.450195879676684 61 -77.392694361472664
		 62 -77.219369426947864 63 -79.230330829075271 64 -69.873685962813894 65 -57.521891738273517
		 66 -55.638473510742188 67 -55.638473510742188 68 -55.638473510742188 69 -55.638473510742188
		 70 -55.638473510742188 71 -55.638473510742188 72 -55.638473510742188 73 -55.638473510742188
		 74 -55.638473510742188 75 -55.638473510742188 76 -55.638473510742188 80 -79.933319091796875
		 81 -75.689181858553496 82 -55.425383014303911 83 -46.604001271270654 84 -44.036188023340117
		 85 -45.049915087271692 86 -45.820511100981506 87 -45.01088533420954 88 -44.545980660334671
		 89 -48.846511163356489 90 -53.142704583495693 91 -52.19791526794431 92 -48.649538549327517
		 93 -45.522338175535104 94 -42.674421293492152 95 -40.595018734980613 96 -45.012806131823289
		 97 -52.705224053064995 98 -54.539751643965865 99 -54.342655600826774 100 -54.888675502903958
		 101 -43.094807155018593 102 -30.936157226562496 103 -30.936157226562496 104 -30.936157226562496
		 105 -31.385042485120401 106 -37.551745764630326 107 -49.360956078302252 108 -63.875806203843773
		 109 -79.699506130737433 110 -77.764224003448035 111 -75.871528625488281 112 -75.871528625488281
		 113 -75.871528625488281 114 -75.871528625488281 115 -75.871528625488281 116 -75.871528625488281
		 117 -75.871528625488281 118 -75.871528625488281 119 -75.871528625488281 120 -75.871528625488281
		 121 -75.871528625488281 122 -75.871528625488281 123 -75.871528625488281 127 -27.14436149597168
		 128 -28.946268334865483 129 -32.192643770443468 130 -35.823578080319976 131 -39.143086064799434
		 132 -42.011403987248691 133 -44.693452766079467 134 -47.477252317571256 135 -50.170596642474599
		 136 -52.34668361077977 137 -53.586371049102475 138 -53.514815069959312 139 -52.310804581642152
		 140 -50.049290771484337 141 -47.371089703378175 142 -45.894287732617364 143 -45.853340148925781
		 144 -45.853340148925781 145 -45.853340148925781 146 -45.853340148925781 147 -45.853340148925781
		 148 -45.853340148925781 149 -45.853340148925781 150 -45.853340148925781 151 -45.541045299478085
		 152 -44.74965531052375 153 -44.87938308715821 154 -59.623599722037504 155 -78.458148729713926
		 156 -78.467381361497516 157 -78.04783436146235 158 -77.956602803535205 159 -78.443793861233459
		 160 -79.581199484260694 161 -80.943137085048505 162 -77.388148013316112 163 -75.871528625488281
		 164 -75.871528625488281 165 -75.871528625488281 166 -75.871528625488281 167 -75.871528625488281
		 168 -75.871528625488281 169 -75.871528625488281 170 -75.871528625488281 171 -75.871528625488281
		 172 -75.871528625488281 173 -75.871528625488281 174 -75.871528625488281 175 -75.871528625488281;
createNode animCurveTA -n "J_elbow_R_rotateX";
	rename -uid "BEFDDFBF-4A61-B903-B801-D1A52063D038";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -50.476253509521484 2 -53.440260830139728
		 3 -59.266638702285334 4 -62.721663126559015 5 -60.344482508679306 6 -55.356301882720047
		 7 -47.65505123858226 8 -40.208811431884918 9 -37.948640533177965 10 -40.843218288553452
		 11 -45.943505525518148 12 -51.683950396287663 13 -64.246029652449664 14 -80.382156467483227
		 15 -80.54302978515625 16 -80.271646578692838 17 -79.490229779191651 18 -78.29302978515625
		 19 -76.824446584657437 20 -75.261612985655063 21 -73.79302978515625 22 -72.595829791120849
		 23 -71.814412991619662 24 -71.54302978515625 25 -71.814412991619662 26 -72.595829791120849
		 27 -73.79302978515625 28 -75.261612985655063 29 -76.824446584657437 30 -78.29302978515625
		 31 -79.490229779191651 32 -80.271646578692838 33 -80.54302978515625 34 -80.54302978515625
		 38 -50.476253509521484 39 -48.886204339992197 40 -47.171480549676176 41 -45.248292770385767
		 42 -43.147379276867291 43 -42.000748507029712 44 -44.111496673480069 45 -49.013083324101899
		 46 -54.733449369951188 47 -60.37873840332022 48 -69.372935323849461 49 -72.270872382488349
		 50 -67.736633254278416 51 -66.660554505265523 52 -61.821023855840203 53 -57.276775054931505
		 54 -56.89537858517339 55 -60.353526796595162 56 -52.984115600585938 57 -56.329505458407979
		 58 -56.22628065766763 59 -46.300664512005802 60 -38.500641589755695 61 -39.627850008387497
		 62 -44.22837828639404 63 -51.083382244198994 64 -59.024937047087207 65 -68.197778307916209
		 66 -71.604403919844003 67 -72.085397904727046 68 -72.995262712840415 69 -74.235400374217889
		 70 -75.67142273053075 71 -77.147714477289838 72 -78.50429649670717 73 -79.594162077440018
		 74 -80.299207372809107 75 -80.54302978515625 76 -80.54302978515625 80 -84.010948181152344
		 81 -84.504993883885376 82 -83.310728102400432 83 -69.334292637314732 84 -64.924597317387395
		 85 -70.311688027690337 86 -79.094900096182414 87 -78.385133570564065 88 -77.202670868913629
		 89 -63.110502499089073 90 -40.962139546498108 91 -32.986568450927763 92 -39.808372792489031
		 93 -53.857966430504788 94 -73.280750257188785 95 -78.271269681375884 96 -79.834816034138129
		 97 -81.348107204187912 98 -76.712804970575931 99 -74.582999660889854 100 -82.299564505553533
		 101 -83.355923704711557 102 -80.54302978515625 103 -83.775759480993472 104 -81.095751912627463
		 105 -80.37046859089358 106 -78.910701039675544 107 -77.519071944265946 108 -77.043886171962541
		 109 -77.545155973355079 110 -75.350593850235185 111 -71.763275461828073 112 -71.54302978515625
		 113 -71.763275461828073 114 -72.402453310468985 115 -73.397996149840125 116 -74.652453310468985
		 117 -76.04302978515625 118 -77.433606259843515 119 -78.688063420472375 120 -79.683606259843515
		 121 -80.322784108484441 122 -80.54302978515625 123 -80.54302978515625 127 -50.476253509521484
		 128 -46.414825956684012 129 -43.048939955082687 130 -40.307497932394682 131 -38.144824507813354
		 132 -36.522619929878033 133 -36.011526522991076 134 -38.338429483553597 135 -42.628896562151098
		 136 -46.510991234254064 137 -48.521741023701559 138 -48.567785531044933 139 -48.183099468067141
		 140 -48.052337646484375 141 -48.183099468067141 142 -48.567785531044933 143 -50.113714463419328
		 144 -51.192104568546689 145 -49.850680403771065 146 -48.085672703342908 147 -48.578129919239672
		 148 -51.336229119054231 149 -55.215351207849416 150 -59.52431130173683 151 -64.174235578967682
		 152 -69.029943911684086 153 -71.797195434570312 154 -75.524119412815139 155 -79.263244186925974
		 156 -78.848733893520546 157 -77.687064394805034 158 -76.379315206295161 159 -75.041685582352841
		 160 -73.79302978515625 161 -72.744296361922039 162 -71.988669879595363 163 -71.59329106714317
		 164 -71.59329106714317 165 -71.988669879595363 166 -72.744296361922039 167 -73.79302978515625
		 168 -75.041685582352841 169 -76.379315206295161 170 -77.68706439480502 171 -78.848733893520546
		 172 -79.761104269578226 173 -80.343107411193884 174 -80.54302978515625 175 -80.54302978515625;
createNode animCurveTA -n "J_elbow_R_rotateY";
	rename -uid "1D21A456-4340-82F0-703F-66941EDB5550";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 31.534517288208008 2 33.664659314629191
		 3 38.0847145227998 4 41.370460892703285 5 41.136499217620511 6 39.147440550327374
		 7 35.116248820713643 8 30.742695770263765 9 29.052267291440447 10 30.08054110521039
		 11 32.139635688999086 12 34.47476102921437 13 41.320992150375204 14 51.567960591121597
		 15 51.184963226318359 16 51.184963226318359 17 51.184963226318359 18 51.184963226318359
		 19 51.184963226318359 20 51.184963226318359 21 51.184963226318359 22 51.184963226318359
		 23 51.184963226318359 24 51.184963226318359 25 51.184963226318359 26 51.184963226318359
		 27 51.184963226318359 28 51.184963226318359 29 51.184963226318359 30 51.184963226318359
		 31 51.184963226318359 32 51.184963226318359 33 51.184963226318359 34 51.184963226318359
		 38 31.534517288208008 39 30.710694932454292 40 30.127621151817095 41 29.674066886901866
		 42 29.279025194485968 43 29.539044571470278 44 31.775194404858237 45 35.585347602273629
		 46 39.647270469430218 47 43.343648986816348 48 49.609679495801281 49 50.747920295092598
		 50 46.534755229268839 51 44.945001718160889 52 40.945190569806414 53 37.188735046386626
		 54 36.202524010846496 55 37.874784836185107 56 33.101280212402344 57 35.343602690638427
		 58 35.719582718440343 59 30.19953819943909 60 26.174065844840765 61 27.800574768124669
		 62 31.571847901610248 63 36.629203006714931 64 42.159033440253964 65 48.471502998216017
		 66 51.184963226318359 67 51.184963226318359 68 51.184963226318359 69 51.184963226318359
		 70 51.184963226318359 71 51.184963226318359 72 51.184963226318359 73 51.184963226318359
		 74 51.184963226318359 75 51.184963226318359 76 51.184963226318359 80 65.149795532226562
		 81 63.333806671852841 82 57.924075748817636 83 44.286183202169447 84 42.204430492712504
		 85 46.337734368934001 86 58.223507022403425 87 63.153296760442302 88 61.877927645230976
		 89 46.47308758603743 90 31.099451671869453 91 26.230672931671162 92 30.378647174222948
		 93 38.823576267231381 94 55.986570037144944 95 63.459027039381915 96 62.560603490038055
		 97 58.969677371638113 98 50.206826160119576 99 48.06126600418613 100 54.508161126886051
		 101 55.213286293801751 102 51.184963226318359 103 65.189917982023715 104 70.669707532370211
		 105 69.944043712810597 106 70.495321162905029 107 70.498151527116093 108 68.040242340532288
		 109 63.325968089265984 110 55.377021597790986 111 51.184963226318359 112 51.184963226318359
		 113 51.184963226318359 114 51.184963226318359 115 51.184963226318359 116 51.184963226318359
		 117 51.184963226318359 118 51.184963226318359 119 51.184963226318359 120 51.184963226318359
		 121 51.184963226318359 122 51.184963226318359 123 51.184963226318359 127 31.534517288208008
		 128 29.078874066508661 129 27.216400873252276 130 25.888711357522187 131 25.044895922054216
		 132 24.631545231895384 133 24.970289188303095 134 27.101734726730598 135 30.440200717981796
		 136 33.465604822976069 137 35.229094029275736 138 35.642856597900391 139 35.642856597900391
		 140 35.642856597900391 141 35.642856597900391 142 35.642856597900391 143 36.223661413737709
		 144 36.390082070395991 145 34.951935428904818 146 33.191223203576357 147 32.821143258578068
		 148 33.88619560871318 149 35.709531416372357 150 37.8942143207423 151 40.414208379132525
		 152 43.207435293233331 153 44.85455322265625 154 47.307810515786365 155 50.586438881900087
		 156 51.184963226318359 157 51.184963226318359 158 51.184963226318359 159 51.184963226318359
		 160 51.184963226318359 161 51.184963226318359 162 51.184963226318359 163 51.184963226318359
		 164 51.184963226318359 165 51.184963226318359 166 51.184963226318359 167 51.184963226318359
		 168 51.184963226318359 169 51.184963226318359 170 51.184963226318359 171 51.184963226318359
		 172 51.184963226318359 173 51.184963226318359 174 51.184963226318359 175 51.184963226318359;
createNode animCurveTA -n "J_elbow_R_rotateZ";
	rename -uid "0A2C6B8F-44FC-30D5-F92D-AEB7F9684665";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 47.497241973876953 2 50.705657213068349
		 3 57.363138424318869 4 62.312123685205904 5 61.959733723512286 6 58.963817082132721
		 7 52.892040382060962 8 46.304600860595848 9 43.758482204033413 10 45.307264733285344
		 11 48.408674208079894 12 51.925831865700061 13 62.060520197323903 14 76.158874648853228
		 15 75.871505737304688 16 75.871505737304688 17 75.871505737304688 18 75.871505737304688
		 19 75.871505737304688 20 75.871505737304688 21 75.871505737304688 22 75.871505737304688
		 23 75.871505737304688 24 75.871505737304688 25 75.871505737304688 26 75.871505737304688
		 27 75.871505737304688 28 75.871505737304688 29 75.871505737304688 30 75.871505737304688
		 31 75.871505737304688 32 75.871505737304688 33 75.871505737304688 34 75.871505737304688
		 38 47.497241973876953 39 46.256400578138773 40 45.378176456918524 41 44.695034484863314
		 42 44.100023434956846 43 44.491664259197009 44 47.859748844406127 45 53.598596473123386
		 46 59.716655618078661 47 65.284138183593669 48 73.569395857382219 49 75.543590421812922
		 50 70.090580362592547 51 67.696097725284091 52 61.671582111657294 53 56.013617477416858
		 54 54.528188410467159 55 57.046942200290729 56 49.857093811035156 57 53.234479024673142
		 58 53.800779432017606 59 45.486498101049165 60 39.42333870058647 61 41.873182692585971
		 62 47.553469428730601 63 55.170848579430675 64 63.499873222306967 65 72.610575109160919
		 66 75.871505737304688 67 75.871505737304688 68 75.871505737304688 69 75.871505737304688
		 70 75.871505737304688 71 75.871505737304688 72 75.871505737304688 73 75.871505737304688
		 74 75.871505737304688 75 75.871505737304688 76 75.871505737304688 80 80.025878906250014
		 81 80.516463867489207 82 79.547243067808949 83 66.703779914184594 84 63.568247027247907
		 85 69.793822172339915 86 79.747722855295393 87 80.565232353599711 88 80.379460895259371
		 89 67.35930025865531 90 46.84194709367798 91 39.508601951599147 92 45.756273028586193
		 93 58.476010012854175 94 76.431495655498239 95 80.482636728131041 96 80.725346786797431
		 97 80.68507761728192 98 74.721083276112978 99 71.689645989969506 100 78.364926363464889
		 101 78.893988416762539 102 75.871505737304688 103 80.015042261824277 104 78.5346876568113
		 105 78.730722288112247 106 78.581799567426941 107 78.581030332811835 108 79.245035175521352
		 109 80.518582971092783 110 78.862501845249554 111 75.871505737304688 112 75.871505737304688
		 113 75.871505737304688 114 75.871505737304688 115 75.871505737304688 116 75.871505737304688
		 117 75.871505737304688 118 75.871505737304688 119 75.871505737304688 120 75.871505737304688
		 121 75.871505737304688 122 75.871505737304688 123 75.871505737304688 127 47.497241973876953
		 128 43.798556220113184 129 40.993299182385741 130 38.993536119266452 131 37.722581928360185
		 132 37.099997141212022 133 37.610211140695874 134 40.820589512416198 135 45.848983379144777
		 136 50.405843647411629 137 53.062007033411334 138 53.685218811035156 139 53.685218811035156
		 140 53.685218811035156 141 53.685218811035156 142 53.685218811035156 143 54.560025554793221
		 144 54.81068850974313 145 52.644553277317328 146 49.992570385563162 147 49.435157754443878
		 148 51.039335685058482 149 53.785642679311763 150 57.076211849373131 151 60.871821085581352
		 152 65.078972785288016 153 67.559860229492188 154 71.254951833653379 155 75.375835376739545
		 156 75.871505737304688 157 75.871505737304688 158 75.871505737304688 159 75.871505737304688
		 160 75.871505737304688 161 75.871505737304688 162 75.871505737304688 163 75.871505737304688
		 164 75.871505737304688 165 75.871505737304688 166 75.871505737304688 167 75.871505737304688
		 168 75.871505737304688 169 75.871505737304688 170 75.871505737304688 171 75.871505737304688
		 172 75.871505737304688 173 75.871505737304688 174 75.871505737304688 175 75.871505737304688;
createNode animCurveTA -n "J_head_rotateX";
	rename -uid "1BD758EB-4548-46DD-8EF8-4AB2FBADFF3C";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -0.11999999731779099 2 -0.11999999731779099
		 3 -0.11999999731779099 4 -0.11999999731779099 5 -0.11999999731779099 6 -0.11999999731779099
		 7 -0.11999999731779099 8 -0.11999999731779099 9 -0.11999999731779099 10 -0.11999999731779099
		 11 -0.11999999731779099 12 -0.028669942573320985 13 1.3397618305769017 14 3.4229653518151175
		 15 4.5199999809265137 16 4.5199999809265137 17 4.5199999809265137 18 4.5199999809265137
		 19 4.5199999809265137 20 4.5199999809265137 21 4.5199999809265137 22 4.5199999809265137
		 23 4.5199999809265137 24 4.5199999809265137 25 4.5199999809265137 26 4.5199999809265137
		 27 4.5199999809265137 28 4.5199999809265137 29 4.5199999809265137 30 4.5199999809265137
		 31 4.5199999809265137 32 4.5199999809265137 33 4.5199999809265137 34 4.5199999809265137
		 38 -0.11999999731779099 39 -0.11999999731779099 40 -0.11999999731779099 41 -0.11999999731779099
		 42 -0.11999999731779099 43 -0.11999999731779099 44 -0.11999999731779099 45 -0.11999999731779099
		 46 -0.11999999731779099 47 0.1990000098943587 48 1.6478899740046491 49 3.546989778477839
		 50 4.5199999809265137 51 4.5199999809265137 52 4.5199999809265137 53 4.5199999809265137
		 54 4.5199999809265137 55 4.5199999809265137 56 4.5199999809265137 57 4.5199999809265137
		 58 4.5199999809265137 59 4.5199999809265137 60 4.5199999809265137 61 4.5199999809265137
		 62 4.5199999809265137 63 4.5199999809265137 64 4.5199999809265137 65 4.5199999809265137
		 66 4.5199999809265137 67 4.5199999809265137 68 4.5199999809265137 69 4.5199999809265137
		 70 4.5199999809265137 71 4.5199999809265137 72 4.5199999809265137 73 4.5199999809265137
		 74 4.5199999809265137 75 4.5199999809265137 76 4.5199999809265137 80 -0.11999999731779099
		 81 -0.11999999731779099 82 -0.11999999731779099 83 -0.11999999731779099 84 -0.11999999731779099
		 85 -0.11999999731779099 86 -0.11999999731779099 87 -0.11999999731779099 88 -0.11999999731779099
		 89 -0.11999999731779099 90 -0.11999999731779099 91 -0.11999999731779099 92 -0.11999999731779099
		 93 -0.11999999731779099 94 -0.11999999731779099 95 -0.11999999731779099 96 0.64787920776774977
		 97 2.3991377000652703 98 3.9269161516285958 99 4.5199999809265137 100 4.5199999809265137
		 101 4.5199999809265137 102 4.5199999809265137 103 4.5199999809265137 104 4.5199999809265137
		 105 4.5199999809265137 106 4.5199999809265137 107 4.5199999809265137 108 4.5199999809265137
		 109 4.5199999809265137 110 4.5199999809265137 111 4.5199999809265137 112 4.5199999809265137
		 113 4.5199999809265137 114 4.5199999809265137 115 4.5199999809265137 116 4.5199999809265137
		 117 4.5199999809265137 118 4.5199999809265137 119 4.5199999809265137 120 4.5199999809265137
		 121 4.5199999809265137 122 4.5199999809265137 123 4.5199999809265137 127 -0.11999999731779099
		 128 -0.11999999731779099 129 -0.11999999731779099 130 -0.11999999731779099 131 -0.11999999731779099
		 132 -0.11999999731779099 133 0.0072149401191810413 134 0.66698796742422617 135 1.8416519948909382
		 136 3.1565428168517391 137 4.1911162662232382 138 4.5199999809265137 139 4.5199999809265137
		 140 4.5199999809265137 141 4.5199999809265137 142 4.5199999809265137 143 4.5199999809265137
		 144 4.5199999809265137 145 4.5199999809265137 146 4.5199999809265137 147 4.5199999809265137
		 148 4.5199999809265137 149 4.5199999809265137 150 4.5199999809265137 151 4.5199999809265137
		 152 4.5199999809265137 153 4.5199999809265137 154 4.5199999809265137 155 4.5199999809265137
		 156 4.5199999809265137 157 4.5199999809265137 158 4.5199999809265137 159 4.5199999809265137
		 160 4.5199999809265137 161 4.5199999809265137 162 4.5199999809265137 163 4.5199999809265137
		 164 4.5199999809265137 165 4.5199999809265137 166 4.5199999809265137 167 4.5199999809265137
		 168 4.5199999809265137 169 4.5199999809265137 170 4.5199999809265137 171 4.5199999809265137
		 172 4.5199999809265137 173 4.5199999809265137 174 4.5199999809265137 175 4.5199999809265137;
createNode animCurveTA -n "J_hipCushion_L_rotateX";
	rename -uid "E8220384-4570-5461-F74B-C6AA82783FEE";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -21.357194900512695 2 -21.357194900512695
		 3 -21.357194900512695 4 -21.357194900512695 5 -23.265230436562717 6 -30.79975049734087
		 7 -41.381098193625917 8 -48.536734619140532 9 -50.185829162597656 10 -50.185829162597656
		 11 -50.185829162597656 12 -49.985406093675223 13 -46.68553136396384 14 -39.664367567996621
		 15 -35.560153961181641 16 -35.560153961181641 17 -35.560153961181641 18 -35.489816467285159
		 19 -34.45352235937122 20 -31.951585858495864 21 -28.269777913352328 22 -24.32264249323903
		 23 -21.303646626115817 24 -20.640087127685547 25 -20.640087127685547 26 -20.640087127685547
		 27 -20.640087127685547 28 -20.640087127685547 29 -20.640087127685547 30 -20.640087127685547
		 31 -20.640087127685547 32 -20.640087127685547 33 -20.640087127685547 34 -20.640087127685547
		 38 -8.3304443359375018 39 -13.182065386279115 40 -24.509652688010014 41 -37.670159530639268
		 42 -47.192177106857528 43 -42.335162635710105 44 -30.335570266026433 45 -18.981036453869002
		 46 -13.960627170677952 47 -13.868177490234345 48 -20.30391863822879 49 -31.941275101466488
		 50 -49.461929321289062 51 -49.461929321289062 52 -49.461929321289062 53 -49.461929321289062
		 54 -48.510718688225111 55 -43.488386609524895 56 -35.560153961181641 57 -30.883693707066971
		 58 -26.438442036051157 59 -22.407852919709789 60 -20.640087127685547 61 -20.640087127685547
		 62 -20.640087127685547 63 -20.640087127685547 64 -20.640087127685547 65 -20.640087127685547
		 66 -20.640087127685547 67 -20.640087127685547 68 -20.640087127685547 69 -20.640087127685547
		 70 -20.640087127685547 71 -20.640087127685547 72 -20.640087127685547 73 -20.640087127685547
		 74 -20.640087127685547 75 -20.640087127685547 76 -20.640087127685547 80 -21.357194900512695
		 81 -26.640683906489823 82 -37.383530980893951 83 -46.823213586612525 84 -50.125364338647763
		 85 -48.047837035694961 86 -42.996696722596717 87 -37.982527471269904 88 -37.017399455672141
		 89 -41.815928782171284 90 -48.035314265260965 91 -50.203313636779782 92 -50.274608792587202
		 93 -48.36702593986184 94 -44.97120093459327 95 -41.875170510408836 96 -40.008617119286377
		 97 -38.62577820164816 98 -37.118232479303096 99 -34.688744222842082 100 -29.989964148195615
		 101 -24.011387248266264 102 -20.640087127685547 103 -25.358268751874363 104 -32.508997592592053
		 105 -35.492521941029288 106 -34.472324998617147 107 -32.015733856001688 108 -28.369523909378213
		 109 -24.428051575518044 110 -21.378440991122734 111 -20.640087127685547 112 -20.640087127685547
		 113 -20.640087127685547 114 -20.640087127685547 115 -20.640087127685547 116 -20.640087127685547
		 117 -20.640087127685547 118 -20.640087127685547 119 -20.640087127685547 120 -20.640087127685547
		 121 -20.640087127685547 122 -20.640087127685547 123 -20.640087127685547 127 -21.357194900512695
		 128 -22.356078060101442 129 -24.875049763057625 130 -28.106470032042335 131 -31.364097823500778
		 132 -34.364774755267007 133 -37.331176254943912 134 -40.842610594665032 135 -44.622725117084734
		 136 -47.789694801602863 137 -49.362055849566751 138 -49.461929321289062 139 -49.461929321289062
		 140 -49.461929321289062 141 -49.461929321289062 142 -49.461929321289062 143 -50.755156555312013
		 144 -50.657305539098388 145 -48.802269919869104 146 -55.954545202605452 147 -58.573127961000097
		 148 -53.807319449833535 149 -51.671117174907586 150 -51.61340478920944 151 -45.123316854090369
		 152 -31.787775407113049 153 -20.640087127685547 154 -25.734209820346479 155 -33.146400399701271
		 156 -35.46277943070244 157 -34.624862236499744 158 -32.603548698078235 159 -29.699381871186947
		 160 -26.255936642277046 161 -23.063030416819554 162 -20.989912879677863 163 -20.640087127685547
		 164 -20.640087127685547 165 -20.640087127685547 166 -20.640087127685547 167 -20.640087127685547
		 168 -20.640087127685547 169 -20.640087127685547 170 -20.640087127685547 171 -20.640087127685547
		 172 -20.640087127685547 173 -20.640087127685547 174 -20.640087127685547 175 -20.640087127685547;
createNode animCurveTA -n "J_hipCushion_L_rotateY";
	rename -uid "68F727B7-4F6B-13B1-4235-EC891D6AC977";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.2812502384185791 2 -2.2812502384185791
		 3 -2.2812502384185791 4 -2.2812502384185791 5 -2.2089526728880231 6 -2.0107163444640448
		 7 -2.9132619054710411 8 -5.8116161994933409 9 -6.9776668548583984 10 -6.9776668548583984
		 11 -6.9776668548583984 12 -6.7449754262456603 13 -3.7825825858754403 14 -2.7989714015637106
		 15 -2.9918766021728516 16 -2.9918766021728516 17 -2.9918766021728516 18 -2.9936212124824526
		 19 -3.0106952855349802 20 -2.9934449071731088 21 -2.865082640946421 22 -2.6358489108387686
		 23 -2.4114015316274022 24 -2.3555829524993896 25 -2.3555829524993896 26 -2.3555829524993896
		 27 -2.3555829524993896 28 -2.3555829524993896 29 -2.3555829524993896 30 -2.3555829524993896
		 31 -2.3555829524993896 32 -2.3555829524993896 33 -2.3555829524993896 34 -2.3555829524993896
		 38 -1.0395710468292236 39 -1.0124423522737862 40 -0.91553600030598237 41 -2.7436347723005929
		 42 -5.9402767984867895 43 -12.356133932892611 44 -14.327327771756204 45 -3.2315246209894117
		 46 10.4555609960059 47 10.983932399749886 48 -3.2768016254343881 49 -14.403289478904968
		 50 -6.9223127365112305 51 -6.9223127365112305 52 -6.9223127365112305 53 -6.9223127365112305
		 54 -6.186411150040156 55 -3.1174509570549915 56 -2.9918766021728516 57 -3.1959902946788841
		 58 -3.0683270571426347 59 -2.6382544283842373 60 -2.3555829524993896 61 -2.3555829524993896
		 62 -2.3555829524993896 63 -2.3555829524993896 64 -2.3555829524993896 65 -2.3555829524993896
		 66 -2.3555829524993896 67 -2.3555829524993896 68 -2.3555829524993896 69 -2.3555829524993896
		 70 -2.3555829524993896 71 -2.3555829524993896 72 -2.3555829524993896 73 -2.3555829524993896
		 74 -2.3555829524993896 75 -2.3555829524993896 76 -2.3555829524993896 80 -2.2812502384185791
		 81 -2.0424497158583113 82 -2.3666698967496251 83 -5.2434091896892712 84 -6.1047502425350082
		 85 -3.8920048011898483 86 -2.8075733476395759 87 -2.7740690629093003 88 -2.8385546319473605
		 89 -2.8423739421951582 90 -4.3633184733041377 91 -6.9091225385665789 92 -5.0555296268759102
		 93 -3.1670998183140746 94 -2.4108561157825346 95 -2.3786629327803239 96 -2.541183267529719
		 97 -2.7212697429671184 98 -2.8855612445554746 99 -2.9936348245930513 100 -2.9429206171915738
		 101 -2.6293993608440638 102 -2.3555829524993896 103 -2.6887179263574801 104 -2.9862434961479569
		 105 -2.9935541074844649 106 -3.010451653725335 107 -2.9950790756175518 108 -2.8693738193166296
		 109 -2.6431570842331005 110 -2.4172945999397735 111 -2.3555829524993896 112 -2.3555829524993896
		 113 -2.3555829524993896 114 -2.3555829524993896 115 -2.3555829524993896 116 -2.3555829524993896
		 117 -2.3555829524993896 118 -2.3555829524993896 119 -2.3555829524993896 120 -2.3555829524993896
		 121 -2.3555829524993896 122 -2.3555829524993896 123 -2.3555829524993896 127 -2.2812502384185791
		 128 -2.4181250891563786 129 -2.704304141243612 130 -2.951847461017012 131 -3.048016075815978
		 132 -2.9824640266337794 133 -2.8266735497203217 134 -2.7475296598551218 135 -3.0586899141465245
		 136 -4.1222377007006816 137 -5.9466213562567525 138 -6.9223127365112305 139 -6.9223127365112305
		 140 -6.9223127365112305 141 -6.9223127365112305 142 -6.9223127365112305 143 -8.9682455820015257
		 144 -15.571735501218605 145 -22.830529202822937 146 -22.002472787083462 147 -20.824998812668863
		 148 -21.774294363435434 149 -18.398551316195672 150 -11.332173912631156 151 -5.5660525597137536
		 152 -2.0775520244149566 153 -2.3555829524993896 154 -2.7106667123592874 155 -3.0015900413114238
		 156 -2.9943972646026391 157 -3.0104102288371051 158 -3.0049119396549302 159 -2.9282475622991719
		 160 -2.7594378754770297 161 -2.5476518857296662 162 -2.3853029295579113 163 -2.3555829524993896
		 164 -2.3555829524993896 165 -2.3555829524993896 166 -2.3555829524993896 167 -2.3555829524993896
		 168 -2.3555829524993896 169 -2.3555829524993896 170 -2.3555829524993896 171 -2.3555829524993896
		 172 -2.3555829524993896 173 -2.3555829524993896 174 -2.3555829524993896 175 -2.3555829524993896;
createNode animCurveTA -n "J_hipCushion_L_rotateZ";
	rename -uid "F28480B3-4AE5-6D53-918C-1F9C114048E0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.1157937049865723 2 4.1157937049865723
		 3 4.1157937049865723 4 4.1157937049865723 5 4.2729828013179691 6 4.0863848663015165
		 7 1.6695406689331036 8 -1.1344121656417463 9 -1.7965234518051145 10 -1.7965234518051145
		 11 -1.7965234518051145 12 -1.456348202801105 13 3.0558480421178031 14 5.943717720138781
		 15 6.210319995880127 16 6.210319995880127 17 6.210319995880127 18 6.194205953598023
		 19 5.9669447313960786 20 5.4937276902936754 21 4.9439147234603755 22 4.4714088655539879
		 23 4.1405027362765274 24 4.0674500465393066 25 4.0674500465393066 26 4.0674500465393066
		 27 4.0674500465393066 28 4.0674500465393066 29 4.0674500465393066 30 4.0674500465393066
		 31 4.0674500465393066 32 4.0674500465393066 33 4.0674500465393066 34 4.0674500465393066
		 38 3.6909615993499756 39 3.8500106537838756 40 2.3135829612283874 41 -1.3149416387080588
		 42 -2.2087589086889903 43 -8.2433094207422339 44 -16.294746539824565 45 -19.520557438338098
		 46 -15.639444683517477 47 -15.092583007812426 48 -18.567407522561492 49 -15.394265171674071
		 50 -1.9224332571029663 51 -1.9224332571029663 52 -1.9224332571029663 53 -1.9224332571029663
		 54 -0.65782546757618432 55 4.7809552299636113 56 6.210319995880127 57 5.5918241240276485
		 58 4.8543339142426074 59 4.2745672958663352 60 4.0674500465393066 61 4.0674500465393066
		 62 4.0674500465393066 63 4.0674500465393066 64 4.0674500465393066 65 4.0674500465393066
		 66 4.0674500465393066 67 4.0674500465393066 68 4.0674500465393066 69 4.0674500465393066
		 70 4.0674500465393066 71 4.0674500465393066 72 4.0674500465393066 73 4.0674500465393066
		 74 4.0674500465393066 75 4.0674500465393066 76 4.0674500465393066 80 4.1157937049865723
		 81 4.3116979701947287 82 2.2780875763848774 83 -1.4453224330658916 84 -0.35270032802010876
		 85 3.3558596566423371 86 5.6396663307596091 87 6.3003174221515659 88 6.2533840316319163
		 89 5.4776347883057479 90 2.0311977427328567 91 -1.6780317783355521 92 1.627927331635898
		 93 5.373503734479435 94 7.1413511777443421 95 7.432841827317767 96 7.2320618395558096
		 97 6.9501744465458941 98 6.5801513650664738 99 6.0434347307276521 100 5.2123327347393191
		 101 4.4344769500834555 102 4.0674500465393066 103 4.6023882949425383 104 5.6154648133771987
		 105 6.1948257669563178 106 5.9709903684513854 107 5.5041915682667799 108 4.957615116804635
		 109 4.4830450322287492 110 4.1486489024697546 111 4.0674500465393066 112 4.0674500465393066
		 113 4.0674500465393066 114 4.0674500465393066 115 4.0674500465393066 116 4.0674500465393066
		 117 4.0674500465393066 118 4.0674500465393066 119 4.0674500465393066 120 4.0674500465393066
		 121 4.0674500465393066 122 4.0674500465393066 123 4.0674500465393066 127 4.1157937049865723
		 128 4.2283083418194076 129 4.5425317369271871 130 5.0154420024095661 131 5.5594520981754005
		 132 6.0420486897574746 133 6.2843194687113062 134 6.0316447285892316 135 4.8813574519292056
		 136 2.5499788295543113 137 -0.50945382947880047 138 -1.9224332571029663 139 -1.9224332571029663
		 140 -1.9224332571029663 141 -1.9224332571029663 142 -1.9224332571029663 143 -3.0951447319899175
		 144 -5.2679581617044668 145 -4.7792645916887677 146 -0.93996544726265996 147 -0.029529700342504458
		 148 -2.5866679970162405 149 -4.4645103557632888 150 -3.5530259841688685 151 -0.36997589185910207
		 152 3.7399140636105965 153 4.0674500465393066 154 4.6472820237262376 155 5.720594330225695
		 156 6.187892386468091 157 6.0014564912120409 158 5.6074018502602412 159 5.1378828419157019
		 160 4.6920001101980464 161 4.3323334371557092 162 4.1060521036751423 163 4.0674500465393066
		 164 4.0674500465393066 165 4.0674500465393066 166 4.0674500465393066 167 4.0674500465393066
		 168 4.0674500465393066 169 4.0674500465393066 170 4.0674500465393066 171 4.0674500465393066
		 172 4.0674500465393066 173 4.0674500465393066 174 4.0674500465393066 175 4.0674500465393066;
createNode animCurveTA -n "J_hipCushion_R_rotateX";
	rename -uid "CB715739-451D-4F43-6864-57B35CA43CC1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -8.3304443359375018 2 -15.141017950096952
		 3 -27.503645088366401 4 -34.940754426258813 5 -36.037992982479985 6 -34.441174412965843
		 7 -30.500648321111239 8 -26.552943222045965 9 -27.712276666604652 10 -34.952348549778044
		 11 -40.572051275749629 12 -41.586468628425983 13 -41.377281347751612 14 -41.05878838284162
		 15 -40.891044616699219 16 -44.184346354134384 17 -48.924952269106527 18 -49.071531112670911
		 19 -45.665494230864077 20 -40.562292727334153 21 -33.539297113747949 22 -26.73355981317177
		 23 -21.747853541050098 24 -20.640087127685547 25 -20.640087127685547 26 -20.640087127685547
		 27 -20.640087127685547 28 -20.640087127685547 29 -20.640087127685547 30 -20.640087127685547
		 31 -20.640087127685547 32 -20.640087127685547 33 -20.640087127685547 34 -20.640087127685547
		 38 -8.3304443359375018 39 -12.091412999499422 40 -20.253303855464448 41 -28.068815574645797
		 42 -33.624447938283488 43 -39.773793771231553 44 -48.960599024493433 45 -58.900270506152417
		 46 -63.23082019991628 47 -56.78629516601579 48 -47.629945812994499 49 -48.652061276562165
		 50 -49.456536989938776 51 -47.379849153382317 52 -44.532634213038953 53 -41.977469787597592
		 54 -40.891044616699219 55 -40.891044616699219 56 -40.891044616699219 57 -40.3484440269632
		 58 -39.031636709355922 59 -37.23515656086856 60 -35.321614970242841 61 -32.958765029362389
		 62 -29.826836689232195 63 -26.251119914534314 64 -22.973862502222271 65 -21.018989662917264
		 66 -20.640087127685547 67 -20.640087127685547 68 -20.640087127685547 69 -20.640087127685547
		 70 -20.640087127685547 71 -20.640087127685547 72 -20.640087127685547 73 -20.640087127685547
		 74 -20.640087127685547 75 -20.640087127685547 76 -20.640087127685547 80 -8.3304443359375018
		 81 -16.42149529813349 82 -31.259890992982459 83 -40.148384061102924 84 -41.371303404866445
		 85 -37.647236555083374 86 -25.128722609703345 87 -9.6138028103965549 88 -5.9689206728519748
		 89 -18.746590880316532 90 -37.543122107999906 91 -50.392938041687046 92 -55.272529991506723
		 93 -58.663938400257287 94 -60.566412611341839 95 -61.116485958537275 96 -51.633678592954524
		 97 -46.491910222030818 98 -46.326886409175579 99 -48.590386167188868 100 -43.980796461040647
		 101 -38.490224569865596 102 -35.560153961181641 103 -40.116196799823314 104 -47.490507336623153
		 105 -48.524316549957902 106 -37.76712257007167 107 -34.140441852151973 108 -25.060573109527024
		 109 -15.769971683197422 110 -9.1903411644965445 111 -7.6132578849792472 112 -7.6132578849792472
		 113 -7.6132578849792472 114 -7.6132578849792472 115 -7.6132578849792472 116 -7.6132578849792472
		 117 -7.6132578849792472 118 -7.6132578849792472 119 -7.6132578849792472 120 -7.6132578849792472
		 121 -7.6132578849792472 122 -7.6132578849792472 123 -7.6132578849792472 127 -8.3304443359375018
		 128 -11.480510524155997 129 -19.07045185258794 130 -27.869223113599162 131 -34.753206693394858
		 132 -39.097958868136956 133 -43.284989455865329 134 -49.053275882227751 135 -55.734102413444745
		 136 -61.80892376613582 137 -64.700938910513557 138 -58.220303783598858 139 -49.548775580951144
		 140 -44.645110137939362 141 -48.467287877736595 142 -49.478221869838478 143 -48.230120505469195
		 144 -46.617459133161042 145 -44.452772107095122 146 -42.128436840689943 147 -40.09296402611389
		 148 -38.349743155664349 149 -36.875024892636716 150 -35.911586015423964 151 -36.146998379091102
		 152 -38.170075980488171 153 -40.891044616699219 154 -45.89142696090277 155 -49.8661374237684
		 156 -48.793646007310841 157 -45.848418500661737 158 -41.769413671534124 159 -36.108331812685023
		 160 -29.949669975820939 161 -24.633525924621868 162 -21.223407102182623 163 -20.640087127685547
		 164 -20.640087127685547 165 -20.640087127685547 166 -20.640087127685547 167 -20.640087127685547
		 168 -20.640087127685547 169 -20.640087127685547 170 -20.640087127685547 171 -20.640087127685547
		 172 -20.640087127685547 173 -20.640087127685547 174 -20.640087127685547 175 -20.640087127685547;
createNode animCurveTA -n "J_hipCushion_R_rotateY";
	rename -uid "39A853C4-492D-A37A-3BF2-09A863F8B9E1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.0395710468292236 2 1.757504401038297
		 3 2.7703043893168298 4 2.9910475161726331 5 2.8570954455671465 6 2.6464404750402575
		 7 1.8118277500440223 8 0.67514134597780417 9 0.83856919868752056 10 2.190556970022278
		 11 2.5518533427800461 12 2.3886665395869286 13 2.4280859445631529 14 2.487897036642444
		 15 2.5192787647247314 16 2.6418186647758364 17 4.1507085023607715 18 6.9575328359603867
		 19 5.8967801163111986 20 3.0204202926379877 21 1.8684368709225017 22 1.9868239485872372
		 23 2.2875432742087849 24 2.3555829524993896 25 2.3555829524993896 26 2.3555829524993896
		 27 2.3555829524993896 28 2.3555829524993896 29 2.3555829524993896 30 2.3555829524993896
		 31 2.3555829524993896 32 2.3555829524993896 33 2.3555829524993896 34 2.3555829524993896
		 38 1.0395710468292236 39 1.6241282105748966 40 2.6127808101979957 41 3.1543255996704103
		 42 3.052136660257962 43 2.8084527676089222 44 3.4647914271808533 45 7.1573019366624351
		 46 14.542391362200455 47 22.043648757934495 48 23.173721847719218 49 15.098461471037465
		 50 6.9136169337433753 51 3.9278261143506827 52 2.769495539895543 53 2.5151142311096195
		 54 2.5192787647247314 55 2.5192787647247314 56 2.5192787647247314 57 2.5828117399073833
		 58 2.7244482028687145 59 2.886411015330534 60 2.9980258754550615 61 3.0296158135423861
		 62 2.9703553437485186 63 2.7900553220081803 64 2.5595087092810833 65 2.3910631615105915
		 66 2.3555829524993896 67 2.3555829524993896 68 2.3555829524993896 69 2.3555829524993896
		 70 2.3555829524993896 71 2.3555829524993896 72 2.3555829524993896 73 2.3555829524993896
		 74 2.3555829524993896 75 2.3555829524993896 76 2.3555829524993896 80 1.0395710468292236
		 81 1.7425781109696814 82 2.7930844389881457 83 2.7596786649251577 84 2.5996557744295274
		 85 3.2149380719055434 86 2.2982607229566008 87 1.1714926122585179 88 0.72807545306336841
		 89 0.27262877988504397 90 3.550471286285136 91 7.1248606204986826 92 10.944475516406863
		 93 15.136866675124407 94 18.439295268897368 95 19.99806665874257 96 24.376837745718454
		 97 22.063502916267904 98 15.270404274190533 99 6.2166913884667148 100 3.2464162481186096
		 101 2.8064681746562345 102 2.9918766021728516 103 2.8315376874780176 104 3.851928146820732
		 105 7.3073152361719451 106 9.5414232133116208 107 2.4597730997329852 108 0.087462142513732896
		 109 0.58248291500094018 110 1.0478697188318145 111 1.1083992719650269 112 1.1083992719650269
		 113 1.1083992719650269 114 1.1083992719650269 115 1.1083992719650269 116 1.1083992719650269
		 117 1.1083992719650269 118 1.1083992719650269 119 1.1083992719650269 120 1.1083992719650269
		 121 1.1083992719650269 122 1.1083992719650269 123 1.1083992719650269 127 1.0395710468292236
		 128 1.4535870574219911 129 2.2508613518424041 130 2.946746655917996 131 3.0560418802995284
		 132 2.6635682039757649 133 2.3403637523817373 134 2.4659896801993866 135 3.6738842465669794
		 136 6.8208103962112601 137 12.451639394991174 138 21.148317483708738 139 24.197990567343574
		 140 22.03841604614253 141 13.553765233876161 142 7.104644020038303 143 4.4964463504212313
		 144 3.165213056014871 145 2.5921288647570555 146 2.4804820086654948 147 2.5922698378199907
		 148 2.7570759185351861 149 2.8929267692222274 150 2.9685786894225337 151 2.9469368272187504
		 152 2.7821580264057402 153 2.5192787647247314 154 2.7089623999224313 155 4.6117714473346174
		 156 7.0650237626471757 157 6.2437814748882614 158 3.5424920464356977 159 1.9993739375451784
		 160 1.8326626650396041 161 2.1002811476770664 162 2.3189915661945624 163 2.3555829524993896
		 164 2.3555829524993896 165 2.3555829524993896 166 2.3555829524993896 167 2.3555829524993896
		 168 2.3555829524993896 169 2.3555829524993896 170 2.3555829524993896 171 2.3555829524993896
		 172 2.3555829524993896 173 2.3555829524993896 174 2.3555829524993896 175 2.3555829524993896;
createNode animCurveTA -n "J_hipCushion_R_rotateZ";
	rename -uid "9B59987B-4BBB-3C36-27BF-F28815592309";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -3.6909615993499756 2 -3.763340505950306
		 3 -4.2835140734662147 4 -5.7900438366676479 5 -6.1085058299493591 6 -5.2749935979502869
		 7 -4.0820265980212946 8 -3.6311405639648457 9 -3.6065288000432205 10 -4.5611378991997285
		 11 -6.6786430859241488 12 -7.436291329026222 13 -7.4178041881067402 14 -7.389370947803771
		 15 -7.374230384826661 16 -6.7985991958774568 17 -3.4174427445907591 18 2.2735314366817354
		 19 3.3867735308177815 20 0.35966718419962845 21 -2.882771431755303 22 -4.1941477294718359
		 23 -4.1829703415737809 24 -4.0674500465393066 25 -4.0674500465393066 26 -4.0674500465393066
		 27 -4.0674500465393066 28 -4.0674500465393066 29 -4.0674500465393066 30 -4.0674500465393066
		 31 -4.0674500465393066 32 -4.0674500465393066 33 -4.0674500465393066 34 -4.0674500465393066
		 38 -3.6909615993499756 39 -3.7059065019498472 40 -3.9974583070217213 41 -4.9457123565673458
		 42 -5.9171892641385675 43 -6.2203750174637511 44 -5.1608269471708992 45 -2.9099960062972388
		 46 -2.0268717562086929 47 0.360551462173402 48 5.30596964977802 49 6.7474952258930001
		 50 1.908764380490835 51 -2.9519228981120564 52 -6.132900264675067 53 -7.2185950279235929
		 54 -7.374230384826661 55 -7.374230384826661 56 -7.374230384826661 57 -7.2514275267614714
		 58 -6.9581680375296919 59 -6.5688469462917629 60 -6.1604489034454719 61 -5.6903714049933134
		 62 -5.164873759650054 63 -4.6934423510195238 64 -4.31939162021086 65 -4.1082459429849134
		 66 -4.0674500465393066 67 -4.0674500465393066 68 -4.0674500465393066 69 -4.0674500465393066
		 70 -4.0674500465393066 71 -4.0674500465393066 72 -4.0674500465393066 73 -4.0674500465393066
		 74 -4.0674500465393066 75 -4.0674500465393066 76 -4.0674500465393066 80 -3.6909615993499756
		 81 -3.7717246252979599 82 -4.2445791863480817 83 -6.6286907431422213 84 -7.1062463602760433
		 85 -4.7530507022335584 86 -2.4520023696291924 87 -3.583080921574509 88 -3.8484365630236068
		 89 -1.557395906409712 90 3.7305744645065833 91 1.8039957106113444 92 1.859987136866162
		 93 1.1330414162600659 94 -0.26479448145206125 95 -1.1261377804537791 96 2.1176863461437585
		 97 6.5182483291342317 98 7.5074548616535122 99 0.85148143428967016 100 -3.9367010380022891
		 101 -6.0225667308909578 102 -6.210319995880127 103 -5.9260243914321826 104 -3.3629539663036692
		 105 2.9521329513611616 106 11.807412928879408 107 6.501770342668534 108 -0.66374056675974402
		 109 -3.5504276158517576 110 -3.80485821937339 111 -3.6691584587097168 112 -3.6691584587097168
		 113 -3.6691584587097168 114 -3.6691584587097168 115 -3.6691584587097168 116 -3.6691584587097168
		 117 -3.6691584587097168 118 -3.6691584587097168 119 -3.6691584587097168 120 -3.6691584587097168
		 121 -3.6691584587097168 122 -3.6691584587097168 123 -3.6691584587097168 127 -3.6909615993499756
		 128 -3.7434260282370486 129 -3.8500133914951782 130 -4.4981284972558795 131 -5.8892074462498298
		 132 -7.0092435726576001 133 -7.4805800039711441 134 -7.3277722969055281 135 -6.4082836154754723
		 136 -4.9812313446829233 137 -3.4254044296079558 138 -0.11393857863577737 139 3.4989820439900696
		 140 7.5463086700440183 141 6.2684001211166542 142 2.0652546212841734 143 -1.839627423358799
		 144 -5.0909137655299164 145 -6.8166893165245428 146 -7.3488178195259994 147 -7.2456453032351895
		 148 -6.9101878839816422 149 -6.5525229520201718 150 -6.3033105306911263 151 -6.3514985714226535
		 152 -6.8200447434823595 153 -7.374230384826661 154 -6.6674148999497973 155 -2.6676572448103362
		 156 2.6237227779035712 157 3.8728385402971859 158 1.2777216693031346 159 -1.8946849027597947
		 160 -3.7908191826219673 161 -4.2867292358224489 162 -4.1329245615281236 163 -4.0674500465393066
		 164 -4.0674500465393066 165 -4.0674500465393066 166 -4.0674500465393066 167 -4.0674500465393066
		 168 -4.0674500465393066 169 -4.0674500465393066 170 -4.0674500465393066 171 -4.0674500465393066
		 172 -4.0674500465393066 173 -4.0674500465393066 174 -4.0674500465393066 175 -4.0674500465393066;
createNode animCurveTA -n "J_hip_L_rotateX";
	rename -uid "BC43EC46-4685-1A3F-533E-69942ABDE8B4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -42.843597412109375 2 -42.843597412109375
		 3 -42.843597412109375 4 -42.843597412109375 5 -46.646695174325963 6 -61.673123711687609
		 7 -82.919249822609885 8 -97.668160217284964 9 -101.22351837158203 10 -101.22351837158203
		 11 -101.22351837158203 12 -100.77748761001891 13 -93.606310346330417 14 -79.403356963799993
		 15 -71.242561340332031 16 -71.242561340332031 17 -71.242561340332031 18 -71.103091140747082
		 19 -69.046107669421687 20 -64.065283633545135 21 -56.710133905903966 22 -48.804872938070098
		 23 -42.7500559683563 24 -41.418380737304688 25 -41.418380737304688 26 -41.418380737304688
		 27 -41.418380737304688 28 -41.418380737304688 29 -41.418380737304688 30 -41.418380737304688
		 31 -41.418380737304688 32 -41.418380737304688 33 -41.418380737304688 34 -41.418380737304688
		 38 -16.712760925292969 39 -26.404603763061345 40 -49.033365977377727 41 -75.459873962401574
		 42 -94.959071640015125 43 -85.931095986339045 44 -59.634862523163783 45 -36.127633179124381
		 46 -30.760656106971577 47 -30.740180892944323 48 -39.284894630387477 49 -63.63312260903988
		 50 -99.7479248046875 51 -99.7479248046875 52 -99.7479248046875 53 -99.7479248046875
		 54 -97.709963047390573 55 -87.10269387498154 56 -71.242561340332031 57 -61.962014317019118
		 58 -53.081278073706251 59 -44.980794570932311 60 -41.418380737304688 61 -41.418380737304688
		 62 -41.418380737304688 63 -41.418380737304688 64 -41.418380737304688 65 -41.418380737304688
		 66 -41.418380737304688 67 -41.418380737304688 68 -41.418380737304688 69 -41.418380737304688
		 70 -41.418380737304688 71 -41.418380737304688 72 -41.418380737304688 73 -41.418380737304688
		 74 -41.418380737304688 75 -41.418380737304688 76 -41.418380737304688 80 -42.843597412109375
		 81 -53.370567677805063 82 -74.874084214279449 83 -94.117112190220425 84 -100.9223656967838
		 85 -96.341127794330745 86 -86.056311255620543 87 -76.036773911301026 88 -74.124151603208773
		 89 -83.712686210301754 90 -96.404686037034551 91 -101.2440715789795 92 -101.00253405379276
		 93 -96.813592184429879 94 -89.878975918909148 95 -83.693314733281454 96 -80.005448745870353
		 97 -77.28691763196673 98 -74.320047891811512 99 -69.509150117601621 100 -60.148624026970367
		 101 -48.182608535176136 102 -41.418380737304688 103 -50.8776156373318 104 -65.172232607183275
		 105 -71.108455747049661 106 -69.08344626379008 107 -64.193287649766134 108 -56.909591709461338
		 109 -49.016202663953742 110 -42.900109285601204 111 -41.418380737304688 112 -41.418380737304688
		 113 -41.418380737304688 114 -41.418380737304688 115 -41.418380737304688 116 -41.418380737304688
		 117 -41.418380737304688 118 -41.418380737304688 119 -41.418380737304688 120 -41.418380737304688
		 121 -41.418380737304688 122 -41.418380737304688 123 -41.418380737304688 127 -42.843597412109375
		 128 -44.853241251945406 129 -49.915934056089277 130 -56.395148251713429 131 -62.900366329712405
		 132 -68.863548340083696 133 -74.746650936635959 134 -81.742098403203897 135 -89.353266195754216
		 136 -95.868263880320583 137 -99.347277450561506 138 -99.7479248046875 139 -99.7479248046875
		 140 -99.7479248046875 141 -99.7479248046875 142 -99.7479248046875 143 -102.9853583564758
		 144 -106.25770273220272 145 -108.22435740985367 146 -122.16438599740225 147 -126.15791654386372
		 148 -117.56363980248524 149 -110.55918392183344 150 -105.87700834322969 151 -90.86168241741106
		 152 -63.655721440613398 153 -41.418380737304688 154 -51.630567378037064 155 -66.44389609959039
		 156 -71.049504106427563 157 -69.386841762383682 158 -65.364949246961302 159 -59.56923603099218
		 160 -52.679021979611036 161 -46.279421095312955 162 -42.120469275487537 163 -41.418380737304688
		 164 -41.418380737304688 165 -41.418380737304688 166 -41.418380737304688 167 -41.418380737304688
		 168 -41.418380737304688 169 -41.418380737304688 170 -41.418380737304688 171 -41.418380737304688
		 172 -41.418380737304688 173 -41.418380737304688 174 -41.418380737304688 175 -41.418380737304688;
createNode animCurveTA -n "J_hip_L_rotateY";
	rename -uid "B75B3E31-402A-E1EE-7029-B1B4ADE4F16F";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.901317834854126 2 -2.901317834854126
		 3 -2.901317834854126 4 -2.901317834854126 5 -2.542149527081516 6 -1.6496770342280049
		 7 -3.9926279367580646 8 -10.482953727722034 9 -12.794677734375 10 -12.794677734375
		 11 -12.794677734375 12 -12.169765056945709 13 -4.1646247070579587 14 -1.1554236170704215
		 15 -1.8039288520812991 16 -1.8039288520812991 17 -1.8039288520812991 18 -1.8247000296115869
		 19 -2.1063374282872709 20 -2.6134501703086559 21 -3.0348345755931616 22 -3.1855138659155897
		 23 -3.1473599999737618 24 -3.1203098297119141 25 -3.1203098297119141 26 -3.1203098297119141
		 27 -3.1203098297119141 28 -3.1203098297119141 29 -3.1203098297119141 30 -3.1203098297119141
		 31 -3.1203098297119141 32 -3.1203098297119141 33 -3.1203098297119141 34 -3.1203098297119141
		 38 -1.5315380096435547 39 -1.1254927132862553 40 -0.8424789968363483 41 -5.678127183913932
		 42 -11.54388996283223 43 -26.742447543202172 44 -34.583448790634705 45 -12.377006653452897
		 46 16.388819791546787 47 17.581003341675085 48 -12.520023194510316 49 -34.414617230541147
		 50 -12.853870391845703 51 -12.853870391845703 52 -12.853870391845703 53 -12.853870391845703
		 54 -10.772723279157953 55 -2.1014591386877686 56 -1.8039288520812991 57 -3.0504126757785093
		 58 -3.6342940963733823 59 -3.436301236541889 60 -3.1203098297119141 61 -3.1203098297119141
		 62 -3.1203098297119141 63 -3.1203098297119141 64 -3.1203098297119141 65 -3.1203098297119141
		 66 -3.1203098297119141 67 -3.1203098297119141 68 -3.1203098297119141 69 -3.1203098297119141
		 70 -3.1203098297119141 71 -3.1203098297119141 72 -3.1203098297119141 73 -3.1203098297119141
		 74 -3.1203098297119141 75 -3.1203098297119141 76 -3.1203098297119141 80 -2.901317834854126
		 81 -1.9421178408670075 82 -2.8894347281192827 83 -9.847532522876973 84 -10.265036439840657
		 85 -3.9961664294927708 86 -1.018471790086491 87 -1.0757720888329947 88 -1.3335102120244227
		 89 -1.3238065503881475 90 -5.7727560233199915 91 -12.590285682678189 92 -7.0195660498753414
		 93 -1.2570997200167093 94 0.927001532144617 95 0.81338341582741558 96 0.16656937561208859
		 97 -0.50152910687916741 98 -1.2054747614115355 99 -1.9973056016487378 100 -2.8605997193092669
		 101 -3.2159927478716477 102 -3.1203098297119141 103 -3.1223445035596242 104 -2.4649439652821439
		 105 -1.8239010833834839 106 -2.1014143465555208 107 -2.6041355254963334 108 -3.0260838310210678
		 109 -3.1852831624373286 110 -3.1492884919055473 111 -3.1203098297119141 112 -3.1203098297119141
		 113 -3.1203098297119141 114 -3.1203098297119141 115 -3.1203098297119141 116 -3.1203098297119141
		 117 -3.1203098297119141 118 -3.1203098297119141 119 -3.1203098297119141 120 -3.1203098297119141
		 121 -3.1203098297119141 122 -3.1203098297119141 123 -3.1203098297119141 127 -2.901317834854126
		 128 -3.0398468239988543 129 -3.2382951763003645 130 -3.1808886334518047 131 -2.743703727045907
		 132 -2.0222165913943879 133 -1.2564638151509762 134 -0.88135413063140122 135 -1.8084158319928871
		 136 -4.9957485451270225 137 -10.184895039662999 138 -12.853870391845703 139 -12.853870391845703
		 140 -12.853870391845703 141 -12.853870391845703 142 -12.853870391845703 143 -16.962507370540028
		 144 -29.180722562674191 145 -40.082676409380738 146 -33.625715796847878 147 -30.398586781992812
		 148 -35.32687755441659 149 -32.577087835168456 150 -20.914033711003071 151 -9.7526937449989628
		 152 -1.8844909206155565 153 -3.1203098297119141 154 -3.1083610233812617 155 -2.369883158697542
		 156 -1.8329774244886854 157 -2.0670278007104397 158 -2.5027277236898087 159 -2.9149364389631218
		 160 -3.1483171080772547 161 -3.1857711235175334 162 -3.1353840780850173 163 -3.1203098297119141
		 164 -3.1203098297119141 165 -3.1203098297119141 166 -3.1203098297119141 167 -3.1203098297119141
		 168 -3.1203098297119141 169 -3.1203098297119141 170 -3.1203098297119141 171 -3.1203098297119141
		 172 -3.1203098297119141 173 -3.1203098297119141 174 -3.1203098297119141 175 -3.1203098297119141;
createNode animCurveTA -n "J_hip_L_rotateZ";
	rename -uid "8EB56C92-410B-32B1-981A-21A0FE8DF1C1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 8.784327507019043 2 8.784327507019043
		 3 8.784327507019043 4 8.784327507019043 5 9.069579206452083 6 8.6221603439535706
		 7 4.8900622275433552 8 2.5533484363555932 9 2.5194993019104004 10 2.5194993019104004
		 11 2.5194993019104004 12 2.8897212624368178 13 7.9523431315593927 14 12.304252955193416
		 15 13.004114151000977 16 13.004114151000977 17 13.004114151000977 18 12.977324110031129
		 19 12.592420215239343 20 11.742259771718054 21 10.65975898514842 22 9.6371560128955522
		 23 8.8796696066856811 24 8.7094650268554688 25 8.7094650268554688 26 8.7094650268554688
		 27 8.7094650268554688 28 8.7094650268554688 29 8.7094650268554688 30 8.7094650268554688
		 31 8.7094650268554688 32 8.7094650268554688 33 8.7094650268554688 34 8.7094650268554688
		 38 7.4946117401123056 39 7.82874985668367 40 4.8521052258069393 41 -0.56781131684781272
		 42 0.72299046041085258 43 -6.7776949284609636 44 -23.847028939551684 45 -37.198909607038352
		 46 -33.944184651217697 47 -33.105970001220605 48 -34.968366601087773 49 -21.140179124857326
		 50 2.1919572353363042 51 2.1919572353363042 52 2.1919572353363042 53 2.1919572353363042
		 54 3.7199348229610121 55 10.409339276883133 56 13.004114151000977 57 12.032762020060751
		 58 10.573157201024081 59 9.2396237297811847 60 8.7094650268554688 61 8.7094650268554688
		 62 8.7094650268554688 63 8.7094650268554688 64 8.7094650268554688 65 8.7094650268554688
		 66 8.7094650268554688 67 8.7094650268554688 68 8.7094650268554688 69 8.7094650268554688
		 70 8.7094650268554688 71 8.7094650268554688 72 8.7094650268554688 73 8.7094650268554688
		 74 8.7094650268554688 75 8.7094650268554688 76 8.7094650268554688 80 8.784327507019043
		 81 9.086377998918806 82 5.6200081521344938 83 1.4660061734250509 84 4.1837450858296679
		 85 8.5498708036679201 86 11.693525559482506 87 12.973002643195949 88 12.953758399662529
		 89 11.473297347591785 90 6.7053668875677319 91 2.6594054698944314 92 6.6073243326640103
		 93 11.337511764577574 94 13.903597602368256 95 14.552695994901413 96 14.403050314179902
		 97 14.076207572221753 98 13.566022788514095 99 12.709920184677143 100 11.195615799617658
		 101 9.5611376938365655 102 8.7094650268554688 103 9.9131011852926409 104 11.950904185833616
		 105 12.978354566881851 106 12.599328833128716 107 11.762183130688816 108 10.687649616987121
		 109 9.6634770169712407 110 8.8985158193111502 111 8.7094650268554688 112 8.7094650268554688
		 113 8.7094650268554688 114 8.7094650268554688 115 8.7094650268554688 116 8.7094650268554688
		 117 8.7094650268554688 118 8.7094650268554688 119 8.7094650268554688 120 8.7094650268554688
		 121 8.7094650268554688 122 8.7094650268554688 123 8.7094650268554688 127 8.784327507019043
		 128 9.0638071249504346 129 9.8075469266334725 130 10.8358698834428 131 11.895627943731125
		 132 12.7119825958054 133 12.992250927954304 134 12.393353161948093 135 10.519246981021222
		 136 7.3452853579353024 137 3.7360414977675949 138 2.1919572353363042 139 2.1919572353363042
		 140 2.1919572353363042 141 2.1919572353363042 142 2.1919572353363042 143 2.1610399209431175
		 144 4.9293448601637317 145 13.464142558960788 146 20.233328955100486 147 20.515610195618986
		 148 16.960373421990234 149 9.7008563819716915 150 3.8314941465158801 151 3.7646976884839685
		 152 7.9970808767745378 153 8.7094650268554688 154 10.010383766021784 155 12.15000694062114
		 156 12.96691503097979 157 12.653034419633078 158 11.953078205816608 159 11.056589051675632
		 160 10.126300765709825 161 9.3221582154291127 162 8.7994839576977473 163 8.7094650268554688
		 164 8.7094650268554688 165 8.7094650268554688 166 8.7094650268554688 167 8.7094650268554688
		 168 8.7094650268554688 169 8.7094650268554688 170 8.7094650268554688 171 8.7094650268554688
		 172 8.7094650268554688 173 8.7094650268554688 174 8.7094650268554688 175 8.7094650268554688;
createNode animCurveTA -n "J_hip_R_rotateX";
	rename -uid "EC0CEF98-4706-EEF9-0966-CAAE25F815CB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -16.712760925292969 2 -30.375892267395933
		 3 -55.166216710908671 4 -70.01709875560303 5 -72.179132360325369 6 -68.988954341752333
		 7 -61.05827735778599 8 -53.095391510009897 9 -55.422875563524016 10 -69.974272367438644
		 11 -81.152821654365241 12 -83.119226908761618 13 -82.708193562780082 14 -82.082496751902056
		 15 -81.753013610839844 16 -88.354228443340702 17 -98.123570213006545 18 -98.954972656250021
		 19 -91.825804546765099 20 -81.260875438670709 21 -67.141436638083036 22 -53.551088595537792
		 23 -43.624845147944363 24 -41.418380737304688 25 -41.418380737304688 26 -41.418380737304688
		 27 -41.418380737304688 28 -41.418380737304688 29 -41.418380737304688 30 -41.418380737304688
		 31 -41.418380737304688 32 -41.418380737304688 33 -41.418380737304688 34 -41.418380737304688
		 38 -16.712760925292969 39 -24.271063436989902 40 -40.670907352972762 41 -56.344000549316014
		 42 -67.399517163594965 43 -79.613463065783776 44 -98.044957931479146 45 -118.66172475760476
		 46 -130.65693917003944 47 -123.85051666259793 48 -106.10346000848597 49 -101.55642249144337
		 50 -99.735483094442756 51 -95.01288557193692 52 -89.093186905400501 53 -83.923721618652209
		 54 -81.753013610839844 55 -81.753013610839844 56 -81.753013610839844 57 -80.686291918469038
		 58 -78.095090959899153 59 -74.553594869107485 60 -70.769307221743418 61 -66.074780811543604
		 62 -59.828819935286191 63 -52.672959132243513 64 -46.102592603625311 65 -42.179151025548215
		 66 -41.418380737304688 67 -41.418380737304688 68 -41.418380737304688 69 -41.418380737304688
		 70 -41.418380737304688 71 -41.418380737304688 72 -41.418380737304688 73 -41.418380737304688
		 74 -41.418380737304688 75 -41.418380737304688 76 -41.418380737304688 80 -16.712760925292969
		 81 -32.932816956251003 82 -62.66385776134981 83 -80.336067115692785 84 -82.731823482228009
		 85 -75.444540029714091 86 -50.368769284697841 87 -19.285326502420642 88 -11.974479044764243
		 89 -37.49728396505563 90 -75.16366645641763 91 -101.68872795104988 92 -112.92160859862477
		 93 -122.01394582841533 94 -128.05022768980479 95 -130.3130314767993 96 -116.07346577002119
		 97 -102.57046716326755 98 -96.669701791425894 99 -97.876930739759544 100 -88.119766185332679
		 101 -77.061834169115258 102 -71.242561340332031 103 -80.309081837712711 104 -95.219314994280325
		 105 -97.878484674716248 106 -75.33068963949971 107 -68.031185296945893 108 -50.109662324829181
		 109 -31.547250244309581 110 -18.432158994619666 111 -15.284421920776367 112 -15.284421920776367
		 113 -15.284421920776367 114 -15.284421920776367 115 -15.284421920776367 116 -15.284421920776367
		 117 -15.284421920776367 118 -15.284421920776367 119 -15.284421920776367 120 -15.284421920776367
		 121 -15.284421920776367 122 -15.284421920776367 123 -15.284421920776367 127 -16.712760925292969
		 128 -23.037398282410859 129 -38.270352041923111 130 -55.920090032499431 131 -69.649547428371562
		 132 -78.217238570394841 133 -86.494885913384962 134 -98.007749826443984 135 -111.5068230278728
		 136 -124.25458272988379 137 -132.15560617466366 138 -125.80507936125778 139 -111.49180386407032
		 140 -98.232125305175515 141 -100.29689917559868 142 -99.838203842299279 143 -96.812524016244083
		 144 -93.335532869020838 145 -88.882683300375106 146 -84.213882611196937 147 -80.179014990248916
		 148 -76.743322763267869 149 -73.837641255281426 150 -71.936830061503841 151 -72.400886561556078
		 152 -76.392276137644018 153 -81.753013610839844 154 -91.768842570044981 155 -100.0915216427759
		 156 -98.408241959202172 157 -92.224362936700842 158 -83.714736602754101 159 -72.289346711570687
		 160 -59.96206710281843 161 -49.368441007842968 162 -42.580297168277589 163 -41.418380737304688
		 164 -41.418380737304688 165 -41.418380737304688 166 -41.418380737304688 167 -41.418380737304688
		 168 -41.418380737304688 169 -41.418380737304688 170 -41.418380737304688 171 -41.418380737304688
		 172 -41.418380737304688 173 -41.418380737304688 174 -41.418380737304688 175 -41.418380737304688;
createNode animCurveTA -n "J_hip_R_rotateY";
	rename -uid "C0AFA551-4EA4-91F5-809C-6A9C7C03D179";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1.5315380096435547 2 2.4592867064767989
		 3 3.2082389852313034 4 2.1126423438190645 5 1.5643693569747077 6 1.8348895020197449
		 7 1.2934465943738198 8 -0.34620248877998666 9 -0.10274951321480529 10 1.3378704486824693
		 11 0.1384471680257747 12 -0.76308100099101217 13 -0.65613752730190189 14 -0.49327987526935041
		 15 -0.40749150514602661 16 -0.19532285951369721 17 4.3000218925628708 18 13.19911937522887
		 19 12.419025254492965 20 5.5603418740397981 21 1.8476528016047875 22 1.8747831244740454
		 23 2.8565570767841577 24 3.1203098297119141 25 3.1203098297119141 26 3.1203098297119141
		 27 3.1203098297119141 28 3.1203098297119141 29 3.1203098297119141 30 3.1203098297119141
		 31 3.1203098297119141 32 3.1203098297119141 33 3.1203098297119141 34 3.1203098297119141
		 38 1.5315380096435547 39 2.430553473462663 40 3.660193249907215 41 3.5860164785385522
		 42 2.3010097005565329 43 0.98749336045048763 44 1.8477295830727767 45 8.3045750109749488
		 46 18.81240803391297 47 32.927304229736123 48 41.29258215036181 49 29.869272541197773
		 50 12.829635576946997 51 4.4119207657963653 52 0.44365225834874894 53 -0.4459314298629739
		 54 -0.40749150514602661 55 -0.40749150514602661 56 -0.40749150514602661 57 -0.14853703578772418
		 58 0.45161355063892172 59 1.2003077943053144 60 1.8713419397386313 61 2.4625749767921152
		 62 2.9676397747547401 63 3.2041193574399314 64 3.2217196067665927 65 3.1432229640197984
		 66 3.1203098297119141 67 3.1203098297119141 68 3.1203098297119141 69 3.1203098297119141
		 70 3.1203098297119141 71 3.1203098297119141 72 3.1203098297119141 73 3.1203098297119141
		 74 3.1203098297119141 75 3.1203098297119141 76 3.1203098297119141 80 1.5315380096435547
		 81 2.3369822998356367 82 2.9290254542379648 83 0.58569690781364314 84 -0.1512613382218253
		 85 2.7977488927627179 86 3.2686031222617244 87 1.7269700068357099 88 1.0564215566126467
		 89 0.28310409744391768 90 8.661736002644389 91 13.013912868499791 92 18.501944857354882
		 93 23.450296129073543 94 26.32974324853166 95 27.472132299766244 96 39.264387705017839
		 97 40.961769850481083 98 31.010330796838989 99 10.953466231806704 100 2.8641542641094313
		 101 1.2490447131296076 102 1.8039288520812991 103 1.186550808394442 104 3.9807812962950764
		 105 14.294252240962093 106 24.039916197453341 107 8.1753605311442907 108 -0.047742718419832984
		 109 0.18951888695655417 110 1.472364543312249 111 1.7188663482666016 112 1.7188663482666016
		 113 1.7188663482666016 114 1.7188663482666016 115 1.7188663482666016 116 1.7188663482666016
		 117 1.7188663482666016 118 1.7188663482666016 119 1.7188663482666016 120 1.7188663482666016
		 121 1.7188663482666016 122 1.7188663482666016 123 1.7188663482666016 127 1.5315380096435547
		 128 2.1301481534655937 129 3.1129164956467643 130 3.4309018983109247 131 2.1932834068888867
		 132 0.30281133724832993 133 -1.0836902377324851 134 -1.4482270488057896 135 0.4299571812079806
		 136 5.5847476559320235 137 14.398005788520754 138 30.848743002714965 139 40.807726219722205
		 140 42.058549591064462 141 27.091563267075724 142 13.258246899849496 143 6.1094521342431021
		 144 1.637611479015997 145 -0.33070299962501953 146 -0.61134242976510644 147 -0.096576663805971366
		 148 0.62328630351395853 149 1.2650341993237284 150 1.6656355426118341 151 1.5683530704767783
		 152 0.7452939944333018 153 -0.40749150514602661 154 -0.18583240344733862 155 5.5336911583628563
		 156 13.658702971378483 157 13.357246882770646 158 7.0396404059187292 159 2.5053254307317343
		 160 1.5325442396707496 161 2.2186367077365063 162 2.9786174230263311 163 3.1203098297119141
		 164 3.1203098297119141 165 3.1203098297119141 166 3.1203098297119141 167 3.1203098297119141
		 168 3.1203098297119141 169 3.1203098297119141 170 3.1203098297119141 171 3.1203098297119141
		 172 3.1203098297119141 173 3.1203098297119141 174 3.1203098297119141 175 3.1203098297119141;
createNode animCurveTA -n "J_hip_R_rotateZ";
	rename -uid "1F93355D-4BE2-5F6A-0DC2-3E8CF74044D3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -7.4946117401123056 2 -7.8638468683593157
		 3 -9.3500433741006201 4 -12.246418860185747 5 -12.729630365849346 6 -11.122172646309712
		 7 -8.5223120078817711 8 -7.1840401420593363 9 -7.1999733618096355 10 -9.5571481626680832
		 11 -13.40698569131143 12 -14.582029393989211 13 -14.587036411830356 14 -14.593392952583272
		 15 -14.596006393432617 16 -13.528234967331414 17 -8.8434271274731593 18 -1.5871783664226742
		 19 1.46425622985799 20 -1.3693517689383339 21 -6.3342454376576711 22 -8.8316081927739098
		 23 -8.9199597535490387 24 -8.7094650268554688 25 -8.7094650268554688 26 -8.7094650268554688
		 27 -8.7094650268554688 28 -8.7094650268554688 29 -8.7094650268554688 30 -8.7094650268554688
		 31 -8.7094650268554688 32 -8.7094650268554688 33 -8.7094650268554688 34 -8.7094650268554688
		 38 -7.4946117401123056 39 -7.6751056011704373 40 -8.6587474189696358 41 -10.791386756896902
		 42 -12.524717653274577 43 -12.786780435381269 44 -11.196159919195487 45 -10.625888712046086
		 46 -16.795947814116378 47 -21.238261871337908 48 -12.684966750393958 49 -1.4117922423242075
		 50 -2.2075593249652035 51 -7.8701197575314676 52 -12.453368793516665 53 -14.26542194366457
		 54 -14.596006393432617 55 -14.596006393432617 56 -14.596006393432617 57 -14.447431420438132
		 58 -14.075607142999852 59 -13.543730626446839 60 -12.92112420017377 61 -12.11467464676686
		 62 -11.128667019822982 63 -10.142319948943337 64 -9.3011036982524438 65 -8.8062184600075835
		 66 -8.7094650268554688 67 -8.7094650268554688 68 -8.7094650268554688 69 -8.7094650268554688
		 70 -8.7094650268554688 71 -8.7094650268554688 72 -8.7094650268554688 73 -8.7094650268554688
		 74 -8.7094650268554688 75 -8.7094650268554688 76 -8.7094650268554688 80 -7.4946117401123056
		 81 -7.8903084974275028 82 -9.2921558247295604 83 -13.466176055868432 84 -14.153568052129708
		 85 -10.422500212036116 86 -5.6612804047459537 87 -7.3134893811235537 88 -7.7400316856371845
		 89 -3.1615225152224071 90 4.26384694392139 91 -2.6584128141403425 92 -6.5469471478673125
		 93 -12.341490041857876 94 -18.322932092733268 95 -21.465535854560979 96 -20.886139986195055
		 97 -8.9556341091081517 98 0.50799298861384978 99 -3.4083861907655977 100 -9.0566009449754912
		 101 -12.482260014159346 102 -13.004114151000977 103 -12.288391080783308 104 -8.5326908393594447
		 105 -0.5956119938147133 106 15.669217918643248 107 10.463264951618902 108 -1.342162345273255
		 109 -7.1174363609268223 110 -7.7278993096821997 111 -7.4540996551513672 112 -7.4540996551513672
		 113 -7.4540996551513672 114 -7.4540996551513672 115 -7.4540996551513672 116 -7.4540996551513672
		 117 -7.4540996551513672 118 -7.4540996551513672 119 -7.4540996551513672 120 -7.4540996551513672
		 121 -7.4540996551513672 122 -7.4540996551513672 123 -7.4540996551513672 127 -7.4946117401123056
		 128 -7.7034100476478953 129 -8.2293791006260744 130 -9.8532468975988756 131 -12.462671705279309
		 132 -14.118239521678603 133 -14.521121131019527 134 -13.998206535469127 135 -13.082355529183076
		 136 -13.41186515556058 137 -16.568910427166443 138 -21.061472794731444 139 -17.797627340044286
		 140 -6.2390253915784468 141 -0.54447505171678989 142 -2.113507716844532 143 -6.450140985029063
		 144 -10.899993122451345 145 -13.501018736047016 146 -14.459735114589026 147 -14.452949894443684
		 148 -14.035541032277814 149 -13.528207391477368 150 -13.150622335350034 151 -13.215565726362957
		 152 -13.894161514658515 153 -14.596006393432617 154 -13.272072126789276 155 -7.9519487901243489
		 156 -1.0567189124990692 157 2.0292506378355881 158 -0.1743118424792291 159 -4.6139835785745067
		 160 -7.9938438264873186 161 -9.0582064152068007 162 -8.8297226278457543 163 -8.7094650268554688
		 164 -8.7094650268554688 165 -8.7094650268554688 166 -8.7094650268554688 167 -8.7094650268554688
		 168 -8.7094650268554688 169 -8.7094650268554688 170 -8.7094650268554688 171 -8.7094650268554688
		 172 -8.7094650268554688 173 -8.7094650268554688 174 -8.7094650268554688 175 -8.7094650268554688;
createNode animCurveTA -n "J_jaw_rotateX";
	rename -uid "5618A32A-4834-FE32-88BB-968E6EF05FAC";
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
	rename -uid "D99E1D8A-4A6D-9AAA-B127-70BC8B814506";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 53.624698638916023 2 53.624698638916023
		 3 53.624698638916023 4 53.624698638916023 5 58.85549171774899 6 77.828622508729509
		 7 100.93081641129066 8 115.4579365234373 9 118.89849853515626 10 118.89849853515626
		 11 118.89849853515626 12 117.64042522560796 13 99.350269808495923 14 75.126168127488228
		 15 61.672393798828132 16 61.672393798828132 17 61.672393798828132 18 61.726415565490726
		 19 62.358694021633674 20 62.794468338077579 21 61.462639215360724 22 58.121809605261056
		 23 54.536944892130954 24 53.624698638916023 25 53.624698638916023 26 53.624698638916023
		 27 53.624698638916023 28 53.624698638916023 29 53.624698638916023 30 53.624698638916023
		 31 53.624698638916023 32 53.624698638916023 33 53.624698638916023 34 53.624698638916023
		 38 54.675983428955078 39 66.733765340026579 40 90.169043245367135 41 110.03765579223598
		 42 117.73691176478079 43 135.19232637736397 44 153.88801193086772 45 159.52692463528416
		 46 157.56457057873743 47 157.03885620117185 48 157.64433191735409 49 150.45952624212038
		 50 118.89849853515626 51 118.89849853515626 52 118.89849853515626 53 118.89849853515626
		 54 113.56805099827174 55 87.897638608231162 56 61.672393798828132 57 54.906490435645637
		 58 53.981263403633029 59 53.886892036759114 60 53.624698638916023 61 53.624698638916023
		 62 53.624698638916023 63 53.624698638916023 64 53.624698638916023 65 53.624698638916023
		 66 53.624698638916023 67 53.624698638916023 68 53.624698638916023 69 53.624698638916023
		 70 53.624698638916023 71 53.624698638916023 72 53.624698638916023 73 53.624698638916023
		 74 53.624698638916023 75 53.624698638916023 76 53.624698638916023 80 53.624698638916023
		 81 68.516768259376931 82 95.055570905413859 83 114.98332371358147 84 114.42811344691717
		 85 99.677286232371159 86 82.272978188651081 87 66.91604699387851 88 64.222222104756753
		 89 80.693952889793266 90 104.44504035652932 91 118.56427688598629 92 108.30419428280095
		 93 91.252980092207025 94 74.589438067847766 95 63.58616511600362 96 60.008824358975822
		 97 59.634688601039706 98 60.683413002247697 99 61.801292214555808 100 61.6044957863718
		 101 57.625512822014898 102 53.624698638916023 103 58.840558220532557 104 62.484853650193656
		 105 61.724337662750372 106 62.348476451396962 107 62.805650085773607 108 61.514962350817754
		 109 58.236416994419294 110 54.63240154786665 111 53.624698638916023 112 53.624698638916023
		 113 53.624698638916023 114 53.624698638916023 115 53.624698638916023 116 53.624698638916023
		 117 53.624698638916023 118 53.624698638916023 119 53.624698638916023 120 53.624698638916023
		 121 53.624698638916023 122 53.624698638916023 123 53.624698638916023 127 53.624698638916023
		 128 54.281072150269303 129 55.589015021554502 130 56.476568619296657 131 56.933037376381158
		 132 58.743896850420434 133 64.75441972396807 134 75.72237974953137 135 89.235860334152321
		 136 103.02255807277049 137 114.62301891326899 138 118.89849853515626 139 118.89849853515626
		 140 118.89849853515626 141 118.89849853515626 142 118.89849853515626 143 123.66130992943894
		 144 135.94298875453299 145 147.05256304964078 146 142.38703423110817 147 139.56140724993045
		 148 143.08019485317928 149 139.35322104222445 150 127.43268399674582 151 109.87426898911419
		 152 81.321367341122311 153 53.624698638916023 154 59.161142479228076 155 62.581154007652195
		 156 61.749213502677918 157 62.30181628355529 158 62.81164633869151 159 62.24681353447388
		 160 60.00084816129845 161 56.735449779568938 162 54.110926167287005 163 53.624698638916023
		 164 53.624698638916023 165 53.624698638916023 166 53.624698638916023 167 53.624698638916023
		 168 53.624698638916023 169 53.624698638916023 170 53.624698638916023 171 53.624698638916023
		 172 53.624698638916023 173 53.624698638916023 174 53.624698638916023 175 53.624698638916023;
createNode animCurveTA -n "J_knee_L_rotateY";
	rename -uid "F8BF7F52-46AD-21A7-8E22-70A5D2FB32AC";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.4687247276306152 2 4.4687247276306152
		 3 4.4687247276306152 4 4.4687247276306152 5 4.9046242428290272 6 6.4857188048106709
		 7 8.4109011344950027 8 9.6214953460693202 9 9.9082088470458984 10 9.9082088470458984
		 11 9.9082088470458984 12 9.8033693321797095 13 8.2791889241677676 14 6.2605144454727473
		 15 5.1393661499023438 16 5.1393661499023438 17 5.1393661499023438 18 5.1438679637908935
		 19 5.196557835136141 20 5.2328722371785412 21 5.1218864762286369 22 4.8434840947182787
		 23 4.5447454113944223 24 4.4687247276306152 25 4.4687247276306152 26 4.4687247276306152
		 27 4.4687247276306152 28 4.4687247276306152 29 4.4687247276306152 30 4.4687247276306152
		 31 4.4687247276306152 32 4.4687247276306152 33 4.4687247276306152 34 4.4687247276306152
		 38 4.5563321113586426 39 5.5611471116688813 40 7.5140869710315394 41 9.169804897308321
		 42 9.811409549077359 43 11.697128253497386 44 14.620491025616465 45 16.135622611532501
		 46 15.608352264150495 47 15.467095870971669 48 15.629783106215166 49 13.699281788502541
		 50 9.9082088470458984 51 9.9082088470458984 52 9.9082088470458984 53 9.9082088470458984
		 54 9.4640047621174865 55 7.3248032173525974 56 5.1393661499023438 57 4.575540834314558
		 58 4.4984383801821952 59 4.4905742734792273 60 4.4687247276306152 61 4.4687247276306152
		 62 4.4687247276306152 63 4.4687247276306152 64 4.4687247276306152 65 4.4687247276306152
		 66 4.4687247276306152 67 4.4687247276306152 68 4.4687247276306152 69 4.4687247276306152
		 70 4.4687247276306152 71 4.4687247276306152 72 4.4687247276306152 73 4.4687247276306152
		 74 4.4687247276306152 75 4.4687247276306152 76 4.4687247276306152 80 4.4687247276306152
		 81 5.7097308640484794 82 7.9212980301082911 83 9.581944043315989 84 9.5356763627286103
		 85 8.3064401068213254 86 6.85608142247108 87 5.5763370960829279 88 5.351851797382623
		 89 6.7244958298614241 90 8.7037538038561397 91 9.8803570270538295 92 9.025349748238007
		 93 7.6044150900996401 94 6.2157865502398106 95 5.2988468099078387 96 5.0007352128483022
		 97 4.969557522521133 98 5.0569510835206408 99 5.1501077158645714 100 5.1337080869869407
		 101 4.8021259095555209 102 4.4687247276306152 103 4.903379796770162 104 5.2070712133946078
		 105 5.1436948052291971 106 5.1957063709497469 107 5.2338040448271093 108 5.1262467438479264
		 109 4.8530346957712824 110 4.5527001399612788 111 4.4687247276306152 112 4.4687247276306152
		 113 4.4687247276306152 114 4.4687247276306152 115 4.4687247276306152 116 4.4687247276306152
		 117 4.4687247276306152 118 4.4687247276306152 119 4.4687247276306152 120 4.4687247276306152
		 121 4.4687247276306152 122 4.4687247276306152 123 4.4687247276306152 127 4.4687247276306152
		 128 4.5234228366735003 129 4.6324179241109897 130 4.7063810254653697 131 4.7444199174960913
		 132 4.8953247375350353 133 5.3962016436640052 134 6.3101983124609484 135 7.436321694512694
		 136 8.5852134449481259 137 9.5519188785552931 138 9.9082088470458984 139 9.9082088470458984
		 140 9.9082088470458984 141 9.9082088470458984 142 9.9082088470458984 143 10.305109374897816
		 144 11.484821574060414 145 12.847300784657598 146 12.131265767450254 147 11.676171089894073
		 148 12.139541969119282 149 11.813672797246868 150 10.619390568015552 151 9.1561894539751822
		 152 6.7767803182029915 153 4.4687247276306152 154 4.9300951409611367 155 5.215096285988686
		 156 5.1457679130114657 157 5.1918181930879772 158 5.2343038615576267 159 5.1872346201518758
		 160 5.0000708390539232 161 4.7279541482974112 162 4.5092439497003758 163 4.4687247276306152
		 164 4.4687247276306152 165 4.4687247276306152 166 4.4687247276306152 167 4.4687247276306152
		 168 4.4687247276306152 169 4.4687247276306152 170 4.4687247276306152 171 4.4687247276306152
		 172 4.4687247276306152 173 4.4687247276306152 174 4.4687247276306152 175 4.4687247276306152;
createNode animCurveTA -n "J_knee_L_rotateZ";
	rename -uid "873DFCA0-4EDD-FF0D-EA27-01834AF3DF5B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -18.125148773193359 2 -18.125148773193359
		 3 -18.125148773193359 4 -18.125148773193359 5 -19.893156211437859 6 -26.306074872357268
		 7 -34.114615914798847 8 -39.024782928466735 9 -40.187694549560547 10 -40.187694549560547
		 11 -40.187694549560547 12 -39.762465408334833 13 -33.58038879544366 14 -25.392644890999343
		 15 -20.845268249511722 16 -20.845268249511722 17 -20.845268249511722 18 -20.863527744293211
		 19 -21.07723874552395 20 -21.22452978888499 21 -20.77437178636815 22 -19.645171808237919
		 23 -18.433488012982131 24 -18.125148773193359 25 -18.125148773193359 26 -18.125148773193359
		 27 -18.125148773193359 28 -18.125148773193359 29 -18.125148773193359 30 -18.125148773193359
		 31 -18.125148773193359 32 -18.125148773193359 33 -18.125148773193359 34 -18.125148773193359
		 38 -18.48048210144043 39 -22.556013378543931 40 -30.47713544733984 41 -37.192727813720587
		 42 -39.795077039082877 43 -44.287954033354055 44 -38.303157268161222 45 -28.722252933008534
		 46 -32.056430765158304 47 -32.949664459228579 48 -31.920915808950028 49 -44.128403826625224
		 50 -40.187694549560547 51 -40.187694549560547 52 -40.187694549560547 53 -40.187694549560547
		 54 -38.38600298267778 55 -29.709402190636389 56 -20.845268249511722 57 -18.558393536671467
		 58 -18.24566670907598 59 -18.213769869147512 60 -18.125148773193359 61 -18.125148773193359
		 62 -18.125148773193359 63 -18.125148773193359 64 -18.125148773193359 65 -18.125148773193359
		 66 -18.125148773193359 67 -18.125148773193359 68 -18.125148773193359 69 -18.125148773193359
		 70 -18.125148773193359 71 -18.125148773193359 72 -18.125148773193359 73 -18.125148773193359
		 74 -18.125148773193359 75 -18.125148773193359 76 -18.125148773193359 80 -18.125148773193359
		 81 -23.158668548522634 82 -32.1287833109416 83 -38.864363686908632 84 -38.676703759926617
		 85 -33.690922474810954 86 -27.808267157000792 87 -22.617622896895146 88 -21.707110491432214
		 89 -27.274555797370283 90 -35.30242441091093 91 -40.074727630615214 92 -36.606819202968047
		 93 -30.843507557692799 94 -25.211229178420403 95 -21.492122734751032 96 -20.282982910985044
		 97 -20.156524472293398 98 -20.510994175743889 99 -20.88883619965015 100 -20.822320050009296
		 101 -19.477423296882975 102 -18.125148773193359 103 -19.888109227783854 104 -21.119880263171236
		 105 -20.862825407872396 106 -21.073785199540005 107 -21.228309186505626 108 -20.792057038669686
		 109 -19.683909074705497 110 -18.465752359834671 111 -18.125148773193359 112 -18.125148773193359
		 113 -18.125148773193359 114 -18.125148773193359 115 -18.125148773193359 116 -18.125148773193359
		 117 -18.125148773193359 118 -18.125148773193359 119 -18.125148773193359 120 -18.125148773193359
		 121 -18.125148773193359 122 -18.125148773193359 123 -18.125148773193359 127 -18.125148773193359
		 128 -18.34700361998226 129 -18.789086886279449 130 -19.08908002020145 131 -19.243366714004775
		 132 -19.855436079378816 133 -21.886993582629817 134 -25.594164522443407 135 -30.161721229061531
		 136 -34.82162625830486 137 -38.742582612572868 138 -40.187694549560547 139 -40.187694549560547
		 140 -40.187694549560547 141 -40.187694549560547 142 -40.187694549560547 143 -41.797522888183579
		 144 -45.646594002159546 145 -48.623107081539779 146 -47.729993885672855 147 -47.102966439214605
		 148 -48.038194425942933 149 -46.80131280305924 150 -43.072247850311143 151 -37.137503910290555
		 152 -27.486620772136192 153 -18.125148773193359 154 -19.996466637371267 155 -21.152429758308703
		 156 -20.871233579756449 157 -21.058013466766912 158 -21.23033649528919 159 -21.039422365171568
		 160 -20.280286346065772 161 -19.176581572330743 162 -18.289493326498544 163 -18.125148773193359
		 164 -18.125148773193359 165 -18.125148773193359 166 -18.125148773193359 167 -18.125148773193359
		 168 -18.125148773193359 169 -18.125148773193359 170 -18.125148773193359 171 -18.125148773193359
		 172 -18.125148773193359 173 -18.125148773193359 174 -18.125148773193359 175 -18.125148773193359;
createNode animCurveTA -n "J_knee_R_rotateX";
	rename -uid "2F74F59B-4D5F-3EC9-D221-6B9B47EA397E";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 54.675983428955078 2 65.055890467014478
		 3 73.335383055959227 4 66.391730311620606 5 63.952164984826368 6 71.843555535248058
		 7 79.0632370569203 8 80.866159606933593 9 82.014821871361718 10 81.030297076770225
		 11 70.42173013070807 12 62.692729949951172 13 62.692729949951172 14 62.692729949951172
		 15 62.692729949951172 16 76.259263653853168 17 100.70702857589743 18 119.51358903503419
		 19 119.66107061646922 20 107.58282090196154 21 89.989173746589415 22 71.733910438203324
		 23 57.082171071955138 24 53.624698638916023 25 53.624698638916023 26 53.624698638916023
		 27 53.624698638916023 28 53.624698638916023 29 53.624698638916023 30 53.624698638916023
		 31 53.624698638916023 32 53.624698638916023 33 53.624698638916023 34 53.624698638916023
		 38 54.675983428955078 39 59.26020277594872 40 64.892973530620139 41 63.074925384521684
		 42 59.962903156280653 43 70.171340169398064 44 90.929867326969486 45 111.81766933643726
		 46 127.79502885082405 47 142.46462158203107 48 148.72692098208833 49 136.95789204710437
		 50 118.85240362694266 51 101.65341654361916 52 82.858999723811309 53 68.446268386840487
		 54 62.692729949951172 55 62.692729949951172 56 62.692729949951172 57 62.48768190830905
		 58 62.06063371839975 59 61.636224740427352 60 61.74266131596665 61 62.203878878924307
		 62 61.752516499409069 63 59.561944460917623 64 56.461001160120595 65 54.118568412430399
		 66 53.624698638916023 67 53.624698638916023 68 53.624698638916023 69 53.624698638916023
		 70 53.624698638916023 71 53.624698638916023 72 53.624698638916023 73 53.624698638916023
		 74 53.624698638916023 75 53.624698638916023 76 53.624698638916023 80 54.675983428955078
		 81 68.438303785791661 82 79.971449545928067 83 70.431396688263661 84 67.059695658170966
		 85 82.764820554337234 86 88.899921081390502 87 71.96027599120643 88 65.832781890474578
		 89 91.57718194242473 90 116.93275828585359 91 119.14080314636234 92 125.26127037237454
		 93 131.2188090131398 94 135.51300701441741 95 137.56125389315156 96 147.9178013632249
		 97 147.71725080580936 98 137.57362151201767 99 114.67895263619965 100 93.475709275421494
		 101 72.684851609184477 102 61.672393798828132 103 75.210599138960859 104 99.169843241756979
		 105 120.97939686347053 106 137.34524505914985 107 122.25052054498316 108 99.600834606358816
		 109 77.281419738666102 110 59.352207176299501 111 54.675983428955078 112 54.675983428955078
		 113 54.675983428955078 114 54.675983428955078 115 54.675983428955078 116 54.675983428955078
		 117 54.675983428955078 118 54.675983428955078 119 54.675983428955078 120 54.675983428955078
		 121 54.675983428955078 122 54.675983428955078 123 54.675983428955078 127 54.675983428955078
		 128 59.685434087208101 129 68.695767448607114 130 72.567543256315318 131 68.084418937622772
		 132 62.305465791085943 133 66.504655878860063 134 79.590115316377705 135 94.67079730303351
		 136 109.39987370572682 137 123.30429677505869 138 140.29869514933031 139 149.01686619349888
		 140 148.96104809570312 141 134.32056961750462 142 119.35501243104717 143 106.5523409584591
		 144 91.810597223949216 145 77.769553637219005 146 67.02830916298177 147 61.740803484294041
		 148 60.592614903138603 149 60.916688733349027 150 61.437461228866958 151 61.537231828684696
		 152 61.415462987951699 153 62.692729949951172 154 80.425377711768832 155 104.80894285108656
		 156 120.23530934433698 157 121.05577767487927 158 111.14404822969449 159 96.805903763592596
		 160 80.810237849261711 161 65.804395125958607 162 55.467071401038183 163 53.624698638916023
		 164 53.624698638916023 165 53.624698638916023 166 53.624698638916023 167 53.624698638916023
		 168 53.624698638916023 169 53.624698638916023 170 53.624698638916023 171 53.624698638916023
		 172 53.624698638916023 173 53.624698638916023 174 53.624698638916023 175 53.624698638916023;
createNode animCurveTA -n "J_knee_R_rotateY";
	rename -uid "4FA2C574-44D3-0100-A02C-709CA3D57A7B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.5563321113586426 2 -5.4213240357353607
		 3 -6.1112816034384974 4 -5.532643990143205 5 -5.3293471740311942 6 -5.9869628577998473
		 7 -6.5886031163363201 8 -6.7388468399047854 9 -6.8345683943177127 10 -6.7525245974517984
		 11 -5.8684771974780068 12 -5.2243938446044922 13 -5.2243938446044922 14 -5.2243938446044922
		 15 -5.2243938446044922 16 -6.354938846640497 17 -8.3922523813247842 18 -9.9594662704467751
		 19 -9.9717558847057681 20 -8.9652348265076167 21 -7.4990976871643609 22 -5.977826067849473
		 23 -4.7568474341007185 24 -4.4687247276306152 25 -4.4687247276306152 26 -4.4687247276306152
		 27 -4.4687247276306152 28 -4.4687247276306152 29 -4.4687247276306152 30 -4.4687247276306152
		 31 -4.4687247276306152 32 -4.4687247276306152 33 -4.4687247276306152 34 -4.4687247276306152
		 38 -4.5563321113586426 39 -4.938350226058037 40 -5.4077476013550152 41 -5.2562434101104909
		 42 -4.9969085963567208 43 -5.847611505259116 44 -7.5774889879623615 45 -9.3181388018602878
		 46 -10.64958598781884 47 -12.224405899047822 48 -13.233745936972749 49 -11.546959494997155
		 50 -9.904367603722168 51 -8.4711183631930353 52 -6.9049168993989296 53 -5.7038556289672568
		 54 -5.2243938446044922 55 -5.2243938446044922 56 -5.2243938446044922 57 -5.2073069139929844
		 58 -5.171719395429097 59 -5.1363521891893162 60 -5.1452217763305539 61 -5.1836564861463046
		 62 -5.1460431909123256 63 -4.9634953717431367 64 -4.7050832920202277 65 -4.5098806494322323
		 66 -4.4687247276306152 67 -4.4687247276306152 68 -4.4687247276306152 69 -4.4687247276306152
		 70 -4.4687247276306152 71 -4.4687247276306152 72 -4.4687247276306152 73 -4.4687247276306152
		 74 -4.4687247276306152 75 -4.4687247276306152 76 -4.4687247276306152 80 -4.5563321113586426
		 81 -5.7031915305441707 82 -6.6642874399806491 83 -5.8692828570965379 84 -5.5883077848330398
		 85 -6.897068474179604 86 -7.4083266600033868 87 -5.9966898193408174 88 -5.4860651575395485
		 89 -7.6314319992199851 90 -9.7443968417125717 91 -9.9284008502960237 92 -10.438438693366084
		 93 -10.934900456746433 94 -11.292749987547097 95 -11.46343772003237 96 -13.016343259255898
		 97 -13.030997436529105 98 -11.53925091196164 99 -9.5565799594963394 100 -7.7896427575098972
		 101 -6.0570712523800863 102 -5.1393661499023438 103 -6.2675499831876227 104 -8.2641538798375613
		 105 -10.081617041072088 106 -11.449193929953255 107 -10.187543438665321 108 -8.3000696309808966
		 109 -6.440118416737568 110 -4.9460172866364065 111 -4.5563321113586426 112 -4.5563321113586426
		 113 -4.5563321113586426 114 -4.5563321113586426 115 -4.5563321113586426 116 -4.5563321113586426
		 117 -4.5563321113586426 118 -4.5563321113586426 119 -4.5563321113586426 120 -4.5563321113586426
		 121 -4.5563321113586426 122 -4.5563321113586426 123 -4.5563321113586426 127 -4.5563321113586426
		 128 -4.9737863328797278 129 -5.7246469666684296 130 -6.0472948052232409 131 -5.6737012830585156
		 132 -5.1921219513485211 133 -5.5420545151718157 134 -6.632509932641244 135 -7.8892328297343113
		 136 -9.1166557785782754 137 -10.275358064588223 138 -11.888757739120917 139 -13.311651200907571
		 140 -13.296654396057125 141 -11.36345413055099 142 -9.9462516717034752 143 -8.8793620125395964
		 144 -7.6508829803324154 145 -6.4807961896369948 146 -5.5856923954675484 147 -5.1450666391330637
		 148 -5.0493844019223229 149 -5.0763907277790867 150 -5.1197884357389132 151 -5.1281026523903908
		 152 -5.1179552003274988 153 -5.2243938446044922 154 -6.7021146780316627 155 -8.7340782530324397
		 156 -10.01960962668932 157 -10.087981790798045 158 -9.2620046549240858 159 -8.0671589148997409
		 160 -6.7341866168947639 161 -5.4836995938298827 162 -4.6222559218268851 163 -4.4687247276306152
		 164 -4.4687247276306152 165 -4.4687247276306152 166 -4.4687247276306152 167 -4.4687247276306152
		 168 -4.4687247276306152 169 -4.4687247276306152 170 -4.4687247276306152 171 -4.4687247276306152
		 172 -4.4687247276306152 173 -4.4687247276306152 174 -4.4687247276306152 175 -4.4687247276306152;
createNode animCurveTA -n "J_knee_R_rotateZ";
	rename -uid "D7A0A931-4508-00CD-B7FD-2FA50842BE1D";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 18.48048210144043 2 21.988889654198488
		 3 24.787359027502426 4 22.440404243545405 5 21.615831651963358 6 24.283121681724179
		 7 26.72337510418242 8 27.332763549804692 9 27.721009846519436 10 27.388239809444158
		 11 23.802543166746066 12 21.190141677856445 13 21.190141677856445 14 21.190141677856445
		 15 21.190141677856445 16 25.775631908188288 17 34.038974251066001 18 40.395595016479483
		 19 40.445441198796679 20 36.362993343155395 21 30.416338886763882 22 24.246062219001754
		 23 19.293773209156914 24 18.125148773193359 25 18.125148773193359 26 18.125148773193359
		 27 18.125148773193359 28 18.125148773193359 29 18.125148773193359 30 18.125148773193359
		 31 18.125148773193359 32 18.125148773193359 33 18.125148773193359 34 18.125148773193359
		 38 18.48048210144043 39 20.0299479478103 40 21.933824066794649 41 21.31932357788093
		 42 20.267461325327599 43 23.717912139614665 44 30.734295490748035 45 37.794371948242699
		 46 43.194719673944775 47 46.934879913330064 48 47.072210247166339 49 45.759273105426786
		 50 40.172114465168931 51 34.358855189233125 52 28.006342794645597 53 23.134837913513074
		 54 21.190141677856445 55 21.190141677856445 56 21.190141677856445 57 21.120836666408845
		 58 20.976494174311757 59 20.833044049131626 60 20.869018762230066 61 21.024910392702839
		 62 20.872351722704312 63 20.131936653889003 64 19.083817696157805 65 18.292076880299302
		 66 18.125148773193359 67 18.125148773193359 68 18.125148773193359 69 18.125148773193359
		 70 18.125148773193359 71 18.125148773193359 72 18.125148773193359 73 18.125148773193359
		 74 18.125148773193359 75 18.125148773193359 76 18.125148773193359 80 18.48048210144043
		 81 23.132145534545536 82 27.030349438377677 83 23.805811899300412 84 22.666176487163522
		 85 27.974509589101082 86 30.048172089352093 87 24.3225745915394 88 22.251480641325166
		 89 30.953088046193368 90 39.523273568453519 91 40.269593429565447 92 42.338308923700232
		 93 44.351956312758638 94 45.803394247371351 95 46.49570149456239 96 48.446957100783919
		 97 47.389696759269349 98 46.388187855976902 99 38.761487584730361 100 31.594789613128743
		 101 24.567480179355208 102 20.845268249511722 103 25.421182975759415 104 33.519407826500043
		 105 40.891038359184741 106 46.417079751900346 107 41.320674749784757 108 33.665081667238354
		 109 26.121120076095291 110 20.06104484232435 111 18.48048210144043 112 18.48048210144043
		 113 18.48048210144043 114 18.48048210144043 115 18.48048210144043 116 18.48048210144043
		 117 18.48048210144043 118 18.48048210144043 119 18.48048210144043 120 18.48048210144043
		 121 18.48048210144043 122 18.48048210144043 123 18.48048210144043 127 18.48048210144043
		 128 20.173676211288917 129 23.219168396513531 130 24.527828931784168 131 23.012532800448064
		 132 21.05924716388936 133 22.478573299788273 134 26.901460205285627 135 31.998729700136877
		 136 36.977157399177244 137 41.676852914751741 138 46.672095698186304 139 46.579580262729102
		 140 46.674410308837913 141 44.765832499328873 142 40.341996192912589 143 36.014692020143805
		 144 31.031980415679676 145 26.286108814750357 146 22.655568090558091 147 20.868390798374151
		 148 20.480303310803002 149 20.589840674663073 150 20.765861925896331 151 20.79958379743131
		 152 20.758426504362202 153 21.190141677856445 154 27.183777338942424 155 35.425424236755156
		 156 40.639535917030663 157 40.916853568485777 158 37.566690965603854 159 32.720396537359051
		 160 27.313860208217868 161 22.241885149916897 162 18.747870603694412 163 18.125148773193359
		 164 18.125148773193359 165 18.125148773193359 166 18.125148773193359 167 18.125148773193359
		 168 18.125148773193359 169 18.125148773193359 170 18.125148773193359 171 18.125148773193359
		 172 18.125148773193359 173 18.125148773193359 174 18.125148773193359 175 18.125148773193359;
createNode animCurveTA -n "J_pelvis_rotateX";
	rename -uid "E133B1C1-41F1-6F98-BD02-C6B5D6B64429";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.5199999809265137 2 2.5199999809265137
		 3 2.5199999809265137 4 2.5199999809265137 5 2.5199999809265137 6 2.5199999809265137
		 7 2.5199999809265137 8 2.5199999809265137 9 2.5199999809265137 10 2.5199999809265137
		 11 2.5199999809265137 12 2.4916561803325039 13 2.0669705685249173 14 1.4204590919838904
		 15 1.0800000429153442 16 1.0800000429153442 17 1.0800000429153442 18 1.0800000429153442
		 19 1.0800000429153442 20 1.0800000429153442 21 1.0800000429153442 22 1.0800000429153442
		 23 1.0800000429153442 24 1.0800000429153442 25 1.0800000429153442 26 1.0800000429153442
		 27 1.0800000429153442 28 1.0800000429153442 29 1.0800000429153442 30 1.0800000429153442
		 31 1.0800000429153442 32 1.0800000429153442 33 1.0800000429153442 34 1.0800000429153442
		 38 2.5199999809265137 39 2.5199999809265137 40 2.5199999809265137 41 2.5199999809265137
		 42 2.5199999809265137 43 2.5199999809265137 44 2.5199999809265137 45 2.5199999809265137
		 46 2.5199999809265137 47 2.4210000228881876 48 1.9713444977822698 49 1.3819686600240788
		 50 1.0800000429153442 51 1.0800000429153442 52 1.0800000429153442 53 1.0800000429153442
		 54 1.0800000429153442 55 1.0800000429153442 56 1.0800000429153442 57 1.0800000429153442
		 58 1.0800000429153442 59 1.0800000429153442 60 1.0800000429153442 61 1.0800000429153442
		 62 1.0800000429153442 63 1.0800000429153442 64 1.0800000429153442 65 1.0800000429153442
		 66 1.0800000429153442 67 1.0800000429153442 68 1.0800000429153442 69 1.0800000429153442
		 70 1.0800000429153442 71 1.0800000429153442 72 1.0800000429153442 73 1.0800000429153442
		 74 1.0800000429153442 75 1.0800000429153442 76 1.0800000429153442 80 2.5199999809265137
		 81 2.5199999809265137 82 2.5199999809265137 83 2.5199999809265137 84 2.5199999809265137
		 85 2.5199999809265137 86 2.5199999809265137 87 2.5199999809265137 88 2.5199999809265137
		 89 2.5199999809265137 90 2.5199999809265137 91 2.5199999809265137 92 2.5199999809265137
		 93 2.5199999809265137 94 2.5199999809265137 95 2.5199999809265137 96 2.2816927387773336
		 97 1.7381986124352302 98 1.2640604878595123 99 1.0800000429153442 100 1.0800000429153442
		 101 1.0800000429153442 102 1.0800000429153442 103 1.0800000429153442 104 1.0800000429153442
		 105 1.0800000429153442 106 1.0800000429153442 107 1.0800000429153442 108 1.0800000429153442
		 109 1.0800000429153442 110 1.0800000429153442 111 1.0800000429153442 112 1.0800000429153442
		 113 1.0800000429153442 114 1.0800000429153442 115 1.0800000429153442 116 1.0800000429153442
		 117 1.0800000429153442 118 1.0800000429153442 119 1.0800000429153442 120 1.0800000429153442
		 121 1.0800000429153442 122 1.0800000429153442 123 1.0800000429153442 127 2.5199999809265137
		 128 2.5199999809265137 129 2.5199999809265137 130 2.5199999809265137 131 2.5199999809265137
		 132 2.5199999809265137 133 2.480519519711839 134 2.2757624491282935 135 1.9112114618122797
		 136 1.503141936021217 137 1.1820672925151137 138 1.0800000429153442 139 1.0800000429153442
		 140 1.0800000429153442 141 1.0800000429153442 142 1.0800000429153442 143 1.0800000429153442
		 144 1.0800000429153442 145 1.0800000429153442 146 1.0800000429153442 147 1.0800000429153442
		 148 1.0800000429153442 149 1.0800000429153442 150 1.0800000429153442 151 1.0800000429153442
		 152 1.0800000429153442 153 1.0800000429153442 154 1.0800000429153442 155 1.0800000429153442
		 156 1.0800000429153442 157 1.0800000429153442 158 1.0800000429153442 159 1.0800000429153442
		 160 1.0800000429153442 161 1.0800000429153442 162 1.0800000429153442 163 1.0800000429153442
		 164 1.0800000429153442 165 1.0800000429153442 166 1.0800000429153442 167 1.0800000429153442
		 168 1.0800000429153442 169 1.0800000429153442 170 1.0800000429153442 171 1.0800000429153442
		 172 1.0800000429153442 173 1.0800000429153442 174 1.0800000429153442 175 1.0800000429153442;
createNode animCurveTL -n "J_pelvis_translateY";
	rename -uid "4D2F7E0E-4041-0CBA-2586-21BE5EEA4AC5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 81.079849243164062 2 81.079849243164062
		 3 81.079849243164062 4 81.079849243164062 5 81.079849243164062 6 81.079849243164062
		 7 81.079849243164062 8 81.079849243164062 9 81.079849243164062 10 81.079849243164062
		 11 81.079849243164062 12 81.079849243164062 13 81.079849243164062 14 81.079849243164062
		 15 81.079849243164062 16 81.079849243164062 17 81.079849243164062 18 81.079849243164062
		 19 81.079849243164062 20 81.079849243164062 21 81.079849243164062 22 81.079849243164062
		 23 81.079849243164062 24 81.079849243164062 25 81.079849243164062 26 81.079849243164062
		 27 81.079849243164062 28 81.079849243164062 29 81.079849243164062 30 81.079849243164062
		 31 81.079849243164062 32 81.079849243164062 33 81.079849243164062 34 81.079849243164062
		 38 81.079849243164062 39 81.079849243164062 40 81.079849243164062 41 81.079849243164062
		 42 81.079849243164062 43 81.079849243164062 44 81.079849243164062 45 81.079849243164062
		 46 81.079849243164062 47 81.079849243164062 48 81.079849243164062 49 81.079849243164062
		 50 81.079849243164062 51 81.079849243164062 52 81.079849243164062 53 81.079849243164062
		 54 81.079849243164062 55 81.079849243164062 56 81.079849243164062 57 81.079849243164062
		 58 81.079849243164062 59 81.079849243164062 60 81.079849243164062 61 81.079849243164062
		 62 81.079849243164062 63 81.079849243164062 64 81.079849243164062 65 81.079849243164062
		 66 81.079849243164062 67 81.079849243164062 68 81.079849243164062 69 81.079849243164062
		 70 81.079849243164062 71 81.079849243164062 72 81.079849243164062 73 81.079849243164062
		 74 81.079849243164062 75 81.079849243164062 76 81.079849243164062 80 81.079849243164062
		 81 81.079849243164062 82 81.079849243164062 83 81.079849243164062 84 81.079849243164062
		 85 81.079849243164062 86 81.079849243164062 87 81.079849243164062 88 81.079849243164062
		 89 81.079849243164062 90 81.079849243164062 91 81.079849243164062 92 81.079849243164062
		 93 81.079849243164062 94 81.079849243164062 95 81.079849243164062 96 81.079849243164062
		 97 81.079849243164062 98 81.079849243164062 99 81.079849243164062 100 81.079849243164062
		 101 81.079849243164062 102 81.079849243164062 103 81.079849243164062 104 81.079849243164062
		 105 81.079849243164062 106 81.079849243164062 107 81.079849243164062 108 81.079849243164062
		 109 81.079849243164062 110 81.079849243164062 111 81.079849243164062 112 81.079849243164062
		 113 81.079849243164062 114 81.079849243164062 115 81.079849243164062 116 81.079849243164062
		 117 81.079849243164062 118 81.079849243164062 119 81.079849243164062 120 81.079849243164062
		 121 81.079849243164062 122 81.079849243164062 123 81.079849243164062 127 81.079849243164062
		 128 81.079849243164062 129 81.079849243164062 130 81.079849243164062 131 81.079849243164062
		 132 81.079849243164062 133 81.079849243164062 134 81.079849243164062 135 81.079849243164062
		 136 81.079849243164062 137 81.079849243164062 138 81.079849243164062 139 81.079849243164062
		 140 81.079849243164062 141 81.079849243164062 142 81.079849243164062 143 81.079849243164062
		 144 81.079849243164062 145 81.079849243164062 146 81.079849243164062 147 81.079849243164062
		 148 81.079849243164062 149 81.079849243164062 150 81.079849243164062 151 81.079849243164062
		 152 81.079849243164062 153 81.079849243164062 154 81.079849243164062 155 81.079849243164062
		 156 81.079849243164062 157 81.079849243164062 158 81.079849243164062 159 81.079849243164062
		 160 81.079849243164062 161 81.079849243164062 162 81.079849243164062 163 81.079849243164062
		 164 81.079849243164062 165 81.079849243164062 166 81.079849243164062 167 81.079849243164062
		 168 81.079849243164062 169 81.079849243164062 170 81.079849243164062 171 81.079849243164062
		 172 81.079849243164062 173 81.079849243164062 174 81.079849243164062 175 81.079849243164062;
createNode animCurveTA -n "J_root_rotateX";
	rename -uid "F3E51E9A-4F16-B7CF-6420-29A9834859E8";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 1080 2 1077.0960362557132 3 1074.1678539528359
		 4 1070.4285025244471 5 1065.1837455918187 6 1058.5743087005617 7 1051.1922795172452
		 8 1043.7301923828129 9 1036.8793491533243 10 1030.7465005774984 11 1024.5652376680957
		 12 1017.2078534452476 13 1006.1989633015219 14 995.17248734112184 15 990.00000000000011
		 16 992.19355516581652 17 996.03143622448988 18 997.96529528808605 19 997.46207993955034
		 20 996.3057753241402 21 994.6698185047228 22 992.81640882772331 23 991.00260232419396
		 24 990.00000000000011 25 990.00000000000011 26 990.00000000000011 27 990.00000000000011
		 28 990.00000000000011 29 990.00000000000011 30 990.00000000000011 31 990.00000000000011
		 32 990.00000000000011 33 990.00000000000011 34 990.00000000000011 38 1080 39 1085.4574833523495
		 40 1091.9714399704706 41 1100.6185424804682 42 1112.3871586710618 43 1127.9749974136878
		 44 1147.5130117513431 45 1170.4869428744171 46 1196.0128978350363 47 1222.2233691406248
		 48 1247.7245704498278 49 1271.1957272282805 50 1291.5640656476692 51 1308.0477276779493
		 52 1321.1024665261607 53 1331.180427246094 54 1338.9722030407133 55 1345.1968585859026
		 56 1350 57 1351.7502665638826 58 1355.466580638237 59 1359.3160475143122 60 1360.9495722805723
		 61 1360.1950504025831 62 1358.5261148125264 63 1356.1386076186823 64 1353.5063931834943
		 65 1351.0301542694713 66 1350 67 1350 68 1350 69 1350 70 1350 71 1350 72 1350 73 1350
		 74 1350 75 1350 76 1350 80 1080 81 1082.6077371585352 82 1085.6519089006697 83 1087.2659665311437
		 84 1085.9048375285661 85 1082.0202336512975 86 1076.3534169787454 87 1068.9362129118008
		 88 1059.1655129736562 89 1045.040980941928 90 1029.2771216626845 91 1017.782534790039
		 92 1013.0665498284321 93 1011.2867367312114 94 1010.5633757121027 95 1009.1550085573781
		 96 1006.4650451719841 97 1003.3818199066889 98 1000.314137673099 99 997.35363934907468
		 100 994.16614831859579 101 991.31845688956139 102 990.00000000000011 103 992.47562994260204
		 104 996.78533155293371 105 998.96246031274597 106 998.40505956268316 107 997.12621778065159
		 108 995.30322931699686 109 993.22960759148623 110 991.18483460406867 111 990.00000000000011
		 112 990.00000000000011 113 990.00000000000011 114 990.00000000000011 115 990.00000000000011
		 116 990.00000000000011 117 990.00000000000011 118 990.00000000000011 119 990.00000000000011
		 120 990.00000000000011 121 990.00000000000011 122 990.00000000000011 123 990.00000000000011
		 127 1440 128 1443.7219471641072 129 1447.7787220100354 130 1452.5441138733327 131 1458.3980182693899
		 132 1465.7021403879178 133 1474.7573375476134 134 1485.7221206087902 135 1498.5954666229552
		 136 1513.2514048810676 137 1529.4678969153576 138 1546.9075701944253 139 1565.0528471810478
		 140 1583.422788085938 141 1601.4527706860395 142 1618.6123399190062 143 1634.4098832702637
		 144 1648.6365248625887 145 1661.1381942602663 146 1671.851746956027 147 1680.8209801886935
		 148 1688.1955755425279 149 1694.2258866703266 150 1699.2026075459694 151 1703.3933388398359
		 152 1706.9766045950546 153 1710 154 1711.7892686543364 155 1714.801281568878 156 1715.9639076895162
		 157 1715.6569888501849 158 1714.9507730040259 159 1713.977137714827 160 1712.8196338804075
		 161 1711.6132892203818 162 1710.4855751434122 163 1710 164 1710 165 1710 166 1710
		 167 1710 168 1710 169 1710 170 1710 171 1710 172 1710 173 1710 174 1710 175 1710;
createNode animCurveTA -n "J_root_rotateY";
	rename -uid "14722D3E-4B54-8DDC-629E-35B882F7F976";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.2719064596234579 3 2.5817187073401491
		 4 4.0942879929315845 5 6.0866959604927269 6 8.7353938638524475 7 11.495204861730109
		 8 13.416512268066372 9 13.775955516581641 10 12.445513029925255 11 10.182508689509755
		 12 7.7750491200368765 13 4.6453675977927187 14 1.4861307473109815 15 0 16 0 17 0
		 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0
		 38 0 39 -3.9582413486591057 40 -8.2919539486412468 41 -12.575359592437611 42 -16.296930368741485
		 43 -19.066019021147053 44 -20.979157437399092 45 -22.113656422933019 46 -22.285498405425741
		 47 -21.425937500000021 48 -19.164555075631011 49 -15.805248937864857 50 -11.987212146577697
		 51 -7.2095190628983667 52 -1.900739237882823 53 2.544218750000141 54 4.6114353741495995
		 55 2.6410561224489122 56 0 57 0.31822630180983452 58 0.99392394549995555 59 1.6938312696103166
		 60 1.9908313237404314 61 1.8536455277423567 62 1.5502026931866535 63 1.1161104761240659
		 64 0.63752603336258162 65 0.18730077626752437 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 2.1058307823129927 82 4.2790892857143712 83 6.5198384353741066
		 84 8.8988816739230945 85 11.580501549614487 86 14.35673295021866 87 16.756024902402118
		 88 18.228397826318002 89 18.972832228840623 90 18.508917122372949 91 15.772622203826868
		 92 9.6298919079222571 93 1.7418516920994043 94 -5.9117570374085844 95 -11.521648686501425
		 96 -14.080602844166906 97 -14.304692492882404 98 -13.266024612494903 99 -11.236871056722116
		 100 -7.2075738284135262 101 -2.4472298486459487 102 0 103 0 104 0 105 0 106 0 107 0
		 108 0 109 0 110 0 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 2.0023269472644332 129 4.0730241736701513 130 6.1979262976256821
		 131 8.3588236017945849 132 10.533951063924057 133 12.798909977749483 134 15.415943865276459
		 135 18.232637230228253 136 20.78265740721551 137 22.53545384615051 138 22.832075855215429
		 139 21.516307791641779 140 18.858961822509716 141 15.265152274196183 142 11.140196425428934
		 143 5.8229766258874402 144 -0.62092684870819592 145 -6.8833796044941398 146 -11.836727138508282
		 147 -14.698183726615531 148 -15.508817645262699 149 -14.869463825626045 150 -13.326572612191994
		 151 -10.17596037971362 152 -4.5873868410120435 153 0 154 0 155 0 156 0 157 0 158 0
		 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateX";
	rename -uid "5B75475E-4A62-54C7-FBAA-9DA31A0A0BB7";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0.25424991844759276 3 0.98695980200137834
		 4 2.2363484699896379 5 4.2053272736223439 6 7.1336077182424908 7 10.841312186119744
		 8 14.33877563476554 9 16.217250425132615 10 15.809180187262029 11 13.753506236063698
		 12 10.966104871082091 13 6.8728696251739239 14 2.2509101417816231 15 0 16 0 17 0
		 18 0 19 0 20 0 21 0 22 0 23 0 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0
		 38 0 39 0.64730479833646892 40 2.8618251525803142 41 7.123016605377015 42 13.590036646869525
		 43 21.503375043444866 44 29.051923953977411 45 33.318247509436027 46 30.443106122888722
		 47 21.164929351806808 48 8.9088012172172704 49 -1.2624936636809272 50 -6.4100927611987402
		 51 -5.5665013253435527 52 -0.9448455633872701 53 4.2307838678361973 54 6.7564643486144753
		 55 3.8152457315988326 56 0 57 0.44976826768392086 58 1.3983213145347073 59 2.3637759837584551
		 60 2.7653830856249013 61 2.5810144921808962 62 2.1691458625684028 63 1.5697127227639069
		 64 0.90028301710189362 65 0.26495628119881526 66 0 67 0 68 0 69 0 70 0 71 0 72 0
		 73 0 74 0 75 0 76 0 80 0 81 -0.07792935318951108 82 -0.35336925644912587 83 -0.60864919753008351
		 84 -0.32043256772083795 85 0.85259895694755761 86 3.14908275672828 87 6.7560203168070467
		 88 11.67371924855766 89 17.97565513036098 90 22.962423335190884 91 22.683370351791343
		 92 15.574529462525117 93 5.2273757121574196 94 -5.1690117164349809 95 -13.034024883804735
		 96 -17.088601695307396 97 -18.112455625095976 98 -17.362754554080666 99 -15.102741870353201
		 100 -9.8808456239706892 101 -3.3958376151666498 102 0 103 0 104 0 105 0 106 0 107 0
		 108 0 109 0 110 0 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0
		 122 0 123 0 127 0 128 -0.13825573093740615 129 -0.59996852766176756 130 -1.5140369479155371
		 131 -3.0609959366506785 132 -5.442911854066125 133 -8.8891021408909765 134 -13.677071431787024
		 135 -19.464016773909414 136 -24.98238886873677 137 -28.233563881090184 138 -26.91559832222211
		 139 -21.065221343234928 140 -12.451742027282556 141 -3.7646722371003478 142 2.5925001385549695
		 143 4.6734908704819293 144 1.830129611772102 145 -4.4130816633975911 146 -11.356916054554755
		 147 -16.54571637061041 148 -19.060689752085036 149 -19.29535952096191 150 -17.927857419401377
		 151 -14.008102752210922 152 -6.4229217702743133 153 0 154 0 155 0 156 0 157 0 158 0
		 159 0 160 0 161 0 162 0 163 0 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0
		 173 0 174 0 175 0;
createNode animCurveTL -n "J_root_translateY";
	rename -uid "B78576E6-4D67-1330-011A-0DBF28E41F63";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.5703200208226917e-06 2 1.6257808824308233
		 3 4.0786853461940558 4 8.0623580886674091 5 14.856993178046912 6 25.218339044466084
		 7 37.097619382876715 8 45.591109649658115 9 47.630975177105462 10 46.179307877835427
		 11 41.854922524008366 12 37.315766747545453 13 35.431303562294389 14 33.14156604577186
		 15 19.364053726196289 16 29.906978829935071 17 33.293971532954082 18 35.095786575317383
		 19 34.812326998401957 20 33.967782349338876 21 32.685022788440321 22 31.164403615325249
		 23 29.603162619111909 24 28.7 25 28.648738727668022 26 28.501137776651131 27 28.253002376738859
		 28 27.889757551969041 29 27.594555649935259 30 27.317156600952149 31 27.091018824301017
		 32 26.943417873284126 33 26.892156600952148 34 26.892156600952148 38 -2.5703200208226917e-06
		 39 24.44892817940357 40 48.464868043530501 41 72.754063720702348 42 98.867732203507884
		 43 129.06973913019922 44 165.01638208088173 45 205.51242144587434 46 243.92848233431255
		 47 270.93678588867164 48 280.48741741191594 49 271.08684411077382 50 246.06519781040234
		 51 210.79616386680331 52 172.17650358377043 53 133.71982391357261 54 96.939654927558564
		 55 59.303061452120126 56 19.364053726196289 57 30.096557608402275 58 34.557067990577877
		 59 39.177493119607604 60 41.057099465600395 61 39.931662854095869 62 37.613730143962513
		 63 34.344291691260075 64 30.710762517308712 65 28.143854884161286 66 28.580563708844462
		 67 28.489709289477663 68 28.317845936834029 69 28.083597711907174 70 27.812349044603632
		 71 27.533493936882468 72 27.277250666548085 73 27.071387167965213 74 26.938211945506609
		 75 26.892156600952148 76 26.892156600952148 80 -2.5703200208226917e-06 81 -1.8032361644525583
		 82 -4.2309683945151155 83 -4.037750301686633 84 1.7046413230040951 85 13.376007803029731
		 86 29.158552392733025 87 47.254731405036267 88 66.471084313905848 89 90.957966825569997
		 90 119.48405060881227 91 141.14294616699223 92 149.79443053997309 93 151.81173809493299
		 94 149.21388990829215 95 143.89772876581097 96 138.30122796757294 97 128.11030226151564
		 98 114.13162175619172 99 96.637530305685956 100 74.68903254918105 101 49.53313391994724
		 102 19.364053726196289 103 32.013060359715169 104 39.025294350332167 105 42.576490908541352
		 106 41.654542155856035 107 39.551896124320791 108 36.54567356289013 109 33.102292576277684
		 110 31.147107825071764 111 32.660828001009087 112 32.702429962158206 113 32.660828001009087
		 114 32.540094407376905 115 32.352047426606802 116 32.115094407376908 117 31.852429962158205
		 118 31.589765516939497 119 31.3528124977096 120 31.164765516939497 121 31.044031923307323
		 122 31.002429962158203 123 31.002429962158203 127 -2.5703200208226917e-06 128 18.753934759789662
		 129 37.168159222621803 130 55.392702936279193 131 73.781020213634108 132 92.913634965095781
		 133 113.61318047474532 134 136.72232405391281 135 162.63425864056296 136 191.08817083487358
		 137 220.88351172101238 138 249.33306098033626 139 273.53586908193489 140 290.69061889648458
		 141 298.62862796341955 142 296.62700614414194 143 284.93940992281892 144 266.18501145224207
		 145 242.72094090491805 146 216.41193783066561 147 188.37509775705627 148 158.68019588960706
		 149 127.03308153508351 150 94.515782839167542 151 63.679411026134972 152 37.431507646276835
		 153 19.364053726196289 154 34.516241285234628 155 45.479061279947835 156 49.634290835065251
		 157 48.399532281834972 158 45.697715152264138 159 42.000302196481456 160 37.597973819946823
		 161 32.97379457952303 162 28.58562307833089 163 26.69050620229136 164 26.69050620229136
		 165 26.615823537717056 166 26.473094091055351 167 26.275 168 26.039142793862869 169 20.150533146647827
		 170 19.903513855484853 171 19.684087394616366 172 19.511750768027692 173 19.40181684127807
		 174 19.364053726196289 175 19.364053726196289;
createNode animCurveTL -n "J_root_translateZ";
	rename -uid "D4716409-49B4-D7FF-50FD-0DA2CE660BA1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 6.7209629779210838 3 14.560230662059283
		 4 22.793268110173493 5 30.639774226973437 6 37.65866273583643 7 43.066675850937131
		 8 46.13194793701166 9 46.56792668975374 10 44.172008148214978 11 40.466396030224629
		 12 37.115714396661893 13 34.154769257017705 14 29.911354547327889 15 27.079845428466797
		 16 25.613689867519629 17 22.510621771725241 18 19.975371017456055 19 18.76271034040348
		 20 17.835951954049218 21 17.161743610689427 22 16.663036158915688 23 16.294930995055914
		 24 16.079845428466797 25 16.230613876502026 26 16.664734320669353 27 17.329845428466797
		 28 18.14572498429947 29 19.01396587263412 30 19.829845428466797 31 20.49495653626424
		 32 20.929076980431567 33 21.079845428466797 34 21.079845428466797 38 0 39 -3.6048948490025574
		 40 -8.3986159836988588 41 -14.349858093261561 42 -20.700864923341619 43 -25.435934554951057
		 44 -24.788290561676142 45 -13.79670505179624 46 13.739600024076664 47 55.329454956054022
		 48 105.44082214462702 49 156.37120585124876 50 200.92107304672746 51 234.75557920239726
		 52 259.15813946343332 53 275.89142639160201 54 287.47054730399691 55 296.06391826780975
		 56 301.079833984375 57 302.08738032400197 58 304.22506275759366 59 306.64278610809191
		 60 308.95259314440784 61 311.25764771154797 62 313.56378348768322 63 315.64136027638966
		 64 317.34890227896489 65 318.61881016753239 66 319.03891789458316 67 318.71825523799447
		 68 318.11167869925225 69 317.2849202583339 70 316.32757202079199 71 315.34337752295261
		 72 314.43898951000773 73 313.7124124561858 74 313.24238225927309 75 313.079833984375
		 76 313.079833984375 80 0 81 -1.5266948495251533 82 -2.968520860524277 83 -1.7503149225954626
		 84 4.1799804177268332 85 14.069198410190406 86 26.488936220217795 87 40.760365913876512
		 88 56.729740616453064 89 75.66275418572323 90 92.800457983066622 91 102.91160812377933
		 92 106.93260284371036 93 107.64596555667107 94 105.39571604333004 95 101.44788614776084
		 96 96.761315161813911 97 91.423135740962806 98 85.919065359531857 99 80.362056551290479
		 100 74.159159745034032 101 68.131595761752422 102 65.079849243164062 103 61.914509301062267
		 104 55.529952536409674 105 50.426397000154999 106 47.913294864129419 107 45.881705800946882
		 108 44.229048774726955 109 42.766098116931929 110 41.359258067706428 111 40.251147621433759
		 112 40.079845428466797 113 40.251147621433759 114 40.748285948154482 115 41.522597045443142
		 116 42.498285948154482 117 43.579845428466797 118 44.661404908779112 119 45.637093811490452
		 120 46.411404908779112 121 46.908543235499835 122 47.079845428466797 123 47.079845428466797
		 127 0 128 -1.8356410269452841 129 -4.2214575680725943 130 -7.1872580641505124 131 -10.653799194434299
		 132 -14.34489487836867 133 -17.663819709755785 134 -19.559752035932235 135 -18.519847431376583
		 136 -12.844049216728408 137 -0.83249631706692639 138 19.005139110580799 139 46.32721511510951
		 140 80.556139770508452 141 119.67973491009326 142 160.55673041120471 143 199.70576094510096
		 144 234.49765460256842 145 263.32289739787592 146 286.05579319049548 147 303.82275321765695
		 148 317.98972611353582 149 329.48614781722546 150 338.86254533297176 151 346.69755282009032
		 152 353.22071505307485 153 357.079833984375 154 360.44616912144227 155 366.49558198823684
		 156 370.50694729036462 157 372.84421294634024 158 374.88823968067209 159 376.66766776796186
		 160 378.15041743959699 161 379.38167996490137 162 380.42897822118118 163 381.0351572892755
		 164 381.0351572892755 165 380.68370945598468 166 380.01204147169432 167 379.079833984375
		 168 377.96991772020027 169 376.7809136100293 170 375.61846988690939 171 374.58587477694005
		 172 373.77487888711102 173 373.25754276123041 174 373.079833984375 175 373.079833984375;
createNode animCurveTA -n "J_shoulder_L_rotateX";
	rename -uid "50BAD9CD-4779-30F8-CFD6-7A910B4C65A0";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -43.123088836669922 2 -44.852349988664912
		 3 -48.082195144079293 4 -51.595130989830565 5 -52.531058091938895 6 -50.230983817236861
		 7 -45.991803738055573 8 -47.584513916015595 9 -51.102479298666104 10 -65.838567859289782
		 11 -85.576712892169155 12 -92.144598772438144 13 -87.485928867067344 14 -79.557854446060858
		 15 -73.474571228027344 16 -67.996191449340373 17 -64.679833003297134 18 -60.977051269531273
		 19 -52.51474102594436 20 -40.113212529308939 21 -26.31594302916632 22 -14.232510526224361
		 23 -5.6925503775786099 24 -3.856940746307373 25 -3.856940746307373 26 -3.856940746307373
		 27 -3.856940746307373 28 -3.856940746307373 29 -3.856940746307373 30 -3.856940746307373
		 31 -3.856940746307373 32 -3.856940746307373 33 -3.856940746307373 34 -3.856940746307373
		 38 -64.110549926757812 39 -71.462216308373172 40 -75.246640169779425 41 -77.490791320800739
		 42 -78.608349605560321 43 -76.907843254079467 44 -70.758571183808172 45 -62.016533853335588
		 46 -53.415207925816233 47 -48.108035583496125 48 -47.721777856184431 49 -50.439805912329078
		 50 -52.405208587646484 51 -52.405208587646484 52 -52.405208587646484 53 -52.405208587646484
		 54 -53.249797552212698 55 -57.362681546094585 56 -61.852794647216797 57 -58.115812722072874
		 58 -51.109227248113683 59 -48.291114207627842 60 -48.255369736878968 61 -42.468998252946911
		 62 -31.986703614222066 63 -23.582953690193438 64 -10.193031791899342 65 -4.3418894264071204
		 66 -3.856940746307373 67 -3.856940746307373 68 -3.856940746307373 69 -3.856940746307373
		 70 -3.856940746307373 71 -3.856940746307373 72 -3.856940746307373 73 -3.856940746307373
		 74 -3.856940746307373 75 -3.856940746307373 76 -3.856940746307373 80 -24.972415924072266
		 81 -29.808031478026681 82 -41.685345162562207 83 -47.24115324026868 84 -49.859084975599373
		 85 -53.971142867260163 86 -61.803698529134735 87 -71.657636896639346 88 -79.293901993764393
		 89 -83.560585275747428 90 -89.126763685602796 91 -95.964955139160182 92 -98.455854082759544
		 93 -98.166575280984205 94 -96.137803341541087 95 -92.787934569923266 96 -77.720231401499433
		 97 -50.104901423340635 98 -32.861622630897934 99 -30.605164282740425 100 -46.311803890408747
		 101 -83.277580265317908 102 -102.21784210205078 103 -102.21784210205078 104 -102.21784210205078
		 105 -101.81265444760415 106 -95.159465689658958 107 -75.877138432120077 108 -45.90300383021394
		 109 -23.358409171837813 110 -9.2502109900154856 111 -6.6379895210266113 112 -6.6379895210266113
		 113 -6.6379895210266113 114 -6.6379895210266113 115 -6.6379895210266113 116 -6.6379895210266113
		 117 -6.6379895210266113 118 -6.6379895210266113 119 -6.6379895210266113 120 -6.6379895210266113
		 121 -6.6379895210266113 122 -6.6379895210266113 123 -6.6379895210266113 127 -67.952507019042969
		 128 -67.000718152922062 129 -63.905815226407121 130 -59.672396093306979 131 -55.253715731005911
		 132 -51.304405883409601 133 -47.755496848262105 134 -43.217525661338868 135 -37.665767370117258
		 136 -32.459774961403745 137 -29.050051157486688 138 -29.183539422188339 139 -33.925311573914122
		 140 -41.58384823608413 141 -48.832481492853603 142 -52.312049590078388 143 -52.405208587646484
		 144 -52.405208587646484 145 -52.405208587646484 146 -52.405208587646484 147 -52.405208587646484
		 148 -52.405208587646484 149 -52.405208587646484 150 -52.405208587646484 151 -53.63173468661973
		 152 -57.600666719031231 153 -61.852794647216797 154 -54.390666127769762 155 -48.6680243670924
		 156 -47.891162839179216 157 -42.740355726003408 158 -32.882529672703882 159 -21.99164412611599
		 160 -13.680674188960266 161 -9.084062595805392 162 -6.7606523994953482 163 -6.6379895210266113
		 164 -6.6379895210266113 165 -6.6379895210266113 166 -6.6379895210266113 167 -6.6379895210266113
		 168 -6.6379895210266113 169 -6.6379895210266113 170 -6.6379895210266113 171 -6.6379895210266113
		 172 -6.6379895210266113 173 -6.6379895210266113 174 -6.6379895210266113 175 -6.6379895210266113;
createNode animCurveTA -n "J_shoulder_L_rotateY";
	rename -uid "2B299AAD-46A2-FEB1-B7A2-45BB960A5A17";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -4.3633923530578613 2 -2.660703355588053
		 3 2.3746210173954228 4 7.7519724865445125 5 9.7983336526771776 6 6.9045127653651202
		 7 -11.032298630925942 8 -18.04878413391123 9 -11.488719175403007 10 25.560577987663262
		 11 41.969095386615464 12 43.757046624991354 13 43.087383749280583 14 40.706901102902961
		 15 37.909282684326172 16 33.029736016193041 17 27.572415560216282 18 24.96029880142212
		 19 26.286795920790411 20 29.612062564660096 21 34.644634935318109 22 40.620360053847484
		 23 44.946957236244344 24 45.762641906738281 25 45.762641906738281 26 45.762641906738281
		 27 45.762641906738281 28 45.762641906738281 29 45.762641906738281 30 45.762641906738281
		 31 45.762641906738281 32 45.762641906738281 33 45.762641906738281 34 45.762641906738281
		 38 -12.051024436950685 39 -8.9553079074823891 40 -6.3449500071353944 41 -4.6503748226166
		 42 -4.2553339039484754 43 -3.7349352820701607 44 -1.1762179474405656 45 1.8024436897357827
		 46 3.3274650599737265 47 4.4819261932372791 48 7.0564623515129679 49 10.110065467020547
		 50 11.586915016174316 51 11.586915016174316 52 11.586915016174316 53 11.586915016174316
		 54 12.869529465081939 55 18.990139925703861 56 24.886850357055664 57 22.94365058611174
		 58 3.0548058303019503 59 -17.5425632037438 60 -18.988652512204805 61 -13.875325122113473
		 62 -2.2508368243428487 63 12.382471273649113 64 35.164382495258657 65 45.08041511083141
		 66 45.762641906738281 67 45.762641906738281 68 45.762641906738281 69 45.762641906738281
		 70 45.762641906738281 71 45.762641906738281 72 45.762641906738281 73 45.762641906738281
		 74 45.762641906738281 75 45.762641906738281 76 45.762641906738281 80 -31.664569854736328
		 81 -21.561520782766213 82 -0.33715346943571411 83 3.089818069905427 84 4.4524301263296264
		 85 6.938820315422201 86 10.871557710533613 87 15.79341385106645 88 20.947712734218218
		 89 27.866302549972996 90 35.840814091323288 91 41.079065322875991 92 42.538678718388482
		 93 43.33699392848925 94 43.760162415158995 95 43.794240234808044 96 41.562615646083614
		 97 31.346751593408051 98 19.221679322877801 99 16.849967367992974 100 29.37124716445647
		 101 45.827925502005108 102 47.841346740722656 103 47.841346740722656 104 47.841346740722656
		 105 47.872208642667658 106 47.989509186540332 107 45.137850103188569 108 30.139492277417055
		 109 -0.037900485923220519 110 -4.8401078820780379 111 -4.5496654510498047 112 -4.5496654510498047
		 113 -4.5496654510498047 114 -4.5496654510498047 115 -4.5496654510498047 116 -4.5496654510498047
		 117 -4.5496654510498047 118 -4.5496654510498047 119 -4.5496654510498047 120 -4.5496654510498047
		 121 -4.5496654510498047 122 -4.5496654510498047 123 -4.5496654510498047 127 16.038948059082031
		 128 15.553215181000402 129 13.796171346756363 130 10.797661227683284 131 7.2513258024081679
		 132 4.5749756039835354 133 4.1592139952878107 134 5.6238845947810168 135 7.9477378068315572
		 136 10.646400382859197 137 13.16683929178178 138 14.665579669799108 139 14.592958586556572
		 140 13.505611930847145 141 12.26138781818036 142 11.604968930353916 143 11.586915016174316
		 144 11.586915016174316 145 11.586915016174316 146 11.586915016174316 147 11.586915016174316
		 148 11.586915016174316 149 11.586915016174316 150 11.586915016174316 151 13.407975003136899
		 152 19.189437723639944 153 24.886850357055664 154 17.947316252220972 155 -12.769035171146243
		 156 -20.210490307513471 157 -23.250493352634667 158 -23.986045706370263 159 -21.520166632573609
		 160 -17.128719216885273 161 -13.450438449261185 162 -6.3997264758211072 163 -4.5496654510498047
		 164 -4.5496654510498047 165 -4.5496654510498047 166 -4.5496654510498047 167 -4.5496654510498047
		 168 -4.5496654510498047 169 -4.5496654510498047 170 -4.5496654510498047 171 -4.5496654510498047
		 172 -4.5496654510498047 173 -4.5496654510498047 174 -4.5496654510498047 175 -4.5496654510498047;
createNode animCurveTA -n "J_shoulder_L_rotateZ";
	rename -uid "81AADCD6-4E30-C636-C85E-34A60E524C71";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -21.957696914672855 2 -21.717705151843298
		 3 -22.098466304998421 4 -23.448057674813931 5 -25.124076899232001 6 -26.402166067590109
		 7 -30.317845861746388 8 -32.800069625854491 9 -33.105869622048928 10 -34.913603683065816
		 11 -40.790045264089549 12 -41.019076352136125 13 -36.366873768339595 14 -29.856236418814845
		 15 -25.909820556640625 16 -23.251017086971515 17 -21.793066597970878 18 -22.765973846435546
		 19 -25.407635377772284 20 -28.049824622551291 21 -29.465526879005704 22 -27.757683692263946
		 23 -23.991322357224824 24 -22.989896774291992 25 -22.71851356782858 26 -21.937096768327397
		 27 -20.739896774291992 28 -19.271313573793179 29 -17.708479974790809 30 -16.239896774291992
		 31 -15.042696780256593 32 -14.261279980755406 33 -13.989896774291992 34 -13.989896774291992
		 38 -13.321896553039551 39 -13.939216719081415 40 -15.427234187141556 41 -17.396185836791972
		 42 -19.557650384528124 43 -22.329262968834012 44 -25.973333667901041 45 -29.124303572448056
		 46 -30.850875345693332 47 -31.328760223388681 48 -30.388670846440611 49 -28.42129717675607
		 50 -26.452167510986328 51 -24.820408399320982 52 -23.083926622651678 53 -21.452167510986328
		 54 -20.203231866667071 55 -19.793153371925087 56 -20.382320404052734 57 -19.822974504134304
		 58 -20.898532938802223 59 -21.888420971829667 60 -21.861870064862686 61 -30.834827769973948
		 62 -45.773745833180541 63 -55.295256045292916 64 -40.039090897525668 65 -25.670044384818908
		 66 -23.921703291305604 67 -23.387265530324438 68 -22.376304632420698 69 -20.998373897556842
		 70 -19.402793501653655 71 -17.762469338587998 72 -16.25515598367986 73 -15.044194227310024
		 74 -14.26081056578882 75 -13.989896774291992 76 -13.989896774291992 80 -36.822559356689453
		 81 -29.393770408810486 82 -22.031504667926988 83 -23.20568506523335 84 -24.512717456087799
		 85 -25.387586619595556 86 -25.775056588814934 87 -26.024003698592271 88 -27.147574153096095
		 89 -30.185136408905482 90 -35.453112780192782 91 -40.930507659912131 92 -43.681407086547175
		 93 -45.456945779745972 94 -45.998068103030086 95 -45.430573204347048 96 -40.557486836633721
		 97 -30.444221913564196 98 -24.804647120963988 99 -23.261855573939204 100 -25.89959521454924
		 101 -34.71157355050854 102 -36.670989990234375 103 -36.94017915061103 104 -37.721396521172167
		 105 -39.042260091878731 106 -41.252703391802982 107 -39.80143101880342 108 -35.579305415118213
		 109 -47.632860343195155 110 -48.83860726848313 111 -47.516371447533501 112 -47.785560607910156
		 113 -47.516371447533501 114 -46.735154076972364 115 -45.518379495518758 116 -43.985154076972364
		 117 -42.285560607910156 118 -40.585967138847948 119 -39.052741720301555 120 -37.835967138847948
		 121 -37.054749768286811 122 -36.785560607910156 123 -36.785560607910156 127 -22.545167922973633
		 128 -22.499312038228847 129 -22.64750331945687 130 -23.065699158873546 131 -23.912641528797625
		 132 -25.205014288590402 133 -26.745718422552503 134 -28.316194954925507 135 -29.712800388164748
		 136 -30.797562159738757 137 -31.581116773418167 138 -32.230984354012257 139 -32.607240426236871
		 140 -32.275815002441391 141 -31.291820905558691 142 -30.279106557040372 143 -29.443232000012934
		 144 -28.360555991373264 145 -27.079796833241545 146 -25.67538759251827 147 -24.22894742945439
		 148 -22.824538188731115 149 -21.543779030599396 150 -20.461103021959723 151 -19.758653682761889
		 152 -19.709890054282909 153 -20.382320404052734 154 -19.525894683654311 155 -21.003672928027491
		 156 -20.18361572799931 157 -25.251619429811331 158 -35.156889400325859 159 -45.542089643824291
		 160 -52.778111634789617 161 -56.517046871733442 162 -50.471926580872555 163 -48.718545565260925
		 164 -48.718545565260925 165 -48.191373815324674 166 -47.183871838889118 167 -45.785560607910156
		 168 -44.120686211648042 169 -42.337180046391616 170 -40.593514461711791 171 -39.04462179675776
		 172 -37.828127962014186 173 -37.052123773193316 174 -36.785560607910156 175 -36.785560607910156;
createNode animCurveTA -n "J_shoulder_R_rotateX";
	rename -uid "D6A93927-41F4-6686-750F-3BBF9E6CE7FB";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -43.123088836669922 2 -39.376186066608014
		 3 -31.557033758567076 4 -26.558452025347826 5 -30.5826997142293 6 -43.542620927776149
		 7 -61.195983607836958 8 -74.382014648437277 9 -78.651605680640856 10 -77.803277392218703
		 11 -74.991254182088952 12 -69.328259797816031 13 -46.571943607601803 14 -18.353290596032725
		 15 -6.6379919052124023 16 -6.6379919052124023 17 -6.6379919052124023 18 -6.6379919052124023
		 19 -6.6379919052124023 20 -6.6379919052124023 21 -6.6379919052124023 22 -6.6379919052124023
		 23 -6.6379919052124023 24 -6.6379919052124023 25 -6.6379919052124023 26 -6.6379919052124023
		 27 -6.6379919052124023 28 -6.6379919052124023 29 -6.6379919052124023 30 -6.6379919052124023
		 31 -6.6379919052124023 32 -6.6379919052124023 33 -6.6379919052124023 34 -6.6379919052124023
		 38 -43.123088836669922 39 -44.767575142973946 40 -46.190848650432748 41 -47.449125671386682
		 42 -48.525090203603149 43 -48.286057642299241 44 -44.359249987907276 45 -37.283030386372744
		 46 -29.958148293794622 47 -26.407677230834967 48 -29.207168070408446 49 -37.087418767665916
		 50 -42.96179337937518 51 -38.773505547396724 52 -32.864663133290492 53 -29.449120903015082
		 54 -31.738969099784889 55 -48.545916684793603 56 -73.474571228027344 57 -62.896688573898246
		 58 -48.12615055398836 59 -43.299067390402925 60 -43.342997236751316 61 -39.980542982335223
		 62 -33.272069788783661 63 -24.070048418038215 64 -14.599446926695084 65 -7.965064689042519
		 66 -6.6379919052124023 67 -6.6379919052124023 68 -6.6379919052124023 69 -6.6379919052124023
		 70 -6.6379919052124023 71 -6.6379919052124023 72 -6.6379919052124023 73 -6.6379919052124023
		 74 -6.6379919052124023 75 -6.6379919052124023 76 -6.6379919052124023 80 -24.974788665771484
		 81 -23.707710301864655 82 -22.295596266525223 83 -24.760293912968617 84 -27.079507473783391
		 85 -28.076584244327474 86 -32.575950192906376 87 -40.740226687411756 88 -50.777474423894809
		 89 -67.641597911888752 90 -87.344611424290619 91 -94.907740783691366 92 -87.880623459929495
		 93 -71.676104886746927 94 -55.429252088629113 95 -48.580964748270681 96 -47.091668542988508
		 97 -44.784632938816415 98 -42.542741103574528 99 -40.888881722041489 100 -29.508681126906424
		 101 -14.526306406600026 102 -6.6379919052124023 103 -13.993401520641711 104 -35.425030977199384
		 105 -48.319561925542558 106 -43.490087224585558 107 -33.009419662871373 108 -20.937109520431278
		 109 -12.183846054956323 110 -7.3259249832987443 111 -6.6379919052124023 112 -6.6379919052124023
		 113 -6.6379919052124023 114 -6.6379919052124023 115 -6.6379919052124023 116 -6.6379919052124023
		 117 -6.6379919052124023 118 -6.6379919052124023 119 -6.6379919052124023 120 -6.6379919052124023
		 121 -6.6379919052124023 122 -6.6379919052124023 123 -6.6379919052124023 127 -43.123088836669922
		 128 -48.237360133599033 129 -52.446214779175996 130 -55.776417677824149 131 -58.181742939769073
		 132 -59.548757738963261 133 -58.951153210636726 134 -53.987419752263854 135 -45.459164287387608
		 136 -36.540286623137874 137 -30.278741979075956 138 -28.503273010253906 139 -28.503273010253906
		 140 -28.503273010253906 141 -28.503273010253906 142 -28.503273010253906 143 -32.087470223494897
		 144 -41.322997532319746 145 -52.797533732894436 146 -61.090467818415831 147 -62.994954461058903
		 148 -60.517585759338125 149 -56.042366686032793 150 -50.292254779567671 151 -42.879755966236402
		 152 -33.409560619266571 153 -25.7056884765625 154 -17.299855113377717 155 -9.187851365519073
		 156 -6.6379919052124023 157 -6.6379919052124023 158 -6.6379919052124023 159 -6.6379919052124023
		 160 -6.6379919052124023 161 -6.6379919052124023 162 -6.6379919052124023 163 -6.6379919052124023
		 164 -6.6379919052124023 165 -6.6379919052124023 166 -6.6379919052124023 167 -6.6379919052124023
		 168 -6.6379919052124023 169 -6.6379919052124023 170 -6.6379919052124023 171 -6.6379919052124023
		 172 -6.6379919052124023 173 -6.6379919052124023 174 -6.6379919052124023 175 -6.6379919052124023;
createNode animCurveTA -n "J_shoulder_R_rotateY";
	rename -uid "A67C49E5-47B2-7C30-6862-3E88FE3239D1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 4.3633923530578613 2 2.5305623175984211
		 3 -1.3663823107436825 4 -6.4105404245327655 5 -11.578034551314387 6 -14.154827477506174
		 7 -16.365123419335077 8 -18.490678756713805 9 -21.328012777583872 10 -25.768529223297772
		 11 -30.444874640022025 12 -32.890330251742277 13 -23.728270970387847 14 0.26444301325155273
		 15 4.5496478080749512 16 4.5496478080749512 17 4.5496478080749512 18 4.5496478080749512
		 19 4.5496478080749512 20 4.5496478080749512 21 4.5496478080749512 22 4.5496478080749512
		 23 4.5496478080749512 24 4.5496478080749512 25 4.5496478080749512 26 4.5496478080749512
		 27 4.5496478080749512 28 4.5496478080749512 29 4.5496478080749512 30 4.5496478080749512
		 31 4.5496478080749512 32 4.5496478080749512 33 4.5496478080749512 34 4.5496478080749512
		 38 4.3633923530578613 39 3.633496659490322 40 1.8991839754693416 41 -0.39838070765129546
		 42 -2.7061736546358333 43 -4.7688637021490905 44 -6.9865236461348523 45 -8.8913541670560541
		 46 -9.5719860315132248 47 -8.3055132865906298 48 0.71900319539571655 49 4.4356685479246929
		 50 -2.688926010744769 51 -5.2143138255211792 52 -10.616675047410451 53 -13.858336162567182
		 54 -16.617671381473855 55 -26.550204515710458 56 -37.909282684326172 57 -30.819217567417336
		 58 -15.707226367271893 59 -2.6371388992503411 60 2.6768013821414263 61 1.1329877706092015
		 62 -1.35538706258109 63 -3.0084870886127222 64 -2.5139999686242844 65 2.1122336001646591
		 66 4.5496478080749512 67 4.5496478080749512 68 4.5496478080749512 69 4.5496478080749512
		 70 4.5496478080749512 71 4.5496478080749512 72 4.5496478080749512 73 4.5496478080749512
		 74 4.5496478080749512 75 4.5496478080749512 76 4.5496478080749512 80 31.636178970336918
		 81 28.374003954432229 82 18.922768985678083 83 -3.9056493208028575 84 -9.7674019114306123
		 85 -4.2596929440709639 86 11.185656374400658 87 15.559178469083735 88 15.722647574228148
		 89 -1.1908039146523555 90 -15.699479011898568 91 -15.461267662048343 92 -15.352696962360621
		 93 -11.368178275218789 94 10.310124588021194 95 16.432876147761643 96 16.47156569951245
		 97 15.284842853035174 98 3.9215682132294098 99 -0.13189070870270159 100 10.257084246569752
		 101 9.6310409748269716 102 4.5496478080749512 103 14.225637315604246 104 19.603327992087397
		 105 19.390631946325311 106 20.148515813538022 107 20.098880943071279 108 17.389824555734389
		 109 13.868359619432619 110 8.197625692687966 111 4.5496478080749512 112 4.5496478080749512
		 113 4.5496478080749512 114 4.5496478080749512 115 4.5496478080749512 116 4.5496478080749512
		 117 4.5496478080749512 118 4.5496478080749512 119 4.5496478080749512 120 4.5496478080749512
		 121 4.5496478080749512 122 4.5496478080749512 123 4.5496478080749512 127 4.3633923530578613
		 128 5.9399096626042596 129 7.4966944766458674 130 8.8099953562041371 131 9.7586197098514127
		 132 10.281577233100419 133 9.736273899792014 134 6.2408472538903723 135 0.12354617170265707
		 136 -6.8111686448535682 137 -12.621763968808294 138 -14.594901084899902 139 -14.594901084899902
		 140 -14.594901084899902 141 -14.594901084899902 142 -14.594901084899902 143 -12.966084449155005
		 144 -9.8706744678400167 145 -7.8981870855733565 146 -7.2994021900028629 147 -7.1829876401173056
		 148 -7.0497189783198522 149 -6.6890350958595519 150 -6.0466813011491976 151 -5.5530179657429342
		 152 -6.0966555757559338 153 -8.1632585525512695 154 -4.3154635901698191 155 2.7397389872301297
		 156 4.5496478080749512 157 4.5496478080749512 158 4.5496478080749512 159 4.5496478080749512
		 160 4.5496478080749512 161 4.5496478080749512 162 4.5496478080749512 163 4.5496478080749512
		 164 4.5496478080749512 165 4.5496478080749512 166 4.5496478080749512 167 4.5496478080749512
		 168 4.5496478080749512 169 4.5496478080749512 170 4.5496478080749512 171 4.5496478080749512
		 172 4.5496478080749512 173 4.5496478080749512 174 4.5496478080749512 175 4.5496478080749512;
createNode animCurveTA -n "J_shoulder_R_rotateZ";
	rename -uid "6F3F3EC7-49B0-07BB-C5AB-A58ED2CB7BC4";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 21.957696914672855 2 22.504420770402163
		 3 24.396421565065427 4 27.334679354500924 5 28.917784097778245 6 28.69225859267155
		 7 26.812668751815274 8 25.141693222045919 9 25.259501604398565 10 26.787895169745735
		 11 28.824497251473847 12 30.135342221911536 13 28.235740523664386 14 35.016958647017859
		 15 36.785533905029297 16 36.996609732278614 17 37.604378354112875 18 38.535533905029297
		 19 39.677765283195043 20 40.89330252686355 21 42.035533905029297 22 42.966689455945719
		 23 43.574458077779973 24 43.785533905029297 25 43.574458077779973 26 42.966689455945719
		 27 42.035533905029297 28 40.89330252686355 29 39.677765283195043 30 38.535533905029297
		 31 37.604378354112875 32 36.996609732278621 33 36.785533905029297 34 36.785533905029297
		 38 21.957696914672855 39 22.028321801973696 40 22.533074786206331 41 23.46128631591797
		 42 24.720703206207482 43 26.191700009334653 44 27.788212745043687 45 29.437210495520013
		 46 31.540201574546217 47 34.01684608459469 48 37.066698474956958 49 32.339228952172348
		 50 25.272782237347993 51 25.551844032903151 52 25.057698411256304 53 23.270950546264629
		 54 22.207772985900228 55 23.320770181227619 56 25.909820556640625 57 23.086473011866957
		 58 20.897117531198166 59 22.504382631430957 60 24.844276594906304 61 26.189379653299444
		 62 27.371642100226062 63 28.985662528973354 64 32.430056619453083 65 40.709920966663084
		 66 44.730979118640185 67 44.303428909855256 68 43.494660191532262 69 42.39231560364118
		 70 41.115851286918627 71 39.8035919564661 72 38.597741272539594 73 37.628971867443724
		 74 37.002264938226759 75 36.785533905029297 76 36.785533905029297 80 36.796142578125
		 81 38.65155907432262 82 39.698925414555163 83 28.28304784937573 84 27.897571553681171
		 85 32.39755906760233 86 40.150145742514098 87 36.726282342103154 88 28.71177527081921
		 89 21.297741088424729 90 19.416542402161049 91 18.211634874343883 92 19.699933472692813
		 93 20.979478018730312 94 25.906537473920572 95 29.824348133529909 96 29.420985850008591
		 97 28.595241637819818 98 23.874427696385407 99 22.74130439704895 100 31.432027378668302
		 101 38.974996400268836 102 36.785533905029297 103 43.647122114793085 104 29.49925814200909
		 105 19.718710158782098 106 25.214129655119219 107 35.342189384485557 108 45.555281822037124
		 109 51.875836375737507 110 49.558595118124956 111 45.565288228357488 112 45.785533905029297
		 113 45.565288228357488 114 44.926110379716562 115 43.930567540345436 116 42.676110379716562
		 117 41.285533905029297 118 39.894957430342032 119 38.640500269713165 120 37.644957430342032
		 121 37.005779581701105 122 36.785533905029297 123 36.785533905029297 127 21.957696914672855
		 128 21.666181373273357 129 21.56887150931162 130 21.673589432136019 131 22.04301439983826
		 132 22.755375089902607 133 23.981526389322163 134 25.865910872608758 135 27.751122191866067
		 136 29.054827248149991 137 29.797076679206754 138 30.356120765473079 139 30.783549724337291
		 140 30.928840637207028 141 30.783549724337291 142 30.356120765473086 143 29.822754205104165
		 144 27.92320918656841 145 24.275352635099605 146 20.860366883724087 147 18.979941639307246
		 148 18.062615012400954 149 17.584112308039945 150 17.740747112208332 151 19.141758159478321
		 152 22.175688565137378 153 25.216226577758789 154 29.812241803091084 155 36.334642573145103
		 156 38.668084895735632 157 39.958828783197319 158 41.411883437097174 159 42.898138574810872
		 160 44.285533905029297 161 45.450793264178429 162 46.290378244541394 163 46.72968803615494
		 164 46.72968803615494 165 46.290378244541394 166 45.450793264178429 167 44.285533905029297
		 168 42.898138574810872 169 41.411883437097181 170 39.958828783197326 171 38.668084895735632
		 172 37.654340033449323 173 37.007669876098596 174 36.785533905029297 175 36.785533905029297;
createNode animCurveTA -n "J_spine_rotateX";
	rename -uid "CF275DE1-48C3-29A4-5F70-959FC397472B";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 7 2 7 3 7 4 7 5 7 6 7 7 7 8 7 9 7 10 7
		 11 7 12 6.9212672064936731 13 5.7415847648892457 14 3.9457194478755171 15 3.0000000000000004
		 16 3.0000000000000004 17 3.0000000000000004 18 3.0000000000000004 19 3.0000000000000004
		 20 3.0000000000000004 21 3.0000000000000004 22 3.0000000000000004 23 3.0000000000000004
		 24 3.0000000000000004 25 3.0000000000000004 26 3.0000000000000004 27 3.0000000000000004
		 28 3.0000000000000004 29 3.0000000000000004 30 3.0000000000000004 31 3.0000000000000004
		 32 3.0000000000000004 33 3.0000000000000004 34 3.0000000000000004 38 7 39 7 40 7
		 41 7 42 7 43 7 44 7 45 7 46 7 47 6.7250000000000112 48 5.4759569515307076 49 3.8388019770408919
		 50 3.0000000000000004 51 3.0000000000000004 52 3.0000000000000004 53 3.0000000000000004
		 54 3.0000000000000004 55 3.0000000000000004 56 3.0000000000000004 57 3.0000000000000004
		 58 3.0000000000000004 59 3.0000000000000004 60 3.0000000000000004 61 3.0000000000000004
		 62 3.0000000000000004 63 3.0000000000000004 64 3.0000000000000004 65 3.0000000000000004
		 66 3.0000000000000004 67 3.0000000000000004 68 3.0000000000000004 69 3.0000000000000004
		 70 3.0000000000000004 71 3.0000000000000004 72 3.0000000000000004 73 3.0000000000000004
		 74 3.0000000000000004 75 3.0000000000000004 76 3.0000000000000004 80 7 81 7 82 7
		 83 7 84 7 85 7 86 7 87 7 88 7 89 7 90 7 91 7 92 7 93 7 94 7 95 7 96 6.3380351828231722
		 97 4.8283296130952298 98 3.511279230442188 99 3.0000000000000004 100 3.0000000000000004
		 101 3.0000000000000004 102 3.0000000000000004 103 3.0000000000000004 104 3.0000000000000004
		 105 3.0000000000000004 106 3.0000000000000004 107 3.0000000000000004 108 3.0000000000000004
		 109 3.0000000000000004 110 3.0000000000000004 111 3.0000000000000004 112 3.0000000000000004
		 113 3.0000000000000004 114 3.0000000000000004 115 3.0000000000000004 116 3.0000000000000004
		 117 3.0000000000000004 118 3.0000000000000004 119 3.0000000000000004 120 3.0000000000000004
		 121 3.0000000000000004 122 3.0000000000000004 123 3.0000000000000004 127 7 128 7
		 129 7 130 7 131 7 132 7 133 6.8903320129611076 134 6.3215622647084526 135 5.308920774727512
		 136 4.1753940589088048 137 3.2835204673102343 138 3.0000000000000004 139 3.0000000000000004
		 140 3.0000000000000004 141 3.0000000000000004 142 3.0000000000000004 143 3.0000000000000004
		 144 3.0000000000000004 145 3.0000000000000004 146 3.0000000000000004 147 3.0000000000000004
		 148 3.0000000000000004 149 3.0000000000000004 150 3.0000000000000004 151 3.0000000000000004
		 152 3.0000000000000004 153 3.0000000000000004 154 3.0000000000000004 155 3.0000000000000004
		 156 3.0000000000000004 157 3.0000000000000004 158 3.0000000000000004 159 3.0000000000000004
		 160 3.0000000000000004 161 3.0000000000000004 162 3.0000000000000004 163 3.0000000000000004
		 164 3.0000000000000004 165 3.0000000000000004 166 3.0000000000000004 167 3.0000000000000004
		 168 3.0000000000000004 169 3.0000000000000004 170 3.0000000000000004 171 3.0000000000000004
		 172 3.0000000000000004 173 3.0000000000000004 174 3.0000000000000004 175 3.0000000000000004;
createNode animCurveTA -n "J_toe_L_rotateX";
	rename -uid "81C33D94-4E06-9C1F-65E1-A896E4331E79";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 0 3 0 4 0 5 -0.12034400928570634 6 -0.61744356902846487
		 7 -1.3400929743791443 8 -1.8652160358428878 9 -2 10 -2 11 -2 12 -1.8326927911728574
		 13 0.67413258356614347 14 4.4903457384157992 15 6.5 16 6.5 17 6.5 18 6.4585391082763683
		 19 5.870137136126071 20 4.5914915715487421 21 2.9406266119843329 22 1.3589958084326887
		 23 0.23687775958284726 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 -0.036775389192990372 40 -0.21099614967283628 41 -0.63248001933095599 42 -1.4255920372407083
		 43 -2.9055275919366204 44 -5.4009786936883355 45 -8.3178119082809854 46 -10.401713408255217
		 47 -10.381250000000025 48 -7.5709031409440923 49 -3.8873044483420065 50 -2 51 -2
		 52 -2 53 -2 54 -1.1743001700678992 55 2.7585038265307076 56 6.5 57 5.4657644114984176
		 58 3.2697471746781104 59 0.99504854078339922 60 0 61 0 62 0 63 0 64 0 65 0 66 0 67 0
		 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0 81 -0.3488793314200912 82 -1.095936941964315
		 83 -1.7687247555272041 84 -1.6351275198228752 85 0.13930500500032117 86 3.015973221797752
		 87 5.646804863238807 88 6.1266573992878772 89 3.6030405572384421 90 -0.074521756749621221
		 91 -1.9919555544853198 92 -1.7095618435162663 93 -1.0544221836553551 94 -0.14633779162068106
		 95 0.89967855682925879 96 2.4398647530021549 97 4.4214206751613485 98 5.9418536367923114
		 99 6.1679555126096037 100 4.2816469386413472 101 1.5105478474213758 102 0 103 1.7879549585459593
		 104 4.9005172326743835 105 6.4601338673124458 106 5.8806410597818095 107 4.6215501296677406
		 108 2.9836008846567199 109 1.399017626924604 110 0.26414756175058196 111 0 112 0
		 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0 121 0 122 0 123 0 127 0 128 0.47926815157670383
		 129 1.7129879346309054 130 3.3553489108018457 131 4.9875920311020545 132 6.1365457075712539
		 133 6.2669553951736647 134 5.0583193933785742 135 2.9064564933255088 136 0.49771263038488373
		 137 -1.3975191495521886 138 -2 139 -2 140 -2 141 -2 142 -2 143 -2.1637347510712468
		 144 -2.5267873688125526 145 -2.9137626702254353 146 -3.1728155825636803 147 -3.2081089764030679
		 148 -3.0378327923058284 149 -2.7260202830649796 150 -2.3152251275510309 151 -1.7835396072491219
		 152 -1.0321620695152933 153 0 154 2.6986835166407395 155 5.5230829689596508 156 6.4423179996029925
		 157 5.960963607104028 158 4.9085948201347085 159 3.5530496103068154 160 2.1119774765567101
		 161 0.88205900990690922 162 0.12447367309363634 163 0 164 0 165 0 166 0 167 0 168 0
		 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_toe_R_rotateX";
	rename -uid "A38AFC10-4305-868A-44E7-20A9F731E959";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 0 2 1.1689000850340221 3 3.6756655373087548
		 4 5.8530628520939887 5 6.3760558379059313 6 5.8330417198581568 7 4.9255143052282913
		 8 3.9556160392761495 9 3.0612462199723818 10 2.1014613375536961 11 1.2948688739137746
		 12 1 13 1 14 1 15 1 16 0.1774168128188359 17 -1.2617885841836851 18 -1.9872428059577947
		 19 -1.806196116445326 20 -1.4127665521423931 21 -0.90480816726661151 22 -0.41815254873816188
		 23 -0.072885460622601719 24 0 25 0 26 0 27 0 28 0 29 0 30 0 31 0 32 0 33 0 34 0 38 0
		 39 0.72945781554525224 40 2.4932823765358649 41 4.5666398906707144 42 6.0742325921853713
		 43 5.9401189852311846 44 3.6506352679426057 45 0.23273077325405606 46 -2.45176001998676
		 47 -3.2078906250000014 48 -2.9818951540577352 49 -2.5557909109933257 50 -1.9976515764509513
		 51 -1.1106919817242846 52 -0.065233451583789973 53 0.71207031250001651 54 1 55 1
		 56 1 57 1.8751223680586475 58 3.7332909693341669 59 5.6580358715994672 60 6.4562959764960572
		 61 5.817217853156933 62 4.4749634054793948 63 2.7571897645289418 64 1.1528757398956235
		 65 0.18861979581870414 66 0 67 0 68 0 69 0 70 0 71 0 72 0 73 0 74 0 75 0 76 0 80 0
		 81 0.1744396657100456 82 0.54796847098215751 83 0.88436237776360205 84 0.94689262579655531
		 85 0.67640775372048001 86 0.19165488997865918 87 -0.36844283609213269 88 -0.84296961685035976
		 89 -1.2536458452958321 90 -1.6479367892932271 91 -2.0153888940811182 92 -2.4052004948393226
		 93 -2.7972829257533776 94 -3.1024206322357633 95 -3.2406343950732621 96 -3.2267932710193499
		 97 -3.0474185035342241 98 -2.5911666101987789 99 -1.4836889924889396 100 1.2820982062450594
		 101 4.7114117456334217 102 6.5 103 4.1619050542091305 104 0.091631311118113415 105 -1.9877335009146089
		 106 -1.8094280915036756 107 -1.4220153346861013 108 -0.91803102331867015 109 -0.43046695368540067
		 110 -0.081276169269684839 111 0 112 0 113 0 114 0 115 0 116 0 117 0 118 0 119 0 120 0
		 121 0 122 0 123 0 127 0 128 0.0737335606400574 129 0.26353659857256739 130 0.516207520725949
		 131 0.76732179923153776 132 0.94408395154991986 133 0.8834776975868327 134 0.27915974281355088
		 135 -0.79677172465528556 136 -2.0011436082464562 137 -2.9487595747760942 138 -3.2354220569552439
		 139 -3.1135838817272865 140 -2.8489120082855175 141 -2.4724034030708055 142 -2.0156489419470756
		 143 -1.5153363206088568 144 -0.96013594144807157 145 -0.30320128852116857 146 0.49625667143187907
		 147 1.6213835166878214 148 3.2234924881287736 149 4.9066879276408093 150 6.0698491449033583
		 151 5.8361880848583265 152 3.6289254783420009 153 1 154 -0.65494351750860813 155 -1.7223354022123953
		 156 -1.9822517131488964 157 -1.8341425406538943 158 -1.5103368483727113 159 -1.0932460213650235
		 160 -0.64983924563011752 161 -0.2714027728420752 162 -0.038299593370402459 163 0
		 164 0 165 0 166 0 167 0 168 0 169 0 170 0 171 0 172 0 173 0 174 0 175 0;
createNode animCurveTA -n "J_twist_L_rotateX";
	rename -uid "E0CC440A-477A-3A94-B6D8-0EAAE2F42CA5";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -6.0092217118133673e-14 2 1.5452232757652622
		 3 -0.93547765227008017 4 -3.6787181614332427 5 -2.9140522482973759 6 -0.95201391953980108
		 7 7.7509045587790162 8 6.8795951919557226 9 4.1528751773240229 10 -25.04023039705595
		 11 -34.016239149432622 12 -31.476849115396099 13 -36.00698805761359 14 -42.058554812450787
		 15 -43.275505065917969 16 -39.317977688764948 17 -36.824578254738618 18 -34.810389663696313
		 19 -31.551035908694249 20 -27.707431422370629 21 -25.021480690407138 22 -25.487766447034033
		 23 -27.684713834807845 24 -28.328235626220703 25 -28.328235626220703 26 -28.328235626220703
		 27 -28.328235626220703 28 -28.328235626220703 29 -28.328235626220703 30 -28.328235626220703
		 31 -28.328235626220703 32 -28.328235626220703 33 -28.328235626220703 34 -28.328235626220703
		 38 -4.959093303103651e-15 39 2.1777633751046945 40 5.6911594603393514 41 10.385124130248832
		 42 16.609505245844833 43 25.053060985057911 44 35.395780385759963 45 45.362834574797439
		 46 52.846927930958159 47 60.372793884277222 48 70.219077624125745 49 -39.876405105252616
		 50 -52.390474319367684 51 -45.13352100300277 52 -39.429341889725421 53 -34.853785057067697
		 54 -32.498493073398677 55 -35.821207940043301 56 -38.573013305664062 57 -31.803682069210293
		 58 -7.3180423918126705 59 7.1616540508852511 60 2.6900803310684482 61 3.1128646266362292
		 62 5.0729777830113161 63 6.7884499243892238 64 -11.378871436105747 65 -26.664548795308512
		 66 -28.328235626220703 67 -28.328235626220703 68 -28.328235626220703 69 -28.328235626220703
		 70 -28.328235626220703 71 -28.328235626220703 72 -28.328235626220703 73 -28.328235626220703
		 74 -28.328235626220703 75 -28.328235626220703 76 -28.328235626220703 80 -6.6191398133516773e-15
		 81 -0.80414822639388717 82 -10.025472134142834 83 -3.158668671129055 84 0.47098811331977991
		 85 0.85124801522254812 86 0.14198091234750551 87 -3.0522324089005783 88 -9.1035721721821918
		 89 -16.324027387220191 90 -23.500103184258133 91 -28.499151992797863 92 -30.157924416541245
		 93 -31.067509357736252 94 -32.350355774041788 95 -34.392904194311207 96 -35.282490465576316
		 97 -28.838554276738797 98 -20.891565506179365 99 -20.038141640397196 100 -29.431237218055134
		 101 -42.900850326674309 102 -41.654949188232422 103 -39.545482445911453 104 -37.949117587430109
		 105 -37.661161849304165 106 -41.529727040938056 107 -44.013350436400415 108 -29.679436162433657
		 109 1.7130625883613542 110 6.5497260358569207 111 5.7262225151062012 112 5.7262225151062012
		 113 5.7262225151062012 114 5.7262225151062012 115 5.7262225151062012 116 5.7262225151062012
		 117 5.7262225151062012 118 5.7262225151062012 119 5.7262225151062012 120 5.7262225151062012
		 121 5.7262225151062012 122 5.7262225151062012 123 5.7262225151062012 127 -7.1213630966574654e-14
		 128 3.3780166655643522 129 5.4817680488306166 130 6.3297171007441415 131 6.3218650556674953
		 132 6.3612002337814051 133 7.6418435896233508 134 10.549276348918401 135 14.191172213318195
		 136 17.752088459900232 137 21.299430844735092 138 26.24079959312477 139 35.378966108390273
		 140 50.016318695068641 141 64.480517057106027 142 72.733543638793904 143 -57.039244575909215
		 144 -55.532621119323778 145 -50.617461612107746 146 -45.266061768400498 147 -41.351807302105399
		 148 -38.712098459243805 149 -36.58081102116742 150 -34.597402081061425 151 -34.117071158624945
		 152 -36.807252047412277 153 -38.573013305664062 154 -23.087561183611101 155 4.6258724200519596
		 156 1.4867385473036172 157 1.1323413163331326 158 2.7945358229670552 159 6.0526252704210135
		 160 10.064065879238649 161 13.444830728659781 162 7.9244936197445259 163 5.7262225151062012
		 164 5.7262225151062012 165 5.7262225151062012 166 5.7262225151062012 167 5.7262225151062012
		 168 5.7262225151062012 169 5.7262225151062012 170 5.7262225151062012 171 5.7262225151062012
		 172 5.7262225151062012 173 5.7262225151062012 174 5.7262225151062012 175 5.7262225151062012;
createNode animCurveTA -n "J_twist_L_rotateY";
	rename -uid "E08A9420-4ABF-1D4B-027A-A89249BE03C3";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 3.1805547185895103e-15 2 -2.7256773065190814
		 3 -4.7046078960214501 4 -4.8497263367502317 5 -2.6869589089844661 6 3.140084875241778
		 7 2.6719587497553032 8 1.3703335819245868 9 -6.7019720110810423 10 -13.486069059290896
		 11 -4.1327714999617529 12 1.4267356384612089 13 -1.2852692944855961 14 -5.5468999402255177
		 15 -8.608245849609375 16 -12.036134047074071 17 -14.64827085119366 18 -15.546516134262086
		 19 -15.109815524848157 20 -13.692365949185525 21 -10.841680873704664 22 -7.173177818284115
		 23 -4.5342967104750969 24 -4.0319147109985352 25 -4.0319147109985352 26 -4.0319147109985352
		 27 -4.0319147109985352 28 -4.0319147109985352 29 -4.0319147109985352 30 -4.0319147109985352
		 31 -4.0319147109985352 32 -4.0319147109985352 33 -4.0319147109985352 34 -4.0319147109985352
		 38 -1.1459741677463924e-14 39 3.730459957464213 40 4.5318235959641768 41 4.6862276077270426
		 42 5.1065074803034793 43 6.6730221081839272 44 9.5837023100081815 45 11.695717194953069
		 46 11.52025679968091 47 8.8677638816834108 48 3.3662045274675552 49 -38.089951717345855
		 50 -41.105090323312112 51 -38.627911867000513 52 -36.307470944424139 53 -34.14740646362295
		 54 -31.107552905536608 55 -24.094742634422751 56 -17.367204666137695 57 -21.641159006603935
		 58 -18.016508013341795 59 -2.9639858960279692 60 1.7607349000682315 61 -1.7829592317445557
		 62 -6.4169855876686146 63 -8.0011812693781152 64 -8.5486825455755078 65 -4.979894320052427
		 66 -4.0319147109985352 67 -4.0319147109985352 68 -4.0319147109985352 69 -4.0319147109985352
		 70 -4.0319147109985352 71 -4.0319147109985352 72 -4.0319147109985352 73 -4.0319147109985352
		 74 -4.0319147109985352 75 -4.0319147109985352 76 -4.0319147109985352 80 -2.2964753862240616e-31
		 81 -6.0942252232966911 82 -3.9272690989842669 83 -1.5771922969659125 84 0.30744621431505931
		 85 -2.2532817997624179 86 -6.2421837170381238 87 -8.5815854784907035 88 -9.7005949060583827
		 89 -13.002935834248547 90 -15.991755297204699 91 -14.740361356735198 92 -9.390888154307385
		 93 -2.1930625766678373 94 4.8050246813299218 95 9.2235866006655201 96 4.1689213854544249
		 97 -7.6080765661739607 98 -14.24771508559642 99 -15.020212176082875 100 -8.2510465722287805
		 101 7.7223646282867202 102 17.433427810668945 103 16.313140313912402 104 15.837175050252144
		 105 15.367635334930808 106 9.6947406545918628 107 -2.3557968839231185 108 -9.5092189001286904
		 109 4.7078284521587159 110 9.5140911559815429 111 8.9054641723632812 112 8.9054641723632812
		 113 8.9054641723632812 114 8.9054641723632812 115 8.9054641723632812 116 8.9054641723632812
		 117 8.9054641723632812 118 8.9054641723632812 119 8.9054641723632812 120 8.9054641723632812
		 121 8.9054641723632812 122 8.9054641723632812 123 8.9054641723632812 127 6.8284480073653193e-15
		 128 2.4791205955937277 129 4.3678995844807389 130 5.5663329548606555 131 6.2367929571492144
		 132 6.7514279909239221 133 7.3383578631494695 134 7.6837433603766776 135 7.9883306080096608
		 136 9.0672456556728083 137 11.77312423316188 138 16.658303731353236 139 22.291658530916493
		 140 22.973629470825152 141 18.250816974568433 142 12.054534246494063 143 -54.930358065605212
		 144 -46.685779015229237 145 -39.749917908642509 146 -34.327826247641084 147 -30.217020601720478
		 148 -27.259049105478823 149 -25.388943580425529 150 -24.541436351180081 151 -23.453655676182311
		 152 -20.438286457510994 153 -17.367204666137695 154 -24.60783700229192 155 -6.7128324270777373
		 156 3.1021239270434378 157 6.5635489649220524 158 10.402039899338229 159 13.394629089605244
		 160 14.5895900827484 161 14.321167482934447 162 10.263531275747621 163 8.9054641723632812
		 164 8.9054641723632812 165 8.9054641723632812 166 8.9054641723632812 167 8.9054641723632812
		 168 8.9054641723632812 169 8.9054641723632812 170 8.9054641723632812 171 8.9054641723632812
		 172 8.9054641723632812 173 8.9054641723632812 174 8.9054641723632812 175 8.9054641723632812;
createNode animCurveTA -n "J_twist_L_rotateZ";
	rename -uid "EF05A20D-401F-2A87-B879-8893D5BE4E12";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1.8664711499993304e-14 2 1.6135450776418021
		 3 0.5074371390399719 4 -1.5421097195085358 5 -2.5032786730609042 6 -4.9626368588101704
		 7 -6.0918890009367557 8 -14.352488037109005 9 -23.957293849292935 10 -16.352433616305966
		 11 -2.3464143209310682 12 0.76996673347039057 13 -0.53627968906727452 14 -3.4862967718535298
		 15 -6.4612984657287598 16 -8.4947703792514027 17 -9.5187130846782662 18 -10.894337078094471
		 19 -13.671177096731739 20 -17.750989647862056 21 -23.114938338875671 22 -28.719512759578521
		 23 -33.115231389090887 24 -34.102741241455078 25 -34.102741241455078 26 -34.102741241455078
		 27 -34.102741241455078 28 -34.102741241455078 29 -34.102741241455078 30 -34.102741241455078
		 31 -34.102741241455078 32 -34.102741241455078 33 -34.102741241455078 34 -34.102741241455078
		 38 -1.7144204350443004e-14 39 -4.110371482204827 40 -6.3815286318136621 41 -6.7810281848907756
		 42 -5.2899318382738834 43 -0.34530203320726283 44 9.8973140626254921 45 23.351155978560659
		 46 35.380039976839782 47 43.206214599609289 48 49.302279512891616 49 -8.913611245010344
		 50 -21.322340637638483 51 -20.788990721668458 52 -19.393339893989875 53 -17.935192947387641
		 54 -16.255213731934312 55 -13.016096253735629 56 -11.085918426513672 57 -17.180643446974777
		 58 -33.876069969288274 59 -40.701444134030986 60 -39.117935693241265 61 -37.273398869767568
		 62 -35.292333741103732 63 -32.292742798189906 64 -32.709044501258283 65 -33.609363524062331
		 66 -34.102741241455078 67 -34.102741241455078 68 -34.102741241455078 69 -34.102741241455078
		 70 -34.102741241455078 71 -34.102741241455078 72 -34.102741241455078 73 -34.102741241455078
		 74 -34.102741241455078 75 -34.102741241455078 76 -34.102741241455078 80 -3.9756935570555655e-15
		 81 -8.1472699792373096 82 -7.5107259484488944 83 0.75062180031939518 84 6.9983573569925914
		 85 10.485395168716373 86 10.187607726501376 87 7.0104491846659025 88 5.5163540930745709
		 89 6.6894707935775086 90 7.0745070762129441 91 6.3093064069747848 92 5.0351455851030975
		 93 2.7518929979729294 94 -1.1326861025664812 95 -6.306512412631065 96 -12.837223547919811
		 97 -22.164211318322636 98 -29.354433910222241 99 -30.038006658839503 100 -22.176527523425271
		 101 -6.5122725029053816 102 -0.042186789214611053 103 0.48580969879153119 104 0.59126351296166768
		 105 0.38358051692836698 106 -2.6545955870870763 107 -12.91760501616498 108 -32.848707000566179
		 109 -39.104887997140779 110 -41.75577931649984 111 -43.356361389160156 112 -43.356361389160156
		 113 -43.356361389160156 114 -43.356361389160156 115 -43.356361389160156 116 -43.356361389160156
		 117 -43.356361389160156 118 -43.356361389160156 119 -43.356361389160156 120 -43.356361389160156
		 121 -43.356361389160156 122 -43.356361389160156 123 -43.356361389160156 127 -1.7740557896957394e-14
		 128 1.4311334949001313 129 4.1010571778304303 130 7.3838502242674116 131 10.531687981201797
		 132 12.922522073646766 133 14.874786978299102 134 18.76571657904789 135 25.273194790533218
		 136 33.266714128289401 137 41.584300289032349 138 49.564723530394311 139 59.545526501110629
		 140 68.981408813476691 141 69.831517167334624 142 64.532765238404977 143 -19.907541337558204
		 144 -20.201220971613594 145 -21.492068987856118 146 -22.427724610097549 147 -22.626376960702501
		 148 -22.472190847362793 149 -22.188327775505126 150 -21.714139161766806 151 -19.872994022301892
		 152 -15.389884159206481 153 -11.085918426513672 154 -25.163467327709579 155 -42.235374950915102
		 156 -41.56097411710067 157 -39.999639420134613 158 -38.092465373829128 159 -36.545533002639303
		 160 -35.557964814990562 161 -35.003683040215051 162 -41.563058639948011 163 -43.356361389160156
		 164 -43.356361389160156 165 -43.356361389160156 166 -43.356361389160156 167 -43.356361389160156
		 168 -43.356361389160156 169 -43.356361389160156 170 -43.356361389160156 171 -43.356361389160156
		 172 -43.356361389160156 173 -43.356361389160156 174 -43.356361389160156 175 -43.356361389160156;
createNode animCurveTA -n "J_twist_R_rotateX";
	rename -uid "599A703D-4B3C-BDF2-90C0-8EBEBCC2F646";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -8.5627468657256691e-14 2 0.54045425329403407
		 3 1.7351846104015227 4 1.3536241929771291 5 -2.7314945120829863 6 -5.3612402346516852
		 7 -8.2530551478286345 8 -14.404109802245861 9 -20.949163165926024 10 -23.430649087246593
		 11 -24.525668374129708 12 -28.341543305620824 13 -23.455875377328422 14 1.6270219410687954
		 15 5.7262125015258789 16 5.5164245419459652 17 5.4888269911250287 18 5.5095751619338991
		 19 5.5328039747646871 20 5.5807672544626561 21 5.6377632002447333 22 5.6873022348994304
		 23 5.7196962515107614 24 5.7262125015258789 25 5.7262125015258789 26 5.7262125015258789
		 27 5.7262125015258789 28 5.7262125015258789 29 5.7262125015258789 30 5.7262125015258789
		 31 5.7262125015258789 32 5.7262125015258789 33 5.7262125015258789 34 5.7262125015258789
		 38 -8.5896025535381337e-14 39 1.8113471014429747 40 3.7409557659978514 41 5.4764453697204063
		 42 7.0302167295615519 43 7.7238591525142981 44 7.5303448299972411 45 10.65441867901059
		 46 16.471417805326887 47 18.266765289306669 48 5.0806685324190477 49 0.71951751217323578
		 50 -1.1071057931098622 51 -3.1340690724934519 52 -9.8221763032534088 53 -17.326232719421633
		 54 -23.546949696242699 55 -32.818360902192907 56 -43.275505065917969 57 -35.922638078614547
		 58 -26.401588582781432 59 -21.867772251805377 60 -18.444212841020846 61 -13.981525599226853
		 62 -9.8234804036958288 63 -7.0048548971944724 64 -4.5895908943488637 65 2.1253568529524682
		 66 5.7262125015258789 67 5.7262125015258789 68 5.7262125015258789 69 5.7262125015258789
		 70 5.7262125015258789 71 5.7262125015258789 72 5.7262125015258789 73 5.7262125015258789
		 74 5.7262125015258789 75 5.7262125015258789 76 5.7262125015258789 80 8.3976786096240548e-15
		 81 6.3052158899651207 82 14.657434026130288 83 7.0574158088539409 84 2.4189830121518647
		 85 2.475921444697629 86 8.5450166893978015 87 1.9919845543711452 88 -4.1188479495932944
		 89 -19.48330604145427 90 -32.206485737102383 91 -29.925762176513672 92 -29.377475607183513
		 93 -21.677899010476192 94 0.58808010737963712 95 4.2923296960990793 96 6.2559572426253602
		 97 10.001573211025583 98 2.7040442687841995 99 -1.2874906179579972 100 9.0945762744727947
		 101 9.9262874339875147 102 5.7262125015258789 103 10.70000876015779 104 3.7219220826681396
		 105 1.7686711241046427 106 2.3422748824028186 107 4.2540769253468325 108 7.8980124430913898
		 109 12.060675787273652 110 10.141045775564416 111 5.7262125015258789 112 5.7262125015258789
		 113 5.7262125015258789 114 5.7262125015258789 115 5.7262125015258789 116 5.7262125015258789
		 117 5.7262125015258789 118 5.7262125015258789 119 5.7262125015258789 120 5.7262125015258789
		 121 5.7262125015258789 122 5.7262125015258789 123 5.7262125015258789 127 -8.211911239983799e-14
		 128 1.472428217733933 129 3.0783446957938931 130 4.7640727407459593 131 6.7705698915591404
		 132 9.5551231007526702 133 13.729277637021045 134 19.632339105255614 135 26.305915703568779
		 136 32.416566599028087 137 37.489783439271264 138 42.374410220736316 139 47.863736009597787
		 140 52.299405700683657 141 54.756700917509995 142 57.179314352904896 143 -29.177951569557212
		 144 -26.026700844888019 145 -27.447382436505819 146 -29.395136934664784 147 -28.156727488756413
		 148 -24.390399093053841 149 -19.555346845943149 150 -14.225167879912446 151 -9.6362504483971207
		 152 -7.7320070777085537 153 -9.110809326171875 154 -4.0896051409399687 155 3.8138577624253944
		 156 5.5700191501186413 157 5.5833507554928463 158 5.6114554652348669 159 5.6458664514428492
		 160 5.6801082705032258 161 5.7075178764973362 162 5.7236304057682448 163 5.7262125015258789
		 164 5.7262125015258789 165 5.7262125015258789 166 5.7262125015258789 167 5.7262125015258789
		 168 5.7262125015258789 169 5.7262125015258789 170 5.7262125015258789 171 5.7262125015258789
		 172 5.7262125015258789 173 5.7262125015258789 174 5.7262125015258789 175 5.7262125015258789;
createNode animCurveTA -n "J_twist_R_rotateY";
	rename -uid "0D8BBFCB-43ED-5A2F-328E-DEA5142F0D30";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -2.5772237805237602e-14 2 0.67825527296910126
		 3 1.8760677274648148 4 1.257102586765944 5 -1.0205751772639893 6 -0.22951726656313443
		 7 2.0456760514485759 8 3.7258872070312243 9 4.008722375586534 10 3.7120343162334266
		 11 3.579578849632723 12 4.5823830434413706 13 10.794694677870819 14 -1.6916908591452924
		 15 -8.9054222106933594 16 -8.7392508584139161 17 -8.2397044834214785 18 -7.9736007165908811
		 19 -8.0679245977280072 20 -8.2664643151387072 21 -8.5096818698360774 22 -8.7284094827507648
		 23 -8.875394498004388 24 -8.9054222106933594 25 -8.9054222106933594 26 -8.9054222106933594
		 27 -8.9054222106933594 28 -8.9054222106933594 29 -8.9054222106933594 30 -8.9054222106933594
		 31 -8.9054222106933594 32 -8.9054222106933594 33 -8.9054222106933594 34 -8.9054222106933594
		 38 -1.3656896014730639e-14 39 -2.2492498363939708 40 -4.2650682309371009 41 -6.1200026512145369
		 42 -8.0800141977469995 43 -11.464039335833711 44 -17.720260723042479 45 -22.225642405711355
		 46 -18.040358939768851 47 -8.4666121387483191 48 3.0716248550207239 49 10.578220483633679
		 50 22.265543655940391 51 23.481850717610346 52 25.487937923009703 53 25.438984298706036
		 54 24.0756182473434 55 18.285055843061087 56 8.608245849609375 57 13.930486500643898
		 58 22.101182615611268 59 26.491883975583789 60 28.577094290825826 61 29.47049216198435
		 62 27.110113124578213 63 18.698615599079321 64 6.6103113971168757 65 -5.2954009501425841
		 66 -8.9054222106933594 67 -8.9054222106933594 68 -8.9054222106933594 69 -8.9054222106933594
		 70 -8.9054222106933594 71 -8.9054222106933594 72 -8.9054222106933594 73 -8.9054222106933594
		 74 -8.9054222106933594 75 -8.9054222106933594 76 -8.9054222106933594 80 1.2394418817836522e-14
		 81 0.29092074862405076 82 2.4978837227732922 83 -3.8928458436076943 84 -2.3836624386412484
		 85 1.6616089917344425 86 3.6557132355220054 87 -4.6527641028529896 88 -9.3440446204545751
		 89 0.024203627972972513 90 11.978006986520429 91 11.339831209182766 92 16.011409998124968
		 93 19.114873007042018 94 5.7321843459283741 95 -3.6937551403754738 96 -2.1209132334925873
		 97 3.378356492306561 98 12.165075967614271 99 13.429427266115992 100 2.3518012196741211
		 101 -7.5312431607927781 102 -8.9054222106933594 103 -13.239564671326617 104 -7.3266292939265458
		 105 -2.3520893055611301 106 -4.4198598683689818 107 -8.4344962061104169 108 -12.155662607115953
		 109 -13.7575488901787 110 -11.499090261243683 111 -8.9054222106933594 112 -8.9054222106933594
		 113 -8.9054222106933594 114 -8.9054222106933594 115 -8.9054222106933594 116 -8.9054222106933594
		 117 -8.9054222106933594 118 -8.9054222106933594 119 -8.9054222106933594 120 -8.9054222106933594
		 121 -8.9054222106933594 122 -8.9054222106933594 123 -8.9054222106933594 127 3.1805547185895103e-15
		 128 -2.6880888260990972 129 -5.1172510551486647 130 -7.1767790185472302 131 -8.9170018562800983
		 132 -10.535183805846003 133 -12.117478908403788 134 -12.923237820995094 135 -11.967992735118374
		 136 -9.2946225089006926 137 -5.999726399551264 138 -2.882748452595385 139 1.710078978618345
		 140 6.708102394104082 141 8.9566194798022085 142 6.9723828544158062 143 50.001334711619783
		 144 49.639087299259316 145 48.840286537027673 146 47.473574345267565 147 46.24428717225598
		 148 43.819817381284729 149 39.65046146556314 150 34.671946316556181 151 28.268991660136383
		 152 19.141062546811831 153 10.026389122009277 154 0.8322267139229238 155 -6.6184167216380745
		 156 -8.2069418744375913 157 -8.2634633567390008 158 -8.3844300819294784 159 -8.5356557825896999
		 160 -8.6902228403537425 161 -8.817141045386693 162 -8.8931256951539694 163 -8.9054222106933594
		 164 -8.9054222106933594 165 -8.9054222106933594 166 -8.9054222106933594 167 -8.9054222106933594
		 168 -8.9054222106933594 169 -8.9054222106933594 170 -8.9054222106933594 171 -8.9054222106933594
		 172 -8.9054222106933594 173 -8.9054222106933594 174 -8.9054222106933594 175 -8.9054222106933594;
createNode animCurveTA -n "J_twist_R_rotateZ";
	rename -uid "A9F28B75-4463-BFDB-BF50-39AC2336B235";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 2.9528100477975786e-14 2 0.66409147527591528
		 3 2.644867750626521 4 5.2085222337009256 5 5.8649482450063424 6 3.3633495580086641
		 7 3.5550665271281718 8 7.291369213104157 9 9.0200019334355925 10 9.1250325087239954
		 11 9.6455581252064064 12 12.44234691495577 13 27.457993363108539 14 43.408853856417593
		 15 43.356372833251953 16 41.598675258762931 17 40.104821953948658 18 39.530273582458499
		 19 39.874886419130817 20 40.626554793361095 21 41.602599672638618 22 42.54355346498685
		 23 43.214377901181038 24 43.356372833251953 25 43.356372833251953 26 43.356372833251953
		 27 43.356372833251953 28 43.356372833251953 29 43.356372833251953 30 43.356372833251953
		 31 43.356372833251953 32 43.356372833251953 33 43.356372833251953 34 43.356372833251953
		 38 7.9513867964737758e-16 39 -6.5351930811141665 40 -10.119931344032253 41 -12.564599990844634
		 42 -16.069242008845222 43 -22.764240145102981 44 -33.282193874939487 45 -46.975672795510846
		 46 -59.530171927266842 47 -69.387915039062349 48 32.731595753054989 49 81.460165762240095
		 50 71.128165442921556 51 60.573693706263818 52 49.442849178470262 53 40.221119537353218
		 54 32.493291700615771 55 19.921461771446488 56 6.4612984657287598 57 8.3256177508662379
		 58 12.294241842534397 59 14.328203616932988 60 16.72406665698864 61 23.714072233919794
		 62 34.236267502067733 63 44.035288754628262 64 49.033090999685868 65 46.125121105471237
		 66 43.356372833251953 67 43.356372833251953 68 43.356372833251953 69 43.356372833251953
		 70 43.356372833251953 71 43.356372833251953 72 43.356372833251953 73 43.356372833251953
		 74 43.356372833251953 75 43.356372833251953 76 43.356372833251953 80 2.9468852217381242e-14
		 81 -5.4226487279146989 82 -9.6812849984655323 83 -2.6371569887741577 84 -0.7684397662415362
		 85 1.6997369035587706 86 1.2505834731006136 87 4.1165914475674015 88 10.162282812642726
		 89 22.715691747067197 90 12.817554957797851 91 0.43981472998860255 92 6.9929501372497862
		 93 23.891434965236495 94 34.356584292934144 95 35.319622622650499 96 35.801159471086876
		 97 36.985189322062922 98 39.374721147907053 99 37.876105588627517 100 38.634602374365528
		 101 39.457182521365986 102 43.356372833251953 103 35.900552843385839 104 38.379007487420381
		 105 40.313506818352906 106 39.50877002869332 107 38.117381611527236 108 36.749678281227744
		 109 35.594002063465794 110 39.553995370786936 111 43.356372833251953 112 43.356372833251953
		 113 43.356372833251953 114 43.356372833251953 115 43.356372833251953 116 43.356372833251953
		 117 43.356372833251953 118 43.356372833251953 119 43.356372833251953 120 43.356372833251953
		 121 43.356372833251953 122 43.356372833251953 123 43.356372833251953 127 4.9696168404403385e-15
		 128 -1.7591489036714951 129 -2.071830541069243 130 -1.6581923584074962 131 -1.3470779728952471
		 132 -2.0205942711379734 133 -4.7391511578989434 134 -10.326962601213898 135 -17.726049915694045
		 136 -25.003674371582683 137 -30.868584673355993 138 -35.516301388354314 139 -41.26820921216693
		 140 -49.53289910888688 141 -59.472318779042148 142 -67.875072439476071 143 51.121616044044536
		 144 41.478970819589293 145 29.324259801418489 146 20.909282736131182 147 19.67177338266843
		 148 22.851861233900944 149 27.249200845122296 150 31.591094494999581 151 35.787722247753202
		 152 40.022559527484766 153 42.222232818603516 154 43.479994149843918 155 41.321938979323988
		 156 40.493485450379701 157 40.705579102130173 158 41.170393433460561 159 41.771056889879461
		 160 42.412190746677155 161 42.961406571840747 162 43.30057196398495 163 43.356372833251953
		 164 43.356372833251953 165 43.356372833251953 166 43.356372833251953 167 43.356372833251953
		 168 43.356372833251953 169 43.356372833251953 170 43.356372833251953 171 43.356372833251953
		 172 43.356372833251953 173 43.356372833251953 174 43.356372833251953 175 43.356372833251953;
createNode animCurveTA -n "J_wrist_L_rotateX";
	rename -uid "50E7A3CE-4AF1-1997-EF07-40AA8D501594";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -360 2 -356.98090126338622 3 -361.92104406053215
		 4 -367.26626916592136 5 -365.73342307579918 6 -362.21660487856195 7 -360.79903399489251
		 8 -526.59568896484348 9 -528.93146878158166 10 -589.04017101002466 11 -608.14220335694392
		 12 -602.96955407496876 13 -612.05624091230163 14 -624.47400201820847 15 -627.35516357421875
		 16 -619.9717106974075 17 -615.51151896698616 18 -611.2113803710937 19 -603.17211019492663
		 20 -593.2613061168438 21 -585.86732700386835 22 -585.8145634657152 23 -589.64982607575485
		 24 -590.7791748046875 25 -590.7791748046875 26 -590.7791748046875 27 -590.7791748046875
		 28 -590.7791748046875 29 -590.7791748046875 30 -590.7791748046875 31 -590.7791748046875
		 32 -590.7791748046875 33 -590.7791748046875 34 -590.7791748046875 38 -540 39 -535.90624371016111
		 40 -529.1023195835038 41 -519.72929077148478 42 -507.06382236734959 43 -489.42455871258869
		 44 -467.59729099024617 45 -448.51581939904736 46 -437.46664340544754 47 -426.68652832031268
		 48 -408.9950948624915 49 -383.378792149292 50 -354.47838648769022 51 -325.78641506568624
		 52 -295.90696520061971 53 -272.09781921386639 54 -258.07207456305889 55 -258.6881353610292
		 56 -260.29537963867188 57 -283.79997982136138 58 -455.83192801910769 59 -525.4087162850833
		 60 -384.50353762942581 61 -533.33716936633073 62 -527.00221313352006 63 -523.03059497856623
		 64 -400.35836568949924 65 -227.33976989288746 66 -230.77914428710935 67 -230.77914428710935
		 68 -230.77914428710935 69 -230.77914428710935 70 -230.77914428710935 71 -230.77914428710935
		 72 -230.77914428710935 73 -230.77914428710935 74 -230.77914428710935 75 -230.77914428710935
		 76 -230.77914428710935 80 -360 81 -351.20380664844367 82 -199.50251913520214 83 -186.28309764686915
		 84 -179.04294205443716 85 -178.74518496305762 86 -180.83834945153217 87 -187.27190095239743
		 88 -199.53270450721109 89 -215.36661489496464 90 -231.33906258890599 91 -240.78798904418946
		 92 -241.98215745994023 93 -242.39161410881229 94 -245.17479843706676 95 -250.36645481471626
		 96 -250.5815808797698 97 -256.7094355174483 98 -393.84742818964753 99 -391.29432480304757
		 100 -384.24696574542389 101 -266.98865956805997 102 -268.70559692382812 103 -263.56315301684936
		 104 -259.95844824008543 105 -259.12958512189442 106 -264.78876343618128 107 -267.13953534350759
		 108 -366.49560081013533 109 -419.34163428574703 110 -367.46547769523471 111 -356.37493896484375
		 112 -356.37493896484375 113 -356.37493896484375 114 -356.37493896484375 115 -356.37493896484375
		 116 -356.37493896484375 117 -356.37493896484375 118 -356.37493896484375 119 -356.37493896484375
		 120 -356.37493896484375 121 -356.37493896484375 122 -356.37493896484375 123 -356.37493896484375
		 127 -180 128 -173.1733570298957 129 -168.69047472961574 130 -166.58915411855088 131 -166.21071586069769
		 132 -165.79504434571302 133 -162.9186118825277 134 -156.82562232026615 135 -149.46110153996253
		 136 -142.37181175340967 137 -314.90315704481952 138 -304.10056870996453 139 -288.18713139125276
		 140 -270.37565527343719 141 -250.96693472670825 142 -233.98289182341151 143 -220.02712727791933
		 144 -197.47667263407106 145 -163.71628061171251 146 -125.63282422348968 147 -179.48119488101835
		 148 -265.1031913804037 149 -256.88287850362434 150 -251.07032884089813 151 -200.09201727349776
		 152 -76.816078929771422 153 -80.295387268066406 154 -113.47117486273279 155 -324.24985736992744
		 156 -179.46477472885277 157 -182.29583370694669 158 -181.70099220774779 159 -177.53528168169012
		 160 -170.5312827326328 161 -343.61626891681135 162 -173.09523396623047 163 -176.37492370605469
		 164 -176.37492370605469 165 -176.37492370605469 166 -176.37492370605469 167 -176.37492370605469
		 168 -176.37492370605469 169 -176.37492370605469 170 -176.37492370605469 171 -176.37492370605469
		 172 -176.37492370605469 173 -176.37492370605469 174 -176.37492370605469 175 -176.37492370605469;
createNode animCurveTA -n "J_wrist_L_rotateY";
	rename -uid "10FDA7FA-456F-5CCD-05E5-AEAAA08AAA72";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -1440 2 -1445.494524945525 3 -1449.4161373589964
		 4 -1449.7895545861379 5 -1445.4884974080819 6 -1433.8086205727718 7 -1419.1158667950299
		 8 -1264.2606406250004 9 -1249.0131736349513 10 -1229.4095359929402 11 -1251.1375047592892
		 12 -1263.0473938505211 13 -1257.3665670667374 14 -1248.0062536415567 15 -1240.7183837890625
		 16 -1233.3161367439736 17 -1227.9987123525191 18 -1225.5594035644533 19 -1224.9815003758645
		 20 -1226.2210843264006 21 -1230.1831293400357 22 -1234.8879718563574 23 -1237.1662852488405
		 24 -1237.3839111328125 25 -1237.3839111328125 26 -1237.3839111328125 27 -1237.3839111328125
		 28 -1237.3839111328125 29 -1237.3839111328125 30 -1237.3839111328125 31 -1237.3839111328125
		 32 -1237.3839111328125 33 -1237.3839111328125 34 -1237.3839111328125 38 -1260 39 -1267.608881254235
		 40 -1269.6517269963892 41 -1270.4760937499998 42 -1271.4244373372396 43 -1272.6006826273085
		 44 -1271.1744152564224 45 -1262.9205194648166 46 -1250.4614805242322 47 -1236.7732128906252
		 48 -1219.3574075877923 49 -1202.6196739897443 50 -1191.9773057207385 51 -1187.6621815425326
		 52 -1187.2792091413223 53 -1189.3978076171877 54 -1194.7884909751012 55 -1209.1848915598346
		 56 -1222.301513671875 57 -1197.2341234422504 58 -1191.7192473244236 59 -1259.5285731381791
		 60 -1407.5246548895741 61 -1258.6690636073524 62 -1251.3235611879518 63 -1248.9532313768036
		 64 -1122.8772054563331 65 -1236.6740312981119 66 -1237.3839111328125 67 -1237.3839111328125
		 68 -1237.3839111328125 69 -1237.3839111328125 70 -1237.3839111328125 71 -1237.3839111328125
		 72 -1237.3839111328125 73 -1237.3839111328125 74 -1237.3839111328125 75 -1237.3839111328125
		 76 -1237.3839111328125 80 -1440 81 -1460.721113831454 82 -1610.8354388525829 83 -1616.7964866415009
		 84 -1620.5491496386887 85 -1615.379446300896 86 -1607.5857071846683 87 -1603.2921969729055
		 88 -1601.7029907596614 89 -1596.6875949124703 90 -1592.6155162712669 91 -1595.6828063964845
		 92 -1605.1362698775831 93 -1617.3447159783502 94 -1628.2107059860234 95 -1633.1168052752748
		 96 -1620.1338580514305 97 -1582.1075893583743 98 -1476.4827500207602 99 -1477.5124604965522
		 100 -1498.2756139119424 101 -1628.8436950538273 102 -1649.930908203125 103 -1648.8394605594558
		 104 -1648.386909603093 105 -1647.4930832111593 106 -1635.0921104278561 107 -1607.0866664903087
		 108 -1502.3112126303433 109 -1386.6336616119636 110 -1409.8933544498341 111 -1420.717041015625
		 112 -1420.717041015625 113 -1420.717041015625 114 -1420.717041015625 115 -1420.717041015625
		 116 -1420.717041015625 117 -1420.717041015625 118 -1420.717041015625 119 -1420.717041015625
		 120 -1420.717041015625 121 -1420.717041015625 122 -1420.717041015625 123 -1420.717041015625
		 127 -1260 128 -1264.8682646054635 129 -1268.3097948463596 130 -1270.2324492019861
		 131 -1271.1640421545328 132 -1271.8477221726398 133 -1272.3583191981932 134 -1271.3507144385098
		 135 -1268.8590630264284 136 -1266.5742075500491 137 -1434.0283011261299 138 -1433.5321514227735
		 139 -1438.0284265790667 140 -1454.2767753906255 141 -1472.1726815248869 142 -1482.5167429212713
		 143 -1492.2822564915248 144 -1501.9340352333747 145 -1508.8731538720162 146 -1510.0476224782517
		 147 -1529.8470396841624 148 -1558.0692122027338 149 -1561.4344063485592 150 -1563.297364826436
		 151 -1542.6546035964313 152 -1485.800296931468 153 -1477.698486328125 154 -1524.6767091545014
		 155 -1458.5449055748727 156 -1266.4135140171697 157 -1272.3030500335694 158 -1280.2569947803522
		 159 -1287.6793311047716 160 -1292.2392417227816 161 -1406.3180428321994 162 -1283.1595307783271
		 163 -1279.282958984375 164 -1279.282958984375 165 -1279.282958984375 166 -1279.282958984375
		 167 -1279.282958984375 168 -1279.282958984375 169 -1279.282958984375 170 -1279.282958984375
		 171 -1279.282958984375 172 -1279.282958984375 173 -1279.282958984375 174 -1279.282958984375
		 175 -1279.282958984375;
createNode animCurveTA -n "J_wrist_L_rotateZ";
	rename -uid "7B7566E1-45E6-C618-195B-CBAACB371538";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -360 2 -356.83727099277212 3 -358.89877736274576
		 4 -362.78350434157966 5 -364.84814379937308 6 -369.99305179323449 7 -355.7903116339495
		 8 -208.42025061035079 9 -228.96892346755146 10 -205.56646197697864 11 -181.9990542243126
		 12 -179.30593834705743 13 -180.1473549237933 14 -182.31385277635223 15 -185.15020751953125
		 16 -187.20698151169992 17 -187.93663676857463 18 -190.65833001708981 19 -197.7432770114041
		 20 -208.28790953880102 21 -221.21580537412584 22 -233.28933060352179 23 -242.02365859025142
		 24 -243.91632080078122 25 -243.91632080078122 26 -243.91632080078122 27 -243.91632080078122
		 28 -243.91632080078122 29 -243.91632080078122 30 -243.91632080078122 31 -243.91632080078122
		 32 -243.91632080078122 33 -243.91632080078122 34 -243.91632080078122 38 -180 39 -188.10062884433253
		 40 -192.34207472441798 41 -192.67291870117197 42 -188.94441158803278 43 -177.79782658537329
		 44 -156.40051599689465 45 -131.9913576244933 46 -114.08783036240469 47 -106.31184265136723
		 48 -106.95832918338367 49 -116.03307103635775 50 -130.43024579256956 51 -145.95779720372647
		 52 -164.0346297808791 53 -177.87994598388715 54 -185.51396085928576 55 -186.35100449254568
		 56 -187.99673461914062 57 -161.77906997894382 58 21.917987806268883 59 98.308157306301538
		 60 -106.39509583111176 61 -254.64495442526697 62 -251.34799275817355 63 -245.79847615018218
		 64 -88.379402509912964 65 -243.2313065455885 66 -243.91632080078122 67 -243.91632080078122
		 68 -243.91632080078122 69 -243.91632080078122 70 -243.91632080078122 71 -243.91632080078122
		 72 -243.91632080078122 73 -243.91632080078122 74 -243.91632080078122 75 -243.91632080078122
		 76 -243.91632080078122 80 -360 81 -385.88611575185644 82 -554.25159965242608 83 -538.36268004151452
		 84 -526.00213706233251 85 -519.02544007515428 86 -519.44287077157674 87 -525.2807239766023
		 88 -527.16815156568157 89 -522.3924150177312 90 -518.65708150850674 91 -520.0501831054687
		 92 -525.58211808504382 93 -533.74720219893709 94 -544.72920174509193 95 -556.96461017196032
		 96 -565.77506456777314 97 -556.82335957118346 98 -415.69576854012928 99 -417.79057966042859
		 100 -430.86119503059746 101 -556.73196437290733 102 -553.36138916015625 103 -550.87767395984883
		 104 -549.88762524855213 105 -549.79508813274151 106 -551.31249997929172 107 -560.98522093976612
		 108 -465.70841494735407 109 -497.9887180000307 110 -456.8982946401614 111 -447.67282104492188
		 112 -447.67282104492188 113 -447.67282104492188 114 -447.67282104492188 115 -447.67282104492188
		 116 -447.67282104492188 117 -447.67282104492188 118 -447.67282104492188 119 -447.67282104492188
		 120 -447.67282104492188 121 -447.67282104492188 122 -447.67282104492188 123 -447.67282104492188
		 127 -180 128 -176.98907889035297 129 -171.36231015409066 130 -164.56478320721877
		 131 -158.14894326075057 132 -153.25848846449824 133 -149.12189777358051 134 -141.09441089199373
		 135 -128.05301690820849 136 -112.1588016044082 137 -275.3229901051036 138 -258.67938767160763
		 139 -240.22367181777955 140 -229.67087414550775 141 -238.34257762279017 142 -256.72692053277189
		 143 -272.34725887734544 144 -291.44054997427429 145 -318.49007103573581 146 -349.1992242317196
		 147 -289.49902239927906 148 -199.63013057420685 149 -204.13871421486988 150 -206.00080173229682
		 151 -253.40687756492284 152 -374.62871707511425 153 -367.99673461914062 154 -330.40177213882174
		 155 -423.14373145030032 156 -623.25718055190532 157 -620.63221394057484 158 -617.64245185979212
		 159 -615.06674208932998 160 -612.64167663600165 161 -790.49034941887373 162 -624.12929719844476
		 163 -627.6728515625 164 -627.6728515625 165 -627.6728515625 166 -627.6728515625 167 -627.6728515625
		 168 -627.6728515625 169 -627.6728515625 170 -627.6728515625 171 -627.6728515625 172 -627.6728515625
		 173 -627.6728515625 174 -627.6728515625 175 -627.6728515625;
createNode animCurveTA -n "J_wrist_R_rotateX";
	rename -uid "2C1D80D6-44EF-9DFC-0E5B-E18C6CB7A5E1";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -900 2 -898.90886714597946 3 -896.44052912809411
		 4 -897.19817904839567 5 -905.55116931962004 6 -910.73728472845892 7 -916.37629125177284
		 8 -928.34588427734332 9 -941.290421165466 10 -946.27813257671551 11 -948.42624131027537
		 12 -969.20678986016367 13 -1122.4930700923358 14 -1078.3660815597846 15 -1076.3748779296875
		 16 -1076.2915856656443 17 -1075.7126300846023 18 -1075.3894028320312 19 -1075.4732485089983
		 20 -1075.6602502446078 21 -1075.9103109111136 22 -1076.1576284097164 23 -1076.336748447548
		 24 -1076.3748779296875 25 -1076.3748779296875 26 -1076.3748779296875 27 -1076.3748779296875
		 28 -1076.3748779296875 29 -1076.3748779296875 30 -1076.3748779296875 31 -1076.3748779296875
		 32 -1076.3748779296875 33 -1076.3748779296875 34 -1076.3748779296875 38 -1080 39 -1076.1251800326393
		 40 -1071.788590881763 41 -1067.7392944335938 42 -1063.7406929524736 43 -1060.0404125531254
		 44 -1191.0377199217037 45 -1222.945832622501 46 -1219.1276828754967 47 -1227.4519482421872
		 48 -1247.7134795560239 49 -1248.4631581420902 50 -1237.4045723005022 51 -1217.9350988423794
		 52 -1070.619747072803 53 -1090.3231396484387 54 -1111.7439669928528 55 -1122.3057056103107
		 56 -987.35516357421864 57 -973.45240393138977 58 -954.50123630186272 59 -944.30303554612749
		 60 -1113.4937952235209 61 -1093.5397640480517 62 -1076.9559302704483 63 -1076.8527372055053
		 64 -1082.4857391380774 65 -1080.1572489314176 66 -1076.3748779296875 67 -1076.3748779296875
		 68 -1076.3748779296875 69 -1076.3748779296875 70 -1076.3748779296875 71 -1076.3748779296875
		 72 -1076.3748779296875 73 -1076.3748779296875 74 -1076.3748779296875 75 -1076.3748779296875
		 76 -1076.3748779296875 80 -900 81 -1067.4614657881853 82 -1026.2007423956666 83 -885.66173962910955
		 84 -895.10321943155907 85 -894.94373025767015 86 -1027.581073937966 87 -1076.3563802602337
		 88 -1089.9318371077038 89 -1020.9062178473924 90 -820.99824461701826 91 -781.48867797851562
		 92 -833.12145316506769 93 -937.2539601769206 94 -1025.60308252143 95 -1074.3388343681802
		 96 -1069.8888569205151 97 -1037.3804808026259 98 -886.97966494673108 99 -928.72338156979174
		 100 -1031.6580624851615 101 -887.09901837666837 102 -896.37493896484386 103 -1006.1947860829847
		 104 -897.95560672770398 105 -898.40563709064406 106 -898.67550284303945 107 -897.71444389748092
		 108 -893.26497256098639 109 -945.68930682517873 110 -901.8606783280178 111 -896.37493896484386
		 112 -896.37493896484386 113 -896.37493896484386 114 -896.37493896484386 115 -896.37493896484386
		 116 -896.37493896484386 117 -896.37493896484386 118 -896.37493896484386 119 -896.37493896484386
		 120 -896.37493896484386 121 -896.37493896484386 122 -896.37493896484386 123 -896.37493896484386
		 127 -1080 128 -1076.9677388436453 129 -1073.6211027645707 130 -1070.1467226319087
		 131 -1065.9863853171212 132 -1059.9957059796393 133 -1050.6406254660678 134 -1037.5941744758454
		 135 -1024.3984416661949 136 -1014.3481719164172 137 -1007.1563743026888 138 -1000.1943480219164
		 139 -992.74892981392998 140 -989.18648779296859 141 -993.68360548478756 142 -997.94631603702896
		 143 -993.19301174490795 144 -980.36281685560425 145 -950.0231796241809 146 -915.61542383007168
		 147 -905.72288343006539 148 -894.51605895217619 149 -884.48897447227921 150 -892.20958776224882
		 151 -892.54976755983023 152 -899.13772317639837 153 -909.01531982421875 154 -906.45566583874802
		 155 -897.73505087062279 156 -895.6134596175109 157 -895.66750910223095 158 -895.78767432995244
		 159 -895.94558827082312 160 -896.11727860561041 161 -896.26657424342875 162 -896.35953264311706
		 163 -896.37493896484386 164 -896.37493896484386 165 -896.37493896484386 166 -896.37493896484386
		 167 -896.37493896484386 168 -896.37493896484386 169 -896.37493896484386 170 -896.37493896484386
		 171 -896.37493896484386 172 -896.37493896484386 173 -896.37493896484386 174 -896.37493896484386
		 175 -896.37493896484386;
createNode animCurveTA -n "J_wrist_R_rotateY";
	rename -uid "E7F64817-4C4F-A7F2-7F3A-7BBCD8506498";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -540 2 -541.34804009885215 3 -543.66314600465739
		 4 -542.41089099256021 5 -538.22912371385007 6 -539.84849654333937 7 -544.59311150764927
		 8 -549.16897949218742 9 -550.94163481238752 10 -550.71160444903205 11 -550.80144685628466
		 12 -562.90278158040167 13 -690.25153566524079 14 -724.03633624641247 15 -739.28289794921875
		 16 -738.91126256164239 17 -738.059440939767 18 -737.61573229980468 19 -737.7911089371662
		 20 -738.15602109522399 21 -738.59446325706949 22 -738.97915777100025 23 -739.23196777032342
		 24 -739.28289794921875 25 -739.28289794921875 26 -739.28289794921875 27 -739.28289794921875
		 28 -739.28289794921875 29 -739.28289794921875 30 -739.28289794921875 31 -739.28289794921875
		 32 -739.28289794921875 33 -739.28289794921875 34 -739.28289794921875 38 -720 39 -724.27203459862949
		 40 -727.7865673625713 41 -730.84802856445299 42 -733.76611548868834 43 -738.75417442249147
		 44 -839.51552215534286 45 -872.16630585007465 46 -887.79829016832036 47 -905.30022705078102
		 48 -909.41543634920731 49 -911.35306854777411 50 -928.66322056579554 51 -946.49733158688127
		 52 -1032.3773438268133 53 -1024.7713720703125 54 -1024.2429182855519 55 -1019.1535433589364
		 56 -919.28167724609375 57 -930.02970182260606 58 -947.19419114871948 59 -956.21323369707409
		 60 -1019.5001941488356 61 -1018.4113194661041 62 -1025.8094248165207 63 -1043.397826088262
		 64 -1065.6019333703168 65 -1090.4834926106985 66 -1099.2828369140625 67 -1099.2828369140625
		 68 -1099.2828369140625 69 -1099.2828369140625 70 -1099.2828369140625 71 -1099.2828369140625
		 72 -1099.2828369140625 73 -1099.2828369140625 74 -1099.2828369140625 75 -1099.2828369140625
		 76 -1099.2828369140625 80 -180 81 -358.78700421758867 82 -325.29738963971062 83 -172.59611396555994
		 84 -175.3039005286287 85 -183.20842076829649 86 -320.46717079769036 87 -369.42007034146036
		 88 -377.69780655417168 89 -283.73933994563299 90 -305.198957217491 91 -338.68152465820305
		 92 -299.92693945680332 93 -223.32227356788081 94 -323.35746092504814 95 -369.18544565060671
		 96 -367.49645559272005 97 -341.81064872060398 98 -199.64307582691717 99 -239.2339116345367
		 100 -385.47782209927891 101 -520.40706033979143 102 -520.71710205078125 103 -434.9027484655598
		 104 -524.6337242720731 105 -534.71019785822659 106 -530.68082120895383 107 -522.32388870768648
		 108 -513.42632266152316 109 -470.39312669995695 110 -505.36244555534103 111 -520.71710205078125
		 112 -520.71710205078125 113 -520.71710205078125 114 -520.71710205078125 115 -520.71710205078125
		 116 -520.71710205078125 117 -520.71710205078125 118 -520.71710205078125 119 -520.71710205078125
		 120 -520.71710205078125 121 -520.71710205078125 122 -520.71710205078125 123 -520.71710205078125
		 127 -1080 128 -1085.3285413139497 129 -1090.1116168307351 130 -1094.185452703359
		 131 -1097.6007481228057 132 -1100.5379584366158 133 -1102.55477378456 134 -1101.1002415264934
		 135 -1094.1424867508561 136 -1083.3200197448737 137 -1072.1151601518904 138 -1061.7810912392031
		 139 -1047.914094870431 140 -1032.2909589843748 141 -1021.4943078070659 142 -1018.6356729753456
		 143 -1016.4036669006347 144 -1010.9226311924727 145 -1004.7986695085381 146 -1001.8089871448594
		 147 -999.33919368074419 148 -992.54819758310134 149 -982.02471794291898 150 -969.85705077323155
		 151 -955.57985313109236 152 -938.39801035179062 153 -923.54217529296886 154 -904.25032099021951
		 155 -885.906074339263 156 -881.95225680957196 157 -881.84901731363925 158 -881.62993581688806
		 159 -881.35938191576065 160 -881.08741873864426 161 -880.8677706216306 162 -880.7379783694729
		 163 -880.71710205078125 164 -880.71710205078125 165 -880.71710205078125 166 -880.71710205078125
		 167 -880.71710205078125 168 -880.71710205078125 169 -880.71710205078125 170 -880.71710205078125
		 171 -880.71710205078125 172 -880.71710205078125 173 -880.71710205078125 174 -880.71710205078125
		 175 -880.71710205078125;
createNode animCurveTA -n "J_wrist_R_rotateZ";
	rename -uid "540B02DA-4061-C2BD-D6EE-09B479C7FB49";
	setAttr ".tan" 2;
	setAttr ".wgt" no;
	setAttr -s 166 ".ktv[0:165]"  1 -900 2 -898.66367060779396 3 -894.64976887558907
		 4 -889.51992726436265 5 -888.20831602462465 6 -893.27040100097634 7 -893.224810134265
		 8 -886.5535043945315 9 -883.89906389373994 10 -883.8911390379302 11 -882.97173413776216
		 12 -892.09625377157033 13 -1030.1899438422054 14 -993.09398503424188 15 -992.3271484375
		 16 -995.9461872369418 17 -999.11965374631313 18 -1000.3553593749999 19 -999.63374165998198
		 20 -998.05845137981487 21 -996.01071006948769 22 -994.03485554260453 23 -992.62554085660145
		 24 -992.3271484375 25 -992.3271484375 26 -992.3271484375 27 -992.3271484375 28 -992.3271484375
		 29 -992.3271484375 30 -992.3271484375 31 -992.3271484375 32 -992.3271484375 33 -992.3271484375
		 34 -992.3271484375 38 -1080 39 -1093.1545610787527 40 -1100.5757076885197 41 -1105.8483886718748
		 42 -1113.4110901489262 43 -1128.0188123363062 44 -1015.9017452817171 45 -1003.200897357969
		 46 -1023.1380648619461 47 -1038.2657910156247 48 -1068.9129550572588 49 -1095.048012377991
		 50 -1107.1989836672817 51 -1104.5856774203171 52 -967.27795283975308 53 -990.98052368164156
		 54 -1015.0046526989593 55 -1029.4872894122032 56 -894.84979248046875 57 -893.24522009651002
		 58 -886.59771714917633 59 -881.55835707450387 60 -1052.8013210723248 61 -1028.5844333396458
		 62 -1000.5238354684222 63 -985.76533714512459 64 -981.12827438393435 65 -987.29282178489575
		 66 -992.3271484375 67 -992.3271484375 68 -992.3271484375 69 -992.3271484375 70 -992.3271484375
		 71 -992.3271484375 72 -992.3271484375 73 -992.3271484375 74 -992.3271484375 75 -992.3271484375
		 76 -992.3271484375 80 -540 81 -370.7435871702055 82 -403.47120969037354 83 -545.7638109064427
		 84 -541.67076418278509 85 -536.44398823282677 86 -392.15715752465542 87 -351.86594010956441
		 88 -338.67723807569809 89 -413.94549812749415 90 -379.27572964649886 91 -365.2030120849609
		 92 -407.71651573750785 93 -496.97654252333695 94 -600.79103130888655 95 -649.33167495532916
		 96 -648.59615115730128 97 -668.41569925035844 98 -818.72709231204067 99 -785.91188624666097
		 100 -673.24404734941868 101 -821.13300049191423 102 -812.3271484375 103 -709.55516142304407
		 104 -822.62052465259774 105 -819.32372101063629 106 -820.75774639838085 107 -822.99794659343377
		 108 -825.27299762118594 109 -768.51134027785201 110 -807.59269413321044 111 -812.3271484375
		 112 -812.3271484375 113 -812.3271484375 114 -812.3271484375 115 -812.3271484375 116 -812.3271484375
		 117 -812.3271484375 118 -812.3271484375 119 -812.3271484375 120 -812.3271484375 121 -812.3271484375
		 122 -812.3271484375 123 -812.3271484375 127 -1080 128 -1083.5931474515953 129 -1084.4449901594824
		 130 -1083.9664101947083 131 -1083.8416291717738 132 -1085.9913759594351 133 -1092.728810277926
		 134 -1105.1228303438561 135 -1119.3322104294439 136 -1131.0328141959046 137 -1139.0900624644999
		 138 -1144.6259638806296 139 -1151.0030222211565 140 -1163.1274316406254 141 -1184.0684109270787
		 142 -1203.6947064773667 143 -1217.0484789210727 144 -1225.7548179605701 145 -1213.6210424163194
		 146 -1190.1400454459676 147 -1184.4597381984161 148 -1174.3180749994399 149 -1164.9335044091672
		 150 -1173.872410496303 151 -1173.7571687694212 152 -1174.1747674916585 153 -1174.7269287109375
		 154 -1173.0321212552647 155 -1176.8488797605346 156 -1178.3433051723559 157 -1177.8983085675923
		 158 -1176.9225633308254 159 -1175.6607874721085 160 -1174.3130529541224 161 -1173.1580332238334
		 162 -1172.4445777301398 163 -1172.3271484375 164 -1172.3271484375 165 -1172.3271484375
		 166 -1172.3271484375 167 -1172.3271484375 168 -1172.3271484375 169 -1172.3271484375
		 170 -1172.3271484375 171 -1172.3271484375 172 -1172.3271484375 173 -1172.3271484375
		 174 -1172.3271484375 175 -1172.3271484375;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "9B400C26-4A41-6156-5CF5-FD8B365D7963";
	setAttr ".b" -type "string" "// Maya Mel UI Configuration File.\n// No UI generated in batch mode.\n";
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "7AC1BBB6-4623-C029-88DC-7A81958C8FD9";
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
connectAttr "J_elbow_L.s" "J_rotor_L.is";
connectAttr "J_elbow_L.s" "J_brake_L.is";
connectAttr "J_brake_L_rotateX.o" "J_brake_L.rx";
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
connectAttr "J_elbow_R.s" "J_rotor_R.is";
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
connectAttr "J_ankle_L.s" "J_heel_wheel_L.is";
connectAttr "J_ankle_L.s" "J_heel_brake_L.is";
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
connectAttr "J_ankle_R.s" "J_heel_wheel_R.is";
connectAttr "J_ankle_R.s" "J_heel_brake_R.is";
connectAttr "J_pelvis.s" "J_hipCushion_R.is";
connectAttr "J_hipCushion_R_rotateX.o" "J_hipCushion_R.rx";
connectAttr "J_hipCushion_R_rotateY.o" "J_hipCushion_R.ry";
connectAttr "J_hipCushion_R_rotateZ.o" "J_hipCushion_R.rz";
connectAttr "J_pelvis.s" "J_cooler_1.is";
connectAttr "J_pelvis.s" "J_cooler_2.is";
connectAttr "J_pelvis.s" "J_cooler_3.is";
connectAttr "J_pelvis.s" "J_cooler_4.is";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
// End of 10_ChiLun.ma

/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: SurveyDataCleaning_60.do

Description: This do file cleans 60_data file and creates the database 60_cleaned
=========================================================================*/

clear all

* load data
import excel "${data}\raw\60_data.xlsx", first

* rename variables
	rename Formnumber formnumber
	rename A1CollegeName A1
	rename A2CourseName A2
	rename A3Gender A3
	rename A4Age A4
	rename A5Religion A5
	rename A6Socialcategory A6
	rename A7MaritalStatus A7 
	rename A8Yearofadmission A8
	rename A9Residentialaddress A9
	rename A10aPermanentaddresS A10_a
	rename A10bStatusofhouseatpermane A10_b
	rename A10cTypeofhouse A10_c
	rename A11HowmanyTVsdoesyourperma A11
	rename A12Howmanybedroomsarethere A12
	rename A13Howmanybathroomsarethere A13
	rename A14Howmanyrefrigeratorsdoes A14
	rename A15Howmanycomputersdoesyour A15
	rename A16Doyouhaveacomputerando A16
	rename B1a_m_1Mode1 B1a_m_1
	rename B1a_m_2Mode2 B1a_m_2
	rename B1a_m_3Mode3 B1a_m_3
	rename B1a_m_4Mode4 B1a_m_4
	//rename B1a_m_5Mode5 B1a_m_5
	rename B1a_l_1Landmark1 B1a_l_1
	rename B1a_l_2Landmark2 B1a_l_2
	rename B1a_l_3Landmark3 B1a_l_3
	rename B1a_l_4Landmark4 B1a_l_4
	rename B1a_l_5Landmark5 B1a_l_5
	//rename B1a_l_6Landmark6 B1a_l_6
	rename B1bUsuallywhattimedidyou B1_b
	rename B1cUsuallyhowmuchtimedid B1_c
	rename ReturningtohomejourneyMode1 B2a_m_1
	rename ReturningtohomejourneyMode2 B2a_m_2
	rename ReturningtohomejourneyMode3 B2a_m_3
	rename ReturningtohomejourneyMode4 B2a_m_4
	rename returnhomejourneyLandmark1 B2a_l_1
	rename returnhomejourneyLandmark2 B2a_l_2
	rename returnhomejourneyLandmark3 B2a_l_3
	rename returnhomejourneyLandmark4 B2a_l_4
	rename returnhomejourneyLandmark5 B2a_l_5
	rename B2bUsuallywhattimedidyou B2_b
	rename B2cUsuallyhowmuchtimedid B2_c
	rename B3Ifyourmodeoftravelinclud B3
	rename B4Ifyourmodeoftravelinclud B4
	rename B5Ifyourmodeoftravelinclud B5
	rename B6Ifyourmodeoftravelinclud B6
	rename B7Ifyourmodeoftravelinclud B7
	rename B8aLastsemesterhowoftendi B8_a
	rename B8bIfyoutraveledwithsomebo B8_b
	rename B9aHowmanycarsdoesyourper B9_a
	rename B9bOfthesecarshowmanycan B9_b
	rename B9c1ModelofCar1 B9_c_1
	rename B9c2ModelofCar2 B9_c_2
	rename B9c3ModelofCar3 B9_c_3	
	rename B10Howmanyscootersdoesyour B10
	rename B11Howmanymotorcyclesdoesyo B11
	rename B12Howmuchpocketmoneydoyou B12
	rename B13Howmuchdoyouspendontra B13
	rename C1Nameofthehighschoolyoug C1
	rename C2Addressofthehighschoolyo C2
	rename C3Typeofschool C3
	rename C4BoardofclassXIIexaminatio C4
	rename C5Bestoffourpercentageincla C5
	rename C6_aClassXIIsubjectlistEnte C6_a  
	rename C7aDidyoutakepartinextra C7_a
	rename C7bIfYESthenhowmanyhours C7_b
	rename C8Whichcoursesdidyouapplyt C8
	rename C9HowmanycollegesinDelhiUn C9
	rename C10Pleasemarkallthecollege C10
	rename C11aOutofthecollegesyou C11_a
	rename C11bRank1 C11_b_1
	rename C11bRank2 C11_b_2
	rename C11bRank3 C11_b_3
	rename C11bRank4 C11_b_4
	rename C11bRank5 C11_b_5          
	rename C12Whydidyouchoosethiscoll C12
	rename C13aHowmuchinfluencedidyou C13_a
	rename C13bWhataspectsofacollege C13_b
	rename C14Lastsemesterhowmanydays C14
	rename C15Lastsemesterinatypical C15
	rename C16Howmanyhoursdoyouspend C16
	rename C17aDoyoutakepartinextra C17_a
	rename C17bIfYESthenhowmanyhours C17_b
	rename C18Atwhatagedoyouexpectto C18
	rename C19Whatistheprobabilitythat C19
	rename C20Whatdoyouseeyourselfdoi C20
	rename D1Numberofmembersinhousehol D1
	rename D2Numberofsisters D2
	
	rename D3a1Ageofsister1inyears D3_a_1
	rename D3b1Currentoccupationofsist D3_b_1
	rename D3c1Nameofhighschoolattend D3_c_1
	rename D3d1Addressofthehighschool D3_d_1
	rename D3e1Areaofstudyinhighscho D3_e_1
	rename D3f1Bestoffoursubjectsperc D3_f_1
	rename D3g1Hasanysister1attendedc D3_g_1
	rename D3h1IfYESthenwhatisthena D3_h_1
	rename D3i1Whatisthecoursethatyo D3_i_1
	rename D3a2Ageofsister2inyears D3_a_2
	rename D3b2Currentoccupationofsist D3_b_2 
	rename D3c2Nameofhighschoolattend D3_c_2
	rename D3d2Addressofthehighschool D3_d_2
	rename D3e2Areaofstudyinhighscho D3_e_2
	rename D3f2Bestoffoursubjectsperc D3_f_2
	rename D3g2Hasanysister2attendedc D3_g_2
	rename D3h2IfYESthenwhatisthena  D3_h_2
	rename D3i2Whatisthecoursethatyo D3_i_2
	rename D3a3Ageofsister3inyears D3_a_3
	rename D3b3Currentoccupationofsist D3_b_3
	rename D3c3Nameofhighschoolattend D3_c_3
	rename D3d3Addressofthehighschool D3_d_3
	rename D3e3Areaofstudyinhighscho D3_e_3
	rename D3f3Bestoffoursubjectsperc D3_f_3
	rename D3g3Hasanysister3attendedc D3_g_3
	rename D3h3IfYESthenwhatisthena D3_h_3
	rename D3i3Whatisthecoursethatyo D3_i_3
	rename D3a4Ageofsister4inyears D3_a_4
	rename D3b4Currentoccupationofsist D3_b_4 
	rename D3c4Nameofhighschoolattend D3_c_4
	rename D3d4Addressofthehighschool D3_d_4
	rename D3e4Areaofstudyinhighscho D3_e_4
	rename D3f4Bestoffoursubjectsperc D3_f_4
	rename D3g4Hasanysister4attendedc D3_g_4
	rename D3h4IfYESthenwhatisthena D3_h_4
	rename D3i4Whatisthecoursethatyo D3_i_4
	rename D4NumberofBrothers D4
	rename D5a1AgeofBorther1inyears D5_a_1 
	rename D5b1Currentoccupationofbrot D5_b_1
	
	rename Nameofhighschoolattendedby D5_c_1
	rename Addressofthehighschoolatten D5_d_1
	rename Areaofstudyinhighschoolbro D5_e_1
	rename Bestoffoursubjectspercentage D5_f_1
	rename Hasanybrother1attendedcolleg D5_g_1
	rename IfYESthenwhatisthenameof D5_h_1
	rename Whatisthecoursethatyourbro D5_i_1
	rename Ageofbrother2inyears D5_a_2
	rename Currentoccupationofbrother2 D5_b_2 
	rename FC D5_c_2
	rename FD D5_d_2
	rename FE D5_e_2
	rename FF D5_f_2
	rename Hasanybrother2attendedcolleg D5_g_2
	rename FH D5_h_2
	rename FI D5_i_2
	rename Ageofbrother3inyears D5_a_3
	rename Currentoccupationofbrother3 D5_b_3
	rename FL D5_c_3
	rename FM D5_d_3
	rename FN D5_e_3
	rename FO D5_f_3
	rename Hasanybrother3attendedcolleg D5_g_3
	rename FQ D5_h_3
	rename FR D5_i_3
	rename Ageofbrother4inyears D5_a_4
	rename Currentoccupationofbrother4 D5_b_4
	rename FU D5_c_4
	rename FV D5_d_4
	rename FW D5_e_4
	rename FX D5_f_4
	rename Hasanybrother4attendedcolleg D5_g_4
	rename FZ D5_h_4
	rename GA D5_i_4
	rename D6Fathersmajoroccupationin D6
	rename D7Mothersmajoroccupationin D7
	rename D8Fathershighestlevelofedu D8
	rename D9Mothershighestlevelofedu D9
	rename E1SHOPPINGLOCATION E1
	rename E2MOVIESLOCATION E2
	rename E3EATOUTLOCATION E3
	rename F3a F3_a
	rename F3b F3_b
	rename F4Howmanytimesdoyouthinky F4
	rename F8Howmanytimesdoyouthinks F8 
	rename G3Howmanytimesdoyouthinks G3
	// rename RemarksHerepleasementionanyt Remarks
	
	//cap drop GX GY HA HB HC HD HE HF HG HH HI HJ HK HL HM HN

* RECODING VARIABLES *
* A1
	replace A1 = lower(A1)
	replace A1 = trim(A1)
	replace A1 = "60" if A1=="shivaji college"
	replace A1 = "60" if A1=="shivaji park"

* duplicates tag
duplicates tag formnumber, gen(tag)
tostring formnumber, replace
	
* pick one of the duplicate forms
drop if Timestamp=="26/2/2016  10:57:43 PM" & formnumber=="1" & tag==1
drop if Timestamp=="04mar2016 19:57:48" & formnumber=="10" & tag==1
drop if Timestamp=="25mar2016 22:24:10" & formnumber=="39" & tag==1
drop if Timestamp=="01apr2016 13:58:12" & formnumber=="139" & tag==1
drop if Timestamp=="02apr2016 20:55:59" & formnumber=="413" & tag==1
drop if Timestamp=="03apr2016 19:23:55" & formnumber=="428" & tag==1
drop if Timestamp=="31mar2016 23:53:01" & formnumber=="542" & tag==1
drop if Timestamp=="01apr2016 14:57:44" & formnumber=="557" & tag==1
drop if formnumber=="812"

* drop forms with no information
tostring A8, replace
drop if A2=="" & A3=="" & A4=="" & A8=="" & A9==""

* A2
	replace A2 =subinstr(A2, char(9), " ", .)

	replace A2=	"1"		if A2==	"b.a prog 1"
	replace A2=	"2"		if A2==	"b.com(h) 2"
	replace A2=	"3"		if A2==	"b.com(p) 3"
	replace A2=	"4"		if A2==	"bio_chem(h) 4"
	replace A2=	"5"		if A2==	"botany(h) 5"
	replace A2=	"6"		if A2==	"chemistry(h) 6"
	replace A2=	"7"		if A2==	"economics(h) 7"
	replace A2=	"8"		if A2==	"english(h) 8"
	replace A2=	"9"		if A2==	"geography(h) 9"
	replace A2=	"10"	if A2==	"hindi(h) 10"
	replace A2=	"11"	if A2==	"history(h) 11"
	replace A2=	"12"	if A2==	"life_science 12"
	replace A2=	"12"	if A2==	"life science 12"
	replace A2=	"13"	if A2==	"bsc_maths(h) 13"
	replace A2=	"14"	if A2==	"phy_sci(c.s) 14"
	replace A2=	"15"	if A2==	"phy_sci(chem) 15"
	replace A2=	"15"	if A2==	"phy sci(chem) 15"
	replace A2=	"16"	if A2==	"physics(h) 16"
	replace A2=	"17"	if A2==	"pol_sci(h) 17"
	replace A2=	"17"	if A2==	"pol sci(h) 17"
	replace A2=	"18"	if A2==	"sanskrit(h) 18"
	replace A2=	"19"	if A2==	"zoology(h) 19"
	replace A2=	"20"	if A2==	"ba_math(h) 20"
	replace A2=	"21"	if A2==	"journalism 21"
	replace A2=	"22"	if A2==	"music 22"
	replace A2=	"23"	if A2==	"bsc_statistics 23"
	replace A2=	"24"	if A2==	"bsc_physical_sciences 24"
	replace A2=	"24"	if A2==	"bsc physical sciences  24"
	replace A2=	"25"	if A2==	"psychology"
	
	replace A2="13" if A2=="B.Sc Math(H) CBCS"
	replace A2="19" if A2=="BSA. Zoology (h) "
	replace A2="19" if A2=="BSC( Zoology ) hons 1st year "
	replace A2="17" if A2=="Pol.Science (Hons)"
	replace A2="13" if A2=="bsc_maths(h) 12"
	replace A2="24" if A2=="bsc_physical_sciences  24"
	replace A2="6" if A2=="chemistry(h)"
	replace A2="7" if A2=="economics(h) 8"
	replace A2="8" if A2=="english(h) 9"
	
	* fill in the blanks using neighbouring forms
	replace A2="8" if formnumber=="175"
	replace A2="11" if formnumber=="392"
	replace A2="11" if formnumber=="554"
	replace A2="11" if formnumber=="592"
		
	destring A2, replace
	
	* generate stream following university guidelines (how they split the cut off lists)
	gen concentration = 1 if A2==1| A2==7| A2==8|A2==9| A2==10| A2==11| A2==17| A2==18| A2==21| A2==22|A2==25 // arts (incl BAP)
	replace concentration = 2 if A2==2| A2==3 // commerce
	replace concentration = 3 if A2==4| A2==5|A2==6| A2==12|A2==13|A2==14| A2==15|A2==16|A2==19| A2==20| A2==23| A2==24 // science


* A3
	replace A3= lower(A3)
	replace A3 = "1" if A3=="male"
	replace A3 = "2" if A3=="female"
	
	destring A3, replace
	
	gen d_fem = 0
	replace d_fem = 1 if A3==2

* create a unique id for each individual

	* standardizing form numbers
	tostring formnumber, replace
	gen zero="0"
	gen zero0="00"
	egen zerofn = concat(zero formnumber), punct("")
	egen zero0fn = concat(zero0 formnumber), punct("")
	replace formnumber = zerofn if length(formnumber)==2
	replace formnumber = zero0fn if length(formnumber)==1
	drop zero*
	
	egen studentid = concat(A1 formnumber), punct(_)
	order Timestamp studentid
	sort studentid
	
	cap drop tag
	duplicates tag studentid, gen(tag)
	bys studentid: gen id = _n
	egen dupid = concat(studentid id), punct(_)
	
	replace studentid = dupid if tag>0
	
* A4
	replace A4= lower(A4)
	replace A4="" if A4=="unknown"
	replace A4="" if A4=="not specified"
	replace A4="" if A4=="na"
	destring A4, replace

* A5
	replace A5 = lower(A5)
	replace A5 = trim(A5)
	replace	A5	=	"1"	if	A5	==	"hindu"
	replace	A5	=	"2"	if	A5	==	"muslim"
	replace	A5	=	"3"	if	A5	==	"christian"
	replace	A5	=	"4"	if	A5	==	"sikh"

	//replace A5 = "5" if A5=="buddhist"|A5=="buddhism"|A5=="jain"|A5=="jainism"|A5=="meetei"| ///
						//A5=="meitei"|A5=="meitei(assam)"| A5=="sanamahee"

	replace A5 = "999" if A5=="refusal to answer"
	replace A5 = "333" if A5=="na"

* A6
	replace A6 = lower(A6)
	replace A6 = trim(A6)
	replace	A6	=	"1"	if	A6	==	"general"
	replace	A6	=	"2"	if	A6	==	"sc"
	replace	A6	=	"3"	if	A6	==	"st"
	replace	A6	=	"4"	if	A6	==	"obc"

	replace A6 = "pwd" if A6=="ph"| A6=="physically handicapped"
	
	replace	A6	=	"5"	if	A6	==	"pwd"

	replace A6 = "999" if A6=="refusal to answer"
	
	//replace A6 = "5" if A6 =="ph"| A6=="physically handicapped"| A6 =="pwd"| ///
						//A6=="foreign quota"

* A7
	replace	A7	=	"1"	if	A7	==	"Single"
	replace	A7	=	"2"	if	A7	==	"Engaged"
	replace	A7	=	"3"	if	A7	==	"Married"

* A8
	tostring (A8), replace

	replace	A8	=	"1"	if	A8	==	"2013"
	replace	A8	=	"2"	if	A8	==	"2014"
	replace	A8	=	"3"	if	A8	==	"2015"
	replace	A8	=	"3"	if	A8	==	"2015-16"

	replace A8 = "1" if A8== "2012"
	
	* extrapolate missing years based on neighbouring forms
	replace A8="2" if studentid=="60_165" & A8=="."
	
* A10_a: mark perm add as missing if same as residential address
//replace A10_a="" if A10_a=="Same as A9"
tab A10_a

replace A10_a = lower(A10_a)
replace A10_a = "same as a9" if A10_a=="same as above"

gen d_moved = 0
replace d_moved = 1 if 	studentid=="60_031" | studentid=="60_101" | studentid=="60_115" | ///
						studentid=="60_153" | studentid=="60_189" | studentid=="60_313" | ///
						studentid=="60_422" | studentid=="60_485" | studentid=="60_535" 
						
replace d_moved = 2 if A10_a=="" & A9!=""
lab define moved 1 "moved within delhi" 2 "A10_a blank and A9 filled in"
lab values d_moved moved

replace A10_a = "same as a9" if A10_a=="" // assume blanks = same as A9

replace A10_a = A9 if studentid=="60_523"
replace A9="" if studentid=="60_523"
replace A9 = "" if studentid=="60_314"
replace A10_a = "Marehra, Uttar Pradesh 207401, India" if studentid=="60_314"
replace A10_a = A9 if studentid=="60_457"
replace A9 = "" if studentid=="60_457"
replace A10_a = A9 if studentid=="60_458"
replace A9 = "" if studentid=="60_458"
replace A10_a = A9 if studentid=="60_314"
replace A9 = "" if studentid=="60_314"

//br studentid A9 A10_a C2 if A10_a!="same as a9"

* checking the addresses manually
replace A10_a="same as a9" if studentid=="60_115" // went to school where he lives now
replace A10_a="same as a9" if studentid=="60_153" // been in delhi since school
replace A10_a="same as a9" if studentid=="60_270" //
replace A10_a="same as a9" if studentid=="60_422" // the same address
replace A10_a="same as a9" if studentid=="60_485" // the same address 
replace A10_a="same as a9" if studentid=="60_535"

gen d_delhires=0
replace d_delhires=1 if A10_a=="same as a9"

tab d_delhires d_fem

* data on non-delhi
//preserve
	
//	keep if d_delhires==0
//	keep studentid A9

//restore


* keep only delhiites
//keep if d_delhires==1

replace studentid = "60_259_1" if studentid=="60_259_2"
replace studentid = "60_554_1" if studentid=="60_554_2"

//export excel studentid A9 B1a* using "Survey data\Digitized data\SC\SC_delhistudents_add.xlsx" if d_delhires==1, firstrow(var) replace

* A10_b
	replace A10_b= lower(A10_b)
	
	replace	A10_b	=	"1"	if	A10_b	==	"owned"
	replace	A10_b	=	"2"	if	A10_b	==	"rented"
	replace	A10_b	=	"3"	if	A10_b	==	"allotted"

* A10_c
	replace A10_c= lower(A10_c)
	replace	A10_c	=	"1"	if	A10_c	==	"flat"
	replace	A10_c	=	"2"	if	A10_c	==	"independent house"

* A12
	tostring A12, replace	
	
* A13
	replace A13 = "333" if A13=="NA"
	destring A13, replace

* A14
	replace A14 = "333" if A14=="NA"
	replace A14 = "0" if A14=="no"
	destring A14, replace

* A15
	replace A15= lower(A15)
	replace A15= trim(A15)
	replace A15 = "0" if A15=="none"
	//destring A15, replace

* A16
	replace A16= lower(A16)
	replace	A16	=	"1"	if	A16	==	"none"
	replace	A16	=	"2"	if	A16	==	"computer"
	replace	A16	=	"3"	if	A16	==	"laptop"
	replace	A16	=	"4"	if	A16	==	"both"

* B1_a
	forval i=1/4{
		replace	B1a_m_`i'	=	"1"	if	B1a_m_`i'	==	"1 Auto"
		replace	B1a_m_`i'	=	"2"	if	B1a_m_`i'	==	"2 Car"
		replace	B1a_m_`i'	=	"3"	if	B1a_m_`i'	==	"3 Car pool"
		replace	B1a_m_`i'	=	"4"	if	B1a_m_`i'	==	"4 DTC bus"
		replace	B1a_m_`i'	=	"5"	if	B1a_m_`i'	==	"5 Metro"
		replace	B1a_m_`i'	=	"6"	if	B1a_m_`i'	==	"6 Motorcycle"
		replace	B1a_m_`i'	=	"7"	if	B1a_m_`i'	==	"7 Private Bus"
		replace	B1a_m_`i'	=	"8"	if	B1a_m_`i'	==	"8 Rickshaw"
		replace	B1a_m_`i'	=	"9"	if	B1a_m_`i'	==	"9 Scooter"
		replace	B1a_m_`i'	=	"10"	if	B1a_m_`i'	==	"10 Taxi/Uber"
		replace	B1a_m_`i'	=	"11"	if	B1a_m_`i'	==	"11 Walk"
		replace	B1a_m_`i'	=	"12"	if	B1a_m_`i'	==	"12 Other (specify)"
		
		replace	B1a_m_`i' = lower(B1a_m_`i')
		replace	B1a_m_`i' = trim(B1a_m_`i')
		replace	B1a_m_`i'	=	"1"	if	B1a_m_`i'	==	"auto"
		replace	B1a_m_`i'	=	"2"	if	B1a_m_`i'	==	"car"
		replace	B1a_m_`i'	=	"3"	if	B1a_m_`i'	==	"car pool"
		replace	B1a_m_`i'	=	"4"	if	B1a_m_`i'	==	"dtc bus"
		replace	B1a_m_`i'	=	"4"	if	B1a_m_`i'	==	"4 dtc bus"
		replace	B1a_m_`i'	=	"5"	if	B1a_m_`i'	==	"metro"
		replace	B1a_m_`i'	=	"5"	if	B1a_m_`i'	==	"5 metro"
		replace	B1a_m_`i'	=	"6"	if	B1a_m_`i'	==	"motorcycle"
		replace	B1a_m_`i'	=	"7"	if	B1a_m_`i'	==	"private bus"
		replace	B1a_m_`i'	=	"7"	if	B1a_m_`i'	==	"grameen seva"
		replace	B1a_m_`i'	=	"8"	if	B1a_m_`i'	==	"rickshaw"
		replace	B1a_m_`i'	=	"9"	if	B1a_m_`i'	==	"scooter"
		replace	B1a_m_`i'	=	"10"	if	B1a_m_`i'	==	"taxi/uber"
		replace	B1a_m_`i'	=	"11"	if	B1a_m_`i'	==	"walk"
		replace	B1a_m_`i'	=	"11"	if	B1a_m_`i'	==	"11 walk"
		replace	B1a_m_`i'	=	"12"	if	B1a_m_`i'	==	"train"
}


* B1_b
	gen zero = "0"

	
* B1_c and B2_c
	* working with a range of times
forval i = 1/2{
	replace B`i'_c = lower(B`i'_c)
	replace B`i'_c = subinstr(B`i'_c,	"[aprox]"	,""	, .)
	
	replace B`i'_c =  subinstr(B`i'_c,	"mins"	,""	, .)
	replace B`i'_c =  subinstr(B`i'_c,	"min"	,""	, .)
	replace B`i'_c =  subinstr(B`i'_c,	"hours"	,"h"	, .)
	replace B`i'_c =  subinstr(B`i'_c,	"hour"	,"h"	, .)	
	replace B`i'_c =  subinstr(B`i'_c,	"hrs"	,"h"	, .)
	replace B`i'_c =  subinstr(B`i'_c,	"hr"	,"h"	, .)
	replace B`i'_c =  subinstr(B`i'_c,	"."	,""	, .)
	
	split B`i'_c, p("h")
	rename B`i'_c1 B`i'_c_hr
	replace B`i'_c_hr = "" if regexm(B`i'_c, "h")!=1
	rename B`i'_c2 B`i'_c_min
	replace B`i'_c_min = B`i'_c if regexm(B`i'_c, "h")!=1
	
	destring B`i'_c_hr, replace
	
	split B`i'_c_min, p(" TO " "-" "/")
	
	
	cap destring B`i'_c_min1 B`i'_c_min2, replace
	cap egen mean_B1c = rowmean(B`i'_c_min1 B`i'_c_min2) if regexm(B`i'_c, "h")!=1
	tostring mean_B1c, replace
	cap replace B`i'_c_min = mean_B1c if B`i'_c_min2!=.
	
	destring B`i'_c_min, replace
	
	gen B`i'_c_num = 60* B`i'_c_hr + B`i'_c_min
	
	drop B`i'_c
	rename B`i'_c_num B`i'_c
}

//export excel studentid B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 A9 B1a_l_1 ///
//B1a_l_2 B1a_l_3 B1a_l_4 B1a_l_5 B5 using "Survey data\Digitized data\SC\SC_actual_route.xlsx", firstrow(var) replace */

* data on non-delhi students to be cleaned
/*preserve
	
	keep if d_delhires==0
	br studentid B1a_m_1 B1a_m_2	B1a_m_3	B1a_m_4	A9	B1a_l_1	B1a_l_2	B1a_l_3	B1a_l_4	B1a_l_5	B5 B1_c

restore*/	
	
* A9 and route cleaning
do "${stata}/subcode/cleanings/60_routeclean.do"

replace studentid = "60_554_2" if studentid=="60_554_1" & d_delhires==0 // this is non-delhi resident
replace studentid = "60_259_2" if studentid=="60_259_1" & d_delhires==0


drop if A9==""
replace B1a_l_1=A9

/*preserve
	replace A1 = "Shivaji College, Ring Road, Raja Garden,, Shivaji Enclave, Tagore Garden Extension, New Delhi, Delhi 110027"
	* re-doing for non-delhi students, remove if running for delhi or all students
	keep if d_delhires==0
	outsheet studentid A1 A9 B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 ///
	B1a_l_4 B1a_l_5 using "mike_update_2804\data\csvs\SC_nondel_actual_tr.csv", comma replace
restore*/


* B2_a
	forval i=1/4{
		replace	B2a_m_`i'	=	"1"	if	B2a_m_`i'	==	"1 Auto"
		replace	B2a_m_`i'	=	"2"	if	B2a_m_`i'	==	"2 Car"
		replace	B2a_m_`i'	=	"3"	if	B2a_m_`i'	==	"3 Car pool"
		replace	B2a_m_`i'	=	"4"	if	B2a_m_`i'	==	"4 DTC bus"
		replace	B2a_m_`i'	=	"5"	if	B2a_m_`i'	==	"5 Metro"
		replace	B2a_m_`i'	=	"6"	if	B2a_m_`i'	==	"6 Motorcycle"
		replace	B2a_m_`i'	=	"7"	if	B2a_m_`i'	==	"7 Private Bus"
		replace	B2a_m_`i'	=	"8"	if	B2a_m_`i'	==	"8 Rickshaw"
		replace	B2a_m_`i'	=	"9"	if	B2a_m_`i'	==	"9 Scooter"
		replace	B2a_m_`i'	=	"10"	if	B2a_m_`i'	==	"10 Taxi/Uber"
		replace	B2a_m_`i'	=	"11"	if	B2a_m_`i'	==	"11 Walk"
		replace	B2a_m_`i'	=	"12"	if	B2a_m_`i'	==	"12 Other (specify)"
		
		
		replace	B2a_m_`i' = lower(B2a_m_`i')
		replace	B2a_m_`i' = trim(B2a_m_`i')
		replace	B2a_m_`i'	=	"1"	if	B2a_m_`i'	==	"auto"
		replace	B2a_m_`i'	=	"2"	if	B2a_m_`i'	==	"car"
		replace	B2a_m_`i'	=	"3"	if	B2a_m_`i'	==	"car pool"
		replace	B2a_m_`i'	=	"4"	if	B2a_m_`i'	==	"dtc bus"
		replace	B2a_m_`i'	=	"4"	if	B2a_m_`i'	==	"4 dtc bus"
		replace	B2a_m_`i'	=	"5"	if	B2a_m_`i'	==	"metro"
		replace	B2a_m_`i'	=	"5"	if	B2a_m_`i'	==	"5 metro"
		replace	B2a_m_`i'	=	"6"	if	B2a_m_`i'	==	"motorcycle"
		replace	B2a_m_`i'	=	"7"	if	B2a_m_`i'	==	"private bus"
		replace	B2a_m_`i'	=	"7"	if	B2a_m_`i'	==	"grameen seva"
		replace	B2a_m_`i'	=	"8"	if	B2a_m_`i'	==	"rickshaw"
		replace	B2a_m_`i'	=	"9"	if	B2a_m_`i'	==	"scooter"
		replace	B2a_m_`i'	=	"10"	if	B2a_m_`i'	==	"taxi/uber"
		replace	B2a_m_`i'	=	"11"	if	B2a_m_`i'	==	"walk"
		replace	B2a_m_`i'	=	"11"	if	B2a_m_`i'	==	"11 walk"
		replace	B2a_m_`i'	=	"12"	if	B2a_m_`i'	==	"train"
}

* B2_b
	replace B2_b="1000" if B2_b=="10000"

	egen t2_b = concat(zero B2_b) if length(B2_b)==3
	replace B2_b = t2_b if length(B2_b)==3

	* working with a range of times
	split B2_b, p(" TO ")

	/*destring B1_b1 B1_b2, replace
	egen mean_B1b = rowmean(B1_b1 B1_b2)
	tostring mean_B1b, replace
	replace B1_b = mean_B1b if B1_b2!=. */

* B2_c
	* working with a range of times
	//split B2_c, p(" TO ")

	/*destring B2_c1 B2_c2, replace
	egen mean_B2c = rowmean(B2_c1 B2_c2)
	tostring mean_B2c, replace
	replace B2_c = mean_B2c if B2_c2!=. */

* B3
	replace B3 = lower(B3)
	replace B3 = trim(B3)
	replace	B3	=	"1"	if	B3	==	"self - sriven"
	replace	B3	=	"2"	if	B3	==	"driver"
	replace	B3	=	"3"	if	B3	==	"both"
	replace	B3	=	"1"	if	B3	==	"self-driven"

* B4
	replace	B4	=	trim(B4)
	replace	B4	=	lower(B4)
	replace	B4	=	subinstr(B4, " ", "",.)
	replace	B4	=	"1"	if	B4	==	"ladies"
	replace	B4	=	"2"	if	B4	==	"general"
	replace	B4	=	"3"	if	B4	==	"both"
	replace B4  = "3" if B4== "ladies,general"
	
* B6
	replace B6 = lower(B6)
	replace B6 = trim(B6)
	
	replace	B6	=	"1"	if	B6	==	"green cng bus"
	replace	B6	=	"2"	if	B6	==	"red ac bus"
	replace	B6	=	"3"	if	B6	==	"ladies special"
	replace	B6	=	"4"	if	B6	==	"u-special"
	replace	B6	=	"5"	if	B6	==	"orange clustre buses"
	replace	B6	=	"5"	if	B6	==	"orange cluster buses"
	replace	B6	=	"5"	if	B6	== "delhi transit orange buses"
	replace	B6	=	"5"	if	B6	== "delhi transit cluster bus" 
	replace	B6	=	"5"	if	B6	==	"cluster buses"
	replace	B6	=	"5"	if	B6	==	"cluster bus"
	replace	B6	=	"5"	if	B6	==	"cluster"
	replace	B6	=	"5"	if	B6	==	"orange"
	
	
	* find and replace in case of multiple selections
	replace B6 = subinstr(B6, "green cng bus", "1", .)
	replace B6 = subinstr(B6, "red ac bus", "2", .)
	replace B6 = subinstr(B6, "ladies special", "3", .)
	replace B6 = subinstr(B6, "u-special", "4", .)
	
	replace B6 = subinstr(B6, "orange clustre buses", "5", .)
	replace B6 = subinstr(B6, "orange cluster buses", "5", .)
	replace B6 = subinstr(B6, "delhi transit orange buses", "5", .)
	replace B6 = subinstr(B6, "delhi transit cluster bus" , "5", .)
	replace B6 = subinstr(B6, "cluster buses", "5", .)
	replace B6 = subinstr(B6, "cluster bus", "5", .)
	replace B6 = subinstr(B6, "cluster", "5", .)
	replace B6 = subinstr(B6, "orange", "5", .)
	replace B6 = subinstr(B6, "5 588", "5", .)
	
	replace B6 = subinstr(B6, "transit bus", "6", .)
	replace B6 = subinstr(B6, "cgo complex special", "6", .)
	
* B8_a
	replace B8_a = lower(B8_a)
	replace B8_a = trim(B8_a)
	replace	B8_a	=	"1"	if	B8_a	==	"always"
	replace	B8_a	=	"2"	if	B8_a	==	"mostly"
	replace	B8_a	=	"3"	if	B8_a	==	"sometimes"
	replace	B8_a	=	"4"	if	B8_a	==	"never"

* B8_b	
	replace B8_b = lower(B8_b)
	replace B8_b = trim(B8_b)
	replace	B8_b	=	"1"	if	B8_b	==	"friends"
	replace	B8_b	=	"1"	if	B8_b	==	"friends"
	replace	B8_b	=	"2"	if	B8_b	==	"neighbors"
	replace	B8_b	=	"3"	if	B8_b	==	"parents"
	replace	B8_b	=	"4"	if	B8_b	==	"siblings"
	replace	B8_b	=	"5"	if	B8_b	==	"relative"
	
	replace B8_b = "333" if B8_b == "na" | B8_b == "alone"| ///
	B8_b=="not applicable"|B8_b=="none"| B8_b=="no"| B8_b=="0"
	
	* find and replace in case of multiple selections
	replace B8_b = subinstr(B8_b, "girlfriend", "1", .)
	replace B8_b = subinstr(B8_b, "gf", "1", .)
	replace B8_b = subinstr(B8_b, "classmates", "1", .)
	replace B8_b = subinstr(B8_b, "roommate", "1", .)
	replace B8_b = subinstr(B8_b, "friends", "1", .)
	
	replace B8_b = subinstr(B8_b, "neighbors", "2", .)
	replace B8_b = subinstr(B8_b, "parents", "3", .)
	replace B8_b = subinstr(B8_b, "siblings", "4", .)
	replace B8_b = subinstr(B8_b, "relative", "5", .)
	
* C3
	replace C3 = lower(C3)

	replace	C3	=	"1"	if	C3	==	"private coeducational school"
	replace	C3	=	"2"	if	C3	==	"private all-boys school"
	replace	C3	=	"3"	if	C3	==	"private all-girls school"
	replace	C3	=	"4"	if	C3	==	"government coeducational school"
	replace	C3	=	"5"	if	C3	==	"government all-boys school"
	replace	C3	=	"6"	if	C3	==	"government all-girls school"

* C4
	replace	C4	=	"1"	if	C4	==	"CBSE"	
	replace	C4	=	"2"	if	C4	==	"ICSE"
	
* C5
	/*replace C5 = lower(C5)
	
	replace C5= substr(C5,1,5) if length(C5)>=16
	replace C5 = "999" if C5 =="refusal to answer"
	replace C5 = "999" if C5 =="refus"
	replace C5 = "333" if C5 =="na"
	
	replace C5="" if C5=="999"
	replace C5="" if C5=="333"
	
	destring C5, replace */

* subjects	
local sublist Accountancy Biology Biotechnology BusinessStudies Chemistry ///
ComputerScience Economics English EnglishCore EnglishElective Geography Hindi ///
History HomeScience Mathematics Philosphy PhysicalEducation Physics ///
PoliticalScience Psychology Sociology //Other	
	
foreach sub of local sublist{
	tostring `sub', replace
	replace `sub' = "." if regexm(`sub',"[0-9]$")!=1
	destring `sub', replace
}	

* not included in postclean
gen notcomplete = 1 if studentid ==  "60_020" | studentid ==  "60_101"

* to ensure append
tostring C9, replace
tostring D3_f_2, replace
tostring D3_a_3, replace
tostring D3_f_3, replace
tostring D3_f_4, replace
tostring D3_a_4, replace
tostring D4, replace
tostring D5_a_1, replace
tostring D5_a_2, replace
tostring D5_f_2, replace
tostring D5_a_3, replace
tostring D5_f_3, replace
tostring D5_a_4, replace
tostring D5_f_4, replace
tostring Remarks, replace

drop Timestamp

* to ensure merge
tostring B1_c, replace
tostring B2_c, replace

foreach var in C12 C13_b{
	replace `var' = lower(`var')
	gen d_qual_`var' = 0
	replace d_qual_`var' = 1 if regexm(`var', "quality")==1|regexm(`var', "faculty")==1

	gen d_access_`var' = 0
	replace d_access_`var' = 1 if regexm(`var', "access/ travel cost")==1| regexm(`var', "distance")==1 |  regexm(`var', "near")==1| ///
								  regexm(`var', "location")==1| regexm(`var', "close")==1| regexm(`var', "north campus")==1			

	gen d_saf_`var' = 0
	replace d_saf_`var' = 1 if regexm(`var', "safe transit")==1| regexm(`var', "safe from sexual harassment")==1

	gen d_rep_`var' = 0
	replace d_rep_`var' = 1 if regexm(`var', "reputation")==1| regexm(`var', "good ranking")==1

	gen d_fee_`var' = 0
	replace d_fee_`var' = 1 if regexm(`var', "college fees")==1

	gen d_co_`var' = 0
	replace d_co_`var' = 1 if regexm(`var', "cutoff")==1| regexm(`var', "cut-off")==1 | regexm(`var', "lack of options")==1| ///
							  regexm(`var', "off")==1 | regexm(`var', "no choice")==1
							  
	gen d_fr_`var' = 0
	replace d_fr_`var' = 1 if regexm(`var', "friend")==1
	
	gen d_gc_`var' = 0
	replace d_gc_`var' = 1 if regexm(`var', "girls college")==1
	
}

save "${data}\coded\60_cleaned.dta", replace	

/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: SurveyDataCleaning_14.do

Description: This do file cleans the 14_data file and creates the database data\coded\14_cleaned.dta
=========================================================================*/

clear all

* load data
import excel "${data}\raw\14_data.xlsx", first

* change all variable names to uppercase
foreach var of varlist _all {
	
	local new_var=upper("`var'")
	rename `var' `new_var'

}

* formnumber
gen formnumber=substr(ID_NO,-3,3) if length(ID_NO)==7
replace formnumber=substr(ID_NO,-4,4) if length(ID_NO)==8

gen ph="ph"
egen ph_fn = concat(ph formnumber) if regexm(formnumber,"-")
replace formnumber = ph_fn if regexm(formnumber,"-")
replace formnumber = subinstr(formnumber, "ph-", "ph_", .) 

* check for duplicates
duplicates tag formnumber, gen(tag)
tab tag

* RECODING VARIABLES *
* A1
	replace A1 = "14" if A1=="Delhi College of Art and Commerce"
	
* create a unique id for each individual

	* standardizing form numbers	
	egen studentid = concat(A1 formnumber), punct(_)
	order studentid
	sort studentid
	drop ID_NO

* A2
	replace A2=	"1"		if A2==	"B.A. (Program)"
	replace A2=	"1"		if A2==	"BA H"
	replace A2=	"2"		if A2==	"B.Com. (Hons.)"
	replace A2=	"3"		if A2==	"B. Com. (Program)"
	replace A2=	"3"		if A2=="B.Com (Prog.)"
	replace A2=	"7"		if A2==	"Economics (Hons.)"
	replace A2=	"8"		if A2==	"English (Hons.)"
	replace A2=	"11"	if A2==	"History (Hons.)"
	replace A2=	"17"	if A2==	"Pol. Science (Hons.)"
	replace A2=	"21"	if A2==	"B.A. (Hons.) Journalism"
	
	destring A2, replace
* generate stream following university guidelines (how they split the cut off lists)
	gen concentration = 1 if A2==1| A2==7| A2==8|A2==9| A2==10| A2==11| A2==17| A2==18| A2==21| A2==22|A2==25 // arts (incl BAP)
	replace concentration = 2 if A2==2| A2==3 // commerce
	replace concentration = 3 if A2==4| A2==5|A2==6| A2==12|A2==13|A2==14| A2==15|A2==16|A2==19| A2==20| A2==23| A2==24 // science

	
* A3
	gen d_fem = 0
	replace d_fem = 1 if A3==2	
	
* A5
rename A5_OTHER A5_other	

* A6 other
// no observations
drop A6_OTHER

* A7
rename A7_OTHER A7_other

* drop other options
//drop *OTHER

* A8
replace A8=2 if A8==5 // this is a typo at the time of digitization

* A9
egen A9 = concat(A9A A9B A9C), punct(, )
drop A9A A9B A9C
	
* A10
egen A10_a = concat(A10A_1 A10A_2 A10A_3), punct(, )	
replace A10_a = lower(A10_a)
replace A10_a = trim(A10_a)
replace A10_a = "" if A10_a==",,"
replace A10_a = "" if A10_a==",,."
drop A10A*

gen d_moved = 0
replace d_moved = 1 if 	studentid=="14_043" | studentid=="14_376" | ///
						studentid=="14_426" | studentid=="14_445" | studentid=="14_452" | ///
						studentid=="14_276" 
replace d_moved = 2 if studentid=="14_151" | studentid=="14_251" | studentid=="14_263"
lab define moved 1 "moved within delhi" 2 "A10_a blank and A9 filled in"
lab values d_moved moved

replace A10_a="same as a9" if A10_a=="" // assume blanks = same as A9

//br studentid A9 A10_a if A10_a!="same as a9"

* students not from Delhi to check if some have been missed
//br studentid A9 A10_a if A10_a!="same as a9"

* checking the addresses manually
replace A10_a = "same as a9" if studentid=="14_043"
replace A9 = A10_a if studentid=="14_151"
replace A10_a = "same as a9" if studentid=="14_151"

replace A9 = A10_a if studentid=="14_251"
replace A10_a = "same as a9" if studentid=="14_251"

replace A9 = "Sector 21, Noida 201301" if studentid=="14_263"
replace A10_a = "same as a9" if studentid=="14_263"

replace A9 = "Ramakrishna Ashram Marg, New Delhi, Delhi" if studentid=="14_274"
replace A10_a = "same as a9" if studentid=="14_274"

replace A10_a = "same as a9" if studentid=="14_376" // lives in ghaziabad, used to live in Surajmal vihar and did schooling in Preet vihar
replace A10_a = "same as a9" if studentid=="14_426" // lived in Dhaula Kuan officers enclave before this
replace A10_a = "same as a9" if studentid=="14_445"
replace A10_a = "same as a9" if studentid=="14_452"

drop if A9==",,."

* incomplete form
drop if studentid=="14_180"

gen d_delhires=0
replace d_delhires=1 if A10_a=="same as a9"

* A10_b
rename A10B A10_b

* A10_c
rename A10C A10_c

* B1_a etc	
* clean the route variables
drop QB1_A_LAND1_D // they have no obs
drop QB1_A_LAND1_E

//br if QB1_A_LAND1_B!=""
replace QB1_A_LAND2_B=QB1_A_LAND2_A if QB1_A_LAND1_B!=""
replace QB1_A_LAND2_A=QB1_A_LAND1_B if QB1_A_LAND1_B!=""

//br if QB1_A_LAND1_C!=""
replace QB1_A_LAND1_C="" if QB1_A_LAND1_C!=""

drop QB1_A_LAND1_B // they have no obs
drop QB1_A_LAND1_C

drop QB1_A_LAND2_E // all say DCAC

* renaming variables
rename QB1_A_MODE_A B1a_m_1
rename QB1_A_MODE_B B1a_m_2
rename QB1_A_MODE_C B1a_m_3
rename QB1_A_MODE_D B1a_m_4
rename QB1_A_MODE_E B1a_m_5
rename QB1_A_LAND1_A B1a_l_1

rename QB1_A_LAND2_A B1a_l_2
rename QB1_A_LAND2_B B1a_l_3
rename QB1_A_LAND2_C B1a_l_4
rename QB1_A_LAND2_D B1a_l_5

* code from MSC
* B1_b
egen B1_b = concat(QB1_B_1 QB1_B_2), punct(" ")

* B1_c
gen B1_c = (QB1_C_1*60)+ QB1_C_2

drop QB1_*

* B2_a etc
rename QB2_A_MODE_A B2a_m_1
rename QB2_A_MODE_B B2a_m_2
rename QB2_A_MODE_C B2a_m_3
rename QB2_A_MODE_D B2a_m_4

drop QB2_A_MODE_E

gen B2a_l_1 = ""
replace B2a_l_1 = QB2_A_LAND1_A if QB2_A_LAND1_A!=""

gen B2a_l_2 = QB2_A_LAND1_B if QB2_A_LAND1_B!=""
replace B2a_l_2 = QB2_A_LAND2_A if B2a_l_2==""

gen B2a_l_3 = QB2_A_LAND1_C if QB2_A_LAND1_C!=""
replace B2a_l_3 = QB2_A_LAND2_B if B2a_l_3==""

tostring QB2_A_LAND1_D, replace
gen B2a_l_4 = QB2_A_LAND1_D if QB2_A_LAND1_D!=""
replace B2a_l_4 = QB2_A_LAND2_C if B2a_l_4==""

tostring QB2_A_LAND1_E, replace
gen B2a_l_5 = QB2_A_LAND1_E if QB2_A_LAND1_E!=""
replace B2a_l_5 = QB2_A_LAND2_D if B2a_l_5==""

tab QB2_A_LAND2_E // no obervations

drop QB2_A_*

* B2_b
egen B2_b = concat(QB2_B_1 QB2_B_2), punct(" ")

* B2_c
gen B2_c = (QB2_C_1*60)+ QB2_C_2

drop QB2_*

* B3
rename QB3 B3
rename QB3_OTHER B3_other

* remaing all B section variables
rename QB* B*

tab d_delhires d_fem

* data on non-delhi
//preserve
	
//	keep if d_delhires==0
//	keep studentid A9

//restore

//keep if d_delhires==1

* A9 and route cleaning
forval i=1/4{
tostring B1a_m_`i', replace
}

* data on non-delhi students to be cleaned
/*preserve
	
	keep if d_delhires==0
	br studentid B1a_m_1	B1a_m_2	B1a_m_3	B1a_m_4	A9	B1a_l_1	B1a_l_2	B1a_l_3	B1a_l_4	B1a_l_5	B5 B1_c

restore*/

do "${stata}/subcode/cleanings/14_routeclean.do"

drop if A9==""
replace B1a_l_1=A9

/*preserve
	replace A1 = "28.577588, 77.184661"
	* re-doing for non-delhi students, remove if running for delhi or all students
	keep if d_delhires==0
	outsheet studentid A1 A9 B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 ///
	B1a_l_4 B1a_l_5 using "mike_update_2804\data\csvs\DCAC_nondel_actual_tr.csv", comma replace
restore	*/


* C5
replace QC5=87.5 if studentid == "14_262" //%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% needs to be fixed earlier!!!


gen notcomplete = 1 if studentid == "14_186"

********************************
* changing var type for append *
tostring A10_b, replace
tostring A10_c, replace
tostring A12, replace
tostring A13, replace
tostring A14, replace
tostring A15, replace
tostring A16, replace
tostring B1a_m_2, replace
tostring B1a_m_3, replace
tostring B1a_m_4, replace
tostring B6, replace
tostring B9_B, replace
tostring B12, replace
tostring B13, replace
tostring COLLEGE1, replace
tostring COLLEGE6, replace
tostring QC6_B5 , replace
tostring QC7_B, replace
tostring QC11_B2, replace
tostring QC11_B3, replace
tostring QC11_B4, replace
tostring QC11_B5, replace
tostring QC13_A, replace
tostring QC13_B2, replace
tostring QC13_B3, replace
tostring QC13_B4, replace
tostring QC14, replace
tostring QC15, replace
tostring QC18, replace
tostring QC5, replace
tostring QD3_E1 , replace
tostring QD3_E2 , replace
tostring QD3_E3 , replace
tostring QD3_E4 , replace
tostring QD3_F1 , replace
tostring QD3_F2 , replace
tostring QD3_I4 , replace
tostring QD5_E1, replace
tostring QD5_E2, replace
tostring QD5_E3, replace
tostring QD5_F2, replace
tostring QD5_H3, replace
tostring QD5_H4, replace
tostring QD5_I4, replace
tostring QD8,replace
tostring QD9,replace
tostring QF1_A,replace
tostring QF1_OTHER,replace
tostring QF2,replace
tostring QF3_A,replace
tostring QF3_B1,replace
tostring QF4,replace
tostring QF5_1,replace
tostring QF5_2,replace
tostring QF5_3,replace
tostring QF5_4,replace
tostring QF5_5,replace
tostring QF5_6,replace
tostring QF6_1,replace
tostring QF7,replace
tostring QF8,replace
tostring QF9_1,replace
tostring QF9_2,replace
tostring QG2, replace
tostring QG3_A, replace

rename QC13_B1 QC13_b_1
rename QC13_B2 QC13_b_2
rename QC13_B3 QC13_b_3
rename QC13_B4 QC13_b_4
rename QC13_B5 QC13_b_5
rename QC13_B5_OTHER QC13_b_OTHER

* C12 
foreach var in C12 {
	replace Q`var'_OTHER = lower(Q`var'_OTHER)
	destring  Q`var'_5, replace
	gen d_qual_`var' = 0
	replace d_qual_`var' = 1 if Q`var'_1==1| Q`var'_2==1| Q`var'_3==1| Q`var'_4==1|regexm(Q`var'_5, "1")==1| regexm(Q`var'_6, "1")==1
	replace d_qual_`var' = 1 if regexm(Q`var'_OTHER, "quality")==1|regexm(Q`var'_OTHER, "faculty")==1

	gen d_access_`var' = 0
	replace d_access_`var' = 1 if Q`var'_1==4| Q`var'_2==4| Q`var'_3==4| Q`var'_4==4| regexm(Q`var'_5, "4")==1|regexm(Q`var'_6, "4")==1
	replace d_access_`var' = 1 if regexm(Q`var'_OTHER, "access/ travel cost")==1| regexm(Q`var'_OTHER, "distance")==1 |  regexm(Q`var'_OTHER, "near")==1| ///
								  regexm(Q`var'_OTHER, "location")==1| regexm(Q`var'_OTHER, "close")==1| regexm(Q`var'_OTHER, "north campus")==1			

	gen d_saf_`var' = 0
	replace d_saf_`var' = 1 if Q`var'_1==5| Q`var'_2==5| Q`var'_3==5| Q`var'_4==5|  regexm(Q`var'_5, "5")==1| regexm(Q`var'_6, "5")==1
	replace d_saf_`var' = 1 if Q`var'_1==6| Q`var'_2==6| Q`var'_3==6| Q`var'_4==6| regexm(Q`var'_5, "6")==1| regexm(Q`var'_6, "6")==1
	replace d_saf_`var' = 1 if regexm(Q`var'_OTHER, "safe transit")==1| regexm(Q`var'_OTHER, "safe from sexual harassment")==1

	gen d_rep_`var' = 0
	replace d_rep_`var' = 1 if Q`var'_1==2| Q`var'_2==2| Q`var'_3==2| Q`var'_4==2| regexm(Q`var'_5, "2")==1| regexm(Q`var'_6, "2")==1
	replace d_rep_`var' = 1 if regexm(Q`var'_OTHER, "reputation")==1| regexm(Q`var'_OTHER, "good ranking")==1

	gen d_fee_`var' = 0
	replace d_fee_`var' = 1 if Q`var'_1==3| Q`var'_2==3| Q`var'_3==3| Q`var'_4==3|regexm(Q`var'_5, "2")==1| regexm(Q`var'_6, "3")==1
	replace d_fee_`var' = 1 if regexm(Q`var'_OTHER, "college fees")==1

	gen d_co_`var' = 0
	replace d_co_`var' = 1 if Q`var'_1==7| Q`var'_2==7| Q`var'_3==7| Q`var'_4==7| regexm(Q`var'_5, "7")==1| regexm(Q`var'_6, "7")==1
	replace d_co_`var' = 1 if regexm(Q`var'_OTHER, "cutoff")==1| regexm(Q`var'_OTHER, "cut-off")==1 | regexm(Q`var'_OTHER, "lack of options")==1| ///
							  regexm(Q`var'_OTHER, "off")==1 | regexm(Q`var'_OTHER, "no choice")==1
							  
	gen d_fr_`var' = 0
	replace d_fr_`var' = 1 if Q`var'_1==8| Q`var'_2==8| Q`var'_3==8| Q`var'_4==8| regexm(Q`var'_6, "8")==1
	replace d_fr_`var' = 1 if regexm(Q`var'_OTHER, "friend")==1
	
	gen d_gc_`var' = 0
	replace d_gc_`var' = 1 if regexm(Q`var'_OTHER, "girls college")==1
	
}

* C13_b
foreach var in C13_b{
	replace Q`var'_OTHER = lower(Q`var'_OTHER)
	destring  Q`var'_2 Q`var'_3 Q`var'_4, replace
	gen d_qual_`var' = 0
	replace d_qual_`var' = 1 if Q`var'_1==1| Q`var'_2==1| Q`var'_3==1| Q`var'_4==1|  regexm(Q`var'_5, "1")==1
	replace d_qual_`var' = 1 if regexm(Q`var'_OTHER, "quality")==1|regexm(Q`var'_OTHER, "faculty")==1

	gen d_access_`var' = 0
	replace d_access_`var' = 1 if Q`var'_1==4| Q`var'_2==4| Q`var'_3==4| Q`var'_4==4|regexm(Q`var'_5, "4")==1
	replace d_access_`var' = 1 if regexm(Q`var'_OTHER, "access/ travel cost")==1| regexm(Q`var'_OTHER, "distance")==1 |  regexm(Q`var'_OTHER, "near")==1| ///
								  regexm(Q`var'_OTHER, "location")==1| regexm(Q`var'_OTHER, "close")==1| regexm(Q`var'_OTHER, "north campus")==1			

	gen d_saf_`var' = 0
	replace d_saf_`var' = 1 if Q`var'_1==5| Q`var'_2==5| Q`var'_3==5| Q`var'_4==5|  regexm(Q`var'_5, "5")==1
	replace d_saf_`var' = 1 if Q`var'_1==6| Q`var'_2==6| Q`var'_3==6| Q`var'_4==6|  regexm(Q`var'_5, "6")==1
	replace d_saf_`var' = 1 if regexm(Q`var'_OTHER, "safe transit")==1| regexm(Q`var'_OTHER, "safe from sexual harassment")==1

	gen d_rep_`var' = 0
	replace d_rep_`var' = 1 if Q`var'_1==2| Q`var'_2==2| Q`var'_3==2| Q`var'_4==2| regexm(Q`var'_5, "2")==1
	replace d_rep_`var' = 1 if regexm(Q`var'_OTHER, "reputation")==1| regexm(Q`var'_OTHER, "good ranking")==1

	gen d_fee_`var' = 0
	replace d_fee_`var' = 1 if Q`var'_1==3| Q`var'_2==3| Q`var'_3==3| Q`var'_4==3| regexm(Q`var'_5, "3")==1
	replace d_fee_`var' = 1 if regexm(Q`var'_OTHER, "college fees")==1

	gen d_fr_`var' = 0
	replace d_fr_`var' = 1 if Q`var'_1==7| Q`var'_2==7| Q`var'_3==7| Q`var'_4==7| regexm(Q`var'_5, "7")==1
	replace d_fr_`var' = 1 if regexm(Q`var'_OTHER, "friend")==1
	
	gen d_gc_`var' = 0
	replace d_gc_`var' = 1 if regexm(Q`var'_OTHER, "girls college")==1
	
}

rename QC13_b_1 QC13_B1 
rename QC13_b_2 QC13_B2 
rename QC13_b_3 QC13_B3 
rename QC13_b_4 QC13_B4 
rename QC13_b_5 QC13_B5 
rename QC13_b_OTHER QC13_B5_OTHER 

save "${data}\coded\14_cleaned.dta", replace









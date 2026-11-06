/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 1_1_survey_data_cleaning_p1.do

Description: This do file appends the databases 12_cleaned, 18_cleaned, 52_cleaned, 60_cleaned and 62_cleaned, organizes the variables and creates the database data\coded\data_cleaned_part1.dta
=========================================================================*/

* run individual college cleaning do files

	do "${stata}\subcode\cleanings\SurveyDataCleaning_12"
	do "${stata}\subcode\cleanings\SurveyDataCleaning_18"
	do "${stata}\subcode\cleanings\SurveyDataCleaning_52"
	do "${stata}\subcode\cleanings\SurveyDataCleaning_60"
	do "${stata}\subcode\cleanings\SurveyDataCleaning_62"


use "${data}\coded\12_cleaned.dta", clear
append using "${data}\coded\18_cleaned.dta", force
append using "${data}\coded\52_cleaned.dta", force
append using "${data}\coded\60_cleaned.dta"
append using "${data}\coded\62_cleaned.dta"

drop if A2==. & A8=="." & A4==.

cap drop B1_b1 B1_b2 B1_c1 B1_c2 B2_b1 B2_b2 B2_c1 B2_c2

*************
* SECTION A *
*************

* A5 other
gen A5_other = ""
replace A5_other = A5
replace A5_other = "" if A5=="1"|A5=="2"|A5=="3"|A5=="4"
replace A5 = "5" if A5_other!=""
destring A5, replace

* A6 other
gen A6_other = ""
replace A6_other = A6
replace A6_other = "" if A6=="1"|A6=="2"|A6=="3"|A6=="4"|A6=="5"
replace A6 = "6" if A6_other!=""
destring A6, replace

* A7 other
gen A7_other = ""
replace A7_other = A7
replace A7_other = "" if A7=="1"|A7=="2"|A7=="3"
replace A7 = "4" if A7_other!=""
destring A7, replace

* A10_b
replace A10_b="" if A10_b=="not mentioned"

* A11
replace A11 = lower(A11)
replace A11 = trim(A11)
replace A11 = "4" if A11=="4-5"
replace A11 = subinstr(A11, "(doesn't work)", "", .)
replace A11 = subinstr(A11, "`", "", .)
replace A11 = "0" if A11=="no"|A11=="quantity not mentioned"|A11=="none"
replace A11 = subinstr(A11, " ", "", .)
destring A11, replace

* A12
replace A12 = "" if A12=="REFUSAL TO UNSEWER "
destring A12, replace

* A13
replace A13 = "" if A13=="REFUSAL "
replace A13 = "" if A13=="pc"
replace A13 = "" if A13=="333"
destring A13, replace

* A14
replace A14 = . if A14==333

* A15
replace A15 = lower(A15)
replace A15 = trim(A15)
replace A15 = "0" if A15=="no"|A15=="na"|A15=="none"
destring A15, replace

* A16
destring A16, replace

*************
* SECTION B *
*************
* B1_b/ B2_b

local varlist 1_b //2_b
foreach var of local varlist{
replace B`var' = lower(B`var')
replace B`var' = trim(B`var')
gen ampm_`var' = ""
replace ampm_`var'= "am" if regexm(B`var', "ma")==1
replace ampm_`var'= "am" if regexm(B`var', "am")==1
replace ampm_`var'= "am" if regexm(B`var', "an")==1
replace ampm_`var'= "pm" if regexm(B`var', "pm")==1
replace ampm_`var'= "pm" if regexm(B`var', "mp")==1

cap replace ampm_2_b = "pm" if A1=="63"

replace B`var' = subinstr(B`var', "ma", "", .)
replace B`var' = subinstr(B`var', "am", "", .)
replace B`var' = subinstr(B`var', "an", "", .)
replace B`var' = subinstr(B`var', "mp", "", .)
replace B`var' = subinstr(B`var', "pm", "", .)
replace B`var' = subinstr(B`var', " ", "", .)
cap drop B`var'1 B`var'2
split B`var', p(":", ".", ";")

egen B`var'_new = concat(B`var'1 B`var'2) if B`var'2!="" & length(B`var')<=5

replace B`var' =B`var'_new if length(B`var'_new)==4|length(B`var'_new)==3

cap gen zero = "0"
cap gen zerosq= "00"

egen zero_B`var' = concat(zero B`var') 
egen B`var'_zerosq = concat(B`var' zerosq)
egen zeroB`var'_zerosq = concat(zero_B`var' zerosq)
replace B`var' = zeroB`var'_zerosq if length(B`var')==1 &  B`var'!="."
replace B`var' = B`var'_zerosq if length(B`var')==2
replace B`var' = zero_B`var' if length(B`var')==3

replace B`var' = "1000" if B`var'=="010`"
replace B`var' = "1000" if B`var'=="10000"
replace B`var' = "0930" if B`var'=="9-10"
replace B`var' = "9.00" if B`var'=="0900"
replace B`var' = "" if B`var'=="."

	* assign modal travel time (college/course) to those who have missing values
	gen B`var'_num = B`var'
    destring B`var'_num, replace
	replace B`var'_num = B`var'_num + 1200 if ampm_`var'=="pm" & regexm(B`var', "^12")!=1
	bys A1 A2 A8: egen median_B`var' = median(B`var'_num)
	bys A1 A2 A8: egen mode_B`var' = mode(B`var'_num), minmode
	
	tostring mode_B`var', replace
	egen zero_modeB`var' = concat(zero mode_B`var') 
	replace mode_B`var' = zero_modeB`var' if length(mode_B`var')==3
	
	replace B`var' = mode_B`var' if B`var'== ""| B`var'=="0"| B`var'=="."

tostring B`var'_num, replace
replace B`var' = B`var'_num if ampm_`var'=="pm"

replace B`var' = "0900" if B`var' == "9.00"| B`var'=="9"
**** also fixed data entry errors manually

}

* B3
replace B3 = lower(B3)
replace B3 = trim(B3)
replace B3 = "1" if B3 =="self driven"
replace B3 = "" if B3 =="bus"|B3=="dtc bus"|B3=="metro"| ///
B3 =="no car"|B3=="no"|B3=="na"|B3 =="not"|B3=="nil"|B3=="0"|B3=="scooty"|B3=="i don't use car"|B3=="dont drive"
gen B3_other = ""
replace B3_other = B3
replace B3_other = "" if B3=="1"|B3=="2"|B3=="3"
replace B3 = "4" if B3_other!=""
destring B3, replace

* B4
replace B4 ="" if B4 =="na"
destring B4, replace

* B6
replace B6 = lower(B6)
replace B6 = trim(B6)
replace B6 = "1, 2" if B6=="dtc"
replace B6 = subinstr(B6, "5 5", "5", .)
replace B6 = subinstr(B6, ", n/a", "", .)
replace B6 = subinstr(B6, "5 bus", "5", .)
replace B6 = subinstr(B6, "5 cng bus", "5", .)
replace B6 = "" if B6=="no"|B6=="na"|B6 =="not"|B6=="nil"|B6=="n/a"| ///
B6=="dont know"|B6=="metro"|B6=="not applicable"|B6=="not using dtc"|B6=="train"|B6=="walk"

gen B6_other = ""
replace B6_other = B6
replace B6_other = "" if regexm(B6,",")==1|B6=="1"|B6=="2"|B6=="3"|B6=="4"|B6=="5"
replace B6 = "6" if B6_other!=""


* B8_b
gen B8_b_other = ""
replace B8_b_other = B8_b
replace B8_b_other = "" if regexm(B8_b,",")==1|B8_b=="1"|B8_b=="2"|B8_b=="3"|B8_b=="4"|B8_b=="5"
replace B8_b = "" if B8_b=="none"|B8_b=="333"
replace B8_b = subinstr(B8_b, "cab mates", "6", .)
replace B8_b = "6" if B8_b_other!=""

* B9_a
replace B9_a = lower(B9_a)
replace B9_a = trim(B9_a)
replace B9_a = "0" if B9_a=="no"|B9_a=="na"|B9_a =="not"|B9_a=="nil"|B9_a=="n/a"| ///
B9_a=="no car"|B9_a=="none"|B9_a =="-"
replace B9_a = "" if B9_a=="refusal to answer"
replace B9_a = "1" if B9_a=="yes"

* B9_b
replace B9_b = lower(B9_b)
replace B9_b = trim(B9_b)
replace B9_b = B9_a if B9_b=="all"| B9_b=="mostly"
replace B9_b = "2" if B9_b=="both"
replace B9_b = "0" if B9_b=="no"|B9_b=="na"|B9_b =="not"|B9_b=="nil"|B9_b=="n/a"| ///
B9_b=="no one"|B9_b=="none"|B9_b =="not allowed"

* B10
replace B10 = lower(B10)
replace B10 = trim(B10)
replace B10 = "0" if B10=="no"|B10=="na"|B10 =="not"|B10=="nil"|B10=="n/a"| ///
B10=="x"|B10=="none"|B10 =="not applicable"
replace B10 = "" if B10 =="not answered"
destring B10, replace

* B11
replace B11 = lower(B11)
replace B11 = trim(B11)
replace B11 = "0" if B11=="no"|B11=="na"|B11 =="not"|B11=="nil"|B11=="n/a"| ///
B11=="-"|B11=="none"|B11 =="not applicable"
replace B11 = "" if B11 =="not answered"
destring B11, replace

* B12
replace B12 = lower(B12)
replace B12 = trim(B12)
replace	B12 = subinstr(B12, "rs.", "",.)
replace	B12 = subinstr(B12, "rs", "",.)
replace	B12 = subinstr(B12, ",", "",.)
replace	B12 = subinstr(B12, "approx", "",.)
replace B12 = "0" if B12=="-"|B12=="nil"|B12=="none"|B12=="not applicable" ///
|B12=="i don't get"|B12=="na"|B12=="not applicable"|B12=="not aplicable"|B12=="self earner"
replace B12 = "" if B12=="unknown"|B12=="refusal"|B12=="refusal to answer"|B12=="do not know"| B12=="dont know" ///
|B12=="don't know"| B12=="not fixed"|B12=="uncountable"|B12=="answer"|B12=="not certain"| B12=="no"| B12=="refuse to answer"| B12=="depend on me"
replace B12 = "9000" if B12=="nine"
replace	B12 = subinstr(B12, "to", "-",.)
replace	B12 = "1500" if B12=="1 500"

split B12, p("-")
cap destring B121 B122, replace
cap egen mean_B12 = rowmean(B121 B122)
tostring mean_B12, replace
cap replace B12 = mean_B12 if B122!=.
destring B12, replace
drop B121 B122

* B13
replace B13 = lower(B13)
replace B13 = trim(B13)
replace	B13 = subinstr(B13, "rs.", "",.)
replace	B13 = subinstr(B13, "rs", "",.)
replace	B13 = subinstr(B13, ",", "",.)
replace	B13 = subinstr(B13, "around", "",.)
replace	B13 = subinstr(B13, "above", "",.)
replace B13 = "115" if regexm(B13, "bus pass")==1

replace B13 = "" if B13=="unknown"|B13=="refusal"|B13=="refusal to answer"|B13=="do not know" ///
|B13=="don't know"| B13=="not fixed"|B13=="uncountable"|B13=="do not remember"| B13=="na"| B13=="-" ///


replace B13 = "0" if B13=="no"|B13=="nil"| B13=="none"| B13=="not much as i live in hostel"|B13=="zero"

split B13, p("-" "to")
cap destring B131 B132, replace
cap egen mean_B13 = rowmean(B131 B132)
tostring mean_B13, replace
cap replace B13 = mean_B13 if B132!=.
destring B13, replace
drop B131 B132

*************
* SECTION C *
*************

* C3
replace C3 = lower(C3)
replace C3 = trim(C3)
replace C3 = subinstr(C3, "added", "aided", .)
replace C3 = subinstr(C3, "  ", " ", .)
replace C3 = subinstr(C3, ".", "", .)
replace C3 = subinstr(C3, "coeducational", "coed", .)
replace C3 = subinstr(C3, "coeductional", "coed", .)
replace C3 = subinstr(C3, "co-ed", "coed", .)
replace C3 = subinstr(C3, "co-educational", "coed", .)
replace C3 = subinstr(C3, "school", "", .)
replace C3 = trim(C3)

gen d_aided = 0
replace d_aided = 1 if regexm(C3, "aided")==1

gen d_girls = 0
replace d_girls = 1 if regexm(C3, "girl")==1
replace d_girls = 1 if regexm(C3, "convent")==1
replace d_girls = 1 if C3=="3"| C3=="6"

replace C3 = "aided girls" if d_aided==1 & d_girls==1

replace C3= "4" if C3=="central coed"| C3=="central government coed"| ///
C3=="central govt coed"|C3=="government coed"|C3=="governmentcoed"|C3=="public coed"

replace C3= "6" if C3=="government all girl's"|C3=="government all-girl's"|C3=="public all girls"
replace C3= "5" if C3=="government all-boys"

gen d_coed = 0
replace d_coed = 1 if regexm(C3, "coed")==1

gen C3_other = ""
replace C3_other = C3
replace C3_other = "" if C3=="1"|C3=="2"|C3=="3"|C3=="4"|C3=="5"|C3=="6"
replace C3 = "7" if C3_other!=""
destring C3, replace

* C4
replace C4 = lower(C4)
replace C4 = trim(C4)
replace C4 = subinstr(C4, "  ", " ", .)
replace C4 = subinstr(C4, ".", "", .)

gen C4_other = ""
replace C4_other = C4
replace C4_other = "" if C4=="1"|C4=="2"
replace C4 = "3" if C4_other!=""
destring C4, replace

* C5

************
* C6_a
replace C6_a = lower(C6_a)
replace	C6_a	=	subinstr(C6_a,"pol.science","political science",.	)
replace	C6_a	=	subinstr(C6_a,"b. law","businesslaw",.	)

* dealing with "other" subjects
split Other, p(",") //"-"
split C6_a if Other!="", p(",")

destring Other1 Other2, replace

* number of subjects filled
	forval j = 1/6{
		gen d_count`j' = 0
		replace d_count`j' = 1 if C6_a`j'!=""
	}
	
gen sub_count_rep = d_count1+d_count2+d_count3+d_count4+d_count5+d_count6 // generated only for those who have an "other" subject

* creating a variable for each of the other subjects
* sub 4 to 6 is where the others are
replace C6_a = proper(C6_a)

forval i = 1/6{
replace C6_a`i' = proper(C6_a`i')
replace C6_a`i' = trim(C6_a`i')
replace C6_a`i' = subinstr(C6_a`i', " ", "",.)
replace C6_a`i' = "Political Science" if C6_a`i'=="Pol. Science"
replace C6_a`i' = "Political Science" if C6_a`i'=="Pol.Science"
replace C6_a`i' = "EnglishCore" if C6_a`i'=="English Course"
replace C6_a`i' = "EnglishCore" if C6_a`i'=="English Core"
replace C6_a`i' = "EnglishElective" if C6_a`i'=="English Elective"
replace C6_a`i' = "EnglishElective" if C6_a`i'=="English Function"
replace C6_a`i' = "EnglishElective" if C6_a`i'=="Functional English"
replace C6_a`i' = "EnglishElective" if C6_a`i'=="English Alternative" 
replace C6_a`i' = "EnglishElective" if C6_a`i'=="Alternative English"
replace C6_a`i' = "Physical Education" if C6_a`i'=="Ph. Education"
replace C6_a`i' = "Physical Education" if C6_a`i'=="Physical Science"
replace C6_a`i' = "Mathematics" if C6_a`i'=="Maths"
	
replace C6_a`i' = "Arabic" if C6_a`i'=="Arabic"
replace C6_a`i' = "FineArts" if C6_a`i'=="Fine Arts"
replace C6_a`i' = "FineArts" if C6_a`i'=="Painting"
replace C6_a`i' = "FineArts" if C6_a`i'=="Drawing"
replace C6_a`i' = "FineArts" if C6_a`i'=="Commercial Art"
replace C6_a`i' = "FineArts" if C6_a`i'=="Communication Art"
replace C6_a`i' = "FineArts" if C6_a`i'=="Painitng"
replace C6_a`i' = "Ip" if C6_a`i'=="Information Practices"
replace C6_a`i' = "Ip" if C6_a`i'=="Info Practices"
replace C6_a`i' = "Ip" if C6_a`i'=="Informative Practice"
replace C6_a`i' = "Ip" if C6_a`i'=="Informatics"
replace C6_a`i' = "Ip" if C6_a`i'=="Informatics Practices"
replace C6_a`i' = "Ip" if C6_a`i'=="I.p"
replace C6_a`i' = "Ip" if C6_a`i'=="I.P"
replace C6_a`i' = "MassComm" if C6_a`i'=="Mass Communication"
replace C6_a`i' = "Music" if C6_a`i'=="Music Instrumental"
replace C6_a`i' = "Music" if C6_a`i'=="Hindustani Vocational Music"
replace C6_a`i' = "BusinessLaw" if C6_a`i'=="B. Law"
replace C6_a`i' = "Commerce" if C6_a`i'=="Commerece"
replace C6_a`i' = "It" if C6_a`i'=="Information Technology"
replace C6_a`i' = "EngineeringGraphics" if C6_a`i'=="Engineering Graphics"
replace C6_a`i' = "EngineeringGraphics" if C6_a`i'=="Engg. Graphics"
replace C6_a`i' = "EngineeringDrawing" if C6_a`i'=="Engineering Drawing"
replace C6_a`i' = "Entrepreneurship" if C6_a`i'=="Entrepreneur"
replace C6_a`i' = "HindiCore" if C6_a`i'=="Hindi Core"
replace C6_a`i' = "HindiElective" if C6_a`i'=="Hindi Elective"
replace C6_a`i' = "MWT" if C6_a`i'=="Mutltimedia And Web Tech."
replace C6_a`i' = "MWT" if C6_a`i'=="Mutltimedia"
replace C6_a`i' = "MWT" if C6_a`i'=="Web Tech"
replace C6_a`i' = "Pubad" if C6_a`i'=="Public Administration"
}

* in the same order as in the excel file (CodeSheet)
local sublist Arabic Bengali BusinessLaw Commerce EngineeringDrawing ///
EngineeringGraphics Entrepreneurship Evs HindiCore HindiElective Ip It MassComm Music   ///
MWT Sanskrit Urdu FineArts Statistics Agriculture Dance Fashionstud Informationscience ///
Dataprocessing Persian Journalism German Pubad Punjabi


foreach sub of local sublist{
	gen `sub' = .
	forval j = 4/6{
		di `j'
		replace `sub' = Other1 if C6_a`j'=="`sub'" & Other1!=. & Other2==. & sub_count_rep==`j'
		local i = `j' - 1
		di `i'
		replace `sub' = Other1 if C6_a`j'=="`sub'" & Other2!=. 
		replace `sub' = Other2 if C6_a`j'=="`sub'" & Other2!=. & sub_count_rep==`j'
	}
}

egen C6_a_corr_6 = concat(C6_a1 C6_a2 C6_a3 C6_a4 C6_a5 C6_a6) if  C6_a6!="", punct(",") 
egen C6_a_corr_5 = concat(C6_a1 C6_a2 C6_a3 C6_a4 C6_a5) if  C6_a6=="", punct(",") 
egen C6_a_corr_4 = concat(C6_a1 C6_a2 C6_a3 C6_a4) if  C6_a6=="" & C6_a5=="", punct(",") 

gen C6_a_corr = C6_a
replace C6_a_corr = C6_a_corr_4 if sub_count_rep==4
replace C6_a_corr = C6_a_corr_5 if sub_count_rep==5
replace C6_a_corr = C6_a_corr_6 if sub_count_rep==6
replace C6_a_corr = lower(C6_a_corr)


* C7_a
replace C7_a = lower(C7_a)
replace C7_a = trim(C7_a)

replace C7_a = "1" if C7_a == "yes"
replace C7_a = "2" if C7_a == "no"

* C7_b
replace C7_b = lower(C7_b)
replace C7_b = trim(C7_b)
replace	C7_b = subinstr(C7_b, ".", "",.)
replace	C7_b = subinstr(C7_b, "hours", "h",.)
replace	C7_b = subinstr(C7_b, "hour", "h",.)
replace	C7_b = subinstr(C7_b, "hours", "h",.)
replace	C7_b = subinstr(C7_b, "hrs", "h",.)
replace	C7_b = subinstr(C7_b, "hr", "h",.)
replace	C7_b = subinstr(C7_b, ",", "",.)
replace C7_b = "1" if C7_b=="1 h"

replace C7_b = "0" if C7_b=="no"
replace C7_b = "" if C7_b=="na"

replace C7_b = trim(C7_b)

//split C7_b, p("h" "to" "-" "or")
gen d_minutes = 0
replace d_minutes = 1 if regexm(C7_b, "min")==1 & regexm(C7_b, "h")!=1
replace	C7_b = subinstr(C7_b, "mins", "",.)
replace	C7_b = subinstr(C7_b, "min", "",.)

replace	C7_b = subinstr(C7_b, "h", "",.)

gen temp1=""
forval i=1/25{
	local j = `i'+1
	local k = `i'+2
	local l = `i'+5
	replace temp1="`i'.5" if regexm(C7_b,"`i'.+`j'")==1 & regexm(C7_b,"`i'[0-9]")!=1 & regexm(C7_b,"[0-9]`i'")!=1 
	//* anything with a 1 and stuff then 2
	replace temp1="`j'" if regexm(C7_b,"`i'.+`k'")==1 & regexm(C7_b,"`i'[0-9]")!=1 & regexm(C7_b,"[0-9]`i'")!=1
	replace temp1="`k'.5" if regexm(C7_b,"`i'.+`l'")==1 & regexm(C7_b,"`i'[0-9]")!=1 & regexm(C7_b,"[0-9]`i'")!=1
}


replace temp1 = C7_b if length(C7_b)==1
replace temp1 = C7_b if length(C7_b)==2 & regexm(C7_b," ")!=1
replace temp1 = "" if C7_b=="-"
destring temp1, replace

gen temp2 = C7_b if d_minutes==1
destring temp2, replace
cap replace temp1 = temp2/60 if d_minutes==1

replace temp1 = 1.5 if C7_b=="1  30"
replace temp1 = 1.33 if C7_b=="1  20"
replace temp1 = 1.15 if C7_b=="1-1:30"
replace temp1 = 1.15 if C7_b=="1 - 1  30"
replace temp1 = 14 if C7_b=="14 (sports)"

drop C7_b
rename temp1 C7_b

* C8
replace C8 = lower(C8)
replace C8 = trim(C8)

replace C8 =  	subinstr(C8	,"b.a prog",	"1"	, .)
replace C8 =  	subinstr(C8	,"b.com(h)",	"2"	, .) 
replace C8 =  	subinstr(C8	,"b.com(p)",	"3"	, .) 
replace C8 =  	subinstr(C8	,"bcom",	"3"	, .)
replace C8 =  	subinstr(C8	,"bcom (p)",	"3"	, .)


replace C8 =  	subinstr(C8	,"bio_chem(h)",	"4"	, .) 
replace C8 =  	subinstr(C8	,"botany(h)",	"5"	, .) 
replace C8 =  	subinstr(C8	,"chemistry(h)",	"6"	, .)  
replace C8 =  	subinstr(C8	,"economics(h)",	"7"	, .)
replace C8 =  	subinstr(C8	,"economics",	"7"	, .)
replace C8 =  	subinstr(C8	,"eco",	"7"	, .)

replace C8 =  	subinstr(C8	,"english(h)",	"8"	, .) 
replace C8 =  	subinstr(C8	,"english",	"8"	, .) 
replace C8 =  	subinstr(C8	,"geography(h)",	"9"	, .) 
replace C8 =  	subinstr(C8	,"hindi(h)",	"10"	, .) 
replace C8 =  	subinstr(C8	,"history(h)",	"11"	, .) 
replace C8 =  	subinstr(C8	,"life_science",	"12"	, .) 
replace C8 =  	subinstr(C8	,"bsc_maths(h)",	"13"	, .) 
replace C8 =  	subinstr(C8	,"bsc maths",	"13"	, .)
replace C8 =  	subinstr(C8	,"bsc math",	"13"	, .)
replace C8 =  	subinstr(C8	,"bsc in mathematical science",	"13"	, .)

replace C8 =  	subinstr(C8	,"phy_sci(c.s)",	"14"	, .) 
replace C8 =  	subinstr(C8	,"phy_sci(chem)",	"15"	, .) 
replace C8 =  	subinstr(C8	,"physical science",	"15"	, .) 

replace C8 =  	subinstr(C8	,"chemistry",	"6"	, .)


replace C8 =  	subinstr(C8	,"physics(h)",	"16"	, .) 
replace C8 =  	subinstr(C8	,"physics",	"16"	, .)

replace C8 =  	subinstr(C8	,"pol_sci(h)",	"17"	, .) 
replace C8 =  	subinstr(C8	,"sanskrit(h)",	"18"	, .) 
replace C8 =  	subinstr(C8	,"zoology(h)",	"19"	, .) 
replace C8 =  	subinstr(C8	,"ba_math(h)",	"20"	, .) 
replace C8 =  	subinstr(C8	,"bamaths",	"20"	, .) 
replace C8 =  	subinstr(C8	,"ba maths",	"20"	, .)

replace C8 =  	subinstr(C8	,"maths",	"20"	, .)
replace C8 =  	subinstr(C8	,"bamath",	"20"	, .) 
replace C8 =  	subinstr(C8	,"ba math",	"20"	, .) 
replace C8 =  	subinstr(C8	,"math",	"20"	, .) 

replace C8 =  	subinstr(C8	,"journalism",	"21"	, .) 
replace C8 =  	subinstr(C8	,"music",	"22"	, .) 
replace C8 =  	subinstr(C8	,"bsc_statistics",	"23"	, .) 
replace C8 =  	subinstr(C8	,"statistics",	"23"	, .) 
replace C8 =  	subinstr(C8	,"ba stats",	"23"	, .) 


replace C8 =  	subinstr(C8	,"bsc_physical_sciences",	"24"	, .) 
replace C8 =  	subinstr(C8	,"psychology(h)",	"25"	, .) 
replace C8 =  	subinstr(C8	,"pshychology",	"25"	, .) 


replace C8 =  	subinstr(C8	,"Other (specify)",	"26"	, .) 
replace C8 =  	subinstr(C8	,"computer_science",	"27"	, .) 
replace C8 =  	subinstr(C8	,"phy sci(cs)",	"27", .)

replace C8 =  	subinstr(C8	,"bsc(computer science)",	"27"	, .)

replace C8 =  	subinstr(C8	,"sociology(h)",	"28"	, .) 
replace C8 =  	subinstr(C8	,"electronics",	"29"	, .) 
				
replace C8 =  	subinstr(C8	,"pol sci(h)",	"17"	, .) 
replace C8 =  	subinstr(C8	,"polscience",	"17"	, .) 
replace C8 =  	subinstr(C8	,"polsci",	"17"	, .) 
replace C8 =  	subinstr(C8	,"pol sc",	"17"	, .)

replace C8 =  	subinstr(C8	,"biomedical sciences",	"26"	, .) 
replace C8 =  	subinstr(C8	,"philosphy",	"26"	, .) 
replace C8 =  	subinstr(C8	,"pjilosphy",	"26"	, .) 
replace C8 =  	subinstr(C8	,"philosophy",	"26"	, .)

replace C8 =  	subinstr(C8	,"bsc maths(h)",	"13"	, .) 
replace C8 =  	subinstr(C8	,"bsc statistics",	"23"	, .) 
replace C8 =  	subinstr(C8	,"stats(h)",	"23"	, .) 
replace C8 =  	subinstr(C8	,"stats",	"23"	, .) 


replace C8 =  	subinstr(C8	,"life science",	"12"	, .) 
replace C8 =  	subinstr(C8	,"bsc physical sciences",	"24"	, .)
replace C8 =  	subinstr(C8	,"phy sci(chem)",	"24"	, .) 
replace C8 =  	subinstr(C8	,"bsc physical science",	"24"	, .) 
replace C8 =  	subinstr(C8	,"bsc(chemistry)",	"24"	, .)  


replace C8 =  	subinstr(C8	,"ba math(h)",	"20"	, .) 
replace C8 =  	subinstr(C8	,"bio chem(h)",	"4"	, .) 
replace C8 =  	subinstr(C8	,"bsc comp sci",	"27"	, .)
replace C8 =  	subinstr(C8	,"computer science",	"27"	, .)

replace C8 =  	subinstr(C8	,"biochemsitry",	"4"	, .) 
replace C8 =  	subinstr(C8	,"mass communication",	"21"	, .) 
replace C8 =  	subinstr(C8	,"mass comm",	"21"	, .) 
replace C8 =  	subinstr(C8	,"sociology",	"28"	, .)
replace C8 =  	subinstr(C8	,"socio" ,	"28"	, .)

replace C8 =  	subinstr(C8	,"sanskrit",	"18"	, .) 
replace C8 =  	subinstr(C8	,"psychol(h)",	"25"	, .) 
replace C8 =  	subinstr(C8	,"psychology",	"25"	, .)  
replace C8 =  	subinstr(C8	,"pscyh",	"25"	, .)
replace C8 =  	subinstr(C8	,"psych",	"25"	, .)
 replace C8 =  	subinstr(C8	,"psy",	"25"	, .)
replace C8 =  	subinstr(C8	,".",	""	, .)
replace C8 =  	subinstr(C8	,"hons",	""	, .)
replace C8 =  	subinstr(C8	,"(hons)",	""	, .)
replace C8 =  	subinstr(C8	,"honours",	""	, .)
replace C8 =  	subinstr(C8	,"(honours)",	""	, .)
replace C8 =  	subinstr(C8	,"(h)",	""	, .)

//replace C8 =  	subinstr(C8	,"ba",	"1"	, .)

gen d_oneopt = 0
replace d_oneopt = 1 if regexm(C8, ",")!=1

replace C8 = trim(C8)

* remove all non numeric content
egen nvar3 = sieve(C8), char(0123456789,)
gen endsincomma = 0
replace endsincomma = 1 if regexm(nvar3,[",$"])==1

replace nvar3 = subinstr(nvar3, ",,", ",",.)

* number of other courses the student applied for
egen num_coapp = noccur(nvar3), string(,)
replace num_coapp= num_coapp+1-endsincomma // endsincomma subtracts the comma in the end

* number of times econ and bcom together

gen C8_econ = regexm(C8, "7")==1
gen C8_bcom = regexm(C8, "2")==1

* number of times both mentioned if either mentioned
count if C8_econ==1 & C8_bcom==1
count if (C8_econ==1 | C8_bcom==1) & num_coapp>1

 *--> econ,bcom = 32%

* C9 and C10 and irrelevant
tostring C9, replace

* C11 variables
local varlist a b_1 b_2 b_3 b_4 b_5

foreach var of local varlist{
	replace C11_`var' = lower(C11_`var')
	replace C11_`var' = trim(C11_`var')
	replace C11_`var' = subinstr(C11_`var',"  "," ",.)

	replace C11_`var' =  	subinstr(C11_`var',	"1, acharya narendra dev college"	,"1"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"acharya narendra dev college"	,"1"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"2, aditi mahavidyalaya"	,"2"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"aditi mahavidyalaya"	,"2"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"3, aryabhatta college"	,"3"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"ram lal college (evng)"	,"3"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"4, atma ram sanatan dharam college"	,"4"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"atma ran sanatan dharam college"	,"4"	, .)
	replace C11_`var' =  	subinstr(C11_`var',	"atma ram sanatan dharam college"	,"4"	, .)
	replace C11_`var' =  	subinstr(C11_`var',	"atma ram sanatan dhan college"	,"4"	, .)
	replace C11_`var' =  	subinstr(C11_`var',	"4, atma ran sanatan dharam college"	,"4"	, .)
	replace C11_`var' =  	subinstr(C11_`var',	"5, ayurvedic & unani tibbia college"	,"5"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"6, bhagini nivedita college"	,"6"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"7, bharati college"	,"7"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"8, bhaskaracharya college of applied sciences"	,"8"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"bhaskaracharya college"	,"8"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"9, bhim rao ambedkar college"	,"9"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"10, college of art"	,"10"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"11, college of vocational studies"	,"11"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"college of vocational studies"	,"11"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"12, daulat ram college"	,"12"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"daulat ram college"	,"12"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"13, deen dayal upadhyaya college"	,"13"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"deen dayal upadhyaya college"	,"13"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"deen dyal upadhyaya college"	,"13"	, .)
	replace C11_`var' =  	subinstr(C11_`var',	"14, delhi college of arts & commerce"	,"14"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"15, delhi college of engineering"	,"15"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"16, delhi institute of pharmaceutical sciences & research"	,"16"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"17, deshbandhu college"	,"17"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"deshbandhu college"	,"17"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"18, dyal singh college (morning)"	,"18"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"18, dyal singh college"	,"18"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"19, dyal singh college (evening)"	,"19"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"dyal singh college"	,"18"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"20, gargi college"	,"20"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"21, hans raj college"	,"21"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"21, hansraj college"	,"21"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"hans raj college"	,"21"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"hansraj college"	,"21"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"22, hindu college"	,"22"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"hindu college"	,"22"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"23, indira gandhi institute of physical education & sports sciences"	,"23"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"24, indraprastha college for women"	,"24"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"25, institute of home economics"	,"25"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"26, janki devi memorial college"	,"26"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"janki devi memorial college"	,"26"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"27, jesus & mary college"	,"27"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"28, kalindi college"	,"28"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"29, kamala nehru college"	,"29"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"30, keshav mahavidyalaya"	,"30"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"31, kirori mal college"	,"31"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"kirori mal college"	,"31"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"32, lady hardinge medical college"	,"32"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"33, lady irwin college"	,"33"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"34, lady shri ram college for women"	,"34"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"35, lakshmibai college"	,"35"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"lakshmibai college"	,"35"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"lakshmi bai college"	,"35"	, .)
	replace C11_`var' =  	subinstr(C11_`var',	"laxmi bai college"	,"35"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"laxmibai college"	,"35"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"36, maharaja agrasen college"	,"36"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"maharaja agrasen college"	,"36"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"37, maharshi valmiki college of education"	,"37"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"38, maitreyi college"	,"38"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"39, mata sundri college for women"	,"39"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"40, maulana azad medical college"	,"40"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"41, miranda house"	,"41"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"miranda house"	,"41"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"42, motilal nehru college"	,"42"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"43, motilal nehru college (evening)"	,"43"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"motilal nehru college"	,"42"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"motilal college"	,"42"	, .)
	replace C11_`var' =  	subinstr(C11_`var',	"moti lal nehru college"	,"42"	, .)
	replace C11_`var' =  	subinstr(C11_`var',	"44, nehru homoeopathic medical college & hospital"	,"44"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"45, netaji subhas institute of technology"	,"45"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"46, p.g.d.a.v. college"	,"46"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"47, p.g.d.a.v. college (evening)"	,"47"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"p.g.d.a.v. college"	,"46"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"a.p.d.v. college"	,"46"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"48, rajdhani college"	,"48"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"rajdhani college"	,"48"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"49, rajkumari amrit kaur college of nursing"	,"49"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"50, ram lal anand college"	,"50"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"50, ram lal anand"	,"50"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"ram lal anand college"	,"50"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"ram lal anand"	,"50"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"ramlal college"	,"50"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"ram lal college"	,"50"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"51, ramanujan college"	,"51"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"52, ramjas college"	,"52"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"ramjas college"	,"52"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"53, satyawati college"	,"53"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"54, satyawati college (evening)"	,"54"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"satyawati college"	,"53"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"55, school of open learning"	,"55"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"56, shaheed bhagat singh college"	,"56"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"57, shaheed bhagat singh college (evening)"	,"57"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"shaheed bhagat singh college"	,"56"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"58, shaheed rajguru college of applied sciences for women"	,"58"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"59, shaheed sukhdev college of business studies"	,"59"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"60, shivaji college"	,"60"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"shivaji college"	,"60"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"61, shri ram college of commerce"	,"61"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"sri ram college of commerce"	,"61"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"shri ram college of commerce"	,"61"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"62, shyam lal college"	,"62"	, .) 	
	replace C11_`var' =  	subinstr(C11_`var',	"63, shyam lal college (evening)"	,"63"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"shyam lal college"	,"62"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"64, shyama prasad mukherji college for women"	,"64"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"65, sri aurobindo college"	,"65"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"66, sri aurobindo college (evening)"	,"66"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"sri aurobindo college","65"	, .)
	replace C11_`var' =  	subinstr(C11_`var',	"aurobindo college","65"	, .)
	replace C11_`var' =  	subinstr(C11_`var',	"67, sri guru gobind singh college of commerce"	,"67"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"68, sri guru nanak dev khalsa college"	,"68"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"69, sri guru teg bahadur khalsa college"	,"69"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"sri guru teg bahadur khalsa college"	,"69"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"sri guru teg bahadur college"	,"69"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"70, sri venkateswara college"	,"70"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"sri venkateswara college"	,"70"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"71, st. stephen's college"	,"71"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"72, swami shraddhanand college"	,"72"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"ssn college"	,"72"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"73, university college of medical sciences & guru teg bahadur hospital"	,"73"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"74, vallabhbhai patel chest institute"	,"74"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"75, vivekananda college"	,"75"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"76, zakir husain delhi college"	,"76"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"76, zakir husain college"	,"76"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"77, zakir husain post graduate evening college"	,"77"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"zakir husain college"	,"76"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"zakir husain delhi college"	,"76"	, .) 
	replace C11_`var' =  	subinstr(C11_`var',	"zakir husian college"	,"76"	, .) 

	replace C11_`var' =  	subinstr(C11_`var',	"pgdav"	,"46"	, .) 
	
	replace C11_`var' = "" if C11_`var' =="dnk"| C11_`var'=="don't know"|C11_`var'=="nil" // 111
	replace C11_`var' = "" if C11_`var' =="refused to answer to all" //999

}	

gen len1 = length(C11_a)

* C12 and C13_b - go through options and categorize
	
local varlist 12 13_b
foreach var of local varlist{	
	replace C`var' = lower(C`var')
	replace C`var' = trim(C`var')
	
	replace C`var' =  	subinstr(C`var' 	,"quality",	"1"	, .) 
	replace C`var' =  	subinstr(C`var' 	,"reputation",	"2"	, .) 
	replace C`var' =  	subinstr(C`var' 	,"college fees",	"3"	, .) 
	replace C`var' =  	subinstr(C`var' 	,"access/travel cost",	"4"	, .) 
	replace C`var' =  	subinstr(C`var' 	,"access/ travel cost",	"4"	, .) 
	replace C`var' = subinstr(C`var' 	,"near",	"4"	, .) 
	replace C`var' = subinstr(C`var' 	,"close to",	"4"	, .) 
	replace C`var' = subinstr(C`var' 	,"location",	"4"	, .) 
	replace C`var' = subinstr(C`var' 	,"travel",	"4"	, .) 
	replace C`var' = subinstr(C`var' 	,"distance",	"4"	, .) 
	replace C`var' = subinstr(C`var' 	,"home",	"4"	, .) 

	replace C`var' =  	subinstr(C`var' 	,"safe transit",	"5"	, .) 
	replace C`var' =  	subinstr(C`var' 	,"safe from sexual harassment (including verbal)",	"6"	, .) 
		replace C`var' =  	subinstr(C`var' 	,"safe",	"5"	, .) 
	replace C`var' =  	subinstr(C`var' 	,"cutoff",	"7"	, .) 

	replace C`var' =  	subinstr(C`var' 	,"cutoff",	"7"	, .) 
	replace C`var' =  	subinstr(C`var' 	,"cut off",	"7"	, .) 
	replace C`var' =  	subinstr(C`var' 	,"cut-off",	"7"	, .)
	replace C`var' =  	subinstr(C`var' 	,"cut- off",	"7"	, .)
	replace C`var' =  	subinstr(C`var' 	,"under cut-off",	"7"	, .) 
	replace C`var' =  	subinstr(C`var' 	,"met the cut-off",	"7"	, .)
	replace C`var' =  	subinstr(C`var' 	,"low marks",	"7"	, .)
	replace C`var' =  	subinstr(C`var' 	,"marks",	"7"	, .)
	
	replace C`var' =  	subinstr(C`var' 	,"all girls college",	"8"	, .) 
	replace C`var' =  	subinstr(C`var'	,"friends",	"9"	, .) 
}
	
forval i=1/9{
	gen d_own`i' =0
	replace d_own`i' = 1 if regexm(C12,"`i'")==1
	
	gen d_par`i' =0
	replace d_par`i' = 1 if regexm(C13_b,"`i'")==1
}
	
	
	/*gen C12_other=""
	replace C12_other = C12
	replace C12_other = "" if C12=="1"|C12=="2"|C12=="3"|C12=="4"|C12=="5"|C12=="6"|C12=="7"|C12=="8"|C12=="9"
	replace C12 = "10" if C12_other!=""
	destring C12, replace */

	
* C13_a
	replace C13_a = lower(C13_a)
	replace C13_a = trim(C13_a)	

	replace	C13_a	=	"1"	if	C13_a	==	"a lot"	
	replace	C13_a	=	"2"	if	C13_a	==	"medium"	
	replace	C13_a	=	"3"	if	C13_a	==	"not much"	
	replace	C13_a	=	"4"	if	C13_a	==	"none"	
	
	destring C13_a, replace

* ranges to be fixed

* C14 and C15
local varlist 14 15
foreach var of local varlist{
	gen temp`var'=""
	forval i=1/25{
		local j = `i'+1
		local k = `i'+2
		local l = `i'+5
		replace temp`var'="`i'.5" if regexm(C`var',"`i'.+`j'")==1 & regexm(C`var',"`i'[0-9]")!=1 & regexm(C`var',"[0-9]`i'")!=1 
		//* anything with a 1 and stuff then 2
		replace temp`var'="`j'" if regexm(C`var',"`i'.+`k'")==1 & regexm(C`var',"`i'[0-9]")!=1 & regexm(C`var',"[0-9]`i'")!=1
		replace temp`var'="`k'.5" if regexm(C`var',"`i'.+`l'")==1 & regexm(C`var',"`i'[0-9]")!=1 & regexm(C`var',"[0-9]`i'")!=1
	}
replace temp`var' = C`var' if length(C`var')==1
replace temp`var' = C`var' if length(C`var')==2 & regexm(C`var'," ")!=1
destring temp`var', replace
replace temp`var' = . if temp`var'>7
drop C`var'
rename temp`var' C`var'
}


* C16 and C17_b
local varlist 16 17_b
foreach var of local varlist{
	replace C`var' = lower(C`var')
	replace C`var'= trim(C`var')

	cap drop d_minutes_`var'
	gen d_minutes_`var' = 0
	replace d_minutes_`var' = 1 if regexm(C`var', "min")==1 & regexm(C`var', "h")!=1
	
	replace	C`var' = subinstr(C`var', "hours", "h",.)
	replace	C`var' = subinstr(C`var', "hour", "h",.)
	replace	C`var' = subinstr(C`var', "hours", "h",.)
	replace	C`var' = subinstr(C`var', "hrs", "h",.)
	replace	C`var' = subinstr(C`var', "hr", "h",.)
	replace	C`var' = subinstr(C`var', "minutes", "",.)
	replace	C`var' = subinstr(C`var', "mins", "",.)
	replace	C`var' = subinstr(C`var', "min", "",.)
	
	gen temp`var'=""
	
	forval i=1/25{
		local j = `i'+1
		local k = `i'+2
		local l = `i'+5
		replace temp`var'="`i'.5" if regexm(C`var',"`i'.+`j'")==1 & regexm(C`var',"`i'[0-9]")!=1 & regexm(C`var',"[0-9]`i'")!=1 & regexm(C`var',"/")!=1
		//* anything with a 1 and stuff then 2
		replace temp`var'="`j'" if regexm(C`var',"`i'.+`k'")==1 & regexm(C`var',"`i'[0-9]")!=1 & regexm(C`var',"[0-9]`i'")!=1
		replace temp`var'="`k'.5" if regexm(C`var',"`i'.+`l'")==1 & regexm(C`var',"`i'[0-9]")!=1 & regexm(C`var',"[0-9]`i'")!=1
	}

replace temp`var' = C`var' if length(C`var')==1
replace temp`var' = C`var' if length(C`var')==2 & regexm(C`var'," ")!=1

replace temp`var'="0.5" if C`var'=="1/2"
replace temp`var'="0" if C`var'=="no"|C`var'=="none"|C`var'=="nil"|C`var'=="o"|C`var'=="na"|C`var'=="x"
replace temp`var'="" if C`var'=="many"|C`var'=="-"
replace temp`var'="2.5" if C`var'=="2-mar"
replace temp`var'="3.5" if C`var'=="3-apr"
replace temp`var'="5.5" if C`var'=="6-may"

replace C`var' = lower(C`var')
replace C`var'= trim(C`var')	
gen len_C`var' = length(C`var')

replace temp`var' = subinstr(temp`var',">","",.)
replace temp`var' = subinstr(temp`var',"+","",.)

	forval i=1/25{
		local j = `i'+1
		local k = `i'+2
		local l = `i'+5
		local m = `i'+10
		local n = `i'+15
		local o = `i'+7
		replace temp`var'="`k'.5" if regexm(C`var',"`i'.+`l'")==1 & regexm(C`var',"`i'[0-9]")!=1 & regexm(C`var',"[0-9]`i'")!=1 ///
		& regexm(C`var',"/")!=1  & d_minutes_`var'==1 & len_C`var'>2
		//* anything with a 1 and stuff then 2
		replace temp`var'="`l'" if regexm(C`var',"`i'.+`m'")==1 & regexm(C`var',"`i'[0-9]")!=1 & regexm(C`var',"[0-9]`i'")!=1 ///
		& d_minutes_`var'==1 & len_C`var'>2
		replace temp`var'="`o'.5" if regexm(C`var',"`i'.+`n'")==1 & regexm(C`var',"`i'[0-9]")!=1 & regexm(C`var',"[0-9]`i'")!=1 ///
		& d_minutes_`var'==1 & len_C`var'>2
	}

replace temp`var'= C`var' if  regexm(C`var',"[0-9][.][$5]") 
replace temp`var'= C`var' if  regexm(C`var',"[.][0-9][$5]")
replace temp`var'= "0.75" if  C`var' == "0.5 to 1"| C`var' == "0.5-1"
replace temp`var'= "1.25" if  C`var' == "1-1.5"| C`var' == "1- 1.5"
destring temp`var', replace
}



gen temp3 = C16 if d_minutes_16==1 & temp16==.
destring temp3, replace
replace temp16 = temp3/60 if d_minutes_16==1 & temp16==.

drop C16
rename temp16 C16

* C17_b
gen temp4 = C17_b if d_minutes_17_b==1 & temp17_b==.
destring temp4, replace
replace temp17_b = temp4/60 if d_minutes_17_b==1 & temp17_b==.

drop C17_b
rename temp17_b C17_b

* C17_a
	replace C17_a = lower(C17_a)
	replace C17_a = trim(C17_a)
	
	replace	C17_a	=	"1"	if	C17_a	==	"yes"	
	replace	C17_a	=	"2"	if	C17_a	==	"no"
	
* C18

gen temp18=""
gen temp19=""

local varlist  19 18
foreach var of local varlist{
	replace C`var' = lower(C`var')
	replace C`var'= trim(C`var')
	replace C`var' = "" if C`var'=="0"| C`var'=="-"
	cap gen len_C`var' = length(C`var')
	forval i=1/99{
		local j = `i'+1
		local k = `i'+2
		local p = `i'+3
		local l = `i'+5
		local o = `i'+7
		local m = `i'+10
		local n = `i'+15
		
		replace temp`var'="`i'.5" if regexm(C`var',"`i'.+`j'")==1 & regexm(C`var',"`i'[0-9]")!=1 ///
			& regexm(C`var',"[0-9]`i'")!=1 
		replace temp`var'="`j'" if regexm(C`var',"`i'.+`k'")==1 & regexm(C`var',"`i'[0-9]")!=1 ///
			& regexm(C`var',"[0-9]`i'")!=1 
		replace temp`var'="`k'.5" if regexm(C`var',"`i'.+`l'")==1 & regexm(C`var',"`i'[0-9]")!=1 ///
			& regexm(C`var',"[0-9]`i'")!=1 & len_C`var'>2
		//* anything with a 1 and stuff then 2
		replace temp`var'="`l'" if regexm(C`var',"`i'.+`m'")==1 & regexm(C`var',"`i'[0-9]")!=1 ///
			& len_C`var'>2 //regexm(C`var',"[0-9]`i'")!=1
		replace temp`var'="`o'.5" if regexm(C`var',"`i'.+`n'")==1 & regexm(C`var',"`i'[0-9]")!=1 ///
			& len_C`var'>2 //regexm(C`var',"[0-9]`i'")!=1
		replace temp`var'="`j'.5" if regexm(C`var',"`i'.+`p'")==1 & regexm(C`var',"`i'[0-9]")!=1 ///
		& len_C`var'>2 //regexm(C`var',"[0-9]`i'")!=1
		
		* number followed by some text
		replace temp`var'="`i'" if regexm(C`var',"`i'.+[a-z]")==1 & regexm(C`var',"`i'[0-9]")!=1 ///
		& regexm(C`var',"`i'.+[a-z][0-9]")!=1 & regexm(C`var',"[0-9]$")!=1
		
		* some text followed by a number
		replace temp`var'="`i'" if regexm(C`var',"[a-z].+`i'")==1 & regexm(C`var',"[0-9]`i'")!=1 ///
		& regexm(C`var',"^[0-9]")!=1
	}
	
replace temp`var' = C`var' if length(C`var')<=3
//replace temp`var' = C`var' if length(C`var')==2 & regexm(C`var'," ")!=1	

* only text no number
replace temp`var'="" if regexm(C`var',"[0-9]")!=1 & regexm(C`var',"[a-z]")==1

}

replace temp18 = "30" if C18=="30+"
destring temp18, replace
drop C18
rename temp18 C18


* C19
replace temp19 = substr(C19,1,4) if length(C19)==17
replace temp19 = C19 if length(C19)<=5 & length(C19)>=4 & regexm(C19,"^[0-9]")==1 & regexm(C19,"[0-9]$")==1 & regexm(C19,"[a-z]")!=1 & regexm(C19,"[-]")!=1
replace temp19 = "70" if C19=="50-90"
destring temp19, replace
replace temp19 = 100*temp19 if temp19<=1
replace temp19 = 40 if temp19==400
replace temp19 = 70 if temp19==7
replace temp19 = 100 if temp19>100
drop C19
rename temp19 C19

********************
* make peeyush do! *
********************
* C20: might be easier to clean in excel	
	replace C20 = lower(C20)
	replace C20 = trim(C20)

********************
*    section D     *
********************
	
* cleaning D6-D9
forval j=6/9{
	replace D`j' = lower(D`j')
	replace D`j' = trim(D`j')
}

* D8 - making consistent with options in questionnaire
replace	D8=	"standard 1"	if	D8==	"1"
replace	D8=	"standard 2"	if	D8==	"2"
replace	D8=	"standard 3"	if	D8==	"3"
replace	D8=	"standard 4"	if	D8==	"4"
replace	D8=	"standard 5"	if	D8==	"5"
replace	D8=	"standard 6"	if	D8==	"6"
replace	D8=	"standard 7"	if	D8==	"7"
replace	D8=	"standard 8"	if	D8==	"8"
replace	D8=	"standard 9"	if	D8==	"9"
replace	D8=	"standard 10"	if	D8==	"10"
replace	D8=	"standard 11"	if	D8==	"11"
replace	D8=	"standard 12"	if	D8==	"12"



* D9
replace	D9=	"standard 1"	if	D9==	"1"
replace	D9=	"standard 2"	if	D9==	"2"
replace	D9=	"standard 3"	if	D9==	"3"
replace	D9=	"standard 4"	if	D9==	"4"
replace	D9=	"standard 5"	if	D9==	"5"
replace	D9=	"standard 6"	if	D9==	"6"
replace	D9=	"standard 7"	if	D9==	"7"
replace	D9=	"standard 8"	if	D9==	"8"
replace	D9=	"standard 9"	if	D9==	"9"
replace	D9=	"standard 10"	if	D9==	"10"
replace	D9=	"standard 11"	if	D9==	"11"
replace	D9=	"standard 12"	if	D9==	"12"

* cleaning
forval i= 8/9{
	replace D`i'= "1" if regexm(D`i',"pre")==1
	replace D`i'= "2" if regexm(D`i',"lower")==1
	replace D`i'= "3" if regexm(D`i',"upper")==1
	
	replace D`i'= "4" if D`i'=="std 1"
	replace D`i'= "6" if D`i'=="std 3"
	replace D`i'= "8" if D`i'=="standard 5"
	replace D`i'= "8" if D`i'=="class 5"
	replace D`i'= "8" if D`i'=="std 5"
	replace D`i'= "8" if D`i'=="standred 5"
	replace D`i'= "8" if D`i'=="5th"
	replace D`i'= "9" if D`i'=="std 6"
	replace D`i'= "10" if D`i'=="standard 7"
	replace D`i'= "10" if D`i'=="class 7"
	replace D`i'= "10" if D`i'=="std 7"
	replace D`i'= "10" if D`i'=="7th"
	replace D`i'= "11" if D`i'=="8th"
	replace D`i'= "11" if D`i'=="8 standard"
	replace D`i'= "11" if D`i'=="class 8"
	replace D`i'= "11" if D`i'=="std 8"
	replace D`i'= "12" if D`i'=="class 9"
	replace D`i'= "12" if D`i'=="9standard 9"
	replace D`i'= "17" if D`i'=="college completed"
	replace D`i'= "17" if D`i'=="llb"
	
	replace D`i'= "16" if D`i'=="college not completed"
	replace D`i'= "18" if D`i'=="phd"
	replace D`i'= "18" if D`i'=="ph.d"
	replace D`i'= "18" if regexm(D`i',"post graduate")==1
	replace D`i'= "18" if D`i'=="post graduate (ph.d) "
	replace D`i'= "19" if D`i'=="no education"
	replace D`i'= "19" if D`i'=="none"
	
	replace D`i'=subinstr(D`i', "  ", " ",.)
	replace D`i'=subinstr(D`i', "-", " ",.)
	
	replace D`i'="" if D`i'=="don't know"
	replace D`i'="" if D`i'=="refusal to answer"
	replace D`i'="" if D`i'=="do not know"
	}



* D8 standard coding
replace	D8=	"1"	if	D8==	"pre-kg"
replace	D8=	"2"	if	D8==	"lower-kg"
replace	D8=	"3"	if	D8==	"upper-kg"
replace	D8=	"4"	if	D8==	"standard 1"
replace	D8=	"5"	if	D8==	"standard 2"
replace	D8=	"6"	if	D8==	"standard 3"
replace	D8=	"7"	if	D8==	"standard 4"
replace	D8=	"8"	if	D8==	"standard 5"
replace	D8=	"9"	if	D8==	"standard 6"
replace	D8=	"10"	if	D8==	"standard 7"
replace	D8=	"11"	if	D8==	"standard 8"
replace	D8=	"12"	if	D8==	"standard 9"
replace	D8=	"13"	if	D8==	"standard 10"
replace	D8=	"14"	if	D8==	"standard 11"
replace	D8=	"15"	if	D8==	"standard 12"
replace	D8=	"16"	if	D8==	"college not completed"
replace	D8=	"17"	if	D8==	"college completed"
replace	D8=	"18"	if	D8==	"post graduate"
replace	D8=	"19"	if	D8==	"no education"

replace D8="" if D8=="by urdu madrasa"


* D9
replace	D9=	"1"	if	D9==	"pre-kg"
replace	D9=	"2"	if	D9==	"lower-kg"
replace	D9=	"3"	if	D9==	"upper-kg"
replace	D9=	"4"	if	D9==	"standard 1"
replace	D9=	"5"	if	D9==	"standard 2"
replace	D9=	"6"	if	D9==	"standard 3"
replace	D9=	"7"	if	D9==	"standard 4"
replace	D9=	"8"	if	D9==	"standard 5"
replace	D9=	"9"	if	D9==	"standard 6"
replace	D9=	"10"	if	D9==	"standard 7"
replace	D9=	"11"	if	D9==	"standard 8"
replace	D9=	"12"	if	D9==	"standard 9"
replace	D9=	"13"	if	D9==	"standard 10"
replace	D9=	"14"	if	D9==	"standard 11"
replace	D9=	"15"	if	D9==	"standard 12"
replace	D9=	"16"	if	D9==	"college not completed"
replace	D9=	"17"	if	D9==	"college completed"
replace	D9=	"18"	if	D9==	"post graduate"
replace	D9=	"19"	if	D9==	"no education"



	
	
*F1
//Groping/Grabbing/Rubbing against you, Staring, Touching, Pushing on purpose
//Inappropriate noises like whistling, Staring, Poking/Pinching, Pushing on purpose

gen df1_ggr = 0
replace df1_ggr = 1 if regexm(F1,"Groping/Grabbing/Rubbing against you")==1

gen df1_inappcomm = 0
replace df1_inappcomm = 1 if regexm(F1,"Inappropriate comments")==1

gen df1_inappgest = 0
replace df1_inappgest = 1 if regexm(F1,"Inappropriate gestures")==1

gen df1_inappn = 0
replace df1_inappn = 1 if regexm(F1,"Inappropriate noises like whistling")==1

gen df1_stare = 0
replace df1_stare = 1 if regexm(F1,"Staring")==1

gen df1_touch = 0
replace df1_touch = 1 if regexm(F1,"Touching")==1

gen df1_foll = 0
replace df1_foll = 1 if regexm(F1,"Following")==1

gen df1_wink = 0
replace df1_wink = 1 if regexm(F1,"Winking")==1

gen df1_pp = 0
replace df1_pp = 1 if regexm(F1,"Poking/Pinching")==1

gen df1_pop = 0
replace df1_pop = 1 if regexm(F1,"Pushing on purpose")==1

* how many eve-teasing types
gen sumf1 = df1_ggr+df1_inappcomm+df1_inappgest+df1_inappn+df1_stare+df1_touch+df1_foll+df1_wink+df1_pp+df1_pop

* F2
tab F2

* F4 and F8
local varlist  4 8
foreach var of local varlist{
	cap drop temp`var'
	gen temp`var'=""
	forval i=1/10{
		di "`i'"
		di "`var'"
		local j = `i'+1
		local k = `i'+2
		replace temp`var'="`i'.5" if regexm(F`var',"`i'.+`j'")==1 & regexm(F`var',"`i'[0-9]")!=1 & regexm(F`var',"[0-9]`i'")!=1
		replace temp`var'="`j'.5" if regexm(F`var',"`i'.+`k'")==1 & regexm(F`var',"`i'[0-9]")!=1 & regexm(F`var',"[0-9]`i'")!=1
		//* anything with a 1 and stuff then 2
	}
replace F`var' = temp`var' if length(F`var')>2	
}	

* F5
gen df5_avoidunsaf = 0
replace df5_avoidunsaf = 1 if regexm(F5,"Avoid unsafe areas")==1


* F6
gen df6_ggr = 0
replace df6_ggr = 1 if regexm(F6,"Groping/Grabbing/Rubbing against you")==1

gen df6_inappcomm = 0
replace df6_inappcomm = 1 if regexm(F6,"Inappropriate comments")==1

gen df6_inappgest = 0
replace df6_inappgest = 1 if regexm(F6,"Inappropriate gestures")==1

gen df6_inappn = 0
replace df6_inappn = 1 if regexm(F6,"Inappropriate noises like whistling")==1

gen df6_stare = 0
replace df6_stare = 1 if regexm(F6,"Staring")==1

gen df6_touch = 0
replace df6_touch = 1 if regexm(F6,"Touching")==1

gen df6_foll = 0
replace df6_foll = 1 if regexm(F6,"Following")==1

gen df6_wink = 0
replace df6_wink = 1 if regexm(F6,"Winking")==1

gen df6_pp = 0
replace df6_pp = 1 if regexm(F6,"Poking/Pinching")==1

gen df6_pop = 0
replace df6_pop = 1 if regexm(F6,"Pushing on purpose")==1

* how many eve-teasing types
gen sumf6 = df6_ggr+df6_inappcomm+df6_inappgest+df6_inappn+df6_stare+df6_touch+df6_foll+df6_wink+df6_pp+df6_pop

* G4
gen dg4_avoidunsaf = 0
replace dg4_avoidunsaf = 1 if regexm(G4,"Avoid unsafe areas")==1
replace dg4_avoidunsaf = 1 if regexm(G4,"3")==1


keep studentid formnumber A1 A2 A3 A4 A5 A6 A7 A8 A9 A10_a A10_b A10_c A11 A12 A13 A14 ///
	 A15 A16 B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 B1a_l_4 B1a_l_5 B1_b ///
	 B1_c B2a_m_1 B2a_m_2 B2a_m_3 B2a_m_4 B2a_l_1 B2a_l_2 B2a_l_3 B2a_l_4 B2a_l_5 B2_b B2_c ///
	 B3 B4 B5 B6 B7 B8_a B8_b B9_a B9_b B9_c_1 B9_c_2 B9_c_3 B10 B11 B12 B13 C1 C2 C3 C4 C5 ///
	 C6_a Accountancy Biology Biotechnology BusinessStudies Chemistry ComputerScience ///
	 Economics English EnglishCore EnglishElective Geography Hindi History HomeScience ///
	 Mathematics Philosphy PhysicalEducation Physics PoliticalScience Psychology Sociology ///
	 Other C7_a C8 C9 C10 C11_a C11_b_1 C11_b_2 C11_b_3 C11_b_4 C11_b_5 C12 C13_a C13_b ///
	 C17_a C20 D1 D2 D3* D4 D5* D6 D7 D8 D9 E1 E2 E3 F1 F2 F3_a F3_b F4 F5 F6 F7 F8 F9 G1 G2 ///
	 G3 G4 Remarks concentration d_fem d_delhires d_onlyladies A5_other A6_other A7_other ///
	 B3_other B6_other B8_b_other d_aided d_girls d_coed C3_other C4_other Arabic Bengali ///
	 BusinessLaw Commerce EngineeringDrawing EngineeringGraphics Entrepreneurship Evs ///
	 HindiCore HindiElective Ip It MassComm Music MWT Sanskrit Urdu FineArts Statistics ///
	 Agriculture Dance Fashionstud Informationscience Dataprocessing Persian Journalism ///
	 German Pubad Punjabi C7_b d_oneopt num_coapp d_own* d_par* C14 C15 C16 C17_b C18 ///
	 C19 df1_* sumf1 df5_* df6_* sumf6 orig* *_C12 *_C13_b d_moved notcomplete

replace d_fem=1 if A3==2	 
	 
save "${data}\coded\data_cleaned_part1.dta", replace

* erase appended files
erase "${data}\coded\12_cleaned.dta"
erase "${data}\coded\18_cleaned.dta"
erase "${data}\coded\52_cleaned.dta"
erase "${data}\coded\60_cleaned.dta"
erase "${data}\coded\62_cleaned.dta"

/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 1_2_survey_data_cleaning_p1.do

Description: This do file appends the databases 39_cleaned, 63_cleaned and 14_cleaned, organizes the variables and creates the database data\coded\data_cleaned_part2.dta
=========================================================================*/

* joint cleaning of access/ihd colleges
do "${stata}\subcode\cleanings\SurveyDataCleaning_14"
do "${stata}\subcode\cleanings\SurveyDataCleaning_39"
do "${stata}\subcode\cleanings\SurveyDataCleaning_63"

use "${data}\coded\39_cleaned.dta", clear
tostring  QC12_5, replace
append using "${data}\coded\63_cleaned.dta"
append using "${data}\coded\14_cleaned.dta"

* drop extra vars
drop K* L* M*

* remaing all C section variables
rename QC* C*
rename QD* D*
rename QE* E*
rename QF* F*
rename QG* G*

* A6
gen A6_other=""

* A7
replace A7 = 1 if A7==0

* A10_b
replace	A10_b	=	"1"	if	A10_b	==	"Owned"
replace	A10_b	=	"2"	if	A10_b	==	"Rented"
replace	A10_b	=	"3"	if	A10_b	==	"Allotted"
replace A10_b="" if A10_b=="."

* A10_c
replace	A10_c	=	"1"	if	A10_c	==	"Flat"
replace	A10_c	=	"2"	if	A10_c	==	"Independent house"
replace A10_c="" if A10_c=="."

* A11
destring A11, replace

* A12
replace A12="" if A12=="Refusal To answer"
destring A12, replace

* A13
replace A13="" if A13=="Refusal To answer"
destring A13, replace

* A14
replace A14="" if A14=="Refusal To answer"
destring A14, replace

* A15
replace A15="" if A15=="Refusal To answer"
destring A15, replace

* A16
replace	A16	=	"1"	if	A16	==	"None"
replace	A16	=	"2"	if	A16	==	"Computer"
replace	A16	=	"3"	if	A16	==	"Laptop"
replace	A16	=	"4"	if	A16	==	"Both"
replace A16="" if A16=="."
destring A16, replace

*************
* SECTION B *
*************

* B1_b/ B2_b

local varlist 1_b 2_b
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

replace B`var' = "0200" if B`var' == "2.00"
replace B`var' = "0930" if B`var' == "9or10" 

replace B`var' = "0130" if B`var' =="01.2"
replace B`var' = "0300" if B`var' =="02.4"
replace B`var' = "0330" if B`var' =="220-r-1630"
replace B`var' = "0400" if B`var' =="3:30-4:00"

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
replace B3=. if B3==0

replace B3_other="" if B3_other=="1"| B3_other=="2"

* B4
replace B4=. if B4==0

* B6
replace B6="" if B6=="."| B6=="0"
tostring B6A B6B, replace
replace B6A="" if B6A=="."
replace B6B="" if B6B=="."
rename B6_OTHER B6_other
egen B6_all = concat(B6 B6A B6B) if B6A!="" & B6B!="", punct(",")
egen B6_a = concat(B6 B6A) if B6A!="" & B6B=="", punct(",")
egen B6_b = concat(B6 B6B) if B6A=="" & B6B!="", punct(",")
replace B6 = B6_all if B6A!="" & B6B!=""
replace B6 = B6_a if B6A!="" & B6B=="",
replace B6 = B6_b  if B6A=="" & B6B!=""
drop B6A B6B B6_all B6_a B6_b
replace B6 = "6" if B6 == "7"

* B8_a
rename B8_A B8_a
replace B8_a=. if B8_a==0

* B8_b
rename B8_B B8_b
replace B8_b = "" if B8_b=="0"

replace B8_B_OTHER=lower(B8_B_OTHER)
replace B8_B_OTHER=trim(B8_B_OTHER)
replace B8_B_OTHER="" if B8_B_OTHER=="no"|B8_B_OTHER=="none"|B8_B_OTHER=="alone" ///
|B8_B_OTHER=="na"|B8_B_OTHER=="driver"

replace B8_B_OTHER="4" if B8_B_OTHER=="sister"
replace B8_B_OTHER="1" if B8_B_OTHER=="room mates"

egen temp8b = concat(B8_b B8_B_OTHER) if B8_B_OTHER!="", punct(",")
replace B8_b = temp8b if B8_B_OTHER!=""

drop B8_B_OTHER

* B9_a
rename B9_A B9_a
tostring B9_a, replace

* B9_b
rename B9_B B9_b
replace B9_b = "1" if B9_b=="yes"

* B9_c
rename B9_C1 B9_c_1
rename B9_C2 B9_c_2
rename B9_C3 B9_c_3
rename B9_C4 B9_c_4
rename B9_C5 B9_c_5

* B12
replace B12 = lower(B12)
replace B12 = trim(B12)
replace	B12 = subinstr(B12, "rs.", "",.)
replace	B12 = subinstr(B12, "rs", "",.)
replace	B12 = subinstr(B12, ",", "",.)
replace B12 = "0" if B12=="-"|B12=="nil"|B12=="none"|B12=="not applicable" ///
|B12=="i don't get"|B12=="na"|B12=="not applicable"|B12=="not aplicable"|B12=="self earner"
replace B12 = "" if B12=="unknown"|B12=="refusal"|B12=="refusal to answer"|B12=="do not know" ///
|B12=="don't know"| B12=="not fixed"|B12=="uncountable"|B12=="not specified"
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

replace B13 = "115" if regexm(B13, "bus pass")==1

replace B13 = "" if B13=="unknown"|B13=="refusal"|B13=="refusal to answer"|B13=="do not know" ///
|B13=="don't know"| B13=="not fixed"|B13=="uncountable"|B13=="do not remember"| B13=="na"| ///
|B13=="-"|B13=="not specified"|B13=="."

replace B13 = "0" if B13=="no"|B13=="nil"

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

* C2
egen C2_comb = concat(C2 C2A), punct(",")
replace C2 = C2_comb if C2A!=""
drop C2_comb C2A

* C3
tostring C3, replace

gen d_aided = 0
replace d_aided = 1 if regexm(C3, "aided")==1

gen d_girls = 0
replace d_girls = 1 if regexm(C3, "girl")==1
replace d_girls = 1 if regexm(C3, "convent")==1
replace d_girls = 1 if C3=="3"| C3=="6"

gen d_coed = 0
replace d_coed = 1 if regexm(C3, "coed")==1

destring C3, replace

rename C3_OTHER C3_other

* C4
replace C4 = 3 if C4==4

rename C4_OTHER C4_other

* C5
replace C5 = "" if C5=="."
destring C5, replace

* C6_a
split C6_A5, p("," "&" "/")
drop C6_A5
rename C6_A51 C6_A5
rename C6_A52 C6_A6

egen C6_a4 = concat(C6_A1 C6_A2 C6_A3 C6_A4) if C6_A4!="" & C6_A5=="" & C6_A6=="", punct(", ")
egen C6_a5 = concat(C6_A1 C6_A2 C6_A3 C6_A4 C6_A5) if C6_A5!="" & C6_A6=="", punct(", ")
egen C6_a6 = concat(C6_A1 C6_A2 C6_A3 C6_A4 C6_A5 C6_A6) if C6_A6!="", punct(", ")

gen C6_a = C6_a4 if C6_A4!="" & C6_A5=="" & C6_A6==""
replace C6_a = C6_a5 if C6_A5!="" & C6_A6==""
replace C6_a = C6_a6 if C6_A6!=""

forval i = 1/6{
replace C6_A`i' = proper(C6_A`i')
replace C6_A`i' = trim(C6_A`i')
replace C6_A`i' =subinstr(C6_A`i', ".", "", .)
replace C6_A`i' = "Accountancy" if regexm(C6_A`i',"Acc")
replace C6_A`i' = "Chemistry" if regexm(C6_A`i',"Che")
replace C6_A`i' = "Chemistry" if regexm(C6_A`i',"Ch")==1 & regexm(C6_A`i', "mistry")==1
replace C6_A`i' = "Chemistry" if C6_A`i'=="Cem"
replace C6_A`i' = "Commerce" if regexm(C6_A`i',"Comm")==1 & regexm(C6_A`i',"Ecom")!=1
replace C6_A`i' = "Commerce" if C6_A`i'=="Commerece"
replace C6_A`i' = "Economics" if regexm(C6_A`i',"Econ")
replace C6_A`i' = "Geography" if regexm(C6_A`i',"Geo")
replace C6_A`i' = "History" if regexm(C6_A`i',"Hist")
replace C6_A`i' = "History" if regexm(C6_A`i',"story")
replace C6_A`i' = "PoliticalScience" if C6_A`i'=="Pol Science"
replace C6_A`i' = "PoliticalScience" if C6_A`i'=="PS"
replace C6_A`i' = "PoliticalScience" if regexm(C6_A`i',"Pol")==1 & regexm(C6_A`i', "Sci")==1
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Business Studies"
replace C6_A`i' = "BusinessStudies" if regexm(C6_A`i',"B")==1 & regexm(C6_A`i',"Studies")==1
replace C6_A`i' = "BusinessStudies" if regexm(C6_A`i',"Busi")==1 & regexm(C6_A`i',"Stud")==1
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Busi"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Business Styuies"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Businessstudies"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="B/S"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="BO"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Business"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Bus"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Business Sudies"
replace C6_A`i' = "ComputerScience" if C6_A`i'=="Computer Science"
replace C6_A`i' = "ComputerScience" if C6_A`i'=="C++"
replace C6_A`i' = "ComputerScience" if C6_A`i'=="Comp"
replace C6_A`i' = "ComputerScience" if C6_A`i'=="Computer"
replace C6_A`i' = "ComputerScience" if regexm(C6_A`i',"Comp")==1 & regexm(C6_A`i',"Sc")==1
replace C6_A`i' = "EnglishCore" if C6_A`i'=="English Core"
replace C6_A`i' = "EnglishCore" if C6_A`i'=="English Course"
replace C6_A`i' = "EnglishCore" if C6_A`i'=="Eng"
replace C6_A`i' = "EnglishCore" if C6_A`i'=="Englishy"
replace C6_A`i' = "EnglishCore" if regexm(C6_A`i',"En")==1 & regexm(C6_A`i', "Co")==1
replace C6_A`i' = "EnglishCore" if regexm(C6_A`i',"Eng")==1 & regexm(C6_A`i', "Care")==1
replace C6_A`i' = "EnglishCore" if C6_A`i'=="Enlish"
replace C6_A`i' = "EnglishElective" if C6_A`i'=="English Elective"
replace C6_A`i' = "EnglishElective" if regexm(C6_A`i',"Eng")==1 & regexm(C6_A`i', "Funct")==1
replace C6_A`i' = "EnglishElective" if C6_A`i'=="English Alternative"
replace C6_A`i' = "EnglishElective" if C6_A`i'=="Alternative English"
replace C6_A`i' = "HomeScience" if C6_A`i'=="Home Science"
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="Physical Education"
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="Ph Education"
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="Sports"
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="Physi"
replace C6_A`i' = "PhysicalEducation" if regexm(C6_A`i',"Ph")==1 & regexm(C6_A`i',"Ed")==1
replace C6_A`i' = "PhysicalEducation" if regexm(C6_A`i',"Physical")==1
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="Physed"
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="P Education"
replace C6_A`i' = "Mathematics" if C6_A`i'=="Maths"
replace C6_A`i' = "Mathematics" if regexm(C6_A`i',"Mat")==1
replace C6_A`i' = "Mathematics" if regexm(C6_A`i',"Ma")==1 & regexm(C6_A`i',"th")==1
	
replace C6_A`i' = "Arabic" if C6_A`i'=="Arabic"
replace C6_A`i' = "FineArts" if C6_A`i'=="Fine Arts"
replace C6_A`i' = "FineArts" if regexm(C6_A`i',"Art")
replace C6_A`i' = "FineArts" if C6_A`i'=="Painting"
replace C6_A`i' = "FineArts" if C6_A`i'=="Drawing"
replace C6_A`i' = "FineArts" if C6_A`i'=="Commercial Art"
replace C6_A`i' = "FineArts" if C6_A`i'=="Communication Art"
replace C6_A`i' = "FineArts" if C6_A`i'=="Painitng"
replace C6_A`i' = "Fashionstud" if regexm(C6_A`i',"Fashion")
replace C6_A`i' = "Ip" if C6_A`i'=="Information Practices"
replace C6_A`i' = "Ip" if C6_A`i'=="Info Practices"
replace C6_A`i' = "Ip" if C6_A`i'=="Informative Practice"
replace C6_A`i' = "Ip" if regexm(C6_A`i',"I" "P")
replace C6_A`i' = "Ip" if regexm(C6_A`i',"Inf" "Pra")
replace C6_A`i' = "MassComm" if C6_A`i'=="Mass Communication"
replace C6_A`i' = "MassComm" if C6_A`i'=="Mase Media Stdios"
replace C6_A`i' = "Music" if C6_A`i'=="Music Instrumental"
replace C6_A`i' = "Music" if C6_A`i'=="Hindustani Vocational Music"
replace C6_A`i' = "Music" if regexm(C6_A`i',"Mus")
replace C6_A`i' = "BusinessLaw" if C6_A`i'=="B Law"
replace C6_A`i' = "It" if C6_A`i'=="Information Technology"
replace C6_A`i' = "EngineeringGraphics" if C6_A`i'=="Engineering Graphics"
replace C6_A`i' = "EngineeringGraphics" if regexm(C6_A`i',"Eng")==1 & regexm(C6_A`i',"Graphics")==1
replace C6_A`i' = "EngineeringDrawing" if C6_A`i'=="Engineering Drawing"
replace C6_A`i' = "EngineeringDrawing" if regexm(C6_A`i',"Eng")==1 & regexm(C6_A`i',"Drawing")==1
replace C6_A`i' = "Entrepreneurship" if C6_A`i'=="Entrepreneur"
replace C6_A`i' = "HindiCore" if C6_A`i'=="Hindi Core"
replace C6_A`i' = "HindiElective" if C6_A`i'=="Hindi Elective"
replace C6_A`i' = "HindiCore" if regexm(C6_A`i',"Hindi")==1 & regexm(C6_A`i',"Cor")==1
replace C6_A`i' = "HindiElective" if regexm(C6_A`i',"Hindi")==1 & regexm(C6_A`i',"Elect")==1
replace C6_A`i' = "MWT" if C6_A`i'=="Mutltimedia And Web Tech."
replace C6_A`i' = "MWT" if C6_A`i'=="Wed Designing"
replace C6_A`i' = "MWT" if C6_A`i'=="Animation"
replace C6_A`i' = "MWT" if regexm(C6_A`i',"Multi")
replace C6_A`i' = "MWT" if regexm(C6_A`i',"Web")
replace C6_A`i' = "Psychology" if regexm(C6_A`i',"Ps")==1 & regexm(C6_A`i',"logy")==1
replace C6_A`i' = "Sociology" if regexm(C6_A`i',"^Soc")==1 & regexm(C6_A`i',"$logy")==1
replace C6_A`i' = "Sociology" if regexm(C6_A`i',"ciology")
replace C6_A`i' = "HomeScience" if regexm(C6_A`i',"Hom")==1 & regexm(C6_A`i', "Sci")==1
replace C6_A`i' = "HomeScience" if C6_A`i'=="H Science"
replace C6_A`i' = "HomeScience" if C6_A`i'=="Homescience"
replace C6_A`i' = "Philosophy" if regexm(C6_A`i',"P")==1 &regexm(C6_A`i', "sophy")==1
replace C6_A`i' = "Philosophy" if regexm(C6_A`i',"P")==1 & regexm(C6_A`i', "sphy")==1
replace C6_A`i' = "LegalStudies" if C6_A`i'=="Legal Studies"
replace C6_A`i' = "Physics" if regexm(C6_A`i',"Physics")==1
replace C6_A`i' = "Physics" if C6_A`i'=="Physic"
replace C6_A`i' = "BEd" if C6_A`i'=="B Ed"
replace C6_A`i' = "Biology" if C6_A`i'=="Bio"
}

//drop C6_A*
//drop C6_a1 C6_a2 C6_a3 C6_a4 C6_a5 C6_a6

* C6_b
split C6_B5, p("," "&")
replace C6_B5 = C6_B51
rename C6_B52 C6_B6
drop C6_B51

destring C6_B1 C6_B2 C6_B3 C6_B4 C6_B5 C6_B6, replace

local sublist Accountancy Biology Biotechnology BusinessStudies Chemistry ComputerScience ///
Economics English EnglishCore EnglishElective Geography Hindi History HomeScience Mathematics ///
Philosphy PhysicalEducation Physics PoliticalScience Psychology Sociology Other ///
Arabic Fashionstud FineArts Ip Music BusinessLaw Bengali ///
Commerce Ecommerce Entrepreneurship Evs LegalStudies MassComm Sanskrit Urdu It Punjabi ///
EngineeringGraphics EngineeringDrawing HindiCore HindiElective MWT //EnglishAlternative

foreach sub of local sublist{
	gen `sub' = .
	forval j = 1/6{
		replace `sub' = C6_B`j' if C6_A`j'=="`sub'"
	}
}

* check how many subjects filled
	forval j = 1/6{
		gen d_count`j' = 0
		replace d_count`j' = 1 if C6_B`j'!=.
	}
	
gen sub_count_rep = d_count1+d_count2+d_count3+d_count4+d_count5+d_count6

foreach sub of local sublist{
		gen d_count_`sub' = 0
		replace d_count_`sub' = 1 if `sub'!=.
	}

gen sub_count_calc = d_count_Accountancy +d_count_Biology +d_count_Biotechnology +d_count_BusinessStudies +d_count_Chemistry +d_count_ComputerScience ///
+d_count_Mathematics +d_count_Economics +d_count_English +d_count_EnglishCore +d_count_EnglishElective +d_count_Geography +d_count_Hindi  ///
+d_count_History +d_count_HomeScience +d_count_Philosphy +d_count_PhysicalEducation +d_count_Physics +d_count_PoliticalScience  ///
+d_count_Psychology +d_count_Sociology + d_count_Arabic + d_count_FineArts ///
+ d_count_Music + d_count_BusinessLaw + d_count_Bengali + d_count_Commerce + d_count_Ip + d_count_Entrepreneurship  ///
+ d_count_Evs + d_count_MassComm + d_count_Sanskrit + d_count_Urdu + d_count_It + d_count_Punjabi ///
+ d_count_EngineeringGraphics + d_count_EngineeringDrawing + d_count_HindiCore + d_count_HindiElective + d_count_MWT //d_count_EnglishAlternative 


* C6_b
* done above

* C7_a
rename C7_A C7_a
replace C7_a = . if C7_a==0

* C7_b
rename C7_B C7_b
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
replace	C7_b = subinstr(C7_b, "minutes", "",.)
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
destring temp1, replace

gen temp2 = C7_b if d_minutes==1
destring temp2, replace
replace temp1 = temp2/60 if d_minutes==1

replace temp1 = 1.5 if C7_b=="1  30"
replace temp1 = 1.33 if C7_b=="1  20"
replace temp1 = 1.15 if C7_b=="1-1:30"
replace temp1 = 1.15 if C7_b=="1 - 1  30"
replace temp1 = 14 if C7_b=="14 (sports)"

drop C7_b
rename temp1 C7_b

* C8
	forval j = 1/5{
		replace C8_`j' = lower(C8_`j')
		replace C8_`j' = subinstr(C8_`j', "(", "", .) 
		replace C8_`j' = subinstr(C8_`j', ")", "", .) 
	}

egen C8 = concat(C8_1 C8_2 C8_3 C8_4 C8_5), punct(",")
replace C8 =  	subinstr(C8	,",,,",	""	, .) 
replace C8 =  	subinstr(C8	,",,",	""	, .) 
replace C8 =  	subinstr(C8	,",",	""	, .) if regexm(C8	,"^,")==1
replace C8 =  	subinstr(C8	,",",	""	, .) if regexm(C8	,",$")==1
replace C8 =  	subinstr(C8	,"b.a prog",	"1"	, .) 
replace C8 =  	subinstr(C8	,"b.com(h)",	"2"	, .) 
replace C8 =  	subinstr(C8	,"b.com(p)",	"3"	, .) 
replace C8 =  	subinstr(C8	,"bio_chem(h)",	"4"	, .) 
replace C8 =  	subinstr(C8	,"botany(h)",	"5"	, .) 
replace C8 =  	subinstr(C8	,"chemistry(h)",	"6"	, .) 
replace C8 =  	subinstr(C8	,"economics(h)",	"7"	, .) 
replace C8 =  	subinstr(C8	,"english(h)",	"8"	, .) 
replace C8 =  	subinstr(C8	,"geography(h)",	"9"	, .) 
replace C8 =  	subinstr(C8	,"hindi(h)",	"10"	, .) 
replace C8 =  	subinstr(C8	,"history(h)",	"11"	, .) 
replace C8 =  	subinstr(C8	,"life_science",	"12"	, .) 
replace C8 =  	subinstr(C8	,"bsc_maths(h)",	"13"	, .) 
replace C8 =  	subinstr(C8	,"phy_sci(c.s)",	"14"	, .) 
replace C8 =  	subinstr(C8	,"phy_sci(chem)",	"15"	, .) 
replace C8 =  	subinstr(C8	,"physics(h)",	"16"	, .) 
replace C8 =  	subinstr(C8	,"pol_sci(h)",	"17"	, .) 
replace C8 =  	subinstr(C8	,"sanskrit(h)",	"18"	, .) 
replace C8 =  	subinstr(C8	,"zoology(h)",	"19"	, .) 
replace C8 =  	subinstr(C8	,"ba_math(h)",	"20"	, .) 
replace C8 =  	subinstr(C8	,"journalism",	"21"	, .) 
replace C8 =  	subinstr(C8	,"music",	"22"	, .) 
replace C8 =  	subinstr(C8	,"bsc_statistics",	"23"	, .) 
replace C8 =  	subinstr(C8	,"bsc_physical_sciences",	"24"	, .) 
replace C8 =  	subinstr(C8	,"psychology(h)",	"25"	, .) 
replace C8 =  	subinstr(C8	,"Other (specify)",	"26"	, .) 
replace C8 =  	subinstr(C8	,"computer_science",	"27"	, .) 
replace C8 =  	subinstr(C8	,"sociology(h)",	"28"	, .) 
replace C8 =  	subinstr(C8	,"electronics",	"29"	, .) 
				
replace C8 =  	subinstr(C8	,"pol sci(h)",	"17"	, .) 
replace C8 =  	subinstr(C8	,"biomedical sciences",	"26"	, .) 
replace C8 =  	subinstr(C8	,"philosphy",	"26"	, .) 
replace C8 =  	subinstr(C8	,"pjilosphy",	"26"	, .) 
replace C8 =  	subinstr(C8	,"bsc maths(h)",	"13"	, .) 
replace C8 =  	subinstr(C8	,"bsc statistics",	"23"	, .) 
replace C8 =  	subinstr(C8	,"stats(h)",	"23"	, .) 
replace C8 =  	subinstr(C8	,"life science",	"12"	, .) 
replace C8 =  	subinstr(C8	,"bsc physical sciences",	"24"	, .) 
replace C8 =  	subinstr(C8	,"ba math(h)",	"20"	, .) 
replace C8 =  	subinstr(C8	,"bio chem(h)",	"4"	, .) 
replace C8 =  	subinstr(C8	,"bsc comp sci",	"27"	, .) 
replace C8 =  	subinstr(C8	,"biochemsitry",	"4"	, .) 
replace C8 =  	subinstr(C8	,"mass communication",	"21"	, .) 
replace C8 =  	subinstr(C8	,"mass comm",	"21"	, .) 
replace C8 =  	subinstr(C8	,"sociology",	"28"	, .) 
replace C8 =  	subinstr(C8	,"sanskrit",	"18"	, .) 
replace C8 =  	subinstr(C8	,"psychol(h)",	"25"	, .) 
replace C8 =  	subinstr(C8	,"psychology",	"25"	, .) 

replace C8 =  	subinstr(C8	,".",	""	, .)
replace C8 =  	subinstr(C8	,"hons",	""	, .)
replace C8 =  	subinstr(C8	,"(hons)",	""	, .)
replace C8 =  	subinstr(C8	,"honours",	""	, .)
replace C8 =  	subinstr(C8	,"(honours)",	""	, .)
replace C8 =  	subinstr(C8	,"(h)",	""	, .)

gen d_oneopt = 0
replace d_oneopt = 1 if regexm(C8, ",")!=1

replace C8 = trim(C8)

drop C8_*

* number of other courses the student applied for
egen num_coapp = noccur(C8), string(,)
replace num_coapp= num_coapp+1
lab var num_coapp "Number of courses to which the student applied"

* number of times econ and bcom together

gen C8_econ = regexm(C8, "econ")==1
gen C8_bcom = regexm(C8, "com")==1

* number of times both mentioned if either mentioned
count if C8_econ==1 & C8_bcom==1
count if C8_econ==1 | C8_bcom==1

 *--> econ,bcom = 32%

* C9 and C10 are irrelevant
tostring COLLEGE1 COLLEGE2 COLLEGE3 COLLEGE4 COLLEGE5 COLLEGE6 COLLEGE7 ///
COLLEGE8 COLLEGE9 COLLEGE10 COLLEGE11 COLLEGE12 COLLEGE13 COLLEGE14 COLLEGE15 ///
COLLEGE16 COLLEGE18 COLLEGE19 COLLEGE20, replace

forval i=1/20{	
	cap replace COLLEGE`i' = "" if COLLEGE`i'=="."
}

egen C9 = concat(COLLEGE1 COLLEGE2 COLLEGE3 COLLEGE4 COLLEGE5 COLLEGE6 COLLEGE7 ///
COLLEGE8 COLLEGE9 COLLEGE10 COLLEGE11 COLLEGE12 COLLEGE13 COLLEGE14 COLLEGE15 ///
COLLEGE16 COLLEGE18 COLLEGE19 COLLEGE20), punct(",")
replace C9 =  	subinstr(C9	,",,,,,,,,,,,,,,,,,,",	""	, .) 
replace C9 =  	subinstr(C9	,",,,,,,,,,,,,,,,,,",	""	, .) 
replace C9 =  	subinstr(C9	,",,,,,,,,,,,,,,,,",	""	, .) 
replace C9 =  	subinstr(C9	,",,,,,,,,,,,,,,,",	""	, .) 
replace C9 =  	subinstr(C9	,",,,,,,,,,,,,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,,,,,,,,,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,,,,,,,,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,,,,,,,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,,,,,,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,,,,,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,,,,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,,,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,,",	""	, .)
replace C9 =  	subinstr(C9	,",,,",	""	, .)
replace C9 =  	subinstr(C9	,",,",	""	, .)

replace C9 = lower(C9)
replace C9 = trim(C9)

rename C9 C10 // we dropped C9 in the later surveys

drop COLLEGE*

* C11 variables

egen C11_a = concat(C11_A1 C11_A2 C11_A3 C11_A4 C11_A5), punct(",")

replace C11_a =  	subinstr(C11_a	,",,,,,",	""	, .)
replace C11_a =  	subinstr(C11_a	,",,,,",	""	, .)
replace C11_a =  	subinstr(C11_a	,",,,",	""	, .)
replace C11_a =  	subinstr(C11_a	,",,",	""	, .)

rename C11_B* C11_b*
rename C11_b1 C11_b_1
rename C11_b2 C11_b_2
rename C11_b3 C11_b_3
rename C11_b4 C11_b_4
rename C11_b5 C11_b_5

drop C11_A*


* C12

forval i=1/6{	
	tostring C12_`i', replace
	cap replace C12_`i' = "" if C12_`i'=="."
}

egen C12 = concat(C12_1 C12_2 C12_3 C12_4 C12_5 C12_6 C12_OTHER), punct(",")

replace C12 =  	subinstr(C12	,",,,,,,",	""	, .)
replace C12 =  	subinstr(C12	,",,,,,",	""	, .)
replace C12 =  	subinstr(C12	,",,,,",	""	, .)
replace C12 =  	subinstr(C12	,",,,",	""	, .)
replace C12 =  	subinstr(C12	,",,",	""	, .)
replace C12 =  	subinstr(C12	,",",	""	, .) if regexm(C12	,",$")==1

drop C12_*

* C13_a
rename C13_A C13_a
replace C13_a = "1" if C13_a=="1,2"
replace C13_a = "1" if C13_a=="1, 2"
replace C13_a = "" if C13_a=="."
destring C13_a, replace

* C13_b
forval i=1/5{	
	tostring C13_B`i', replace
	cap replace C13_B`i' = "" if C13_B`i'=="."
}

egen C13_b = concat(C13_B1 C13_B2 C13_B3 C13_B4 C13_B5 C13_B5_OTHER), punct(",")

replace C13_b =  	subinstr(C13_b	,",,,,,,",	""	, .)
replace C13_b =  	subinstr(C13_b	,",,,,,",	""	, .)
replace C13_b =  	subinstr(C13_b	,",,,,",	""	, .)
replace C13_b =  	subinstr(C13_b	,",,,",	""	, .)
replace C13_b =  	subinstr(C13_b	,",,",	""	, .)
replace C13_b =  	subinstr(C13_b	,",",	""	, .) if regexm(C13_b	,",$")==1

replace C13_b =lower(C13_b)
replace C13_b =trim(C13_b)

drop C13_B*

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
replace temp`var' = subinstr(temp`var', "+", "", .)
destring temp`var', replace
replace temp`var' = . if temp`var'>7
drop C`var'
rename temp`var' C`var'
}

* C16 and C17_b

rename C17_B C17_b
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
replace temp`var'= "0.75" if  C`var' == "0.5 to 1"
replace temp`var'= "1.25" if  C`var' == "1-1.5"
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
	rename C17_A C17_a
	replace C17_a = . if C17_a==0

	
* ranges to be fixed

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

*************
* Section D *
*************	

* D3
forval i =1/4{
	rename D3_A`i' D3_a_`i'
	rename D3_B`i' D3_b_`i'
	rename D3_C`i' D3_c_`i'
	rename D3_D`i' D3_d_`i'
	rename D3_E`i' D3_e_`i'
	rename D3_F`i' D3_f_`i'
	rename D3_G`i' D3_g_`i'
	rename D3_H`i' D3_h_`i'
	rename D3_I`i' D3_i_`i'
}	

* D4
rename D4_1 D4

* D5
forval i =1/4{
	rename D5_A`i' D5_a_`i'
	rename D5_B`i' D5_b_`i'
	rename D5_C`i' D5_c_`i'
	rename D5_D`i' D5_d_`i'
	rename D5_E`i' D5_e_`i'
	rename D5_F`i' D5_f_`i'
	rename D5_G`i' D5_g_`i'
	rename D5_H`i' D5_h_`i'
	rename D5_I`i' D5_i_`i'
}

*************
* Section E *
*************	
egen E1 = concat(E1_A E1_B E1_C E1_D E1_E), punct(",")	
egen E2 = concat(E2_A E2_B E2_C E2_D E2_E), punct(",")	
egen E3 = concat(E3_A E3_B E3_C E3_D E3_E), punct(",")	

forval j = 1/3{
	replace E`j' =  	subinstr(E`j'	,",,,,,",	""	, .)
	replace E`j' =  	subinstr(E`j'	,",,,,",	""	, .)
	replace E`j' =  	subinstr(E`j'	,",,,",	""	, .)
	replace E`j' =  	subinstr(E`j'	,",,",	""	, .)
}

drop E1_* E2_* E3_*

*************
* Section F *
*************	
* F1	
local varlist A B C D E F G OTHER
foreach var of local varlist{
	tostring F1_`var', replace
	cap replace F1_`var' = "" if F1_`var'=="."
}

egen F1 = concat(F1_A F1_B F1_C F1_D F1_E F1_F F1_G), punct(",")

replace F1 =  	subinstr(F1	,",,,,,,,",	""	, .)
replace F1 =  	subinstr(F1	,",,,,,,",	""	, .)
replace F1 =  	subinstr(F1	,",,,,,",	""	, .)
replace F1 =  	subinstr(F1	,",,,,",	""	, .)
replace F1 =  	subinstr(F1	,",,,",	""	, .)
replace F1 =  	subinstr(F1	,",,",	""	, .)
//replace F1 =  	subinstr(F1	,",",	""	, .) if regexm(F1	,",$")==1

drop F1_A F1_B F1_C F1_D F1_E F1_F F1_G
rename F1_OTHER F1_other

*F1
//Groping/Grabbing/Rubbing against you, Staring, Touching, Pushing on purpose
//Inappropriate noises like whistling, Staring, Poking/Pinching, Pushing on purpose

gen df1_ggr = 0
replace df1_ggr = 1 if regexm(F1,"Groping/Grabbing/Rubbing against you")==1
replace df1_ggr = 1 if regexm(F1,"1,")==1
replace df1_ggr = 1 if F1=="1"

gen df1_inappcomm = 0
replace df1_inappcomm = 1 if regexm(F1,"Inappropriate comments")==1
replace df1_inappcomm = 1 if regexm(F1,"2,")==1	
replace df1_inappcomm = 1 if F1=="2"

gen df1_inappgest = 0
replace df1_inappgest = 1 if regexm(F1,"Inappropriate gestures")==1
replace df1_inappgest = 1 if regexm(F1,"3,")==1
replace df1_inappgest = 1 if F1=="3"

gen df1_inappn = 0
replace df1_inappn = 1 if regexm(F1,"Inappropriate noises like whistling")==1
replace df1_inappn = 1 if regexm(F1,"4")==1

gen df1_stare = 0
replace df1_stare = 1 if regexm(F1,"Staring")==1
replace df1_stare = 1 if regexm(F1,"5")==1

gen df1_touch = 0
replace df1_touch = 1 if regexm(F1,"Touching")==1
replace df1_touch = 1 if regexm(F1,"6")==1

gen df1_foll = 0
replace df1_foll = 1 if regexm(F1,"Following")==1
replace df1_foll = 1 if regexm(F1,"7")==1

gen df1_wink = 0
replace df1_wink = 1 if regexm(F1,"Winking")==1
replace df1_wink = 1 if regexm(F1,"8")==1

gen df1_pp = 0
replace df1_pp = 1 if regexm(F1,"Poking/Pinching")==1
replace df1_pp = 1 if regexm(F1,"9")==1

gen df1_pop = 0
replace df1_pop = 1 if regexm(F1,"Pushing on purpose")==1
replace df1_pop = 1 if regexm(F1,"10")==1

* how many eve-teasing types
gen sumf1 = df1_ggr+df1_inappcomm+df1_inappgest+df1_inappn+df1_stare+df1_touch+df1_foll+df1_wink+df1_pp+df1_pop

* F2
tab F2

replace F2 = "1" if F2=="1, 2,3,4"
replace F2 = "1" if F2=="1, 4"
replace F2 = "2" if F2=="2, 3"
replace F2 = "2" if F2=="2, 3, 4"
replace F2 = "3" if F2=="3, 4"
replace F2 = "1" if F2=="Often or daily"
replace F2 = "2" if F2=="Once a week"
replace F2 = "3" if F2=="Once a month"
replace F2 = "4" if F2=="Rarely"
replace F2 = "5" if F2=="Never"

* F3_a
rename F3_A F3_a
replace F3_a = "" if F3_a=="."|F3_a=="4"
replace F3_a = "1" if F3_a=="Yes"
replace F3_a = "2" if F3_a=="No"

* F3_b
forval i=1/5{	
	tostring F3_B`i', replace
	cap replace F3_B`i' = "" if F3_B`i'=="."
	replace F3_B`i' =lower(F3_B`i')
	replace F3_B`i' =trim(F3_B`i')
	replace F3_B`i' =  	subinstr(F3_B`i'	,"friends",	"1"	, .)
	replace F3_B`i' =  	subinstr(F3_B`i'	,"parents",	"3"	, .)
	replace F3_B`i' =  	subinstr(F3_B`i'	,"relative", "5"	, .)
	replace F3_B`i' =  	subinstr(F3_B`i'	,"siblings", "4"	, .)
}

egen F3_b = concat(F3_B1 F3_B2 F3_B3 F3_B4 F3_B5 F3_B_OTHER), punct(",")

replace F3_b =  	subinstr(F3_b	,",,,,,,",	""	, .)
replace F3_b =  	subinstr(F3_b	,",,,,,",	""	, .)
replace F3_b =  	subinstr(F3_b	,",,,,",	""	, .)
replace F3_b =  	subinstr(F3_b	,",,,",	""	, .)
replace F3_b =  	subinstr(F3_b	,",,",	""	, .)
replace F3_b =  	subinstr(F3_b	,",,",	""	, .)
//replace F3_b =  	subinstr(F3_b	,",",	""	, .) if regexm(F3_b	,",$")==1

drop F3_B*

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
forval i=1/7{	
	tostring F5_`i', replace
	cap replace F5_`i' = "" if F5_`i'=="."
	replace F5_`i' =lower(F5_`i')
	replace F5_`i' =trim(F5_`i')
}

egen F5 = concat(F5_1 F5_2 F5_3 F5_4 F5_5 F5_6 F5_6 F5_7), punct(",")

replace F5 =  	subinstr(F5	,",,,,,,",	""	, .)
replace F5 =  	subinstr(F5	,",,,,,",	""	, .)
replace F5 =  	subinstr(F5	,",,,,",	""	, .)
replace F5 =  	subinstr(F5	,",,,",	""	, .)
replace F5 =  	subinstr(F5	,",,",	""	, .)
replace F5 =  	subinstr(F5	,",,",	""	, .)

drop F5_*

gen df5_avoidunsaf = 0
replace df5_avoidunsaf = 1 if regexm(F5,"avoid unsafe areas")==1
replace df5_avoidunsaf = 1 if regexm(F5,"3")==1


* F6
forval i=1/7{	
	tostring F6_`i', replace
	cap replace F6_`i' = "" if F6_`i'=="."
	replace F6_`i' =lower(F6_`i')
	replace F6_`i' =trim(F6_`i')
}

egen F6 = concat(F6_1 F6_2 F6_3 F6_4 F6_5 F6_6 F6_6 F6_7 F6_OTHER), punct(",")

replace F6 =  	subinstr(F6	,",,,,,,,",	""	, .)
replace F6 =  	subinstr(F6	,",,,,,,",	""	, .)
replace F6 =  	subinstr(F6	,",,,,,",	""	, .)
replace F6 =  	subinstr(F6	,",,,,",	""	, .)
replace F6 =  	subinstr(F6	,",,,",	""	, .)
replace F6 =  	subinstr(F6	,",,",	""	, .)
replace F6 =  	subinstr(F6	,",,",	""	, .)

drop F6_*

gen df6_ggr = 0
replace df6_ggr = 1 if regexm(F6,"groping/grabbing/rubbing against you")==1
replace df6_ggr = 1 if regexm(F6,"1")==1


gen df6_inappcomm = 0
replace df6_inappcomm = 1 if regexm(F6,"inappropriate comments")==1
replace df6_inappcomm = 1 if regexm(F6,"2")==1

gen df6_inappgest = 0
replace df6_inappgest = 1 if regexm(F6,"inappropriate gestures")==1
replace df6_inappgest = 1 if regexm(F6,"3")==1

gen df6_inappn = 0
replace df6_inappn = 1 if regexm(F6,"inappropriate noises like whistling")==1
replace df6_inappn = 1 if regexm(F6,"4")==1

gen df6_stare = 0
replace df6_stare = 1 if regexm(F6,"staring")==1
replace df6_stare = 1 if regexm(F6,"5")==1

gen df6_touch = 0
replace df6_touch = 1 if regexm(F6,"touching")==1
replace df6_touch = 1 if regexm(F6,"6")==1

gen df6_foll = 0
replace df6_foll = 1 if regexm(F6,"following")==1
replace df6_foll = 1 if regexm(F6,"7")==1

gen df6_wink = 0
replace df6_wink = 1 if regexm(F6,"winking")==1
replace df6_wink = 1 if regexm(F6,"8")==1

gen df6_pp = 0
replace df6_pp = 1 if regexm(F6,"poking/pinching")==1
replace df6_pp = 1 if regexm(F6,"9")==1

gen df6_pop = 0
replace df6_pop = 1 if regexm(F6,"pushing on purpose")==1
replace df6_pop = 1 if regexm(F6,"10")==1

* how many eve-teasing types
gen sumf6 = df6_ggr+df6_inappcomm+df6_inappgest+df6_inappn+df6_stare+df6_touch+df6_foll+df6_wink+df6_pp+df6_pop

* F7
tab F7

replace F7 = "1" if F7=="1,2,3,4,5"
replace F7 = "1" if F7=="1,2,3,4"
replace F7 = "1" if F7=="1, 4"
replace F7 = "2" if F7=="2, 3"
replace F7 = "2" if F7=="2,3,4"
replace F7 = "3" if F7=="3, 4"
replace F7 = "1" if F7=="Often or daily"
replace F7 = "2" if F7=="Once a week"
replace F7 = "3" if F7=="Once a month"
replace F7 = "4" if F7=="Rarely"
replace F7 = "5" if F7=="Never"

* F9
forval i=1/8{	
	tostring F9_`i', replace
	cap replace F9_`i' = "" if F9_`i'=="."
	replace F9_`i' =lower(F9_`i')
	replace F9_`i' =trim(F9_`i')
}

egen F9 = concat(F9_1 F9_2 F9_3 F9_4 F9_5 F9_6 F9_6 F9_7 F9_8 F9_OTHER), punct(",")

replace F9 =  	subinstr(F9	,",,,,,,,,",	""	, .)
replace F9 =  	subinstr(F9	,",,,,,,,",	""	, .)
replace F9 =  	subinstr(F9	,",,,,,,",	""	, .)
replace F9 =  	subinstr(F9	,",,,,,",	""	, .)
replace F9 =  	subinstr(F9	,",,,,",	""	, .)
replace F9 =  	subinstr(F9	,",,,",	""	, .)
replace F9 =  	subinstr(F9	,",,",	""	, .)
replace F9 =  	subinstr(F9	,",,",	""	, .)

drop F9_*

* G1
local varlist A B C D E F G OTHER
foreach var of local varlist{
	tostring G1_`var', replace
	cap replace G1_`var' = "" if G1_`var'=="."
}

egen G1 = concat(G1_A G1_B G1_C G1_D G1_E G1_F G1_G), punct(",")

replace G1 =  	subinstr(G1	,",,,,,,,",	""	, .)
replace G1 =  	subinstr(G1	,",,,,,,",	""	, .)
replace G1 =  	subinstr(G1	,",,,,,",	""	, .)
replace G1 =  	subinstr(G1	,",,,,",	""	, .)
replace G1 =  	subinstr(G1	,",,,",	""	, .)
replace G1 =  	subinstr(G1	,",,",	""	, .)
//replace G1 =  	subinstr(G1	,",",	""	, .) if regexm(G1	,",$")==1

drop G1_A G1_B G1_C G1_D G1_E G1_F G1_G
rename G1_OTHER G1_other

* G3
rename G3_A G3

* G4
forval i=1/7{	
	tostring G4_`i', replace
	cap replace G4_`i' = "" if G4_`i'=="."
	replace G4_`i' =lower(G4_`i')
	replace G4_`i' =trim(G4_`i')
}

egen G4 = concat(G4_1 G4_2 G4_3 G4_4 G4_5 G4_6 G4_6 G4_7), punct(",")

replace G4 =  	subinstr(G4	,",,,,,,",	""	, .)
replace G4 =  	subinstr(G4	,",,,,,",	""	, .)
replace G4 =  	subinstr(G4	,",,,,",	""	, .)
replace G4 =  	subinstr(G4	,",,,",	""	, .)
replace G4 =  	subinstr(G4	,",,",	""	, .)
replace G4 =  	subinstr(G4	,",,",	""	, .)

drop G4_*

gen dg4_avoidunsaf = 0
replace dg4_avoidunsaf = 1 if regexm(G4,"avoid unsafe areas")==1
replace dg4_avoidunsaf = 1 if regexm(G4,"3")==1

drop ampm_1_b ampm_2_b d_count* d_minutes d_minutes_16 d_minutes_17_b len_* mean_* ph ph_* sub_count* temp* tag zero*

keep studentid formnumber A1 A2 A3 A4 A5 A6 A7 A8 A9 A10_a A10_b A10_c A11 A12 A13 A14 ///
	 A15 A16 B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 B1a_l_4 B1a_l_5 B1_b ///
	 B1_c B2a_m_1 B2a_m_2 B2a_m_3 B2a_m_4 B2a_l_1 B2a_l_2 B2a_l_3 B2a_l_4 B2a_l_5 B2_b B2_c ///
	 B3 B4 B5 B6 B7 B8_a B8_b B9_a B9_b B9_c_1 B9_c_2 B9_c_3 B10 B11 B12 B13 C1 C2 C3 C4 C5 ///
	 C6_a Accountancy Biology Biotechnology BusinessStudies Chemistry ComputerScience ///
	 Economics English EnglishCore EnglishElective Geography Hindi History HomeScience ///
	 Mathematics Philosphy PhysicalEducation Physics PoliticalScience Psychology Sociology ///
	 Other C7_a C8 C10 C11_a C11_b_1 C11_b_2 C11_b_3 C11_b_4 C11_b_5 C12 C13_a C13_b ///
	 C17_a C20 D1 D2 D3* D4 D5* D6 D7 D8 D9 E1 E2 E3 F1 F2 F3_a F3_b F4 F5 F6 F7 F8 F9 G1 G2 ///
	 G3 G4 concentration d_fem d_delhires  A5_other A6_other A7_other ///
	 B3_other B6_other  d_aided d_girls d_coed C3_other C4_other Arabic Bengali ///
	 BusinessLaw Commerce EngineeringDrawing EngineeringGraphics Entrepreneurship Evs ///
	 HindiCore HindiElective Ip It MassComm Music MWT Sanskrit Urdu FineArts  ///
	 Fashionstud Punjabi C7_b d_oneopt num_coapp d_own* d_par* C14 C15 C16 C17_b C18 ///
	 C19 df1_* sumf1 df5_* df6_* sumf6 ///
	 F1_other G1_other Ecommerce LegalStudies dg4_avoidunsaf orig* *_C12 *_C13_b d_moved notcomplete
	 // C9 Remarks d_onlyladies B8_b_other Statistics Agriculture Dance Informationscience Dataprocessing
	 // Persian Journalism Pubad 
	 // German

* to emsure append	
tostring A8, replace
tostring B1_c, replace
tostring B2_c, replace
tostring B2a_m_*, replace
tostring B8_a, replace
tostring C7_a, replace	
tostring C17_a, replace	
tostring D1, replace	
tostring D2, replace	
tostring D3_a_*, replace
tostring D3_f_*, replace
tostring D3_g_*, replace
tostring D4, replace
tostring D5_a_*, replace
tostring D5_e_*, replace
tostring D5_f_*, replace
tostring D5_g_*, replace
tostring Other, replace

* cleaning D6-D9
forval j=6/9{
	replace D`j' = lower(D`j')
	replace D`j' = trim(D`j')
}

* D8
replace D8= "18" if D8=="18- phd"
replace D8= "18" if D8=="ph.d"
replace D8= "18" if D8=="post graduate"
replace D8= "11" if D8=="8th class"
replace D8= "12" if D8=="strandard 9"
replace D8= "17" if D8=="college completed"
replace D8= "16" if D8=="college not completed"
replace D8= "19" if D8=="no education"
replace D8= "" if D8=="dnk"

* D9
replace D9= "17" if D9=="college completed"
replace D9= "16" if D9=="college not completed"
replace D9= "19" if D9=="no education"
replace D9= "8" if D9=="standard 5"
replace D9= "10" if D9=="standard 7"

replace d_fem=1 if A3==2
	
save "${data}\coded\data_cleaned_part2.dta", replace

* erase appended files
erase "${data}\coded\14_cleaned.dta"
erase "${data}\coded\39_cleaned.dta"
erase "${data}\coded\63_cleaned.dta"

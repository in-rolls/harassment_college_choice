/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 1_6_1_ss_survey_data_cleaning.do

Description: 
Join cutoff lists one by one to the survey data
Subjects category and year of admission
Then we will append them all and keep the exhaustive choice set (upto 5th cutoff list)

called in 1_6_ss_survey_data_cleaning.do
=========================================================================*/

mkdir "${data}/coded/ss"

	forval k=1/10{

			* 2013
				use "${data}/coded/SS_alldelhi", clear
				joinby A2 A6 A8 using "${data}/coded/AC_Sc_2013_`k'_cleaned.dta"
				cap tostring cutoff*, replace
				save "${data}/coded/ss/alldata_2013_`k'm.dta", replace // first cutoff list for 2013 merged

			* 2014
				use "${data}/coded/SS_alldelhi", clear
				joinby A2 A6 A8 using "${data}/coded/AC_Sc_2014_`k'_cleaned.dta"
				cap tostring cutoff*, replace
				save "${data}/coded/ss/alldata_2014_`k'm.dta", replace // 1st cutoff list for 2014 merged

	}
	
* 2015 has 12 cutoff lists	
	forval k=1/12{
			* 2015 // 139 - 2015-16 year students (1st year students)
				use "${data}/coded/SS_alldelhi", clear
				joinby A2 A6 A8 using "${data}/coded/AC_Sc_2015_`k'_cleaned.dta"
				cap tostring cutoff*, replace
				//tostring A1, replace
				save "${data}/coded/alldata_2015_`k'm.dta", replace // 1st cutoff list for 2015 merged
}	

* append all three years together for each cutoff list
	forval k=1/10{	
			use "${data}/coded/ss/alldata_2013_`k'm.dta", clear
			append using "${data}/coded/ss/alldata_2014_`k'm.dta"
			append using "${data}/coded/alldata_2015_`k'm.dta"
			gen co_list = `k'
			save "${data}/coded/ss/all_co`k'.dta", replace
	}	

forval k=11/12{	
			use "${data}/coded/alldata_2015_`k'm.dta"
			gen co_list = `k'
			save "${data}/coded/ss/all_co`k'.dta", replace
	}		

* important step - put all the data together
* append all cutoff lists together

	set more off
	use "${data}/coded/ss/all_co1.dta", clear
	append using "${data}/coded/ss/all_co2.dta"
	append using "${data}/coded/ss/all_co3.dta"
	append using "${data}/coded/ss/all_co4.dta"
	append using "${data}/coded/ss/all_co5.dta"
	append using "${data}/coded/ss/all_co6.dta"
	append using "${data}/coded/ss/all_co7.dta"
	append using "${data}/coded/ss/all_co8.dta"
	append using "${data}/coded/ss/all_co9.dta"
	append using "${data}/coded/ss/all_co10.dta"
	append using "${data}/coded/ss/all_co11.dta"
	append using "${data}/coded/ss/all_co12.dta"

	
	* number of students
	cap drop *nums
	bys studentid: gen nums=_n==1
	egen tot_nums = total(nums)
	su tot_nums
	
	// students taking subjects (not in main sample) don't match with the co lists
	//------------> 570 students
	
	//tostring A1_co, replace
		gen d_coincs = 0
		replace d_coincs = 1 if A1 == A1_co
	destring A1_co, replace
*************
* this gives us all survey data with all cutoff lists joined
*************

* now we clean all cutoffs based on each college's criteria	

* subject and bof cleaning - same do file as used for the full survey
	do "${stata}/subcode/1_5_subject_cleaning.do"

	cap drop NV* AI* W* ne* NP* D1 D2 D3* D4 D5* D6 D7 D8 D9 E1 E2 E3 F1 F2 F3* F4 ///
	F5 F6 F7 F8 F9 G1 G2 G3 G4 Remarks En* Hn* F1_other G1_other

	* CUTOFFS code
	* prepare cutoffs for merge - DESTRING them
	tostring cutoff*, replace
	local colist norange lb ub
	foreach type of local colist{
		replace cutoff_`type'= lower(cutoff_`type')
		replace cutoff_`type'= trim(cutoff_`type')
		replace cutoff_`type'= "" if cutoff_`type'=="contact college"
		replace cutoff_`type'= "" if cutoff_`type'=="֢x96"
		replace cutoff_`type' = subinstr(cutoff_`type', "*", "", .) 
		replace cutoff_`type' = subinstr(cutoff_`type', "#", "", .)
		replace cutoff_`type' = subinstr(cutoff_`type', "(ac)", "", .) 
		replace cutoff_`type' = subinstr(cutoff_`type', " ", "", .) 
		replace cutoff_`type' = "97.75" if cutoff_`type'=="97.97.75"
		replace cutoff_`type' = "52.5" if cutoff_`type'=="52(5"
		replace cutoff_`type' = "0" if cutoff_`type'=="alleligible"
	}

	destring cutoff_norange cutoff_lb cutoff_ub, ignore("*" `=char(10)' "#" "@") replace
	
* diff between upper and lower bound
	gen co_range = cutoff_ub - cutoff_lb

* the main cutoff variable
	gen cutoff_withcomm = .

* gen category variable based on A6 to allow code to run
	gen category = ""
	replace category = "general" if A6=="1"
	replace category = "sc" if A6=="2"
	replace category = "st" if A6=="3"
	replace category = "obc" if A6=="4"
	replace category = "pwd" if A6=="5"

* number of students
cap drop *nums
bys studentid: gen nums=_n==1
egen tot_nums = total(nums)
su tot_nums

drop En* Hn* NV* Voc* NVMS* AI* WP* WE* WH* WPY* NPE* Raj*

gen A5="" // to allow code to run

save "${data}/coded/ss_postsubclean.dta", replace

//------------------> 570 students

	* run cut-off cleaning do file
	* cutoff lists - 1 to 5
	forval l = 1/5{

		use "${data}/coded/ss_postsubclean.dta", clear
		
		di `l'
		
		keep if co_list==`l'
		
		do "${stata}/subcode/cutoffs/cutoff_comm1314_`l'.do"
		do "${stata}/subcode/cutoffs/cutoff_comm1415_`l'.do"
		do "${stata}/subcode/cutoffs/cutoff_comm1516_`l'.do"
		
		replace cutoff_withcomm = cutoff_norange if cutoff_withcomm==. & cutoff_norange!=.
		//tostring A1_co, replace
		replace cutoff_withcomm = cutoff_lb if cutoff_withcomm==. & A1_co ==A1
		replace cutoff_withcomm = cutoff_ub if cutoff_withcomm==. & cutoff_norange==.
		replace cutoff_withcomm = cutoff_norange if cutoff_withcomm<15 & cutoff_norange!=.
		replace cutoff_withcomm = cutoff_ub if cutoff_withcomm<15 & cutoff_norange==. & cutoff_ub!=.

		* replace missing C5 with modal value
		bys studentid: egen mode_C5 = mode(C5), max
		replace C5 = mode_C5 if C5==.
		
		* choice set is colleges which have a cutoff = or < the bof
		gen d_incs = 1 if cutoff_withcomm<=C5
		replace d_coincs = 1 if A1 == A1_co // 28% of the cases the chosen college in not in CS 
										  // after C5 =C5_calc change below	, this is now 20%
		keep if d_incs==1 | d_coincs==1
		// sometimes the coll becomes accessible in a later co list
		// sometimes the editing reduced students C5 which made college inaccessible (rare)
		
		* keep only one observation of college per choice set
		gsort studentid A1_co -cutoff_withcomm // lower cutoff on top
		by studentid A1_co: gen csid = _n
		keep if csid==1
		
		save "${data}/coded/ss/choiceset_`l'_only.dta", replace
	}
	
* cutoff lists 6 to 10	
	forval l = 6/12{

		use "${data}/coded/ss_postsubclean.dta", clear
		
		di `l'
		
		keep if co_list== `l'
		
		do "${stata}/subcode/cutoffs/cutoff_comm1314_6onwards.do"
		do "${stata}/subcode/cutoffs/cutoff_comm1415_6onwards.do"
		do "${stata}/subcode/cutoffs/cutoff_comm1516_6onwards.do"
		
		replace cutoff_withcomm = cutoff_norange if cutoff_withcomm==. & cutoff_norange!=.
		// tostring A1_co, replace
		replace cutoff_withcomm = cutoff_lb if cutoff_withcomm==. & A1_co ==A1
		replace cutoff_withcomm = cutoff_ub if cutoff_withcomm==. & cutoff_norange==.
		replace cutoff_withcomm = cutoff_norange if cutoff_withcomm<15 & cutoff_norange!=.
		replace cutoff_withcomm = cutoff_ub if cutoff_withcomm<15 & cutoff_norange==. & cutoff_ub!=.

		* replace missing C5 with modal value
		bys studentid: egen mode_C5 = mode(C5), max
		replace C5 = mode_C5 if C5==.
		
		* choice set is colleges which have a cutoff = or < the bof
		
		gen d_incs = 1 if cutoff_withcomm<=C5
		*gen d_coincs = 0
		replace d_coincs = 1 if A1 == A1_co // 10.5% of students don't have chosen college in CS (after we go upto the final cutoff list)
		
		keep if d_incs==1 | d_coincs==1
		// sometimes the editing reduced students C5 which made college inaccessible (rare)
		
		* keep only one observation of college per choice set
		gsort studentid A1_co -cutoff_withcomm // lower cutoff on top
		by studentid A1_co: gen csid = _n 
		keep if csid==1
		
		save "${data}/coded/ss/choiceset_`l'_only.dta", replace
	}	
	
* create choice set from each cutoff list
* the append choice set from all cutoff lists
* drop duplicates in choice set i.e. studentid, A1_co_name

use "${data}/coded/ss/choiceset_1_only.dta", clear
append using "${data}/coded/ss/choiceset_2_only.dta"
append using "${data}/coded/ss/choiceset_3_only.dta"
append using "${data}/coded/ss/choiceset_4_only.dta"
append using "${data}/coded/ss/choiceset_5_only.dta"
append using "${data}/coded/ss/choiceset_6_only.dta"
append using "${data}/coded/ss/choiceset_7_only.dta"
append using "${data}/coded/ss/choiceset_8_only.dta"
append using "${data}/coded/ss/choiceset_9_only.dta"
append using "${data}/coded/ss/choiceset_10_only.dta"
append using "${data}/coded/ss/choiceset_11_only.dta"
append using "${data}/coded/ss/choiceset_12_only.dta"

sort studentid A1_co

cap drop *nums
bys studentid: gen nums=_n==1
egen tot_nums = total(nums)
su tot_nums

///----------> 570 students

* replace cutoff with cutoff applicable for the student
/*tostring cutoff_withcomm, replace
replace cutoff = cutoff_withcomm if cutoff_withcomm!="."
gen drange = 0
replace drange = 1 if regexm(cutoff,"-")==1
destring cutoff, replace */

* destringing A1_co again (to ensure that the code runs)
destring A1_co, replace
drop if A1_co==.

* fix cutoff_withcomm
replace cutoff_withcomm= cutoff_norange if cutoff_withcomm ==0 & cutoff_norange!=0 & cutoff_norange!=.
replace cutoff_withcomm = . if 	cutoff=="closed"| cutoff=="waiting list"| regexm(cutoff,"[0-9]")!=1 | ///
								cutoff=="(wl)"|cutoff=="contact college"| cutoff=="wl"| ///
								cutoff=="."| regexm(cutoff, "against")==1| ///
								regexm(cutoff,"cancel")==1|regexm(cutoff, "(wl)")==1| ///
								regexm(cutoff,"wl")==1

* cutoff_withcomm = 0 but there is a range given in ub/lb - assume its for differences in concentration-stream combo
replace cutoff_withcomm = cutoff_lb if cutoff_withcomm==0 & concentration == stream & stream!=0
replace cutoff_withcomm = cutoff_ub if cutoff_withcomm==0 & concentration != stream & stream!=0

* now only 18 students don't have a cutoff
replace cutoff_withcomm = cutoff_ub if cutoff_withcomm==0 & stream==0 & cutoff_ub!=.

* choice set is colleges which have a cutoff = or < the bof
replace d_incs = 1 if cutoff_withcomm<=C5
keep if d_incs == 1| d_coincs==1


* make a dummy for students who do not have A1 in choice set
//tostring A1_co, replace

gen cutoff_diff = C5-cutoff_withcomm if A1==A1_co

* step 1: replace with normal cutoff (no conditions) if lower
replace cutoff_withcomm = cutoff_norange if A1==A1_co & cutoff_diff<0 & cutoff_norange<cutoff_withcomm

* update cutoff diff
replace cutoff_diff = C5-cutoff_withcomm if A1==A1_co

replace cutoff_withcomm = cutoff_withcomm-10 if A1==A1_co & cutoff_diff<0 & A1==18 & A8=="1" // opted for hindi/punjabi etc
replace cutoff_withcomm = cutoff_withcomm-5 if A1==A1_co & cutoff_diff<0 & A1==18 & (A8=="3"|A8=="2") & ///
(A2==1|A2==2|A2==3|A2==7|A2==8|A2==9|A2==10|A2==11|A2==17|A2==18)

* relecant_co is cutoff_withcomm - before we start making changes to ensure that A1 is in choice set
gen relevant_co = cutoff_withcomm 

	gen d=0
	replace d=1 if A1==A1_co & cutoff_withcomm<=C5
	bys studentid: egen d_A1incs=max(d)
	drop d

******************************
* substitute C5 with C5_calc *
******************************
	
	* replace C5 with C5_calc is C5_calc is higher and own college is NOT in choice set
	replace C5 = C5_calc if C5<C5_calc & d_A1incs==0 & C5_calc!=.
	replace cutoff_withcomm = cutoff_lb if d_A1incs==0 & A1==A1_co & cutoff_withcomm>C5 & cutoff_lb!=.
	
	* recreate the d_A1incs variable
	drop d_A1incs
	gen d=0
	replace d=1 if A1==A1_co & cutoff_withcomm<=C5
	bys studentid: egen d_A1incs=max(d)
	drop d
	
***************************************************************	
* keep the cutoff with min diff from C5 (closest cutoff list) * (START)
***************************************************************
	
* replace cutoff for own college to high negative only if coll is not already is CS
	replace cutoff_withcomm = -999 if A1==A1_co & d_A1incs==0
	
* drop if no cutoff marks but ensure that there is atleast one observation for each student (so that we can take it to the route generation files)
	gen c=1
	sort studentid A1_co co_list
	by studentid: egen numobs_stud = total(c)
	drop if cutoff_withcomm==. & numobs_stud>1
	drop c numobs_stud

cap drop *nums
bys studentid: gen nums=_n==1
egen tot_nums = total(nums)
su tot_nums


* choice set is colleges which have a cutoff = or < the bof
replace d_incs = 0 if cutoff_withcomm>C5 & cutoff_withcomm!=.
			
			* commented out
			//replace d_coincs = 0 if d_A1incs==1
			//keep if d_incs == 1 | d_coincs==1

drop if d_incs==0

destring A1_co, replace	

cap drop *nums
bys studentid: gen nums=_n==1
egen tot_nums = total(nums)
su tot_nums

///----------> 568 students

* keep only one A1_co observation per choice set // the first cutoff list they were able to get in with
drop csid
sort studentid A1_co co_list
by studentid A1_co: gen csid = _n if cutoff_withcomm!=-999

***************************************************************	
* keep the cutoff with min diff from C5 (closest cutoff list) * (CONTD.)
***************************************************************
gen co_diff = C5-cutoff_withcomm
replace co_diff = -co_diff
sort studentid A1_co co_list co_diff
by studentid A1_co: replace csid = _n if cutoff_withcomm==-999 & csid==.

keep if csid==1

cap drop *nums
bys studentid: gen nums=_n==1
egen tot_nums = total(nums)
su tot_nums

///----------> 568 students

drop co_diff

* drop all women's only colleges from boys choice sets
gen womenonly = 0
replace womenonly = 1 if A1_co==2|A1_co==6|A1_co==7|A1_co==12|A1_co==20|A1_co==24| ///
A1_co==25|A1_co==26|A1_co==27|A1_co==28|A1_co==29|A1_co==32|A1_co==33|A1_co==34| ///
A1_co==35|A1_co==38|A1_co==39|A1_co==41|A1_co==49|A1_co==58|A1_co==64|A1_co==75

drop if A3==1 & womenonly==1

* number of colleges in choice set
gen x = 1
bys studentid: egen numincs = total(x)

bys A1: su numincs, d // as expected, higher ranked college students have a biggest cs

* decide where to restrict the choice set
* use first cutoff list marks to determine lowest rank of chosen college and restrict there 
* or can choose top 10 colleges
		** created at the end of "Cutoffcleaning_forall.do"
drop if studentid==""

cap drop *nums
bys studentid: gen nums=_n==1
egen tot_nums = total(nums)
su tot_nums

* add student's chosen college to his/her choice set by expanding the rows
gen expand_1=2 if d_A1incs==0 & nums==1
expand expand_1
duplicates tag, gen(tag)

* replace the choice set coll with chosen coll for one of the duplicate observations
//tostring A1_co, replace
	replace A1_co=A1 if tag==1 & nums==1 
destring A1_co, replace
drop _merge
merge m:1 A1_co A2 A8 using "${data}/coded/rank1_co_list"

//------------------> 568 students

* create data set for Mike's route set code
rename rank_co first_co
keep if _merge==3
cap drop _merge temp_co
gsort studentid -first_co
gen temp_co = -first_co
bys studentid temp_co: gen rank_1co = 1 if _n==1
by studentid: replace rank_1co = sum(rank_1co)
drop temp_co
lab var rank_1co "rank of coll in cs - 1 best, 10- worst"

* all colleges in choice set

//------------------> 567 students

* drop students on whom we have no C5 information
count if C5==. & C5_calc==.
drop if C5==.

//------------------> 567 students


/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 1_alldata_analysis_updated2.do

Description: 
cleans the survey data - one college at a time
cleans and merges cutoff data

 calls the following do files:
		=> "${stata}/subcode/SurveyDataCleaning_part1.do"
		=> "${stata}/subcode/SurveyDataCleaning_part2.do" 
		=> "${stata}/subcode/Cutoffcleaning.do"
		=> "${stata}/subcode/subjectcleaning.do" 
		=> "${stata}/subcode/cutoffs/cutoff_comm1314_`i'.do"

Creates the following data bases
	data/coded/alldata_cleaned
	data/coded/orig_mode
	data/coded/routemode_byleg
	data/coded/alldata_withmajors
	data/coded/choiceset_all
=========================================================================*/

	cd "$safetyfirst"
	
	do "${stata}/subcode/1_1_survey_data_cleaning_p1.do" // cleans and codes first part of college survey data
	do "${stata}/subcode/1_2_survey_data_cleaning_p2.do" // cleans and codes second part of college survey data
	do "${stata}/subcode/1_3_cutoff_cleaning.do" // cleans the cutoffs data

	* All data - google forms and acces forms merged
		use "${data}\coded\data_cleaned_part1.dta", clear
		append using "${data}\coded\data_cleaned_part2.dta", force
		sort studentid

	* Change the code for math hons and bsc maths
		replace A2 = 13 if A2==20
		tostring A6, replace

	* Count the observations that SHOULD merge
		count if A2!=. & A6!="" & A8!=""
		bys A1: mdesc A2
		bys A1: mdesc A6
		bys A1: mdesc A8
		keep if A2!=. & A6!="" & A8!="" // all coming through the missing A6 i.e. social category

		tab A6
	
	* Get rid of all but the 5 joinable categories
		keep if A6 == "1"| A6=="2"| A6=="3"| A6=="4"| A6=="5"

		count
		
		 //--------------> 2,833 students
		
		tab A1 A8

	* Clean C8 - all majors considered
		do "${stata}/subcode/1_4_c8_cleaning.do"	
		
		// count the number of majors listed in C8
		gen num_maj = length(C8) - length(subinstr(C8, ",", "", .)) + 1
		
		isid studentid
		
		save "${data}\coded\alldata_cleaned", replace

	* Extract original mode information to be used in alldata_prep
		keep studentid orig_B1a_*
		rename orig_B1a_* temp_orig_B1a_*
		save "${data}/coded/orig_mode.dta", replace

	* Used in calculating_route_saf	
		rename temp_orig_B1a_* orig_B1a_* 
		reshape long orig_B1a_m_, i(studentid) j(leg_id)
		generate route_mode = "sp"
		drop if orig_B1a_m_==""
		replace studentid = subinstr(studentid, "_", "-", .)
		save "${data}/coded/routemode_byleg", replace

***************************
*		 New Code
***************************

	* Create a dataset where the unit of observation is student x major listed (i.e. major applied to and other major considered)
		use "${data}\coded\alldata_cleaned", clear
		gen C8 = C8_cleaned
	
	* note: those with C8_clean == "" are the ones who did not write an additional major and hence for them the original choiceset is the
	* Newly expanded choice set with additional majors considered
		tostring A2, gen(A2_string)
		replace C8 = A2_string if C8_cleaned==""
		
		split C8, p(",")
		destring C81 C82 C83 C84 C85 C86 C87 C88, replace
		drop C8
		reshape long C8, i(studentid) j(C8_id)

		drop if C8==.
		
		rename A2 chosen_major
		
	* To make all the subsequent code run without any edits
		rename C8 A2
		isid studentid A2
	
	* Number of majors per student
		gen x = 1
		bys studentid: egen nummaj = total(x)
		bys studentid: replace nummaj = . if _n!=1
		
		su nummaj
		drop nummaj
	
	save "${data}\coded\alldata_withmajors", replace

	* Join cutoff lists one by one to the survey data
	* Social category and year of admission
	* Then we will append them all and keep the exhaustive choice set
		forval k=1/10{

			* 2013
				use "${data}\coded\alldata_withmajors", clear
				joinby A2 A6 A8 using "${data}/coded/AC_Sc_2013_`k'_cleaned.dta"
				cap tostring cutoff*, replace
				save "${data}/coded/alldata_2013_`k'm.dta", replace // first cutoff list for 2013 merged

			* 2014
				use "${data}\coded\alldata_withmajors", clear
				joinby A2 A6 A8 using "${data}/coded/AC_Sc_2014_`k'_cleaned.dta"
				cap tostring cutoff*, replace
				save "${data}/coded/alldata_2014_`k'm.dta", replace // 1st cutoff list for 2014 merged
	}
	
	* 2015 has 12 cutoff lists	
		forval k=1/12{
			* 2015 // 139 - 2015-16 year students (1st year students)
				use "${data}\coded\alldata_withmajors", clear
				joinby A2 A6 A8 using "${data}/coded/AC_Sc_2015_`k'_cleaned.dta"
				cap tostring cutoff*, replace
				save "${data}/coded/alldata_2015_`k'm.dta", replace // 1st cutoff list for 2015 merged
	}	

	* append all three years together for each cutoff list
		forval k=1/10{	
			use "${data}/coded/alldata_2013_`k'm.dta", clear
			append using "${data}/coded/alldata_2014_`k'm.dta"
			append using "${data}/coded/alldata_2015_`k'm.dta"
			gen co_list = `k'
			compress
			save "${data}/coded/all_co`k'.dta", replace
	}	

	forval k=11/12{	
			use "${data}/coded/alldata_2015_`k'm.dta"
			gen co_list = `k'
			compress
			save "${data}/coded/all_co`k'.dta", replace
	}		

	forval k=1/12{	
			cap erase "${data}/coded/alldata_2013_`k'm.dta"
			cap erase "${data}/coded/alldata_2014_`k'm.dta"
			cap erase "${data}/coded/alldata_2015_`k'm.dta"
	}

	* clean each cutoff list	
		set more off
	
**********
*forval i = 1/12
	forval i=1/12{
		use "${data}/coded/all_co`i'.dta", clear
		
		* Number of students
			cap drop *nums
			bys studentid: gen nums=_n==1
			count if nums
			
			//------------> 2,831 students
		
		*************
		* this gives us all survey data with all cutoff lists joined
		*************

		* now we clean all cutoffs based on each college's criteria	
		* subject and bof cleaning
			do "${stata}/subcode/1_5_subject_cleaning.do"

			drop NV* AI* W* ne* NP* D1 D2 D3* D4 D5* D6 D7 D8 D9 E1 E2 E3 F1 F2 F3* F4 ///
			F5 F6 F7 F8 F9 G1 G2 G3 G4 Remarks En* Hn* F1_other G1_other 
		
		* CUTOFFS code
		* prepare cutoffs for merge - DESTRING them
			tostring cutoff*, replace
			local colist norange lb ub

			foreach type of local colist{
				replace cutoff_`type'= lower(cutoff_`type')
				replace cutoff_`type'= trim(cutoff_`type')
				replace cutoff_`type'= "" if cutoff_`type'=="contact college"
				replace cutoff_`type'= "" if cutoff_`type'=="–"
				replace cutoff_`type' = subinstr(cutoff_`type', "*", "", .) 
				replace cutoff_`type' = subinstr(cutoff_`type', " ", "", .) 
				replace cutoff_`type' = "97.75" if cutoff_`type'=="97.97.75"
				replace cutoff_`type' = "52.5" if cutoff_`type' == "52(5"
				replace cutoff_`type' = "0" if cutoff_`type'=="alleligible"
				replace cutoff_`type' = subinstr(cutoff_`type', "(ac)", "", .)
				replace cutoff_`type' = subinstr(cutoff_`type', "#", "", .)
				replace cutoff_`type' = "" if cutoff_lb=="-"
		}

		destring cutoff_norange cutoff_lb cutoff_ub, ignore("*" `=char(10)' "#" "@" )  replace
		
	* Diff between upper and lower bound
		gen co_range = cutoff_ub - cutoff_lb

	* The main cutoff variable
		gen cutoff_withcomm = .

	* Gen category variable based on A6 to allow code to run
		gen category = ""
		replace category = "general" if A6=="1"
		replace category = "sc" if A6=="2"
		replace category = "st" if A6=="3"
		replace category = "obc" if A6=="4"
		replace category = "pwd" if A6=="5"

	* A5 noted as string in code
		tostring A5, replace

	* Number of students
		cap drop *nums
		bys studentid: gen nums=_n==1
		egen tot_nums = total(nums)
		su tot_nums

	* This code was previously run on the appended file, now it runs on each cutoff list part (1/12) separately: 21/1/2022
	* Cutoff cleaning do files
	if `i'<=5{
		do "${stata}/subcode/cutoffs/cutoff_comm1314_`i'.do"
		do "${stata}/subcode/cutoffs/cutoff_comm1415_`i'.do"
		do "${stata}/subcode/cutoffs/cutoff_comm1516_`i'.do"
	}
	
	else if `i'>=6{
		do "${stata}/subcode/cutoffs/cutoff_comm1314_6onwards.do"
		do "${stata}/subcode/cutoffs/cutoff_comm1415_6onwards.do"
		do "${stata}/subcode/cutoffs/cutoff_comm1516_6onwards.do"	
	}
	
		replace cutoff_withcomm = cutoff_norange if cutoff_withcomm==. & cutoff_norange!=.
		tostring A1_co, replace
		replace cutoff_withcomm = cutoff_lb if cutoff_withcomm==. & A1_co ==A1
		replace cutoff_withcomm = cutoff_ub if cutoff_withcomm==. & cutoff_norange==.
		replace cutoff_withcomm = cutoff_norange if cutoff_withcomm<15 & cutoff_norange!=.
		replace cutoff_withcomm = cutoff_ub if cutoff_withcomm<15 & cutoff_norange==. & cutoff_ub!=.

	* replace missing C5 with modal value
		bys studentid: egen mode_C5 = mode(C5), max
		replace C5 = mode_C5 if C5==.

	* choice set is colleges which have a cutoff = or < the bof
		gen d_incs = 1 if cutoff_withcomm<=C5
		cap drop d_coincs
		gen d_coincs = 0
		replace d_coincs = 1 if A1 == A1_co & A2== chosen_major // 28% of the cases the chosen college in not in CS 
		// after C5 = C5_calc change below	, this is now 20%
	
		keep if d_incs==1 | d_coincs==1
		// sometimes the coll becomes accessible in a later co list
		// sometimes the editing reduced students C5 which made college inaccessible (rare)

	save "${data}/coded/choiceset_`i'_only.dta", replace
}


	* Delete the files that are no longer required
		forval i=1/12{
			cap erase "${data}/coded/all_co`i'"
		}

	* Create choice set from each cutoff list
	* The append choice set from all cutoff lists
	* Drop duplicates in choice set i.e. studentid, A1_co_name

		use "${data}/coded/choiceset_1_only.dta", clear
		append using "${data}/coded/choiceset_2_only.dta"
		append using "${data}/coded/choiceset_3_only.dta"
		append using "${data}/coded/choiceset_4_only.dta"
		append using "${data}/coded/choiceset_5_only.dta"
		append using "${data}/coded/choiceset_6_only.dta"
		append using "${data}/coded/choiceset_7_only.dta"
		append using "${data}/coded/choiceset_8_only.dta"
		append using "${data}/coded/choiceset_9_only.dta"
		append using "${data}/coded/choiceset_10_only.dta"
		append using "${data}/coded/choiceset_11_only.dta"
		append using "${data}/coded/choiceset_12_only.dta"

		sort studentid A1_co

		cap drop *nums

		bys studentid: gen nums=_n==1
		count if nums

	///----------> 2,831 students

	* Replace cutoff with cutoff applicable for the student
	/* Tostring cutoff_withcomm, replace
	replace cutoff = cutoff_withcomm if cutoff_withcomm!="."
	gen drange = 0
	replace drange = 1 if regexm(cutoff,"-")==1
	destring cutoff, replace */

	* Destringing A1_co again (to ensure that the code runs)
		destring A1_co, replace
		drop if A1_co==.

	* Fix cutoff_withcomm
		replace cutoff_withcomm= cutoff_norange if cutoff_withcomm ==0 & cutoff_norange!=0 & cutoff_norange!=.
		replace cutoff_withcomm = . if 	cutoff=="closed"| cutoff=="waiting list"| regexm(cutoff,"[0-9]")!=1 | ///
									cutoff=="(wl)"|cutoff=="contact college"| cutoff=="wl"| ///
									cutoff=="."| regexm(cutoff, "against")==1| ///
									regexm(cutoff,"cancel")==1|regexm(cutoff, "(wl)")==1| ///
									regexm(cutoff,"wl")==1

	* Cutoff_withcomm = 0 but there is a range given in ub/lb - assume its for differences in concentration-stream combo
		replace cutoff_withcomm = cutoff_lb if cutoff_withcomm==0 & concentration == stream & stream!=0
		replace cutoff_withcomm = cutoff_ub if cutoff_withcomm==0 & concentration != stream & stream!=0

	* Now only 18 students don't have a cutoff
		replace cutoff_withcomm = cutoff_ub if cutoff_withcomm==0 & stream==0 & cutoff_ub!=.

	* Choice set is colleges which have a cutoff = or < the bof
		replace d_incs = 1 if cutoff_withcomm<=C5
		keep if d_incs == 1| d_coincs==1

		tostring A1_co, replace

		gen cutoff_diff = C5-cutoff_withcomm if A1==A1_co

	* Step 1: replace with normal cutoff (no conditions) if lower
		replace cutoff_withcomm = cutoff_norange if A1==A1_co & cutoff_diff<0 & cutoff_norange<cutoff_withcomm

	* Update cutoff diff
		replace cutoff_diff = C5-cutoff_withcomm if A1==A1_co
		replace cutoff_withcomm = cutoff_withcomm-10 if A1==A1_co & cutoff_diff<0 & A1=="18" & A8=="1" // opted for hindi/punjabi etc
		replace cutoff_withcomm = cutoff_withcomm-5 if A1==A1_co & cutoff_diff<0 & A1=="18" & (A8=="3"|A8=="2") & ///
		(A2==1|A2==2|A2==3|A2==7|A2==8|A2==9|A2==10|A2==11|A2==17|A2==18)

	* Relevant_co is cutoff_withcomm - before we start making changes to ensure that A1 is in choice set
	//gen relevant_co = cutoff_withcomm 
		gen d=0
		replace d=1 if A1==A1_co & cutoff_withcomm<=C5
		bys studentid: egen d_A1incs=max(d)
		drop d

******************************
* substitute C5 with C5_calc *
******************************
	
	* replace C5 with C5_calc if C5_calc is higher and own college is NOT in choice set
		replace C5 = C5_calc if C5<C5_calc & d_A1incs==0 & C5_calc!=.
		replace cutoff_withcomm = cutoff_lb if d_A1incs==0 & A1==A1_co & A2==chosen_major & cutoff_withcomm>C5 & cutoff_lb!=.
	
	* recreate the d_A1incs variable
		drop d_A1incs
		gen d=0
		replace d=1 if A1==A1_co & A2==chosen_major & cutoff_withcomm<=C5
		bys studentid: egen d_A1incs=max(d)
		drop d
	
***************************************************************	
* keep the cutoff with min diff from C5 (closest cutoff list) * (START)
***************************************************************
	
	* replace cutoff for own college to high negative only if coll is not already is CS
		replace cutoff_withcomm = -999 if A1==A1_co &A2==chosen_major & d_A1incs==0
		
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

///----------> 2,831 students

	* Keep only one A1_co observation per major, per student // the first cutoff list they were able to get in with
		cap drop csid
		sort studentid A2 A1_co co_list
		by studentid A2 A1_co: gen csid = _n if cutoff_withcomm!=-999

***************************************************************	
* keep the cutoff with min diff from C5 (closest cutoff list) * (CONTD.)
***************************************************************
	gen co_diff = C5-cutoff_withcomm
	replace co_diff = -co_diff
	sort studentid A2 A1_co co_list co_diff
	by studentid A2 A1_co: replace csid = _n if cutoff_withcomm==-999 & csid==.

	keep if csid==1

	cap drop *nums
	bys studentid: gen nums=_n==1
	count if nums

	///----------> 2,831 students

	drop co_diff

	* drop all women's only colleges from boys choice sets
		gen womenonly = 0
		replace womenonly = 1 if A1_co==2|A1_co==6|A1_co==7|A1_co==12|A1_co==20|A1_co==24| ///
		A1_co==25|A1_co==26|A1_co==27|A1_co==28|A1_co==29|A1_co==32|A1_co==33|A1_co==34| ///
		A1_co==35|A1_co==38|A1_co==39|A1_co==41|A1_co==49|A1_co==58|A1_co==64|A1_co==75

		drop if A3==1 & womenonly==1

	* number of colleges in choice set for chosen major
		cap drop x
		gen x = 1 if A2 == chosen_major
		bys studentid: egen numincs_chosenmajor = total(x)

	* number of collges in choice set considering all majors
		replace x = 1 if A2!= chosen_major
		bys studentid: egen numincs_all = total(x)

		drop x

		bys A1: su numincs_chosenmajor numincs_all, d // as expected, higher ranked college students have a biggest cs

	* decide where to restrict the choice set
	* use first cutoff list marks to determine lowest rank of chosen college and restrict there 
	* or can choose top 10 colleges
		** created at the end of "Cutoffcleaning_forall.do"

	* this gives abs_rank		
		merge m:1 A1_co A2 A8 using "${data}/coded/rank1_co_list"

		drop if studentid==""

		cap drop *nums
		bys studentid: gen nums=_n==1
		count if nums

	//------------------> 2,831 students

	* create data set for route set code
		rename rank_co first_co
		keep if _merge==3
		cap drop _merge temp_co
		gsort studentid A2 -first_co
		gen temp_co = -first_co
		bys studentid A2 temp_co: gen rank_1co = 1 if _n==1
		by studentid A2: replace rank_1co = sum(rank_1co)

	* when we consider major x college as the choice set
		bys studentid temp_co: gen rank_1co_am = 1 if _n==1 // rank across majors
		by studentid : replace rank_1co_am = sum(rank_1co_am)

		drop temp_co
		lab var rank_1co "rank of coll in cs - 1 best, 10- worst"
		lab var rank_1co_am "rank of coll in cs across majors - 1 best, 10- worst"
	
	* all colleges in choice set

	* drop students on whom we have no C5 information // 1.1% of the total student sample
		count if C5==. & C5_calc==.
		drop if C5==.

	//------------------> 2,765 students

	replace B1_b = "0900" if B1_b == "9.00"| B1_b=="9"
	drop if studentid == "52_Ph_39_6_1" & B1_b=="0840"
	replace studentid = "60_554_2" if d_delhires==0 & studentid=="60_554_1" // this is non-delhi resident
	replace studentid = "60_259_2" if d_delhires==0 & studentid=="60_259_1"

	isid studentid A1_co A2

	save "${data}/coded/choiceset_all.dta", replace

	* count number of majors in student choiceset on average
		bys studentid A2: gen maj = 1 if _n==1
		bys studentid: egen nummaj = total(maj) 
		bys studentid: replace nummaj=. if _n!=1
		su nummaj if d_delhires==1
		ttest nummaj if d_delhires==1, by(d_fem)
		
		drop maj

	* count number of colleges in choice set on average now with all majors
		bys studentid A1_co: gen coll = 1 if _n==1
		bys studentid: egen numcoll = total(coll) 
		bys studentid: replace numcoll=. if _n!=1
		su numcoll if d_delhires==1
		ttest numcoll if d_delhires==1, by(d_fem) 	
		
		drop coll
		
		preserve
			keep if d_delhires==1
			keep studentid A1_co
			duplicates drop
			tempfile allmajors
			save `allmajors'
		restore

	* count number of colleges in choice set on average with only chosen college
		keep if A2 == chosen_major
		bys studentid A1_co: gen coll = 1 if _n==1
		bys studentid: egen numcoll_ownmaj = total(coll) 
		bys studentid: replace numcoll_ownmaj =. if _n!=1
		su numcoll_ownmaj if d_delhires==1
		ttest numcoll_ownmaj if d_delhires==1, by(d_fem) 	
		
		drop coll
		
		keep if d_delhires==1
		keep studentid A1_co
		merge 1:m studentid A1_co using `allmajors'
		
		// matched here are the same as before
		// _merge == 2 are the ones that are new because of major x coll combination
		keep if _m==2
		drop _m
		save "${data}/coded/new_college_tobegeocoded", replace


	* Clean the short survey data and get short survey data ready for route creation
		do "${stata}/subcode/1_6_ss_survey_data_cleaning.do"	
	
	
	* Delete files that are no longer needed
		forval year=2013/2015{
			forval i=1/12{
				cap erase "${data}/raw/AC_`year'_`i'_format.dta"
				cap erase "${data}/coded/choiceset_`i'_only.dta"
			}
			
		}

		erase "${data}/coded/data_cleaned_part1.dta"
		erase "${data}/coded/data_cleaned_part2.dta"
		// erase "${data}/coded/alldata_postsubclean.dta"
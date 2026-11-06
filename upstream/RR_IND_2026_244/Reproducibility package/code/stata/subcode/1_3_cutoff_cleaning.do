/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 1_3_cutoff_cleaning.do

Description: This do file organizes the files that contain cutoff information for each college between 2013 and 2015 and creates the following databases

	data/coded/rank1_co_list.dta
	data/coded/first_co_hist
	data/coded/first_co_polsc
	data/coded/first_co_polsc_allyears
	data/coded/first_co_bcom_allyears
	data/coded/first_co_math_allyears
	data/coded/first_co_physics_allyears
=========================================================================*/


* big loop for all cutoff lists i.e. 1 to 10
* year loops are all inside i.e. 2013 to 2014	
forval i=1/10{
	********
	* Arts *
	********
	forval year=2013/2014{
		di "`i'"
			clear
			import excel using "${data}/raw/cutoffs/AC_`year'_`i'_forstata.xlsx",firstrow

			* recode subjects in our sample
			cap rename	BA	cutoff1
			cap rename	BComH	cutoff2
			cap rename	Commerce	cutoff2
			cap rename	BCom	cutoff3
			cap rename	BAHEco	cutoff7
			cap rename Economics cutoff7
			cap rename	BAHEnglish	cutoff8
			cap rename English cutoff8
			cap rename	BAHGeog	cutoff9
			cap rename Geography cutoff9
			cap rename	BAHHindi	cutoff10
			cap rename Hindi cutoff10
			cap rename	BAHHistory	cutoff11
			cap rename History cutoff11
			cap rename BAHPolSc	cutoff17
			cap rename PolSci cutoff17
			cap rename	BAHSanskrit	cutoff18
			cap rename Sans cutoff18
			cap rename	BAHJournalism	cutoff21
			cap rename BAHEnglishJourn cutoff21
			cap rename JMCom cutoff21
			cap rename	BAHPsy	cutoff25
			cap rename BAHSocio cutoff28
			cap rename Socio cutoff28
	

			forval j=1/28{
				capture tostring cutoff`j', replace
			}
		
			keep NameofCollege Category cutoff*
			cap drop if NameofCollege=="" & Category==""
			
			reshape long cutoff, i(NameofCollege Category) j(A2)

			* data ready to be taken to excel to account for "comments section" of cutoffs
			sort NameofCollege A2 Category
			
			save "${data}/coded/AC_`year'_`i'_format.dta", replace

			***********
	

			***********
			* Science *
			***********
			clear			
			import excel using "${data}/raw/cutoffs/Science_`year'_`i'_forstata.xlsx",firstrow
			//rename AB "BSchomesci"

			* recode subjects in our sample
			cap rename BScHBioChem cutoff4
			cap rename Biochem cutoff4
			cap rename BScHBotany cutoff5
			cap rename Botany cutoff5
			cap rename BScHChem cutoff6
			cap rename Chemistry cutoff6
			cap rename BScLifeSci cutoff12
			cap rename BScAppLifeSci cutoff12
			
			cap rename BScHMath cutoff13
			cap rename Mathematics cutoff13
			cap rename BScPhySciCompSci cutoff14
			cap rename BScPhySciComSci cutoff14
			cap rename BScPhySciChem cutoff15
			cap rename BScPhySciIndChem cutoff15 // used in other colleges
			cap rename BScPhySciAnaChemOrg cutoff15 // this is only in KMC
			cap rename BScHPhysics cutoff16
			cap rename BScHPhy cutoff16
			cap rename Physics cutoff16
			cap rename BScHZoology cutoff19
			cap rename Zoology cutoff19
			cap rename BScHStats cutoff23
			cap rename BScHStat cutoff23
			cap rename Statistics cutoff23
			cap rename BScPhySci cutoff24
			cap rename BScHCompSci cutoff27
			cap rename CompuuterScience cutoff27
			cap rename BScHElec cutoff29


			forval j=1/29{
				capture tostring cutoff`j', replace
			}

			keep NameofCollege Category cutoff*
			cap drop if NameofCollege=="" & Category==""
			
			reshape long cutoff, i(NameofCollege Category) j(A2)

			* data ready to be taken to excel to account for "comments section" of cutoffs
			sort NameofCollege A2 Category

			append using "${data}/coded/AC_`year'_`i'_format.dta"
			

			
		replace NameofCollege="Aryabhatta College" if NameofCollege=="Aryabhatta College formerly known as Ram Lal Anand (Eve.)"

		gen A1=.
		replace A1=	4	if NameofCollege==	"A.R.S.D"
		replace A1=	1	if NameofCollege==	"Acharya Nar. Dev"
		replace A1=	2	if NameofCollege==	"Aditi Mahavidyalaya"
		replace A1=	3	if NameofCollege==	"Aryabhatta College"
		replace A1=	6	if NameofCollege==	"Bhagini Nivedita"
		replace A1=	7	if NameofCollege==	"Bharti College"
		replace A1=	9	if NameofCollege==	"Bhim Rao Ambedkar"
		replace A1=	11	if NameofCollege==	"College of Voc. Studies"
		replace A1=	12	if NameofCollege==	"Daulat Ram"
		replace A1=	13	if NameofCollege==	"Deen Dayal Upadhayaya"
		replace A1=	14	if NameofCollege==	"Delhi Coll. of Arts & Com."
		replace A1=	17	if NameofCollege==	"Deshbandhu"
		replace A1=	18	if NameofCollege==	"Dyal Singh"
		replace A1=	19	if NameofCollege==	"Dyal Singh (Eve.)"
		replace A1=	20	if NameofCollege==	"Gargi"
		replace A1=	21	if NameofCollege==	"Hans Raj"
		replace A1=	22	if NameofCollege==	"Hindu"
		replace A1=	24	if NameofCollege==	"I.P. College"
		replace A1=	26	if NameofCollege==	"Janki Devi Memorial"
		replace A1=	28	if NameofCollege==	"Kalindi"
		replace A1=	29	if NameofCollege==	"Kamala Nehru"
		replace A1=	30	if NameofCollege==	"Keshav Mahavidyalaya"
		replace A1=	31	if NameofCollege==	"Kirori Mal"
		replace A1=	34	if NameofCollege==	"Lady Shri Ram"
		replace A1=	35	if NameofCollege==	"Lakshmi Bai"
		replace A1=	36	if NameofCollege==	"Maharaja Agrasen"
		replace A1=	38	if NameofCollege==	"Maitreyi"
		replace A1=	39	if NameofCollege==	"Mata Sundri"
		replace A1=	41	if NameofCollege==	"Miranda House"
		replace A1=	42	if NameofCollege==	"Moti Lal Nehru"
		replace A1=	42	if NameofCollege==	"Motil Lal Nehru"
		replace A1=	43	if NameofCollege==	"Moti Lal Nehru (Eve.)"
		replace A1=	46	if NameofCollege==	"P.G.D.A.V."
		replace A1=	47	if NameofCollege==	"P.G.D.A.V.(Eve.)"
		replace A1=	48	if NameofCollege==	"Rajdhani"
		replace A1=	50	if NameofCollege==	"Ram Lal Anand"
		replace A1=	51	if NameofCollege==	"Ramanujan"
		replace A1=	52	if NameofCollege==	"Ramjas"
		replace A1=	67	if NameofCollege==	"S.G.G.S. Coll. of Commerce."
		replace A1=	68	if NameofCollege==	"S.G.N.D. Khalsa"
		replace A1=	69	if NameofCollege==	"S.G.T.B. Khalsa"
		replace A1=	54	if NameofCollege==	"Satyawati (Eve.)"
		replace A1=	53	if NameofCollege==	"Satyawati Co-Ed."
		replace A1=	56	if NameofCollege==	"Shaheed Bhagat Singh"
		replace A1=	57	if NameofCollege==	"Shaheed Bhagat Singh (E)"
		replace A1=	60	if NameofCollege==	"Shivaji"
		replace A1=	61	if NameofCollege==	"Shri Ram Coll. of Commerce."
		replace A1=	62	if NameofCollege==	"Shyam Lal"
		replace A1=	63	if NameofCollege==	"Shyam Lal (Eve.)"
		replace A1=	64	if NameofCollege==	"Shyama Prasad Mukherjee College"
		replace A1=	65	if NameofCollege==	"Sri Aurobindo"
		replace A1=	66	if NameofCollege==	"Sri Aurobindo (Eve.)"
		replace A1=	70	if NameofCollege==	"Sri Venkateswara"
		replace A1=	72	if NameofCollege==	"Swami Shraddhanand"
		replace A1=	75	if NameofCollege==	"Vivekananda"
		replace A1=	76	if NameofCollege==	"Zakir Husain"
		replace A1=	77	if NameofCollege==	"Zakir Husain (Eve.)"

		tostring A1, replace

		* incorporate college wise remarks into cutoffs
		* drop subjects that are not offered by colleges
		drop if cutoff==""
		drop if cutoff=="."
		drop if cutoff=="–"
		drop if cutoff=="–-"
		
		replace cutoff = lower(cutoff)
		replace cutoff = trim(cutoff)

		gen cutoff_norange = cutoff if regexm(cutoff,"-") !=1
		replace cutoff_norange = "0" if cutoff_norange=="all eligible"
		replace cutoff_norange = "" if cutoff_norange=="closed"| ///
				cutoff_norange=="waiting list"| regexm(cutoff_norange,"[0-9]")!=1 | ///
				cutoff_norange=="(wl)"|cutoff_norange=="contact college"| ///
				cutoff_norange=="wl"| cutoff_norange=="."
		replace cutoff_norange = "" if regexm(cutoff_norange, "against")==1| ///
				regexm(cutoff_norange,"cancel")==1|regexm(cutoff_norange, "(wl)")==1| ///
				regexm(cutoff_norange,"wl")==1|regexm(cutoff_norange, "(ac)")==1|regexm(cutoff_norange, "@")==1
		replace cutoff_norange = "" if regexm(cutoff_norange, "a")==1 //for leftover against cancellation
		replace cutoff_norange = subinstr(cutoff_norange,"*", "", .)
		replace cutoff_norange = subinstr(cutoff_norange,"*", "", .)
		replace cutoff_norange = subinstr(cutoff_norange, "..", ".", .)
		replace cutoff_norange = substr(cutoff_norange, 1, 5) if length(cutoff_norange)>5	
		destring cutoff_norange, replace

		split cutoff, p("-")
		rename cutoff1 cutoff_lb
		rename cutoff2 cutoff_ub
		local typelist ub lb
		foreach type of local typelist{
			replace cutoff_`type' = lower(cutoff_`type')
			replace cutoff_`type' = trim(cutoff_`type')
			replace cutoff_`type' = "" if regexm(cutoff, "-")!=1
			replace cutoff_`type' =subinstr(cutoff_`type', char(10), "", .)
			replace cutoff_`type' = "" if regexm(cutoff_`type', "against")==1| ///
				regexm(cutoff_`type',"cancel")==1|regexm(cutoff_`type', "(wl)")==1| ///
				regexm(cutoff_`type',"wl")==1
			replace cutoff_`type' = subinstr(cutoff_`type',"*", "", .)
			replace cutoff_`type' = subinstr(cutoff_`type', "..", ".", .)
			destring cutoff_`type', replace
		}
		
		rename Category A6

		* A6
			replace A6 = lower(A6)
			replace A6 = trim(A6)
			replace	A6	=	"1"	if	A6	==	"general"
			replace	A6	=	"2"	if	A6	==	"sc"
			replace	A6	=	"3"	if	A6	==	"st"
			replace	A6	=	"4"	if	A6	==	"obc" 
			replace	A6	=	"5"	if	A6	==	"pwd"

		* A8
		gen A8 = "3" if `year'==2015 // for 2015
		replace A8 = "2" if `year'==2014
		replace A8 = "1" if `year'==2013


		* id for reshape
		gen rs_id = _n
		rename A1 A1_co
		destring A1_co, replace

		save "${data}/coded/AC_Sc_`year'_`i'_cleaned.dta", replace
	}
}


* big loop for all cutoff lists i.e. 1 to 12
* year loops are all inside i.e. 2015	
forval i=1/12{

	********
	* Arts *
	********
	forval year=2015/2015{
		di "`i'"
			clear
			
			import excel using "${data}/raw/cutoffs/AC_`year'_`i'_forstata.xlsx",firstrow

			* recode subjects in our sample
			cap rename	BA	cutoff1
			cap rename	BComH	cutoff2
			cap rename	Commerce	cutoff2
			cap rename	BCom	cutoff3
			cap rename	BAHEco	cutoff7
			cap rename Economics cutoff7
			cap rename	BAHEnglish	cutoff8
			cap rename English cutoff8
			cap rename	BAHGeog	cutoff9
			cap rename Geography cutoff9
			cap rename	BAHHindi	cutoff10
			cap rename Hindi cutoff10
			cap rename	BAHHistory	cutoff11
			cap rename History cutoff11
			cap rename BAHPolSc	cutoff17
			cap rename PolSci cutoff17
			cap rename	BAHSanskrit	cutoff18
			cap rename Sans cutoff18
			cap rename	BAHJournalism	cutoff21
			cap rename BAHEnglishJourn cutoff21
			cap rename JMCom cutoff21
			cap rename	BAHPsy	cutoff25
			cap rename BAHSocio cutoff28
			cap rename Socio cutoff28

		

			forval j=1/28{
				capture tostring cutoff`j', replace
			}
		
			keep NameofCollege Category cutoff*
			cap drop if NameofCollege=="" & Category==""
			
			reshape long cutoff, i(NameofCollege Category) j(A2)

			* data ready to be taken to excel to account for "comments section" of cutoffs
			sort NameofCollege A2 Category
			
			save "${data}/coded/AC_`year'_`i'_format.dta", replace

			***********
	

			***********
			* Science *
			***********
			clear
			import excel using "${data}/raw/cutoffs/Science_`year'_`i'_forstata.xlsx",firstrow
			//rename AB "BSchomesci"

			* recode subjects in our sample
			cap rename BScHBioChem cutoff4
			cap rename Biochem cutoff4
			cap rename BScHBotany cutoff5
			cap rename Botany cutoff5
			cap rename BScHChem cutoff6
			cap rename Chemistry cutoff6
			cap rename BScLifeSci cutoff12
			cap rename BScAppLifeSci cutoff12
			
			cap rename BScHMath cutoff13
			cap rename Mathematics cutoff13
			cap rename BScPhySciCompSci cutoff14
			cap rename BScPhySciComSci cutoff14
			cap rename BScPhySciChem cutoff15
			cap rename BScPhySciIndChem cutoff15 // used in other colleges
			cap rename BScPhySciAnaChemOrg cutoff15 // this is only in KMC
			cap rename BScHPhysics cutoff16
			cap rename BScHPhy cutoff16
			cap rename Physics cutoff16
			cap rename BScHZoology cutoff19
			cap rename Zoology cutoff19
			cap rename BScHStats cutoff23
			cap rename BScHStat cutoff23
			cap rename Statistics cutoff23
			cap rename BScPhySci cutoff24
			cap rename BScHCompSci cutoff27
			cap rename CompuuterScience cutoff27
			cap rename BScHElec cutoff29


			forval j=1/29{
				capture tostring cutoff`j', replace
			}

			keep NameofCollege Category cutoff*
			cap drop if NameofCollege=="" & Category==""
			
			reshape long cutoff, i(NameofCollege Category) j(A2)

			* data ready to be taken to excel to account for "comments section" of cutoffs
			sort NameofCollege A2 Category

			append using "${data}/coded/AC_`year'_`i'_format.dta"

			
		replace NameofCollege="Aryabhatta College" if NameofCollege=="Aryabhatta College formerly known as Ram Lal Anand (Eve.)"

		gen A1=.
		replace A1=	4	if NameofCollege==	"A.R.S.D"
		replace A1=	1	if NameofCollege==	"Acharya Nar. Dev"
		replace A1=	2	if NameofCollege==	"Aditi Mahavidyalaya"
		replace A1=	3	if NameofCollege==	"Aryabhatta College"
		replace A1=	6	if NameofCollege==	"Bhagini Nivedita"
		replace A1=	7	if NameofCollege==	"Bharti College"
		replace A1=	9	if NameofCollege==	"Bhim Rao Ambedkar"
		replace A1=	11	if NameofCollege==	"College of Voc. Studies"
		replace A1=	12	if NameofCollege==	"Daulat Ram"
		replace A1=	13	if NameofCollege==	"Deen Dayal Upadhayaya"
		replace A1=	14	if NameofCollege==	"Delhi Coll. of Arts & Com."
		replace A1=	17	if NameofCollege==	"Deshbandhu"
		replace A1=	18	if NameofCollege==	"Dyal Singh"
		replace A1=	19	if NameofCollege==	"Dyal Singh (Eve.)"
		replace A1=	20	if NameofCollege==	"Gargi"
		replace A1=	21	if NameofCollege==	"Hans Raj"
		replace A1=	22	if NameofCollege==	"Hindu"
		replace A1=	24	if NameofCollege==	"I.P. College"
		replace A1=	26	if NameofCollege==	"Janki Devi Memorial"
		replace A1=	28	if NameofCollege==	"Kalindi"
		replace A1=	29	if NameofCollege==	"Kamala Nehru"
		replace A1=	30	if NameofCollege==	"Keshav Mahavidyalaya"
		replace A1=	31	if NameofCollege==	"Kirori Mal"
		replace A1=	34	if NameofCollege==	"Lady Shri Ram"
		replace A1=	35	if NameofCollege==	"Lakshmi Bai"
		replace A1=	36	if NameofCollege==	"Maharaja Agrasen"
		replace A1=	38	if NameofCollege==	"Maitreyi"
		replace A1=	39	if NameofCollege==	"Mata Sundri"
		replace A1=	41	if NameofCollege==	"Miranda House"
		replace A1=	42	if NameofCollege==	"Moti Lal Nehru"
		replace A1=	42	if NameofCollege==	"Motil Lal Nehru"
		replace A1=	43	if NameofCollege==	"Moti Lal Nehru (Eve.)"
		replace A1=	46	if NameofCollege==	"P.G.D.A.V."
		replace A1=	47	if NameofCollege==	"P.G.D.A.V.(Eve.)"
		replace A1=	48	if NameofCollege==	"Rajdhani"
		replace A1=	50	if NameofCollege==	"Ram Lal Anand"
		replace A1=	51	if NameofCollege==	"Ramanujan"
		replace A1=	52	if NameofCollege==	"Ramjas"
		replace A1=	67	if NameofCollege==	"S.G.G.S. Coll. of Commerce."
		replace A1=	68	if NameofCollege==	"S.G.N.D. Khalsa"
		replace A1=	69	if NameofCollege==	"S.G.T.B. Khalsa"
		replace A1=	54	if NameofCollege==	"Satyawati (Eve.)"
		replace A1=	53	if NameofCollege==	"Satyawati Co-Ed."
		replace A1=	56	if NameofCollege==	"Shaheed Bhagat Singh"
		replace A1=	57	if NameofCollege==	"Shaheed Bhagat Singh (E)"
		replace A1=	60	if NameofCollege==	"Shivaji"
		replace A1=	61	if NameofCollege==	"Shri Ram Coll. of Commerce."
		replace A1=	62	if NameofCollege==	"Shyam Lal"
		replace A1=	63	if NameofCollege==	"Shyam Lal (Eve.)"
		replace A1=	64	if NameofCollege==	"Shyama Prasad Mukherjee College"
		replace A1=	65	if NameofCollege==	"Sri Aurobindo"
		replace A1=	66	if NameofCollege==	"Sri Aurobindo (Eve.)"
		replace A1=	70	if NameofCollege==	"Sri Venkateswara"
		replace A1=	72	if NameofCollege==	"Swami Shraddhanand"
		replace A1=	75	if NameofCollege==	"Vivekananda"
		replace A1=	76	if NameofCollege==	"Zakir Husain"
		replace A1=	77	if NameofCollege==	"Zakir Husain (Eve.)"

		tostring A1, replace

		* incorporate college wise remarks into cutoffs
		* drop subjects that are not offered by colleges
		drop if cutoff==""
		drop if cutoff=="."
		drop if cutoff=="–"
		drop if cutoff=="–-"
		
		replace cutoff = lower(cutoff)
		replace cutoff = trim(cutoff)

		gen cutoff_norange = cutoff if regexm(cutoff,"-") !=1
		replace cutoff_norange = "0" if cutoff_norange=="all eligible"
		replace cutoff_norange = "" if cutoff_norange=="closed"| ///
				cutoff_norange=="waiting list"| regexm(cutoff_norange,"[0-9]")!=1 | ///
				cutoff_norange=="(wl)"|cutoff_norange=="contact college"| ///
				cutoff_norange=="wl"| cutoff_norange=="."
		replace cutoff_norange = "" if regexm(cutoff_norange, "against")==1| ///
				regexm(cutoff_norange,"cancel")==1|regexm(cutoff_norange, "(wl)")==1| ///
				regexm(cutoff_norange,"wl")==1|regexm(cutoff_norange, "(ac)")==1|regexm(cutoff_norange, "@")==1
		replace cutoff_norange = "" if regexm(cutoff_norange, "a")==1 //for leftover against cancellation
		replace cutoff_norange = subinstr(cutoff_norange,"*", "", .)
		replace cutoff_norange = subinstr(cutoff_norange,"*", "", .)
		replace cutoff_norange = subinstr(cutoff_norange, "..", ".", .)
		replace cutoff_norange = substr(cutoff_norange, 1, 5) if length(cutoff_norange)>5	
		destring cutoff_norange, replace

		split cutoff, p("-")
		rename cutoff1 cutoff_lb
		rename cutoff2 cutoff_ub
		local typelist ub lb
		foreach type of local typelist{
			replace cutoff_`type' = lower(cutoff_`type')
			replace cutoff_`type' = trim(cutoff_`type')
			replace cutoff_`type' = "" if regexm(cutoff, "-")!=1
			replace cutoff_`type' =subinstr(cutoff_`type', char(10), "", .)
			replace cutoff_`type' = "" if regexm(cutoff_`type', "against")==1| ///
				regexm(cutoff_`type',"cancel")==1|regexm(cutoff_`type', "(wl)")==1| ///
				regexm(cutoff_`type',"wl")==1
			replace cutoff_`type' = subinstr(cutoff_`type',"*", "", .)
			replace cutoff_`type' = subinstr(cutoff_`type', "..", ".", .)
			destring cutoff_`type', replace
		}
		
		rename Category A6

		* A6
			replace A6 = lower(A6)
			replace A6 = trim(A6)
			replace	A6	=	"1"	if	A6	==	"general"
			replace	A6	=	"2"	if	A6	==	"sc"
			replace	A6	=	"3"	if	A6	==	"st"
			replace	A6	=	"4"	if	A6	==	"obc" 
			replace	A6	=	"5"	if	A6	==	"pwd"

		* A8
		gen A8 = "3" if `year'==2015 // for 2015
		replace A8 = "2" if `year'==2014
		replace A8 = "1" if `year'==2013


		* id for reshape
		gen rs_id = _n
		rename A1 A1_co
		destring A1_co, replace

		save "${data}/coded/AC_Sc_`year'_`i'_cleaned.dta", replace
	}
}


* create ranking of all colleges based on 
* - highest cutoff in first cutoff list
* - for general category male students i.e no adjustment for gender
use "${data}/coded/AC_Sc_2013_1_cleaned.dta", clear
append using "${data}/coded/AC_Sc_2014_1_cleaned.dta"
append using "${data}/coded/AC_Sc_2015_1_cleaned.dta"

egen rank_co = rowmax(cutoff_norange cutoff_ub cutoff_lb)
keep if A6=="1" // general category
keep rank_co A2 A1_co A8
drop if A1_co==.
gsort A8 A2 -rank_co
order A1_co A2 A8
gen temp_co = -rank_co // rank_co is first_co

* abs_rank varies by major and by year of admission
bys A8 A2 temp_co: gen abs_rank = 1 if _n==1
by A8 A2: replace abs_rank = sum(abs_rank)
save "${data}/coded/rank1_co_list.dta", replace

preserve
	destring A8, gen(A8_num)
	drop if A8_num==3 // we use 2013 as t-1 and 2014 and t-1
	gen A8_1 = A8_num+1
	drop A8
	rename A8_1 A8 // this is the new A8 variable that is to allow for the merge with the main dataset
	tostring A8, replace
	rename rank_co first_co_t_1

	keep A1_co A2 A8 first_co_t_1

	save "${data}/coded/first_co_t_1", replace
restore

* cutoffs for 2015-16 year of entry

	* history: A2==11
		keep if A8=="3"
		rename rank_co first_co
		keep if A2==11 // history 
		keep A1_co first_co
		rename A1_co catch_A1_co
		save "${data}/coded/first_co_hist", replace

	* polsc cutoffs: A2==17
		use "${data}/coded/rank1_co_list.dta", clear
		keep if A8=="3"
		rename rank_co first_co
		keep if A2==17 //political science
		keep A1_co first_co
		rename A1_co catch_A1_co
		save "${data}/coded/first_co_polsc", replace

	* polsc cutoffs (all years): A2==17
		use "${data}/coded/rank1_co_list.dta", clear
		rename rank_co first_co
		keep if A2==17 //political science
		keep A1_co A8 A2 first_co
		save "${data}/coded/first_co_polsc_allyears", replace	
		
	* bcom cutoffs (all years) : A2==3
		use "${data}/coded/rank1_co_list.dta", clear
		rename rank_co first_co
		keep if A2==3 //bcom
		keep A1_co A8 A2 first_co
		save "${data}/coded/first_co_bcom_allyears", replace
		
	* maths (all years) : A2==13
		use "${data}/coded/rank1_co_list.dta", clear
		rename rank_co first_co
		keep if A2==13 //math
		keep A1_co A8 A2 first_co
		save "${data}/coded/first_co_math_allyears", replace
	
	* physics (all years) : A2==16
		use "${data}/coded/rank1_co_list.dta", clear
		rename rank_co first_co
		keep if A2==16 //physics
		keep A1_co A8 A2 first_co
		save "${data}/coded/first_co_physics_allyears", replace

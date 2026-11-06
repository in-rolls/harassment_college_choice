/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 29_figure_A1_pdf_examscore.do

Description:
This dofile creates the following graph:
High School Exam Scores for Female and Male Students
=========================================================================*/

	* Import short survey data
	use "${data}/coded/SS_choiceset.dta", clear    // 588 students

	tostring A1_co, replace
	gen chosen = 0
	replace chosen = 1 if A1 == A1_co
	destring A1_co, replace 

	gen d_fullsurvey = 0

	* data from full survey with no identifiers to make the intro graphs
	append using "${data}/coded/data_postclean_updated_final.dta", force

	replace d_fullsurvey = 1 if d_fullsurvey!=0

	keep if chosen==1

	* Delhi Residents
	keep if d_delhires==1

	drop if A1=="71" // dropping the one college with intervews from SS sample
	
	* Create graph
	twoway 	(kdensity C5 if d_fem==1, lpattern("-") lwidth(medthick) lcolor("204 51 51") bw(4)) ///
			(kdensity C5 if d_fem==0, lwidth(medthick) lcolor("51 51 255") bw(3)) if C5>=50, legend(order(1 "Female" 2 "Male" )) ///
			xtitle("High school exam score") ytitle("Probability") graphregion(color(white)) bgcolor(white)
	
	graph export "${output}/figures/figure_A1_pdf_examscore.pdf", replace
/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 18_figure_1_cdf.do

Cumulative Distribution Function (cdf) of absolute rank and rank within choice set

This dofile creates the figure:
Cumulative Distribution Function of Rank for Female and Male Students
=========================================================================*/


	* Import short survey data
	use "${data}/coded/SS_choiceset.dta", clear    // 588 students

	tostring A1_co, replace
	gen chosen = 0
	replace chosen = 1 if A1 == A1_co
	destring A1_co, replace 

	gen d_fullsurvey = 0

	* Import data from full survey with no identifiers to make the intro graphs
	append using "${data}/coded/data_postclean_updated_final.dta", force

	replace d_fullsurvey = 1 if d_fullsurvey!=0

	keep if chosen==1

	* Create graphs
	lab var abs_rank "Absolute Rank"
	lab var rank_1co "Rank within choice set"

	* Absolute rank
	local rank_list  abs_rank //first_co // abs_rank
	foreach rank of local rank_list{
		
		cumul `rank' if d_fem==1 & d_delhires==1 , gen(cum_11_`rank') equal
		cumul `rank' if d_fem==0 & d_delhires==1 , gen(cum_01_`rank') equal
		
		sort `rank'
		tw  (connected cum_01_`rank' `rank' if d_fem==0 & d_delhires==1 , msymbol(triangle) lcolor("51 65 255") mcolor("51 65 255*0.4") mlcolor("51 65 255") mlwidth(vthin) msize(medium)) ///
		(connected cum_11_`rank' `rank' if d_fem==1 & d_delhires==1 , lcolor("204 51 51") lpattern("_") mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin)),  ///
		legend(order(2 "Female" 1 "Male" )) legend(size(large)) ///
		graphregion(color(white)) bgcolor(white) xtitle("Absolute Rank", size(medlarge)) ytitle("Cumulative probability", size(medlarge))
		graph export "${output}/figures/figure1_cdf_`rank'.pdf", replace
		
	}

	
	* Rank within choice set
	local rank_list rank_1co
	foreach rank of local rank_list{
		
		cumul `rank' if d_fem==1, gen(cum_11_`rank') equal
		cumul `rank' if d_fem==0, gen(cum_01_`rank') equal
		
		sort `rank'
		tw  (connected cum_01_`rank' `rank' if d_fem==0 & d_delhires==1 , msymbol(triangle) lcolor("51 65 255") mcolor("51 65 255*0.4") mlcolor("51 65 255") mlwidth(vthin) msize(medium)) ///
		(connected cum_11_`rank' `rank' if d_fem==1 & d_delhires==1, lcolor("204 51 51") lpattern("_") mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin)) if `rank'<=15, ///
		legend(order(2 "Female" 1 "Male" )) legend(size(large)) ///
		graphregion(color(white)) bgcolor(white) xtitle("Rank in choice set", size(medlarge)) ytitle("Cumulative probability", size(medlarge)) ///
		xlabel(0(5)15)
		graph export "${output}/figures/figure1_cdf_`rank'.pdf", replace
		
	}     

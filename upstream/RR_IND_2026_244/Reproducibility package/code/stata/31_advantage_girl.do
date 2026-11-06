/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 38_advantage_girl.do

Description: 
This dofile creates the table
Predicting cutoff scores for women
correlation of advan. given to girls with safety in college 
=========================================================================*/

	*Import data
	use  "${data}/raw/College_fees", clear
	bys A1_co: egen avg_annual_fees = mean(annual_fees)
	keep A1_co avg*
	duplicates drop
	tempfile College_fees_avg
	save `College_fees_avg'	

	clear
	insheet using  "${data}/raw/student_pop_bygender.csv"
	drop if A1_co==.

	merge 1:1 A1_co using  "${data}/coded/coll_nhood_safety.dta", nogen keep (2 3) // created in alldata_prep.do
	merge 1:1 A1_co using  "${data}/raw/college_descriptives.dta", nogen
	merge 1:1 A1_co using `College_fees_avg'

	gen prop_female = female/total
	lab var prop_female "Proportion female in 2013"

	lab var adv_women_2014 "Advantage to women in 2014"

	gen womenonly = 1 if male==0
	replace womenonly = 0 if womenonly==.

	replace adv_women_2013 = 0 if womenonly==0 & adv_women_2013==.
	replace adv_women_2014 = 0 if womenonly==0 & adv_women_2014==.

	keep if adv_women_2014!=.
	
	reg adv_women_2014 prop_female coll_nhood_safety boarding num_courses ///
		college_size avg_annual_fees if womenonly==0 [pweight=college_size]
	eststo adv_women	
	estadd ysumm

* Create table
esttab adv_women using "${output}/tables/predict_adv_women.tex", replace style(tex) label ///
		cells(b(nostar fmt(%9.3f)) se(par)) ///
		collabels(,none) nonumber nolines mlabels(, none) ///
		stats(ymean N, labels("Mean of Y" "Observations") fmt("%4.3fc" "%4.0fc")) ///
		varlabels(	coll_nhood_safety "College neighborhood safety" ///
		boarding "Boarding" num_courses "Number of majors" college_size "Size of college" avg_annual_fees "Annual tuition" _cons "Constant") ///
		prehead("\begin{tabular}{lcc} \hline \hline" ///
		"& Advantage to women in 2014 \\" ///
		"\cmidrule(l){2-2}") ///
		postfoot("\hline \end{tabular}" )



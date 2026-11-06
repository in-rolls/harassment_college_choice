/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 30_figure_A_numics.do

Description:
This dofile creates the following figures:
Correlation Between the Number of Choice Set Colleges and Students High School Exam Score
Proportion of Accepted Students who Enrolled
=========================================================================*/	
		
		clear all
		set more off

		* Import database
		use "${data}/coded/data_postclean_updated_final.dta", clear

		bys studentid A1_co: gen id =_n==1

		keep if chosen==1
		keep if d_delhires==1
		sort numincs
		lowess numincs C5 , gen(numincs_C5) 
		sort C5

		* Label variables
		label var numincs "Number of colleges in choice set"
		label var C5 "High school exam score"
		label var first_co "Cutoff score"

		tempfile chosen_delhi
		save `chosen_delhi'

		local xlist C5 //first_co
		foreach x of local xlist{

			use `chosen_delhi', clear
			local num_bins = 20

			su `x'
			local bin_size = int((`r(max)' - `r(min)')/ `num_bins')

		* group numbers with bin_size values in them
			gen gap_group_`x' = .
			replace gap_group_`x' = 1 if `x'>`r(min)' & `x'<=`r(min)'+`bin_size'

				forval i=2(1)`num_bins'{
					local j = `r(min)'+`i'*`bin_size' - `bin_size'
					local k = `r(min)'+`i'*`bin_size'
					replace gap_group_`x' = `i' if `x'> `j' & `x'<= `k'
				}			
				
		* collapse data by gap group and gender	
			collapse numincs `x', by(gap_group_`x' d_fem)

			cap label var C5 "High school exam score"
			cap label var first_co "Cutoff score"
				
				sort gap_group_`x'
				qui tw (scatter numincs `x' if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
				(scatter numincs `x' if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
				(lfit numincs `x' if d_fem==0 , lcolor("51 51 255")) ///		
				(lfit numincs `x' if d_fem==1 , lcolor("204 51 51") lpattern("-")) , ///
				graphregion(color(white)) bgcolor(white) ytitle("Number of colleges in choice set", size(medlarge)) xtitle(`: variable label `x'', size(medlarge)) ///
				legend(order(2 "" 4 "Female" 1 "" 3 "Male") row(1) col(1) rowgap(0) region(lwidth(vthin)) position(6) region(lcolor(black)) keygap(3) symysize(small) size(small) symxsize(9) margin(tiny) forces) ///
				yscale(range(0(10)30)) ylabel(0(10)30, nogrid)
			graph export "${output}/figures/numincs_`x'.pdf", replace
		}

	* Graph: proportion of students accept relative to those admitted
	use "${data}/coded/choiceset_all", clear
		
	gen one = 1
	keep if A2== chosen_major
		
	preserve
		collapse (count) one ,  by (A1_co A2 A8 d_fem)
		rename one count_A1_co
		sort A1_co A8 A2
		tostring A1_co, replace 
		tempfile collapse_A1_co
		save `collapse_A1_co'
	restore

	* count all students who choose 52 when it is in their choice set
	collapse (count) one , by (A1 A1_co A2 A8 d_fem)
	rename one count_A1
	tostring A1_co, replace
	keep if A1 == A1_co // keep where chosen = A1 and was in choice set i.e. == A1_co
	drop A1
	sort A1_co A8 A2

	merge 1:1 A1_co A2 A8 d_fem using `collapse_A1_co', keep(3) nogen
	sort A1_co A8 A2

	* percentage who choose the college
	gen perc_choose_all = count_A1/ count_A1_co

	* percentage who chose the college as a function of the absolute rank
	destring A1_co, replace
	merge m:1 A1_co A2 A8 using "${data}/coded/rank1_co_list", keep(3) nogen
	rename rank_co first_co
		
	* One line graph

	* using first_co: lpoly is much better!
		tw lpoly perc_choose_all first_co if first_co>=70, bw(3.5)  graphregion(color(white)) bgcolor(white) ///
		xtitle("Cutoff score") ytitle("Proportion of students")
		graph export "${output}/figures/value_of_college_first_co.pdf", replace
		
	* Graph by gender
		
	* using first_co: lpoly is much better!
		tw (lpoly perc_choose_all first_co if first_co>=70 & d_fem==1, bw(3.5) lcolor("204 51 51") lpattern("-")) ///
		(lpoly perc_choose_all first_co if first_co>=70 & d_fem==0, bw(3.5) lcolor("51 51 255")),  graphregion(color(white)) bgcolor(white) ///
		xtitle("Cutoff score") ytitle("Proportion of students") ///
		legend(order(1 "Female" 2 "Male") row(1) col(1) rowgap(0) region(lwidth(vthin)) keygap(3) symysize(small) size(small) symxsize(9) margin(tiny) forces)
		graph export "${output}/figures/value_of_college_first_co_bygender.pdf", replace


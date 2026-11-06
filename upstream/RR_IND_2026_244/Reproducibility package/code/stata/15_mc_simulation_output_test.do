/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 22_mc_simulation_output_test.do
=========================================================================*/

* generate the output graphs

set more off

clear all

global totsim 100

* data as it enters mixed logit analysis
local genderlist female male
local reglist mc_sim
local sizelist 100 500 900 1300 1700 2100 //
local college_list 2 5 8

foreach coll of local college_list{
 foreach g of local genderlist{
	foreach size of local sizelist{
		foreach reg of local reglist{
		
		* inititalize matrix to store the MRS
			matrix MRS_sim_`size' = J(100,18,.)
			matrix colnames MRS_sim_`size' ="sq_1" "sq_0" "st_1" "st_0" "sc_1" "sc_0" "sq_1_lb" "sq_0_lb" "sq_1_ub" "sq_0_ub" "st_1_lb" "st_0_lb" "st_1_ub" "st_0_ub" "sc_1_lb" "sc_0_lb" "sc_1_ub" "sc_0_ub"

		
		* Bringing in the mean MRS computed from Matlab
		
		forval numsim = 1/100{
		
		import delimited "$mixed_logit/mc_simulation/sample_`coll'/estimates_female_`size'_`numsim'.csv", clear
			
			matrix MRS_sim_`size'[`numsim',1] =  mrs_sq[1]
			matrix MRS_sim_`size'[`numsim',3] =  mrs_st[1]
			matrix MRS_sim_`size'[`numsim',5] =  mrs_sc[1]
			matrix MRS_sim_`size'[`numsim',7] =  mrs_sq[3] // lb
			matrix MRS_sim_`size'[`numsim',9] =  mrs_sq[4] // ub
			matrix MRS_sim_`size'[`numsim',11] =  mrs_st[3]
			matrix MRS_sim_`size'[`numsim',13] =  mrs_st[4]
			matrix MRS_sim_`size'[`numsim',15] =  mrs_sc[3]
			matrix MRS_sim_`size'[`numsim',17] =  mrs_sc[4]
		
			import delimited "$mixed_logit/mc_simulation/sample_`coll'/estimates_male_`size'_`numsim'.csv", clear
				
			matrix MRS_sim_`size'[`numsim',2] =  mrs_sq[1]
			matrix MRS_sim_`size'[`numsim',4] =  mrs_st[1]
			matrix MRS_sim_`size'[`numsim',6] =  mrs_sc[1]
			matrix MRS_sim_`size'[`numsim',8] =  mrs_sq[3] //lb
			matrix MRS_sim_`size'[`numsim',10] =  mrs_sq[4] //ub
			matrix MRS_sim_`size'[`numsim',12] =  mrs_st[3]
			matrix MRS_sim_`size'[`numsim',14] =  mrs_st[4]			
			matrix MRS_sim_`size'[`numsim',16] =  mrs_sc[3]
			matrix MRS_sim_`size'[`numsim',18] =  mrs_sc[4]
		
		}
		
*		mat list MRS_sim_`size'
		
		svmat MRS_sim_`size', names(col)
		
		gen id = _n
		
		
		* difference dummy 
			gen d_sq_femmore`coll'_`size' = 0
			replace d_sq_femmore`coll'_`size' = 1 if sq_1 < sq_0 // since these are negative
			gen d_st_femmore`coll'_`size' = 0
			replace d_st_femmore`coll'_`size' = 1 if abs(st_1)> abs(st_0)
			gen d_sc_femmore`coll'_`size' = 0
			replace d_sc_femmore`coll'_`size' = 1 if abs(sc_1)> abs(sc_0)
			
			//su d_s*
		
		* statistical difference in mean MRS
			gen sig_diff_sq`coll'_`size' = 0
			replace sig_diff_sq`coll'_`size' = 1 if sq_1_ub < sq_0_lb // because this is negative we have to use diff bound values
			gen sig_diff_st`coll'_`size' = 0
			replace sig_diff_st`coll'_`size' = 1 if abs(st_1_lb) > abs(st_0_ub)
			gen sig_diff_sc`coll'_`size' = 0
			replace sig_diff_sc`coll'_`size' = 1 if abs(sc_1_lb) > abs(sc_0_ub)
			
			keep id d_sq_femmore* d_st_femmore* d_sc_femmore*
			
		* tempfile
		tempfile `coll'_`size'
		save ``coll'_`size''
		
		}
	}
}		
}

		use `2_100', clear
	*	local coll 2 
		forval i = 500(400)2100 {
		 merge 1:1 id using `2_`i'',  nogen
		}
		
		merge 1:1 id using `5_100', nogen
		forval i = 500(400)2100 {
		 merge 1:1 id using `5_`i'',  nogen
		}
		
		merge 1:1 id using `8_100', nogen
		forval i = 500(400)2100 {
		 merge 1:1 id using `8_`i'',  nogen
		}

		
		keep id d_sq_femmore* d_st_femmore* d_sc_femmore* 
		
		reshape long d_sq_femmore2_ d_st_femmore2_ d_sc_femmore2_ d_sq_femmore5_ d_st_femmore5_ d_sc_femmore5_ d_sq_femmore8_ d_st_femmore8_ d_sc_femmore8_, i(id) j(size)

		collapse (sum)d_sq_femmore2_ d_st_femmore2_ d_sc_femmore2_ d_sq_femmore5_ d_st_femmore5_ d_sc_femmore5_ d_sq_femmore8_ d_st_femmore8_ d_sc_femmore8_, by(size)
		
		* Divide values 100 hundred
		forvalues i = 2(3)8 {
		replace d_sq_femmore`i'_ = d_sq_femmore`i'_/100
		replace d_st_femmore`i'_ = d_st_femmore`i'_/100
		replace d_sc_femmore`i'_ = d_sc_femmore`i'_/100
		}
		
		* Graph
		twoway connected d_sq_femmore2_ d_sq_femmore5_ d_sq_femmore8_ size if size<2100, color(navy%35 navy%45 navy%100) msymbol(circle_hollow square circle) lpattern(dash longdash solid) graphregion(color(white)) bgcolor(white) xtitle("Number of students", size(medlarge)) ytitle("Proportion", size(medlarge)) legend(order(1 "2 Colleges" 2 "5 Colleges" 3 "8 Colleges" ) position(6) region(lcolor(black)) col(3)) xlabel(100(400)1700, nogrid) ylabel(0.0(0.2)1, angle(vertical))
		graph export "${output}/figures/mc_simulation.pdf", replace
		
		/*
		* Cumulative distribution function cdf 
		local mrs sq st sc 
		local coll 2 8 
		foreach x of local coll{
			foreach y of local mrs {
			cumul d_`y'_femmore`x'_, gen(cum_`y'_`x') equal
			}
		}
				
		twoway (connected cum_sq_2 size)(connected cum_sq_8 size) 
		twoway (connected cum_st_2 size)(connected cum_st_8 size) 
		twoway (connected cum_sc_2 size)(connected cum_sc_8 size) 
	*/

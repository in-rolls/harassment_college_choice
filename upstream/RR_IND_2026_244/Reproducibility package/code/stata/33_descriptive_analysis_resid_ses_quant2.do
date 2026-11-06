/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 40_descriptive_analysis_resid_ses_quant2.do

=========================================================================*/

clear
set more off


	* assign each student a unique numeric id
	* helpful in forming unique neighbour pairs
		use "${data}/coded/alldata_cleaned.dta", clear
		keep if d_delhires==1
		keep studentid 
		sort studentid
		gen n_studentid = studentid
		gen unique_num = _n
		save "${data}/coded/studs_uniqueid", replace
		
		
	* get the students characteristics ready
		use "${data}/coded/data_postclean_updated_final", clear
		
		keep if chosen_major == A2
		keep if chosen==1
		keep if d_delhires==1
		
		tempfile chosen_delhi
		save `chosen_delhi'
		save "${data}/coded/chosen_delhi_DELETE", replace
		
		use "${data}/coded/chosen_delhi_DELETE", clear
		
		*keep student characteristics that will be used for analysis
			keep 	studentid A1 C5 route_saf_mode first_co abs_rank rank_1co d_fem ///
					A8 A6 A2 ses_ind C19 m_route_cost route_time_calc sdist
			local nq = 25
			xtile xtile_ses = ses_ind, nq(`nq')
			save "${data}/coded/reduced_form_stud_chars", replace
			
		* create data for neighbours to be merged using n_studentid
			foreach x of varlist _all{
				rename `x' n_`x'
			}
			save "${data}/coded/nhood_studs_chars.dta", replace
				
	****************************************************			
	* creating the bin scatter plots for different radii
		local radii "1 1.5 2 2.5"
		foreach r of local radii{

				if `r' == 1{
					local dr = "1"
				}	
				else if `r' == 1.5 {
					local dr = "1_5"
				}
				else if `r' == 2{
					local dr = "2"
				}	
				else if `r' == 2.5{
					local dr = "2_5"
				}	
				else if `r' == 0.75{
					local dr = "0_75"
				}
				
				use "${data}/coded/chosen_delhi_DELETE", clear								
				
				
			* merge studentlevel data with information on neighbours
				cap drop _m
				merge 1:m studentid using "${data}/raw/student_neighbors_forrf_`dr'", keep(1 3)
				rename _merge noneighbours
				replace noneighbours = 0 if noneighbours==3
				 // those that are not matched are the students for which there are no neighbours who are within a 2.5km radius

			* merge files created above (line 29)
				merge m:1 studentid using "${data}/coded/reduced_form_stud_chars", nogen keep(3)

			* merge file created above (line 35)	
				merge m:1 n_studentid using "${data}/coded/nhood_studs_chars.dta", nogen keep(3)

				duplicates drop studentid n_studentid, force

			* time per unit distance
				gen time_pud = route_time_calc/sdist
				gen n_time_pud = n_route_time_calc/n_sdist

			* drop student from own nhood
				drop if studentid==n_studentid

			* create pair id
				sort studentid n_studentid
				destring A1 n_A1, replace

			merge m:1 n_studentid using "${data}/coded/studs_uniqueid" , keep(3) nogen
			rename unique_num n_unique_num

			merge m:1 studentid using "${data}/coded/studs_uniqueid" , keep(3) nogen

			egen pair_id1 = concat(studentid n_studentid) if unique_num<n_unique_num, p(",")

			egen pair_id2 = concat(n_studentid studentid) if n_unique_num<unique_num, p(",")

			* make pairs of neighbours
				rename pair_id1 pairs
				replace pairs = pair_id2 if pairs==""

				drop pair_id2

				sort pairs studentid n_studentid

			* make pair_id for neighbour pairs
				by pairs:gen pair_id = _n==1
				replace pair_id = sum(pair_id)

				* number of pairs
				bys pair_id: gen numpair =_n
				tab numpair

				gen C5_gap = C5 - n_C5

				duplicates tag pair_id, gen(pair_tag)

			* keep the pair where index student scores more
				* (1) want to keep neighbour pairs with positive C5_gap
				drop if C5_gap<0

				* drop one obervation when C5_gap ==0
				drop if C5_gap==0 & numpair==2

				drop pair_tag
				duplicates tag pair_id, gen(pair_tag)

				tab pair_tag

			* generate differences
				gen safety_diff = route_saf_mode - n_route_saf_mode
				label var safety_diff "Safety Difference"
				gen qual_diff = first_co - n_first_co
				label var qual_diff "Quality Difference"
				gen rank_1co_diff = rank_1co - n_rank_1co
				gen abs_rank_diff = abs_rank - n_abs_rank
				gen ses_diff = ses_ind - n_ses_ind
				gen cost_diff = m_route_cost - n_m_route_cost
				label var cost_diff "Cost Difference"
				gen time_diff = route_time_calc - n_route_time_calc
				label var time_diff "Time Difference"
				gen C19_diff = C19 - n_C19
				gen sdist_diff = sdist - n_sdist
				gen time_pud_diff = time_pud - n_time_pud	
				
				count
			
				/* OPTION 1: compare choices made by students of the same gender and same characteristics 
				(nhood, major, year of admission). map out choices made by women and men as their choice 
				set expands in terms of safety and quality*/

				* conditions for deinifing a "pair" for the reduced for analysis
					* keep neighbours of same gender
						keep if d_fem==n_d_fem

					* keep neighbours with same major
						keep if A2 == n_A2

					* keep only students who are in the same year
						keep if A8==n_A8

					* count students with same social category
						count if A6==n_A6

					*##* STAT for paper: how much sample is being used for this analysis // to report pairs
					count 
					local num_pairs_`dr' : display %12.0fc `r(N)'
					di " the number of pairs in `r' kms is `num_pairs_`dr''"
					
					preserve
						keep studentid 
						tempfile student
						save `student'
					restore
					
					preserve
						keep n_studentid
						rename n_studentid studentid
						append using `student'
						
						duplicates drop
						count	// percentage of the result on TOTAL SAMPLE (2,695?) gives total sample of students used
						local num_studs_`dr' : display %12.0fc `r(N)'
						di " the number of students `r' kms is `num_studs_`dr''"
					restore

				
				** Residualize the outcomes using ses
				* one regression for both men and women to residualize the nhood fe
					local varlist safety qual time cost
					foreach x of local varlist{
						reghdfe `x'_diff, absorb(xtile_ses) resid(`x'_diff_resid)
						su `x'_diff if e(sample)
						local mean_`x' = `r(mean)'
						gen `x'_diff_r = `x'_diff_resid + `mean_`x''
						su `x'_diff_resid, d
						drop `x'_diff_resid
						
						su `x'_diff_r, d
					}
						
					
						reghdfe C5_gap, absorb(xtile_ses) resid(C5_gap_resid)
						su C5_gap if e(sample)
						local mean_C5_gap = `r(mean)'
						gen C5_gap_r = C5_gap_resid+ `mean_C5_gap'
						su C5_gap_resid, d
						drop C5_gap_resid
						
						su C5_gap_r, d
					

						* Interactions
							gen C5_gap_fem = C5_gap * d_fem
					
							gen C5_gap_r_fem = C5_gap_r * d_fem
			
			
			
			** Regressions
			
				* non-residualized
					local varlist safety qual time cost
					foreach x of local varlist{

						if `r'== 1{
							reg `x'_diff C5_gap C5_gap_fem d_fem, vce(cluster studentid)
							
						}
						
						else{
							reg `x'_diff C5_gap C5_gap_fem d_fem, vce(cluster studentid)
							
						}
					}
				* residualized
				* men and women common nhood FE effect
					
					local varlist safety qual time cost
					foreach x of local varlist{

						if `r'== 1{
							eststo resid_`x'_km_`dr', title("1 km"): reg `x'_diff_r C5_gap_r d_fem C5_gap_r_fem if C5_gap_r<=30, vce(cluster studentid)
							estadd ysumm
							count if e(sample)
							local num_pairs_`dr'_reg : display %12.0fc `r(N)'
							di " the number of pairs in `r' kms is `num_pairs_`dr''"
							
							preserve
								keep if e(sample)
								keep n_studentid
								rename n_studentid studentid
								append using `student'
								
								duplicates drop
								count	// percentage of the result on TOTAL SAMPLE (2,695?) gives total sample of students used
								local num_studs_`dr'_reg : display %12.0fc `r(N)'
								di " the number of students `r' kms is `num_studs_`dr''"
							restore
							
						}
						
						if `r'== 1.5 {
							eststo resid_`x'_km_`dr', title("`dr' kms"): reg `x'_diff_r C5_gap_r d_fem C5_gap_r_fem if C5_gap_r<=30, vce(cluster studentid)
							global `x'_coef : display %10.3fc _b[C5_gap_r_fem]
							global `x'_se : display %10.3fc _se[C5_gap_r_fem]
							estadd ysumm
							count if e(sample)
							local num_pairs_`dr'_reg : display %12.0fc `r(N)'
							di " the number of pairs in `r' kms is `num_pairs_`dr''"
							
							preserve
								keep if e(sample)
								keep n_studentid
								rename n_studentid studentid
								append using `student'
								
								duplicates drop
								count	// percentage of the result on TOTAL SAMPLE (2,695?) gives total sample of students used
								local num_studs_`dr'_reg : display %12.0fc `r(N)'
								di " the number of students `r' kms is `num_studs_`dr''"
							restore							
						}
						
						else{
							eststo resid_`x'_km_`dr', title("`dr' kms"): reg `x'_diff_r C5_gap_r d_fem C5_gap_r_fem if C5_gap_r<=30, vce(cluster studentid)
							estadd ysumm
							count if e(sample)
							local num_pairs_`dr'_reg : display %12.0fc `r(N)'
							di " the number of pairs in `r' kms is `num_pairs_`dr''"
							
							preserve
								keep if e(sample)
								keep n_studentid
								rename n_studentid studentid
								append using `student'
								
								duplicates drop
								count	// percentage of the result on TOTAL SAMPLE (2,695?) gives total sample of students used
								local num_studs_`dr'_reg : display %12.0fc `r(N)'
								di " the number of students `r' kms is `num_studs_`dr''"
							restore							
						}
					}
	
				
			*****************
			* quantile bins *
			*****************
				//xtile gap_group = C5_gap_r, nq(15)
				gen x = 1
				egen gap_group = xtile(C5_gap_r), by(d_fem) nq(12)
				
				* collpase data by gap group and gender	
				collapse (mean) safety_diff_r qual_diff_r cost_diff_r time_diff_r C5_gap_r ///
				(sd) sd_safety_diff_r = safety_diff_r ///
				sd_qual_diff_r = qual_diff_r ///	
				sd_cost_diff_r=cost_diff_r ///
				sd_time_diff_r = time_diff_r ///
				(count)	n_safety_diff_r=safety_diff_r ///
				n_qual_diff_r = qual_diff_r ///
				n_cost_diff_r=cost_diff_r ///
				n_time_diff_r = time_diff_r ///
				num_gap_group=x, by(gap_group d_fem)
				
				label var safety_diff_r "Safety Difference"
				label var qual_diff_r "Quality Difference"
				label var cost_diff_r "Cost Difference"
				label var time_diff_r "Time Difference"
								 
				local varlist 	safety_diff_r qual_diff_r time_diff_r cost_diff_r
				foreach x of local varlist{
					gen se_`x' = sd_`x'/n_`x'
					gen ub_`x' = `x' + 1.96*se_`x'
					gen lb_`x' = `x' - 1.96*se_`x'
				}
				
				
				* X scale for all 
					local xscale "0 25"
					local xlab "0(5)25"
				

				* SAFETY
				local varlist safety_diff_r
				foreach x of local varlist{ 
				
					if "`x'" == "safety_diff_r" {
						local yscale "-1 1"
						local ylab "-1(1)1"
					}
					
					if `r' == 1{
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")) , ///
						graphregion(color(white)) bgcolor(white) ytitle(`: variable label `x'', size(medlarge)) title("  `r' km  ", position(12) ring(2) size(medium)) ///
						legend(order(2 "" 4 "Female" 1 "" 3 "Male") row(1) col(1) rowgap(0) region(lwidth(vthin)) keygap(3) symysize(small) size(small) symxsize(9) margin(tiny) forces) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) xtitle("") xscale(range(`xscale')) xlabel(`xlab', nogrid)
						graph save "${output}/figures/`x'_`dr'.gph", replace
						//graph export "${output}/figures/`x'_`r'.pdf", replace	
					}
					
					else if `r' == 2.5{
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white) title("`r' kms", position(12) ring(2) size(medium)) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) xtitle("") xscale(range(`xscale')) xlabel(`xlab', nogrid)
						graph save "${output}/figures/`x'_`dr'.gph", replace
						//graph export "${output}/figures/`x'_`r'.pdf", replace
					}
					
					else if `r'==1.5{
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white)  title("`r' kms", position(12) ring(2) size(medium)) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) xtitle("") xscale(range(`xscale')) xlabel(`xlab', nogrid) ///
						legend(order(2 "Females" 1 "Males" 4 "" 3 "" ) row(2) col(2) rowgap(0)) 
						graph save "${output}/figures/`x'_`dr'.gph", replace
						//graph export "${output}/figures/`x'_`r'.pdf", replace
					}
						
					else{
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white)  title("`r' kms", position(12) ring(2) size(medium)) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) xtitle("") xscale(range(`xscale')) xlabel(`xlab', nogrid)
						graph save "${output}/figures/`x'_`dr'.gph", replace
						//graph export "${output}/figures/`x'_`r'.pdf", replace
					}
				}	
				
			
				* QUALITY, TIME
				local varlist qual_diff_r time_diff_r
				foreach x of local varlist{ 
				
					if "`x'" == "time_diff_r" {
						local yscale "-20 20"
						local ylab "-20(20)20"
					}
					
					else if "`x'" == "qual_diff_r" {
						local yscale "0 10"
						local ylab "0(5)10"	
					}

					
					if `r' == 1{
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white) ytitle(`: variable label `x'', size(medlarge)) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) xtitle("") xscale(range(`xscale')) xlabel(`xlab', nogrid)
						graph save "${output}/figures/`x'_`dr'.gph", replace
						//graph export "${output}/figures/`x'_`r'.pdf", replace	
					}
					
					else if `r' == 2.5{
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) xtitle("") xscale(range(`xscale')) xlabel(`xlab', nogrid)
						graph save "${output}/figures/`x'_`dr'.gph", replace
						//graph export "${output}/figures/`x'_`r'.pdf", replace	
					}
					
					else{
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")) , ///
						graphregion(color(white)) bgcolor(white) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) xtitle("") xscale(range(`xscale')) xlabel(`xlab', nogrid)
						graph save "${output}/figures/`x'_`dr'.gph", replace
						//graph export "${output}/figures/`x'_`r'.pdf", replace
					}
				}
				
				* COST
				local varlist cost_diff_r
				foreach x of local varlist{ 
					
					if "`x'" == "cost_diff_r" {
						local yscale "-1 1"
						local ylab "-1(1)1"
					}
					

					if `r' == 1{
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white) ytitle(`: variable label `x'', size(medlarge)) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) xtitle("Score gap") xscale(range(`xscale')) xlabel(`xlab', nogrid)
						graph save "${output}/figures/`x'_`dr'.gph", replace
						//graph export "${output}/figures/`x'_`r'.pdf", replace	
					}
					
					else if `r' == 2.5{
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) xtitle("Score gap") xscale(range(`xscale')) xlabel(`xlab', nogrid)
						graph save "${output}/figures/`x'_`dr'.gph", replace
						//graph export "${output}/figures/`x'_`r'.pdf", replace	
					}
					
					else{
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")) , ///
						graphregion(color(white)) bgcolor(white) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) xtitle("Score gap") xscale(range(`xscale')) xlabel(`xlab', nogrid)
						graph save "${output}/figures/`x'_`dr'.gph", replace
						//graph export "${output}/figures/`x'_`r'.pdf", replace
					}
				}

				*For graph in main body
				local varlist  safety_diff qual_diff time_diff cost_diff safety_diff_r qual_diff_r time_diff_r cost_diff_r
				foreach x of local varlist{ 
				
					if "`x'" == "safety_diff_r" {
						local yscale "-1 1"
						local ylab "-1(1)1"
					}
					
					else if "`x'" == "cost_diff_r" {
						local yscale "-1 1"
						local ylab "-1(1)1"
					}
					
					else if "`x'" == "time_diff_r" {
						local yscale "-20 20"
						local ylab "-20(20)20"
					}
					
					else{
						local yscale "0 10"
						local ylab "0(5)10"			
					}
					
					if `r'==1.5 & "`x'" == "safety_diff_r"{			
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) ytitle(`: variable label `x'') xtitle("Score gap") ///
						xscale(range(`xscale')) xlabel(`xlab', nogrid) ///
						text(1 19 "Coef. = $safety_coef" "($safety_se)", place(se) just(right) size(medium))  ///
						legend(order(2 "Females" 1 "Males" 4 "" 3 "" ) row(2) col(2) rowgap(0) position(6) region(lcolor(black))) 
						graph save "${output}/figures/`x'_`dr'_main.gph", replace
						graph export "${output}/figures/`x'_`dr'_main.pdf", replace
					}
					
					if `r'==1.5 & "`x'" == "qual_diff_r"{			
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) ytitle(`: variable label `x'') xtitle("Score gap") ///
						xscale(range(`xscale')) xlabel(`xlab', nogrid) ///
						text(10 19 "Coef. = $qual_coef" "($qual_se)", place(se) just(right) size(medium))  ///
						legend(order(2 "Females" 1 "Males" 4 "" 3 "" ) row(2) col(2) rowgap(0) position(6) region(lcolor(black)))
						graph save "${output}/figures/`x'_`dr'_main.gph", replace
						graph export "${output}/figures/`x'_`dr'_main.pdf", replace
					}
								
					if `r'==1.5 & "`x'" == "time_diff_r"{			
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) ytitle(`: variable label `x'') xtitle("Score gap") ///
						xscale(range(`xscale')) xlabel(`xlab', nogrid) ///
						text(20 19 "Coef. = $time_coef" "($time_se)", place(se) just(right) size(medium))  ///
						legend(order(2 "Females" 1 "Males" 4 "" 3 "" ) row(2) col(2) rowgap(0) position(6) region(lcolor(black)))
						graph save "${output}/figures/`x'_`dr'_main.gph", replace
						graph export "${output}/figures/`x'_`dr'_main.pdf", replace
					}
					
					if `r'==1.5 & "`x'" == "cost_diff_r"{			
						sort gap_group
						qui tw (scatter `x' C5_gap_r if d_fem==0 , mcolor("51 51 255*0.4") mlcolor("51 51 255") mlwidth(vthin) msymbol("T") ) ///
						(scatter `x' C5_gap_r if d_fem==1, mcolor("204 51 51*0.4") mlcolor("204 51 51") mlwidth(vthin) msymbol("O")) ///
						(lfit `x' C5_gap_r if d_fem==0 , lcolor("51 51 255")) ///		
						(lfit `x' C5_gap_r if d_fem==1 , lcolor("204 51 51") lpattern("-")), ///
						graphregion(color(white)) bgcolor(white) ///
						yscale(range(`yscale')) ylabel(`ylab', nogrid angle(vertical)) ytitle(`: variable label `x'') xtitle("Score gap") ///
						xscale(range(`xscale')) xlabel(`xlab', nogrid) ///
						text(1 19 "Coef. = $cost_coef" "($cost_se)", place(se) just(right) size(medium))  ///
						legend(order(2 "Females" 1 "Males" 4 "" 3 "" ) row(2) col(2) rowgap(0) position(6) region(lcolor(black)))
						graph save "${output}/figures/`x'_`dr'_main.gph", replace
						graph export "${output}/figures/`x'_`dr'_main.pdf", replace
					}
					
				}	
				
		* graph with only title to not distort graph combine and add caption with student/pair information
			twoway scatteri 1 1,           ///
				msymbol(i)                  ///
				ylab("", angle(vertical)) xlab("")           ///
				ytitle("") xtitle("")       ///
				yscale(off) xscale(off)     ///
				graphregion(color(white) margin(vsmall)) bgcolor(white) ///
				title("Unique pairs = `num_pairs_`dr'_reg'" "Students = `num_studs_`dr'_reg'", size(medium)) fxsize(5) fysize(5) ///
				//plotregion(lpattern(blank) color(white) lc(white) ilcolor(white)) ///
			graph save "${output}/figures/label_`dr'.gph", replace
			

		}

		* regression output
			local varlist  safety qual time cost
			foreach x of local varlist{ 
				if "`x'" == "safety"{
						esttab resid_`x'_km_1 resid_`x'_km_1_5 resid_`x'_km_2 resid_`x'_km_2_5 using "${output}/tables/table_descriptive_analysis_`nq'.tex", replace style(tex) ///
						cells(b(fmt(%12.3f)) se(par)) nodepvars collabels(,none) nonumbers noeqlines nolines nomtitles ///
						stats(ymean, label("Mean of Y")) ///
						varlabels(C5_gap_r "Score difference" d_fem "Female" C5_gap_r_fem "Score difference x Female" _cons "Constant") ///
						prehead( "\begin{threeparttable}" ///
							"\begin{tabular}{lcccc} \hline \hline" ///
							"Neighborhood Radius&1km&1.5kms&2kms&2.5kms \\ \hline" ///
							"\textbf{A. Safety difference} & & & & \\ \cmidrule(lr){1-1}") ///
						postfoot("\vspace{2mm}")
					}
					
					else if "`x'" == "qual"{
						esttab resid_`x'_km_1 resid_`x'_km_1_5 resid_`x'_km_2 resid_`x'_km_2_5 using "${output}/tables/table_descriptive_analysis_`nq'.tex", append ///
						cells(b(fmt(%12.3f)) se(par)) label style(tex) nodepvars nonumbers collabels(,none) noeqlines nolines nomtitle  ///
						stats(ymean, label("Mean of Y"))  ///
						varlabels(C5_gap_r "Score difference" d_fem "Female" C5_gap_r_fem "Score difference x Female" _cons "Constant") ///
						prehead("\\ \textbf{B. Quality difference} & & & & \\ \cmidrule(lr){1-1}") ///
						postfoot("\vspace{2mm}")
					}
					
					else if "`x'" == "time"{
						esttab resid_`x'_km_1 resid_`x'_km_1_5 resid_`x'_km_2 resid_`x'_km_2_5 using "${output}/tables/table_descriptive_analysis_`nq'.tex", append ///
						cells(b(fmt(%12.3f)) se(par)) label style(tex) nodepvars nonumbers noeqlines collabels(,none) nolines nomtitle ///
						stats(ymean, label("Mean of Y")) ///
						varlabels(C5_gap_r "Score difference" d_fem "Female" C5_gap_r_fem "Score difference x Female" _cons "Constant") ///
						prehead("\\ \textbf{C. Time difference} & & & & \\ \cmidrule(lr){1-1}") ///
						postfoot("\vspace{2mm}")
					}	
					
					else if "`x'" == "cost"{
						esttab resid_`x'_km_1 resid_`x'_km_1_5 resid_`x'_km_2 resid_`x'_km_2_5 using "${output}/tables/table_descriptive_analysis_`nq'.tex", append ///
						cells(b(fmt(%12.3f)) se(par)) label style(tex) nodepvars nonumbers noeqlines collabels(,none) nolines nomtitle ///
						stats(ymean N, labels("Mean of Y" "Number of Pairs") fmt(3 0))  ///
						varlabels(C5_gap_r "Score difference" d_fem "Female" C5_gap_r_fem "Score difference x Female" _cons "Constant") ///
						prehead("\\ \textbf{D. Cost difference} & & & & \\ \cmidrule(lr){1-1}") ///
						postfoot("\hline" ///
						"\end{tabular}" ///
						"\begin{tablenotes} \scriptsize \item {\textit{Notes}: This table shows the regression equivalent of the binned scatter plots in Figure 9. A neighbor is a student who lives within a specified neighborhood radius of the index student, is of the same gender, studies the same major, and has the same admission year. Score difference is difference between index student's high school exam score and the neighbor's exam score. Safety difference is difference between the safety of the travel route chosen by the index student and their neighbor. Quality difference, time difference, and cost difference are defined similarly. Standard errors in parentheses.} \\" ///
						"\end{tablenotes}" ///
						"\end{threeparttable}")
					}
		}
			
cd "${output}/figures"	
	
* figure for main body of paper
grc1leg 	"${output}/figures/safety_diff_r_1_5_main.gph" "${output}/figures/qual_diff_r_1_5_main.gph" "${output}/figures/time_diff_r_1_5_main.gph" "${output}/figures/cost_diff_r_1_5_main.gph", ///
				rows(2) cols(2) /// 
				graphregion(color(white))
graph export "${output}/figures/figure_desc_analysis.pdf", replace	
				
* robustness with different neighborhood sizes
	grc1leg		 	"${output}/figures/safety_diff_r_1.gph" "${output}/figures/safety_diff_r_1_5.gph" "${output}/figures/safety_diff_r_2.gph" "${output}/figures/safety_diff_r_2_5.gph" ///
					"${output}/figures/qual_diff_r_1.gph" "${output}/figures/qual_diff_r_1_5.gph" "${output}/figures/qual_diff_r_2.gph  " "${output}/figures/qual_diff_r_2_5.gph" ///
					"${output}/figures/time_diff_r_1.gph" "${output}/figures/time_diff_r_1_5.gph" "${output}/figures/time_diff_r_2.gph" "${output}/figures/time_diff_r_2_5.gph" ///
					"${output}/figures/cost_diff_r_1.gph" "${output}/figures/cost_diff_r_1_5.gph" "${output}/figures/cost_diff_r_2.gph" "${output}/figures/cost_diff_r_2_5.gph" ///
					"label_1.gph" "${output}/figures/label_1_5.gph" "${output}/figures/label_2.gph" "${output}/figures/label_2_5.gph", ///
					rows(5) cols(4)	legendfrom("${output}/figures/safety_diff_r_1.gph") /// 
					graphregion(color(white))
	graph export "${output}/figures/figure_resid_radii_combined_`nq'.pdf", replace	

/*	grc1leg		bs_safety_diff_1.gph bs_safety_diff_1.5.gph bs_safety_diff_2.gph bs_safety_diff_2.5.gph ///
				bs_qual_diff_1.gph bs_qual_diff_1.5.gph bs_qual_diff_2.gph  bs_qual_diff_2.5.gph ///
				bs_time_diff_1.gph bs_time_diff_1.5.gph bs_time_diff_2.gph  bs_time_diff_2.5.gph ///
				bs_cost_diff_1.gph bs_cost_diff_1.5.gph bs_cost_diff_2.gph bs_cost_diff_2.5.gph, ///
				rows(5) cols(4)	legendfrom(bs_safety_diff_1.gph) /// 
				graphregion(color(white))
	graph export "bs_radii_combined.pdf", replace	

*/		
		
* delete files that are no longer needed
local varlist safety_diff qual_diff time_diff cost_diff label
foreach x of local varlist{
	cap erase "${output}/figures/`x'_1.gph" 
	cap erase "${output}/figures/`x'_1_5.gph" 
	cap erase "${output}/figures/`x'_2.gph" 
	cap erase "${output}/figures/`x'_2_5.gph"
}

		


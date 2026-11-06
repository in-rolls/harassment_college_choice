/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
Date: 19 November 2021
---------------------------------------------------------------------------
Do file: 14_1_neighbors_by_radii.do

* identifying neighbours within different radii based on the matrix created in Python    
=========================================================================*/

	* housekeeping
		clear all
		set more off
	
		cd "$safetyfirst"

	* load data created in python
	
		* load fid<--> studentid match file
			import excel using "$raw/routes/GISAnalysis/merge_all.xls", clear first
			rename *, lower
		
			tempfile fid_studentid
			save `fid_studentid'
		
		* distance to all neighbors within 2.5kms
		* calculated using the 
			import delimited using "$data/raw/distance_to_neighbors.csv", clear		
		
		* merge in the in_fid
			rename in_fid fid
			
			merge m:1 fid using `fid_studentid', nogen
			rename ids studentid
			
			rename fid in_fid
			
		* merge in the near_fid	
			rename near_fid fid
			merge m:1 fid using `fid_studentid'
			rename ids n_studentid			
			
			drop if studentid ==""
			
			keep studentid n_studentid near_dist
			
		* convert distance from meters to kms
			gen near_dist_kms = near_dist/1000		

			
		* this data has a max of 5 IDs clubbed together - needs to be checked case by case 
			foreach var of varlist studentid n_studentid{
				
				if "`var'" == "studentid"{
					
					local other_var = "n_studentid"
					
					* count number of time ";" appears
						egen num_stud_joint = noccur(`var') , string(";")
						gen stud_joint = 2 if num_stud_joint>=1 
						sort `var' `other_var', stable
						by studentid: gen id = _n
						replace stud_joint = 0 if id>1
						expand stud_joint
						
						sort `var' id, stable
						by `var' id: gen id_new = _n
						replace `other_var' = `var' if stud_joint==2 & id_new==1	
						replace near_dist = 0 if stud_joint==2 & id_new==1
						replace near_dist_kms = 0 if stud_joint==2 & id_new==1
				}	
					
				split `var', p(";")
				egen numcomb = noccur(`var'), str(";")
				replace numcomb = numcomb + 1
				lab var numcomb "number of combined studentids"
				su numcomb
				forval i = 1/`r(max)'{
					replace `var'`i' = trim(`var'`i')
				}
				
			* reshape wide to long using ids to have a row for each student that are at the same location
				rename `var' `var'_orig
			
				gen res = _n // unique variable created for reshape
				reshape long `var', i(res) j(num`var')
				drop if `var'==""

				replace `var' = subinstr(`var', "-", "_", .)
				
				keep studentid n_studentid near_dist*
			}		
			
			duplicates drop studentid n_studentid, force // drop duplicates in a neighborhood
			
			drop if studentid == n_studentid
			
			tempfile distance_to_neighbors
			save `distance_to_neighbors'	
			
	* generate dataset for the relevant radii
		forval r = 0.75(0.25)2.5{
			
			
			if `r' == 0.75{
				local dr = "0_75"
			}
			else if `r' == 1{
				local dr = "1"
			}
			else if `r' == 1.25{
				local dr = "1_25"
			}
			else if `r' == 1.5 {
				local dr = "1_5"
			}
			else if `r' == 2 {
				local dr = "2"
			}
			else if `r' == 2.5 {
				local dr = "2_5"
			}			
			use `distance_to_neighbors', clear
			keep if near_dist_kms<=`r'
			save "${data}/coded/student_neighbors_forrf_`dr'", replace
			
		}
		
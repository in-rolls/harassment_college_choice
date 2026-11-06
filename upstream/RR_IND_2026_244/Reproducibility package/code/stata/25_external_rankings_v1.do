/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 32_external_rankings_v1.do

Description: This dofile calculates the correlation between the external rankings 
which are publicised for a subset of the colleges with the cutoff scores
Date: 10 December 2021

Here we have rankings by stream, so I show the example of an arts subject: polsc, a science subject:  and a commerce subject: bcom
The reason I can't just take the average cutoff across all arts/science/commerce subjects is since there is some variation on which colleges offer which majors so I might end up underestimating the cutoffs of a college which offers more majors (since they will have the lower scoring majors like hindi/sanskrit in there 
=========================================================================*/

	* general housekeeping
		clear all
		set more off 

		cap log close
		
		**************************
		** India today rankings **
		**************************
		
		local sourcelist the_week india_today 	
		foreach source of local sourcelist{
			
			* load the data	
				clear
				import excel using "${data}/raw/ranking_`source'", first
				
				dropmiss, force
				rename *, lower
				rename collegecode A1_co
				
				// keep only DU colleges that recived a ranking
				keep if regexm(A1_co, "^[1-9]")==1
				destring A1_co, replace
				
				merge m:1 A1_co using "${data}/raw/college_descriptives", keep(3) nogen
				
				// year codes to match the cutoff data
				gen A8 = 1 if year==2013
				replace A8 = 2 if year==2014
				replace A8 = 3 if year==2015
				
				keep if A8!=.
				
				tostring A8, replace
				
				// gen A2 variabe to match stream to the subject codes
				gen A2 = 17 if stream=="Arts"
				replace A2 = 3 if stream== "Commerce"
				replace A2 = 16 if stream== "Science" // Physics
				
				isid A1_co A8 A2
				
				* arts
				merge 1:1 A1_co A8 A2 using "${data}/coded/first_co_polsc_allyears", nogen
				rename first_co first_co_polsc
				
				* commerce
				merge m:1 A1_co A8 A2 using "${data}/coded/first_co_bcom_allyears", nogen
				rename first_co first_co_bcom
					
				* science: maths
				merge m:1 A1_co A8 A2 using "${data}/coded/first_co_math_allyears", nogen
				rename first_co first_co_math
					
				* science: physics
				merge m:1 A1_co A8 A2 using "${data}/coded/first_co_physics_allyears", nogen
				rename first_co first_co_physics
					
				gen first_co = first_co_polsc if A2==17
				replace first_co = first_co_bcom if A2==3
				replace first_co = first_co_physics if A2==16
					
				drop if rank==.
					
				tempfile ranking_`source'
				save `ranking_`source''
			
		}		
			
		* binscatter/ correlation of India today rankings and the cutoff scores		
		**************************
		    ** India Today  **
		**************************	
				
			* polsc
			reg rank first_co if A2==17
			di  _b[first_co]
			di  _se[first_co]
									
			binscatter rank first_co if A2==17, ///
			xtitle("Cutoff score") ytitle("Rank") lcolor("gs5") ///
			xscale(range(85 100)) xlabel(85(5)100,format(%12.0f)) ///
			mcolor(gs6*.45) ylabel(0(10)40 ,format(%12.0f)) yscale(range(0 40)) ///
			graphregion(color(white)) ///
			title("Political Science Hons.") ///
			text(37.5 97.3 "Coef. = -2.768" "(0.443)", place(se) just(right) size(small)) 
			graph export "${output}/figures/extrank_cutoff_polsc_indiatoday.pdf", replace
					
			* bcom
			reg rank first_co if A2==3
			di  _b[first_co]
			di  _se[first_co]
						
			binscatter rank first_co if A2==3 , ///
			xtitle("Cutoff score") ytitle("Rank") lcolor("gs5") ///
			mcolor(gs6*.45) ///
			graphregion(color(white)) ///
			title("Bachelor of Commerce Hons.") ///
			text(33.5 97.3 "Coef. = -4.360" "(2.593)", place(se) just(right) size(small)) 
			graph export "${output}/figures/extrank_cutoff_bcom_indiatoday.pdf", replace
						
			* physics
			reg rank first_co if A2==16 & first_co> 91
			di  _b[first_co]
			di  _se[first_co]
						
			binscatter rank first_co if A2==16 & first_co> 91 , ///
			xtitle("Cutoff score") ytitle("Rank") lcolor("gs5") ///
			xscale(range(94 98)) xlabel(94(1)98,format(%12.0f)) ///
			mcolor(gs6*.45) ///
			title("Physics Hons.") ///
			graphregion(color(white)) ///
			text(37.5 97.3 "Coef. = -6.267" "(1.919)", place(se) just(right) size(small)) 
			graph export "${output}/figures/extrank_cutoff_physics_indiatoday.pdf", replace
					
		**************************
		       ** The week  **
		**************************										
		use `ranking_the_week', clear
		
			* polsc
			reg rank first_co if A2==17
			di  _b[first_co]
			di  _se[first_co]			
				
			binscatter rank first_co if A2==17, ///
			xtitle("Cutoff score") ytitle("Rank") lcolor("gs5") ///
			mcolor(gs6*.45) ylabel(0(10)40 ,format(%12.0f)) yscale(range(0 40)) ///
			graphregion(color(white)) ///
			title("Political Science Hons.") ///
			text(37.5 97.3 "Coef. =  -4.179" "(0.713)", place(se) just(right) size(small)) 
			graph export "${output}/figures/extrank_cutoff_polsc_week.pdf", replace
			
			* bcom
			reg rank first_co if A2==3
			di  _b[first_co]
			di  _se[first_co]
				
			binscatter rank first_co if A2==3 , ///
			xtitle("Cutoff score") ytitle("Rank") lcolor("gs5") ///
			mcolor(gs6*.45) ///
			graphregion(color(white)) ///
			title("Bachelor of Commerce Hons.") ///
			text(36 97.3 "Coef. = -4.573" "(1.512)", place(se) just(right) size(small)) 
			graph export "${output}/figures/extrank_cutoff_bcom_week.pdf", replace
				
			* physics
			reg rank first_co if A2==16 & first_co> 91
			di  _b[first_co]
			di  _se[first_co]
				
			binscatter rank first_co if A2==16 & first_co> 91 , ///
			xtitle("Cutoff score") ytitle("Rank") lcolor("gs5") ///
			xscale(range(94 98)) xlabel(94(1)98,format(%12.0f)) ///
			mcolor(gs6*.45) ///
			title("Physics Hons.") ///
			graphregion(color(white)) ///
			text(29 97.3 "Coef. = -5.789" "(1.439)", place(se) just(right) size(small)) 
			
			graph export "${output}/figures/extrank_cutoff_physics_week.pdf", replace				
						
					
					
					
					
					
					
					

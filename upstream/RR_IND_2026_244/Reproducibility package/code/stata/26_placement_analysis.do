/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 33_placement_analysis.do

Description: Show the correlation between placement salaries and the cutoffs using this to convert the rank/first_co into salary at graduation in the conclusion
Date: 13 July 2021
=========================================================================*/

	* step 1: paste as values the data from placement_data_tally sheet = "placement_new"
	* housekeeping
		clear all
		set more off
		cap log close
		
	* load the data	
		clear
		use "${data}\raw\placement_data_tally_placed"
		
	* cleaning the highest, mean and median package data
		cap drop IF IN
		rename *, lower
		rename highestpackageon high_package
		rename meanpackageon mean_package
		rename medianpackageonplacement median_package
		
		rename sno A1_co
		
		drop if A1_co==. // just blank rows from data trasfer
		drop if year=="" // these are colleges which do not have the mainstream undergraduate courses
		
		local varlist mean median high		
		foreach type of local varlist{	
		
			* general cleaning
				tostring `type'_package, replace
			
				replace `type'_package = lower(`type'_package)
				replace `type'_package = subinstr(`type'_package, "lpa", "", .)
				replace `type'_package = trim(`type'_package)
				replace `type'_package = subinstr(`type'_package, "(", "", .)
				replace `type'_package = subinstr(`type'_package, ")", "", .)
				replace `type'_package = subinstr(`type'_package, "nirf", "", .)
			
			* range in the type of package: we use the average value of the range mentioned
				split `type'_package , parse(-) destring
				replace `type'_package1 = "" if regexm(`type'_package, ";")==1
				destring `type'_package1, replace
				egen int mean_`type'_package = rowmean(`type'_package1 `type'_package2)
				drop `type'_package1 `type'_package2
			
			* options (from various sources) in the values for type of package
				split `type'_package , parse(";") destring
				replace `type'_package1 = "" if regexm(`type'_package, "-")==1
				destring `type'_package1, replace
		}

		* sort in ascending to get min value and descending to get max value
		
		local varlist mean high	
		foreach type of local varlist{	
		
			gen `type'_package1_1= round(`type'_package1)
			gen `type'_package2_1 = round(`type'_package2)
			rowsort `type'_package1_1-`type'_package2_1, gen(`type'_as1-`type'_as2)
			
			replace `type'_as1= `type'_package1 if `type'_package1_1 ==`type'_as1
			replace `type'_as1= `type'_package2 if `type'_package2_1 ==`type'_as1

			replace `type'_as2= `type'_package2 if `type'_package2_1 ==`type'_as2
			replace `type'_as2= `type'_package1 if `type'_package1_1 ==`type'_as2
			
			rowsort `type'_package1_1-`type'_package2_1, gen(`type'_ds1-`type'_ds2) descend missing(-999)
			
			replace `type'_ds1= `type'_package1 if `type'_package1_1 ==`type'_ds1
			replace `type'_ds1= `type'_package2 if `type'_package2_1 ==`type'_ds1

			replace `type'_ds2= `type'_package2 if `type'_package2_1 ==`type'_ds2
			replace `type'_ds2= `type'_package1 if `type'_package1_1 ==`type'_ds2
			
			drop `type'_package1_1 `type'_package2_1
}			
			* For median
			gen median_as1 = median_package1 if median_package1<median_package3
			replace median_as1 = median_package3 if median_package3<median_package1
		
			gen median_as3 = median_package1 if median_package1>median_package3
			replace median_as3 = median_package3 if median_package3>median_package1
		
			gen median_ds1 = median_package1 if median_package1>median_package3
			replace median_ds1 = median_package3 if median_package3>median_package1
		
			gen median_ds3 = median_package1 if median_package1<median_package3
			replace median_ds3 = median_package3 if median_package3<median_package1
			replace median_ds1 = median_ds3 if median_package3==.
			replace median_ds3 =. if median_package3==.
		
		
		local varlist mean median high		
		foreach type of local varlist{	
			gen `type'_min_package = `type'_package if regexm(`type'_package, "-")!=1 & regexm(`type'_package, ";")!=1 
			destring `type'_min_package, replace
			replace `type'_min_package = mean_`type'_package if regexm(`type'_package, "-")==1
			replace `type'_min_package = `type'_as1 if regexm(`type'_package, ";")==1 
			// replace with minimum value
			destring `type'_min_package, replace
			
			gen `type'_max_package = `type'_package if regexm(`type'_package, "-")!=1 & regexm(`type'_package, ";")!=1 
			destring `type'_max_package, replace
			replace `type'_max_package = mean_`type'_package if regexm(`type'_package, "-")==1
			replace `type'_max_package = `type'_ds1 if regexm(`type'_package, ";")==1 
			destring `type'_max_package, replace
		}
		
		*creating a composite "average" variable
			gen avg_min_package = median_min_package // because the median package has fewer missing values in 2017-18, the year we plan to use
			replace avg_min_package = mean_min_package if avg_min_package == . & mean_min_package!=.
			
			gen avg_max_package = median_max_package
			replace avg_max_package = mean_max_package if avg_max_package == . & mean_max_package!=.	
			
			drop if high_package=="" & mean_package=="" & median_package == ""
			
		* check difference between the high max package and mean_high_package (corrected for range but doesnt take into account the 	
			gen high_diff = high_max_package - mean_high_package
			su high_diff // close to zero
			
			tab year
			
			egen year_id = group(year)
			xtset A1_co year_id
			
			xtreg avg_max_package l.avg_max_package, fe 							// packages are highly correlated with the previous year within college
			xtreg avg_max_package l.avg_max_package l.l.avg_max_package, fe	
			
			tempfile offer_data
			save `offer_data'
			
			merge m:1 A1_co using "${data}/raw/college_descriptives", gen(insample_college)
		
		* check correlations in the placement data across time
		// once the previous year is taken into account, future years do not have explanatory value plus we lose power
				
		* check correlation with the first cutoff score
		
			* 2015-16 cutoffs for colleges that offer POLITICAL SCIENCE
			* correlate with 2017-18 OFFERS for when those students GRADUATE
				use "${data}/coded/first_co_polsc", clear
				rename catch_A1_co A1_co
				merge 1:m A1_co using `offer_data'
				
				
				* Average package offered
					forval i=3/8{
						reg avg_max_package first_co if year_id==`i'
					}
			
					
		*Graphs
					
		* average package
		reg avg_max_package first_co if year=="2017-18"
		di  _b[first_co]
		di  _se[first_co]
					
		binscatter avg_max_package first_co if year=="2017-18", ///
		xtitle("Cutoff score") ytitle("Annual Salary Offer") lcolor("gs5") ///
		mcolor(gs6*.45) ylabel(,format(%12.0f)) ///
		graphregion(color(white)) ///
		text(5.75 80 "Coef. = 0.122" "(0.027)", place(se) just(right) size(small)) ///
		title ("Average offer (in hundred thousand Rupees)")
		graph export "${output}/figures/placement_cutoff_avg_polsc_pres.pdf", replace
					
		* highest package
		reg high_max_package first_co if year=="2017-18"
		di  _b[first_co]
		di  _se[first_co]
					
		binscatter high_max_package first_co if year=="2017-18" , ///
		xtitle("Cutoff score") ytitle("Annual Salary Offer") lcolor("gs5") ///
		mcolor(gs6*.45) ylabel(0(10)40 ,format(%12.0f)) yscale(range(0 40)) ///
		graphregion(color(white)) /// 
		text(37.5 77 "Coef. = 1.184" "(0.254)", place(se) just(right) size(small)) ///
		title ("Highest offer (in hundred thousand Rupees)")
		graph export "${output}/figures/placement_cutoff_high_polsc_pres.pdf", replace
					
					

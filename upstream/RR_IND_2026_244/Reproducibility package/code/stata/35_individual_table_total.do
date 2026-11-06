/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 42_individual_table_total.do

Individual Table Benchmark

this table is different from the IndividualTable_noc_sf because 
that one does not report coeff for the fixed variables and ses interactions
which I do here  

This dofile creates the table:
Trade-off between Route safety (SD) and College Quality: Mixed Logit Estimates
=========================================================================*/

	version 14

	/*
	 The individual table is divided to four parts.
	 
	   a1. coefficients: use 4X6 matrix
	   b. se: 4x6 matrix
	   c. summary: use 3X6 matrix
	   d. multiplier: use 1x6 matrix
	   e. MRS: use 9X6 matrix
	   
	*/

*** intialize the matrix
*local rtype "benchmark robust_major"
local grouplist "benchmark robust_major"
local controllist "noc sf"

** a. coefficients: use 8X6 matrix to store coefficients and standard errors
	foreach group of local grouplist{
		foreach control of local controllist{
			matrix coef_`group'_`control' = J(1,4,.)
			matrix colnames coef_`group'_`control' = "Route safety (SD)" "Cutoff score (pp)" "Daily travel time (minutes)" "Monthly travel cost ('000 INR)"
			matrix coleq coef_`group'_`control' = "\textit{Mean of random parameters}" "\textit{Mean of random parameters}" "\textit{Mean of random parameters}" "\textit{Mean of random parameters}"
			mat list coef_`group'_`control'
			
			
			matrix se_`group'_`control' = J(1,4,.)
			matrix colnames se_`group'_`control' = "Route safety (SD)" "Cutoff score (pp)" "Daily travel time (minutes)" "Monthly travel cost ('000 INR)"
			mat list se_`group'_`control'
		}
	}
	

	** b. controls
	local grouplist "benchmark robust_major"
	local controllist "noc sf"
	foreach group of local grouplist{
		foreach control of local controllist{
			matrix fxCoef`group'_`control' = J(1,8,.)
			matrix colnames fxCoef`group'_`control' = "College neighborhood safety" "Size of college" "Women's only college" "Public transport mode" "SES x Safety" "SES x Score" "SES x Time" "SES x Cost"
			mat list fxCoef`group'_`control'
			
			
			matrix fixedSe_`group'_`control' = J(1,8,.)
			matrix colnames fixedSe_`group'_`control' = "College neighborhood safety" "Size of college" "Women's only college" "Public transport mode" "SES x Safety" "SES x Score" "SES x Time" "SES x Cost"
			mat list fixedSe_`group'_`control'
		}
	}


	** c. summary: use 3X6 matrix

	*** intialize the matrix
	matrix summary = J(3,4,.)
	matrix rownames summary = "Number of students" "Observations" "Log-likelihood"
	matrix colnames summary = "(1)" "(2)"  "(1)" "(2)" 
	mat list summary

	** d. MRS: use 9X6 matrix

	*** intialize the matrix
	matrix mrs = J(9,4,.)
	matrix rownames mrs =  "(pp per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "(minutes per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "('000 INR per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile"
	matrix colnames mrs = "(1)" "(2)"  "(1)" "(2)" 
	matrix roweq mrs = "Mean MRS (Safety, Score)" "Mean MRS (Safety, Score)" "Mean MRS (Safety, Score)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Cost)" "Mean MRS (Safety, Cost)" "Mean MRS (Safety, Cost)"
	mat list mrs

	
			************
			* no control
			************
			local grouplist "benchmark robust_major"
			local colnumb = 1
			foreach group of local grouplist{
			
			** Import data
	import delimited "$mixed_logit/coefficients/estimates_all_`group'.csv", clear
	
	gen id = _n

	forvalues col =  `colnumb'/`colnumb'{
		forvalues i = 1/4{
		gen temp = beta if id == `i'
		sum temp
		matrix coef_`group'_noc[1,`i'] = r(mean)
		drop temp
		}
		
		forvalues i = 1/4{
		gen temp = beta_se if id == `i'
		sum temp
		matrix se_`group'_noc[1,`i'] = r(mean)
		drop temp
		}

		forvalues i = 1/2{
		gen temp = sample_details if id == `i'
		sum temp
		matrix summary[`i',`col'] = r(mean)
		drop temp
		}
		
		gen temp = sample_details if id == 3
		sum temp
		matrix summary[3,`col'] = -1*r(mean)
		drop temp	
		
		local matrix "mrs"
		foreach m of local matrix{
			gen temp = mrs_sq if id == 1
			sum temp
			matrix `m'[1,`col'] = r(mean)
			drop temp

			gen temp = mrs_sq if id == 3
			sum temp
			matrix `m'[2,`col'] = r(mean)
			drop temp

			gen temp = mrs_sq if id == 4
			sum temp
			matrix `m'[3,`col'] = r(mean)
			drop temp

			gen temp = mrs_st if id == 1
			sum temp
			matrix `m'[4,`col'] = r(mean)
			drop temp

			gen temp = mrs_st if id == 3
			sum temp
			matrix `m'[5,`col'] = r(mean)
			drop temp

			gen temp = mrs_st if id == 4
			sum temp
			matrix `m'[6,`col'] = r(mean)
			drop temp

			gen temp = mrs_sc if id == 1
			sum temp
			matrix `m'[7,`col'] = r(mean)
			drop temp

			gen temp = mrs_sc if id == 3
			sum temp
			matrix `m'[8,`col'] = r(mean)
			drop temp

			gen temp = mrs_sc if id == 4
			sum temp
			matrix `m'[9,`col'] = r(mean)
			drop temp
		
		}
		
	}

			local colnumb = `colnumb' + 2
		
}


			***************************
			* ses+fixed Female male and all
			***************************
			local colnumb = 2
			local grouplist "benchmark robust_major"

			foreach group of local grouplist{
		
			** import data
			import delimited "$mixed_logit/coefficients/estimates_all_`group'_ses_fixed.csv", clear
			
	gen id = _n
	
	forvalues col = `colnumb'/`colnumb'{
		forvalues i = 1/4{
		gen temp = beta if id == `i'
		sum temp
		matrix coef_`group'_sf[1,`i'] = r(mean)
		drop temp
		}
		
		forvalues i = 1/4{
		gen temp = beta_se if id == `i'
		sum temp
		matrix se_`group'_sf[1,`i'] = r(mean)
		drop temp
		}
		
		
		forvalues i = 5/12{
			gen temp = beta if id == `i'
			sum temp
			matrix fxCoef`group'_sf[1,`i'- 4] = r(mean)
			drop temp
		}
		
		forvalues i = 5/12{
			gen temp = beta_se if id == `i'
			sum temp
			matrix fixedSe_`group'_sf[1,`i'- 4] = r(mean)
			drop temp
		}
		

		forvalues i = 1/2{
		gen temp = sample_details if id == `i'
		sum temp
		matrix summary[`i',`col'] = r(mean)
		drop temp
		}
		
		gen temp = sample_details if id == 3
		sum temp
		matrix summary[3,`col'] = -1*r(mean)
		drop temp


		local matrix "mrs"
		foreach m of local matrix{
			gen temp = mrs_sq if id == 1
			sum temp
			matrix `m'[1,`col'] = r(mean)
			drop temp

			gen temp = mrs_sq if id == 3
			sum temp
			matrix `m'[2,`col'] = r(mean)
			drop temp

			gen temp = mrs_sq if id == 4
			sum temp
			matrix `m'[3,`col'] = r(mean)
			drop temp

			gen temp = mrs_st if id == 1
			sum temp
			matrix `m'[4,`col'] = r(mean)
			drop temp

			gen temp = mrs_st if id == 3
			sum temp
			matrix `m'[5,`col'] = r(mean)
			drop temp

			gen temp = mrs_st if id == 4
			sum temp
			matrix `m'[6,`col'] = r(mean)
			drop temp

			gen temp = mrs_sc if id == 1
			sum temp
			matrix `m'[7,`col'] = r(mean)
			drop temp

			gen temp = mrs_sc if id == 3
			sum temp
			matrix `m'[8,`col'] = r(mean)
			drop temp

			gen temp = mrs_sc if id == 4
			sum temp
			matrix `m'[9,`col'] = r(mean)
			drop temp
		
		}
		
	}

			local colnumb = `colnumb' + 2
		
}


	
** estadd all matrix
local grouplist "benchmark robust_major"
local controllist "noc sf"
foreach group of local grouplist{
	foreach control of local controllist{
		estadd matrix coef_`group'_`control', replace
		estadd matrix se_`group'_`control', replace
		estadd matrix fxCoef`group'_sf, replace
		estadd matrix fixedSe_`group'_sf, replace
	}
}
			

** output table
esttab using "${output}/tables/IndividualTable_total.tex", cells("coef_benchmark_noc(fmt(3)) coef_benchmark_sf(fmt(3)) coef_robust_major_noc(fmt(3)) coef_robust_major_sf(fmt(3))" "se_benchmark_noc(par fmt(3)) se_benchmark_sf(par fmt(3)) se_robust_major_noc(par fmt(3)) se_robust_major_sf(par fmt(3))") ///
		noobs nomtitle nonumber collabels("(1)" "(2)" "(3)" "(4)") ///
		title("Table 1.1: Individual Table, benchmark") ///
		prehead("\begin{tabular}{l*{5}{c}} \hline\hline" ///
				"& \multicolumn{2}{c}{Benchmark} & \multicolumn{2}{c}{Major X College} \\" /// 
"\cmidrule(l){2-3} \cmidrule(l){4-5} ") ///
				fragment replace
				

esttab using "${output}/tables/IndividualTable_total.tex", cells("fxCoefbenchmark_noc(fmt(3)) fxCoefbenchmark_sf(fmt(3)) fxCoefrobust_major_noc(fmt(3)) fxCoefrobust_major_sf(fmt(3))" "fixedSe_benchmark_noc(par fmt(3)) fixedSe_benchmark_sf(par fmt(3)) fixedSe_robust_major_noc(par fmt(3)) fixedSe_robust_major_sf(par fmt(3))") ///	
		nolines noobs nonumber nomtitle collabels(none) ///
		posthead("\textit{Fixed parameters}& & & & \\") ///
		fragment append	   
	
esttab matrix(summary, fmt(%10.0fc)) using "${output}/tables/IndividualTable_total.tex", ///
	  nolines noobs nomtitle nonumber collabels(none) ///
	   fragment append
	   
esttab matrix(mrs, fmt(3)) using "${output}/tables/IndividualTable_total.tex", ///
	   nolines noobs nomtitle collabels(none) nonumber ///
	   fragment append ///
	   postfoot("\hline" "\end{tabular}")

*}
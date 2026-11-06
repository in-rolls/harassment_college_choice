/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 41_individual_table_benchmark_coed_only.do
*
 this table is different from the IndividualTable_noc_sf because 
 that one does not report coeff for the fixed variables and ses interactions
 which I do here

This dofile creates the table:
Trade-off between Route Safety and College Quality: Mixed Logit Estimates

=========================================================================*/
* set version
 version 14


/*
 The individual table is divided to four parts.
 
   a1. coefficients: use 4x6 matrix
   a2. se: 4x6 matrix
   b. controls: use 8x6 matrix
   c. summary: use 3X6 matrix
   d. MRS: use 9X6 matrix
   
*/		

*** intialize the matrix
local grouplist "female male all"

foreach group of local grouplist{
*** intialize the matrix
matrix coef_`group' = J(1,4,.)
matrix colnames coef_`group' = "Route safety (SD)" "Cutoff score (pp)" "Daily travel time (minutes)" "Monthly travel cost ('000 INR)"
matrix coleq coef_`group' = "\textit{Mean of random parameters}" "\textit{Mean of random parameters}" "\textit{Mean of random parameters}" "\textit{Mean of random parameters}"
mat list coef_`group'

*** standard errors

matrix se_`group' = J(1,4,.)
matrix colnames se_`group' = "Route safety (SD)" "Cutoff score (pp)" "Daily travel time (minutes)" "Monthly travel cost ('000 INR)"
mat list se_`group'
}


** b. summary: use 3X9 matrix

*** intialize the matrix
matrix summary = J(3,3,.)
matrix rownames summary = "Number of students" "Observations" "Log-likelihood"
matrix colnames summary = "(1)" "(2)"  "(3)" 
mat list summary

** d. MRS: use 9X3 matrix
*** intialize the matrix
matrix mrs = J(9,3,.)
matrix rownames mrs =  "(pp per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "(minutes per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "('000 INR per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile"
matrix colnames mrs = "(1)" "(2)"  "(3)" 
matrix roweq mrs = "Mean MRS (Safety, Score)" "Mean MRS (Safety, Score)" "Mean MRS (Safety, Score)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Cost)" "Mean MRS (Safety, Cost)" "Mean MRS (Safety, Cost)"
mat list mrs

	
			************
			* no control
			************
			local grouplist "female male all"
			local colnumb = 1
			foreach group of local grouplist{
			
			** Import data
	if "`group'" == "female" | "`group'" == "all" {
	import delimited "$mixed_logit/coefficients/estimates_`group'_robust_coed_only.csv", clear
	}
	
	if "`group'" == "male" {
	import delimited "$mixed_logit/coefficients/estimates_`group'_benchmark.csv", clear
	}
	
gen id = _n

forvalues col = `colnumb'/`colnumb' {
	forvalues i = 1/4{
	gen temp = beta if id == `i'
	sum temp
	matrix coef_`group'[1,`i'] = r(mean)
	drop temp
	}

	forvalues i = 1/4{
	gen temp = beta_se if id == `i'
	sum temp
	matrix se_`group'[1,`i'] = r(mean)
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

			local colnumb = `colnumb' + 1
		
}

** estadd all matrix
local grouplist "female male all"
foreach group of local grouplist{
		estadd matrix coef_`group', replace
		estadd matrix se_`group', replace
}

				

** output table
esttab using "${output}/tables/IndividualTablebenchmark_coed_only.tex", cells("coef_female(fmt(3)) coef_male(fmt(3)) coef_all(fmt(3))" "se_female(par fmt(3)) se_male(par fmt(3)) se_all(par fmt(3))") ///
		noobs nomtitle nonumber collabels("(1)" "(2)" "(3)") ///
		title("Table 1.1: Individual Table, benchmark") ///
		prehead("\begin{tabular}{l*{4}{c}} \hline\hline" ///
				"& \multicolumn{1}{c}{Female} & \multicolumn{1}{c}{Male} & \multicolumn{1}{c}{Total}\\" /// 
"\cmidrule(l){2-4}") ///
				fragment replace
				  
	
esttab matrix(summary, fmt(%10.0fc)) using "${output}/tables/IndividualTablebenchmark_coed_only.tex", ///
	  nolines noobs nomtitle nonumber collabels(none) ///
	   fragment append
	   
esttab matrix(mrs, fmt(3)) using "${output}/tables/IndividualTablebenchmark_coed_only.tex", ///
	   nolines noobs nomtitle collabels(none) nonumber ///
	   fragment append ///
	   postfoot("\hline" "\end{tabular}" ) 


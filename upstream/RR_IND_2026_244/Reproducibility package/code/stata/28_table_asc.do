/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 28_table_robustness_insamplecoll.do

Description: 
This dofile creates the table:
Limiting sample to the eight ever-chose colleges
=========================================================================*/

	version 14

	/*
	The individual table is divided to four parts.
 
	a. coefficients: use 4X3 matrix
	b. se: use 4X3 matrix
	c. summary: use 3X3 matrix
	d. multiplier: use 1x3 matrix
	e. MRS: use 9X3 matrix
   
	*/

** a. coefficients: use 4X9 matrix

local grouplist "female male"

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
matrix summary = J(3,2,.)
matrix rownames summary = "Number of students" "Observations" "Log-likelihood"
matrix colnames summary = "(1)" "(2)" 
mat list summary


** d. MRS: use 9X3 matrix
*** intialize the matrix
matrix mrs = J(9,2,.)
matrix rownames mrs =  "(pp per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "(minutes per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "('000 INR per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile"
matrix colnames mrs = "(1)" "(2)"  
matrix roweq mrs = "Mean MRS (Safety, Score)" "Mean MRS (Safety, Score)" "Mean MRS (Safety, Score)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Cost)" "Mean MRS (Safety, Cost)" "Mean MRS (Safety, Cost)"
mat list mrs


			local grouplist "female male"
			local colnumb = 1
			foreach group of local grouplist{
			
*** female, no control
import delimited "$mixed_logit/coefficients/estimates_`group'_asc.csv", clear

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
local grouplist "female male"
foreach group of local grouplist{
		estadd matrix coef_`group', replace
		estadd matrix se_`group', replace
}

*------ Output table -------*
*-Combine panels

* Coefficients
esttab using "${output}/tables/individual_table_asc.tex", ///
cells("coef_female(fmt(2)) coef_male(fmt(2))" "se_female(par fmt(2)) se_male(par fmt(2))") ///
		nomtitle noobs nonumber collabels("(1)" "(2)") ///
		title("Table: ") ///
		prehead("\begin{tabular}{l*{3}{c}} \hline\hline" ///
		"& \multicolumn{1}{c}{Female} & \multicolumn{1}{c}{Male} \\") ///
				fragment replace			

* Summary
esttab matrix(summary, fmt(%8.0fc)) using "${output}/tables/individual_table_asc.tex", ///
	   nomtitle nolines collabels(,none) ///
	   fragment append

* MRS
esttab matrix(mrs, fmt(2)) using "${output}/tables/individual_table_asc.tex", ///	
		fragment append ///
	    nolines noobs nomtitle collabels(none) nonumber  ///
	   postfoot("\hline \end{tabular}") 
	   
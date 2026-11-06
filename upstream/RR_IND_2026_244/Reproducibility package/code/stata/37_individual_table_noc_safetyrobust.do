/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 44_individual_table_noc_safetyrobust.do

This dofiles creates the individual tables for
Alternative Measures of Route Safety
=========================================================================*/

* set version
 version 14
local regression "benchmark grid500 grid1500"
local grouplist "female male"

			** a. coefficients:		
			*** intialize the matrix
foreach reg of local regression{
			foreach group of local grouplist{
					matrix coef_`reg'_`group'= J(1,4,.)
					matrix colnames coef_`reg'_`group'= "Route safety" "Cutoff score" "Daily travel time" "Monthly travel cost"
					mat list coef_`reg'_`group'
			
					matrix se_`reg'_`group'= J(1,4,.)
					matrix colnames se_`reg'_`group'= "Route safety" "Cutoff score" "Daily travel time" "Monthly travel cost"
					mat list se_`reg'_`group'
}
}
			** b. MRS: use 3x2 matrix

			*** intialize the matrix
			matrix mrs = J(12,6,.)
			matrix rownames mrs = "Median MRS (Safety, Score)" "Mean MRS (Safety, Score)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "Median MRS (Safety, Time)" "Mean MRS (Safety, Time)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "Median MRS (Safety, Cost)" "Mean MRS (Safety, Cost)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile"
			matrix colnames mrs = "(1)" "(2)" "(1)" "(2)" "(1)" "(2)" 
			mat list mrs
			
			** c. controls
			** d. summary: use 2x2 matrix
			*** intialize the matrix
			matrix summary = J(2,6,.)
			matrix rownames summary = "Number of students" "Observations" 
			matrix colnames summary = "(1)" "(2)" "(1)" "(2)" "(1)" "(2)"  
			mat list summary


local regression "benchmark grid500 grid1500"
local grouplist "female male"
			
			local colnumb = 1
foreach reg of local regression{
	foreach group of local grouplist{
		
			** import data
			
	if "`reg'" == "benchmark" {
			import delimited "$mixed_logit/coefficients/estimates_`group'_`reg'.csv", clear
			}
			
	else {
	import delimited "$mixed_logit/coefficients/estimates_`group'_robust_`reg'.csv", clear		
	}
			
			gen id = _n
			
			forvalues col = `colnumb'/`colnumb'{
				forvalues i = 1/4{
				gen temp = beta if id == `i'
				sum temp
				matrix coef_`reg'_`group'[1,`i'] = r(mean)
				drop temp
				}
	
				forvalues i = 1/4{
				gen temp = beta_se if id == `i'
				sum temp
				matrix se_`reg'_`group'[1,`i'] = r(mean)
				drop temp
				}

				forvalues i = 1/2{
					gen temp = sample_details if id == `i'
					sum temp
					matrix summary[`i',`col'] = r(mean)
					drop temp
				}

				local matrix "mrs"
				foreach m of local matrix{
					gen temp = mrs_sq if id == 2
					sum temp
					matrix `m'[1,`col'] = r(mean)
					drop temp
					
					gen temp = mrs_sq if id == 1
					sum temp
					matrix `m'[2,`col'] = r(mean)
					drop temp

					gen temp = mrs_sq if id == 3
					sum temp
					matrix `m'[3,`col'] = r(mean)
					drop temp

					gen temp = mrs_sq if id == 4
					sum temp
					matrix `m'[4,`col'] = r(mean)
					drop temp
					
					gen temp = mrs_st if id == 2
					sum temp
					matrix `m'[5,`col'] = r(mean)
					drop temp

					gen temp = mrs_st if id == 1
					sum temp
					matrix `m'[6,`col'] = r(mean)
					drop temp

					gen temp = mrs_st if id == 3
					sum temp
					matrix `m'[7,`col'] = r(mean)
					drop temp

					gen temp = mrs_st if id == 4
					sum temp
					matrix `m'[8,`col'] = r(mean)
					drop temp
					
					gen temp = mrs_sc if id == 2
					sum temp
					matrix `m'[9,`col'] = r(mean)
					drop temp

					gen temp = mrs_sc if id == 1
					sum temp
					matrix `m'[10,`col'] = r(mean)
					drop temp

					gen temp = mrs_sc if id == 3
					sum temp
					matrix `m'[11,`col'] = r(mean)
					drop temp

					gen temp = mrs_sc if id == 4
					sum temp
					matrix `m'[12,`col'] = r(mean)
					drop temp
		
				}
			}
				
			local colnumb = `colnumb' + 1
			
}
}


** estadd all matrix
local regression "benchmark grid500 grid1500"
foreach reg of local regression{
local grouplist "female male"
foreach group of local grouplist{
		estadd matrix coef_`reg'_`group', replace
		estadd matrix se_`reg'_`group', replace
}
}

** output table
esttab using "${output}/tables/table_robustness_grid_edit_noci.tex", cells("coef_benchmark_female(fmt(3)) coef_benchmark_male(fmt(3)) coef_grid500_female(fmt(3)) coef_grid500_male(fmt(3)) coef_grid1500_female(fmt(3)) coef_grid1500_male(fmt(3))" "se_benchmark_female(par fmt(3)) se_benchmark_male(par fmt(3)) se_grid500_female(par fmt(3)) se_grid500_male(par fmt(3)) se_grid1500_female(par fmt(3)) se_grid1500_male(par fmt(3))") ///
		noobs nomtitle nonumber collabels("(1)" "(2)" "(3)" "(4)" "(5)" "(6)" ) ///
		title("Table 1.1: Individual Table, `estimation'") ///
		prehead("\begin{tabular}{l*{7}{c}} \hline\hline" ///
				"& Female & Male & Female & Male & Female & Male \\" /// 
				"& \multicolumn{2}{c}{Benchmark} & \multicolumn{2}{c}{500m} & \multicolumn{2}{c}{1500m} \\" ///
				"\cmidrule(l){2-3} \cmidrule(l){4-5} \cmidrule(l){6-7}") ///
				fragment replace

esttab matrix(mrs, fmt(3)) using "${output}/tables/table_robustness_grid_edit_noci.tex", ///
	   fragment append ///
	   nolines noobs nomtitle nonumber collabels(none) 
	   
esttab matrix(summary, fmt(%8.0fc)) using "${output}/tables/table_robustness_grid_edit_noci.tex", ///
	   fragment append ///
	   nolines noobs nomtitle collabels(none) nonumber ///
	    postfoot("\hline" "\end{tabular}")
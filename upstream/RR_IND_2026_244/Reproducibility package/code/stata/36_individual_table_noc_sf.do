/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 43_individual_table_noc_sf.do

Individual Table
This dofile creates the different distribution tables:
Conditional logit, triangular, restricted triangular, normal and lognormal
=========================================================================*/

	version 14

local estimationlist "conditional_logit triangular rest_triangular normal lognormal"
foreach estimation of local estimationlist{
	
			** a. coefficients:		
			*** intialize the matrix
			local grouplist "female male"
			local controllist "noc" // noc is no controls and sf is ses + fixed coeff
			foreach group of local grouplist{
				foreach control of local controllist{
					matrix coef_`group'_`control' = J(1,4,.)
					matrix colnames coef_`group'_`control' = "Route safety" "Cutoff score" "Daily travel time" "Monthly travel cost"
					matrix coleq coef_`group'_`control' = "\textit{Random coefficients}" "\textit{Random coefficients}" "\textit{Random coefficients}" "\textit{Random coefficients}"
					mat list coef_`group'_`control'
		
		
					matrix se_`group'_`control' = J(1,4,.)
					matrix colnames se_`group'_`control' = "Route safety" "Cutoff score" "Daily travel time" "Monthly travel cost"
					mat list se_`group'_`control'
	}
}

			** b. controls
			** c. summary: use 3X9 matrix
			*** intialize the matrix
			matrix summary = J(3,2,.)
			matrix rownames summary = "Number of students" "Observations" "Log-likelihood"
			matrix colnames summary = "(1)" "(2)" 
			mat list summary
			

			** d. MRS: use 9X9 matrix

			*** intialize the matrix
			matrix mrs = J(9,2,.)
			matrix rownames mrs = "(pp per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "(minutes per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "('000 INR per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile"
			matrix colnames mrs = "(1)" "(2)" 
			matrix roweq mrs = "Mean MRS (Safety, Score)" "Mean MRS (Safety, Score)" "Mean MRS (Safety, Score)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Cost)" "Mean MRS (Safety, Cost)" "Mean MRS (Safety, Cost)"
			mat list mrs
			
			
			************
			* no control
			************
			local grouplist "female male"
			local colnumb = 1
			foreach group of local grouplist{
		
			** import data
			import delimited "$mixed_logit/coefficients/estimates_`group'_`estimation'.csv", clear	
			
			gen id = _n
			
			forvalues col = `colnumb'/`colnumb'{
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

				forvalues i = 1/3{
					gen temp = sample_details if id == `i'
					sum temp
					matrix summary[`i',`col'] = r(mean)
					drop temp
				}
				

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
local controllist "noc"
foreach group of local grouplist{
	foreach control of local controllist{
		estadd matrix coef_`group'_`control', replace
		estadd matrix se_`group'_`control', replace
	}
}

** output table
esttab using "${output}/tables/IndividualTable_`estimation'_noc_sf.tex", cells("coef_female_noc(fmt(3)) coef_male_noc(fmt(3)) " "se_female_noc(par fmt(3)) se_male_noc(par fmt(3))") ///
		noobs nomtitle nonumber collabels("(1)" "(2)") ///
		title("Table 1.1: Individual Table, `estimation'") ///
		prehead("\begin{tabular}{l*{3}{c}} \hline\hline" ///
				"& Female & Male \\" /// 
				"\cmidrule(l){2-3} ") ///
				fragment replace
		
esttab matrix(summary, fmt(%10.0fc)) using "${output}/tables/IndividualTable_`estimation'_noc_sf.tex", ///
	   nomtitle collabels(none) nolines nonumber ///
	   fragment append
	   
esttab matrix(mrs, fmt(3)) using "${output}/tables/IndividualTable_`estimation'_noc_sf.tex", ///
	   nolines nomtitle collabels(none) nonumber ///
	   fragment append	   ///   
	   postfoot("\hline" "\end{tabular}") 		
	   
}
		
		
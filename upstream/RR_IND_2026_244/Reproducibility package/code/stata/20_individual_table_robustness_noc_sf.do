/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 27_individual_table_robustness_noc_sf.do

Individual Table robustness with major x college
this table is different from the IndividualTable_noc_sf because 
that one does not report coeff for the fixed variables and ses interactions
which I do here
=========================================================================*/

	version 14
	cd "$safetyfirst"

	/*
	 The individual table is divided to four parts.
	 
	   a. coefficients: use 4X6 matrix
	   b. se: 4x6 matrix
	   c. summary: use 3X6 matrix
	   d. multiplier: use 1x6 matrix
	   e. MRS: use 9X6 matrix
	   
	*/

*** intialize the matrix
local rtype "robust_major"
local grouplist "female male"
local controllist "noc sf"
foreach reg of local rtype{
	** a. coefficients: use 4X9 matrix
	
		*** intialize the matrix
	foreach group of local grouplist {
		foreach control of local controllist {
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
	local grouplist "female male"
	local controllist "noc sf"
	foreach group of local grouplist{
		foreach control of local controllist{
			matrix fixedCoef_`group'_`control' = J(1,8,.)
			matrix colnames fixedCoef_`group'_`control' = "College neighborhood safety" "Size of college" "Women's only college" "Public transport mode" "SES x Safety" "SES x Score" "SES x Time" "SES x Cost"
			mat list fixedCoef_`group'_`control'
			
			
			matrix fixedSe_`group'_`control' = J(1,8,.)
			matrix colnames fixedSe_`group'_`control' = "College neighborhood safety" "Size of college" "Women's only college" "Public transport mode" "SES x Safety" "SES x Score" "SES x Time" "SES x Cost"
			mat list fixedSe_`group'_`control'
		}
	}


	** c. summary: use 3X6 matrix

	*** intialize the matrix
	matrix summary = J(3,4,.)
	matrix rownames summary = "Number of students" "Observations" "Log-likelihood"
	matrix colnames summary = "(1)" "(2)" "(1)" "(2)" 
	mat list summary

	** d. MRS: use 9X6 matrix

	*** intialize the matrix
	matrix mrs = J(9,4,.)
	matrix rownames mrs =  "(pp per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "(minutes per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile" "('000 INR per SD of safety)" "\hspace{3mm}2.5 percentile" "\hspace{3mm}97.5 percentile"
	matrix colnames mrs = "(1)" "(2)" "(1)" "(2)" 
	matrix roweq mrs = "Mean MRS (Safety, Score)" "Mean MRS (Safety, Score)" "Mean MRS (Safety, Score)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Time)" "Mean MRS (Safety, Cost)" "Mean MRS (Safety, Cost)" "Mean MRS (Safety, Cost)"
	mat list mrs

	
	
			************
			* no control
			************
			local grouplist "female male"
			local colnumb = 1
			foreach group of local grouplist{
		
		
			** import data
			import delimited "$mixed_logit/coefficients/estimates_`group'_`reg'.csv", clear
			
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


			**************************
			*ses+fixed female male and all
			**************************
			local colnumb = 2
			local grouplist "female male"
			foreach group of local grouplist{
			
			
			** import data
			import delimited "$mixed_logit/coefficients/estimates_`group'_`reg'_ses_fixed.csv", clear
		
			if "`group'" == "male" {
			
			gen id = _n				
			preserve
			keep if id>6
			drop id
			tempfile prim
			save `prim'
			restore

			keep if id <= 6
			set obs 7
			drop id

			append using `prim'
			}	
		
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
				matrix fixedCoef_`group'_sf[1,`i'- 4] = r(mean)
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
local grouplist "female male"
local controllist "noc sf"
foreach group of local grouplist{
	foreach control of local controllist{
		estadd matrix coef_`group'_`control', replace
		estadd matrix se_`group'_`control', replace
		estadd matrix fixedCoef_`group'_sf, replace
		estadd matrix fixedSe_`group'_sf, replace
	}
}
				

** output table
esttab using "${output}/tables/IndividualTable`reg'_noc_sf.tex", cells("coef_female_noc(fmt(2)) coef_female_sf(fmt(2)) coef_male_noc(fmt(2)) coef_male_sf(fmt(2))" "se_female_noc(par fmt(2)) se_female_sf(par fmt(2)) se_male_noc(par fmt(2)) se_male_sf(par fmt(2))") ///
		noobs nomtitle nonumber collabels("(1)" "(2)" "(3)" "(4)") ///
		title("Table 1.1: Individual Table, robustness") ///
		prehead("\begin{tabular}{l*{5}{c}} \hline\hline" ///
				"& \multicolumn{2}{c}{Female} & \multicolumn{2}{c}{Male}\\" /// 
"\cmidrule(l){2-3} \cmidrule(l){4-5}") ///
				fragment replace
				

esttab using "${output}/tables/IndividualTable`reg'_noc_sf.tex", cells("fixedCoef_female_noc(fmt(2)) fixedCoef_female_sf(fmt(2)) fixedCoef_male_noc(fmt(2)) fixedCoef_male_sf(fmt(2))" "fixedSe_female_noc(par fmt(2)) fixedSe_female_sf(par fmt(2)) fixedSe_male_noc(par fmt(2)) fixedSe_male_sf(par fmt(2))") ///	
		nolines noobs  nonumber nomtitle collabels(none) ///
		posthead("\textit{Fixed parameters}& & & & \\") ///
		fragment append   
	
esttab matrix(summary, fmt(%10.0fc)) using "${output}/tables/IndividualTable`reg'_noc_sf.tex", ///
	   nolines noobs nomtitle nonumber collabels(none) ///
	   fragment append
	   
esttab matrix(mrs, fmt(2)) using "${output}/tables/IndividualTable`reg'_noc_sf.tex", ///
	   nolines noobs nomtitle collabels(none) nonumber ///	   
	   fragment append  ///
	   postfoot("\hline" "\end{tabular}") 
}
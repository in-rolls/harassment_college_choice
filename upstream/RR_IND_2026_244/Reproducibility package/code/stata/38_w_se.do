/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Description:
=========================================================================*/

* Initialize the matrix
local rtype "benchmark benchmark_ses robust_major robust_major_ses"
local grouplist "female male all"

foreach reg of local rtype{
foreach group of local grouplist{
	
	
foreach group of local grouplist{
* Create matrix for w and w_se
	matrix w_`group'_`reg' = J(1,2,.)
	matrix colnames w_`group'_`reg' = "Route safety (SD)" "Cutoff score (pp)"
	matrix se_`group'_`reg' = J(1,2,.)
	matrix colnames se_`group'_`reg' = "Route safety (SD)" "Cutoff score (pp)"
}

* Import mixed-logit results
foreach group of local grouplist{
	
	if "`reg'" == "benchmark_ses" |  "`reg'" == "robust_major_ses" {

	*import delimited "$mixed_logit/coefficients/estimates_`group'_`reg'.csv", clear
	import delimited "$mixed_logit/coefficients/estimates_`group'_`reg'_fixed.csv", clear
	
	destring w_se, replace ignore(i +)
	}
	
	else {
	import delimited "$mixed_logit/coefficients/estimates_`group'_`reg'.csv", clear
	}
			
	
* Fill matrix
	gen id = _n
	
		forvalues i = 1/2{
		gen temp = w if id == `i'
		sum temp
		matrix w_`group'_`reg'[1,`i'] = r(mean)
		drop temp
		}
		
		forvalues i = 1/2{
		gen temp = w_se if id == `i'
		sum temp
		matrix se_`group'_`reg'[1,`i'] = r(mean)
		drop temp
		}
	}	
	
	}
}

* Initialize the matrix
local rtype "asc robust_grid500 robust_grid1500"
local grouplist "female male"

foreach reg of local rtype{
foreach group of local grouplist{

foreach group of local grouplist{
* Create matrix for w and w_se
	matrix w_`group'_`reg' = J(1,2,.)
	matrix colnames w_`group'_`reg' = "Route safety (SD)" "Cutoff score (pp)"
	matrix se_`group'_`reg' = J(1,2,.)
	matrix colnames se_`group'_`reg' = "Route safety (SD)" "Cutoff score (pp)"
}

* Import mixed-logit results
foreach group of local grouplist{
	
	import delimited "$mixed_logit/coefficients/estimates_`group'_`reg'.csv", clear
			
	
* Fill matrix
	gen id = _n
	
		forvalues i = 1/2{
		gen temp = w if id == `i'
		sum temp
		matrix w_`group'_`reg'[1,`i'] = r(mean)
		drop temp
		}
		
		forvalues i = 1/2{
		gen temp = w_se if id == `i'
		sum temp
		matrix se_`group'_`reg'[1,`i'] = r(mean)
		drop temp
		}
	}	
}
	}

	* Initialize the matrix
local rtype "robust_coed_only"
local grouplist "female all"

foreach reg of local rtype{	
foreach group of local grouplist{
	
	foreach group of local grouplist{	
	* Create matrix for w and w_se
	matrix w_`group'_`reg' = J(1,2,.)
	matrix colnames w_`group'_`reg' = "Route safety (SD)" "Cutoff score (pp)"
	matrix se_`group'_`reg' = J(1,2,.)
	matrix colnames se_`group'_`reg' = "Route safety (SD)" "Cutoff score (pp)"
	}
	
* Import mixed-logit results
local grouplist "female all"
foreach group of local grouplist{
	
	import delimited "$mixed_logit/coefficients/estimates_`group'_`reg'.csv", clear
			
	
* Fill matrix
	gen id = _n
	
		forvalues i = 1/2{
		gen temp = w if id == `i'
		sum temp
		matrix w_`group'_`reg'[1,`i'] = r(mean)
		drop temp
		}
		
		forvalues i = 1/2{
		gen temp = w_se if id == `i'
		sum temp
		matrix se_`group'_`reg'[1,`i'] = r(mean)
		drop temp
		}
	}	
}
	}


	
* estadd matrices
	matrix w = w_female_benchmark, w_female_benchmark_ses, w_male_benchmark, w_male_benchmark_ses, w_female_robust_major, w_female_robust_major_ses, w_male_robust_major, w_male_robust_major_ses, w_female_asc, w_male_asc
	matrix w2= w_all_benchmark, w_all_benchmark_ses, w_all_robust_major, w_all_robust_major_ses, w_female_robust_coed_only, w_all_robust_coed_only,  w_female_robust_grid500, w_male_robust_grid500, w_female_robust_grid1500, w_male_robust_grid1500
	matrix w_se = se_female_benchmark, se_female_benchmark_ses, se_male_benchmark, se_male_benchmark_ses, se_female_robust_major, se_female_robust_major_ses, se_male_robust_major, se_male_robust_major_ses, se_female_asc, se_male_asc
	matrix w_se2= se_all_benchmark, se_all_benchmark_ses, se_all_robust_major, se_all_robust_major_ses, se_female_robust_coed_only, se_all_robust_coed_only, se_female_robust_grid500, se_male_robust_grid500, se_female_robust_grid1500, se_male_robust_grid1500
	estadd matrix w, replace
	estadd matrix w_se, replace		
	estadd matrix w2, replace
	estadd matrix w_se2, replace		
	
	

** output table
esttab using "${output}/tables/w_regressions.tex", cells("w(fmt(2))" "w_se(par fmt(2))") ///
		noobs nomtitle nonumber  collabels(,none) ///
		title("") ///
		prehead("\begin{tabular}{l*{2}{c}} \hline\hline" ///
				"Random Parameters & S \\") ///
		fragment replace ///
		postfoot("\hline" "\end{tabular}")
		
esttab using "${output}/tables/w_regressions2.tex", cells("w2(fmt(2))" "w_se2(par fmt(2))") ///
		noobs nomtitle nonumber  collabels(,none) ///
		title("") ///
		prehead("\begin{tabular}{l*{2}{c}} \hline\hline" ///
				"Random Parameters & S \\") ///
		fragment replace ///
		postfoot("\hline" "\end{tabular}")

				



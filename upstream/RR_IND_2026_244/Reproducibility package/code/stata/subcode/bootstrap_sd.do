*This dofile creates the bootstrap SD for benchmark estimates

****************** 

local grouplist "female male"

foreach group of local grouplist{
	
	forval num=1/100 {
		import delimited "${mixed_logit}/bootstrap/estimates_`group'_`num'.csv", clear

	* Keep variables of interest
	preserve 
	keep beta
	xpose , clear
	rename (v1 v2 v3 v4)(Route Cutoff Time Cost)
	gen id=1
	tempfile beta
	save `beta'
	restore
	
	keep mrs*
	keep if _n==1
	gen id=1
	merge 1:1 id using `beta'

	drop id _merge
	tempfile `group'_`num'
	save ``group'_`num''
	
	}

	
	use ``group'_1', clear
	forval i =2/100 {
		append using ``group'_`i''
	}
	
	local varlist Route Cutoff Time Cost 
	
	foreach var of local varlist {
		sum `var' 
		matrix `group'_`var' = r(sd)
	}
	
}

matrix female = female_Route\female_Cutoff\female_Time\female_Cost
matrix male = male_Route\male_Cutoff\male_Time\male_Cost


matlist female
matlist male

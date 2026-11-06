*This dofile creates the bootstrap SD for benchmark estimates

****************** 

local grouplist "female male" // all

forval v= 3/4 {
foreach group of local grouplist{
	
	forval num=1/100 {
		import delimited "${mixed_logit}/bootstrap/results/estimates_`group'_`num'.csv", clear
	
	* CI for coefficients
	keep beta
	xpose , clear
	rename (v1 v2 v3 v4)(Route Cutoff Time Cost)
	tempfile `v'`group'_`num'
	save ``v'`group'_`num''	
	}

	use ``v'`group'_1', clear
	forval i =2/100 {
		append using ``v'`group'_`i''
	}
	
	local varlist Route Cutoff Time Cost 
	
	foreach var of local varlist {
		_pctile `var', percentiles(2.5 97.5)
		if "`group'" == "female" {
		matrix lf`v'_`var' = r(r1)
		matrix uf`v'_`var' = r(r2)
		}
		else {
		matrix lm`v'_`var' = r(r1)
		matrix um`v'_`var' = r(r2)	
		}
	}
	
}
}

matrix fem_l = lf3_Route\lf3_Cutoff\lf3_Time\lf3_Cost
matrix fem_u = uf4_Route\uf4_Cutoff\uf4_Time\uf4_Cost
matrix fem_CI = fem_l,fem_u
mat rownames fem_CI = "Route" "Cutoff" "Time" "Cost"
mat colnames fem_CI = "2.5%" "97.5%" 
mat l fem_CI, format(%10.3f)

matrix male_l = lm3_Route\lm3_Cutoff\lm3_Time\lm3_Cost
matrix male_u = um4_Route\um4_Cutoff\um4_Time\um4_Cost
matrix male_CI = male_l,male_u
mat rownames male_CI = "Route" "Cutoff" "Time" "Cost"
mat colnames male_CI = "2.5%" "97.5%" 
mat l male_CI, format(%10.3f)

*matlist all
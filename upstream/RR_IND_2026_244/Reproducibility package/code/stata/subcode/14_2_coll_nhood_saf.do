/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 14_2_coll_nhood_saf.do

* neghborhood level safety using pca_safres
* uses data (.csv) created in college_buffer.py 
=========================================================================*/


clear
insheet using "${data}/raw/coll_withsafety.csv", comma

keep collegecod mean_safet

rename collegecod A1_co
rename mean_safet coll_nhood_safety
gen catch_A1_co = A1_co //  to be used to merge the coll safety for balanced spread/design analysis

su coll_nhood_safety
replace coll_nhood_safety = (coll_nhood_safety - `r(mean)')/ `r(sd)'
lab var coll_nhood_safety "college's nhood safety - standardized"

save "${data}/coded/coll_nhood_safety.dta", replace

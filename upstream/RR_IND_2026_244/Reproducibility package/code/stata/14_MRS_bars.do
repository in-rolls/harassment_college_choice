/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 21_MRS_bars.do

* This dofile creates the Alternative Measures of Route Safety graph
=========================================================================*/

* set version
 version 14

* Create individual tables
local estimationlist ""arr_rate3" "usage6" "psm_min" "psm_modal" "light" "open" "visibility" "crowd" "security" "path" "excl_transport" "gender_usa"  "excl_feeling""

foreach estimation of local estimationlist{

local grouplist "female male" 

foreach group of local grouplist{
		
import delimited "$mixed_logit/coefficients/estimates_`group'_robust_`estimation'.csv", clear

drop if _n == 2
keep mrs* 

xpose, varname clear

	foreach var of varlist v1 v2 v3 {
		rename `var' `var'_`group'
	}

tempfile `group'
save ``group'', replace
}

use `female', clear
merge 1:1 _varname using `male'

gen safety = "`estimation'"

tempfile `estimation'
save ``estimation'', replace
}

use `arr_rate3', clear
append using `usage6' `psm_min' `psm_modal' `light' `open' `visibility' `crowd' `security' `path' `excl_transport' `gender_usa'  `excl_feeling'

gen safety_1 = 1 if safety == "arr_rate3"
replace safety_1 = 2.5 if safety == "usage6"
replace safety_1 = 4 if safety == "psm_min"
replace safety_1 = 5.5 if safety == "psm_modal"
replace safety_1 = 7 if safety == "light"
replace safety_1 = 8.5 if safety == "open"
replace safety_1 = 10 if safety == "visibility"
replace safety_1 = 11.5 if safety == "crowd"
replace safety_1 = 13 if safety == "security"
replace safety_1 = 14.5 if safety == "path"
replace safety_1 = 16 if safety == "excl_transport"
replace safety_1 = 17.5 if safety == "gender_usa"
replace safety_1 = 19 if safety == "excl_feeling"

gen safety_2 = safety_1-0.5

* MRS (safety,score)
twoway (bar v1_female safety_2 if _varname== "mrs_sq", barwidth(0.5) bcolor("204 51 51"))(rcap v3_female v2_female safety_2 if _varname== "mrs_sq", color("251 162 127"))(bar v1_male safety_1 if _varname== "mrs_sq", bcolor("51 65 255") barwidth(0.5)) (rcap v3_male v2_male safety_1 if _varname== "mrs_sq", color("0 191 255")), ///
legend(off) ///
ytitle("MRS (Safety, Score)") ylabel(-100(25)75,nogrid angle(vertical)) ///
xlabel(1 "(1) Arrival rate" 2.5 "(2) Mode usage" 4 "(3) Minimum safety" 5.5 "(4) Modal safety" 7 "(5) Light" 8.5 "(6) Openess" 10 "(7) Visibility" 11.5 "(8) Crowd" 13 "(9) Security" 14.5 "(10) Walk path" 16 "(11) Public transport" 17.5 "(12) Gender usage" 19 "(13) Feeling", nogrid labgap(3) angle(40) labsize(medsmall) noticks) ///
graphregion(color(white)) bgcolor(white) 
graph export "${output}/figures/mrs_sq_bars.pdf", replace

* MRS (safety,time)
twoway (bar v1_female safety_2 if _varname== "mrs_st", barwidth(0.5) bcolor("204 51 51"))(rcap v3_female v2_female safety_2 if _varname== "mrs_st", color("251 162 127"))(bar v1_male safety_1 if _varname== "mrs_st", bcolor("51 65 255") barwidth(0.5)) (rcap v3_male v2_male safety_1 if _varname== "mrs_st", color("0 191 255")), ///
legend(off) ///
ytitle("MRS (Safety, Time)") ylabel(0(25)100,nogrid angle(vertical)) ///
xlabel(1 "(1) Arrival rate" 2.5 "(2) Mode usage" 4 "(3) Minimum safety" 5.5 "(4) Modal safety" 7 "(5) Light" 8.5 "(6) Openess" 10 "(7) Visibility" 11.5 "(8) Crowd" 13 "(9) Security" 14.5 "(10) Walk path" 16 "(11) Public transport" 17.5 "(12) Gender usage" 19 "(13) Feeling", nogrid labgap(3) angle(40) labsize(medsmall) noticks) ///
graphregion(color(white)) bgcolor(white) 
graph export "${output}/figures/mrs_st_bars.pdf", replace

* MRS (safety,cost)
twoway (bar v1_female safety_2 if _varname== "mrs_sc", barwidth(0.5) bcolor("204 51 51"))(rcap v3_female v2_female safety_2 if _varname== "mrs_sc", color("251 162 127"))(bar v1_male safety_1 if _varname== "mrs_sc", bcolor("51 65 255") barwidth(0.5)) (rcap v3_male v2_male safety_1 if _varname== "mrs_sc", color("0 191 255")), ///
legend(row(1) order(1 "Female" 3 "Male") position(6) size(medlarge)) ///
ytitle("MRS (Safety, Cost)") ylabel(,nogrid angle(vertical)) ///
xlabel(1 "(1) Arrival rate" 2.5 "(2) Mode usage" 4 "(3) Minimum safety" 5.5 "(4) Modal safety" 7 "(5) Light" 8.5 "(6) Openess" 10 "(7) Visibility" 11.5 "(8) Crowd" 13 "(9) Security" 14.5 "(10) Walk path" 16 "(11) Public transport" 17.5 "(12) Gender usage" 19 "(13) Feeling", nogrid labgap(3) angle(40) labsize(medsmall) noticks) ///
graphregion(color(white)) bgcolor(white) 
graph export "${output}/figures/mrs_sc_bars.pdf", replace

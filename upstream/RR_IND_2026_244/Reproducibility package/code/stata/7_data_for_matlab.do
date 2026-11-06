/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 15_data_for_matlab.do

* Export data to Matlab   
=========================================================================*/

clear all
set more off
set maxvar 120000

/* NOTE: % The *first* column of XMAT identifies the person who faced this alternative. 
% The people must be numbered sequentially from 1 to NP, in ascending order.
% All alternatives for a given person must be grouped together.
% The *second* column of XMAT identifies the choice situation. The choice
% situations must be numbered sequentially from 1 to NCS.
% All alternatives for a given choice situation must be grouped together.
% The *third* column of XMAT identifies the chosen alternatives (1 for
% chosen, 0 for not). One and only one alternative must be chosen for each
% choice situation.
% The remaining columns of XMAT can be any variables.*/


* full data set into matlab for estimation
* females
* (1) mixl_studentid
* (2) cs 
* (3) chosen
* (4) route_saf_mode
* (5) first_co
* (6) route_time_calc
* (7) m_route_cost
* (8) annual fees
* (9) coll_nhood_safety
* (10) num_courses
* (11) boarding
* (12) college_size 
* (13) women_only
* (14) d_dmc_bus
* (15) d_dmc_train
* (16) d_dmc_metro
* (17) d_dmc_driving
* (18) d_dmc_walking
* (19) d_dmc_transit
* (20) d_bus
* (21) d_train
* (22) d_metro
* (23) d_driving
* (24) d_walk
* (25) studentid
* (26) sesd_safety
* (27) sesd_quality
* (28) sesd_time
* (29) sesd_cost
* (30) C5d_safety
* (31) C5d_quality
* (32) C5d_time
* (33) C5d_cost

// 	use "${data}/coded/reduced_form_stud_chars", clear
// 	keep studentid ses_ind xtile_ses
// 	tempfile ses
// 	save `ses'

	* female
		
		use "${data}/coded/data_postclean_updated_final", clear
		keep if chosen_major == A2
		keep if d_fem==1 & d_delhires==1
		gen d_insamplecoll = 0
		replace d_insamplecoll = 1 if 	A1_co==12| A1_co==14| ///
										A1_co==18| A1_co==39 | ///
										A1_co == 52 |A1_co==60| A1_co==62 | A1_co == 63

		preserve
		bys studentid: gen mixl_studentid = _n ==1
		replace mixl_studentid = sum(mixl_studentid)
		gen route_id_num = _n
		gen cs = mixl_studentid
		keep if d_insamplecoll==1
		levelsof A1_co if d_insamplecoll==1, local(insamplecoll)
		foreach i of local insamplecoll{
			gen d_coll`i' = A1_co == `i'
		}
		export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
		annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
		d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
		d_bus d_train d_metro d_driving d_walk studentid d_insamplecoll ///
		d_coll12 d_coll14 d_coll18 d_coll39 d_coll52 d_coll62 d_coll63 ///
		using "$mixed_logit/data_fem_asc.csv" , novarnames replace 
		// note: 7 asc for women (vs 5 for men) because women only colleges never 
		// chosen for men so constant would be -inf
		// excluded constant is d_coll60 for both men and women
		restore		
		
		preserve
		keep chosen route_saf_mode first_co route_time_calc m_route_cost ///
        annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
        d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
        d_bus d_train d_metro d_driving d_walk studentid A1_co route_mode alt d_insamplecoll
        tempfile fem_benchmark        
        save `fem_benchmark', replace
		restore

		bys studentid: gen mixl_studentid = _n ==1
		replace mixl_studentid = sum(mixl_studentid)
		gen route_id_num = _n
		gen cs = mixl_studentid
		export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
		annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
		d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
		d_bus d_train d_metro d_driving d_walk studentid  ///
		using "$mixed_logit/data_fem.csv" , novarnames replace
		
		gen neg_route_time_calc = -1* route_time_calc
		gen neg_m_route_cost = -1* m_route_cost
		
		export delimited mixl_studentid cs chosen route_saf_mode first_co neg_route_time_calc neg_m_route_cost ///
		annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
		d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
		d_bus d_train d_metro d_driving d_walk studentid  ///
		using "$mixed_logit/data_fem_lognormal.csv" , novarnames replace
		///mode_open mode_gender_usa mode_excl_feeling

* roustness dataset
* (1) mixl_studentid
* (2) cs 
* (3) chosen
* (4) route_saf_mode
* (5) first_co
* (6) route_time_calc
* (7) m_route_cost
* (8) mode_light - done
* (9) mode_visibility - done
* (10) mode_crowd - done 
* (11) mode_security - done 
* (12) mode_path - done 
* (13) mode_excl_transport - done
* (14) psm_min
* (15) psm_modal 
* (16) ps_min 
* (17) ps_modal
* (18) route_saf 
* (19) mode_open 
* (20) mode_gender_usa
* (21) mode_excl_feeling
* (22) usage6
* (23) route_saf_arr_rate3_std
* (24) studentid
	drop if mode_path == . // 922 observations do not have data on the safety robustness
	export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	mode_light mode_visibility mode_crowd mode_security ///
	mode_path mode_excl_transport psm_min psm_modal ps_min ps_modal route_saf ///
	mode_open mode_gender_usa mode_excl_feeling route_saf_mode_usage6 route_saf_arr_rate3 studentid ///
	using "$mixed_logit/data_fem_robust_safety.csv" , novarnames replace
	

* roustness dataset
* (1) mixl_studentid
* (2) cs 
* (3) chosen
* (4) route_saf_mode
* (5) first_co
* (6) route_time_calc
* (7) m_route_cost
* (8) studentid	
* (9) grid 1500
* (10) grid 2500
* (11) grid 500
* (12) grid 1000
* (13) grid 2000

	use "${data}/coded/data_postclean_updated_final", clear
	keep if chosen_major == A2
	keep if d_fem==1 & d_delhires==1
	bys studentid: gen mixl_studentid = _n ==1
	replace mixl_studentid = sum(mixl_studentid)
	gen route_id_num = _n
	gen cs = mixl_studentid
	drop if mode_path==.
	// keep if grid_1000_route_saf_mode!=.
	rename grid_500_route_saf_mode robust_grid500_route_safe_mode
	rename grid_1500_route_saf_mode robust_grid1500_route_safe_mode
	drop if mode_path==.
	export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	studentid robust_grid1500_route_safe_mode robust_grid500_route_safe_mode ///
	using "$mixed_logit/data_fem_robust_safety_grid.csv" , novarnames replace

* with ses and additional controls, only observations which do not have ses missing
	use "${data}/coded/data_postclean_updated_final", clear
	keep if chosen_major == A2
	keep if d_fem==1 & d_delhires==1
	bys studentid: gen mixl_studentid = _n ==1
	replace mixl_studentid = sum(mixl_studentid)
	gen route_id_num = _n
	gen cs = mixl_studentid
	drop if ses_ind==.
	drop mixl_studentid route_id_num cs
	bys studentid: gen mixl_studentid = _n ==1
	replace mixl_studentid = sum(mixl_studentid)
	gen route_id_num = _n
	gen cs = mixl_studentid
	export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid sesd_safety sesd_quality sesd_time sesd_cost  ///
	C5d_safety C5d_quality C5d_time C5d_cost ///
	using "$mixed_logit/data_fem_ses.csv" , novarnames replace
	
	gen neg_route_time_calc = -1* route_time_calc
	gen neg_m_route_cost = -1* m_route_cost
	
	export delimited mixl_studentid cs chosen route_saf_mode first_co neg_route_time_calc neg_m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid sesd_safety sesd_quality sesd_time sesd_cost  ///
	C5d_safety C5d_quality C5d_time C5d_cost ///
	using "$mixed_logit/data_fem_ses_lognormal.csv" , novarnames replace	

* choice set = major x college
	use "${data}/coded/data_postclean_updated_final", clear
	keep if d_fem==1 & d_delhires==1
	bys studentid: gen mixl_studentid = _n ==1
	replace mixl_studentid = sum(mixl_studentid)
	gen route_id_num = _n
	gen cs = mixl_studentid
	export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid ///
	using "$mixed_logit/data_fem_robust_major.csv" , novarnames replace

	drop if ses_ind==.
	drop mixl_studentid route_id_num cs
	bys studentid: gen mixl_studentid = _n ==1
	replace mixl_studentid = sum(mixl_studentid)
	gen route_id_num = _n
	gen cs = mixl_studentid
	export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid sesd_safety sesd_quality sesd_time sesd_cost  ///
	C5d_safety C5d_quality C5d_time C5d_cost ///
	using "$mixed_logit/data_fem_robust_major_ses.csv" , novarnames replace
	

	/*mdesc mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid sesd_safety sesd_quality sesd_time sesd_cost  ///
	C5d_safety C5d_quality C5d_time C5d_cost*/

* males
* (1) mixl_studentid
* (2) cs 
* (3) chosen
* (4) route_saf_mode
* (5) first_co
* (6) route_time_calc
* (7) m_route_cost
* (8) annual fees
* (9) coll_nhood_safety
* (10) num_courses
* (11) boarding
* (12) college_size 
* (13) women_only
* (14) d_dmc_bus
* (15) d_dmc_train
* (16) d_dmc_metro
* (17) d_dmc_driving
* (18) d_dmc_walking
* (19) d_dmc_transit
* (20) d_bus
* (21) d_train
* (22) d_metro
* (23) d_driving
* (24) d_walk
* (25) mode_light - done
* (26) mode_visibility - done
* (27) mode_crowd - done 
* (28) mode_security - done 
* (29) mode_path - done 
* (30) mode_excl_transport - done
* (31) psm_min - done
* (32) psm_modal - done
* (33) ps_min - done
* (34) ps_modal - done
* (35) mode_open 
* (36) mode_gender_usa
* (37) mode_excl_feeling
* (38) studentid


use "${data}/coded/data_postclean_updated_final", clear
keep if chosen_major == A2
keep if d_fem==0 & d_delhires==1
gen d_insamplecoll = 0
replace d_insamplecoll = 1 if 	A1_co==12| A1_co==14| ///
								A1_co==18| A1_co==39 | ///
								A1_co == 52 |A1_co==60| A1_co==62 | A1_co == 63

preserve
bys studentid: gen mixl_studentid = _n ==1
replace mixl_studentid = sum(mixl_studentid)
gen route_id_num = _n
gen cs = mixl_studentid
keep if d_insamplecoll==1
levelsof A1_co, local(insamplecoll)
foreach i of local insamplecoll{
	gen d_coll`i' = A1_co == `i'
}
export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
d_bus d_train d_metro d_driving d_walk studentid d_insamplecoll ///
d_coll14 d_coll18 d_coll52 d_coll62 d_coll63 ///
using "$mixed_logit/data_male_asc.csv" , novarnames replace 
// note: 5 asc for men because women only colleges never chosen so constant would be -inf
// excluded constant is d_coll60 for both men and women
restore
 
preserve
keep chosen route_saf_mode first_co route_time_calc m_route_cost ///
annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
d_bus d_train d_metro d_driving d_walk studentid A1_co route_mode alt 
tempfile male_benchmark
save `male_benchmark', replace
restore

bys studentid: gen mixl_studentid = _n ==1
replace mixl_studentid = sum(mixl_studentid)
gen route_id_num = _n
gen cs = mixl_studentid
export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
d_bus d_train d_metro d_driving d_walk studentid d_insamplecoll ///
using "$mixed_logit/data_male.csv" , novarnames replace

gen neg_route_time_calc = -1* route_time_calc
gen neg_m_route_cost = -1* m_route_cost

export delimited mixl_studentid cs chosen route_saf_mode first_co neg_route_time_calc neg_m_route_cost ///
annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
d_bus d_train d_metro d_driving d_walk studentid  ///
using "$mixed_logit/data_male_lognormal.csv" , novarnames replace

* robustness dataset
* (1) mixl_studentid
* (2) cs 
* (3) chosen
* (4) route_saf_mode
* (5) first_co
* (6) route_time_calc
* (7) m_route_cost
* (8) mode_light - done
* (9) mode_visibility - done
* (10) mode_crowd - done 
* (11) mode_security - done 
* (12) mode_path - done 
* (13) mode_excl_transport - done
* (14) psm_min
* (15) psm_modal 
* (16) ps_min 
* (17) ps_modal
* (18) route_saf 
* (19) mode_open 
* (20) mode_gender_usa
* (21) mode_excl_feeling
* (22) usage6
* (23) route_saf_arr_rate3_std
drop if mode_path==.
export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
mode_light mode_visibility mode_crowd mode_security mode_path mode_excl_transport psm_min psm_modal ps_min ps_modal route_saf ///
mode_open mode_gender_usa mode_excl_feeling route_saf_mode_usage6 route_saf_arr_rate3 studentid ///
using "$mixed_logit/data_male_robust_safety.csv" , novarnames replace

mdesc mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
mode_light mode_visibility mode_crowd mode_security mode_path mode_excl_transport psm_min psm_modal ps_min ps_modal route_saf ///
mode_open mode_gender_usa mode_excl_feeling route_saf_mode_usage6 studentid 

* roustness dataset
* (1) mixl_studentid
* (2) cs 
* (3) chosen
* (4) route_saf_mode
* (5) first_co
* (6) route_time_calc
* (7) m_route_cost
* (8) studentid	
* (9) grid 1500
* (10) grid 2500

*keep if grid_1000_route_saf_mode!=.
rename grid_1500_route_saf_mode robust_grid1500_route_safe_mode
*rename grid_2500_route_saf_mode robust_grid2500_route_safe_mode
rename grid_500_route_saf_mode robust_grid500_route_safe_mode
export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
studentid robust_grid1500_route_safe_mode robust_grid500_route_safe_mode  ///
using "$mixed_logit/data_male_robust_safety_grid.csv" , novarnames replace

* with ses and additional controls, only observations which do not have ses missing
	use "${data}/coded/data_postclean_updated_final", clear
	keep if chosen_major == A2
	keep if d_fem==0 & d_delhires==1
	drop if ses_ind==.
	bys studentid: gen mixl_studentid = _n ==1
	replace mixl_studentid = sum(mixl_studentid)
	gen route_id_num = _n
	gen cs = mixl_studentid
	export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid sesd_safety sesd_quality sesd_time sesd_cost  ///
	C5d_safety C5d_quality C5d_time C5d_cost ///
	using "$mixed_logit/data_male_ses.csv" , novarnames replace
	
	gen neg_route_time_calc = -1* route_time_calc
    gen neg_m_route_cost = -1* m_route_cost
	
	export delimited mixl_studentid cs chosen route_saf_mode first_co neg_route_time_calc neg_m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid sesd_safety sesd_quality sesd_time sesd_cost  ///
	C5d_safety C5d_quality C5d_time C5d_cost ///
	using "$mixed_logit/data_male_ses_lognormal.csv" , novarnames replace	

* choice set = major x college
	use "${data}/coded/data_postclean_updated_final", clear
	keep if d_fem==0 & d_delhires==1
	bys studentid: gen mixl_studentid = _n ==1
	replace mixl_studentid = sum(mixl_studentid)
	gen route_id_num = _n
	gen cs = mixl_studentid
	export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid ///
	using "$mixed_logit/data_male_robust_major.csv" , novarnames replace

	drop if ses_ind==.
	drop mixl_studentid route_id_num cs
	bys studentid: gen mixl_studentid = _n ==1
	replace mixl_studentid = sum(mixl_studentid)
	gen route_id_num = _n
	gen cs = mixl_studentid
	export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid sesd_safety sesd_quality sesd_time sesd_cost  ///
	C5d_safety C5d_quality C5d_time C5d_cost ///
	using "$mixed_logit/data_male_robust_major_ses.csv" , novarnames replace


* TOTAL column

use "${data}/coded/data_postclean_updated_final", clear
	keep if chosen_major == A2
	keep if d_delhires==1
	bys studentid: gen mixl_studentid = _n ==1
	replace mixl_studentid = sum(mixl_studentid)
	gen route_id_num = _n
	gen cs = mixl_studentid
	export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid  ///
	using "$mixed_logit/data_all.csv" , novarnames replace
	
	gen neg_route_time_calc = -1* route_time_calc
	gen neg_m_route_cost = -1* m_route_cost
	
	export delimited mixl_studentid cs chosen route_saf_mode first_co neg_route_time_calc neg_m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid  ///
	using "$mixed_logit/data_all_lognormal.csv" , novarnames replace
	
	drop if ses_ind==.
	drop mixl_studentid route_id_num cs
	bys studentid: gen mixl_studentid = _n ==1
	replace mixl_studentid = sum(mixl_studentid)
	gen route_id_num = _n
	gen cs = mixl_studentid
	export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid sesd_safety sesd_quality sesd_time sesd_cost  ///
	C5d_safety C5d_quality C5d_time C5d_cost ///
	using "$mixed_logit/data_all_ses.csv" , novarnames replace

	export delimited mixl_studentid cs chosen route_saf_mode first_co neg_route_time_calc neg_m_route_cost ///
	annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
	d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
	d_bus d_train d_metro d_driving d_walk studentid sesd_safety sesd_quality sesd_time sesd_cost  ///
	C5d_safety C5d_quality C5d_time C5d_cost ///
	using "$mixed_logit/data_all_ses_lognormal.csv" , novarnames replace
	

	* major
		use "${data}/coded/data_postclean_updated_final", clear
		keep if d_delhires==1
		bys studentid: gen mixl_studentid = _n ==1
		replace mixl_studentid = sum(mixl_studentid)
		gen route_id_num = _n
		gen cs = mixl_studentid
		export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
		annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
		d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
		d_bus d_train d_metro d_driving d_walk studentid  ///
		using "$mixed_logit/data_all_robust_major.csv" , novarnames replace
		
		drop if ses_ind==.
		drop mixl_studentid route_id_num cs
		bys studentid: gen mixl_studentid = _n ==1
		replace mixl_studentid = sum(mixl_studentid)
		gen route_id_num = _n
		gen cs = mixl_studentid
		export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
		annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
		d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
		d_bus d_train d_metro d_driving d_walk studentid sesd_safety sesd_quality sesd_time sesd_cost  ///
		C5d_safety C5d_quality C5d_time C5d_cost ///
		using "$mixed_logit/data_all_ses_robust_major.csv" , novarnames replace

	* Robustness with only co-ed colleges
	* only changes the sample for women
	* men's regression remains unchanged
		use "${data}/coded/data_postclean_updated_final", clear
		keep if chosen_major == A2
		keep if d_fem==1 & d_delhires==1
		drop if A1=="39" | A1=="12" // this removes students from the two women only colleges in sample
		bys studentid: egen max_ch = max(chosen)
		drop if max_ch == 0
		bys studentid: gen mixl_studentid = _n ==1
		replace mixl_studentid = sum(mixl_studentid)
		gen route_id_num = _n
		gen cs = mixl_studentid
		export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
		annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
		d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
		d_bus d_train d_metro d_driving d_walk studentid  ///
		using "$mixed_logit/data_fem_robust_coed_only_1239.csv" , novarnames replace
		
		* All Students
		
		use "${data}/coded/data_postclean_updated_final", clear
		keep if chosen_major == A2
		keep if d_delhires==1
		drop if A1=="12" | A1=="39" // this removes students from the two women only colleges in sample
		bys studentid: egen max_ch = max(chosen)
		drop if max_ch == 0
		bys studentid: gen mixl_studentid = _n ==1
		replace mixl_studentid = sum(mixl_studentid)
		gen route_id_num = _n
		gen cs = mixl_studentid
		export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
		annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
		d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
		d_bus d_train d_metro d_driving d_walk studentid  ///
		using "$mixed_logit/data_all_robust_coed_only_1239.csv" , novarnames replace
		
               * first_co_1: stability of cutoffs, control for previous year cutoff
                * females
                * (1) mixl_studentid
                * (2) cs
                * (3) chosen
                * (4) route_saf_mode
                * (5) first_co
                * (6) route_time_calc
                * (7) m_route_cost
                * (8) annual fees
                * (9) coll_nhood_safety
                * (10) num_courses
                * (11) boarding
                * (12) college_size
                * (13) women_only
                * (14) d_dmc_bus
                * (15) d_dmc_train
                * (16) d_dmc_metro
                * (17) d_dmc_driving
                * (18) d_dmc_walking
                * (19) d_dmc_transit
                * (20) d_bus
                * (21) d_train
                * (22) d_metro
                * (23) d_driving
                * (24) d_walk
                * (25) first_co_t_1
                * (26) studentid

		use "${data}/coded/data_postclean_updated_final", clear
		keep if chosen_major == A2
		keep if d_fem==1 & d_delhires==1
		keep if first_co_t_1!=.
		bys studentid: egen max_ch = max(chosen)
		drop if max_ch == 0
		bys studentid: gen mixl_studentid = _n ==1
		replace mixl_studentid = sum(mixl_studentid)
		gen route_id_num = _n
		gen cs = mixl_studentid
		export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
		annual_fees coll_nhood_safety num_courses boarding college_size womenonly ///
		d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
		d_bus d_train d_metro d_driving d_walk first_co_t_1 studentid ///
		using "$mixed_logit/data_fem_stability.csv" , novarnames replace
               
               
        use "${data}/coded/data_postclean_updated_final", clear
        keep if chosen_major == A2
        keep if d_fem==0 & d_delhires==1
        keep if first_co_t_1!=.
        bys studentid: egen max_ch = max(chosen)
        drop if max_ch == 0
        bys studentid: gen mixl_studentid = _n ==1
        replace mixl_studentid = sum(mixl_studentid)
        gen route_id_num = _n
        gen cs = mixl_studentid
        export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
        annual_fees coll_nhood_safety num_courses boarding college_size ///
        d_dmc_bus d_dmc_train d_dmc_metro d_dmc_driving d_dmc_walking d_dmc_transit ///
        d_bus d_train d_metro d_driving d_walk first_co_t_1 studentid  ///
        using "$mixed_logit/data_male_stability.csv" , novarnames replace
  		
		* Hausman mixed logit specification test
		* drop an alternative: college 
		use "data/coded/data_postclean_updated_final", clear
		keep if chosen_major == A2
		set seed 14239
		gen rand = runiform() if womenonly==0 // to make sure we can drop the same coll for both men and women
		bys A1_co: egen min_rand = min(rand)
		egen min2_rand = min(min_rand)
		su A1_co if min2_rand==min_rand
		drop if min2_rand==min_rand
		
		preserve
			keep if d_fem==1 & d_delhires==1
			bys studentid: egen max_ch = max(chosen)
			drop if max_ch == 0
			bys studentid: gen mixl_studentid = _n ==1
			replace mixl_studentid = sum(mixl_studentid)
			gen route_id_num = _n
			gen cs = mixl_studentid
			export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
			studentid  ///
			using "$mixed_logit/data_fem_hausman_r.csv" , novarnames replace
		restore
		
		keep if d_fem==0 & d_delhires==1
		bys studentid: egen max_ch = max(chosen)
		drop if max_ch == 0
		bys studentid: gen mixl_studentid = _n ==1
		replace mixl_studentid = sum(mixl_studentid)
		gen route_id_num = _n
		gen cs = mixl_studentid
		export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
		studentid  ///
		using "$mixed_logit/data_male_hausman_r.csv" , novarnames replace
		
		
		* Bootstrap students + safety		
		use "$data/coded/data_postclean_updated_final", clear
		keep if chosen_major == A2
		keep if d_fem==1 & d_delhires==1
		keep studentid
		duplicates drop
	
		* Bootstrap students
		forval bs=1/100{
		preserve
		bsample 
		save "$mixed_logit/bootstrap/students/fem_student_`bs'", replace
		restore
		}
		


		* boostrap safety 
		* Female
		forval bs=1/100{
			use `fem_benchmark', clear
			keep chosen first_co route_time_calc m_route_cost route_mode alt studentid A1_co

			// joinby since its a m:m merge where we match each bs sample of students to the main sample
			// keep matched observations
			joinby studentid using "$mixed_logit/bootstrap/students/fem_student_`bs'"

			tostring A1_co alt, replace
			merge m:1 studentid A1_co route_mode alt using "$data/raw/Safetipin/bootstrap_datasets/appended_b`bs'", keep(3) nogen
			drop if route_saf_mode_b`bs'==.
			bys studentid: egen max_ch = max(chosen)
			drop if max_ch == 0			
			bys studentid  A1_co route_mode alt: gen dup = _n 
			bys studentid dup: gen mixl_studentid = _n ==1 
			replace mixl_studentid = sum(mixl_studentid)
			gen route_id_num = _n
			gen cs = mixl_studentid
			export delimited mixl_studentid cs chosen route_saf_mode_b`bs' first_co route_time_calc m_route_cost ///
			using "$mixed_logit/bootstrap/data_fem_b`bs'.csv" , novarnames replace
		}	
	
		* men
		use "$data/coded/data_postclean_updated_final", clear
		keep if chosen_major == A2
		keep if d_fem==0 & d_delhires==1
		keep studentid
		duplicates drop
	
		* Bootstrap students
		forval bs=1/100{
		preserve
		bsample 
		save "$mixed_logit/bootstrap/students/male_student_`bs'", replace
		restore
		}
		
		
		forval bs=1/100{
			use `male_benchmark', clear
			keep chosen first_co route_time_calc m_route_cost route_mode alt studentid A1_co
			joinby studentid using "$mixed_logit/bootstrap/students/male_student_`bs'"
			tostring A1_co alt, replace
			merge m:1 studentid A1_co route_mode alt using "$data/raw/Safetipin/bootstrap_datasets/appended_b`bs'", keep(3) nogen
			drop if route_saf_mode_b`bs'==.
			bys studentid: egen max_ch = max(chosen)
			drop if max_ch == 0
			bys studentid  A1_co route_mode alt: gen dup = _n 
			bys studentid dup: gen mixl_studentid = _n ==1
			replace mixl_studentid = sum(mixl_studentid)
			gen route_id_num = _n
			gen cs = mixl_studentid
			export delimited mixl_studentid cs chosen route_saf_mode_b`bs' first_co route_time_calc m_route_cost ///
			using "$mixed_logit/bootstrap/data_male_b`bs'.csv" , novarnames replace
		}
          

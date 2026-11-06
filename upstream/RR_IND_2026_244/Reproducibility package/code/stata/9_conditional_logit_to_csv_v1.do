/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 16_conditional_logit_to_csv_v1.do

* Convert conditional logit to csv
=========================================================================*/

	* set path
	* cd "C:/Users/WB521990/Dropbox"
	 
		* housekeeping
			clear all
			set more off
			
		* cd	
			cd "$safetyfirst"
			
		* load data
			use "${data}/coded/data_postclean_updated_final", clear
			
			keep if chosen_major == A2
			keep if d_delhires==1
	 
	* conditional logit

	** Total / full sample - no controls

	* Initialize matrix
		matrix result = J(4,8,.)
		matrix colnames result = "beta" "beta_se" "w" "w_se" "mrs_sq" "mrs_st" "mrs_sc" "sample_details"
		matrix rownames result = "safety" "quality" "time" "cost"
		mat list result

	* Conditional logit
		clogit chosen route_saf_mode first_co route_time_calc m_route_cost, group(studentid) cl(studentid)
		mat list r(table)
		matrix r_table = r(table)

	* Fill in beta
		forvalues i = 1/4{
			matrix result[`i',1] = r_table[1,`i']
		}

	* Fill in beta_se
		forvalues i = 1/4{
			matrix result[`i',2] = r_table[2,`i']
		}

	* Fill in sample_details
	* Observations
		matrix result[2,colnumb(result,"sample_details")] = e(N)
	* Log likelihood
		matrix result[3,colnumb(result,"sample_details")] = e(ll)
	* Number of students
		*ssc install unique
		unique studentid if e(sample)
		matrix result[1,colnumb(result,"sample_details")] = r(unique)

	* Fill in mrs_sq
		nlcom -(_b[route_saf_mode])/(_b[first_co])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_sq")] = r(b)
		matrix result[3,colnumb(result,"mrs_sq")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_sq")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Fill in mrs_st
		nlcom -(_b[route_saf_mode])/(_b[route_time_calc])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_st")] = r(b)
		matrix result[3,colnumb(result,"mrs_st")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_st")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Fill in mrs_sc
		nlcom -(_b[route_saf_mode])/(_b[m_route_cost])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_sc")] = r(b)
		matrix result[3,colnumb(result,"mrs_sc")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_sc")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Convert to csv
		*ssc install mat2txt
		mat2txt, matrix(result) saving("$mixed_logit/coefficients/estimates_all_conditional_logit.csv") replace

	** Total / full sample - with ses and all other controls

	* Initialize matrix
		matrix result = J(12,8,.)
		matrix colnames result = "beta" "beta_se" "w" "w_se" "mrs_sq" "mrs_st" "mrs_sc" "sample_details"
		matrix rownames result = "safety" "quality" "time" "cost" "college nhood safety" "college size" "women only" "public transit mode" "ses*safety" "ses*quality" "ses*time" "ses*cost"
		mat list result

	* Conditional logit
		clogit chosen route_saf_mode first_co route_time_calc m_route_cost ///
											coll_nhood_safety college_size womenonly d_dmc_transit sesd*, group(studentid) cl(studentid)
											
		mat list r(table)
		matrix r_table = r(table)

	* Fill in beta
		forvalues i = 1/12{
			matrix result[`i',1] = r_table[1,`i']
		}

	* Fill in beta_se
	forvalues i = 1/12{
		matrix result[`i',2] = r_table[2,`i']
	}

	* Fill in sample_details
	* Observations
		matrix result[2,colnumb(result,"sample_details")] = e(N)
		
	* Log likelihood
		matrix result[3,colnumb(result,"sample_details")] = e(ll)
		
	* Number of students
		unique studentid if e(sample)
		matrix result[1,colnumb(result,"sample_details")] = r(unique)

	* Fill in mrs_sq
		nlcom -(_b[route_saf_mode])/(_b[first_co])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_sq")] = r(b)
		matrix result[3,colnumb(result,"mrs_sq")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_sq")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Fill in mrs_st
		nlcom -(_b[route_saf_mode])/(_b[route_time_calc])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_st")] = r(b)
		matrix result[3,colnumb(result,"mrs_st")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_st")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))


	* Fill in mrs_sc
		nlcom -(_b[route_saf_mode])/(_b[m_route_cost])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_sc")] = r(b)
		matrix result[3,colnumb(result,"mrs_sc")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_sc")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Convert to csv
		mat2txt, matrix(result) saving("$mixed_logit/coefficients/estimates_all_conditional_logit_ses_fixed.csv") replace

	** female - no controls

	* Initialize matrix
		matrix result = J(4,8,.)
		matrix colnames result = "beta" "beta_se" "w" "w_se" "mrs_sq" "mrs_st" "mrs_sc" "sample_details"
		matrix rownames result = "safety" "quality" "time" "cost"
		mat list result

	* Conditional logit
		clogit chosen route_saf_mode first_co route_time_calc m_route_cost if d_fem==1, group(studentid) cl(studentid)
		mat list r(table)
		matrix r_table = r(table)
		
	* Fill in beta
		forvalues i = 1/4{
			matrix result[`i',1] = r_table[1,`i']
		}

	* Fill in beta_se
		forvalues i = 1/4{
			matrix result[`i',2] = r_table[2,`i']
		}

	* Fill in sample_details
	* Observations
		matrix result[2,colnumb(result,"sample_details")] = e(N)
	* Log likelihood
		matrix result[3,colnumb(result,"sample_details")] = e(ll)
	* Draws

	* Number of students
		unique studentid if e(sample)
		matrix result[1,colnumb(result,"sample_details")] = r(unique)

	* Fill in mrs_sq
		nlcom -(_b[route_saf_mode])/(_b[first_co])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_sq")] = r(b)
		matrix result[3,colnumb(result,"mrs_sq")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_sq")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Fill in mrs_st
		nlcom -(_b[route_saf_mode])/(_b[route_time_calc])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_st")] = r(b)
		matrix result[3,colnumb(result,"mrs_st")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_st")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Fill in mrs_sc
		nlcom -(_b[route_saf_mode])/(_b[m_route_cost])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_sc")] = r(b)
		matrix result[3,colnumb(result,"mrs_sc")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_sc")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Convert to csv
	mat2txt, matrix(result) saving("$mixed_logit/coefficients/estimates_female_conditional_logit.csv") replace

	** female - with SES and all other controls

	* Initialize matrix
		matrix result = J(12,8,.)
		matrix colnames result = "beta" "beta_se" "w" "w_se" "mrs_sq" "mrs_st" "mrs_sc" "sample_details"
		matrix rownames result = "safety" "quality" "time" "cost" "college nhood safety" "college size" "women only" "public transit mode" "ses*safety" "ses*quality" "ses*time" "ses*cost"
		mat list result

	* Conditional logit
		clogit chosen route_saf_mode first_co route_time_calc m_route_cost ///
											coll_nhood_safety college_size womenonly d_dmc_transit sesd* if d_fem==1, group(studentid) cl(studentid)
											
		mat list r(table)
		matrix r_table = r(table)
		
	* Fill in beta
		forvalues i = 1/12{
			matrix result[`i',1] = r_table[1,`i']
		}

	* Fill in beta_se
		forvalues i = 1/12{
			matrix result[`i',2] = r_table[2,`i']
		}

	* Fill in sample_details
	* Observations
		matrix result[2,colnumb(result,"sample_details")] = e(N)
	* Log likelihood
		matrix result[3,colnumb(result,"sample_details")] = e(ll)
	* Number of students
		unique studentid if e(sample)
		matrix result[1,colnumb(result,"sample_details")] = r(unique)


	* Fill in mrs_sq
		nlcom -(_b[route_saf_mode])/(_b[first_co])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_sq")] = r(b)
		matrix result[3,colnumb(result,"mrs_sq")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_sq")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))
		
	* Fill in mrs_st
		nlcom -(_b[route_saf_mode])/(_b[route_time_calc])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_st")] = r(b)
		matrix result[3,colnumb(result,"mrs_st")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_st")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Fill in mrs_sc
		nlcom -(_b[route_saf_mode])/(_b[m_route_cost])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_sc")] = r(b)
		matrix result[3,colnumb(result,"mrs_sc")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_sc")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Convert to csv
	mat2txt, matrix(result) saving("$mixed_logit/coefficients/estimates_female_conditional_logit_ses_fixed.csv") replace

	
	****************** with alternative specific constants ******************************
	* Conditional logit with ASC for women - coll60 as ref college
		gen d_insamplecoll = 0
		replace d_insamplecoll = 1 if 	A1_co==12| A1_co==14| ///
										A1_co==18| A1_co==39 | ///
										A1_co == 52 |A1_co==60| A1_co==62 | A1_co == 63
		
		levelsof A1_co if d_insamplecoll==1, local(insamplecoll)
		foreach i of local insamplecoll{
			gen d_coll`i' = A1_co == `i'
		}
		
		preserve
			keep if d_insamplecoll==1
			clogit chosen route_saf_mode first_co route_time_calc m_route_cost ///
			d_coll14 d_coll18 d_coll52 d_coll62 d_coll63 if d_fem==1, group(studentid) cl(studentid)
		restore
		
	** male - no controls

	* Initialize matrix
		matrix result = J(4,8,.)
		matrix colnames result = "beta" "beta_se" "w" "w_se" "mrs_sq" "mrs_st" "mrs_sc" "sample_details"
		matrix rownames result = "safety" "quality" "time" "cost"
		mat list result

	* Conditional logit
		clogit chosen route_saf_mode first_co route_time_calc m_route_cost if d_fem==0, group(studentid) cl(studentid)
		mat list r(table)
		matrix r_table = r(table)
		
	* Fill in beta
		forvalues i = 1/4{
			matrix result[`i',1] = r_table[1,`i']
		}

	* Fill in beta_se
	forvalues i = 1/4{
		matrix result[`i',2] = r_table[2,`i']
	}

	* Fill in sample_details
	* Observations
		matrix result[2,colnumb(result,"sample_details")] = e(N)
	* Log likelihood
		matrix result[3,colnumb(result,"sample_details")] = e(ll)
	* Number of students
		unique studentid if e(sample)
		matrix result[1,colnumb(result,"sample_details")] = r(unique)

	* Fill in mrs_sq
		nlcom -(_b[route_saf_mode])/(_b[first_co])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_sq")] = r(b)
		matrix result[3,colnumb(result,"mrs_sq")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_sq")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Fill in mrs_st
		nlcom -(_b[route_saf_mode])/(_b[route_time_calc])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_st")] = r(b)
		matrix result[3,colnumb(result,"mrs_st")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_st")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Fill in mrs_sc
		nlcom -(_b[route_saf_mode])/(_b[m_route_cost])
		matrix r_V = r(V)
		matrix result[1,colnumb(result,"mrs_sc")] = r(b)
		matrix result[3,colnumb(result,"mrs_sc")] = r(b) - (invnormal(.975)*sqrt(r_V[1,1]))
		matrix result[4,colnumb(result,"mrs_sc")] = r(b) + (invnormal(.975)*sqrt(r_V[1,1]))

	* Convert to csv
		mat2txt, matrix(result) saving("$mixed_logit/coefficients/estimates_male_conditional_logit.csv") replace


	****************** with alternative specific constants ******************************
	* Conditional logit with ASC for men - coll60 as ref college
		keep if d_insamplecoll==1
		
		clogit chosen route_saf_mode first_co route_time_calc m_route_cost ///
		d_coll14 d_coll18 d_coll52 d_coll62 d_coll63 if d_fem==0, group(studentid) cl(studentid)

	** Manski and Lerman (1977)
		bys A1_co: egen sample_stud = total(chosen) // since there is one choice per student, summing 
												// this within a college gives us the number of students 
												// in sample
		gen incl_prob = sample_stud/ college_size
		
		preserve
			duplicates drop A1_co, force
			br A1_co sample_stud college_size incl_prob
			// converted to latex table "incl_prob" on the fly
		restore
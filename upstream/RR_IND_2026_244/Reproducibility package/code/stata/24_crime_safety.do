/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 31_crime_safety.do

Description:
This dofile creates the graph:
Reported Crime and Perceived Safety
=========================================================================*/

	clear all
	set more off
	cd "$safetyfirst"

	* Import data
	import excel using "${data}\raw\NCRB_rape_2013.xlsx", first
	rename total_rapes rapes
	drop if rapes==.

	rename District district_delhi
	replace district_delhi = lower(district_delhi)

	save "${data}\coded\NCRB_rape_2013", replace

	* Import data
	use "${data}\raw\audit_withdist", clear
	
	egen std_pca_safres  = std(PCA_SAFRES)

	bys DISTRICT_D: egen avg_saf_dist = mean(PCA_SAFRES)

	egen std_avg_saf_dist  = std(avg_saf_dist)

	rename DISTRICT_D district_delhi

	keep district_delhi avg_saf_dist std_avg_saf_dist 

	duplicates drop
	replace district_delhi = lower(district_delhi)
	replace district_delhi = subinstr(district_delhi, " delhi" , "", .)

	merge 1:1 district_delhi using "${data}\coded\NCRB_rape_2013", keep(3) nogen

	gen tot_pop = pop_15_34 + male_pop_15_34
	gen log_tot_pop = log(tot_pop)
	
	gen log_fem_pop = log(pop_15_34)
	gen log_fem_pop49 = log(pop_15_49)
	gen log_male_pop = log(male_pop_15_34)
	gen log_male_pop49 = log(male_pop_15_49)

	reg rapes std_avg_saf_dist pop_15_34

	destring dacoity, replace

	* reported in text
	local crime_list assault_women insult_to_modesty kidnap_abduct_women rapes
	foreach crime of local crime_list{
		gen log_`crime' = log(`crime')
	
		reg log_`crime' std_avg_saf_dist log_fem_pop
		matrix b_`crime' = e(b)
	
		gen coef_`crime' = b_`crime'[1,1] 
	}

	* reported in text
	local mcrime_list dacoity robbery burglary theft
	foreach crime of local mcrime_list{
		gen log_`crime' = log(`crime')
		
		reg log_`crime' std_avg_saf_dist log_tot_pop 
		matrix b_`crime' = e(b)
		
		gen coef_`crime' = b_`crime'[1,1] 
	}
	
	keep coef*
	duplicates drop
	rename coef_assault_women coef_1
	rename coef_insult_to_modesty coef_2
	rename coef_kidnap_abduct_women coef_3
	rename coef_rapes coef_4
	rename coef_dacoity coef_5
	rename coef_robbery coef_6
	rename coef_burglary coef_7
	rename coef_theft coef_8

	gen i= _n

	reshape long coef_, i(i) j(crime)
	drop i
	rename coef_ coef
	lab var coef "Crime equivalent to +1 SD of perceived safety"

	lab def crime_lab 1 "Assault on women"
	lab def crime_lab 2 "Insult to modesty", add
	lab def crime_lab 3 "Kidnapping and abduction", add
	lab def crime_lab 4 "Rape", add
	lab def crime_lab 5 "Dacoity", add
	lab def crime_lab 6 "Robbery", add
	lab def crime_lab 7 "Burglary", add
	lab def crime_lab 8 "Theft", add
	lab values crime crime_lab

	graph hbar coef, over(crime) label graphregion(color(white)) ///
	ytitle("Crime equivalent to +1 SD of perceived safety") bar(1,color(gs8))
	graph export "${output}/figures/crime_safety.pdf", replace


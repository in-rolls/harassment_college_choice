/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 12_merging_routes.do

Description: This dofile merges the different route files
=========================================================================*/

	* Housekeeping
		clear all
		set more off

	* Load data
	
		* this is the main full survey data for the main analysis
			use "$data/raw/routes/routes_delhi", clear
			
	* Merge the differnt route files for robustness checks and appendix tables	
		* CREATE COMPOSITE FILE WITH ALL SAFETY MEASURES including robustness measures
		* Merge robustness safety measures
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_crowd", nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_gender_usa", nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_excl_feeling", nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_light", nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_excl_transport", nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_path", nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_security", nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_visibility", nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_open", keep(3) nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_grid_500", nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_grid_1500", nogen
			merge 1:1 studentid A1_co alt route_mode using "$data/raw/routes/all_app_arrival_rate", nogen
			
		* Append the routes for additional majors
			append using "$data/raw/routes/routes_additional_major"

			gen d_delhires= 1
			gen d_shortsurvey =0
			
			* from routecs_v2_SS
				append using "$data/raw/routes/SS_app" 
				replace d_shortsurvey=1 if d_shortsurvey==.

				append using "$data/raw/routes/nondelhires_app"
				replace d_delhires=0 if d_delhires==. & d_shortsurvey==.

				preserve
					keep studentid A1_co alt route_mode route_time_calc
					gen A1 = substr(studentid, 1, 2)
					tostring A1_co, replace
					keep if A1==A1_co
					destring A1_co, replace
					replace route_time_calc = route_time_calc/60
					lab var route_time_calc "route time in minutes"
					
					* keep the full survey colleges
					keep if A1=="12"|A1=="14"|A1=="18"|A1=="39"|A1=="60"|A1=="62"|A1=="52"|A1=="63"	
					isid studentid A1_co alt route_mode
					save "$routes/matching_cs_sp.dta", replace	
				restore

				save "$routes/all_app_withSS_nondelhires", replace

			/*

			* proportion of variation in safety measure that's coming from area safety and travel modes
			su route_saf_mode route_saf_meanmode if d_delhires==1, d
			// can compare SD or Variance? Since ratio<1

			/* calculate average mode_saf across the dataset then go back and insert in the calculating_route_saf.do file
			* to calculate the variation in route_saf_mode and route_saf_avgmode
			gen x = 1
			egen sum_x = sum(x)
			egen avg_mode_saf = sum(route_wsum_mode_saf)
			replace avg_mode_saf = avg_mode_saf/sum_x
			su avg_mode_saf
			//= 0.1052824

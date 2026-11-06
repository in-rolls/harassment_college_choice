/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: master_5.do
=========================================================================*/

*******************************************
*** SET ENVIRONMENT ***
*******************************************

	version 14 // Ensure backwards compatibility
	clear all
	set maxvar 32767
	set more off
	set varabbrev on 
	* Working directory
	cd "$safetyfirst"

	** Root folder globals
	if "`c(username)'" == "stell" {
		global safetyfirst "C:\Users\stell\OneDrive\Escritorio\Documentos\GitHub\safety-first" 
	}
	
	else { // Change this global to your own path here
		global safetyfirst "C:\WBG\rep-checks\244\safety-first-angela_check"
	}
	
	* Project folder globals
	global stata "${safetyfirst}\code\stata"
	global data "${safetyfirst}\data" // Change this global to your own path here
	global output "${safetyfirst}\output"
	global mixed_logit "${data}\mixed_logit"
	global routes "${data}\coded\routes"
	
	sysdir set PLUS "${safetyfirst}/code/ado"
	
*******************************************
*** PREPARE FINAL DATA FOR ANALYSIS ***
*******************************************	

	* Summary stats *
		* route characteristics
	
	* Output

		* benchmark regressions in MATLAB

		* conditional logit - estimation
			do "${stata}/9_conditional_logit_to_csv_v1.do"

		* post mixed logit analysis - log normal
			do "${stata}/10_post_analysis_updated2.do" 
			
*******************************************
***  GRAPHS  ***
******************************************* 

		* Cumulative Distribution Function of Rank for Female and Male Students
			do "${stata}/11_figure_1_cdf.do"
		
		* Variation in Quality of the Full Survey Sample Colleges
			do "${stata}/12_quality_dist.do"
		
		* Variation of Student and Area Characteristics Around Colleges
			do "${stata}/13_balanced_spread.do"
			
		* Alternative measures of route safety
			do "${stata}/14_MRS_bars.do"
		
		* MRS from Monte Carlo Simulation
			do "${stata}/15_mc_simulation_output_test.do" 
			
*******************************************
*** SUMMARY STATISTICS TABLES  ***
******************************************* 

		* Summary Statistics
			do "${stata}/16_table_1_summary_stats_updated.do"
			
		* Modal Share and Characteristics of Routes Created using Google Maps
			do "${stata}/17_table_2_gmap_routes_updated.do"
			
		* Travel Mode Choice and Harassment
			do "${stata}/18_table_3_travel_behavior_updated.do"
			
*******************************************
*** TABLES FROM MATLAB ANALYSIS - MIXED LOGIT ***
******************************************* 
	
		* Benchmark table
			do "${stata}/19_individual_table_benchmark_noc_sf.do" // Missing bootstrap results
		
		* Major x College as the choice set
			do "${stata}/20_individual_table_robustness_noc_sf.do"
			
		* Limiting sample to the eight ever-chosen colleges
			do "${stata}/21_table_asc.do"
			*do "${stata}/28_table_robustness_insamplecoll.do" 
			
*******************************************
***  ADDITIONAL GRAPHS  ***
*******************************************		

		* High School Exam Scores for Female and Male Students
			do "${stata}/22_figure_A1_pdf_examscore.do"	
			
		* Correlation Between the Number of Choice Set Colleges and Students High School Exam Score	
		* Proportion of Accepted Students who Enrolled
			do "${stata}/23_figure_A_numics.do"
					
		* Reported Crime and Perceived Safety
			do "${stata}/24_crime_safety.do"
			
		* External ranking by India Today and The Week
			do "${stata}/25_external_rankings_v1.do"
					
		* Placement offers
			do "${stata}/26_placement_analysis.do"
			
		* Proportion of male students	
			do "${stata}/27_balanced_spread_coed.do"
					
		* Distribution of MRS
			do "${stata}/28_mrs_dist.do" 
			
*******************************************
***  ADDITIONAL TABLES  ***
******************************************* 

		* Comparison of Student Characteristics
			do "${stata}/29_table_B1_comparing_samples.do"
			
		* Summary Statistics for non-Delhi residents
			do "${stata}/30_table_nondelhi_updated.do"
			
		* Predicting cutoff scores for women
			do "${stata}/31_advantage_girl.do"
			
		* how many majors do students apply for
			do "${stata}/32_num_maj_descriptives.do" 	
		
		* Changes in student's choice attributes 
			do "${stata}/33_descriptive_analysis_resid_ses_quant2.do"
		
		* Limiting Sample to students enrolled in co-educational colleges
			do "${stata}/34_individual_table_benchmark_coed_only.do" 
			
		* Mixed logit results for total column
			do "${stata}/35_individual_table_total.do"
			
		* robustness table with all distributions
			do "${stata}/36_individual_table_noc_sf.do"
			
		* Extent of interpolation in the Safety Surface
			do "${stata}/37_individual_table_noc_safetyrobust.do" 
			
		* Spread parameters for restricted triangular distribution
			do "${stata}/38_w_se.do"
		
		
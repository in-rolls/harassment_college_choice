/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: master_1.do
=========================================================================*/

*******************************************
*** SET ENVIRONMENT ***
*******************************************

	version 14 // Ensure backwards compatibility
	clear all
	set maxvar 32767
	set more off
	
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
	*global out "$routes\output" 
	
	* Create folders
	cap mkdir "${data}\coded\routes"
	cap mkdir "${data}\coded\mc_simulation"
	cap mkdir "${data}\coded\delete"
	cap mkdir "${data}\mixed_logit\coefficients"
	cap mkdir "${data}\mixed_logit\mc_simulation"
	cap mkdir "${data}\mixed_logit\mc_simulation\sample_2"
	cap mkdir "${data}\mixed_logit\mc_simulation\sample_5"
	cap mkdir "${data}\mixed_logit\mc_simulation\sample_8"
	cap mkdir "${mixed_logit}\bootstrap"
	cap mkdir "${mixed_logit}\bootstrap\students"
	
	* Setting the ado path with required packages
	sysdir set PLUS "${safetyfirst}/code/ado"
	
	/* Install packages
	ssc install rowsort
	ssc install mdesc
	cap ssc install dm89_2 // dropmiss command 
	ssc install egenmore
	ssc install ftools
	ssc install sxpose
	ssc install grc1leg2
	ssc install mat2txt
	ssc install ttable2
	ssc install sxpose
	ssc install grc1leg2
		*/
	/* Start log
	cap log close
	
*******************************************
*** CODE RAW SURVEY DATA ***
*******************************************

	* cleans the full survey data, short survey data and administrative data 
		do "${stata}/1_alldata_analysis_updated2.do" 
		
	* prepare the data to be geocoded	
		do "${stata}/2_data_for_geocoding.do"
		
	/* RUN GOOGLE MAPS API QUERIES - MAPS ACTUAL AND POTENTIAL TRAVEL ROUTES
	* geocdes students locations and maps their routes
	* update Google API key in code/python/config/api_keys.json
	* run run.py in python in your Python platform of choice. I used the PyCharm platform to run the code.
	* 	=> run.py calls data from data/csv
	* 	=> the output is stored in data/output
	************************************/

*******************************************
*** CALCULATE ROUTE ATTRIBUTES FOR ALL TRAVEL ROUTES - route cost and route safety ***
*******************************************

	* Cleaning, coding and aggregating the SafetiPin data
		do "${stata}/3_safetipin_coding.do"

*******************************************
*** ROUTES CLEANING  ***
*******************************************

		* (a) transfer routes of delhi residents into stata, construct safety scores
		* (b) transfer all route information to stata, safety score for benchmark specification and compiling all the data # can be run after 3.1, 3.2, 3.4 and 3.5 #
		do "${stata}/4_merging_routes.do" 
	
	* understanding how students make their college choice in DU (data from 317 students across 27 schools in Delhi NCR)
		do "${stata}/5_college_choice.do"  
		
*******************************************
*** PREPARE FINAL DATA FOR ANALYSIS ***
*******************************************

	* Combine data from surveys and routes information, is not necessary to run it again. The databases created are being taken as raw data
		do "${stata}/6_alldata_prep_updated2.do" 

	* Take data to matlab for the mixed logit regressions ***
		do "${stata}/7_data_for_matlab.do" 
*/		
	* Monte Carlo data for matlab
		do "${stata}/8_mc_simulation.do"
/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 14_alldata_prep_updated2.do

=========================================================================*/

	cd "$safetyfirst"

*-------------------------------------------------------------------------------*
	* Standalone, doesn't need to be run each time unless the files that are "called" have been edited

	* run neighborhood creation file
	* merge with pincodes and student specific buffers // spatial join done using merge_studloc.py
	* identifies neighbours of each student
	 *   do "${stata}/subcode/14_1_neighbors_by_radii.do" // replaces cleaning_stud_loc_withbuffer.do
		 
	* calculates safety around a college	 
		do "${stata}/subcode/14_2_coll_nhood_saf.do"
		 
	* calculates overlap between sp route and cs routes
		*do "${stata}/subcode/14_3_overlap_gmaps_sproutes.do"
*-------------------------------------------------------------------------------*

		set more off
		cd "$safetyfirst"

	* combine data from full survey and the short survey
		use "${data}/coded/choiceset_all.dta", clear
		
		append using "${data}/coded/SS_choiceset.dta"

	* merge orginal travel mode information - "8 rickshaw" was changed to "11 walk" for route creation
		merge m:1 studentid using "${data}/coded/orig_mode.dta", keep (1 3) nogen

	*#* Number of students = 4,423
	*#* Number of delhi residents = 3,331
	
		forval i = 1/4{
			replace orig_B1a_m_`i'	= temp_orig_B1a_m_`i' if orig_B1a_m_`i'==""
		}

		replace d_fem = 0 if A3==1
		replace d_fem = 1 if A3==2																
	*##### do we need this?

	* clean up travel modes
		forval i = 1/4{
			replace	orig_B1a_m_`i'	=	"1 Auto"	if	orig_B1a_m_`i'	==	"1"
			replace	orig_B1a_m_`i'	=	"2 Car"	if	orig_B1a_m_`i'	==	"2"
			replace	orig_B1a_m_`i'	=	"3 Car pool"	if	orig_B1a_m_`i'	==	"3"
			replace	orig_B1a_m_`i'	=	"4 DTC bus"	if	orig_B1a_m_`i'	==	"4"
			replace	orig_B1a_m_`i'	=	"5 Metro"	if	orig_B1a_m_`i'	==	"5"
			replace	orig_B1a_m_`i'	=	"6 Motorcycle"	if	orig_B1a_m_`i'	==	"6"
			replace	orig_B1a_m_`i'	=	"7 Private Bus"	if	orig_B1a_m_`i'	==	"7"
			replace	orig_B1a_m_`i'	=	"8 Rickshaw"	if	orig_B1a_m_`i'	==	"8"
			replace	orig_B1a_m_`i'	=	"9 Scooter"	if	orig_B1a_m_`i'	==	"9"
			replace	orig_B1a_m_`i'	=	"10 Taxi/Uber"	if	orig_B1a_m_`i'	==	"10"
			replace	orig_B1a_m_`i'	=	"11 Walk"	if	orig_B1a_m_`i'	==	"11"
			replace	orig_B1a_m_`i'	=	"12 Train"	if	orig_B1a_m_`i'	==	"12"
			replace	orig_B1a_m_`i'	=	"12 Train"	if	orig_B1a_m_`i'	==	"12 Other (Indian Railways)"
			replace	orig_B1a_m_`i'	=	"12 Train"	if	orig_B1a_m_`i'	== "12 Other (specify)"
			replace	orig_B1a_m_`i'	=	"12 Train"	if	orig_B1a_m_`i'	== "12 Other (Train)"
		}

	* Dummies for mode usage 
	* Relevant only for ********student provided (sp)******* routes 
	* Code in line 730 onwards make these codes valid for gmap routes too
		replace d_auto=1 if orig_B1a_m_1==	"1 Auto"	|orig_B1a_m_2==	"1 Auto"	|orig_B1a_m_3==	"1 Auto"	|orig_B1a_m_4==	"1 Auto"

		replace d_car = 1 if orig_B1a_m_1==	"2 Car"	|orig_B1a_m_2==	"2 Car"	|orig_B1a_m_3==	"2 Car"	|orig_B1a_m_4==	"2 Car"
		replace d_car = 1 if orig_B1a_m_1==	"3 Car pool"	|orig_B1a_m_2==	"3 Car pool"	|orig_B1a_m_3==	"3 Car pool"	|orig_B1a_m_4==	"3 Car pool"

		replace d_bus=1 if orig_B1a_m_1==	"4 DTC bus"	|orig_B1a_m_2==	"4 DTC bus"	|orig_B1a_m_3==	"4 DTC bus"	|orig_B1a_m_4==	"4 DTC bus"
		replace d_bus=1 if orig_B1a_m_1==	"7 Private Bus"	|orig_B1a_m_2==	"7 Private Bus"	|orig_B1a_m_3==	"7 Private Bus"	|orig_B1a_m_4==	"7 Private Bus"

		replace d_metro = 1 if orig_B1a_m_1==	"5 Metro"	|orig_B1a_m_2==	"5 Metro"	|orig_B1a_m_3==	"5 Metro"	|orig_B1a_m_4==	"5 Metro"

		replace d_motorcycle=1 if orig_B1a_m_1==	"6 Motorcycle"	|orig_B1a_m_2==	"6 Motorcycle"	|orig_B1a_m_3==	"6 Motorcycle"	|orig_B1a_m_4==	"6 Motorcycle"

		replace d_rick = 1 if orig_B1a_m_1==	"8 Rickshaw"	|orig_B1a_m_2==	"8 Rickshaw"	|orig_B1a_m_3==	"8 Rickshaw"	|orig_B1a_m_4==	"8 Rickshaw"

		replace d_scooter =1 if orig_B1a_m_1==	"9 Scooter"	|orig_B1a_m_2==	"9 Scooter"	|orig_B1a_m_3==	"9 Scooter"	|orig_B1a_m_4==	"9 Scooter"

		replace d_uber=1 if orig_B1a_m_1==	"10 Taxi/Uber"	|orig_B1a_m_2==	"10 Taxi/Uber"	|orig_B1a_m_3==	"10 Taxi/Uber"	|orig_B1a_m_4==	"10 Taxi/Uber"

		replace d_walk=1 if orig_B1a_m_1==	"11 Walk"	|orig_B1a_m_2==	"11 Walk"	|orig_B1a_m_3==	"11 Walk"	|orig_B1a_m_4==	"11 Walk"

		replace d_train=1 if orig_B1a_m_1==	"12 Train"	|orig_B1a_m_2==	"12 Train"	|orig_B1a_m_3==	"12 Train"	|orig_B1a_m_4==	"12 Train"
	
	* Dummy for use of public transit (any form)
		gen d_transit = 0
		replace d_transit = 1 if (d_bus==1| d_metro==1|d_train==1)

		local mode_list auto bus car metro motorcycle scooter rick walk train
		foreach mode of local mode_list{
			replace d_`mode' = 0 if d_`mode'==.
		}
								
	* d_onlyladies
		tab B4
		replace B4 = "3" if B4=="metro"
		destring B4, replace
		replace d_onlyladies = 1 if B4==1 & d_fem==1 & d_metro==1
		replace d_onlyladies = . if d_fem==0
		replace d_onlyladies = . if d_metro==0


	* Number of cars
		replace B9_a = "" if B9_a=="."
		replace B9_a = "0" if B9_a =="in b3 written i have no car" 
		destring B9_a, replace
		replace B9_a = 0 if B9_a==. // assume missings = 0. somce missings were entered as "-" in most cases

	* Drop students that are not complete
		drop if notcomplete == 1
		
	* Wealth index
		do "${stata}/subcode/14_4_wealth_index"
		
		merge m:1 studentid using "${data}/coded/wealth_index.dta"
		drop _merge
	
	* 	right now the data is at the student college major level, what we need for all future analysis 
	* 	is data at the college student id level
	* 	for benchmark analysis and safety measures robustness we keep only chosen major
	* 	for robustness related to major choice, we keep routes associated with additional majors too

	// created in alldata_analysis
		drop if A1_co==. // 5 students for which A1_co and A2 are missing are dropped
		isid studentid A1_co A2
	
	/************ 11/11/2021: 
	I think we need students complete choice set - all major, all colleges within the majors, all routes within the college. 
	Now we are trying to understand the choice across majors and college
	
	* if for a given college (with the same associated route choices) the student chooses major x vs. major y, and our quality 
	* measure varies by major within a college, then we know they care more/less about quality
	
	The reason we kept only the additional colleges in alldata_analysis is to reduce the number of new routes that we had to compute.
	For the mixed logit, we need to have all the available choices. 
	
	// keep all chosen major observations and the additional colleges added from other majors being in the choice set
	keep if chosen_major == A2 | match_other==.
	
	// now there are duplicate colleges across additional majors, that need to be removed
	sort studentid A1_co additional_major
	by studentid A1_co: gen dupco = 1 if _n==1 // the duplicated college code appears as missing
	
	drop if match_other ==. & dupco==.
	*/
	*----
	//bys studentid A1_co: gen dupco_chosen = 1 if _n==1 & chosen_major==A2
	//replace dupco_chosen = 0 if chosen_major!=A2
	
	* Route attributes from merging_routes.do
		joinby studentid A1_co using "$routes/all_app_withSS_nondelhires"

		isid studentid A1_co A2 route_mode alt
		
		gen chosen = 0
		tostring A1_co, replace
		replace chosen = 1 if A1_co==A1 & A2 == chosen_major & route_mode == "sp"
	//destring A1_co, replace

	* Find sdist to each college
		gen temp_dist = route_dist if route_mode == "walking"
		bys studentid A1_co: egen sdist = min(temp_dist)
		drop temp_dist
		replace sdist = sdist/1000
		lab var sdist "shortest walking distance in kilometres"

	* Route time in minutes : as given by google
		replace route_time = route_time/60
		lab var route_time "route time in minutes"

	* Route time calc in minutes: sum of leg times, more accurate according to Mike since Google builds buffers of waiting time etc.
		replace route_time_calc = route_time_calc/60
		lab var route_time_calc "route time calculated in minutes"

		local mode_list auto bus car metro motorcycle scooter rick walk train driving //uber
		foreach mode of local mode_list{
			replace route_time_`mode' = route_time_`mode'/60
			lab var route_time_`mode' "route_time_`mode' in minutes"
		}

	* dominant mode for each route
	* calculated for both sp routes and gmap routes

	* dummies for dom_mode
	* d_dom_driving
	* d_dom_metro
	* d_dom_bus
	* d_dom_walk

	replace dom_mode = "5 Metro" if studentid == "18_433" //manual correction
	replace dom_mode = "2 Car" if studentid == "18_599"

	gen d_dom_auto=0
	replace d_dom_auto=1 if dom_mode==	"1 Auto"

	gen d_dom_car = 0
	replace d_dom_car = 1 if dom_mode==	"2 Car"
	replace d_dom_car = 1 if dom_mode==	"3 Car pool"

	gen d_dom_bus = 0
	replace d_dom_bus=1 if dom_mode==	"4 DTC bus"	
	replace d_dom_bus=1 if dom_mode==	"7 Private Bus"	
	replace d_dom_bus=1 if dom_mode==	"BUS"	

	gen d_dom_metro=0
	replace d_dom_metro = 1 if dom_mode==	"5 Metro"	
	replace d_dom_metro = 1 if dom_mode==	"SUBWAY"

	gen d_dom_motorcycle=0
	replace d_dom_motorcycle=1 if dom_mode==	"6 Motorcycle"

	gen d_dom_rick = 0
	replace d_dom_rick = 1 if dom_mode==	"8 Rickshaw"

	gen d_dom_scooter =0
	replace d_dom_scooter =1 if dom_mode==	"9 Scooter"	

	gen d_dom_uber=0
	replace d_dom_uber=1 if dom_mode==	"10 Taxi/Uber"

	gen d_dom_walk = 0
	replace d_dom_walk=1 if dom_mode==	"11 Walk"
	replace d_dom_walk = 1 if dom_mode==	"WALKING"

	gen d_dom_train = 0
	replace d_dom_train = 1 if dom_mode=="12 Train"
	replace d_dom_train = 1 if dom_mode=="HEAVY RAIL"|dom_mode=="HEAVY_RAIL"

	gen d_dom_driving = 0
	replace d_dom_driving= 1 if dom_mode=="DRIVING"
	replace d_dom_driving=1 if d_dom_car==1| d_dom_auto==1|d_dom_motorcycle==1 ///
								|d_dom_scooter==1|d_dom_uber==1
								
	gen d_dom_transit = 0
	replace d_dom_transit = 1 if d_dom_bus==1| d_dom_metro==1| dom_mode=="HEAVY RAIL"| dom_mode=="12 Train"|dom_mode=="HEAVY_RAIL"

	* dom_mode_agg
		gen dom_mode_agg = "driving" if d_dom_driving==1
		replace dom_mode_agg = "walking" if d_dom_walk==1
		replace dom_mode_agg = "transit" if d_dom_transit==1

	* mode to match with gmaps route_mode
	* any route featuring a transit option is trated as a transit route
		gen modematch_gmaps = "driving" if d_dom_driving==1 & d_transit==0
		replace modematch_gmaps = "walking" if d_dom_walk==1 & d_transit==0
		replace modematch_gmaps = "transit" if d_dom_transit==1 | d_transit==1

	* travel with somebody
		gen d_travelwith = 0
		replace d_travelwith = 1 if B8_a=="1"|B8_a=="2"
		lab var d_travelwith "travels with someone always or mostly"
		

	* monthly route cost (in Rs.)
	* C14 - days in a week the student attends college
		bys A1 A2 A8: egen mean_C14= mean(C14)

		replace C14 = mean_C14 if C14==.
		mdesc C14
		replace C14= round(C14) // rounding to nearest integer - rounds up i.e. 4.5 => 5
		
	* replace with 6 days if still missing
		replace C14 = 6 if C14==.

	* train season ticket: 
		* fares: https://nfr.indianrailways.gov.in/view_section.jsp?fontColor=black&backgroundColor=LIGHTSTEELBLUE&lang=0&id=0,2,399,406
		* concessiona: https://nfr.indianrailways.gov.in/view_section.jsp?fontColor=black&backgroundColor=LIGHTSTEELBLUE&lang=0&id=0,2,399,417
			* General Category - 50% in 2nd and SL class & 50% in MST and QST
			* SC/ST Category - 75% in 2nd and SL class & 75% in MST and QST
			* Girls up to Graduation and boys up to 12th standard (including students of Madrasa) between home & school (MST) - Free second class MST.
			* Conditional on the age of students, to whom the tickets are issued, should not exceed 25 years in the case of a student in general, 27 years in the case of students 
			* belonging to the Scheduled Castes/Tribes and 35 years in the case of Research Scholars.  

	* Discount factor by social category		
		gen scst_mult = 0.5 // general category and obc
		replace scst_mult = 0.25 if (A6=="2"|A6=="3") // sc and st

		gen rail_cost = 0
		replace rail_cost = 60 if max_rail_dist<=11000 
		replace rail_cost = 75 if  max_rail_dist>11000 & max_rail_dist<=16000
		replace rail_cost = 90 if  max_rail_dist>16000 & max_rail_dist<=21000
		replace rail_cost = 105 if  max_rail_dist>21000 & max_rail_dist<=31000
		replace rail_cost = 120 if  max_rail_dist>31000 & max_rail_dist<=36000
		replace rail_cost = 135 if  max_rail_dist>36000 & max_rail_dist<=41000
		replace rail_cost = 150 if  max_rail_dist>41000 & max_rail_dist<=46000
		replace rail_cost = 165 if  max_rail_dist>46000 & max_rail_dist<=51000
		replace rail_cost = 180 if  max_rail_dist>51000 & max_rail_dist<=56000
		replace rail_cost = 195 if  max_rail_dist>56000 & max_rail_dist<=66000
		replace rail_cost = 210 if  max_rail_dist>66000 & max_rail_dist<=71000
		replace rail_cost = 225 if  max_rail_dist>71000 & max_rail_dist<=76000
		replace rail_cost = 240 if  max_rail_dist>76000 & max_rail_dist<=81000
		replace rail_cost = 235 if  max_rail_dist>81000 & max_rail_dist<=86000
		replace rail_cost = 270 if  max_rail_dist>86000 & max_rail_dist<=96000
		replace rail_cost = 285 if  max_rail_dist>96000 & max_rail_dist<=101000
		replace rail_cost = 300 if  max_rail_dist>101000 & max_rail_dist<=111000
		replace rail_cost = 315 if  max_rail_dist>111000 & max_rail_dist<=116000
		replace rail_cost = 330 if  max_rail_dist>116000 & max_rail_dist<=126000
		replace rail_cost = 345 if  max_rail_dist>126000 & max_rail_dist<=136000
		replace rail_cost = 360 if  max_rail_dist>136000 & max_rail_dist<=141000 
		replace rail_cost = 375 if  max_rail_dist>141000 & max_rail_dist<=150000

	* Take the quarterly cost which is 2.7x the monthly cost => monthly cost with quarterly pass = 2.7/3 * monthly rate
		replace rail_cost = 0.9*rail_cost * scst_mult


	* Montly route cost = per trip route_cost * days in a week attend college* weeks in a month* 2 (home to coll and coll to home) + bus_opt* 115 
	* The bus_opt is created in calculating_route_saf file where we have travel leg information
	* If you take rickshaw, Rs. 10 is added to each part of thre trip
		gen m_route_cost = (route_cost + (d_rick*10)) * C14 * 4.33 * 2 + bus_opt * 115 + rail_cost // changed from 4 weeks to 4.33 weeks
 	
		replace m_route_cost = m_route_cost/1000
		lab var m_route_cost "Monthly route cost in '000 Rs."

		gen annual_route_cost = m_route_cost * 12
		lab var annual_route_cost "Annual route cost in '000 Rs."
		cap drop _merge

	* Absolute rank
		destring A1_co, replace
		cap drop _merge
		joinby A8 A2 A1_co using "${data}/coded/rank1_co_list", unmatched(master)
		drop rank_co
	
		isid studentid A1_co A2 route_mode alt
*************************************************

	* Dropping variables not in use
		drop E* S1* S2* S3* S4* d_S1* d_S2* d_S3* d_S4* C5_* Voc* subid* L* H* *_bof Raj* ///
		S5 S6 S7 S8 S9 Other S50 S51 S52 d_oneopt num_coapp d_par* Other1 Other2 Other3 ///
		 C6_a1 C6_a2 C6_a3 C6_a4 C6_a5 C6_a6 C6_a_* d_count* sub_count_rep d_accountancy d_biology ///
		 d_biotechnology d_business_studies d_chemistry d_computer_science d_economics d_english_core ///
		 d_english_elect d_geography d_hindi d_history d_home_science d_math d_philosphy ///
		 d_physical_education d_physics d_polsc d_psychology d_sociology d_other1 d_other2 ///
		 d_english d_arabic d_bengali d_businesslaw d_commerce d_engineeringdrawing d_engineeringgraphics ///
		 d_entrepreneurship d_evs d_hindicore d_hindi_elect d_ip d_it d_masscomm d_music d_mwt d_sanskrit ///
		 d_urdu d_finearts d_statistics d_agriculture d_dance d_fashionstud d_informationscience ///
		 d_data_processing d_persian d_journalism d_german d_pubad d_punjabi num_arts num_comm ///
		 num_science stream3 d_S5 d_S6 d_S7 d_S8 d_S9 d_S50 d_S51 numsub_written num_lang lang1 ///
		 lang2 lang3 diff_pcm diff_pcsm d_voc d_sub1 d_sub2 d_sub3 d_sub4 numsubid diff_withmath ///
		 diff_novoc diff_novoc_one bot_withmath_novoc num_comm_catb_rjc diff_polsc diff_econ ///
		 diff_hist diff_nophysed d_twoeng d_comm_catb_rjc d_acc d_mathem d_bs d_econ sum_comm ///
		 d_voc_psy_knc co_range ramanujan_econetc_acad ramanujan_arts_acad diff_C5_onevoc ///
		 sum_comm_lsr four min_comm d_voc_bof_rjc d_incs nums tot_nums 
		 
		 drop B1a_l* B9* B10 B11 C1 C2 C4 C6_a ///
		 C7_a C7_b C10 C11_a C11_b* C17_a C17_b D1 D2 D3* D4 D5* ne* subinsample x
		 
	save "${data}/coded/mid_DELETE.dta", replace
 
* number of students = 4,380
* number of students in delhi = 3,297
 
	* Merge with route overlap data - pre-matched with mode
	* From overlay_gmaps&sproutes.do
		drop _merge
		merge m:1 studentid A1_co route_mode modematch_gmaps using "$data/raw/routes/overlap_transit", keep(1 3) nogen
		rename prop_overlap po_transit
		rename route_time_gmaps rt_transit

		merge m:1 studentid A1_co route_mode modematch_gmaps using "$data/raw/routes/overlap_walking", keep(1 3) nogen
		rename prop_overlap po_walking
		rename route_time_gmaps rt_walking

		merge m:1 studentid A1_co route_mode modematch_gmaps using "$data/raw/routes/overlap_driving", keep(1 3) nogen

		replace prop_overlap =po_transit if modematch_gmaps=="transit"
		replace prop_overlap =po_walking if modematch_gmaps=="walking"

		replace route_time_gmaps = rt_transit if modematch_gmaps=="transit"
		replace route_time_gmaps = rt_walking if modematch_gmaps=="walking"

		drop po_* rt_* 

	* College fees data
		merge m:1 A1_co A2 using  "${data}/raw/College_fees", keep(3) nogen
		replace annual_fees = annual_fees/1000
		lab var annual_fees "annual fees in thousand rupees"

	* Number of colleges in student choice set
		drop numincs
		bys studentid A1_co: gen ccs = _n==1
		bys studentid: egen numincs = sum(ccs)
		drop ccs
		
	* Reported travel time
		gen route_time_rep = B1_c if B1_c!="."
		replace route_time_rep = B2_c if B1_c=="." & B2_c!="."
		destring route_time_rep, replace
		
	* C19 - What is the probability that you will work after marriage?
		replace C19 = 50 if C19==5
		replace C19 = 60 if C19==6
		replace C19 = 80 if C19==8

	* C20 - profession after 10 years
		replace C20 = lower(C20)
		replace C20 = trim(C20)

		gen d_parenting = 0
		replace d_parenting = 1 if regexm(C20, "wife")==1
		replace d_parenting = 1 if regexm(C20, "home")==1
		replace d_parenting = 1 if regexm(C20, "house")==1
		replace d_parenting = 1 if regexm(C20, "teacher")==1
		replace d_parenting = 1 if regexm(C20, "school")==1

	* College's nhood safety 
		merge m:1 A1_co using "${data}/coded/coll_nhood_safety.dta"

		drop if _m==2
		drop _m	

	* route_id
		sort A1_co A2 studentid route_mode alt, stable // these variables uniquely identify the observations
		gen route_id = _n 
		
	* Drop duplicate routes
		duplicates tag studentid A1_co A2 route_time_calc route_saf_mode m_route_cost d_shortsurvey, gen(tag_dups)
		tab tag_dups

	* This sorting ensures that always the same observations will be dropped
		sort studentid A1_co A2 tag_dups route_time_calc route_id

		by studentid A1_co A2 tag_dups route_time_calc: gen id = _n
		drop if tag_dups>0 & id>1
		drop id tag_dups

	* Weird C5 value
		replace C5 = 100 if C5>=100

	* Merge with route time correction file - the route time correction was done by hand. the student reported route was found in google maps by hand.
	* Excel file with all details available on request.
		cap drop _m
		merge m:1 studentid using "$data/raw/routes/route_time_correction_byhand.dta"
		drop if studentid == ""
		drop _m
		isid studentid A1_co A2 route_mode alt
	* Drop womenonly colleges from male student's choice set
		drop if d_fem== 0 & womenonly==1

	* There are some transit routes that are all walking
	* Changing their classification to walking
	//assert route_time_calc == route_time_walk if route_mode=="transit" & d_dom_bus==0 & d_dom_metro==0 & d_dom_train==0 & d_dom_walk==1
	replace alt = 66 if route_time_calc == route_time_walk & route_mode=="transit" & d_dom_bus==0 & d_dom_metro==0 & d_dom_train==0 & d_dom_walk==1
	replace route_mode = "walking" if route_time_calc == route_time_walk & route_mode=="transit" & d_dom_bus==0 & d_dom_metro==0 & d_dom_train==0 & d_dom_walk==1
	//assert d_dom_bus==1| d_dom_metro==1| d_dom_train==1 if route_mode=="transit" 

	* # of students = 4,358
	* # shortsurvey = 499
	* # number of delhi residents = 2,776 ( female = 1,801 male = 975) 
	* 28/12: 2757 (female = 1,789)
	
		save "${data}/coded/preadjust_updated.dta",replace

		keep if d_shortsurvey==.					

	** delete						
	//keep if studentid ==  "14_056" | studentid ==  "14_470" | ///
	//		studentid ==  "14_495" | studentid ==  "18_314" | studentid ==  "39_351" | ///
	//		studentid ==  "39_471" | studentid ==  "52_423" | studentid ==  "52_429" | ///
	//		studentid ==  "60_255" | studentid ==  "60_546" | studentid ==  "63_208"
	** delete						
						
********************************************************************************
	* number of students = 3,859 = 2,776 (delhires) + 1,083 (non-delhires)
	* 28/12: delhi residents = 2757 + 1058 non delhi residents

		* pre-correction difference between reported time and route_time_calc
			gen pre_diff = route_time_rep - route_time_calc if chosen==1

		* replace route time of sp route with closest cs route
		* that has the same dominant mode i.e. transit
		* and we do this only for routes that have atleast one leg on the bus
			replace route_time_calc = route_time_gmaps if route_mode=="sp" ///
					& prop_overlap>=0.60  & route_time_gmaps!=.  ///
					& d_bus==1 ///
											// $rt> route_time_gmaps
											//& d_metro==0 ///
											
											//
											
			replace route_time_calc = route_time_gmaps_hand if route_mode=="sp" & d_bus==1 ///
					& prop_overlap<0.6 & route_time_gmaps_hand!=. //
													// $rt> route_time_gmaps_hand
						
		* post correction difference between reported time and  route_time_calc
			gen post_diff = route_time_rep - route_time_calc if chosen==1
						
		* drop routes that are longer than 228mins!
			su route_time_calc if chosen==1, d
			drop if route_time_calc>= 240 //`r(p99)'
						
			bys studentid: egen max_ch = max(chosen)
			drop if max_ch == 0
			drop max_ch
		* number of students = 3,819 = 2,747 (delhires) and 1,072 (non-delhires)
						
		* exclude walking routes that take longer than 2h, here time is in minutes
			drop if route_mode=="walking" & route_time_calc>=120
			drop if route_time_walk>=120
						
			bys studentid: egen max_ch = max(chosen)
			drop if max_ch == 0
			drop max_ch
	* number of students = 3,784 = 2,729 (delhires) and 1,055 (non-delhires)						

						
		* drops routes that are dominantly walking route and are longer than 121 minutes 
		* drops 68 sp routes and 284 Google routes
//			su route_time_calc if d_dom_walk==1 & chosen==1, d					
//			drop if route_time_calc> `r(p95)' & d_dom_walk==1 				

//		* for students whom we dropped the chosen route based on time conditions above
//			bys studentid: egen max_ch = max(chosen)
//			drop if max_ch == 0 
						
	* final sample: 3,744 = 2,713 (delhires) and 1,031 (non-delhires)
						
*******************************************************************************	

	* route_time * female
		gen fem_route_time_calc = route_time_calc * d_fem

	* route_safety - STANDARDIZED
		rename route_saf_mode rSm
		su rSm
		//gen route_saf_mode = rSm/`r(sd)'
		//lab var route_saf_mode "route safety mode (in terms of SD)"
		egen route_saf_mode = std(rSm)
		lab var route_saf_mode "standardized route safety mode"

	* minimum of the area safety interacted with mode to capture 
	* "you are as safe as the least safe section of the route"
	* not weighted by harassment on mode 
		rename pca_safres_min psm
		egen ps_min  = std(psm)

	* minimum of (safety weighted by mode) --> used for robustness
		rename pca_safres_mode_min psmm
		egen psm_min = std(psmm)
		lab var psm_min "standardized psm_min"

	* modal route safety to capture the 
	* "you are as safe as you feel for most part of the route"
	* modal area safety
		rename pca_safres_modal psM
		egen ps_modal = std(psM)

	* modal (safety weighted by mode harassment) --> used for robustness
		rename pca_safres_mode_modal psmM
		egen psm_modal = std(psmM)
		lab var psm_modal "standardized psm_modal"

	* missing values replaced by mean values by gender - 3 missing values for men and 2 for women
	* need to be changed because matlab doesn't like missing values, the other option would be to drop them.
		su psm_modal if d_fem==0
		replace psm_modal = `r(mean)' if psm_modal ==. & d_fem==0

		su psm_modal if d_fem==1
		replace psm_modal = `r(mean)' if psm_modal ==. & d_fem==1


	* robustness safety measures
		* excl feeling
			rename excl_feeling ef
			rename mode_excl_feeling mef

			egen excl_feeling = std(ef)

			egen mode_excl_feeling = std(mef)
			lab var mode_excl_feeling "standardized mode_excl_feeling"

		* gender usage
			rename gender_usa gu
			rename mode_gender_usa mgu

			egen gender_usa = std(gu)
			egen mode_gender_usa = std(mgu)
			lab var mode_gender_usa "standardized mode_gender_usa"

		* light
			rename light li
			rename mode_light ml

			egen mode_light = std(ml)
			lab var mode_light "standardized mode_light"

		* open
			rename open op
			rename mode_open mo

			egen mode_open = std(mo)
			lab var mode_open "standardized mode_open"

		* visibility
			rename visibility vis
			rename mode_visibility mv

			egen mode_visibility = std(mv)
			lab var mode_visibility "standardized mode_visibility"

		* path
			rename path pa
			rename mode_path mp

			egen mode_path = std(mp)
			lab var mode_path "standardized mode_path"

		* security
			rename security sec
			rename mode_security ms

			egen mode_security = std(ms)
			lab var mode_security "standardized mode_security"

		* excl transport
			rename excl_transport et
			rename mode_excl_transport met

			egen excl_transport = std(et)
			egen mode_excl_transport = std(met)
			lab var mode_excl_transport "standardized mode_excl_transport"

		*crowd
			rename crowd cr
			rename mode_crowd mc

			egen mode_crowd = std(mc)
			lab var mode_crowd "standardized mode_crowd"

		* route safe mode taking into account mode usage	
			rename route_saf_mode_usage rsmU

			egen route_saf_mode_usage = std(rsmU)
			lab var route_saf_mode_usage "standardized route safe more taking into account usage"

			forval i = 2/6{
				rename route_saf_mode_usage`i' rsmU`i'

				egen route_saf_mode_usage`i' = std(rsmU`i')
				lab var route_saf_mode_usage`i' "standardized route safe more taking into account usage"
			}
		
			forval j = 500(1000)1500{
				rename grid_`j'_route_saf_mode g_`j'_rsm
				egen grid_`j'_route_saf_mode = std(g_`j'_rsm)
				lab var grid_`j'_route_saf_mode "standardized route safe mode using extrapolated surface `j'm"
			}
	
		* arrival rate
			rename route_saf_arr_rate3 rarr
			egen route_saf_arr_rate3 = std(rarr)
			lab var route_saf_arr_rate3 "standardized route_saf_arr_rate3"
	
	* create interaction of route vars with individual characteristics
		local rt_list route_saf_mode route_saf_mode_usage m_route_cost sdist first_co
		foreach rt of local rt_list{
			gen fem_`rt' = d_fem * `rt'
		}

	* label variables for tables
		//lab var route_saf_mode_sdist "Safety x Distance" 
		lab var m_route_cost "Route cost ('000 Rs.)"
		lab var fem_m_route_cost "Cost x Female"
		lab var route_time "Route time (mins)"
		//lab var route_time_d_fem "Time x Female"
		lab var sdist "Shortest distance (kms.)"
		lab var fem_sdist "Distance x Female"
		lab var first_co "College Quality"
		lab var fem_first_co "Quality x Female"

********************************************************************************

	lab var route_saf_mode "Route safety"
	lab var fem_route_saf_mode "Safety x Female"
							
	destring A1_co, replace
	cap drop _merge
	joinby A8 A2 A1_co using "${data}/coded/rank1_co_list", unmatched(master)
	drop rank_co
	drop if studentid==""

	bys studentid: gen stud_firstob = 1 if _n==1
	lab var stud_firstob "first observation of student"

	* dominant mode
		gen d_dom_transit_fem = d_dom_transit* d_fem
		gen d_dom_driving_fem = d_dom_driving* d_fem
		gen d_dom_transit_tw = d_dom_transit* d_travelwith
		gen d_dom_driving_tw = d_dom_driving* d_travelwith

		gen travelwith_route_time_calc = d_travelwith* route_time_calc

		gen cost_putime = m_route_cost/route_time_calc
		gen fem_cost_putime = cost_putime * d_fem

		replace dom_mode_agg = "1" if dom_mode_agg=="transit"
		replace dom_mode_agg = "2" if dom_mode_agg=="driving"
		replace dom_mode_agg = "3" if dom_mode_agg=="walking"
		destring dom_mode_agg, replace
		lab define dom_mode_lab 1 transit 2 driving 3 walking 
		lab val dom_mode_agg dom_mode_lab

		gen fem_route_time_driving = route_time_driving * d_fem
		gen fem_route_time_bus = route_time_bus * d_fem
		gen fem_route_time_metro = route_time_metro * d_fem
		gen fem_route_time_walk = route_time_walk * d_fem
		gen fem_route_time_train = route_time_train * d_fem

		gen route_time_transit = route_time_bus+ route_time_metro+ route_time_train
		gen fem_route_time_transit = d_fem * route_time_transit

		cap drop _merge

*************
* Ses index *
*************
	su ses_ind, d
	gen highlow_ses = 0 if ses_ind<`r(p50)'
	replace highlow_ses = 1 if ses_ind>=`r(p50)'

	* interactions
		gen m_route_cost_ses = m_route_cost*ses_ind
		gen fem_m_route_cost_ses = m_route_cost * ses_ind * d_fem
		gen route_time_calc_ses = route_time_calc * ses_ind
		gen fem_route_time_calc_ses = route_time_calc * ses_ind * d_fem
		gen route_saf_mode_ses = route_saf_mode*ses_ind
		gen fem_route_saf_mode_ses = route_saf_mode * ses_ind * d_fem
		gen rank_1co_ses = rank_1co * ses_ind
		gen fem_rank_1co_ses = rank_1co * ses_ind * d_fem

*********
* Score *
*********
	gen highlow_score = .
	su C5, d
	replace highlow_score = 0 if C5<`r(p50)'
	replace highlow_score = 1 if C5>=`r(p50)'

***************
* Aspirations *
***************
		replace C19 = C19/100
		lab var C19 "Pr of working after marriage - 0 to 1"

		su C19, d
		gen highlow_asp = 0 if C19<`r(p50)'
		replace highlow_asp = 1 if C19>=`r(p50)'

	* interaction with C19
		gen route_saf_mode_asp = route_saf_mode*C19
		gen fem_route_saf_mode_asp = route_saf_mode*C19 * d_fem
		gen rank_1co_asp = rank_1co*C19
		gen fem_rank_1co_asp = rank_1co * C19 * d_fem

		gen asp_m_route_cost = C19 *m_route_cost
		gen asp_route_time_calc = C19 * route_time_calc
		gen asp_route_saf_mode = C19 * route_saf_mode
		gen asp_rank_1co = C19 * rank_1co

	gen num=1 

	merge m:1 A1_co using "${data}/raw/college_descriptives.dta", nogen keep(3) 

	* generate a dom mode variable to compare across sp and gmaps route
		gen dom_mode_comparable = dom_mode
		replace dom_mode_comparable = "BUS" if dom_mode=="4 DTC bus"| dom_mode =="7 Private Bus"
		replace dom_mode_comparable = "DRIVING" if dom_mode=="1 Auto"| dom_mode =="10 Taxi/Uber"| dom_mode=="2 Car"| dom_mode =="3 Car pool" ///
										|dom_mode =="6 Motorcycle"| dom_mode=="9 Scooter"
		replace dom_mode_comparable = "HEAVY_RAIL" if dom_mode=="12 Train"
		replace dom_mode_comparable = "SUBWAY" if dom_mode=="5 Metro"
		replace dom_mode_comparable = "WALKING" if dom_mode=="11 Walk"

		gen d_dmc_bus = 0
		replace d_dmc_bus = 1 if dom_mode_comparable =="BUS"

		gen d_dmc_driving = 0
		replace d_dmc_driving = 1 if dom_mode_comparable =="DRIVING"

		gen d_dmc_train = 0
		replace d_dmc_train = 1 if dom_mode_comparable =="HEAVY_RAIL"

		gen d_dmc_metro = 0
		replace d_dmc_metro = 1 if dom_mode_comparable =="SUBWAY"

		gen d_dmc_walking = 0
		replace d_dmc_walking = 1 if dom_mode_comparable =="WALKING"

	* recoding the mode dummies to be applicable for potential routes too
		local mode_list auto bus car metro motorcycle scooter train walk
		foreach mode of local mode_list{
			replace d_`mode' = 0 if chosen==0
			replace d_`mode' = 1 if route_time_`mode'>0
		}

		gen d_driving = 0
		replace d_driving = 1 if (d_auto==1| d_uber==1| d_car==1 | d_motorcycle==1| d_scooter==1) & chosen==1
		replace d_driving = 1 if chosen==0 & route_mode=="driving"

		gen d_dmc_transit = 0
		replace d_dmc_transit = 1 if d_dmc_bus==1| d_dmc_train==1| d_dmc_metro==1

		* ses and C5 as deviations from the mean so that in the U model
		* the coefficient on S, Q, T and C are for a student with average
		* ses_ind (for that gender) and average high school score
		
			su ses_ind if chosen==1 & d_fem==1
			gen ses_ind_dev = ses_ind - r(mean) if d_fem==1
			
			su C5 if chosen == 1 & d_fem==1
			gen C5_dev = C5 - r(mean) if d_fem==1
			
			su ses_ind if chosen==1 & d_fem==0
			replace ses_ind_dev = ses_ind - r(mean) if d_fem==0
			
			su C5 if chosen == 1 & d_fem==0
			replace C5_dev = C5 - r(mean) if d_fem==0
			
		* add interactions
			gen sesd_safety = ses_ind_dev* route_saf_mode
			gen sesd_quality = ses_ind_dev* first_co
			gen sesd_time = ses_ind_dev* route_time_calc
			gen sesd_cost = ses_ind_dev* m_route_cost
			
			gen C5d_safety = C5_dev* route_saf_mode
			gen C5d_quality = C5_dev* first_co
			gen C5d_time = C5_dev* route_time_calc
			gen C5d_cost = C5_dev* m_route_cost
	
			* how much of the college quality is stable over time, use previous years quality as
		* a control for robustness regression
		
		merge m:1 A1_co A2 A8 using "${data}/coded/first_co_t_1", keep(1 3) nogen
			
	save "${data}/coded/data_postclean_updated_final", replace 

	* # students = 3,787
	* # students in delhi = 2,732
	* # students from postclean = 2,713


	local mode_list auto bus car motorcycle scooter metro rick walk train
	foreach mode of local mode_list{
		* route level time variable by mode
			egen tot_num_`mode' = total(route_num_trips_`mode') if chosen==1 & d_delhires==1
			egen fem_tot_num_`mode' = total(route_num_trips_`mode') if chosen==1 & d_delhires==1 & d_fem==1
	}

	egen total_trips = rowtotal(tot_num_auto tot_num_bus tot_num_car ///
		tot_num_motorcycle tot_num_scooter tot_num_metro tot_num_rick tot_num_walk tot_num_train)
		lab var total_trips "total trips by all delhi residents across modes"

	egen fem_total_trips = rowtotal(fem_tot_num_auto fem_tot_num_bus fem_tot_num_car ///
		fem_tot_num_motorcycle fem_tot_num_scooter fem_tot_num_metro fem_tot_num_rick fem_tot_num_walk fem_tot_num_train)
		lab var fem_total_trips "total trips by all FEMALE delhi residents across modes"	
		
	local mode_list auto bus car motorcycle scooter metro rick walk train
	foreach mode of local mode_list{
		 
		su total_trips if chosen== 1 & d_delhires==1
		local total_trips = `r(mean)'
		
		su tot_num_`mode' if chosen== 1 & d_delhires==1
		local num_trips_`mode' = `r(mean)'
		
		di "prop_`mode' = `num_trips_`mode''/`total_trips'"
		
		su fem_total_trips if chosen== 1 & d_delhires==1 & d_fem==1
		local fem_total_trips = `r(mean)'
		
		su fem_tot_num_`mode' if chosen== 1 & d_delhires==1 & d_fem==1
		local fem_num_trips_`mode' = `r(mean)'
		
		di "prop_`mode' for females = `fem_num_trips_`mode''/`fem_total_trips'"
		
	}	

* relevant section from "alldata_prep_updated2.do" for the MC simulation
		
	* dummy for use of public transit (any form)
		gen d_transit = 0
	
	* route attributes
	
	isid studentid A1_co A2 route_mode alt
	
	* find sdist to each college
		gen temp_dist = route_dist if route_mode == "walking"
		bys studentid A1_co: egen sdist = min(temp_dist)
		drop temp_dist
		replace sdist = sdist/1000
		lab var sdist "shortest walking distance in kilometres"

	* route time in minutes : as given by google
		replace route_time = route_time/60
		lab var route_time "route time in minutes"

	* route time calc in minutes: sum of leg times, more accurate according to Mike since Google builds buffers of waiting time etc.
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

		gen d_dom_bus = 0
		replace d_dom_bus=1 if dom_mode==	"BUS"	

		gen d_dom_metro=0
		replace d_dom_metro = 1 if dom_mode==	"SUBWAY"

		gen d_dom_walk = 0
		replace d_dom_walk = 1 if dom_mode==	"WALKING"

		gen d_dom_train = 0
		replace d_dom_train = 1 if dom_mode=="HEAVY RAIL"|dom_mode=="HEAVY_RAIL"

		gen d_dom_driving = 0
		replace d_dom_driving= 1 if dom_mode=="DRIVING"
		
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


	* train season ticket: 
		* fares: https://nfr.indianrailways.gov.in/view_section.jsp?fontColor=black&backgroundColor=LIGHTSTEELBLUE&lang=0&id=0,2,399,406
		* concessiona: https://nfr.indianrailways.gov.in/view_section.jsp?fontColor=black&backgroundColor=LIGHTSTEELBLUE&lang=0&id=0,2,399,417
			* General Category - 50% in 2nd and SL class & 50% in MST and QST
			* SC/ST Category - 75% in 2nd and SL class & 75% in MST and QST
			* Girls up to Graduation and boys up to 12th standard (including students of Madrasa) between home & school (MST) - Free second class MST.
			* Conditional on the age of students, to whom the tickets are issued, should not exceed 25 years in the case of a student in general, 27 years in the case of students 
			* belonging to the Scheduled Castes/Tribes and 35 years in the case of Research Scholars.  

	* discount factor by social category		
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

	* take the quarterly cost which is 2.7x the monthly cost => monthly cost with quarterly pass = 2.7/3 * monthly rate
	replace rail_cost = 0.9*rail_cost * scst_mult


	* montly route cost = per trip route_cost * days in a week attend college* weeks in a month* 2 (home to coll and coll to home) + bus_opt* 115 
	* the bus_opt is created in calculating_route_saf file where we have travel leg information
	* if you take rickshaw, Rs. 10 is added to each part of thre trip
	
	* assuming the day in a week that the student attends college (C14) is 5
	
	gen m_route_cost = (route_cost) * 5 * 4.33 * 2 + bus_opt * 115 + rail_cost // changed from 4 weeks to 4.33 weeks
		
	replace m_route_cost = m_route_cost/1000
	lab var m_route_cost "Monthly route cost in '000 Rs."

	gen annual_route_cost = m_route_cost * 12
	lab var annual_route_cost "Annual route cost in '000 Rs."
	cap drop _merge

	* absolute rank
		destring A1_co, replace
		cap drop _merge
		joinby A8 A2 A1_co using "$safetyfirst/data/coded/rank1_co_list", unmatched(master)
		rename rank_co first_co	
		drop if first_co==.

	/* college fees data
	merge m:1 A1_co A2 using  "$safetyfirst/data/raw/College_fees", keep(3) nogen
	replace annual_fees = annual_fees/1000
	lab var annual_fees "annual fees in thousand rupees"
	
	* college's nhood safety 
		drop _m
		merge m:1 A1_co using "$safetyfirst/data/coded/coll_nhood_safety.dta"

		drop if _m==2
		drop _m	
*/

	* route_id
		sort A1_co A2 studentid route_mode alt, stable // these variables uniquely identify the observations
		gen route_id = _n 

		
	* drop duplicate routes
	duplicates tag studentid A1_co A2 route_time_calc route_saf_mode m_route_cost, gen(tag_dups) // removed d_shortsurvey
	tab tag_dups

	* this sorting ensures that always the same observations will be dropped
	sort studentid A1_co A2 tag_dups route_time_calc route_id

	by studentid A1_co A2 tag_dups route_time_calc: gen id = _n
	drop if tag_dups>0 & id>1
	drop id tag_dups

	* weird C5 value
	replace C5 = 100 if C5>=100	
	
	* women's only colleges dropped in the main do file mc_simulation2, to keep dataset size small
	
	* there are some transit routes that are all walking
	* changing their classification to walking
	//assert route_time_calc == route_time_walk if route_mode=="transit" & d_dom_bus==0 & d_dom_metro==0 & d_dom_train==0 & d_dom_walk==1
	replace route_mode = "walking" if route_time_calc == route_time_walk & route_mode=="transit" & d_dom_bus==0 & d_dom_metro==0 & d_dom_train==0 & d_dom_walk==1
	//assert d_dom_bus==1| d_dom_metro==1| d_dom_train==1 if route_mode=="transit" 
	

	* route_safety - STANDARDIZED
	rename route_saf_mode rSm
	su rSm
	//gen route_saf_mode = rSm/`r(sd)'
	//lab var route_saf_mode "route safety mode (in terms of SD)"
	egen route_saf_mode = std(rSm)
	lab var route_saf_mode "standardized route safety mode"
	
	* line 680 in alldata_prep_updated2
	destring A1_co, replace
	cap drop _merge
	/*joinby A8 A2 A1_co using "$safetyfirst/data/coded/rank1_co_list", unmatched(master)
	drop rank_co*/
	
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

	gen d_dmc_transit = 0
	replace d_dmc_transit = 1 if d_dmc_bus==1| d_dmc_train==1| d_dmc_metro==1

	 
	

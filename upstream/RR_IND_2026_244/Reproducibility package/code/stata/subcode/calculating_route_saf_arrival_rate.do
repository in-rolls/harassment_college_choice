*****************************************************
* used in routecs                                	*
* cleans up the routefiles                          *
* creates route level safety score using pca_safres *
* adds leg cost for metro and heavy rail routes		*
*****************************************************

* note: "studentid A1_co route_mode alt" identifies a route
drop shape

********
//drop fid_idw_po id

rename student_id studentid
tostring studentid, replace

rename gridcode pca_safres // this is in thousands right now
//replace pca_safres = pca_safres/10 // now in hundreds
// now pca_safres varies from 0 to 30 //0

rename dest_code A1_co
rename route_depa B1_b
//drop route_end // same as A1_co
lab var route_time "route time in secs"
rename version alt
replace alt = subinstr(alt, "alt", "",.)
lab var route_mode "route mode category"
replace route_mode = subinstr(route_mode, "g*", "",.)
lab var route_cost "route cost in Rs. per trip"
//drop route_star // same as A9, obtainable from simple merge on studentid
lab var leg_cost "leg cost in Rs."
rename mode leg_mode
replace leg_mode = subinstr(leg_mode, "g*", "",.)
// the combination of route mode and leg mode tell you if its sp or gmaps
// and what is the exact mode of transport
lab var leg_time "leg time in secs"
rename leg_distan leg_dist
lab var leg_dist "leg distance in metres"

bys studentid A1_co route_mode alt: egen tot_int_len = sum(int_length)

** calculate time_pm for arrival rate calculations

bys fid_idw_po id pca_safres A1_co route_time alt route_mode leg_mode leg_time int_length tot_int_len: gen numid = _n

bys A1_co alt route_mode leg_mode: gen x = 1 if numid==1
bys A1_co alt route_mode leg_mode: egen num_pixel_mode = total(x)
gen time_pm = leg_time/num_pixel_mode //this makes sense because the travel time used 
					// in estimation is route_time_calc which is the sum of leg_time
gen time_pm_min = time_pm/60
drop fid_idw_po id 


* harassment rate by pixel and mode used as the weight in safety measure
	merge m:1 leg_mode using "$safetyfirst/data/coded/for_lambda_p_m", keep(1 3) nogen
	
	// cell level/ lambda_pm claulated
	// pixel 1 has ar of 1/hour and you spend 30mins here
	// pixel 2 has ar of 2/ hour and you spend 15 mins here
	// total forr route should be = 1*0.5 +2*0.25 = 1 per hour
	gen arrival_rate1 = alpha1_mode * pca_safres // lambda_pm
	gen arrival_rate2 = alpha2_mode * pca_safres
	gen arrival_rate3 = alpha3_mode * pca_safres
	
	// 1. probability of at least one arrival during duration time_pm
	gen minus_ar1 = -1 * arrival_rate1
	gen minus_ar1_time = minus_ar1 * time_pm_min
	gen pr_harass1 = 1-exp(minus_ar1_time)
	
	gen cell_saf_arr_rate1 = (pca_safres*int_length* (1-pr_harass1))/tot_int_len

	bys studentid A1_co route_mode alt: egen route_saf_arr_rate1 = sum(cell_saf_arr_rate1)
	
	// 2. probability of at least one arrival during duration time_pm
	gen minus_ar2 = -1 * arrival_rate2
	gen minus_ar2_time = minus_ar2 * time_pm_min
	gen pr_harass2 = 1-exp(minus_ar2_time)
	
	gen cell_saf_arr_rate2 = (pca_safres*int_length* (1-pr_harass2))/tot_int_len

	bys studentid A1_co route_mode alt: egen route_saf_arr_rate2 = sum(cell_saf_arr_rate2)
	
	// 3. probability of at least one arrival during duration time_pm
	gen minus_ar3 = -1 * arrival_rate3
	gen minus_ar3_time = minus_ar3 * time_pm_min
	gen pr_harass3 = 1-exp(minus_ar3_time)
	
	gen cell_saf_arr_rate3 = (pca_safres*int_length* (1-pr_harass3))/tot_int_len
	
	* drop all vars created for arrival rate regression
	drop x numid num_pixel_mode time_pm
	
	bys studentid A1_co route_mode alt: egen route_saf_arr_rate3 = sum(cell_saf_arr_rate3) 

keep studentid A1_co route_* alt leg_time leg_cost leg_mode leg_dist leg_start leg_end route_star route_end

* keep route and leg level vars
duplicates drop

* keep only route level variables
keep studentid A1_co route_mode route_saf* alt 
duplicates drop studentid A1_co alt route_mode, force

// route_saf should also vary between 0 - 300

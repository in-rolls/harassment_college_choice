*****************************************************
* used in routecs                                	*
* cleans up the routefiles                          *
* creates route level safety score using pca_safres *
* adds leg cost for metro and heavy rail routes		*
*****************************************************

* note: "studentid A1_co route_mode alt" identifies a route
drop shape
drop fid_idw_po id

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

* leg cost, to be totalled to calculate the route cost when not given already
gen mode4 = 0
replace mode4 = 1 if leg_mode=="BUS"| leg_mode=="4 DTC bus"| leg_mode=="7 Private Bus"
bys studentid A1_co route_mode alt: egen bus_opt = max(mode4)
//gen mode5 = 0
//replace mode5 = 1 if leg_mode=="SUBWAY"

bys studentid A1_co route_mode alt: egen tot_int_len = sum(int_length)


/******************************************
* Mode wise harassment probabilities - 
* https://yourstory.com/2016/08/public-transport-sexual-harassment/
* also saved in safety data/Safecity_public transport_harassment_rates.pdf
* 40% harassment in bus
* 16% harassment in metros
* 14% car/taxi
* assume same for scooter/motorcycle
* 7% auto
* 5% train
* walking/Rickshaw same as base level sp data
*******************************************/
gen mode_saf=.

* for sp routes
replace mode_saf=	0.07	if leg_mode==	"1 Auto"
replace mode_saf=	0.14	if leg_mode==	"2 Car"
replace mode_saf=	0.14	if leg_mode==	"3 Car pool"
replace mode_saf=	0.4		if leg_mode==	"4 DTC bus"
replace mode_saf=	0.16	if leg_mode==	"5 Metro"
replace mode_saf=	0.14	if leg_mode==	"6 Motorcycle"
replace mode_saf=	0.4		if leg_mode==	"7 Private Bus"	
replace mode_saf=	0		if leg_mode==	"8 Rickshaw"		
replace mode_saf=	0.14	if leg_mode==	"9 Scooter"
replace mode_saf=	0.14	if leg_mode==	"10 Taxi/Uber"
replace mode_saf=	0		if leg_mode==	"11 Walk"
replace mode_saf=	0.05	if leg_mode==	"12 Train" // mistake** it was written 0.4

* for google created routes
replace mode_saf=	0.14	if leg_mode==	"DRIVING" // can be car, car pool, auto, motorcycle, scooter, taxi/uber
replace mode_saf=	0.4		if leg_mode==	"BUS"
replace mode_saf=	0.16	if leg_mode==	"SUBWAY"
replace mode_saf=	0		if leg_mode==	"WALKING"
replace mode_saf=	0.05	if leg_mode==	"HEAVY_RAIL" // changed from 0.4 based on article
replace mode_saf=	0.05	if leg_mode==	"HEAVY RAIL"

gen cell_saf = (pca_safres*int_length)/tot_int_len 
gen cell_saf_mode = (pca_safres*int_length* (1-mode_saf))/tot_int_len //%%%% multiply by safety of leg mode mode %%%%//
bys studentid A1_co route_mode alt: egen route_saf = sum(cell_saf)
lab var route_saf "dist weighted saf score calc using idw pca surface"

bys studentid A1_co route_mode alt: egen route_saf_mode = sum(cell_saf_mode)
lab var route_saf_mode "dist AND mode weighted saf score calc using idw pca surface"
drop cell_saf*

gen cell_saf_meanmode = (pca_safres*int_length* (1-0.1052824))/tot_int_len
bys studentid A1_co route_mode alt: egen route_saf_meanmode = sum(cell_saf_meanmode)
lab var route_saf_meanmode "dist AND mean mode harassment weighted saf score calc using idw pca surface"

* average h (mode_saf) across sample
gen wsum_mode_saf_int = (int_length/tot_int_len)*mode_saf
bys studentid A1_co route_mode alt: egen route_wsum_mode_saf = sum(wsum_mode_saf_int)

* taking into account mode usage *
* for sp routes
* assuming that the mode usage patterns in our data are the same as among those reporting using Safecity
* we can re-weight by passenger volumes such that the new weights are h_m/t_m where h_m is the rate of harassment in the mode and t_m is the travel or total usage of the mode by women
* in our case this means - for example, buses = 0.4/0.33
*
gen mode_saf_usage = 0.0601	if leg_mode==	"1 Auto"
replace mode_saf_usage=	0.0425	if leg_mode==	"2 Car"
replace mode_saf_usage=	0.0425	if leg_mode==	"3 Car pool"
replace mode_saf_usage=	0.0484	if leg_mode==	"4 DTC bus"
replace mode_saf_usage=	0.2523	if leg_mode==	"5 Metro"
replace mode_saf_usage=	0.0425	if leg_mode==	"6 Motorcycle"
replace mode_saf_usage=	0.0484	if leg_mode==	"7 Private Bus"	
replace mode_saf_usage=	0		if leg_mode==	"8 Rickshaw"		
replace mode_saf_usage=	0.0425	if leg_mode==	"9 Scooter"
replace mode_saf_usage=	0.0425	if leg_mode==	"10 Taxi/Uber"
replace mode_saf_usage=	0		if leg_mode==	"11 Walk"
replace mode_saf_usage=	0.4863	if leg_mode==	"12 Train"

* for google created routes
replace mode_saf_usage=	0.0425	if leg_mode==	"DRIVING" // can be car, car pool, auto, motorcycle, scooter, taxi/uber
replace mode_saf_usage=	0.0484	if leg_mode==	"BUS"
replace mode_saf_usage=	0.2523	if leg_mode==	"SUBWAY"
replace mode_saf_usage=	0		if leg_mode==	"WALKING"
replace mode_saf_usage=	0.4863	if leg_mode==	"HEAVY_RAIL" // changed from 0.4 based on article
replace mode_saf_usage=	0.4863	if leg_mode==	"HEAVY RAIL"

gen cell_saf_mode_usage = (pca_safres*int_length* (1-mode_saf_usage))/tot_int_len //%%%% multiply by safety of leg mode mode %%%%//

bys studentid A1_co route_mode alt: egen route_saf_mode_usage = sum(cell_saf_mode_usage)
lab var route_saf_mode_usage "dist AND mode weighted saf score calc using idw pca surface a/cg for usage/ rapid dd estimation data for trips"
drop cell_saf*



* using full survey for all students - dominant modes
	gen mode_saf_usage6 = 0.1689	if leg_mode==	"1 Auto"
	replace mode_saf_usage6=	0.1775	if leg_mode==	"2 Car"
	replace mode_saf_usage6=	0.1775	if leg_mode==	"3 Car pool"
	replace mode_saf_usage6=	0.2119	if leg_mode==	"4 DTC bus"
	replace mode_saf_usage6=	0.0753	if leg_mode==	"5 Metro"
	replace mode_saf_usage6=	0.1775	if leg_mode==	"6 Motorcycle"
	replace mode_saf_usage6=	0.2119	if leg_mode==	"7 Private Bus"	
	replace mode_saf_usage6=	0		if leg_mode==	"8 Rickshaw"		
	replace mode_saf_usage6=	0.1775	if leg_mode==	"9 Scooter"
	replace mode_saf_usage6=	0.1775	if leg_mode==	"10 Taxi/Uber"
	replace mode_saf_usage6=	0		if leg_mode==	"11 Walk"
	replace mode_saf_usage6=	0.2561	if leg_mode==	"12 Train"

	* for google created routes
	replace mode_saf_usage6=	0.2775	if leg_mode==	"DRIVING" // can be car, car pool, auto, motorcycle, scooter, taxi/uber
	replace mode_saf_usage6=	0.2119	if leg_mode==	"BUS"
	replace mode_saf_usage6=	0.0753	if leg_mode==	"SUBWAY"
	replace mode_saf_usage6=	0		if leg_mode==	"WALKING"
	replace mode_saf_usage6=	0.2561	if leg_mode==	"HEAVY_RAIL" // changed from 0.4 based on article
	replace mode_saf_usage6=	0.2561	if leg_mode==	"HEAVY RAIL"

	gen cell_saf_mode_usage6 = (pca_safres*int_length* (1-mode_saf_usage6))/tot_int_len //%%%% multiply by safety of leg mode mode %%%%//

	bys studentid A1_co route_mode alt: egen route_saf_mode_usage6 = sum(cell_saf_mode_usage6)
	lab var route_saf_mode_usage6 "dist AND mode weighted saf score calc using idw pca surface a/cg for usage/ dom mode fs data all studs"
	drop cell_saf*	
	
bys studentid A1_co route_mode alt: gen routeid = _n==1

* minimum safety of route
bys studentid A1_co route_mode alt: egen pca_safres_min = min(pca_safres)
lab var route_saf "min saf score for route - non mode weighted"

gen pca_safres_mode = (pca_safres* (1-mode_saf))
bys studentid A1_co route_mode alt: egen pca_safres_mode_min = min(pca_safres_mode)
lab var route_saf "min saf score for route - mode weighted"

* modal safety of route
bys studentid A1_co route_mode alt: egen pca_safres_modal = mode(pca_safres), minmode miss
lab var pca_safres_modal "modal saf score for route - non mode weighted"

bys studentid A1_co route_mode alt: egen pca_safres_mode_modal = mode(pca_safres_mode), minmode miss
lab var pca_safres_mode_modal "modal saf score for route - mode weighted"

keep studentid A1_co route_* alt bus_opt leg_time leg_cost leg_mode leg_dist leg_start leg_end route_star route_end ///
pca_safres_min pca_safres_mode_min pca_safres_modal pca_safres_mode_modal

* keep route and leg level vars
duplicates drop

* metro fares by leg distance (fares as calculate by DMRC) leg_dist is in meters
destring leg_cost, replace
replace leg_cost = 8 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist<=2000 & leg_cost==0
replace leg_cost = 10 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>2000 & leg_dist<=4000 & leg_cost==0 
replace leg_cost = 12 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>4000 & leg_dist<=6000 & leg_cost==0 
replace leg_cost = 15 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>6000 & leg_dist<=9000 & leg_cost==0 
replace leg_cost = 16 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>9000 & leg_dist<=12000 & leg_cost==0 
replace leg_cost = 18 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>12000 & leg_dist<=15000 & leg_cost==0 
replace leg_cost = 19 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>15000 & leg_dist<=18000 & leg_cost==0 
replace leg_cost = 21 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>18000 & leg_dist<=21000 & leg_cost==0 
replace leg_cost = 22 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>21000 & leg_dist<=24000 & leg_cost==0 
replace leg_cost = 23 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>24000 & leg_dist<=27000 & leg_cost==0 
replace leg_cost = 25 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>27000 & leg_dist<=31000 & leg_cost==0 
replace leg_cost = 27 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>31000 & leg_dist<=35000 & leg_cost==0 
replace leg_cost = 28 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>35000 & leg_dist<=39000 & leg_cost==0 
replace leg_cost = 29 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>39000 & leg_dist<=44000 & leg_cost==0 
replace leg_cost = 30 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>44000 & leg_cost==0 

replace leg_cost = 8 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist<=2000 & leg_cost==40
replace leg_cost = 10 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>2000 & leg_dist<=4000 & leg_cost==40 
replace leg_cost = 12 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>4000 & leg_dist<=6000 & leg_cost==40 
replace leg_cost = 15 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>6000 & leg_dist<=9000 & leg_cost==40 
replace leg_cost = 16 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>9000 & leg_dist<=12000 & leg_cost==40 
replace leg_cost = 18 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>12000 & leg_dist<=15000 & leg_cost==40 
replace leg_cost = 19 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>15000 & leg_dist<=18000 & leg_cost==40 
replace leg_cost = 21 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>18000 & leg_dist<=21000 & leg_cost==40 
replace leg_cost = 22 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>21000 & leg_dist<=24000 & leg_cost==40 
replace leg_cost = 23 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>24000 & leg_dist<=27000 & leg_cost==40 
replace leg_cost = 25 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>27000 & leg_dist<=31000 & leg_cost==40 
replace leg_cost = 27 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>31000 & leg_dist<=35000 & leg_cost==40 
replace leg_cost = 28 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>35000 & leg_dist<=39000 & leg_cost==40 
replace leg_cost = 29 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>39000 & leg_dist<=44000 & leg_cost==40 
replace leg_cost = 30 if (leg_mode=="SUBWAY"|leg_mode=="5 Metro") & leg_dist>44000 & leg_cost==40 

* add subway cost to the total route cost
* creat new var with sc - to avoid any sort of double counting for other modes
gen sc = leg_cost if leg_mode=="SUBWAY"

* total this sc to create subway_cost for the whole route
bys studentid A1_co route_mode alt: egen subway_cost = total(sc)

* replace route_cost to now include the subway cost
replace route_cost = route_cost + subway_cost
drop sc subway_cost

* by route calculate the maximum leg distance by rail
* to be used in alldata_prep to determine the monthly/quarterly pass rate
gen rail_dist = leg_dist if (leg_mode=="HEAVY_RAIL"|leg_mode=="HEAVY RAIL"|leg_mode=="12 Train")
bys studentid A1_co route_mode alt: egen max_rail_dist = max(rail_dist) 


* dominant mode
bys studentid A1_co route_mode alt leg_mode: egen mode_time = total(leg_time)
lab var mode_time "travel time spent using this mode"

* mode on which student spends max time
bys studentid A1_co route_mode alt : egen max_mode_time = max(mode_time)
gen dom_mode = leg_mode if max_mode_time == mode_time

* manual corrections
replace leg_mode ="11 Walk" if studentid=="12-ph019" & leg_mode=="" & route_mode=="sp"
replace leg_mode ="4 DTC bus" if studentid=="12-152" & leg_mode=="" & route_mode=="sp"


preserve
	keep studentid A1_co alt route_mode dom_mode 
	keep if dom_mode!=""
	sort studentid A1_co alt route_mode dom_mode
	by studentid A1_co alt route_mode: gen id=_n==1
	duplicates tag studentid A1_co alt route_mode, gen(tag)
	drop if tag>0 & id!=1 // for routes where two legs have the exact same time (rare, but happens)
	// we keep the one that is alphabetically first when sorted on dom_mode i.e. BUS> DRIVING>WALKING
	drop tag
	tempfile a
	save `a', replace
restore	

drop dom_mode
merge m:1 studentid A1_co alt route_mode using "`a'"

bys studentid A1_co route_mode alt: gen num_legs = _N if route_mode=="sp"
tostring route_star route_end leg_start leg_end, replace

* last leg
gen leg_id=.
replace leg_id = num_legs if route_end == leg_end // last leg

* penultimate leg
gen penul_leg_end = leg_start if leg_id==num_legs
sort studentid A1_co route_mode alt leg_id
by studentid A1_co route_mode alt: replace penul_leg_end = penul_leg_end[1]
replace leg_id = num_legs-1 if penul_leg_end == leg_end

* penul-2 leg
gen penul2_leg_end = leg_start if leg_id==num_legs-1
sort studentid A1_co route_mode alt leg_id
by studentid A1_co route_mode alt: replace penul2_leg_end = penul2_leg_end[1] // correct because ascending order sorting
replace leg_id = num_legs-2 if penul2_leg_end == leg_end

* first leg
replace leg_id = 1 if leg_id==. // first leg

/* first leg
gen leg_id = 1 if route_star == leg_start // first leg

* second leg
gen second_leg_start = leg_end if leg_id==1
sort studentid A1_co route_mode alt leg_id
by studentid A1_co route_mode alt: replace second_leg_start = second_leg_start[1]
replace leg_id = 2 if second_leg_start == leg_start

* third leg
gen third_leg_start = leg_end if leg_id==2
sort studentid A1_co route_mode alt leg_id
by studentid A1_co route_mode alt: replace third_leg_start = third_leg_start[2]
replace leg_id = 3 if third_leg_start == leg_start

* last leg
replace leg_id = num_legs if route_end == leg_end // last leg

drop second* third* num_legs route_star route_end leg_end leg_start
*/

drop penul* num_legs route_star route_end leg_end leg_start

* "routemode_byleg" created in alldata_analysis.do
drop _m
merge m:1 studentid route_mode leg_id using "$data/coded/routemode_byleg"
keep if _m==1| _m==3
drop _m

* replace leg time for rickshaw travel
replace leg_time = 0.5* leg_time if orig_B1a_m_=="8 Rickshaw" // coded as walking to get the right route
// now fixing the time
replace leg_mode = orig_B1a_m_ if route_mode=="sp"

* sum leg time to get route_time
* this is the list of variables that identify a single route (with multiple legs in it)
bys studentid A1_co alt route_mode: egen route_time_calc = total(leg_time)

* route time by mode
*******************************************************************************

gen rt_auto = 0
replace rt_auto=leg_time if leg_mode==	"1 Auto"

gen rt_bus = 0
replace rt_bus=leg_time if leg_mode==	"4 DTC bus"	
replace rt_bus=leg_time if leg_mode==	"7 Private Bus"	
replace rt_bus=leg_time if leg_mode==	"BUS"	

gen rt_car = 0
replace rt_car = leg_time if leg_mode==	"2 Car"
replace rt_car = leg_time if leg_mode==	"3 Car pool"
replace rt_car = leg_time if leg_mode==	"10 Taxi/Uber"
replace rt_car = leg_time if leg_mode==	"DRIVING"

gen rt_motorcycle = 0
replace rt_motorcycle =leg_time if leg_mode==	"6 Motorcycle"

gen rt_scooter = 0
replace rt_scooter  =leg_time if leg_mode==	"9 Scooter"	

gen rt_metro=0
replace rt_metro = leg_time if leg_mode==	"5 Metro"	
replace rt_metro = leg_time if leg_mode==	"SUBWAY"

gen rt_rick = 0
replace rt_rick = leg_time if leg_mode==	"8 Rickshaw"

gen rt_walk = 0
replace rt_walk=leg_time if leg_mode==	"11 Walk"
replace rt_walk = leg_time if leg_mode==	"WALKING"

gen rt_train = 0
replace rt_train = leg_time if leg_mode=="12 Train"
replace rt_train = leg_time if leg_mode=="HEAVY RAIL"|leg_mode=="HEAVY_RAIL"

* 9 modes + 1 driving
local mode_list auto bus car motorcycle scooter metro rick walk train
foreach mode of local mode_list{
	* route level time variable by mode
	bys studentid A1_co alt route_mode: egen route_time_`mode' = sum(rt_`mode')
	
	* trip variable by leg
	gen trip_`mode' = 1 if rt_`mode'>0
	
	bys studentid A1_co alt route_mode: egen route_num_trips_`mode' = total(trip_`mode')
}

gen route_time_driving = route_time_auto + route_time_car

drop rt_*
***********************************************************************

preserve

*keep fid_idw_po int_length

restore

* keep only route level variables
keep studentid A1_co route_* alt bus_opt dom_mode pca_safres* max_rail_dist
duplicates drop studentid A1_co alt route_mode, force
su route_time route_time_calc
// route_saf should also vary between 0 - 300

*****************************************************
* used in routecs                                	*
* cleans up the routefiles                          *
* creates route level safety score using pca_safres *
* adds leg cost for metro and heavy rail routes		*
*****************************************************

* note: "studentid A1_co route_mode alt" identifies a route
drop shape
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

* leg cost, to be totalled to calculate the route cost when not given already
gen mode4 = 0
replace mode4 = 1 if leg_mode=="BUS"| leg_mode=="4 DTC bus"| leg_mode=="7 Private Bus"
bys studentid A1_co route_mode alt: egen bus_opt = max(mode4)
//gen mode5 = 0
//replace mode5 = 1 if leg_mode=="SUBWAY"

bys studentid A1_co route_mode alt: egen tot_int_len = sum(int_length)


** calculate time_pm for arrival rate calculations

bys fid_idw_po id pca_safres A1_co route_time alt route_mode leg_mode leg_time int_length tot_int_len: gen numid = _n

bys A1_co alt route_mode leg_mode: gen x = 1 if numid==1
bys A1_co alt route_mode leg_mode: egen num_pixel_mode = total(x)
gen time_pm = leg_time/num_pixel_mode //this makes sense because the travel time used 
					// in estimation is route_time_calc which is the sum of leg_time

// this is added just to make the code compatible with the other files
destring leg_cost, replace
drop route_star

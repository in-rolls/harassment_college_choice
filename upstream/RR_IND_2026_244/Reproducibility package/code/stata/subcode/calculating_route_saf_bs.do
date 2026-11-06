*****************************************************
* used in routecs                                	*
* cleans up the routefiles                          *
* creates route level safety score using pca_safres *
* adds leg cost for metro and heavy rail routes		*
*****************************************************

* note: "studentid A1_co route_mode alt" identifies a route
drop shape

********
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

* keep only route level variables
keep studentid A1_co route_* alt pca_safres*
duplicates drop studentid A1_co alt route_mode, force


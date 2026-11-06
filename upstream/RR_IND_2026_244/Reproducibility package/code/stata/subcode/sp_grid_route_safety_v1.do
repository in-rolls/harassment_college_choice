* this file calculate the grid, mode level harassment based on sp routes
* this is an alternative safety measure

clear all
set more off

cd $safetyfirst

* load data
use "$data/coded/sp_grid_routes", clear // use "data/coded/grid_routes", clear

replace studentid = subinstr(studentid, "-", "_",.)

drop blank

duplicates drop

//sort fid_idw_po studentid leg_mode


cap drop *diff

tostring B1_b, replace

* merge the harassment data

merge m:1 studentid using "$data/coded/alldata_cleaned", nogen keep(3)


* harassment other women/ friends have faced: but there can be potential double counting
* since its about your friends and we did this at the class level so many women or men might be
* counting the incident faced by the same classmate
* clean F7 and G2 to create monthly harassment measure
	replace F7="" if d_fem==0 // female only section
	replace G2 ="" if d_fem==1 // male only section
	replace F2 ="" if d_fem==0 // female only section

	gen harass_monthly = 30 if F7=="Often or daily" | G2=="Often or daily" | F7=="1" |G2=="1" |G2=="often or daily"
	replace harass_monthly = 4.33 if F7=="Once a week" | G2=="Once a week" | F7=="2" |G2=="2" 
	replace harass_monthly = 1 if F7=="Once a month" | G2=="Once a month" | F7=="3" |G2=="3" | G2=="once a month"
	replace harass_monthly = 0.5 if F7=="Rarely"| G2=="Rarely" | F7=="4" |G2=="4"
	replace harass_monthly = 0 if F7=="Never"| G2=="Never" | F7=="5" |G2=="5"

	* choose the highest option if multiple options selected
	replace harass_monthly = 0 if regexm(F7,"Never")==1 | regexm(G2,"Never")==1
	replace harass_monthly = 0.5 if regexm(F7,"Rarely")==1 | regexm(G2,"Rarely")==1
	replace harass_monthly = 1 if regexm(F7,"Once a month")==1 | regexm(G2,"Once a month")==1
	replace harass_monthly = 4.33 if regexm(F7,"Once a week")==1 | regexm(G2,"Once a week")==1
	replace harass_monthly = 4.33 if regexm(F7,"2")==1 | regexm(G2,"2")==1
	replace harass_monthly = 30 if regexm(F7,"Often or daily")==1 | regexm(G2,"Often or daily")==1

* self reported harassment
	gen harass_monthly_self = 30 if F2=="Often or daily" | F2=="1" 
	replace harass_monthly_self = 4.33 if F2=="Once a week" | F2=="2" 
	replace harass_monthly_self = 1 if F2=="Once a month" |F2=="3" 
	replace harass_monthly_self = 0.5 if F2=="Rarely"| F2=="4" 
	replace harass_monthly_self = 0 if F2=="Never"| F2=="5"

	* choose the highest option if multiple options selected
	replace harass_monthly_self = 0 if regexm(F2,"Never")==1 
	replace harass_monthly_self = 0.5 if regexm(F2,"Rarely")==1 
	replace harass_monthly_self = 1 if regexm(F2,"Once a month")==1
	replace harass_monthly_self = 4.33 if regexm(F2,"Once a week")==1 
	replace harass_monthly_self = 4.33 if regexm(F2,"2")==1
	replace harass_monthly_self = 30 if regexm(F2,"Often or daily")==1
	
	* daily rate of harassment
	gen harass_daily_self = harass_monthly_self/30
	
	drop fid*
	
	bys studentid: gen num_id=_n

	su harass_monthly_self if num_id==1
	
	
	gen tot_harass_monthly = harass_monthly_self + harass_monthly if d_fem==1
	
	su tot_harass_monthly if num_id==1
	
	
	//gen m=1 if d_fem==0
	
	//bys fid_idw_po z_time_area_safety4
	
	save "$data/coded/harassment_mode_pixel", replace
	
	use "$data/coded/harassment_mode_pixel", clear
* compute new harassment measure to interact with the area safety
* assume all harassment that they face is while traveling to and from college
* harassment faced is entirely on the route to and from college
* this means  we need to multiply the time by 2

	* calculate the arrival rate of incidents by k = pixel, mode pairs
	
	* (1) starting with the duration x area safety
		gen time_pm_min = time_pm/60
		egen z_pca_safres = std(pca_safres)
		gen time_area_safety = time_pm_min * pca_safres
		
		gen z_time_area_safety = time_pm_min * z_pca_safres
		
				
	/** count number of trips taken by men in each pixel to create a measure of congestion for each pixel
		gen trip = 1 if d_fem==0
		bys fid_idw_po studentid: gen y = 1 if _n==1 & d_fem==0
		by fid_idw_po: egen num_trips_male = total(y)
		
		egen z_num_trips_male = std(num_trips_male) // for each pixel we know the relative number of trips taken by male students
	
	* (2) duration x num of trips/ congestion in pixel
	
		egen z_time_trips_male = time_pm_min * z_num_trips_male*/
	
	* collapse time x area safety at the studentid and mode level for the regression
	* this is because the pixel level variation is captured by the area safety to reduce the dimnesionality of the problem
		collapse (sum) time_area_safety z_time_area_safety (mean) harass_monthly_self harass_daily_self tot_harass_monthly, by (studentid leg_mode)
	

	
	
	* reshape the data to be at the individual level
		
		* (generate numeric code for the leg modes
		split leg_mode, gen(leg_mode_num)
		drop leg_mode_num2 leg_mode_num3 leg_mode
		rename leg_mode_num1 leg_mode_num
		
		destring leg_mode_num, replace
		
		drop if leg_mode_num==.
		
		reshape wide time_area_safety z_time_area_safety, i(studentid) j(leg_mode_num)	
		
		* for the different modes
		forval i = 1/7{
			replace time_area_safety`i' = 0 if time_area_safety`i'==.
			replace z_time_area_safety`i' = 0 if z_time_area_safety`i'==.
		}
		
		
		forval i = 9/12{
			replace time_area_safety`i' = 0 if time_area_safety`i'==.
			replace z_time_area_safety`i' = 0 if z_time_area_safety`i'==.
		}
		
		
		** PREFERRED: harasment incients experienced by female students
		
		* (1) using monthly rate of harassment and std time area safety
		reg harass_monthly_self z_time_area_safety*, noc
		
		mat b = e(b)
		forval i=1/7{
			gen alpha1`i' = _b[z_time_area_safety`i']
		}
		
		forval i=9/12{
			gen alpha1`i' = _b[z_time_area_safety`i']
		}
		
		** PREFERRED: harasment incients experienced by female students
		
		* (2) using daily rate of harassment and std time area safety
		reg harass_daily_self z_time_area_safety*, noc
		
		mat b = e(b)
		forval i=1/7{
			gen alpha2`i' = _b[z_time_area_safety`i']
		}
		
		forval i=9/12{
			gen alpha2`i' = _b[z_time_area_safety`i']
		}
		
		
		* (3) using daily rate of harassment and non-std time_area_safety
		reg harass_daily_self time_area_safety*, noc
		
		mat b = e(b)
		forval i=1/7{
			gen alpha3`i' = _b[time_area_safety`i']
		}
		
		forval i=9/12{
			gen alpha3`i' = _b[time_area_safety`i']
		}
		* generate the lambda_pm as the new safety measure which is harassment rate for a pixel p and mode m
		* by multiplying the alpha with the area safety, and standardizing it
		
		keep alpha*
		gen alphaid = 1
		duplicates drop
		reshape long alpha1 alpha2 alpha3, i(alphaid) j(leg_mode)
		drop alphaid
		rename alpha1 alpha1_mode
		rename alpha2 alpha2_mode
		rename alpha3 alpha3_mode
	
		expand 5
		
		bys leg_mode: gen id =_n
		
		tostring leg_mode, replace
		
		replace	leg_mode	=	"1 Auto"	if	leg_mode	==	"1" & id==1
		replace	leg_mode	=	"2 Car"	if	leg_mode	==	"2" & id==1
		replace	leg_mode	=	"3 Car pool"	if	leg_mode	==	"3" & id==1
		replace	leg_mode	=	"4 DTC bus"	if	leg_mode	==	"4" & id==1
		replace	leg_mode	=	"5 Metro"	if	leg_mode	==	"5" & id==1
		replace	leg_mode	=	"6 Motorcycle"	if	leg_mode	==	"6" & id==1
		replace	leg_mode	=	"7 Private Bus"	if	leg_mode	==	"7" & id==1
		replace	leg_mode	=	"8 Rickshaw"	if	leg_mode	==	"8" & id==1
		replace	leg_mode	=	"9 Scooter"	if	leg_mode	==	"9" & id==1
		replace	leg_mode	=	"10 Taxi/Uber"	if	leg_mode	==	"10" & id==1
		replace	leg_mode	=	"11 Walk"	if	leg_mode	==	"11" & id==1
		replace	leg_mode	=	"12 Train"	if	leg_mode	==	"12" & id==1
		
		replace leg_mode = "DRIVING" if leg_mode== "1" & id==2
		replace leg_mode= "BUS" if leg_mode=="4" & id==2
		replace leg_mode= "SUBWAY" if leg_mode == "5" & id==2
		replace leg_mode= "WALKING" if leg_mode=="11" & id==2
		replace leg_mode= "HEAVY RAIL" if leg_mode=="12" & id==2
		replace leg_mode= "HEAVY_RAIL" if leg_mode=="12" & id==3

		replace leg_mode = "g*DRIVING" if leg_mode== "1" & id==3
		replace leg_mode= "g*BUS" if leg_mode=="4" & id==3
		replace leg_mode= "g*SUBWAY" if leg_mode == "5" & id==3
		replace leg_mode= "g*WALKING" if leg_mode=="11" & id==3
		replace leg_mode= "g*HEAVY RAIL" if leg_mode=="12" & id==4
		replace leg_mode= "g*HEAVY_RAIL" if leg_mode=="12" & id==5
		
		
		drop id
		
		duplicates drop
		
		// drops obs when leg_mode = number
		drop if regexm(leg_mode, "[0-9]$") == 1
		
		save "$data/coded/for_lambda_p_m", replace
		
			

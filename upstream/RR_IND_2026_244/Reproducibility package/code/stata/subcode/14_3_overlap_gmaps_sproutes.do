/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 14_3_overlap_gmaps_sproutes.do

* calculates overlap between sp route and cs routes
* want to find the cs route with max overlap with sp route conditional on using same type of mode
* walking/ transit/ driving based on the definitions used in gmaps
=========================================================================*/


* sp dissolved routes
local folder_list CSV SP_CSV
foreach csvfolder of local folder_list{
	* this runs through each csv created and converts it to dta
	* then it deletes the csv file originally used
	local coll_list 12 14 18 39 52 60 62 63
	local part_list 1 2 3 4 5 6 7 8 9 10
	foreach coll of local coll_list{
		foreach p of local part_list{
			cd "$out/c`coll'/part_`p'/Buffer/`csvfolder'/"
			qui fs *.csv
			foreach f in `r(files)' {
				insheet using `f', comma clear
				local F : subinstr local f ".csv" "" 
				gen studentid = "`f'"
				replace studentid = subinstr(studentid, ".csv", "", .)
				replace studentid = subinstr(studentid, "int", "", .)
				replace studentid = subinstr(studentid, "sp_diss", "", .)
				cap drop fid shape fid_sp_buf id fid_cs_dis
				save `F'.dta, replace
				rm `f' // deletes the csv once the dta is created
			}
		}
	}

	* appends all individual route files within a part
	local coll_list 12 14 18 39 52 60 62 63 //
	local part_list 1 2 3 4 5 6 7 8 9 10
	foreach coll of local coll_list{
		foreach p of local part_list{
			clear
			cd "$out/c`coll'/part_`p'/Buffer/"
			import excel using "$data/raw/start.xlsx", first
			save "`csvfolder'_part_`p'_app", replace
			cd "$out/c`coll'/part_`p'/Buffer/`csvfolder'/"
			qui fs *.dta
			foreach f in `r(files)'{
				use `f', clear
				append using "$out/c`coll'/part_`p'/Buffer/`csvfolder'_part_`p'_app"
				//destring *, replace
				cap drop blank
				save "$out/c`coll'/part_`p'/Buffer/`csvfolder'_part_`p'_app", replace
			}
		}
	}	

	* appends all part files in a college
	local coll_list 12 14 18 39 52 60 62 63 // //
	local part_list 2 3 4 5 6 7 8 9 10
	foreach coll of local coll_list{
		use "$out/c`coll'/part_1/Buffer/`csvfolder'_part_1_app", clear
		save "$out/c`coll'/`csvfolder'_`coll'_buff_app", replace
		
		// DO NOT change this to 1!
		// must start from 2 //
		foreach p of local part_list{
			use "$out/c`coll'/part_`p'/Buffer/`csvfolder'_part_`p'_app", clear
			append using "$out/c`coll'/`csvfolder'_`coll'_buff_app"
			save "$out/c`coll'/`csvfolder'_`coll'_buff_app", replace
		}	
		use "$out/c`coll'/`csvfolder'_`coll'_buff_app", clear
		* change studentid back to original
		replace studentid = subinstr(studentid, "-", "_", .)
		* replace own college code
		rename dest_code A1_co
		replace A1_co = `coll' if A1_co ==-1
		save "$out/c`coll'/`csvfolder'_`coll'_buff_app", replace
	}

	use "$out/c12/`csvfolder'_12_buff_app", clear
	append using "$out/c14/`csvfolder'_14_buff_app"
	append using "$out/c18/`csvfolder'_18_buff_app"
	append using "$out/c39/`csvfolder'_39_buff_app"
	append using "$out/c52/`csvfolder'_52_buff_app"
	append using "$out/c60/`csvfolder'_60_buff_app"
	append using "$out/c62/`csvfolder'_62_buff_app"
	append using "$out/c63/`csvfolder'_63_buff_app"

	save "$out/all_`csvfolder'", replace
}

* merge the int file with the sp file

	use "$out/all_CSV", clear
	merge m:1 studentid using "$out/all_SP_CSV"
	drop _m
	drop fid shape
	collapse (mean) rt_length (sum) int_length, by(studentid A1_co version route_mode)
	
	bys studentid: egen max_int_length = max(int_length)
	gsort studentid -int_length
	
	gen prop_overlap = int_length / rt_length
	
	*find route with max overlap for each student by mode
	sort studentid int_length
	bys studentid route_mode: gen rt_id =_n	
	bys studentid route_mode: gen max_rt_id =_N
	keep if rt_id == max_rt_id
	
	drop *rt_id
	
	* rename version to alt, just as we do in calculating_route_saf.do
	rename version alt
	replace alt = subinstr(alt, "alt", "",.)
	destring alt, replace
	
	replace route_mode = subinstr(route_mode, "g*", "",.)
	
	* "matching_cs_sp.dta" created in routecs.do
	merge 1:1 studentid A1_co alt route_mode using "$routes/matching_cs_sp.dta"
	keep if _m==3
	drop _m
	
	rename alt alt_gmaps 
	rename route_mode route_mode_gmaps
	rename route_time route_time_gmaps
	
	/*
	sort studentid int_length
	bys studentid : gen rt_id =_n	
	bys studentid: gen max_rt_id =_N
	keep if rt_id == max_rt_id
	*/
	
	
	* file by (google map) mode of max overlap cs option for each student
	local mode_list driving transit walking
	foreach mode of local mode_list{
	preserve
		keep if route_mode_gmaps=="`mode'"
		gen modematch_gmaps = "`mode'"
		gen route_mode="sp" // because we match with sp routes in the data
		save "$routes/overlap_`mode'", replace
	restore
	}
	

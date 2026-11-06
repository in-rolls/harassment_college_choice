/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 2_data_for_geocoding.do

* create data sets to geocode location and route options in Google Maps
=========================================================================*/
	
	use "${data}/coded/choiceset_all.dta", clear

	* Merge choice set colleges with coordinates extracted from google maps	
		keep	studentid A1 B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 ///
				B1a_l_4 B1a_l_5 A9 A1_co B1_b d_delhires
				
		merge m:1 A1_co using "${data}/raw/College_coordinates"
		keep if _merge==3
		drop _merge
		bys studentid: gen tempid = _n
		// Note: Stephen's and JMC are the only mainstream undergrad colleges that ///
		// have not been matched because they have separate forms and different admission rules
		
		su tempid
		local start_num = r(min) + 1
		local stop_num = r(max) - 1
		
		reshape wide A1_co A1_co_name, i(studentid) j(tempid)
		
		local varlist "A1_co A1_co_name"
		foreach var of local varlist{
	
		egen concat_`var'_1 = concat(`var'1 `var'2), p(";")
	
			forval i = `start_num'/`stop_num'{
				local j = `i' + 1
				local k = `i' - 1
				egen concat_`var'_`i' = concat(concat_`var'_`k' `var'`j'), p(";")
				drop concat_`var'_`k'
			}
	
		rename concat_`var'_`stop_num' `var'
	
	}
	
	* To be removed finally                                     	
	* Running for non delhi residents (17-02-2019)	

		local coll_list 60 12 14 18 39 52 62 63
		foreach coll of local coll_list{
			keep if A1=="`coll'"
			do "${stata}/subcode/cleanings/`coll'_routeclean.do"	

			keep 	studentid A1 B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 ///
					B1a_l_4 B1a_l_5 A9 A1_co B1_b A1_co_name
			
			replace studentid = subinstr(studentid, "_", "-", .)
			
			replace A1_co = subinstr(A1_co, ";.", "", .)
			replace A1_co_name = subinstr(A1_co_name, ";;", "", .)
			
					
		* A1
			replace A1 = "Daulat Ram College, 4, Patel Marg, Maurice Nagar, Delhi, 110007" if A1=="12"
			replace A1 = "Delhi College of Arts & Commerce, Netaji Nagar, New Delhi, Delhi 110023" if A1=="14"
			replace A1 = "Dyal Singh College, Lodhi Road, New Delhi, Delhi 110003" if A1=="18"
			replace A1 = "Mata Sundri College for Women, Mata Sundari Lane, Mandi House, New Delhi, Delhi 110002" if A1=="39"
			replace A1 = "Ramjas College, University Enclave, Delhi, 110007" if A1=="52"
			replace A1 = "Shivaji College, Ring Road, Raja Garden,, New Delhi, Delhi 110027" if A1=="60"
			replace A1 = "Shyam Lal College, Near Welcome Metro Sation, GT Karnal Rd, Shahdara, New Delhi, Delhi 110032" if A1=="62"
			replace A1 = "Shyam Lal College, Near Welcome Metro Sation, GT Karnal Rd, Shahdara, New Delhi, Delhi 110032" if A1=="63"
			
			global c = 10
			global b = $c - 1
			
			gen id= _n
			egen cut$c = max(id)
			egen cut0 = min(id)
			gen idnum = (cut$c - cut0)/$c
				
		* Split file in 10 parts for easy debugging of route in python
			forval i=1/$b{
				local j = `i'-1
				gen cut`i' = cut`j'+idnum
			}
			
			replace cut$c = cut$c + 1
			
			forval k=1/$c{
				preserve
					local j = `k' -1
					keep if id<cut`k' & id>=cut`j'
					keep studentid A1 B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 B1a_l_4 B1a_l_5 A9 A1_co B1_b A1_co_name
					outsheet using "$data/raw/routes/`coll'_part_`k'.csv", comma replace
				restore
			}
		}

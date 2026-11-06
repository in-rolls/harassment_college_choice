/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 16_mc_simulation.do

* Creates MC simulation data for Matlab
=========================================================================*/

clear all
set more off
set seed 20221016

	* Import short survey data
	use "${data}/coded/SS_choiceset.dta", clear    // 588 students

	tostring A1_co, replace
	gen chosen = 0
	replace chosen = 1 if A1 == A1_co
	destring A1_co, replace 

	gen d_fullsurvey = 0

	* data from full survey with no identifiers to make the intro graphs
	append using "${data}/coded/data_postclean_updated_final.dta"

	replace d_fullsurvey = 1 if d_fullsurvey!=0

	keep if chosen==1

	* Delhi Residents
	keep if d_delhires==1

	drop if A1=="71" // dropping the one college with intervews from SS sample
	
	* create data for mc_simulation
	keep C5 d_fem
	sort d_fem C5
	bys d_fem: gen test_id = _n
	save "${data}/coded/mc_simulation_test_scores.dta", replace
	

	* collapse by grid cell
		
		* men
		clear
		import delimited "$data/raw/men_grid_popdensity.csv"
		rename fid fid_gridfe
		collapse gc_conv, by(fid_gridfe) // simple mean of pop desnity
		rename gc_conv pd_men
		tempfile men_grid
		save `men_grid'
		
		* women
		clear
		import delimited "$data/raw/women_grid_popdensity.csv"
		rename fid fid_gridfe
		collapse gc_conv, by(fid_gridfe) // simple mean of pop desnity
		rename gc_conv pd_women
		tempfile women_grid
		save `women_grid'		
		
	* merge the men and women file
	merge 1:1 fid_gridfe using `men_grid', nogen
	
	* calculate prob of drawing men/ women from different cells
	* Calculate the probability of being located in a location grid cell or 
	* being enrolled in a major based on population data. Then using the cumulative distribution fucntion, 
	* I assign students to a location of the random number drawn for them lies in the cdf of a grid cell.
		egen total_pd_women = total(pd_women)
		egen total_pd_men = total(pd_men)
		
		gen pr_women = pd_women/total_pd_women
		gen pr_men = pd_men/total_pd_men

		gen cdf_women = pr_women
		replace cdf_women = pr_women[_n] + cdf_women[_n-1] if [_n]>=2
		
		gen cdf_men = pr_men
		replace cdf_men =pr_men[_n] + cdf_men[_n-1] if [_n]>=2
		
		keep fid_gridfe cdf*
		
		rename cdf_women cdf1
		rename cdf_men cdf0
		
		reshape long cdf, i(fid_gridfe) j(d_fem)
		
		save "$safetyfirst/data/coded/cdf_pop_density_delhi", replace
	
	** course wise enrollment **
		use "$safetyfirst/data/raw/du_course_enrollment", clear
		
		rename coursecode major
		drop if major==26| major == 20 | major == 22
		
		count
		local num_major = `r(N)'+1
		di `num_major'
		
		replace m = subinstr(m, ",", "", .)
		destring m, replace
		
		egen total_enroll_women = total(f)
		egen total_enroll_men = total(m)
		
		gen pr_women = f/total_enroll_women
		gen pr_men = m/total_enroll_men

		gen cdf_women = pr_women
		replace cdf_women = pr_women[_n] + cdf_women[_n-1] if [_n]>=2
		
		gen cdf_men = pr_men
		replace cdf_men =pr_men[_n] + cdf_men[_n-1] if [_n]>=2
		
		keep major cdf*
		
		rename cdf_women cdf1
		rename cdf_men cdf0
		
		reshape long cdf, i(major) j(d_fem)
		
		save "$safetyfirst/data/coded/cdf_enroll_du", replace
		
	*** now we calculate the pop density by grid cell
	*** this will determine how many men and women are drawn from each cell
	
	**************
	* simulation *
	**************
	/*clear all
	set obs 2713
	gen studentid = _n
	tempfile studentid
	save `studentid'*/
	
	/* set up matrix to store simulation results
	matrix sim = J(5,6,.)
	matrix rownames sim = "" "" "" ""  ""
	matrix colnames sim = "obs" "pop" "8sample" "mrs_sq" "mrs_st" "mrs_sc"
	mat list sim*/
	
	
	set rmsg on
	set more off
	
	clear
	set seed 20221016

	local obs = 120000
	
	set obs `obs' // 125k = 0.70*180000, delhi residents across DU colleges

	//mat sim[`num',1] = `obs'
	
	gen studentid = _n
	
	local prop_men_du = 0.46  //(84450/182354)
	local prop_women_du = 0.54 //(97904/182354)
	
	gen fem = runiform()
	
	* random number of women with a proportion similar to the population
		gen d_fem = 1 if fem>=0.46
		replace d_fem = 0 if d_fem==.
		drop fem
		
	* assign a random location (grid cell to which they belong)
		gen loc_rand = runiform()
		
		expand = 77 // number of grid cell options there are + 1
		bys studentid: gen fid_gridfe = _n
		replace fid_gridfe = fid_gridfe-1 //(since the grid calls markers vary from 0 to 75)
		replace fid_gridfe = -1 if fid_gridfe == 76
		
		merge m:1 fid_gridfe d_fem using "$safetyfirst/data/coded/cdf_pop_density_delhi", nogen
		
		replace cdf = 0 if fid_gridfe==-1
		
		sort studentid fid_gridfe
		
		gen locationid = fid_gridfe[_n] if loc_rand[_n]>= cdf[_n-1] & loc_rand[_n]<cdf[_n] &_n>1
		keep if locationid!=.
		
		drop cdf loc_rand fid_gridfe
		//merge 1:1 studentid using `studentid'
		
	* assign a major from university major distribution using random number
	* assume each student only considers the major they enroll for
		gen major_rand = runiform()
		
		expand = 27 // = `num_major', number of major options there are + 1
		bys studentid: gen major = _n
		replace major = -1 if major == 20 // because we drop A2 == 26 which is the code for major = "Other"
		replace major = 28 if major == 22
		replace major = 29 if major == 26
		
		merge m:1 major d_fem using "$safetyfirst/data/coded/cdf_enroll_du", nogen
		
		replace cdf = 0 if major==-1
		
		sort studentid major
		
		gen A2 = major[_n] if major_rand[_n]>= cdf[_n-1] & major_rand[_n]<cdf[_n] &_n>1
		keep if A2!=.
		
		drop cdf major_rand major
		
	* assign a score from the actual score distribution based on 40 colleges in DU
	* generate random id which will be used to merge scores from the actual distribution
		gen test_id = int((runiform(0,1))*1085) if d_fem==0 // I have 1085 women in the score data from 40 colleges
		replace test_id = int((runiform(0,1))*2129) if d_fem==1 // and I have 2129 men
		replace test_id = 1 if test_id==0
		
		merge m:1 test_id d_fem using "$safetyfirst/data/coded/mc_simulation_test_scores", nogen keep(3)
		
	* assume all students are general category
		gen A6="1"
		
		gen maj_unav = 1 if A2==1 | A2==3 | A2== 12 | A2==14 | A2==15| A2==24| A2==25 | A2==29
		
	* assume students are equally spread across three years of admission (1st, 2nd and 3rd)
		pctile pct = studentid, nq(10)
		gen A8 = "2" if studentid<=pct[3]
		replace A8= "3" if studentid>pct[3] & studentid <= pct[6]
		replace A8 = "1" if A8=="" 
		replace A8 = "" if maj_unav==1 & A8=="1"
		count if A8==""
		replace A8= "2" if A8=="" & studentid <= pct[5]
		replace A8= "3" if A8=="" & studentid> pct[5]
		
	* simulation dataset is ready	
		save "$data/coded/mc_simulation/mc_120", replace
		
			
	* create college choice sets
	
		*************************************
		* code from alldata_analysis_updated2
		*************************************
			* join cutoff lists one by one to the survey data
			* social category and year of admission
			* then we will append them all and keep the exhaustive choice set
				forval k=1/10{

					* 2013
						use "$data/coded/mc_simulation/mc_120", clear
						joinby A2 A6 A8 using "$safetyfirst/data/coded/AC_Sc_2013_`k'_cleaned.dta"
						cap tostring cutoff*, replace
						tempfile mc_`numsim'_alldata_2013_`k'm
						save `mc_`numsim'_alldata_2013_`k'm'
						
					* 2014
						use "$data/coded/mc_simulation/mc_120", clear
						joinby A2 A6 A8 using "$safetyfirst/data/coded/AC_Sc_2014_`k'_cleaned.dta"
						cap tostring cutoff*, replace
						tempfile mc_`numsim'_alldata_2014_`k'm
						save `mc_`numsim'_alldata_2014_`k'm'
				}
			
					* 2015 has 12 cutoff lists	
				forval k=1/12{
					* 2015 // 139 - 2015-16 year students (1st year students)
						use "$data/coded/mc_simulation/mc_120", clear
						joinby A2 A6 A8 using "$safetyfirst/data/coded/AC_Sc_2015_`k'_cleaned.dta"
						cap tostring cutoff*, replace
						tempfile mc_`numsim'_alldata_2015_`k'm
						save `mc_`numsim'_alldata_2015_`k'm'
				}	

				* append all three years together for each cutoff list
				forval k=1/10{	
						use `mc_`numsim'_alldata_2013_`k'm', clear
						append using `mc_`numsim'_alldata_2014_`k'm'
						append using `mc_`numsim'_alldata_2015_`k'm'
						gen co_list = `k'
						compress
						tempfile mc_`numsim'_all_co`k'
						save `mc_`numsim'_all_co`k'', replace
				}	

				forval k=11/12{	
							use `mc_`numsim'_alldata_2015_`k'm'
							gen co_list = `k'
							compress
							tempfile mc_`numsim'_all_co`k'
							save `mc_`numsim'_all_co`k'', replace
				}	
	
				**********
*forval i = 1/12
	forval i=1/12{
			use `mc_`numsim'_all_co`i'', clear
			
			* CUTOFFS code
			* prepare cutoffs for merge - DESTRING them
			tostring cutoff*, replace
			local colist norange lb ub

			foreach type of local colist{
				replace cutoff_`type'= lower(cutoff_`type')
				replace cutoff_`type'= trim(cutoff_`type')
				replace cutoff_`type'= "" if cutoff_`type'=="contact college"
				replace cutoff_`type' = subinstr(cutoff_`type', "*", "", .) 
				replace cutoff_`type' = subinstr(cutoff_`type', " ", "", .) 
				replace cutoff_`type' = "97.75" if cutoff_`type'=="97.97.75"
				replace cutoff_`type' = "52.5" if cutoff_`type' == "52(5"
				replace cutoff_`type' = "0" if cutoff_`type'=="alleligible"
				replace cutoff_`type' = subinstr(cutoff_`type', "(ac)", "", .)
				replace cutoff_`type' = subinstr(cutoff_`type', "#", "", .)
				replace cutoff_`type' = "" if cutoff_lb=="–"
			}

			destring cutoff_norange cutoff_lb cutoff_ub, ignore("*" `=char(10)' "#" "@" )  replace
			
		* diff between upper and lower bound
			gen co_range = cutoff_ub - cutoff_lb

		* the main cutoff variable
			gen cutoff_withcomm = .

		* gen category variable based on A6 to allow code to run
			gen category = ""
			replace category = "general" if A6=="1"

		// code deleted since we dont have information on subjects to run the cutoff cleaning files
		
		replace cutoff_withcomm = cutoff_norange if cutoff_withcomm==. & cutoff_norange!=.
		tostring A1_co, replace
		//replace cutoff_withcomm = cutoff_lb if cutoff_withcomm==. & A1_co ==A1
		replace cutoff_withcomm = cutoff_ub if cutoff_withcomm==. & cutoff_norange==.
		replace cutoff_withcomm = cutoff_norange if cutoff_withcomm<15 & cutoff_norange!=.
		replace cutoff_withcomm = cutoff_ub if cutoff_withcomm<15 & cutoff_norange==. & cutoff_ub!=.

		* replace missing C5 with modal value
		bys studentid: egen mode_C5 = mode(C5), max
		replace C5 = mode_C5 if C5==.

		* choice set is colleges which have a cutoff = or < the bof
		gen d_incs = 1 if cutoff_withcomm<=C5
		
		codebook studentid 
		
		//keep if d_incs==1
		// sometimes the coll becomes accessible in a later co list
		// sometimes the editing reduced students C5 which made college inaccessible (rare)

		//tempfile mc_`numsim'_choiceset_`i'_only
		
		keep studentid A1_co co_list locationid cutoff_withcomm C5 A6 A8 A2 d_fem cutoff_norange cutoff d_incs
		
		
		*********************** drop womenonly colleges from male student's choice set
		* mereg womenonly data by college and then run this line
		gen A1 = A1_co
		destring A1, replace
		cap drop _m
		merge m:1 A1 using "$safetyfirst/data/raw/College_locations.dta"
		drop A1 ugcollegesofrelevance insample forsimulations Name y FullSurvey ShortSurvey Size loc _merge
		gen womenonly=womenscollege==1
		drop if d_fem== 0 & womenonly==1
	

	
	sort studentid A1_co
	
	* destringing A1_co again (to ensure that the code runs)
	destring A1_co, replace
	drop if A1_co==.

	* fix cutoff_withcomm
	replace cutoff_withcomm= cutoff_norange if cutoff_withcomm ==0 & cutoff_norange!=0 & cutoff_norange!=.
	replace cutoff_withcomm = . if 	cutoff=="closed"| cutoff=="waiting list"| regexm(cutoff,"[0-9]")!=1 | ///
									cutoff=="(wl)"|cutoff=="contact college"| cutoff=="wl"| ///
									cutoff=="."| regexm(cutoff, "against")==1| ///
									regexm(cutoff,"cancel")==1|regexm(cutoff, "(wl)")==1| ///
									regexm(cutoff,"wl")==1

	* cutoff_withcomm = 0 but there is a range given in ub/lb - assume its for differences in concentration-stream combo
	//replace cutoff_withcomm = cutoff_lb if cutoff_withcomm==0 & concentration == stream & stream!=0
	//replace cutoff_withcomm = cutoff_ub if cutoff_withcomm==0 & concentration != stream & stream!=0

	* now only 18 students don't have a cutoff
	//replace cutoff_withcomm = cutoff_ub if cutoff_withcomm==0 & stream==0 & cutoff_ub!=.

	* choice set is colleges which have a cutoff = or < the bof
	replace d_incs = 1 if cutoff_withcomm<=C5
	keep if d_incs == 1
	
	tostring A1_co, replace
	
	// number of students will not be 2713 always since it is possible thatfor the "preferred major" ///
	// they dont get in anywhere, which means zero colleges in choice set
			
	// this gives us students with their choice set for one preferred major
	
	
	* merge route information
		tostring locationid, replace
		destring A1_co, replace
		gen mc = "mc"
		egen mc_loc = concat(mc locationid), p("-")
		replace locationid = mc_loc
		
		save "$data/coded/mc_simulation/mc_120_choiceset_`i'_only", replace
	
	* keep teh vars needed to identify which colleges can be dropped across cutoff lists
	* to decrease the size of the data before routes are joined
		keep studentid A1_co co_list
		duplicates drop
		save "$data/coded/delete/mc_simulation_120_colist`i'", replace
	}
	
		use "$data/coded/delete/mc_simulation_120_colist1", clear
		append using "$data/coded/delete/mc_simulation_120_colist2"
		append using "$data/coded/delete/mc_simulation_120_colist3"
		append using "$data/coded/delete/mc_simulation_120_colist4"
		append using "$data/coded/delete/mc_simulation_120_colist5"
		append using "$data/coded/delete/mc_simulation_120_colist6"
		append using "$data/coded/delete/mc_simulation_120_colist7"
		append using "$data/coded/delete/mc_simulation_120_colist8"
		append using "$data/coded/delete/mc_simulation_120_colist9"
		append using "$data/coded/delete/mc_simulation_120_colist10"
		append using "$data/coded/delete/mc_simulation_120_colist11"
		append using "$data/coded/delete/mc_simulation_120_colist12"
		
		* keep first co list that student got in with
			sort studentid A1_co co_list
			bys studentid A1_co: gen colistid = _n
			keep if colistid==1 
			drop colistid
			
		save "$data/coded/delete/mc_simulation_colist_master", replace
		
		forval i =1/12{
		
			use "$data/coded/mc_simulation/mc_120_choiceset_`i'_only", clear
			
			merge 1:1 studentid A1_co co_list using "$data/coded/delete/mc_simulation_colist_master", keep(3) nogen
		
			joinby locationid A1_co using "$data/raw/routes/mc_simulation_app"
		
		* make the variables the same format as we have in the final regressions using alldata_prep file
			
			do "$stata/subcode/mc_simulation_alldata_prep_updated2.do"
			
			save "$data/coded/mc_simulation/mc_120_choiceset_`i'_clean", replace
			
		}
				
		use "$data/coded/mc_simulation/mc_120_choiceset_1_clean", clear
		append using "$data/coded/mc_simulation/mc_120_choiceset_2_clean"
		append using "$data/coded/mc_simulation/mc_120_choiceset_3_clean"
		append using "$data/coded/mc_simulation/mc_120_choiceset_4_clean"
		append using "$data/coded/mc_simulation/mc_120_choiceset_5_clean"
		append using "$data/coded/mc_simulation/mc_120_choiceset_6_clean"
		append using "$data/coded/mc_simulation/mc_120_choiceset_7_clean"
		append using "$data/coded/mc_simulation/mc_120_choiceset_8_clean"
		append using "$data/coded/mc_simulation/mc_120_choiceset_9_clean"
		append using "$data/coded/mc_simulation/mc_120_choiceset_10_clean"
		append using "$data/coded/mc_simulation/mc_120_choiceset_11_clean"
		append using "$data/coded/mc_simulation/mc_120_choiceset_12_clean"
		
		set seed 20221016

			* define utility and the chosen alternative
			
				// define type I EV errors
				gen gumbel = -ln(-ln(runiform()))
				
				// use estimated coefficients
				gen beta_safety0=0.468
				gen beta_safety1=0.705
				gen beta_qual0=0.143
				gen beta_qual1=0.065
				gen beta_time0=-0.014
				gen beta_time1=-0.014
				gen beta_cost0=-0.352
				gen beta_cost1=-0.256		
				
				gen util = .
				
				forval i=0/1{
					replace util = beta_safety`i'*route_saf_mode + beta_qual`i' * first_co + ///
					beta_time`i' * route_time_calc + beta_cost`i' * m_route_cost + gumbel if d_fem==`i'
				}
				
				bys studentid: egen max_util = max(util)
				
				gen chosen = 0
				replace chosen = 1 if util == max_util
				
				count if chosen == 1
			
				* drop routes that are longer than 228mins!
				su route_time_calc if chosen==1, d
				drop if route_time_calc>= 240 //`r(p99)'
				
				bys studentid: egen max_ch = max(chosen)
				drop if max_ch == 0
				drop max_ch
				
				* exclude walking routes that take longer than 2h, here time is in minutes
				drop if route_mode=="walking" & route_time_calc>=120
				drop if route_time_walk>=120
				
				bys studentid: gegen max_ch = max(chosen)
				drop if max_ch == 0
				drop max_ch
				
				save "$data/coded/delete/population_120", replace

				count if chosen == 1
				//mat sim[`num',2] = r(n)
				
				
				gen insamplecoll = (A1_co==12| A1_co==14| ///
									A1_co==18| A1_co==39 | ///
									A1_co == 52 |A1_co==60| A1_co==62 | A1_co == 63)
									
				count if chosen == 1 & insamplecoll==1
				//mat sim[`num',3] = r(n)
				
				gen chosen_insamplecoll = 1 if chosen == 1 & insamplecoll==1
				bys studentid: egen max_ch_insample = max(chosen_insamplecoll)
				
				keep if max_ch_insample == 1
				
				count
				
				keep chosen route_saf_mode first_co route_time_calc m_route_cost studentid d_fem A1_co
				
				save "$safetyfirst/data/coded/mc_simulation/sample_120", replace
			
				keep if chosen == 1
				keep studentid
				
				save "$safetyfirst/data/coded/mc_simulation/sample_120_students", replace
				
				** test
				** create separate data sets for each college and then append in ascending order of quality
				** in order: 39, 63, 18, 60, 62, 12, 14, 52
				local coll_list 12 14 18 39 52 60 62 63
				foreach coll of local coll_list{
					use "$data/coded/mc_simulation/sample_120", clear
					gen chosen_insamplecoll = 1 if chosen == 1 & A1_co == `coll'
					bys studentid: egen max_ch_insample = max(chosen_insamplecoll)
					keep if max_ch_insample == 1
					keep if chosen == 1
					keep studentid
					tempfile sample_studs_`coll'
					save `sample_studs_`coll''
				}
				
				use `sample_studs_39', clear
				save data/coded/mc_simulation/sample_coll_studs_1, replace
				append using `sample_studs_63'
				save data/coded/mc_simulation/sample_coll_studs_2, replace
				append using `sample_studs_18'
				save data/coded/mc_simulation/sample_coll_studs_3, replace
				append using `sample_studs_60'
				save data/coded/mc_simulation/sample_coll_studs_4, replace
				append using `sample_studs_62'
				save data/coded/mc_simulation/sample_coll_studs_5, replace
				append using `sample_studs_12'
				save data/coded/mc_simulation/sample_coll_studs_6, replace
				append using `sample_studs_14'
				save data/coded/mc_simulation/sample_coll_studs_7, replace
				append using `sample_studs_52'
				save data/coded/mc_simulation/sample_coll_studs_8, replace
				
				
				*** test : dataset to take to mc_sim_post_analysis
				
				// 88 regressions : 4 datasets (gradual increase in # of colleges) x 11 size of sample
				local size_list 100 500 900 1300 1700 2100  //100 300 500 700 900 1100 1300 1500 1700 1900 2100
				forval numcoll = 2(3)8 {
				
				set seed 20221016

					cap mkdir "$safetyfirst/data/coded/mc_simulation/sample_`numcoll'"
					cap mkdir "$safetyfirst/data/coded/mc_simulation/sample_`numcoll'"
					
					foreach size of local size_list{
							forval numsim=1/100{
								use "$safetyfirst/data/coded/mc_simulation/sample_coll_studs_`numcoll'", clear
								
								gen rand = runiform()
								sort rand
								gen id = _n
								keep if id<=`size'
								
								merge 1:m studentid using "$safetyfirst/data/coded/mc_simulation/sample_120", keep(3) nogen
								
								keep chosen route_saf_mode first_co route_time_calc m_route_cost studentid d_fem A1_co	
								
								* prep data to be taken to matlab
								forval j=0/1{
									preserve
										keep if d_fem==`j'
										bys studentid: gen mixl_studentid = _n ==1
										replace mixl_studentid = sum(mixl_studentid) 
										gen route_id_num = _n
										gen cs = mixl_studentid
										export delimited mixl_studentid cs chosen route_saf_mode first_co route_time_calc m_route_cost ///
										studentid A1_co ///
										using "$safetyfirst/data/coded/mc_simulation/sample_`numcoll'/sample`j'_`size'_`numsim'" , novarnames replace
									restore
								}
							}
							
						}	
					}
	
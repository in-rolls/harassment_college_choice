/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 24_table_2_gmap_routes_updated.do

Description: 
This dofile creates the Modal Share and Characteristics of Routes Created using Google Maps table
=========================================================================*/

* Import database
	use "${data}/coded/data_postclean_updated_final", clear
	
	keep if chosen_major == A2
	
* keep only delhi residents	
	keep if d_delhires==1
	
* car or uber
	gen d_car_uber = 0
	replace d_car_uber = 1 if d_car==1| d_uber==1
	
* Label variables
	lab var d_bus "\hspace{3mm}Bus"
	lab var d_car_uber "\hspace{3mm}Drive"
	lab var d_metro "\hspace{3mm}Metro"
	lab var d_train "\hspace{3mm}Train"
	lab var d_walk "\hspace{3mm}Walk"

	label var route_saf_mode "\hspace{3mm}Route safety (SD)"
	label var m_route_cost "\hspace{3mm}Monthly travel cost ('000 INR)"
	label var route_time "\hspace{3mm}Travel time (minutes)"
	
	replace d_car_uber = 0 if route_mode=="walking"
	replace m_route_cost =0 if route_mode=="walking" & m_route_cost>0 

* Panel 1: Mode	
	* chosen == 0
	eststo chosen0_0: estpost tabstat d_bus d_metro d_train d_car_uber d_walk ///
		if chosen==0,  ///
		stat(mean sd) columns(statistics) listwise
			
	eststo chosen0_1: estpost tabstat d_bus d_metro d_train d_car_uber d_walk ///
		if chosen==0 & d_fem==1, ///
		stat(mean sd) columns(statistics) listwise 

	eststo chosen0_2: estpost tabstat d_bus d_metro d_train d_car_uber d_walk ///
		if chosen==0 & d_fem==0, ///
		stat(mean sd) columns(statistics) listwise 	
	
	* chosen == 0 and transit
	eststo chosen_transit0: estpost tabstat d_bus d_metro d_train d_car_uber d_walk ///
			if chosen==0 & route_mode == "transit", ///
			stat(mean sd) columns(statistics) listwise
			
	eststo chosen_transit1: estpost tabstat d_bus d_metro d_train d_car_uber d_walk ///
			if chosen==0 & route_mode == "transit" & d_fem==1, ///
			stat(mean sd) columns(statistics) listwise

	eststo chosen_transit2: estpost tabstat d_bus d_metro d_train d_car_uber d_walk ///
			if chosen==0 & route_mode == "transit" & d_fem==0, ///
			stat(mean sd) columns(statistics) listwise
							
	* chosen == 0 and driving
	eststo chosen_driving0: estpost tabstat d_car_uber ///
			if chosen==0 & route_mode == "driving", ///
			stat(mean sd) columns(statistics) listwise
			
	eststo chosen_driving1: estpost tabstat d_car_uber ///
			if chosen==0 & route_mode == "driving" & d_fem==1, ///
			stat(mean sd) columns(statistics) listwise

	eststo chosen_driving2: estpost tabstat d_car_uber ///
			if chosen==0 & route_mode == "driving" & d_fem==0, ///
			stat(mean sd) columns(statistics) listwise

	
	* chosen == 0 and walking	
	eststo chosen_walking0: estpost tabstat d_walk ///
			if chosen==0 & route_mode == "walking", ///
			stat(mean sd) columns(statistics) listwise
			
	eststo chosen_walking1: estpost tabstat d_walk ///
			if chosen==0 & route_mode == "walking" & d_fem==1, ///
			stat(mean sd) columns(statistics) listwise

	eststo chosen_walking2: estpost tabstat d_walk ///
			if chosen==0 & route_mode == "walking" & d_fem==0, ///
			stat(mean sd) columns(statistics) listwise
			
* Panel 2: Route Characteristics
	* chosen == 0
	eststo chosen0_0_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0,  ///
			stat(mean sd) columns(statistics) listwise
			
	eststo chosen0_1_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & d_fem==1, ///
			stat(mean sd) columns(statistics) listwise 

	eststo chosen0_2_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & d_fem==0, ///
			stat(mean sd) columns(statistics) listwise 	
	
	* chosen == 0 and transit
	eststo chosen_transit0_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & route_mode == "transit", ///
			stat(mean sd) columns(statistics) listwise
			
	eststo chosen_transit1_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & route_mode == "transit" & d_fem==1, ///
			stat(mean sd) columns(statistics) listwise

	eststo chosen_transit2_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & route_mode == "transit" & d_fem==0, ///
			stat(mean sd) columns(statistics) listwise
			
				
	* chosen == 0 and driving
	eststo chosen_driving0_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & route_mode == "driving", ///
			stat(mean sd) columns(statistics) listwise
			
	eststo chosen_driving1_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & route_mode == "driving" & d_fem==1, ///
			stat(mean sd) columns(statistics) listwise

	eststo chosen_driving2_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & route_mode == "driving" & d_fem==0, ///
			stat(mean sd) columns(statistics) listwise

	
	* chosen == 0 and walking	
	eststo chosen_walking0_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & route_mode == "walking", ///
			stat(mean sd) columns(statistics) listwise
			
	eststo chosen_walking1_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & route_mode == "walking" & d_fem==1, ///
			stat(mean sd) columns(statistics) listwise

	eststo chosen_walking2_2: estpost tabstat route_saf_mode m_route_cost route_time ///
			if chosen==0 & route_mode == "walking" & d_fem==0, ///
			stat(mean sd) columns(statistics) listwise			

	* Output table

	* Panel 1: Mode
	esttab chosen0_0 chosen0_1 chosen0_2 ///
		chosen_transit0 chosen_transit1 chosen_transit2 ///
		chosen_driving0 chosen_driving1 chosen_driving2 ///
		chosen_walking0 chosen_walking1 chosen_walking2 ///
		using "${output}/tables/gmaps_summary_updated.tex", ///
		cells (mean(fmt("%12.2fc")) sd(fmt("%12.2fc") par([ ]))) ///
		noobs unstack nomtitles collabels(,none) ///
		prehead("\begin{tabular}{l*{12}{c}} \hline \hline" ///
			"&\multicolumn{3}{c}{All routes} &\multicolumn{3}{c}{Public transit} &\multicolumn{3}{c}{Driving only} &\multicolumn{3}{c}{Walking only} \\" ///
			"\cmidrule(lr){2-4} \cmidrule(lr){5-7} \cmidrule(lr){8-10} \cmidrule(lr){11-13}" ///
			" & Total & Female & Male & Total & Female & Male & Total & Female & Male & Total & Female & Male \\" ///
			"\vspace{0.1cm}") ///
		posthead("\hline \textit{Mode}& & & & & & & & & & &\\")  	///
		label replace	fragment ///

*Panel 2: Route Characteristics
	esttab chosen0_0_2 chosen0_1_2 chosen0_2_2 ///
		chosen_transit0_2 chosen_transit1_2 chosen_transit2_2 ///
		chosen_driving0_2 chosen_driving1_2 chosen_driving2_2 ///
		chosen_walking0_2 chosen_walking1_2 chosen_walking2_2 ///
		using "${output}/tables/gmaps_summary_updated.tex", ///
		cells (mean(fmt("%12.2fc")) sd(fmt("%12.2fc") par([ ]))) ///
		label nomtitle nonumber nolines noeqlines collabels(none) ///
		obslast append fragment	 stats(N,label("\\ Observations") fmt("%9.0fc")) ///
		posthead("\textit{Route Characteristics}& & & & & & & & & & &\\")  	///
		postfoot("\hline" "\end{tabular}") 
	
	
	

/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 25_table_2_travel_behavior_updated.do

Description: This dofile creates the Travel Mode Choice and Harrassment table
=========================================================================*/

* Import database
	use "${data}/coded/data_postclean_updated_final", clear

	keep if chosen_major == A2
	destring A1, replace

* number of routes in cs for each student - total
	cap drop x
	gen x = 1
	bys studentid: egen numroutes = total(x)
	replace numroutes = numroutes - 1 // delete the one chosen route

* number of routes in cs per college in cs
	bys studentid A1_co: egen numroutes_coll = total(x)
	replace numroutes_coll = numroutes_coll - 1 if A1==A1_co

* number of colleges in student choice set that are women only
	bys studentid A1_co: gen ccs_wo = _n==1 if womenonly==1
	bys studentid: egen numincs_wo = sum(ccs_wo)
	drop ccs_wo

* joint travel behavior
	destring B8_a, replace
	
	gen d_alwaystravelwith = B8_a==1
	
* who they travel with
	forval i=1/6{
		gen dt_`i' = 0
		replace dt_`i' = 1 if regexm(B8_b, "`i'")==1
		ttable2 dt_`i', by(d_fem)
	}

	gen d_parents_sibling = (dt_3==1| dt_4==1)
	gen d_relatives = (dt_3==1| dt_4==1| dt_5==1)

	rename dt_1 d_friends
	
* keep only chosen routes to calculate summary stats	
	keep if chosen==1
	drop if d_shortsurvey==1
	keep if d_delhires==1

* car or uber
	gen d_car_uber = 0
	replace d_car_uber = 1 if d_car==1| d_uber==1

* Label variables
	lab var d_auto "\hspace{3mm}Auto rickshaw"
	lab var d_bus "\hspace{3mm}Bus"
	lab var d_car_uber "\hspace{3mm}Car or Uber"
	lab var d_metro "\hspace{3mm}Metro"
	lab var d_onlyladies "\hspace{3mm}Ladies compartment"
	lab var d_train "\hspace{3mm}Train"
	lab var d_walk "\hspace{3mm}Walk"
	lab var d_alwaystravelwith "\hspace{3mm}Always travel with someone"
	lab var d_parents_sibling "\hspace{3mm}Parents or Siblings"
	lab var d_friends "\hspace{3mm}Friends"


* stats used to calculate the usage volume normalized route safety score 

	replace d_uber = 0 if d_uber == .	
	su d_car d_uber d_motorcycle d_scooter if d_fem==1


	* getting stats ready for esstab 

	* Panel 1
		eststo all: quietly estpost tabstat ///
			d_auto d_bus d_car_uber d_metro d_train d_walk, stat(mean sd) column(stats)

		eststo fem: quietly estpost tabstat ///
			d_auto d_bus d_car_uber d_metro d_onlyladies d_train d_walk if d_fem == 1 , stat(mean sd) column(stats)
	
		eststo male: quietly estpost tabstat ///
			d_auto d_bus d_car_uber d_metro d_train d_walk if d_fem == 0 , stat(mean sd) column(stats)
	
		gen d_fem1 = 1 if d_fem == 0
		replace d_fem1 = 0 if d_fem == 1

		eststo f_m: estpost ttest ///
			d_auto d_bus d_car_uber d_metro d_train d_walk, by(d_fem1)
	
	* Panel 2
		eststo all_1: quietly estpost tabstat ///
			d_alwaystravelwith d_parents_sibling d_friends, stat(mean sd) column(stats)

		eststo fem_1: quietly estpost tabstat ///
			d_alwaystravelwith d_parents_sibling d_friends if d_fem == 1 , stat(mean sd) column(stats)
	
		eststo male_1: quietly estpost tabstat ///
			d_alwaystravelwith d_parents_sibling d_friends if d_fem == 0 , stat(mean sd) column(stats)
	
		eststo f_m_1: quietly estpost ttest ///
			d_alwaystravelwith d_parents_sibling d_friends, by(d_fem1)

	
*- Combine panels

* Panel 1: Mode
esttab all fem male f_m using "${output}/tables/table_3_updated.tex", ///
		fragment replace ///
		label nostar noobs nonumbers collabels(,none)  ///
		cells("mean(fmt(2) pattern(1 1 1 0)) sd(fmt(2) pattern(1 1 1 0)  par([ ])) b(nostar pattern(0 0 0 1) fmt(2) ) se(pattern(0 0 0 1) par fmt(2))") /// 
		order(d_auto d_bus d_car_uber d_metro d_onlyladies d_train d_walk) ///
		title("Table 2: Travel Mode Choice and Harassment") ///
		prehead("\begin{tabular}{@{}l@{}l@{}} %here" ///
			"\begin{tabular}{l*{8}{c}}" ///
			"\hline \hline" ///
			"& \multicolumn{2}{c}{Total} & \multicolumn{2}{c}{Female} & \multicolumn{2}{c}{Male} & \multicolumn{2}{c}{(Female - Male)} \\" ///
			"\cmidrule(lr){2-3} \cmidrule(lr){4-5} \cmidrule(lr){6-7} \cmidrule(lr){8-9}" ///
		"& Mean & SD & Mean & SD & Mean & SD & Mean & SE \\" ///
		" \linespread{0.0}\vspace{-1em}" ) /// 
		posthead("\hline \textit{Mode} & & & & & & & & \\")  
		
*Panel 2: Joint travel behavior
esttab all_1 fem_1 male_1 f_m_1 using "${output}/tables/table_3_updated.tex", ///
		append fragment ///
		label nostar noobs nonumbers nolines collabels(,none) ///
		prehead(" \linespread{0.0}\vspace{-1em}") ///
		posthead("\textit{Joint travel behaviour} & & & & & & & & \\") ///
		cells("mean(fmt(2) pattern(1 1 1 0)) sd(fmt(2) pattern(1 1 1 0)  par([ ])) b(nostar pattern(0 0 0 1) fmt(2) ) se(pattern(0 0 0 1) par fmt(2))") /// 
		prefoot("\hline") ///
		postfoot("\end{tabular}" ///
		"& %here" ///
		"\begin{tabular}{c} \hline \hline" ///
		"Harassment \vspace{0.3cm} \\" ///
		"Incidents \\ \hline" /// Add harassment column information
		"\\ 0.07 \\ 0.40 \\ 0.14 \\ 0.16 \\ \\ 0.05 \\ - \\ \\ \\ \\ \\" ///
		"\hline" ///
		" \linespread{0.0}\vspace{-1em}" ///
		"\end{tabular}" ///
		"\end{tabular}") 


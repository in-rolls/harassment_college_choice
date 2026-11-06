/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 23_table_1_summary_stats_updated.do

Description: This dofile creates the Summary statistics table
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
	bys d_fem: su numroutes_coll

* number of colleges in student choice set
	cap drop numincs
	bys studentid A1_co: gen ccs = _n==1
	bys studentid: egen numincs = sum(ccs)
	drop ccs
	
* number of colleges in student choice set that are women only
	bys studentid A1_co: gen ccs_wo = _n==1 if womenonly==1
	bys studentid: egen numincs_wo = sum(ccs_wo)
	drop ccs_wo

* delhi residents
	tab d_delhires if chosen==1

* delhi residents by gender (included in summary table)
	tab d_delhires d_fem if chosen==1, column

* Proportion surveyed
	eststo samp: quietly estpost tabstat  ///
		d_delhires if chosen==1
	eststo samp_1: quietly estpost tabstat ///
		d_delhires  if d_fem == 1 & chosen==1 
	eststo samp_2: quietly estpost tabstat ///
		d_delhires if d_fem == 0 & chosen==1
	
* keep only chosen routes to calculate summary stats	
	keep if chosen==1
	drop if d_shortsurvey==1
	keep if d_delhires==1

* num of delhi residents - total
	count
	global total_n : display %12.0fc `r(N)'

* delhiresident females
	count if d_fem == 1
	global female_n: display %12.0fc `r(N)'

* delhiresident males
	count if d_fem == 0
	global male_n: display %12.0fc `r(N)'

* Label variables
	label var d_delhires "Proportion surveyed"
	label var d_fem "Female"
	label var C5 "High school exam score (\%)"
	label var ses_ind "Socio-economic status"
	label var numincs "Number of colleges in choice set"
	lab var num_maj "Number of majors applied"
	label var first_co "First cutoff score"
	label var abs_rank "Absolute rank"
	label var rank_1co "Rank in choice set"
	label var sdist "Distance (km.)"
	label var annual_fees "Annual Tuition ('000 INR)"
	label var college_size "Size of college"
	label var num_courses "Number of majors"
	label var boarding "Boarding college"
	label var womenonly "Women only college"
	label var route_saf_mode "Route safety (SD)"
	label var m_route_cost "Monthly travel cost ('000 INR)"
	label var route_time "Travel time (minutes)"

gen d_fem1 = 0 if d_fem == 1
replace d_fem1 =1 if d_fem == 0

* Panel 1: student characteristics
	eststo fem: quietly estpost tabstat ///
		d_fem
	eststo all_1: quietly estpost summarize ///
		ses_ind C5 num_maj numincs
	eststo female_1: quietly estpost summarize ///
		ses_ind C5 num_maj numincs  if d_fem == 1
	eststo male_1: quietly estpost summarize ///
		ses_ind C5 num_maj numincs if d_fem == 0
	eststo diff_1: quietly estpost ttest ///
		ses_ind C5 num_maj numincs , by(d_fem1)

* Panel 2: college characteristics
	eststo all_2: quietly estpost summarize  ///
		first_co abs_rank rank_1co sdist annual_fees college_size num_courses boarding
	eststo female_2: quietly estpost summarize ///
		first_co abs_rank rank_1co sdist annual_fees college_size num_courses boarding womenonly if d_fem == 1
	eststo male_2: quietly estpost summarize ///
		first_co abs_rank rank_1co sdist annual_fees college_size num_courses boarding if d_fem == 0
	eststo diff_2: quietly estpost ttest ///
		first_co abs_rank rank_1co sdist annual_fees college_size num_courses boarding, by(d_fem1)

* Panel 3: route characteristics
	eststo all_3: quietly estpost summarize ///
		route_saf_mode m_route_cost route_time
	eststo female_3: quietly estpost summarize ///
		route_saf_mode m_route_cost route_time if d_fem == 1
	eststo male_3: quietly estpost summarize ///
		route_saf_mode m_route_cost route_time if d_fem == 0
	eststo diff_3: quietly estpost ttest ///
		route_saf_mode m_route_cost route_time, by(d_fem1)
	
*------ Output table -------*

*- Export matrix

** Panel 1:
esttab samp samp_1 samp_2 using "${output}/tables/table_1_updated_v2.tex", replace ///
		fragment  												///
		cells("mean(fmt(2) pattern(1 1 1 0)) sd(fmt(2) pattern(1 1 1 0)  par([ ])) b(nostar pattern(0 0 0 1) fmt(2) ) se(pattern(0 0 0 1) par fmt(2))") /// 
		label nostar noobs nonumbers collabels(,none)  ///
		title("Table 1: Summary Statistics") ///
		prehead("\begin{tabular}{lcccccccc} \hline \hline" ///
		"&\multicolumn{2}{c}{Total} &\multicolumn{2}{c}{Female} &\multicolumn{2}{c}{Male} &\multicolumn{2}{c}{Female - Male} \\" ///
		"& \multicolumn{2}{c}{\textit{N = $total_n}} & \multicolumn{2}{c}{\textit{N = $female_n}} & \multicolumn{2}{c}{\textit{N = $male_n}} & \multicolumn{2}{c}{} \\" ///
		"\cmidrule(lr){2-3} \cmidrule(lr){4-5} \cmidrule(lr){6-7} \cmidrule(lr){8-9}" ///
		"& Mean & SD & Mean & SD & Mean & SD & Mean Diff. & SE" ///
		" \linespread{0.0}\vspace{-1em} \\\\" ) /// 
		posthead("\textbf{A. Student Characteristics} & & & & & & & & \\ \cmidrule(lr){1-1}")  

* Female information		
esttab fem using "${output}/tables/table_1_updated_v2.tex", append ///
		fragment  ///
		cells("mean(fmt(2) pattern(1 1 1 0))") /// 
		prehead ("\linespread{0.0}\vspace{-1em}") ///
		posthead("Proportion of Delhi residents& 0.99 & &0.99 & &0.99 & & & \\") ///
		label nostar noobs nonumbers nolines collabels(,none) 	

* Student Characteristics
esttab all_1 female_1 male_1 diff_1 using "${output}/tables/table_1_updated_v2.tex", append ///
		fragment  												///
		cells("mean(fmt(2) pattern(1 1 1 0)) sd(fmt(2) pattern(1 1 1 0)  par([ ])) b(nostar pattern(0 0 0 1) fmt(2) ) se(pattern(0 0 0 1) par fmt(2))") /// 
		prehead ("\linespread{0.0}\vspace{-1em}") ///
		label nostar noobs nonumbers nolines collabels(,none) 								
																
** Panel 2:

esttab all_2 female_2 male_2 diff_2 using "${output}/tables/table_1_updated_v2.tex", append ///
		fragment  												///
		cells("mean(pattern(1 1 1 0) fmt(%8.2fc)) sd(fmt(%8.2fc) pattern(1 1 1 0)  par([ ])) b(nostar pattern(0 0 0 1) fmt(2) ) se(pattern(0 0 0 1) par fmt(2))") /// 
		label nostar noobs nonumbers nolines collabels(,none) ///
		posthead("\textbf{B. College Characteristics} &  &  & & & & & & \\ \cmidrule(lr){1-1}")
		
		
** Panel 3:	

esttab all_3 female_3 male_3 diff_3 using "${output}/tables/table_1_updated_v2.tex", append  ///
		fragment  												///
		cells("mean(fmt(2) pattern(1 1 1 0)) sd(fmt(2) pattern(1 1 1 0)  par([ ])) b(nostar pattern(0 0 0 1) fmt(2) ) se(pattern(0 0 0 1) par fmt(2))") /// 
		label nostar noobs nonumbers nolines collabels(,none) ///
		posthead("\textbf{C. Route Characteristics} &  &  & & & & & &\\ \cmidrule(lr){1-1} ")	 ///
		prefoot("\hline") ///
		postfoot("\end{tabular}") 

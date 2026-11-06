/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 37_table_nondelhi_updated.do

Description: 
This dofile creates the table
Summary Statistics for non-Delhi residents
=========================================================================*/

	* Import data from full survey with no identifiers to make the intro graphs
	use "${data}/coded/data_postclean_updated_final.dta", clear
	
	keep if chosen_major == A2
	
	* keep only chosen routes to calculate summary stats	
	keep if chosen==1
	drop if d_shortsurvey==1
	keep if d_delhires==0

	* num of delhi residents - total
	count
	global total_n: display %12.0fc `r(N)'

	* delhiresident females
	count if d_fem == 1
	global female_n: display %12.0fc `r(N)'

	* delhiresident males
	count if d_fem == 0
	global male_n: display %12.0fc `r(N)'

	* Label variables
	label var d_fem "Female"
	label var C5 "High school exam score (\%)"
	label var ses_ind "SES index"
	label var numincs "Number of colleges in choice set"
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

	* Panel 1: student
	eststo all_1: quietly estpost summarize ///
		C5 ses_ind 
	eststo female_1: quietly estpost summarize ///
		C5 ses_ind if d_fem == 1
	eststo male_1: quietly estpost summarize ///
		C5 ses_ind if d_fem == 0
	eststo diff_1: quietly estpost ttest ///
		C5 ses_ind, by(d_fem)

	* Panel 2: college
	eststo all_2: quietly estpost summarize ///
		first_co abs_rank rank_1co sdist annual_fees college_size num_courses boarding
	eststo female_2: quietly estpost summarize ///
		first_co abs_rank rank_1co sdist annual_fees college_size num_courses boarding womenonly if d_fem == 1
	eststo male_2: quietly estpost summarize ///
		first_co abs_rank rank_1co sdist annual_fees college_size num_courses boarding if d_fem == 0
	eststo diff_2: quietly estpost ttest ///
		first_co abs_rank rank_1co sdist annual_fees college_size num_courses boarding, by(d_fem)

	* Panel 3: route
	eststo all_3: quietly estpost summarize ///
		route_saf_mode m_route_cost route_time
	eststo female_3: quietly estpost summarize ///
		route_saf_mode m_route_cost route_time if d_fem == 1
	eststo male_3: quietly estpost summarize ///
		route_saf_mode m_route_cost route_time if d_fem == 0
	eststo diff_3: quietly estpost ttest ///
		route_saf_mode m_route_cost route_time, by(d_fem)

	
	* Output table
	
* Panel 1:
esttab all_1 female_1 male_1 diff_1 using "${output}/tables/table_x_nondelhi_updated.tex", replace ///
		fragment  												///
		cells("mean(pattern(1 1 1 0) fmt(2) label(Mean)) sd(pattern(1 1 1 0) label(SD) par([ ])) b(nostar pattern(0 0 0 1) fmt(2) label(Mean Diff.)) se(pattern(0 0 0 1) par fmt(2) label(SE))") ///
		label nostar noobs nonumbers ///
		title("Table 3: Summary Statistics") ///
		prehead("\begin{tabular}{lcccccccc} \hline \hline" ///
		"&\multicolumn{2}{c}{All} &\multicolumn{2}{c}{Female} &\multicolumn{2}{c}{Male} &\multicolumn{2}{c}{Female - Male} \\" ///
		"& \multicolumn{2}{c}{\textit{N = $total_n}} & \multicolumn{2}{c}{\textit{N = $female_n}} & \multicolumn{2}{c}{\textit{N = $male_n}} & \\" ///
		"\cmidrule(lr){2-3} \cmidrule(lr){4-5} \cmidrule(lr){6-7} \cmidrule(lr){8-9}" ///
		" \linespread{0.0}\vspace{-1em}" ) /// 
		posthead("\textbf{A. Student Characteristics} &  &  & & & & & \\ " ///
		"\cmidrule(lr){1-1}" 	///
		"Female & 0.55 & & & & & & & \\" ) 
									

*Panel 2:
esttab all_2 female_2 male_2 diff_2 using "${output}/tables/table_x_nondelhi_updated.tex", append ///
		fragment  												///
		cells("mean(pattern(1 1 1 0) fmt(%8.2fc)) sd(pattern(1 1 1 0) par([ ])) b(nostar pattern(0 0 0 1) fmt(2)) se(pattern(0 0 0 1) par fmt(2))") ///
		label nostar noobs nonumbers nolines collabels(,none)  ///
		posthead("\textbf{B. College Characteristics} &  &  & & & & & \\ \cmidrule(lr){1-1}")
															
		
*Panel 3:	

esttab all_3 female_3 male_3 diff_3 using "${output}/tables/table_x_nondelhi_updated.tex", append ///
		fragment  												///
		cells("mean(pattern(1 1 1 0) fmt(2)) sd(pattern(1 1 1 0) par([ ])) b(nostar pattern(0 0 0 1) fmt(2)) se(pattern(0 0 0 1) par fmt(2))") ///
		label nostar noobs nonumbers nolines collabels(,none) ///
		posthead("\textbf{C. Route Characteristics} &  &  & & & & & \\ \cmidrule(lr){1-1} ")	 ///
		prefoot("\hline") ///
		postfoot("\end{tabular}") 


/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 39_num_maj_descriptives.do

overlap in choice of colleges for majors that students apply to frequently together
Dofile creates the table:
Number of majors to which students applied
=========================================================================*/

	clear all
	set more off
		
	* Import database
		use "${data}/coded/data_postclean_updated_final", clear
		duplicates drop studentid, force
		keep if d_delhires==1
		
		tab C8_cleaned
		
	* Created in alldata_analysis_updated2, line 49
		gen num_maj_table = num_maj
		tostring num_maj_table, replace
		replace num_maj_table = "$\geq$ 5" if num_maj>=5
		estpost tabulate num_maj_table
		
	* Create output table
	esttab using "${output}/tables/num_majors.tex", cells("pct(fmt(2))") ///
		replace nonumber noline nomtitle collabels(,none) drop(Total) ///
		order(1 2 3 4 ) ///
		stats(N,label("Observations") fmt("%9.0fc")) ///
		prehead("\begin{tabular}{l*{2}{c}} \hline\hline" ///
		"\textbf{Number of Majors} & \% students \\ \hline") ///
		postfoot("\hline" "\end{tabular}") 
	
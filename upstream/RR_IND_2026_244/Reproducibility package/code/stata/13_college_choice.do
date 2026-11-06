/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 13_college_choice.do

Description: 
this files analyses the google form data received from schools in 2022
Table: How students choose majors and college at the time of admission
=========================================================================*/

	clear all
    cd "$safetyfirst"

	* load data from google forms
	insheet using "${data}/raw/Survey of College Choice_v3003.csv", comma
	
	count
	local total = r(N)
		
	* rename vars
	rename nameoftheschoolyoucurrentlyatten school
	rename whatisyourgender gender
	rename whichclassareyouin class
	rename areyoufamiliarwiththeprocessofad admissions_process
	rename courseofstudy course
	rename collegequality college
	rename locationofcollege location
	rename safetywhiletravelingtoandfromcol travel_safety
	rename careerprospectsaftercollege career_pros
	rename inwhatsequencewillyouchoosebetwe sequence

	* Clean school variable
	replace school = lower(school)
	
	* Remove spaces
	replace school = strtrim(school)
		
	* Remove characteres
	replace school = subinstr(school, ",", "", .)
	replace school = subinstr(school, "'", "", .)
	replace school = subinstr(school, ".", "", .)
	replace school = subinstr(school, "  ", " ", .)
	replace school = ustrto(ustrnormalize(school, "nfd"), "ascii", 2)
	replace school = "ambassador school dubai" if school == "ambassador school" | school == "asd"
	replace school = "dav public school" if school == "dav vasant kunj"
	replace school = "gems international school" if school == "gem international school"
	replace school = "government senior secondary school" if school == "government school in new delhi" | school == "govtsrsecschool"
	replace school = "jawahar navodaya vidyalaya" if school == "jawahar navodaya vidya" | school == "jnv" | school == "jnv udupi"
	replace school = "kasthurba gandhi junior college for women" if school == "kasthurba gandhi junior college" | school == "kasthurba gandhi junior college for womans" // Kasturba Balika Vidyalaya
	replace school = "st columbas school" if school == "modern school;st columbas school" 
	replace school = "rajkiya pratibha vikas vidhyalaya" if school == "rpvv lajpat nagar" 
	replace school = "ryan international school" if school == "ryan international vasant kunj" 
	replace school = "vidyagyan school" if school == "vidgyagyan school" | school == "vidyagyan" | school == "vidyagyan school bulandshahr"

	* Create dummy = 1 if college is not in Delhi
	gen notindelhi = 0
	replace notindelhi = 1 if 	regexm(school, "sitapur") == 1 | regexm(school, "j&k")==1 | ///
								regexm(school, "buldhana")==1 | regexm(school, "koppal")==1 | ///
								regexm(school, "leh lada") == 1 | regexm(school, "akola") == 1 | ///
								regexm(school, "pargana") == 1 | regexm(school, "hassan") == 1
	replace notindelhi = 1 if school == "sos hermann gmeiner school"
	replace notindelhi = 1 if school == "college of commerce arts and science"
	replace notindelhi = 1 if school == "not attended"
	replace notindelhi = 1 if school == "jnv dk"
	replace notindelhi = 1 if school == "study hall prerna girls school"
	replace notindelhi = 1 if school== "ambassador school dubai"
	replace notindelhi = 1 if school== "thakuranichak union high school"
	replace notindelhi = 1 if school =="gems international school"

	gen d_fem = 0 
	replace d_fem = 1 if gender=="Female"

	gen class_num = 12 if class=="Class 12"
	replace class_num = 11 if class=="Class 11"

	gen admissions = 0
	replace admissions = 1 if admissions_process=="Yes"
	replace admissions = 2 if admissions_process=="Maybe"

	gen d_course_first = 0
	replace d_course_first = 1 if regexm(sequence, "Choose course") == 1
	lab var d_course_first "Choose major, then college"
		
	gen d_coll_first = 0
	replace d_coll_first = 1 if regexm(sequence, "Choose college") == 1
	lab var d_coll_first "Choose college, then major"

	gen d_combination = 0
	replace d_combination = 1 if regexm(sequence, "Choose from a combination") == 1
	lab var d_combination "Choose from combination of colleges and majors"

	* attribute importance	
	local att_list "college course location travel_safety career_pros"
	foreach att of local att_list{
		gen d_`att'_imp = `att'==5
		gen d_`att'_imp2 = (`att'==5 | `att'==4)
			
		ttest d_`att'_imp, by(d_fem)
			
		ttest d_`att'_imp if notindelhi==0 & class == "Class 12", by(d_fem)
			
		ttest d_`att'_imp2, by(d_fem)
			
		ttest d_`att'_imp2 if notindelhi==0 & class == "Class 12", by(d_fem)
	}
		

	* how many people choose course , combination and college 
	keep if notindelhi==0 & class == "Class 12"
			
	bys d_fem: su d_course_first d_coll_first d_combination 
			
	ttest d_college_imp == d_course_imp
	ttest d_location_imp == d_course_imp
	ttest d_travel_safety_imp == d_course_imp
	ttest d_career_pros_imp == d_course_imp
			
	preserve
			
		collapse 	(mean) 	meancollege = d_college_imp ///
							meancourse = d_course_imp ///
							meanlocation = d_location_imp ///
							meants = d_travel_safety_imp ///
							meancp = d_career_pros_imp ///
					(sd) 	sdcollege = d_college_imp ///
							sdcourse = d_course_imp ///
							sdlocation = d_location_imp ///
							sdts = d_travel_safety_imp ///
							sdcp = d_career_pros_imp ///
					(count) n = d_college_imp, by(d_fem)
			
	restore
	
	* Get total number of students
	count 
	global student: display %12.0fc `r(N)'
			
	* Get female proportion
	sum d_fem
	global fem: display %12.2fc `r(mean)'

	* Get number of schools
	levelsof school
	global numschool: display %12.0fc `r(r)'
			
	* how students think about course importance, college importance and other attributes
		
	eststo seq1: estpost su d_course_first 	
	estadd local tstat = "-"
			
	eststo seq2: estpost su d_combination
	ttest d_combination == d_course_first
	estadd local tstat = r(t)	
			
	eststo seq3: estpost su d_coll_first
	ttest d_coll_first == d_course_first
	estadd local tstat = r(t)	
	
	lab var d_career_pros_imp "Career propospects"
	lab var d_college_imp "College quality"
	lab var d_travel_safety_imp  "Travel safety"		
	lab var d_location_imp "College location"
	lab var d_course_imp "Major of choice"
			
		
	* v2:
	eststo datt1: estpost su d_career_pros_imp
	su d_career_pros_imp
	estadd local obs = r(N)
	ttest d_career_pros_imp == d_course_imp
	estadd local se = r(se)		
		
	eststo att2: estpost su d_course_imp
	su d_course_imp
	estadd local obs = r(N)
	estadd local se = "-"
		
	eststo att3: estpost su d_college_imp 
	su d_college_imp 
	estadd local obs = r(N)
	ttest d_college_imp == d_course_imp
	estadd local se = r(se)
			
	eststo att4: estpost su d_travel_safety_imp
	su d_travel_safety_imp
	estadd local obs = r(N)
	ttest d_travel_safety_imp  == d_course_imp
	estadd local se = r(se)		
		
	eststo att5: estpost su d_location_imp
	su d_location_imp
	estadd local obs = r(N)
	ttest d_location_imp == d_course_imp
	estadd local se = r(se)		

			
	* Estimations for table

	* Panel 1
		eststo seq4: estpost su d_course_first d_combination d_coll_first
		
		* Get female proportion
		tab gender

	* Panel 2 
		expand 2, g(new)
		gen diff1 = cond(new, d_course_imp, d_course_imp)
		gen diff2 = cond(new, d_college_imp, d_course_imp)
		gen diff3 = cond(new, d_travel_safety_imp, d_course_imp)
		gen diff4 = cond(new, d_location_imp, d_course_imp)
		eststo att6: estpost su diff1 diff2 diff3 diff4 if new
		eststo att7: estpost ttest diff2 diff3 diff4, by(new)

		lab var diff4 "College location"
		lab var diff3  "Travel safety"
		lab var diff2 "College quality"
		lab var diff1 "Major of choice"
		
	* Output table

	* Panel 1: Sequence of choice
		esttab seq4 using "${output}/tables/college_choice.tex", replace ///
		cells("mean(pattern(1 0)  fmt(2)) sd(fmt(2) pattern(1 0)  par([ ])) b(nostar pattern(0 1) fmt(2) ) se(pattern(0 1) par fmt(2))") /// 
			fragment nomti		///
			label nostar noobs collabels(,none) nonumbers ///
			title("Table: How students choose colleges and majors") ///
			prehead("\begin{threeparttable}" ///
			"\begin{tabular}{ccccc} \hline \hline" ///
			"& Mean & SD & Course-Att & SE \\") ///
			posthead("\textbf{A. Sequence of Choice} &  &  & \\ \cmidrule(lr){1-1}")
		
	* Panel 2: Attributes
		esttab att6 att7 using "${output}/tables/college_choice.tex", append ///
		cells("mean(pattern(1 0) fmt(2)) sd(fmt(2) pattern(1 0) par([ ])) b(nostar pattern(0 1) fmt(2) ) se(pattern(0 1) par fmt(2))") /// 
			fragment	///
			label nostar noobs nonumbers nolines nomtitles collabels(,none) ///
			order(diff1 diff2 diff3 diff4) ///
			posthead("\\ \textbf{B. Attributes} &  &  & & \\ \cmidrule(lr){1-1} ")	 ///
			postfoot("\linespread{0.0}\vspace{-0.5em}" ///
			"\\ Students & $student & & & \\" ///
			"Female & $fem & & & \\" ///
			"\hline \end{tabular}" ///
			"\begin{tablenotes} \footnotesize \item {\textit{Notes}: Based on sample of Class 12 students enrolled in a school based in Delhi NCR. The data is from an online survey conducted between January - March 2022."} ///
			"\end{tablenotes} \end{threeparttable}") 
		


/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 1_5_subject_cleaning.do

Description: This do file cleans all cutoffs based on each college's criteria	

called in 1_alldata_analysis_updated2.do
=========================================================================*/


* C6_a
replace C6_a = lower(C6_a)
replace	C6_a	=	subinstr(C6_a,"pol.science","political science",.	)
replace	C6_a	=	subinstr(C6_a,"b. law","businesslaw",.	)

* dealing with "other" subjects
split Other, p(",") //"-"
split C6_a if Other!="", p(",")

cap gen Other2 = .

destring Other1 Other2, replace


* number of subjects filled
	forval j = 1/6{
		gen d_count`j' = 0
		replace d_count`j' = 1 if C6_a`j'!=""
	}
	
gen sub_count_rep = d_count1+d_count2+d_count3+d_count4+d_count5+d_count6 // generated only for those who have an "other" subject

* creating a variable for each of the other subjects
* sub 4 to 6 is where the others are
replace C6_a = proper(C6_a)

forval i = 1/6{
replace C6_a`i' = proper(C6_a`i')
replace C6_a`i' = trim(C6_a`i')
replace C6_a`i' = subinstr(C6_a`i', " ", "",.)
replace C6_a`i' = "Political Science" if C6_a`i'=="Pol. Science"
replace C6_a`i' = "Political Science" if C6_a`i'=="Pol.Science"
replace C6_a`i' = "EnglishCore" if C6_a`i'=="English Course"
replace C6_a`i' = "EnglishCore" if C6_a`i'=="English Core"
replace C6_a`i' = "EnglishElective" if C6_a`i'=="English Elective"
replace C6_a`i' = "EnglishElective" if C6_a`i'=="English Function"
replace C6_a`i' = "EnglishElective" if C6_a`i'=="Functional English"
replace C6_a`i' = "EnglishElective" if C6_a`i'=="English Alternative" 
replace C6_a`i' = "EnglishElective" if C6_a`i'=="Alternative English"
replace C6_a`i' = "Physical Education" if C6_a`i'=="Ph. Education"
replace C6_a`i' = "Physical Education" if C6_a`i'=="Physical Science"
replace C6_a`i' = "Mathematics" if C6_a`i'=="Maths"
	
replace C6_a`i' = "Arabic" if C6_a`i'=="Arabic"
replace C6_a`i' = "FineArts" if C6_a`i'=="Fine Arts"
replace C6_a`i' = "FineArts" if C6_a`i'=="Painting"
replace C6_a`i' = "FineArts" if C6_a`i'=="Drawing"
replace C6_a`i' = "FineArts" if C6_a`i'=="Commercial Art"
replace C6_a`i' = "FineArts" if C6_a`i'=="Communication Art"
replace C6_a`i' = "FineArts" if C6_a`i'=="Painitng"
replace C6_a`i' = "Ip" if C6_a`i'=="Information Practices"
replace C6_a`i' = "Ip" if C6_a`i'=="Info Practices"
replace C6_a`i' = "Ip" if C6_a`i'=="Informative Practice"
replace C6_a`i' = "Ip" if C6_a`i'=="Informatics"
replace C6_a`i' = "Ip" if C6_a`i'=="Informatics Practices"
replace C6_a`i' = "Ip" if C6_a`i'=="I.p"
replace C6_a`i' = "Ip" if C6_a`i'=="I.P"
replace C6_a`i' = "MassComm" if C6_a`i'=="Mass Communication"
replace C6_a`i' = "Music" if C6_a`i'=="Music Instrumental"
replace C6_a`i' = "Music" if C6_a`i'=="Hindustani Vocational Music"
replace C6_a`i' = "BusinessLaw" if C6_a`i'=="B. Law"
replace C6_a`i' = "Commerce" if C6_a`i'=="Commerece"
replace C6_a`i' = "It" if C6_a`i'=="Information Technology"
replace C6_a`i' = "EngineeringGraphics" if C6_a`i'=="Engineering Graphics"
replace C6_a`i' = "EngineeringGraphics" if C6_a`i'=="Engg. Graphics"
replace C6_a`i' = "EngineeringDrawing" if C6_a`i'=="Engineering Drawing"
replace C6_a`i' = "Entrepreneurship" if C6_a`i'=="Entrepreneur"
replace C6_a`i' = "HindiCore" if C6_a`i'=="Hindi Core"
replace C6_a`i' = "HindiElective" if C6_a`i'=="Hindi Elective"
replace C6_a`i' = "MWT" if C6_a`i'=="Mutltimedia And Web Tech."
replace C6_a`i' = "MWT" if C6_a`i'=="Mutltimedia"
replace C6_a`i' = "MWT" if C6_a`i'=="Web Tech"
replace C6_a`i' = "Pubad" if C6_a`i'=="Public Administration"
}

* in the same order as in the excel file (CodeSheet)
local sublist Arabic Bengali BusinessLaw Commerce EngineeringDrawing ///
EngineeringGraphics Entrepreneurship Evs HindiCore HindiElective Ip It MassComm Music   ///
MWT Sanskrit Urdu FineArts Statistics Agriculture Dance Fashionstud Informationscience ///
Dataprocessing Persian Journalism German Pubad Punjabi


foreach sub of local sublist{
	cap gen `sub' = .
	forval j = 4/6{
		di `j'
		replace `sub' = Other1 if C6_a`j'=="`sub'" & Other1!=. & Other2==. & sub_count_rep==`j'
		local i = `j' - 1
		di `i'
		replace `sub' = Other1 if C6_a`j'=="`sub'" & Other2!=. 
		replace `sub' = Other2 if C6_a`j'=="`sub'" & Other2!=. & sub_count_rep==`j'
	}
}

egen C6_a_corr_6 = concat(C6_a1 C6_a2 C6_a3 C6_a4 C6_a5 C6_a6) if  C6_a6!="", punct(",") 
egen C6_a_corr_5 = concat(C6_a1 C6_a2 C6_a3 C6_a4 C6_a5) if  C6_a6=="", punct(",") 
egen C6_a_corr_4 = concat(C6_a1 C6_a2 C6_a3 C6_a4) if  C6_a6=="" & C6_a5=="", punct(",") 

gen C6_a_corr = C6_a
replace C6_a_corr = C6_a_corr_4 if sub_count_rep==4
replace C6_a_corr = C6_a_corr_5 if sub_count_rep==5
replace C6_a_corr = C6_a_corr_6 if sub_count_rep==6
replace C6_a_corr = lower(C6_a_corr)


/*
replace C6_a_corr = C6_a_corr_4 if C6_a1!="" & C6_a6=="" & C6_a5==""
replace C6_a_corr = C6_a_corr_5 if C6_a1!="" & C6_a6==""
replace C6_a_corr = C6_a_corr_6 if C6_a1!="" & C6_a6!=""
replace C6_a_corr = lower(C6_a_corr)
*/


* C6_a
replace C6_a = lower(C6_a)

* gen subject dummies
* values of variables!
gen	d_accountancy	=	0				
replace	d_accountancy	=	1	if	regexm(C6_a_corr,	"accountancy"	)==1
gen	d_biology	=	0				
replace	d_biology	=	1	if	regexm(C6_a_corr,	"biology"	)==1
gen	d_biotechnology	=	0				
replace	d_biotechnology	=	1	if	regexm(C6_a_corr,	"biotechnology"	)==1
gen	d_business_studies	=	0				
replace	d_business_studies	=	1	if	regexm(C6_a_corr,	"business studies"	)==1|regexm(C6_a_corr,	"businessstudies"	)==1
gen	d_chemistry	=	0				
replace	d_chemistry	=	1	if	regexm(C6_a_corr,	"chemistry"	)==1
gen	d_computer_science	=	0				
replace	d_computer_science	=	1	if	regexm(C6_a_corr,	"computer science"	)==1|regexm(C6_a_corr,	"computerscience"	)==1
gen	d_economics	=	0				
replace	d_economics	=	1	if	regexm(C6_a_corr,	"economics"	)==1
gen	d_english_core	=	0				
replace	d_english_core	=	1	if	regexm(C6_a_corr,	"english core"	)==1|regexm(C6_a_corr,	"englishcore"	)==1
gen	d_english_elect	=	0				
replace	d_english_elect	=	1	if	regexm(C6_a_corr,	"english elective"	)==1|regexm(C6_a_corr,	"englishelective"	)==1
gen	d_geography	=	0				
replace	d_geography	=	1	if	regexm(C6_a_corr,	"geography"	)==1
gen	d_hindi	=	0				
replace	d_hindi	=	1	if	regexm(C6_a_corr,	"hindi"	)==1
gen	d_history	=	0				
replace	d_history	=	1	if	regexm(C6_a_corr,	"history"	)==1
gen	d_home_science	=	0				
replace	d_home_science	=	1	if	regexm(C6_a_corr,	"home science"	)==1|regexm(C6_a_corr,	"homescience"	)==1
gen	d_math	=	0				
replace	d_math	=	1	if	regexm(C6_a_corr,	"mathematics"	)==1
gen	d_philosphy	=	0				
replace	d_philosphy	=	1	if	regexm(C6_a_corr,	"philosphy"	)==1
gen	d_physical_education	=	0				
replace	d_physical_education	=	1	if	regexm(C6_a_corr,	"physical education"	)==1|regexm(C6_a_corr,	"physicaleducation"	)==1
gen	d_physics	=	0				
replace	d_physics	=	1	if	regexm(C6_a_corr,	"physics"	)==1
gen	d_polsc	=	0				
replace	d_polsc	=	1	if	regexm(C6_a_corr,	"political science"	)==1|regexm(C6_a_corr,	"politicalscience"	)==1
gen	d_psychology	=	0				
replace	d_psychology	=	1	if	regexm(C6_a_corr,	"psychology"	)==1
gen	d_sociology	=	0				
replace	d_sociology	=	1	if	regexm(C6_a_corr,	"sociology"	)==1
gen	d_other1	=	0				
replace	d_other1	=	1	if	regexm(C6_a_corr,	"other1"	)==1
gen	d_other2	=	0				
replace	d_other2	=	1	if	regexm(C6_a_corr,	"other2"	)==1
gen	d_english	=	0				
replace	d_english	=	1	if	regexm(C6_a_corr,	"english"	)==1
gen	d_arabic	=	0				
replace	d_arabic	=	1	if	regexm(C6_a_corr,	"arabic"	)==1
gen	d_bengali	=	0				
replace	d_bengali	=	1	if	regexm(C6_a_corr,	"bengali"	)==1
gen	d_businesslaw	=	0				
replace	d_businesslaw	=	1	if	regexm(C6_a_corr,	"business law"	)==1|regexm(C6_a_corr,	"businesslaw"	)==1
gen	d_commerce	=	0				
replace	d_commerce	=	1	if	regexm(C6_a_corr,	"commerce"	)==1
gen	d_engineeringdrawing	=	0				
replace	d_engineeringdrawing	=	1	if	regexm(C6_a_corr,	"engineering drawing"	)==1|regexm(C6_a_corr,	"engineeringdrawing"	)==1
gen	d_engineeringgraphics	=	0				
replace	d_engineeringgraphics	=	1	if	regexm(C6_a_corr,	"engineering graphics"	)==1|regexm(C6_a_corr,	"engineeringgraphics"	)==1
gen	d_entrepreneurship	=	0				
replace	d_entrepreneurship	=	1	if	regexm(C6_a_corr,	"entrepreneurship"	)==1
gen	d_evs	=	0				
replace	d_evs	=	1	if	regexm(C6_a_corr,	"evs"	)==1
gen	d_hindicore	=	0				
replace	d_hindicore	=	1	if	regexm(C6_a_corr,	"hindi core"	)==1|regexm(C6_a_corr,	"hindicore"	)==1
gen	d_hindi_elect	=	0				
replace	d_hindi_elect	=	1	if	regexm(C6_a_corr,	"hindi elective"	)==1|regexm(C6_a_corr,	"hindielective"	)==1
gen	d_ip	=	0				
replace	d_ip	=	1	if	regexm(C6_a_corr,	"ip"	)==1
gen	d_it	=	0				
replace	d_it	=	1	if	regexm(C6_a_corr,	"it"	)==1
gen	d_masscomm	=	0				
replace	d_masscomm	=	1	if	regexm(C6_a_corr,	"masscomm"	)==1
gen	d_music	=	0				
replace	d_music	=	1	if	regexm(C6_a_corr,	"music"	)==1
gen	d_mwt	=	0				
replace	d_mwt	=	1	if	regexm(C6_a_corr,	"mwt"	)==1
gen	d_sanskrit	=	0				
replace	d_sanskrit	=	1	if	regexm(C6_a_corr,	"sanskrit"	)==1
gen	d_urdu	=	0				
replace	d_urdu	=	1	if	regexm(C6_a_corr,	"urdu"	)==1
gen	d_finearts	=	0				
replace	d_finearts	=	1	if	regexm(C6_a_corr,	"fine arts"	)==1|regexm(C6_a_corr,	"finearts"	)==1
gen	d_statistics	=	0				
replace	d_statistics	=	1	if	regexm(C6_a_corr,	"statistics"	)==1
gen	d_agriculture	=	0				
replace	d_agriculture	=	1	if	regexm(C6_a_corr,	"agriculture"	)==1
gen	d_dance	=	0				
replace	d_dance	=	1	if	regexm(C6_a_corr,	"dance"	)==1
gen	d_fashionstud	=	0				
replace	d_fashionstud	=	1	if	regexm(C6_a_corr,	"fashion stud"	)==1|regexm(C6_a_corr,	"fashionstud"	)==1
gen	d_informationscience	=	0				
replace	d_informationscience	=	1	if	regexm(C6_a_corr,	"information science"	)==1|regexm(C6_a_corr,	"informationscience"	)==1
gen	d_data_processing	=	0				
replace	d_data_processing	=	1	if	regexm(C6_a_corr,	"data processing"	)==1|regexm(C6_a_corr,	"dataprocessing"	)==1
gen	d_persian	=	0				
replace	d_persian	=	1	if	regexm(C6_a_corr,	"persian"	)==1
gen	d_journalism	=	0				
replace	d_journalism	=	1	if	regexm(C6_a_corr,	"journalism"	)==1
gen	d_german	=	0				
replace	d_german	=	1	if	regexm(C6_a_corr,	"german"	)==1
gen	d_pubad	=	0				
replace	d_pubad	=	1	if	regexm(C6_a_corr,	"pubad"	)==1
gen	d_punjabi	=	0				
replace	d_punjabi	=	1	if	regexm(C6_a_corr,	"punjabi"	)==1


* C6_b : marks in each subject, need to ensure that they are all numeric
	* Put each "other" subject marks in a separate column
	//split Other, p(", ")

* variables!
rename	Accountancy	S1
rename	Biology	S2	
rename	Biotechnology	S3		
rename	BusinessStudies	S4		
rename	Chemistry	S5		
rename	ComputerScience	S6		
rename	Economics	S7		
rename	EnglishCore	S8		
rename	EnglishElective	S9		
rename	Geography	S10		
rename	Hindi	S11		
rename	History	S12	
rename	HomeScience	S13		
rename	Mathematics	S14	
rename	Philosphy	S15		
rename	PhysicalEducation	S16		
rename	Physics	S17		
rename	PoliticalScience	S18		
rename	Psychology	S19		
rename	Sociology	S20		
//rename	Other1	S21		
//rename	Other2	S22		
rename	English	S23		
cap rename	Arabic	S24		
cap rename	Bengali	S25		
cap rename	BusinessLaw	S26		
cap rename	Commerce	S27	
cap rename	EngineeringDrawing	S28		
cap rename	EngineeringGraphics	S29		
cap rename	Entrepreneurship	S30		
cap rename	Evs	S31		
cap rename	HindiCore	S32		
cap rename	HindiElective	S33		
cap rename	Ip	S34		
cap rename	It	S35		
cap rename	MassComm	S36		
cap rename	Music	S37		
cap rename	MWT	S38		
cap rename	Sanskrit	S39		
cap rename	Urdu	S40
cap rename  FineArts S41
cap rename 	Statistics	S42
cap rename 	Agriculture	S43		
cap rename 	Dance	S44		
cap rename 	Fashionstud	S45
cap rename	Informationscience	S46
cap rename Dataprocessing	S47
cap rename	Persian	S48
cap rename	Journalism	S49
cap	rename	German	S50			
cap	rename	Pubad	S51
cap	rename	Punjabi	S52


* stream variable based on the subjects they have taken
* no voc subjects included
* no eng and math included because they go with any stream

gen num_arts = d_history + d_geography + d_polsc + d_sociology + d_economics + d_psychology + d_philosphy
gen num_comm = d_commerce + d_accountancy + d_business_studies + d_economics
gen num_science = d_physics + d_chemistry + d_biology + d_biotechnology + d_computer_science


* two subject condition
gen stream = 0
replace stream = 1 if num_arts>=2 // arts
replace stream = 2 if num_comm>=2 // commerce
replace stream = 3 if num_science>=2 // science

* manual stream determination
* DSC
replace stream = 1 if studentid=="18_109"
replace stream = 1 if studentid=="18_159"
replace stream = 3 if studentid=="18_219"
replace stream = 3 if studentid=="18_230"
replace stream = 1 if studentid=="18_321"
replace stream = 1 if studentid=="18_354"
replace stream = 3 if studentid=="18_485"
replace stream = 2 if studentid=="18_501"
replace stream = 1 if studentid=="18_523"
replace stream = 1 if studentid=="18_559"
replace stream = 3 if studentid=="18_610"
replace stream = 1 if studentid=="18_159"

* RJC
replace stream = 1 if studentid=="52_095"
replace stream = 1 if studentid=="52_109"
replace stream = 1 if studentid=="52_124"
replace stream = 1 if studentid=="52_131"
replace stream = 1 if studentid=="52_461"
		
		* check
		// br studentid C6_a if stream==0 & C6_a!=""

* three subject condition
gen stream3 = 0
replace stream3 = 1 if num_arts>=3 // arts
replace stream3 = 2 if num_science>=3 // commerce
replace stream3 = 3 if num_comm>=3 // science

// both stream variables give similar results
global n = 52 // number of subjects including Punjabi
	forval i=1/$n{
	
	cap gen S`i'=.
	
	tostring S`i', replace
	
	replace S`i' = lower(S`i')
	replace S`i'="" if S`i'=="don't know"
	replace S`i'="" if S`i'=="dont know"
	replace S`i'="" if S`i'=="don't rememeber"
	replace S`i'="" if S`i'=="don't remember"
	replace S`i'="" if S`i'=="refusal to answer"
	replace S`i'="" if S`i'=="refusal"
	
	destring S`i', replace
	
	* change values to missing otherwise will mess up the bof percentage
	replace S`i' = . if S`i' == 333| S`i'==111| S`i'==999
	
}

* generate one english variable 
replace S23 = S8 if S23==. & S8!=. & S9==.
replace S23 = S9 if S23==. & S8==. & S9!=.
replace S23 = S8 if S23==. & S8!=. & S9!=.

* generate one Hindi variable
replace S11 = S32 if S11==. & S32!=. & S33==.
replace S11 = S33 if S11==. & S32==. & S33!=.
replace S11 = S32 if S11==. & S32!=. & S33!=.

	* count the number of subjects written
	forval i=1/$n{
		gen d_S`i' = 0
		replace d_S`i' = 1 if S`i'!=.
	}

gen numsub_written = d_S1 +d_S2 +d_S3 +d_S4 +d_S5 +d_S6 +d_S7 +d_S10 +d_S11 +d_S12 ///
+d_S13 +d_S14 +d_S15 +d_S16 +d_S17 +d_S18 +d_S19 +d_S20 +d_S23 + d_S24 +d_S25 +d_S26 ///
+d_S27 +d_S28 +d_S29 +d_S30 +d_S31 +d_S34 +d_S35 +d_S36 +d_S37 +d_S38 +d_S39 +d_S40 ///
+d_S41+ d_S42+ d_S43+ d_S44+ d_S45 + d_S46 + d_S47 + d_S48 + d_S49 ///
+d_S50 + d_S51 + d_S52

rename S8 S8_act 
rename S9 S9_act

* language variable
gen num_lang = d_english + d_hindi+ d_sanskrit + d_urdu + d_arabic + d_bengali + d_german + d_persian + d_punjabi

tab num_lang

* create as many lang`j' vars as num_langs
foreach v in S23 S11 S24 S25 S39 S40 S48 S50 S52 {

    replace `v' = floor(`v')
    recast int `v'
	
}

rowsort S23 S11 S24 S25 S39 S40 S48 S50 S52, gen(L1 L2 L3 L4 L5 L6 L7 L8 L9) descend missing(-9999) // highmissing
gen lang1 = .
replace lang1 = L1 if L1!=.
gen lang2 = .
replace lang2 = L2 if num_lang>=2 
gen lang3 = .
replace lang3 = L3 if num_lang>=3

* default bof

	* sort subjects in terms of marks to calculate best of four for each student
	* english and hindi are not sorted as a language must be included in the best of four percentage
	// Languages: English = S8 S9 S23/ Hindi = S32 S33 S11
	// Others: S24 S25 S39 S40 S48 S50 S52

	foreach v in S1 S2 S3 S4 S5 S6 S7 S10 S12 S13 S14 S15 S16 S17 S18 S19 S20 S26 S27 ///
	S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S42 S43 S44 S45 S46 S47 S49 S51 {

    replace `v' = floor(`v')
    recast int `v'
	
}

	* sort all but language 1
	rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S13 S14 S15 S16 S17 S18 S19 S20 S26 S27 ///
	S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S42 S43 S44 S45 S46 S47 S49 S51 lang2 lang3, ///
	gen(H1 H2 H3 H4 H5 H6 H7 H8 H9 H10 H11 H12 H13 H14 H15 H16 H17 H18 H19 H20 H21 ///
	H22 H23 H24 H25 H26 H27 H28 H29 H30 H31 H32 H33 H34 H35 H36 H37 H38 H39) descend missing(-9999) //highmissing
	
	* non hindi hons people with english
	gen C5_calc = (lang1+ H1 + H2 + H3)/4

	* max 6 subjects
	drop H7 H8 H9 H10 H11 H12 H13 H14 H15 H16 H17 H18 H19 H20 H21 ///
	H22 H23 H24 H25 H26 H27 H28 H29 H30 H31 H32 H33 H34 H35 H36 H37 H38 H39
 
* C5_witheng

	* sort all but english
	rowsort S1 S2 S3 S4 S5 S6 S7 S10 S11 S12 S13 S14 S15 S16 S17 S18 S19 S20 S24 ///
	S25 S26 S27 S28 S29 S30 S31 S34 S35 S36 S37 S38 S39 S40 S41 S42 S43 S44 S45 ///
	S46 S47 S48 S49 S50 S51 S52, ///
	gen(En1 En2 En3 En4 En5 En6 En7 En8 En9 En10 En11 En12 En13 En14 En15 En16 En17 ///
	En18 En19 En20 En21 En22 En23 En24 En25 En26 En27 En28 En29 En30 En31 En32 En33 ///
	En34 En35 En36 En37 En38 En39 En40 En41 En42 En43 En44 En45) descend missing(-9999) //highmissing
	
	gen C5_witheng =  (S23+ En1 + En2 + En3)/4
 
* C5_withindi
	
	* sort all but hindi
	rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S13 S14 S15 S16 S17 S18 S19 S20 S23 S24 ///
	S25 S26 S27 S28 S29 S30 S31 S34 S35 S36 S37 S38 S39 S40 S41 S42 S43 S44 S45 ///
	S46 S47 S48 S49 S50 S51 S52, ///
	gen(Hn1 Hn2 Hn3 Hn4 Hn5 Hn6 Hn7 Hn8 Hn9 Hn10 Hn11 Hn12 Hn13 Hn14 Hn15 Hn16 Hn17 ///
	Hn18 Hn19 Hn20 Hn21 Hn22 Hn23 Hn24 Hn25 Hn26 Hn27 Hn28 Hn29 Hn30 Hn31 Hn32 Hn33 ///
	Hn34 Hn35 Hn36 Hn37 Hn38 Hn39 Hn40 Hn41 Hn42 Hn43 Hn44 Hn45) descend missing(-9999) //highmissing

gen C5_withhindi = (S11+ Hn1 + Hn2 + Hn3)/4  
 
replace C5 = C5_calc if C5==.

/////////////////////

* PCM/ PCB etc
gen C5_pcm = (S17+S5+S14)/3 // only chem

* diff_pcm
	gen diff_pcm = C5_pcm - C5

gen C5_pcsm = C5_pcm if S5>S6 & S6!=. & S5!=. // either chem or comp sci ok
replace C5_pcsm = C5_pcm if S6==. & S5!=.
replace C5_pcsm = (S17+S6+S14)/3 if S5<S6 & S6!=. & S5!=.
replace C5_pcsm = (S17+S6+S14)/3 if S6!=. & S5==.

gen C5_pcb = (S17+S5+S2)/3 // b= biology

gen C5_pcbb = C5_pcb if S2>S3 & S3!=. & S2!=.  // either biology or bio-tech ok
replace C5_pcsm = C5_pcb if S3==. & S2!=.
replace C5_pcsm = (S17+S5+S3)/3 if S2<S3 & S2!=. & S3!=.
replace C5_pcsm = (S17+S5+S3)/3 if S3!=. & S2==. 

* dummy for pcsm
			gen d_pcsm_bof= 0
			replace d_pcsm_bof= 1 if C5_pcsm== C5

* diff pcsm
gen diff_pcsm = C5_pcsm - C5			


* with atleast one vocational subject studied
gen d_voc = 0
replace d_voc = 1 if (d_home_science==1| d_physical_education==1|d_businesslaw==1| ///
d_engineeringdrawing==1| d_engineeringgraphics==1 | d_entrepreneurship==1 |d_evs==1| ///
d_ip==1|d_it==1 |d_masscomm==1|d_music==1| d_mwt==1| d_finearts==1| d_agriculture==1 | ///
d_dance==1| d_fashionstud==1| d_informationscience==1 | d_data_processing==1| ///
d_journalism==1| d_pubad==1)

********************************
* identify subjects in the BOF *
********************************

	//gen S8 = . // generated so that loop doesn't break
	//gen S9 = .
	
	gen subid1 =.
	gen subid2 =.
	gen subid3 =.
	gen subid4 =.

* 1 to n excl 21 22 23, 32 33
* keep n here
local subnum 1	2	3	4	5	6	7	10	11	12	13	14	15	16	17	18	19	20	///
			23 24	25	26	27	28	29	30	31	34	35	36	37	38	39	40 41 42 43 44 ///
			45 46 47 48 49 50 51 52
/*	
keep n-2 here		
forval j=1/3{	
	foreach i of local subnum{
		replace subid1 = `i' if S`i' == H`j' & subid1==. 
		local k = `i'+1
		replace subid2 = `k' if S`k' == H`j' & subid1!=. & subid2==. 
		local l = `i'+2
		replace subid3 = `l' if S`l' == H`j' & subid1!=. & subid2!=. & subid3==. 
		}
}*/

	foreach i of local subnum{
		replace subid1 = `i' if S`i' == H1 & subid1==. 
	}
	
	foreach i of local subnum{
			replace subid2 = `i' if S`i' == H2 & subid1!=`i' & subid2==. 
	}

	foreach i of local subnum{
		replace subid3 = `i' if S`i' == H3 & subid1!=`i' & subid2!=`i' & subid3==. 
	}

* identifying the language
local langnum 23 11 24 25 39 40 48 50 52
	foreach i of local langnum{
		replace subid4 = `i' if S`i' == lang1
		replace subid4 = `i' if S`i' == H4 & lang1==. & H4!=.
		}

* if no C6_a or all subs missing, all subid missing
forval j=1/4{
	replace subid`j' = . if numsub_written==0
}
replace subid4=. if lang1==. & H4==.
replace subid3=. if H3==.
replace subid2=. if H2==.
replace subid1=. if H1==.

	* check if subids working correctly
	forval i=1/4{
		gen d_sub`i' = 0
		replace d_sub`i' = 1 if subid`i'!=.
	}
	
	gen numsubid = d_sub1+ d_sub2+ d_sub3+ d_sub4
	
* _bof dummies
gen	d_accountancy_bof	=	0										
replace	d_accountancy_bof	=	1	if	(subid1==	1	| subid2==	1	| subid3==	1	|subid4==	1	)
gen	d_biology_bof	=	0										
replace	d_biology_bof	=	1	if	(subid1==	2	| subid2==	2	| subid3==	2	|subid4==	2	)
gen	d_biotechnology_bof	=	0										
replace	d_biotechnology_bof	=	1	if	(subid1==	3	| subid2==	3	| subid3==	3	|subid4==	3	)
gen	d_business_studies_bof	=	0										
replace	d_business_studies_bof	=	1	if	(subid1==	4	| subid2==	4	| subid3==	4	|subid4==	4	)
gen	d_chemistry_bof	=	0										
replace	d_chemistry_bof	=	1	if	(subid1==	5	| subid2==	5	| subid3==	5	|subid4==	5	)
gen	d_computer_science_bof	=	0										
replace	d_computer_science_bof	=	1	if	(subid1==	6	| subid2==	6	| subid3==	6	|subid4==	6	)
gen	d_economics_bof	=	0										
replace	d_economics_bof	=	1	if	(subid1==	7	| subid2==	7	| subid3==	7	|subid4==	7	)
gen	d_english_core_bof	=	0										
replace	d_english_core_bof	=	1	if	(subid1==	8	| subid2==	8	| subid3==	8	|subid4==	8	)
gen	d_english_elect_bof	=	0										
replace	d_english_elect_bof	=	1	if	(subid1==	9	| subid2==	9	| subid3==	9	|subid4==	9	)
gen	d_geography_bof	=	0										
replace	d_geography_bof	=	1	if	(subid1==	10	| subid2==	10	| subid3==	10	|subid4==	10	)
gen	d_hindi_bof	=	0										
replace	d_hindi_bof	=	1	if	(subid1==	11	| subid2==	11	| subid3==	11	|subid4==	11	)
gen	d_history_bof	=	0										
replace	d_history_bof	=	1	if	(subid1==	12	| subid2==	12	| subid3==	12	|subid4==	12	)
gen	d_home_science_bof	=	0										
replace	d_home_science_bof	=	1	if	(subid1==	13	| subid2==	13	| subid3==	13	|subid4==	13	)
gen	d_math_bof	=	0										
replace	d_math_bof	=	1	if	(subid1==	14	| subid2==	14	| subid3==	14	|subid4==	14	)
gen	d_philosphy_bof	=	0										
replace	d_philosphy_bof	=	1	if	(subid1==	15	| subid2==	15	| subid3==	15	|subid4==	15	)
gen	d_physical_education_bof	=	0										
replace	d_physical_education_bof	=	1	if	(subid1==	16	| subid2==	16	| subid3==	16	|subid4==	16	)
gen	d_physics_bof	=	0										
replace	d_physics_bof	=	1	if	(subid1==	17	| subid2==	17	| subid3==	17	|subid4==	17	)
gen	d_polsc_bof	=	0										
replace	d_polsc_bof	=	1	if	(subid1==	18	| subid2==	18	| subid3==	18	|subid4==	18	)
gen	d_psychology_bof	=	0										
replace	d_psychology_bof	=	1	if	(subid1==	19	| subid2==	19	| subid3==	19	|subid4==	19	)
gen	d_sociology_bof	=	0										
replace	d_sociology_bof	=	1	if	(subid1==	20	| subid2==	20	| subid3==	20	|subid4==	20	)
gen	d_other1_bof	=	0										
replace	d_other1_bof	=	1	if	(subid1==	21	| subid2==	21	| subid3==	21	|subid4==	21	)
gen	d_other2_bof	=	0										
replace	d_other2_bof	=	1	if	(subid1==	22	| subid2==	22	| subid3==	22	|subid4==	22	)
gen	d_english_bof	=	0										
replace	d_english_bof	=	1	if	(subid1==	23	| subid2==	23	| subid3==	23	|subid4==	23	)
gen	d_arabic_bof	=	0										
replace	d_arabic_bof	=	1	if	(subid1==	24	| subid2==	24	| subid3==	24	|subid4==	24	)
gen	d_bengali_bof	=	0										
replace	d_bengali_bof	=	1	if	(subid1==	25	| subid2==	25	| subid3==	25	|subid4==	25	)
gen	d_businesslaw_bof	=	0										
replace	d_businesslaw_bof	=	1	if	(subid1==	26	| subid2==	26	| subid3==	26	|subid4==	26	)
gen	d_commerce_bof	=	0										
replace	d_commerce_bof	=	1	if	(subid1==	27	| subid2==	27	| subid3==	27	|subid4==	27	)
gen	d_engineeringdrawing_bof	=	0										
replace	d_engineeringdrawing_bof	=	1	if	(subid1==	28	| subid2==	28	| subid3==	28	|subid4==	28	)
gen	d_engineeringgraphics_bof	=	0										
replace	d_engineeringgraphics_bof	=	1	if	(subid1==	29	| subid2==	29	| subid3==	29	|subid4==	29	)
gen	d_entrepreneurship_bof	=	0										
replace	d_entrepreneurship_bof	=	1	if	(subid1==	30	| subid2==	30	| subid3==	30	|subid4==	30	)
gen	d_evs_bof	=	0										
replace	d_evs_bof	=	1	if	(subid1==	31	| subid2==	31	| subid3==	31	|subid4==	31	)
gen	d_hindicore_bof	=	0										
replace	d_hindicore_bof	=	1	if	(subid1==	32	| subid2==	32	| subid3==	32	|subid4==	32	)
gen	d_hindielective_bof	=	0										
replace	d_hindielective_bof	=	1	if	(subid1==	33	| subid2==	33	| subid3==	33	|subid4==	33	)
gen	d_ip_bof	=	0										
replace	d_ip_bof	=	1	if	(subid1==	34	| subid2==	34	| subid3==	34	|subid4==	34	)
gen	d_it_bof	=	0										
replace	d_it_bof	=	1	if	(subid1==	35	| subid2==	35	| subid3==	35	|subid4==	35	)
gen	d_masscomm_bof	=	0										
replace	d_masscomm_bof	=	1	if	(subid1==	36	| subid2==	36	| subid3==	36	|subid4==	36	)
gen	d_music_bof	=	0										
replace	d_music_bof	=	1	if	(subid1==	37	| subid2==	37	| subid3==	37	|subid4==	37	)
gen	d_mwt_bof	=	0										
replace	d_mwt_bof	=	1	if	(subid1==	38	| subid2==	38	| subid3==	38	|subid4==	38	)
gen	d_sanskrit_bof	=	0										
replace	d_sanskrit_bof	=	1	if	(subid1==	39	| subid2==	39	| subid3==	39	|subid4==	39	)
gen	d_urdu_bof	=	0										
replace	d_urdu_bof	=	1	if	(subid1==	40	| subid2==	40	| subid3==	40	|subid4==	40	)
gen	d_finearts_bof	=	0										
replace	d_finearts_bof	=	1	if	(subid1==	41	| subid2==	41	| subid3==	41	|subid4==	41	)
gen	d_statistics_bof	=	0										
replace	d_statistics_bof	=	1	if	(subid1==	42	| subid2==	42	| subid3==	42	|subid4==	42	)
gen	d_agriculture_bof	=	0										
replace	d_agriculture_bof	=	1	if	(subid1==	43	| subid2==	43	| subid3==	43	|subid4==	43	)
gen	d_dance_bof	=	0										
replace	d_dance_bof	=	1	if	(subid1==	44	| subid2==	44	| subid3==	44	|subid4==	44	)
gen	d_fashionstud_bof	=	0										
replace	d_fashionstud_bof	=	1	if	(subid1==	45	| subid2==	45	| subid3==	45	|subid4==	45	)
gen	d_informationscience_bof	=	0										
replace	d_informationscience_bof	=	1	if	(subid1==	46	| subid2==	46	| subid3==	46	|subid4==	46	)
gen	d_data_processing_bof	=	0										
replace	d_data_processing_bof	=	1	if	(subid1==	47	| subid2==	47	| subid3==	47	|subid4==	47	)
gen	d_persian_bof	=	0										
replace	d_persian_bof	=	1	if	(subid1==	48	| subid2==	48	| subid3==	48	|subid4==	48	)
gen	d_journalism_bof	=	0										
replace	d_journalism_bof	=	1	if	(subid1==	49	| subid2==	49	| subid3==	49	|subid4==	49	)
gen	d_german_bof	=	0										
replace	d_german_bof	=	1	if	(subid1==	50	| subid2==	50	| subid3==	50	|subid4==	50	)
gen	d_pubad_bof	=	0										
replace	d_pubad_bof	=	1	if	(subid1==	51	| subid2==	51	| subid3==	51	|subid4==	51	)
gen	d_punjabi_bof	=	0										
replace	d_punjabi_bof	=	1	if	(subid1==	52	| subid2==	52	| subid3==	52	|subid4==	52	)


* stream: number of subjects
* MUST BE CONSISTENT WITH THE non bof list
gen num_arts_bof = d_history_bof + d_geography_bof + d_polsc_bof + d_sociology_bof + d_economics_bof + d_psychology_bof + d_philosphy_bof
gen num_comm_bof = d_commerce_bof + d_accountancy_bof + d_business_studies_bof + d_economics_bof
gen num_science_bof = d_physics_bof + d_chemistry_bof + d_biology_bof + d_biotechnology_bof + d_computer_science_bof


* with atleast one vocational subject studied
gen d_voc_bof = 0
replace d_voc_bof = 1 if (d_home_science_bof==1| d_physical_education_bof==1|d_businesslaw_bof==1| ///
d_engineeringdrawing_bof==1| d_engineeringgraphics_bof==1 | d_entrepreneurship_bof==1 |d_evs_bof==1| ///
d_ip_bof==1|d_it_bof==1 |d_masscomm_bof==1|d_music_bof==1|d_mwt_bof==1 |d_finearts_bof==1| ///
d_agriculture_bof==1|d_dance_bof==1|d_fashionstud_bof==1 | d_informationscience_bof==1| ///
d_data_processing_bof==1| d_journalism_bof==1| d_pubad_bof==1)

//save "Temporary files/ temp1", replace 
//use "Temporary files/ temp1", clear
		* C5_novoc
					
				* sort subjects in terms of marks to calculate best of four for each student
				* a language must be included in the best of four percentage
						
				* voc not sorted
						
					rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S14 S15 S17 S18 S19 S20 S27 ///
					S42 lang2 lang3, /// S13 S16 S26 S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S43 S44 S45 S46 S47 S48 S49 S51
					gen(NV1 NV2 NV3 NV4 NV5 NV6 NV7 NV8 NV9 NV10 NV11 NV12 NV13 NV14 ///
					NV15 NV16 NV17 NV18 NV19) descend missing(-9999) //highmissing //Languages excld: S23 S11 S24 S25 S39 S40 S48 S50 S52

					gen C5_novoc = (lang1+ NV1 + NV2 + NV3)/4

					//drop NV*
 
					
	replace C5_novoc = C5 if d_voc_bof==0

	* C5_witheng_novoc
				* english and voc not sorted
						
					rowsort S1 S2 S3 S4 S5 S6 S7 S10 S11 S12 S14 S15 S17 S18 S19 S20 S24 S25 S27 ///
					S42 S11 S24 S25 S39 S40 S48 S50 S52, ///
					gen(NVE1 NVE2 NVE3 NVE4 NVE5 NVE6 NVE7 NVE8 NVE9 NVE10 NVE11 NVE12 NVE13 NVE14 ///
					NVE15 NVE16 NVE17 NVE18 NVE19 NVE20 NVE21 NVE22 NVE23 NVE24 NVE25 NVE26 NVE27 ///
					NVE28) descend missing(-9999) //highmissing //Language excluded: S23 
					//S13 S16 S26 S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S43 S44 S45 S46 S47 S48 S49 S51
		
				* using the same sorting as before	
					gen C5_witheng_novoc = (S23+ NVE1 + NVE2+ NVE3)/4 	
						
					drop NVE*
	
	* No voc with math
	
					* sort subjects in terms of marks to calculate best of four for each student
					* a language must be included in the best of four percentage
						
					* voc not sorted
					* math not sorted
						
					rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S15 S17 S18 S19 S20 S27 S42 lang2 lang3, /// 
					gen(NVM1 NVM2 NVM3 NVM4 NVM5 NVM6 NVM7 NVM8 NVM9 NVM10 NVM11 NVM12 NVM13 NVM14 NVM15 NVM16 NVM17 NVM18) ///
					descend missing(-9999) //highmissing //Languages excld: S23 S11 S24 S25 S39 S40 S48 S50 S52
					//S13 S16 S26 S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S43 S44 S45 S46 S47 S48 S49 //S14

					gen C5_novoc_withmath = (lang1 + S14 + NVM1 + NVM2)/4

					drop NVM*
						
	* C5_withmath_eng_novoc
					* voc not sorted
					* math not sorted
					* eng not sorted
						
					rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S15 S17 S18 S19 S20 S27 S42 S11 S24 S25 S39 S40 S48 S50 S52, ///
					gen(NVME1 NVME2 NVME3 NVME4 NVME5 NVME6 NVME7 NVME8 NVME9 NVME10 NVME11 NVME12 NVME13 NVME14 NVME15 ///
					NVME16 NVME17 NVME18 NVME19 NVME20 NVME21 NVME22 NVME23 NVME24) ///
					descend missing(-9999) //highmissing //Languages excld: S23 
					// S13 S16 S26 S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S43 S44 S45 S46 S47 S48 S49 //S14
					
					gen C5_withmath_eng_novoc = (S23+ S14+ NVME1 + NVME2)/4 	

					drop NVME*			
		
						
	* num_voc_bof
	
	gen num_voc_bof = d_home_science_bof+ d_physical_education_bof+d_businesslaw_bof+ ///
					d_engineeringdrawing_bof+ d_engineeringgraphics_bof+ d_entrepreneurship_bof+d_evs_bof+ ///
					d_ip_bof+d_it_bof+d_masscomm_bof+d_music_bof+d_mwt_bof+d_finearts_bof+ ///
					d_agriculture_bof+d_dance_bof+d_fashionstud_bof+ d_informationscience_bof+ ///
					d_data_processing_bof+ d_journalism_bof+ d_pubad_bof
					
					
	* C5_withmath
			
			* sort subjects in terms of marks to calculate best of four for each student
			* english and hindi are not sorted as a language must be included in the best of four percentage
			
			* math not sorted
			
			rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S13 S15 S16 S17 S18 S19 S20 S26 S27 ///
			S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S42 S43 S44 S45 S46 S47 S49 S51 lang2 lang3, /// //S14
			gen(WM1 WM2 WM3 WM4 WM5 WM6 WM7 WM8 WM9 WM10 WM11 WM12 WM13 WM14 WM15 WM16 WM17 WM18 WM19 WM20 WM21 ///
			WM22 WM23 WM24 WM25 WM26 WM27 WM28 WM29 WM30 WM31 WM32 WM33 WM34 WM35 WM36 WM37 WM38) descend missing(-9999) //highmissing

			* non hindi hons people with english
			gen C5_withmath = (lang1 + S14 + WM1 + WM2)/4 
			
			drop WM*
			
			gen diff_withmath = C5_withmath - C5 if d_math_bof==0

	* C5_withmath_eng
	
			* math not sorted
			
			rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S13 S15 S16 S17 S18 S19 S20 S26 S27 ///
			S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S42 S43 S44 S45 S46 S47 S49 S51 S11 ///
			S24 S25 S39 S40 S48 S50 S52, /// 
			gen(WME1 WME2 WME3 WME4 WME5 WME6 WME7 WME8 WME9 WME10 WME11 WME12 WME13 WME14 ///
			WME15 WME16 WME17 WME18 WME19 WME20 WME21 WME22 WME23 WME24 WME25 WME26 WME27 ///
			WME28 WME29 WME30 WME31 WME32 WME33 WME34 WME35 WME36 WME37 WME38 WME39 WME40 WME41 ///
			WME42 WME43 WME44) descend missing(-9999) //highmissing
			//Languages excld: S23 
			//S14
			

			* non hindi hons people with english
			gen C5_withmath_eng = (S23 + S14 + WME1 + WME2)/4 
			
			drop WME*
			
	* C5_onevoc: bof with at most one voc
	
			* rank only the vocs
			rowsort S13 S16 S26 S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S43 S44 S45 S46 S47 S49 S51, ///
			gen(Voc1 Voc2 Voc3 Voc4 Voc5 Voc6 Voc7 Voc8 Voc9 Voc10 Voc11 Voc12 Voc13 Voc14 Voc15 Voc16 ///
			Voc17 Voc18 Voc19 Voc20) ///
			descend missing(-9999) //highmissing
			
			* one lang, one voc and 2 non voc
			gen C5_onevoc = (lang1+ Voc1+NV1+NV2)/4 
			
			* default C5 that meets criteria
			replace C5_onevoc = C5 if num_voc_bof<=1
			
			* keep the one that's highest value
			replace C5_onevoc = C5_novoc if C5_novoc> C5_onevoc
			
	* C5_onevoc_witheng and at most 2 languages
			rowsort S11 S24 S25 S39 S40 S48 S50 S52, gen(ne1 ne2 ne3 ne4 ne5 ne6 ne7 ne8) descend missing(-9999) //highmissing
			gen C5_onevoc_witheng = (S23+Voc1+NV1+NV2)/4 
			replace C5_onevoc_witheng = (S23+ Voc1 + ne1 + NV1)/4 if ne1>NV2
			
			* keep the one that's highest value
			replace C5_onevoc_witheng = C5_witheng_novoc if C5_witheng_novoc> C5_onevoc_witheng
			
	* diff_novoc	
		gen diff_novoc = 0
		replace diff_novoc = C5_novoc - C5 if d_voc_bof==1 // because in the other case it is anyways going to be zero
		
	* diff_novoc_one: diff between C5_novoc and C5_onevoc
	
			* for zakir hussain 2013
			gen diff_novoc_one = C5_novoc - C5_onevoc

	* NO vocational subjects as per RJC requirements for maths

					* sort subjects in terms of marks to calculate best of four for each student
					* english is not sorted as a language must be included in the best of four percentage
						
					* voc not sorted
					* eng compulsory
					* math compulsory
					* ip not a voc
					* incl hindi, urdu, bengali, sociology, no other language and all other vocs are the same
					
					* other subjects
					rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S15 S17 S18 S19 S24 S27 S28 S32 S33 S34 S42, ///
					gen(NVrjc1 NVrjc2 NVrjc3 NVrjc4 NVrjc5 NVrjc6 NVrjc7 NVrjc8 NVrjc9 NVrjc10 NVrjc11 NVrjc12 ///
					NVrjc13 NVrjc14 NVrjc15 NVrjc16 NVrjc17 NVrjc18 NVrjc19 NVrjc20) descend missing(-9999) //highmissing
					// S13 S16 S26 S29 S30 S31 S35 S36 S37 S38 S41 S43 S44 S45 S46 S47 S48 S49 S50 S51 S52 // S20 S40 S25 
					
					
					* english compulsory
					gen  C5_novoc_rjc = (S23 + S14 +NVrjc1 + NVrjc2)/4

					* max 6 subjects
					drop NVrjc*
	
	* NO vocational subjects as per RJC requirements for statistics

					* sort subjects in terms of marks to calculate best of four for each student
					* english is not sorted as a language must be included in the best of four percentage
						
					* voc not sorted
					* math not sorted
					* incl hindi, urdu, bengali and ip
						
					rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S15 S17 S18 S19 S20 S24 S27 S28 S32 S33 S42, /// 
					gen(NVrjcS1 NVrjcS2 NVrjcS3 NVrjcS4 NVrjcS5 NVrjcS6 NVrjcS7 NVrjcS8 NVrjcS9 NVrjcS10 NVrjcS11 NVrjcS12 ///
					NVrjcS13 NVrjcS14 NVrjcS15 NVrjcS16 NVrjcS17 NVrjcS18 NVrjcS19 NVrjcS20) descend missing(-9999) //highmissing
					//S13 S16 S26 S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S43 S44 S45 S46 S47 S48 S49 // S20 // S14 //S11 S23 S25 S40
					
					* hindi treated as a voc subject, so only include english
					gen C5_withmath_eng_novoc_rjc_stat = (S23+ S14+ NVrjcS1 + NVrjcS2)/4

					* max 6 subjects
					drop NVrjcS*

	* DSC 2014
	/* Include deductions for vocational subjects		
			
			* recalculate C5 with deductions from the voc subjects
			gen ten = 10
			gen S16_dsc2 = S16-ten if  A1_co==	18
			gen S13_dsc2 = S13-ten if A1_co==	18
			gen S37_dsc2 = S37-ten if A1_co==	18
		
			* sort subjects in terms of marks to calculate best of four for each student
			* english is not sorted as a language must be included in the best of four percentage
							
			* specified voc sorted with updated marks
						
			rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S13_dsc2 S14 S15 S16_dsc2 S17 S18 S19 S20 S24 S25 S26 S27 ///
			S28 S29 S30 S31 S32 S33 S34 S35 S36 S37_dsc2 S38 S39 S40 S41 S42 S43 S44 S45 S46 S47 S48 S49 S50 S51 S52, ///
			gen(DSC21 DSC22 DSC23 DSC24 DSC25 DSC26 DSC27 DSC28 DSC29 DSC210 DSC211 DSC212 DSC213 ///
			DSC214 DSC215 DSC216 DSC217 DSC218 DSC219 DSC220 DSC221 DSC222 DSC223 DSC224 DSC225 ///
			DSC226 DSC227 DSC228 DSC229 DSC230 DSC231 DSC232 DSC233 DSC234 DSC235 DSC236 DSC237 ///
			DSC238 DSC239 DSC240 DSC241 DSC242 DSC243 DSC244 DSC245 DSC246) descend highmissing //missing(-9999) //highmissing

						
				gen  C5_dsc2 = (S23+ DSC21+ DSC22 +DSC23)/4 if A1_co==	18
						
				replace C5_dsc2 = (S23+ DSC21+ DSC22 +DSC23)/4 if S23!=. & S11!=. & S23>S11 & A1_co==	18
				replace C5_dsc2 = (S23+ DSC21+ DSC22 +DSC23)/4 if S23!=. & S11==. & A1_co==	18

				* non english hons students with hindi
				replace C5_dsc2 = (S11+ DSC21+ DSC22 +DSC23)/4 if S23!=. & S11!=. & S11>S23 & A1_co==	18
				replace C5_dsc2 = (S11+ DSC21+ DSC22 +DSC23)/4 if S23==. & S11!=. & A1_co==	18

						* max 6 subjects
						drop DSC2* */
		
		
		* best three with math, max one lang and novoc
				
				* Using "No voc with math"
					rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S15 S17 S18 S19 S20 S27 S42, ///
					gen(NVm1 NVm2 NVm3 NVm4 NVm5 NVm6 NVm7 NVm8 NVm9 NVm10 NVm11 NVm12 NVm13 NVm14 NVm15 NVm16) ///
					descend missing(-9999) //highmissing //Languages excld: S23 S11 S24 S25 S39 S40 S48 S50 S52
					// S13 S16 S26 S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S43 S44 S45 S46 S47 S48 S49 //S14

					gen bot_withmath_novoc = (lang1 + S14 + NVm1 )/3

					drop NVm*
		
		* num voc kamla nehru college
		
			gen num_voc_knc_bof = d_home_science_bof+ d_physical_education_bof+d_businesslaw_bof ///
							+ d_engineeringgraphics_bof+ d_entrepreneurship_bof+d_evs_bof+ ///
							d_it_bof + d_masscomm_bof+d_music_bof+ d_finearts_bof
							
			gen d_voc_knc_bof = 0
			replace d_voc_knc_bof = 1 if num_voc_knc_bof>=1
			
		
		* number non commerce subjects
			gen num_noncomm_bof = 3 - num_comm_bof // assuming one language in the bof
		
			gen num_nonarts_bof = 3 - num_arts_bof
			
		* Ramjas history, not nec to include a lang
				* sort all subjects including hindi and english
				rowsort S1 S2 S3 S4 S5 S6 S7 S10 S11 S12 S13 S14 S15 S16 S17 S18 S19 S20 S23 S24 S25 S26 S27 ///
				S28 S29 S30 S31 S34 S35 S36 S37 S38 S39 S40 S41 S42 S43 S44 S45 S46 S47 S48 S49 S50 S51 S52, ///
				gen(AI1 AI2 AI3 AI4 AI5 AI6 AI7 AI8 AI9 AI10 AI11 AI12 AI13 AI14 AI15 AI16 AI17 AI18 AI19 AI20 AI21 ///
				AI22 AI23 AI24 AI25 AI26 AI27 AI28 AI29 AI30 AI31 AI32 AI33 AI34 AI35 AI36 AI37 AI38 AI39 AI40 AI41 ///
				AI42 AI43 AI44 AI45 AI46) descend missing(-9999) //highmissing

				
				gen C5_allin = (AI1 + AI2 + AI3 + AI4)/4
				
				* ramjas commerce
				gen num_comm_catb_rjc = num_comm_bof + d_computer_science_bof + d_ip_bof

				
		* Hansraj no voc 2013
		* sort subjects in terms of marks to calculate best of four for each student
		* english and hindi are not sorted as a language must be included in the best of four percentage
			
		* home science, agriculture and IP are not sorted	
			rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S14 S15 S16 S17 S18 S19 S20 S26 S27 ///
			S28 S29 S30 S31 S35 S36 S37 S38 S41 S42 S44 S45 S46 S47 S48 S49 S51 lang2 lang3, /// 
			gen(NVHR1 NVHR2 NVHR3 NVHR4 NVHR5 NVHR6 NVHR7 NVHR8 NVHR9 NVHR10 NVHR11 NVHR12 ///
			NVHR13 NVHR14 NVHR15 NVHR16 NVHR17 NVHR18 NVHR19 NVHR20 NVHR21 NVHR22 NVHR23 ///
			NVHR24 NVHR25 NVHR26 NVHR27 NVHR28 NVHR29 NVHR30 NVHR31 NVHR32 NVHR33 NVHR34 ///
			NVHR35 NVHR36 NVHR37) descend missing(-9999) //highmissing
			// 13 34 43

			* non hindi hons people with english
			gen C5_novoc_hr= (lang1+ NVHR1 + NVHR2 + NVHR3)/4 

			* max 6 subjects
			drop NVHR*
				

		* C5_withmath_orstat
			
		* sort subjects in terms of marks to calculate best of four for each student
		* a language must be included in the best of four percentage
		
		* math and stats not sorted
		
			rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S15 S17 S18 S19 S20 S27 lang2 lang3, /// 
			gen(NVMS1 NVMS2 NVMS3 NVMS4 NVMS5 NVMS6 NVMS7 NVMS8 NVMS9 NVMS10 NVMS11 ///
			NVMS12 NVMS13 NVMS14 NVMS15 NVMS16 NVMS17 ) descend missing(-9999) //highmissing
			//S13 S16 S26 S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S43 S44 S45 S46 S47 S48 S49 //S14 // S42

			* english
			gen C5_novoc_withmath_orstat = (lang1+ S42 + NVMS1 + NVMS2)/4 if S14< S42
			replace C5_novoc_withmath_orstat = (lang1+ S14 + NVMS1 + NVMS2)/4 if S14>= S42
			
		* d_voc_mh
			gen d_voc_mh_bof = 0
			replace d_voc_mh_bof = 1 if (d_agriculture==1| d_home_science==1| d_physical_education==1| d_music==1| d_finearts==1| d_dance==1| ///
			d_fashionstud==1| d_entrepreneurship==1| d_mwt==1)

		* C5_withpolsc
		
			* sort subjects in terms of marks to calculate best of four for each student
			* english and hindi are not sorted as a language must be included in the best of four percentage
			
			* polsc not sorted
			
			rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S13 S14 S15 S16 S17 S19 S20 S26 S27 ///
			S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S42 S43 S44 S45 S46 S47 S49 S51 lang2 lang3, ///
			gen(WP1 WP2 WP3 WP4 WP5 WP6 WP7 WP8 WP9 WP10 WP11 WP12 WP13 WP14 WP15 WP16 WP17 WP18 WP19 WP20 WP21 ///
			WP22 WP23 WP24 WP25 WP26 WP27 WP28 WP29 WP30 WP31 WP32 WP33 WP34 WP35 WP36 WP37 WP38) descend missing(-9999) //highmissing
			//S18
			
			
			* non hindi hons people with english
			gen C5_withpolsc = (lang1+ S18 + WP1 + WP2)/4
	
			gen diff_polsc = C5 - C5_withpolsc

	
		* C5_withecon
		
			* sort subjects in terms of marks to calculate best of four for each student
			* lang are not sorted as a language must be included in the best of four percentage
			
			* econ not sorted
			
			rowsort S1 S2 S3 S4 S5 S6 S10 S12 S13 S14 S15 S16 S17 S18 S19 S20 S26 S27 ///
			S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S42 S43 S44 S45 S46 S47 S49 S51 lang2 lang3, ///
			gen(WE1 WE2 WE3 WE4 WE5 WE6 WE7 WE8 WE9 WE10 WE11 WE12 WE13 WE14 WE15 WE16 WE17 WE18 WE19 WE20 WE21 ///
			WE22 WE23 WE24 WE25 WE26 WE27 WE28 WE29 WE30 WE31 WE32 WE33 WE34 WE35 WE36 WE37 WE38) descend missing(-9999) //highmissing
			//S7
			
			* non hindi hons people with english
			gen C5_withecon = (lang1 +S7 + WE1 + WE2)/4
	
			gen diff_econ = C5 - C5_withecon
	
	
		* C5_withhist
		
			* sort subjects in terms of marks to calculate best of four for each student
			* english and hindi are not sorted as a language must be included in the best of four percentage
			
			* hist not sorted
			
			rowsort S1 S2 S3 S4 S5 S6 S7 S10 S13 S14 S15 S16 S17 S18 S19 S20 S26 S27 ///
			S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S42 S43 S44 S45 S46 S47 S49 S51 lang2 lang3, ///
			gen(WH1 WH2 WH3 WH4 WH5 WH6 WH7 WH8 WH9 WH10 WH11 WH12 WH13 WH14 WH15 WH16 WH17 WH18 WH19 WH20 WH21 ///
			WH22 WH23 WH24 WH25 WH26 WH27 WH28 WH29 WH30 WH31 WH32 WH33 WH34 WH35 WH36 WH37 WH38) descend missing(-9999) //highmissing
			//S12
			
			* non hindi hons people with english
			gen C5_withhist = (lang1 + S12+ WH1 + WH2)/4
	
			gen diff_hist = C5 - C5_withhist
	
			* C5_withpsy
		
				* sort subjects in terms of marks to calculate best of four for each student
				* english and hindi are not sorted as a language must be included in the best of four percentage
				
				* hist not sorted
				
			rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S13 S14 S15 S16 S17 S18 S20 S26 S27 ///
			S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S42 S43 S44 S45 S46 S47 S49 S51 lang2 lang3, /// 		
			gen(WPY1 WPY2 WPY3 WPY4 WPY5 WPY6 WPY7 WPY8 WPY9 WPY10 WPY11 WPY12 WPY13 WPY14 WPY15 /// 
			WPY16 WPY17 WPY18 WPY19 WPY20 WPY21 WPY22 WPY23 WPY24 WPY25 WPY26 WPY27 WPY28 WPY29 ///
			WPY30 WPY31 WPY32 WPY33 WPY34 WPY35 WPY36 WPY37 WPY38) descend missing(-9999) //highmissing
			//S19		
				* non hindi hons people with english
				gen C5_withpsy = (lang1 + S19+ WPY1 + WPY2)/4
		
	* C5_nophysed
		
			* sort subjects in terms of marks to calculate best of four for each student
			* english and hindi are not sorted as a language must be included in the best of four percentage
			
			* physed not sorted
			
			rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S13 S14 S15 S17 S18 S19 S20 S26 S27 ///
			S28 S29 S30 S31 S34 S35 S36 S37 S38 S41 S42 S43 S44 S45 S46 S47 S49 S51 lang2 lang3, ///
			gen(NPE1 NPE2 NPE3 NPE4 NPE5 NPE6 NPE7 NPE8 NPE9 NPE10 NPE11 NPE12 NPE13 NPE14 NPE15 NPE16 ///
			NPE17 NPE18 NPE19 NPE20 NPE21 NPE22 NPE23 NPE24 NPE25 NPE26 NPE27 NPE28 NPE29 NPE30 NPE31 ///
			NPE32 NPE33 NPE34 NPE35 NPE36 NPE37 NPE38) descend missing(-9999) //highmissing
			//S16
			
			* non hindi hons people with english
			gen C5_nophysed = (lang1+ NPE1 + NPE2 + NPE3)/4
	
			gen diff_nophysed = C5_nophysed - C5
	
	
	
	* C5_novoc_viv
			* sort subjects in terms of marks to calculate best of four for each student
			* langs are not sorted as a language must be included in the best of four percentage
						
			* no voc sorted except (d_physical_education==1| d_home_science==1| d_finearts==1| d_music==1)
			* these are not voc as per vivekanand college
			
				rowsort S1 S2 S3 S4 S5 S6 S7 S10 S12 S13 S14 S15 S16 S17 S18 S19 S20 S27 S37 S41 S42 lang2 lang3, /// 
				gen(NVV1 NVV2 NVV3 NVV4 NVV5 NVV6 NVV7 NVV8 NVV9 NVV10 NVV11 NVV12 NVV13 NVV14 NVV15 ///
				NVV16 NVV17 NVV18 NVV19 NVV20 NVV21 NVV22 NVV23) descend missing(-9999) //highmissing
				// S26 S28 S29 S30 S31 S34 S35 S36 S38 S43 S44 S45 S46 S47 S48 S49 S51

						* non hindi hons people with english
						gen C5_novoc_viv = (lang1+ NVV1 + NVV2 + NVV3)/4

						* max 6 subjects
						drop NVV*						
						
	
		* PCM-BOF
			gen C5_pcmbof = (S17+ S5 + S14 + lang1)/ 4
			
			
		* PCSM-BOF
			* with just comp science
			gen C5_pcompmbof = (S17 + S6 + S14 + lang1)/ 4
			
			* compare chem and cs and choose the higher bof
			gen C5_pcsmbof = C5_pcmbof
			replace C5_pcsmbof =C5_pcompmbof  if C5_pcompmbof >=C5_pcmbof		

	
	
* if marks are more than reported C5 then they have exagerrated the subject wise marks
* everybody remembers the bof but not the subject wise marks potentially			
			replace C5_novoc = C5 if C5_novoc>C5
			replace C5_novoc_withmath = C5 if C5_novoc_withmath>C5					
					

* other dummies
replace d_english = 1 if (d_english_core==1 | d_english_elect==1)

rename S8_act S8
rename S9_act S9

gen d_twoeng = 0
replace d_twoeng = 1 if S8!=. & S9!=.
replace d_twoeng = 1 if d_english_core==1 & d_english_elect==1



* VOCATIONAL
* for arsd 2014-15
* for ddu 2014-15

* a language (RJC)
//gen S_language = 0
//replace S_language = S23 if S23>S11
//replace S_language = S11 if S23<=S11

* commerce categories
gen d_comm_catb_rjc= 0
replace d_comm_catb_rjc = 1 if (d_computer_science==1| d_ip==1| d_informationscience==1)

* SRCC sum commerce
gen d_acc = 0
replace d_acc = 1 if d_accountancy==1 & S1>=60

gen d_mathem = 0
replace d_mathem = 1 if d_math==1 & S14>=60

gen d_bs = 0
replace d_bs = 1 if d_business_studies==1 & S4>=60

gen d_econ = 0
replace d_econ = 1 if d_economics==1 & S7>=60

gen sum_comm = d_acc+d_mathem+d_bs+d_econ

* science subjects cutoff
replace C5 = C5_pcm if (A2==6|A2==16|A2==29)  & C5_pcm!=. // only chem
replace C5 = C5_pcsm if (A2==14|A2==15|A2==24)  & C5_pcsm!=. // either chem or comp sci ok
replace C5 = C5_pcbb if (A2==12|A2==5|A2==19| A2==4)  & C5_pcbb!=. // either biology or bio-tech ok

* science courses
//4 5 6 
//12 14 15 16 19
//24 27 29 

replace C5 = C5_pcsm if A2==27 &(A1_co!=11|A1_co!=13|A1_co!=21|A1_co!=50) & A8=="3"

replace C5 = C5_pcsm if A2==27 & (A1_co!=1|A1_co!=4|A1_co!=11|A1_co!=13|A1_co!=21|A1_co!=28|A1_co!=30|A1_co!=40 ///
| A1_co!=57|A1_co!=64) & A8=="2"

replace C5 = C5_pcsm if A2==27 & (A1_co!=1|A1_co!=13|A1_co!=21|A1_co!=24|A1_co!=30|A1_co!=41|A1_co!=46| ///
A1_co!=51| A1_co!=57|A1_co!= 67| A1_co!=64) & A8=="1"





//replace C5 = C5_pcb  if C5_pcb!=. // b= biology 

/* replace subjects in bof
replace subid1= 17 if C5==C5_pcm
replace subid2 = 5 if C5==C5_pcm
replace subid3 = 14 if C5==C5_pcm
replace subid4 = . if C5==C5_pcm*/



* kalindi 2013: cutoff can have at most one of the listed subjects
gen kal_2013_eng_bof= d_ip_bof	+	d_computer_science_bof	+	d_home_science_bof	

gen C5_kal_eng= C5 if kal_2013_eng_bof<=1
replace C5_kal_eng = ((C5* 4) - S6 + H4)/4 if kal_2013_eng_bof==2 & d_ip_bof	==1 &	d_computer_science_bof	==1	& S34>S6
// earlier C5 is language + H1+ H2 + H3/ 4 now we subtract S6 and add the lower H4 
replace C5_kal_eng = ((C5* 4) - S34 + H4)/4 if kal_2013_eng_bof==2 & d_ip_bof	==1 &	d_computer_science_bof	==1	& S34<S6

replace C5_kal_eng = ((C5* 4) - S6 + H4)/4 if kal_2013_eng_bof==2 & d_home_science_bof	==1 &	d_computer_science_bof	==1 & S13>S6
replace C5_kal_eng = ((C5* 4) - S13 + H4)/4 if kal_2013_eng_bof==2 & d_home_science_bof	==1 &	d_computer_science_bof	==1 & S13<S6

replace C5_kal_eng = ((C5* 4) - S13 + H4)/4 if kal_2013_eng_bof==2 & d_home_science_bof	==1 &	d_ip_bof	==1 & S13>S34
replace C5_kal_eng = ((C5* 4) - S34 + H4)/4 if kal_2013_eng_bof==2 & d_home_science_bof	==1 &	d_ip_bof	==1 & S13<S34

* knc 2013
gen d_voc_psy_knc = 0
replace d_voc_psy_knc = 1 if (d_voc==1 | d_computer_science==1)

gen d_voc_psy_knc_bof = 0
replace d_voc_psy_knc_bof = 1 if (d_voc_bof==1 | d_computer_science_bof==1)

* rajdhani 2014
* "one subject out of Home Science, Physical Education, Fine Arts & Music can be included by reducing 10% from the maximum marks"	

rowsort S13 S16 S37 S41, ///
gen(Raj1 Raj2 Raj3 Raj4)

gen C5_alt =(lang1+ NV1 + NV2 + Raj1)/4 - 2.5

gen C5_rajdhani = C5_novoc
replace C5_rajdhani = C5_alt if  C5_alt>=C5_novoc

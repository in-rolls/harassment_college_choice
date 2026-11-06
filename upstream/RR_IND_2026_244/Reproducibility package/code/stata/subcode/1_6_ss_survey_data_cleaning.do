/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 1_6_ss_survey_data_cleaning.do

Description: This do file cleans short survey data

called in 1_alldata_analysis_updated2.do
=========================================================================*/

use "${data}/raw/SS_data", replace

* renaming variables
rename Formnumber formnumber
rename Whatisthenameofyourundergr A1_name
rename Whatcourseareyoustudyingor A2
rename Whatisyourgender A3
rename Whatisyourageinyears A4
rename Whatisyoursocialcategory A6 
rename Whichyeardidyoutakeadmissio A8
rename Fromwhichaddressdidyoudaily A9a
rename Cityandpincode A9b
rename Fulladdress A9 // filled in for those who are from delhi
rename Whatisyourpermanentaddress A10_a1
rename Pleasespecifyifdifferentfro A10_a2
rename NameofSchool C1
rename AddressofSchool C2
rename Whatwasyourbestoffourperce C5
rename Howmanyrealbrothersdoyou D2
rename Howmanyrealsistersdoyouh D4


* A1
gen A1 = A1_name

replace A1 = lower(A1)
replace A1 = trim(A1)
replace A1="4" if A1=="atma ram sanatan dharam college"
replace A1="11" if A1=="college of vocational studies"
replace A1="14" if A1=="delhi college of arts & science"
replace A1="18" if A1=="dyal singh college (mor)"
replace A1="20" if A1=="gargi college"
replace A1="21" if A1=="hansraj college"
replace A1="22" if A1=="hindu college"
replace A1="24" if A1=="indraprastha college"
replace A1="29" if A1=="kamla nehru college"
replace A1="31" if A1=="kirori mal college"
replace A1="31" if A1=="kmc"
replace A1="35" if A1=="lakashmi bai college"
replace A1="50" if A1=="ram lal anand college"
replace A1="55" if A1=="school of open learning"
replace A1="62" if A1=="shyam lal college"
replace A1="64" if A1=="shyama prasad mukherji college for women"

* works for online forms
replace A1=	"1"	if A1==	"acharya narendra dev college"
replace A1=	"2"	if A1==	"aditi mahavidyalaya"
replace A1=	"3"	if A1==	"aryabhatta college"
replace A1=	"4"	if A1==	"atma ram sanatan dharam college"
replace A1=	"5"	if A1==	"ayurvedic & unani tibbia college"
replace A1=	"6"	if A1==	"bhagini nivedita college"
replace A1=	"7"	if A1==	"bharati college"
replace A1=	"8"	if A1==	"bhaskaracharya college of applied sciences"
replace A1=	"9"	if A1==	"bhim rao ambedkar college"
replace A1=	"10"	if A1==	"college of art"
replace A1=	"11"	if A1==	"college of vocational studies"
replace A1=	"12"	if A1==	"daulat ram college"
replace A1=	"13"	if A1==	"deen dayal upadhyaya college"
replace A1=	"14"	if A1==	"delhi college of arts & commerce"
replace A1=	"15"	if A1==	"delhi college of engineering"
replace A1=	"16"	if A1==	"delhi institute of pharmaceutical sciences & research"
replace A1=	"17"	if A1==	"deshbandhu college"
replace A1=	"18"	if A1==	"dyal singh college"
replace A1=	"19"	if A1==	"dyal singh college (evening)"
replace A1=	"20"	if A1==	"gargi college"
replace A1=	"21"	if A1==	"hans raj college"
replace A1=	"22"	if A1==	"hindu college"
replace A1=	"23"	if A1==	"indira gandhi institute of physical education & sports sciences"
replace A1=	"24"	if A1==	"indraprastha college for women"
replace A1=	"25"	if A1==	"institute of home economics"
replace A1=	"26"	if A1==	"janki devi memorial college"
replace A1=	"27"	if A1==	"jesus & mary college"
replace A1=	"28"	if A1==	"kalindi college"
replace A1=	"29"	if A1==	"kamala nehru college"
replace A1=	"30"	if A1==	"keshav mahavidyalaya"
replace A1=	"31"	if A1==	"kirori mal college"
replace A1=	"32"	if A1==	"lady hardinge medical college"
replace A1=	"33"	if A1==	"lady irwin college"
replace A1=	"34"	if A1==	"lady shri ram college for women"
replace A1=	"35"	if A1==	"lakshmibai college"
replace A1=	"36"	if A1==	"maharaja agrasen college"
replace A1=	"37"	if A1==	"maharshi valmiki college of education"
replace A1=	"38"	if A1==	"maitreyi college"
replace A1=	"39"	if A1==	"mata sundri college for women"
replace A1=	"40"	if A1==	"maulana azad medical college"
replace A1=	"41"	if A1==	"miranda house"
replace A1=	"42"	if A1==	"motilal nehru college"
replace A1=	"43"	if A1==	"motilal nehru college (evening)"
replace A1=	"44"	if A1==	"nehru homoeopathic medical college & hospital"
replace A1=	"45"	if A1==	"netaji subhas institute of technology"
replace A1=	"46"	if A1==	"p.g.d.a.v. college"
replace A1=	"47"	if A1==	"p.g.d.a.v. college (evening)"
replace A1=	"48"	if A1==	"rajdhani college"
replace A1=	"49"	if A1==	"rajkumari amrit kaur college of nursing"
replace A1=	"50"	if A1==	"ram lal anand college"
replace A1=	"51"	if A1==	"ramanujan college"
replace A1=	"52"	if A1==	"ramjas college"
replace A1=	"53"	if A1==	"satyawati college"
replace A1=	"54"	if A1==	"satyawati college (evening)"
replace A1=	"55"	if A1==	"school of open learning"
replace A1=	"56"	if A1==	"shaheed bhagat singh college"
replace A1=	"57"	if A1==	"shaheed bhagat singh college (evening)"
replace A1=	"58"	if A1==	"shaheed rajguru college of applied sciences for women"
replace A1=	"59"	if A1==	"shaheed sukhdev college of business studies"
replace A1=	"60"	if A1==	"shivaji college"
replace A1=	"61"	if A1==	"shri ram college of commerce"
replace A1=	"62"	if A1==	"shyam lal college"
replace A1=	"63"	if A1==	"shyam lal college (evening)"
replace A1=	"64"	if A1==	"shyama prasad mukherji college for women"
replace A1=	"65"	if A1==	"sri aurobindo college"
replace A1=	"66"	if A1==	"sri aurobindo college (evening)"
replace A1=	"67"	if A1==	"sri guru gobind singh college of commerce"
replace A1=	"68"	if A1==	"sri guru nanak dev khalsa college"
replace A1=	"69"	if A1==	"sri guru teg bahadur khalsa college"
replace A1=	"70"	if A1==	"sri venkateswara college"
replace A1=	"71"	if A1==	"st. stephen's college"
replace A1=	"72"	if A1==	"swami shraddhanand college"
replace A1=	"73"	if A1==	"university college of medical sciences & guru teg bahadur hospital"
replace A1=	"74"	if A1==	"vallabhbhai patel chest institute"
replace A1=	"75"	if A1==	"vivekananda college"
replace A1=	"76"	if A1==	"zakir husain delhi college"
replace A1=	"77"	if A1==	"zakir husain post graduate evening college"

replace A1="99" if A1=="art faculty"
replace A1="99" if A1=="c.i.e  department of education"
replace A1="99" if A1=="campus law centre"

replace A1="not du" if A1=="amity university"|A1=="jss academy of  technical education"

* drop sample colleges (to avoid duplicates)
count
drop if A1=="12"| A1=="14"| A1=="18"| A1=="39"|A1=="52"|A1=="60"|A1=="62"|A1=="63"

* drop non-du
drop if A1=="not du"

* removing duplicates in spm college
gen pincode=substr(A9b,-6, 6) // has some random str in them but can be used to get rid of duplicates

duplicates tag A1 A4 A8 C5 pincode if A1=="64", gen(spm_dup)
drop if spm_dup>=1 & d_online==0 & A1=="64" // number deleted = 72 which is 3 greater than what is should be

* create a unique id for each individual

	* standardizing form numbers
	tostring formnumber, replace
	gen zero="0"
	gen zero0="00"
	egen zerofn = concat(zero formnumber), punct("")
	egen zero0fn = concat(zero0 formnumber), punct("")
	replace formnumber = zerofn if length(formnumber)==2
	replace formnumber = zero0fn if length(formnumber)==1
	drop zero*

	egen studentid = concat(A1 formnumber), punct(_) // need to add d_online to concat to make the studentid unique
	order studentid
	sort studentid
	
	duplicates tag studentid d_online, gen(tag)
	tab tag
	drop tag
	egen studentid_fin = concat(studentid d_online), p("_")
	drop studentid
	rename studentid_fin studentid
	duplicates tag studentid, gen(tag)
	tab tag
	drop tag	
	

* stephen's student traveling from Bikaner!
drop if studentid=="71_399" & d_online==1
	
* A3
	replace A3= lower(A3)	
	replace A3= trim(A3)

	replace A3 = "1" if A3=="male"
	replace A3 = "2" if A3=="female"
	
	destring A3, replace
	
	gen d_fem = 0
	replace d_fem = 1 if A3==2
	
* identifying delhi residents
gen A10_a = A10_a1 if A10_a2==""
replace A10_a = A10_a2 if A10_a2!="" //& A10_a1!="Same as above" & A10_a1!=""

replace A10_a = "Same as above" if studentid=="22_092"
replace A10_a = "Same as above" if studentid=="22_093" // lives in Nangloi, did schooling from delhi
replace A10_a = "Same as above" if studentid=="22_103"

gen d_delhires=0
replace d_delhires=1 if A10_a=="Same as above"| A10_a==""


*******************************************************
* proportion of delhi students // used in summary table
*******************************************************
replace C5 = 95 if studentid=="31_003"
replace C5 = 78.5 if studentid=="31_004"
replace C5 = 84.25 if studentid=="11_021"
replace C5 = 47 if studentid=="22_094"
replace C5 = 90 if studentid=="31_002"
//"50_031"
replace C5 = 77 if studentid=="64_087"

replace C5 = 80 if C5==.8
replace C5 = 95 if C5==0.95

********************
* For Appendix table
tab d_fem
tab d_delhires
tab d_fem if d_delhires==1

tab A6 if d_delhires==1 & d_fem==1
********************

* drop stephanians
drop if A1=="71"

********************
* Contd.
su C5 if d_delhires==1

bys d_fem: su C5 if d_delhires==1, d
********************

preserve
	gen data = "ss"

	replace A6 = lower(A6)
	replace A6 = trim(A6)

	replace A6 = "1" if A6=="general"
	replace A6 = "2" if A6=="sc"
	replace A6 = "3" if A6=="st"
	replace A6 = "4" if A6=="obc"
	replace A6 = "5" if A6==""
	destring A6, replace

	keep studentid data A1 A6 d_fem d_delhires C5 d_online
	keep if A6=="1"| A6=="2"| A6=="3"| A6=="4" | A6=="5"
	destring A6, replace
	replace A6=4 if A6==5
	save "${data}/coded/fortests_ss.dta", replace

restore

* keep only delhi students
keep if d_delhires==1

* need cutoff data
keep if C5!=. & A1!="99"

* stata doesn't let us match on strL so creating parts of A9 which should be identical in two files
	gen A9_3 = substr(A9,3,3)
	gen A9_5 = substr(A9,5,3)
	gen A9_1 = substr(A9,1,3)

save "${data}/coded/SS_alldata.dta", replace

****************************************************************************************************
** for the summary table comparing samples **
********** for summary table **********************************************************************
tab d_delhires if C5!=. & A1!="99"
tab d_delhires d_fem if C5!=. & A1!="99"

tab d_delhires d_fem if C5!=. & d_fem==1 & A1!="99", nofreq col
tab d_delhires d_fem if C5!=. & d_fem==0 & A1!="99", nofreq col

tab d_fem if d_delhires==1

su C5 if d_delhires==1
su C5 if d_fem==1 & d_delhires==1
su C5 if d_fem==0 & d_delhires==1
****************************************************************************************************

* merge cleaned addresses (online survey)
	clear
	import excel using "${data}/raw/SS_online.xlsx", firstrow
	rename studentid studentid_online
	tempfile SS_online
	save `SS_online',replace
	
	use "${data}/raw/College_coordinates", clear
	rename A1_co A1
	tempfile college_locations
	save `college_locations', replace
	
	* these are cleaned addresses for online survey only so need to merge with online students to get unique match
	use "${data}/coded/SS_alldata.dta", clear
	keep if d_delhires==1
	egen studentid_online = concat(A1 formnumber) if d_online==1, p("_") 
	
	merge m:1 studentid_online using "`SS_online'", keep (1 3) nogen
	replace A9 = A9_online if d_online==1
	
	drop A9_online studentid_online
	
	count if A9==""
	
	* merge with lat long of colleges
	destring A1, replace
	merge m:1 A1 using "`college_locations'"
	keep if _merge==3
	
	* correct addresses that give error
	replace A9  = "28.644313, 77.112402" if studentid=="64_112_0"
	replace A9 = "28.672544, 77.066651" if studentid=="64_001_0"


* prepping the data for merge with main data
* -> where the alldata_analysis file will help created the choice sets

* creating C6_a and subject wise marks

forval i=1/6{
	rename Subject`i'Subjectname C6_A`i'
	rename Subject`i'Marksoutof100 C6_B`i'
}

forval i = 1/6{
replace C6_A`i' = proper(C6_A`i')
replace C6_A`i' = trim(C6_A`i')
replace C6_A`i' =subinstr(C6_A`i', ".", "", .)
replace C6_A`i' = "Accountancy" if regexm(C6_A`i',"Acc")
replace C6_A`i' = "Chemistry" if regexm(C6_A`i',"Che")
replace C6_A`i' = "Chemistry" if regexm(C6_A`i',"Ch")==1 & regexm(C6_A`i', "mistry")==1
replace C6_A`i' = "Chemistry" if C6_A`i'=="Cem"
replace C6_A`i' = "Commerce" if regexm(C6_A`i',"Comm")==1 & regexm(C6_A`i',"Ecom")!=1
replace C6_A`i' = "Commerce" if C6_A`i'=="Commerece"
replace C6_A`i' = "Economics" if regexm(C6_A`i',"Econ")
replace C6_A`i' = "Geography" if regexm(C6_A`i',"Geo")
replace C6_A`i' = "History" if regexm(C6_A`i',"Hist")
replace C6_A`i' = "History" if regexm(C6_A`i',"story")
replace C6_A`i' = "PoliticalScience" if C6_A`i'=="Pol Science"
replace C6_A`i' = "PoliticalScience" if C6_A`i'=="PS"
replace C6_A`i' = "PoliticalScience" if regexm(C6_A`i',"Pol")==1 & regexm(C6_A`i', "Sci")==1
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Business Studies"
replace C6_A`i' = "BusinessStudies" if regexm(C6_A`i',"B")==1 & regexm(C6_A`i',"Studies")==1
replace C6_A`i' = "BusinessStudies" if regexm(C6_A`i',"Busi")==1 & regexm(C6_A`i',"Stud")==1
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Busi"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Business Styuies"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Businessstudies"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="B/S"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="BO"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Business"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Bus"
replace C6_A`i' = "BusinessStudies" if C6_A`i'=="Business Sudies"
replace C6_A`i' = "ComputerScience" if C6_A`i'=="Computer Science"
replace C6_A`i' = "ComputerScience" if C6_A`i'=="C++"
replace C6_A`i' = "ComputerScience" if C6_A`i'=="Comp"
replace C6_A`i' = "ComputerScience" if C6_A`i'=="Computer"
replace C6_A`i' = "ComputerScience" if regexm(C6_A`i',"Comp")==1 & regexm(C6_A`i',"Sc")==1
replace C6_A`i' = "EnglishCore" if C6_A`i'=="English Core"
replace C6_A`i' = "EnglishCore" if C6_A`i'=="English Course"
replace C6_A`i' = "EnglishCore" if C6_A`i'=="Eng"
replace C6_A`i' = "EnglishCore" if C6_A`i'=="Englishy"
replace C6_A`i' = "EnglishCore" if regexm(C6_A`i',"En")==1 & regexm(C6_A`i', "Co")==1
replace C6_A`i' = "EnglishCore" if regexm(C6_A`i',"Eng")==1 & regexm(C6_A`i', "Care")==1
replace C6_A`i' = "EnglishCore" if C6_A`i'=="Enlish"
replace C6_A`i' = "EnglishElective" if C6_A`i'=="English Elective"
replace C6_A`i' = "EnglishElective" if regexm(C6_A`i',"Eng")==1 & regexm(C6_A`i', "Funct")==1
replace C6_A`i' = "EnglishElective" if C6_A`i'=="English Alternative"
replace C6_A`i' = "EnglishElective" if C6_A`i'=="Alternative English"
replace C6_A`i' = "HomeScience" if C6_A`i'=="Home Science"
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="Physical Education"
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="Ph Education"
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="Sports"
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="Physi"
replace C6_A`i' = "PhysicalEducation" if regexm(C6_A`i',"Ph")==1 & regexm(C6_A`i',"Ed")==1
replace C6_A`i' = "PhysicalEducation" if regexm(C6_A`i',"Physical")==1
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="Physed"
replace C6_A`i' = "PhysicalEducation" if C6_A`i'=="P Education"
replace C6_A`i' = "Mathematics" if C6_A`i'=="Maths"
replace C6_A`i' = "Mathematics" if regexm(C6_A`i',"Mat")==1
replace C6_A`i' = "Mathematics" if regexm(C6_A`i',"Ma")==1 & regexm(C6_A`i',"th")==1
	
replace C6_A`i' = "Arabic" if C6_A`i'=="Arabic"
replace C6_A`i' = "FineArts" if C6_A`i'=="Fine Arts"
replace C6_A`i' = "FineArts" if regexm(C6_A`i',"Art")
replace C6_A`i' = "FineArts" if C6_A`i'=="Painting"
replace C6_A`i' = "FineArts" if C6_A`i'=="Drawing"
replace C6_A`i' = "FineArts" if C6_A`i'=="Commercial Art"
replace C6_A`i' = "FineArts" if C6_A`i'=="Communication Art"
replace C6_A`i' = "FineArts" if C6_A`i'=="Painitng"
replace C6_A`i' = "Fashionstud" if regexm(C6_A`i',"Fashion")
replace C6_A`i' = "Ip" if C6_A`i'=="Information Practices"
replace C6_A`i' = "Ip" if C6_A`i'=="Info Practices"
replace C6_A`i' = "Ip" if C6_A`i'=="Informative Practice"
replace C6_A`i' = "Ip" if regexm(C6_A`i',"I" "P")
replace C6_A`i' = "Ip" if regexm(C6_A`i',"Inf" "Pra")
replace C6_A`i' = "MassComm" if C6_A`i'=="Mass Communication"
replace C6_A`i' = "MassComm" if C6_A`i'=="Mase Media Stdios"
replace C6_A`i' = "Music" if C6_A`i'=="Music Instrumental"
replace C6_A`i' = "Music" if C6_A`i'=="Hindustani Vocational Music"
replace C6_A`i' = "Music" if regexm(C6_A`i',"Mus")
replace C6_A`i' = "BusinessLaw" if C6_A`i'=="B Law"
replace C6_A`i' = "It" if C6_A`i'=="Information Technology"
replace C6_A`i' = "EngineeringGraphics" if C6_A`i'=="Engineering Graphics"
replace C6_A`i' = "EngineeringGraphics" if regexm(C6_A`i',"Eng")==1 & regexm(C6_A`i',"Graphics")==1
replace C6_A`i' = "EngineeringDrawing" if C6_A`i'=="Engineering Drawing"
replace C6_A`i' = "EngineeringDrawing" if regexm(C6_A`i',"Eng")==1 & regexm(C6_A`i',"Drawing")==1
replace C6_A`i' = "Entrepreneurship" if C6_A`i'=="Entrepreneur"
replace C6_A`i' = "HindiCore" if C6_A`i'=="Hindi Core"
replace C6_A`i' = "HindiElective" if C6_A`i'=="Hindi Elective"
replace C6_A`i' = "HindiCore" if regexm(C6_A`i',"Hindi")==1 & regexm(C6_A`i',"Cor")==1
replace C6_A`i' = "HindiElective" if regexm(C6_A`i',"Hindi")==1 & regexm(C6_A`i',"Elect")==1
replace C6_A`i' = "MWT" if C6_A`i'=="Mutltimedia And Web Tech."
replace C6_A`i' = "MWT" if C6_A`i'=="Wed Designing"
replace C6_A`i' = "MWT" if C6_A`i'=="Animation"
replace C6_A`i' = "MWT" if regexm(C6_A`i',"Multi")
replace C6_A`i' = "MWT" if regexm(C6_A`i',"Web")
replace C6_A`i' = "Psychology" if regexm(C6_A`i',"Ps")==1 & regexm(C6_A`i',"logy")==1
replace C6_A`i' = "Sociology" if regexm(C6_A`i',"^Soc")==1 & regexm(C6_A`i',"$logy")==1
replace C6_A`i' = "Sociology" if regexm(C6_A`i',"ciology")
replace C6_A`i' = "HomeScience" if regexm(C6_A`i',"Hom")==1 & regexm(C6_A`i', "Sci")==1
replace C6_A`i' = "HomeScience" if C6_A`i'=="H Science"
replace C6_A`i' = "HomeScience" if C6_A`i'=="Homescience"
replace C6_A`i' = "Philosophy" if regexm(C6_A`i',"P")==1 &regexm(C6_A`i', "sophy")==1
replace C6_A`i' = "Philosophy" if regexm(C6_A`i',"P")==1 & regexm(C6_A`i', "sphy")==1
replace C6_A`i' = "LegalStudies" if C6_A`i'=="Legal Studies"
replace C6_A`i' = "Physics" if regexm(C6_A`i',"Physics")==1
replace C6_A`i' = "Physics" if C6_A`i'=="Physic"
replace C6_A`i' = "BEd" if C6_A`i'=="B Ed"
replace C6_A`i' = "Biology" if C6_A`i'=="Bio"
}

//drop C6_A*
//drop C6_a1 C6_a2 C6_a3 C6_a4 C6_a5 C6_a6

* C6_b
destring C6_B1 C6_B2 C6_B3 C6_B4 C6_B5 C6_B6, replace

local sublist Accountancy Biology Biotechnology BusinessStudies Chemistry ComputerScience ///
Economics English EnglishCore EnglishElective Geography Hindi History HomeScience Mathematics ///
Philosphy PhysicalEducation Physics PoliticalScience Psychology Sociology Other ///
Arabic Fashionstud FineArts Ip Music BusinessLaw Bengali ///
Commerce Ecommerce Entrepreneurship Evs LegalStudies MassComm Sanskrit Urdu It Punjabi ///
EngineeringGraphics EngineeringDrawing HindiCore HindiElective MWT //EnglishAlternative

foreach sub of local sublist{
	gen `sub' = .
	forval j = 1/6{
		replace `sub' = C6_B`j' if C6_A`j'=="`sub'"
	}
}

* check
forval i=1/6{
	replace C6_A`i'="" if C6_A`i'=="Other"
	count if C6_A`i'=="Accountancy"
	count if C6_A`i'=="Mathematics"
}
count if Accountancy!=.
count if Mathematics!=.

egen C6_a = concat(C6_A1 C6_A2 C6_A3 C6_A4 C6_A5 C6_A6), p(",")

drop A9_1 A9_5 A9_3 spm_dup pincode d_kk CX A10_a2 A10_a1 A1_name C6_A* C6_B*

******************* only need to clean the modes now for summary table ***************************

local mode_list Auto Car Carpool Metro Motorcycle DTCbus PrivateBus Rickshaw Scooter TaxiUber Train Walk
foreach mode of local mode_list{
	replace `mode' = "1" if `mode'!=""
	replace `mode' = "0" if `mode'==""
	rename `mode' d_`mode'
	destring d_`mode', replace
	rename d_`mode', lower
}

replace d_car = 1 if d_carpool ==1
rename d_taxiuber d_uber
rename d_privatebus d_bus
replace d_bus = 1 if d_dtcbus==1
rename d_rickshaw d_rick

drop d_dtcbus d_carpool

* A2
replace A2 = lower(A2)
	replace A2=	"13"	if A2==	"b,sc math hons"
	replace A2=	"7"	if A2==	"b. a. (h) business economics"			
	replace A2=	"18"	if A2==	"b.a (h)sanskrit"
	replace A2=	"7"	if A2==	"b.a (hons) business economics"
	replace A2=	"1"	if A2==	"b.a (p)"
	replace A2=	"1"	if A2==	"b.a (us)"
	replace A2=	"1"	if A2==	"b.a prog"
	replace A2=	"10"	if A2==	"b.a(h) hindi"
	replace A2=	"18"	if A2==	"b.a(hons) sanskrit"		
	replace A2=	"10"	if A2==	"b.a. (h) hindi"
	replace A2=	"7"	if A2==	"b.a. (hons.) business economics"
	replace A2=	"7"	if A2==	"b.a. (hons.) economics"
	replace A2=	"8"	if A2==	"b.a. (hons.) english"
	replace A2=	"9"	if A2==	"b.a. (hons.) geography"
	replace A2=	"10"	if A2==	"b.a. (hons.) hindi"
	replace A2=	"10"	if A2=="b.a. (h)"
	replace A2=	"11"	if A2==	"b.a. (hons.) history"
	replace A2=	"13"	if A2==	"b.a. (hons.) math"
	replace A2=	"26"	if A2==	"b.a. (hons.) philosophy"
	replace A2=	"17"	if A2==	"b.a. (hons.) political science"
	replace A2=	"25"	if A2==	"b.a. (hons.) psychology"
	replace A2=	"1"	if A2==	"b.a. program"
	replace A2=	"8"	if A2==	"b.a.(h) english"
	replace A2=	"10"	if A2==	"b.a.(h) hindi"
	replace A2=	"7"	if A2==	"b.a.(hons) business economics"
	replace A2=	"1"	if A2==	"b.a.program"
	replace A2=	"2"	if A2==	"b.com (h)"
	replace A2=	"3"	if A2==	"b.com (p)"
	replace A2=	"2"	if A2==	"b.com hons"
	replace A2=	"3"	if A2==	"b.com pass"
	replace A2=	"3"	if A2==	"b.com prog"
	replace A2=	"3"	if A2==	"b.com(p)"
	replace A2=	"2"	if A2==	"b.coms (hons)"					
	replace A2=	"27"	if A2==	"b.sc computer science"		
	replace A2=	"12"	if A2==	"b.sc life science"
	replace A2=	"12"	if A2=="b.sc. prog. life science (botany, chemistry, zoology)"

	replace A2=	"13"	if A2==	"b.sc math hons"
	replace A2=	"24"	if A2==	"b.sc physical science"
	replace A2=	"24"	if A2=="b.sc(p) ac"
	replace A2=	"24"	if A2=="bsc phy. sci"
	replace A2=	"24"	if A2=="bsc phy. sci "
	replace A2=	"29"	if A2==	"b.sc physical science (electronics)"
	replace A2=	"29"	if A2==	"b.sc (p)"
	replace A2=	"6"	if A2==	"b.sc. (hons.) chemistry"
	replace A2=	"13"	if A2==	"b.sc. (hons.) mathematics"
	replace A2=	"12"	if A2==	"b.sc. prog. life science (botany, che.."
	replace A2=	"13"	if A2==	"b.sc. prog. mathematical sciences"
	replace A2=	"8"	if A2==	"ba (h) english"
	replace A2=	"10"	if A2==	"ba (h) hindi"
	replace A2=	"11"	if A2==	"ba (h) history"
	replace A2=	"18"	if A2==	"ba (h) sanskrit"			
	replace A2=	"10"	if A2==	"ba hindi"
	replace A2=	"17"	if A2==	"ba pol.science (hons)"
	replace A2=	"1"	if A2==	"ba prog"
	replace A2=	"1"	if A2==	"ba program"
	replace A2=	"18"	if A2==	"ba sanskrit"
	replace A2=	"25"	if A2==	"ba(h) applied psychology"
	replace A2=	"10"	if A2==	"ba(h) hindi"
	replace A2=	"11"	if A2==	"ba(h) history"
	replace A2=	"18"	if A2==	"ba(h) sanskrit"				
	replace A2=	"5"	if A2==	"botany hons"
	replace A2=	"7"	if A2==	"bsc (h) economic"		
	replace A2=	"24"	if A2==	"bsc phy. sci"
	replace A2=	"14"	if A2==	"bsc phy. sci (c.s)"
	replace A2=	"29"	if A2==	"btech electronics"
	replace A2=	"6"	if A2==	"chemistry hons"
	replace A2=	"7"	if A2==	"economic hons"
	replace A2=	"7"	if A2==	"economics hons"
	replace A2=	"8"	if A2==	"english hons"
	replace A2=	"10"	if A2==	"hindi hons"
	replace A2=	"11"	if A2==	"history hons"		
	replace A2=	"13"	if A2==	"maths hons"			
	replace A2=	"26"	if A2==	"philosophy hons"
	replace A2=	"17"	if A2==	"pol. science hons"
	replace A2=	"18"	if A2==	"sanskrit hons"

	* keep only subjects which have a numeric code i.e the subjects from which we have students in the main data set
	gen subinsample = 1 if regexm(A2,"[0-9]")==1
	
	keep if subinsample==1
	destring A2, replace
	
	* generate stream following university guidelines (how they split the cut off lists)
	gen concentration = 1 if A2==1| A2==7| A2==8|A2==9| A2==10| A2==11| A2==17| A2==18| A2==21| A2==22|A2==25 // arts (incl BAP)
	replace concentration = 2 if A2==2| A2==3 // commerce
	replace concentration = 3 if A2==4| A2==5|A2==6| A2==12|A2==13|A2==14| A2==15|A2==16|A2==19| A2==20| A2==23| A2==24 // science

	
	* A6
	replace A6 = lower(A6)
	replace A6 = trim(A6)
	replace	A6	=	"1"	if	A6	==	"general"
	replace	A6	=	"2"	if	A6	==	"sc"
	replace	A6	=	"3"	if	A6	==	"st"
	replace	A6	=	"4"	if	A6	==	"obc"
	
	replace A6 = "pwd" if A6=="ph"| A6=="physically handicapped"
	
	replace	A6	=	"5"	if	A6	==	"pwd"

	replace A6 = "999" if A6=="refusal to answer"

	* A8
	tostring (A8), replace

	replace	A8	=	"1"	if	A8	==	"2013-14"
	replace	A8	=	"2"	if	A8	==	"2014-15"
	replace	A8	=	"3"	if	A8	==	"2015-16"
	
	replace A8 = "2" if A8=="1" & (A2==1|A2==3)
	
	
	* keep students who were in college the same time as main sample // 93.3%
	keep if A8=="1"|A8=="2"|A8=="3"
	
	* change variable types to allow for append
	tostring Other, replace
	
	* these are the variables that are required for choice set creation
	keep if A2!=. & A6!="" & A8!="" // all coming through the missing A6 i.e. social category
	keep if A6 == "1"| A6=="2"| A6=="3"| A6=="4"| A6=="5"
	
	save "${data}/coded/SS_alldelhi", replace
	
	* clean subjects
	do "${stata}/subcode/1_6_1_ss_choiceset_creation.do"
		*=> this file calls "code/coding/subjectcleaning.do"

	duplicates drop studentid A1_co, force

	gen d_shortsurvey = 1
	
	tostring A1, replace // to make compatible with FS dataset with choice sets identified
	save "${data}/coded/SS_choiceset.dta", replace
	
	use "${data}/coded/SS_choiceset.dta", clear
	
	preserve
	use "${data}/raw/College_coordinates", clear
	rename A1_co A1
	tostring A1, replace
	tempfile SS_College_coordinates
	save `SS_College_coordinates'
	
	restore
	
	gen B1a_m_1 = "11 Walk"
	gen B1a_m_2 =""
	gen B1a_m_3 =""
	gen B1a_m_4 =""
	gen B1a_l_1 = A9
	gen B1a_l_2 =""
	gen B1a_l_3 =""
	gen B1a_l_4 =""
	gen B1a_l_5 =""

	gen B1_b = "0900"

	merge m:1 A1 using `SS_College_coordinates', keep(3) nogen
	drop A1
	
	keep studentid B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 B1a_l_4 B1a_l_5 A9 A1_co A1_co_name B1_b
	
	rename A1_co A1 
	
	merge m:1 A1 using "${data}/raw/College_locations"
	keep if _merge==3
	
	rename A1 A1_co
	
	drop _merge
	keep studentid B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 B1a_l_4 B1a_l_5 A9 A1_co B1_b A1_co_name
	
	bys studentid: gen tempid = _n
	// Note: Stephen's and JMC are the only mainstream undergrad colleges that ///
	// have not been matched because they have separate forms and different admission rules
	
	reshape wide A1_co A1_co_name, i(studentid) j(tempid)
	
	egen A1_co =concat(A1_co1 A1_co2 A1_co3	A1_co4	A1_co5	A1_co6	A1_co7	///
	A1_co8	A1_co9	A1_co10	A1_co11	A1_co12	A1_co13	A1_co14	A1_co15	A1_co16	A1_co17	///
	A1_co18	A1_co19	A1_co20	A1_co21	A1_co22	A1_co23	A1_co24	A1_co25	A1_co26	A1_co27 ///
	A1_co28	A1_co29	A1_co30	A1_co31	A1_co32	A1_co33	A1_co34	A1_co35	A1_co36	A1_co37	///
	A1_co38	A1_co39	A1_co40	A1_co41	A1_co42 A1_co43	A1_co44	A1_co45	A1_co46	A1_co47	///
	A1_co48	A1_co49	A1_co50), p(";") //A1_co39	A1_co40	A1_co41	A1_co42 A1_co51
	
	egen A1_co_name =concat(A1_co_name1 A1_co_name2 A1_co_name3	A1_co_name4	A1_co_name5	A1_co_name6	A1_co_name7	///
	A1_co_name8	A1_co_name9	A1_co_name10	A1_co_name11	A1_co_name12	A1_co_name13	A1_co_name14	A1_co_name15	A1_co_name16	A1_co_name17	///
	A1_co_name18	A1_co_name19	A1_co_name20	A1_co_name21	A1_co_name22	A1_co_name23	A1_co_name24	A1_co_name25	A1_co_name26	A1_co_name27 ///
	A1_co_name28	A1_co_name29	A1_co_name30	A1_co_name31	A1_co_name32	A1_co_name33	A1_co_name34	A1_co_name35	A1_co_name36	A1_co_name37	///
	A1_co_name38 A1_co_name39	A1_co_name40	A1_co_name41	A1_co_name42 A1_co_name43	A1_co_name44	A1_co_name45	A1_co_name46 ///
	A1_co_name47	A1_co_name48	A1_co_name49	A1_co_name50), p(";")	//A1_co_name39	A1_co_name40	A1_co_name41	A1_co_name42 A1_co_name51

* export data for route creation into python folder
		keep studentid B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 B1a_l_4 B1a_l_5 A9 A1_co B1_b A1_co_name
		
		replace studentid = subinstr(studentid, "_", "-", .)
		
		replace A1_co = subinstr(A1_co, ";.", "", .)
		replace A1_co_name = subinstr(A1_co_name, ";;", "", .)
			
		global c = 10
		global b = $c - 1
		
		gen id= _n
		egen cut$c = max(id)
		egen cut0 = min(id)
		gen idnum = (cut$c - cut0)/$c
			
		* split file in 5 parts for python

		forval i=1/$b{
			local j = `i'-1
			gen cut`i' = cut`j'+idnum
		}
		
		replace cut$c = cut$c + 1
		
		forval k=1/$c{
			preserve
				local j = `k' -1
				keep if id<cut`k' & id>=cut`j'
				keep studentid B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 B1a_l_4 B1a_l_5 A9 A1_co B1_b A1_co_name
				outsheet using "$routes/SS_part_`k'.csv", comma replace
			restore	
		}

* route to centre
* to find distance of each delhi student to centre of delhi
	
	use "${data}/coded/SS_alldelhi", clear

		forval i=1/4{
			gen B1a_m_`i' = ""
			gen B1a_l_`i' = ""
		}
			replace B1a_m_1 = "11 Walk" // this gets you the shortest direct route
			replace B1a_l_1 = A9
			
			tostring A1, replace
			
			preserve 
			use "${data}/raw/College_locations", clear
			keep A1 x y 
			tostring A1, replace
			tempfile coordinates
			save `coordinates'
			restore
			
			merge m:1 A1 using `coordinates', gen(merge2)
			
			egen latlong = concat(y x), punct(",")
			tostring A1, replace
			replace A1 = latlong
			
			replace A1 = "28.613116, 77.227583" // coordinates for India Gate
			
			gen B1_b = "0900"
		
			keep studentid A1 B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 B1a_l_4 A9 B1_b 
			
			replace studentid = subinstr(studentid, "_", "-", .)
			
			global c = 10
			global b = $c - 1
			
			gen id= _n
			egen cut$c = max(id)
			egen cut0 = min(id)
			gen idnum = (cut$c - cut0)/$c
				
			* split file in 10 parts for python
			forval i=1/$b{
				local j = `i'-1
				gen cut`i' = cut`j'+idnum
			}
			
			replace cut$c = cut$c + 1
			
			forval k=1/$c{
				preserve
					local j = `k' -1
					keep if id<cut`k' & id>=cut`j'
					keep studentid A1 B1a_m_1 B1a_m_2 B1a_m_3 B1a_m_4 B1a_l_1 B1a_l_2 B1a_l_3 B1a_l_4 A9 B1_b
					export delimited studentid A9 B1a* A1 B1_b using "$routes/ss_rt2cent_part`k'", replace //"mike_update_2804/data/csvs/ss_rt2cent_part`k'"
				restore
			}		
			

/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 1_3_cutoff_cleaning.do

Description: This do file cleans variable C8 - Which courses did you apply to in Delhi University?

called in 1_alldata_analysis_updated2.do
=========================================================================*/

	* add subject codes
		replace C8 =  regexr(C8,"pol science h|pol science|pol sci|political science|polscience|polsci|ba pol|political sceince|pol sc|political sceinse|poltical science","17,")
		replace C8 = regexr(C8,"history|hist|hisory","11,")
		replace C8 =  regexr(C8,"hindi|hinid h","10,")
		replace C8 =  regexr(C8,"english honers|english h|english|ba eng|enlish|englis|eng|eglinsh","8,")

		replace C8 =  regexr(C8,"economics|eco","7,")
		replace C8 = regexr(C8,"botany","5,")


		replace C8 = regexr(C8,"geography|geograpy|georgraphy|geo h|geoggraphy|geop|geo","9,")
		replace C8 = regexr(C8,"biochemistry|biochem|polymer science","4,")
		replace C8 = regexr(C8,"bsc industrial chemistry|industrial chemistry","15,")
		replace C8 = regexr(C8,"chemistry|chamestry|chem h|chem|cheminstry","6,")

		replace C8 = regexr(C8,"bcom prog|bcom p|commerce|commerc|bcommerce|bcom pass|b com pass|b com p|accountancy","3,")
		replace C8 = regexr(C8,"bcom honers|bcom h|b com h|bcom|b com","2,")


		replace C8 =  regexr(C8,"ba pass|ba program|ba prog|ba p|ba h|ba vocational|fremch|contemporary india|language course|ba vocal|punjabi|urdu|french|german|german language|language|ba \(vocational\)|arabic language|arabic|philosophy|franch|spanish|kanguagae|drawing|grman|punjabi h|italian|ba","1,")
		replace C8 =  regexr(C8,"bsc botany|botany|botanay","5,")
		replace C8 =  regexr(C8,"bsc zoology|zoology","19,")
		replace C8 =  regexr(C8,"microbiology|bsc microbiology|bsc biology(microbiology)|micro biology|micro- biology|mocro-biology|biology|bio|biomedical science|bio med|biological sciences|bio-medical sciences|bsc bio-medical|biomedical","12,")
		replace C8 = regexr(C8,"geology|physical science|phsical science","24,")
		replace C8 = regexr(C8,"journalism|journlism|jaurnlism|jarnalism|journalis h|journalsim|jourcom h|journalish|mass com|social media|media","21,")
		replace C8 = regexr(C8,"psychology|pschology|pschy|psycology|pshychology h|pyschology|psy h|psychlogy|phychology","25,")
		replace C8 = regexr(C8,"btech computer sceince|b tech computer science|computer science|computer sci|com sci|comp sc|bsc computer sci|computer|bsc cs|computar science|computr science|computrer|btech\(cs\)","27,")
		replace C8 = regexr(C8,"phy sci\(cs\)","14,")
		replace C8 = regexr(C8,"statistics h|statistics|statistic|stats|bsc h statistics|statis|statics","23,")

		replace C8 = regexr(C8,"electronic|instrumentation|instrument","29,")
		replace C8 = regexr(C8,"sociology|socilogy|sociolgy|socialogy|socialist","28,")
		replace C8 = regexr(C8,"bsc physical education|phy education|phy edu|bsw|anttro polosy|ahthropology|anthropology|food technology|pharmacy|bba|social work|biotechnology|bio tech|biotech|bms/bbe|bms|hrm|foodtech|business studies|beled|bjmc|social science|bel ed|bfa|bbs|bbe|social work|bfia|tourism|pharmacy|public science|office mgmt|all courses|beled|bachelor in fine arts|fine arts|agriculture|environmental studies|criminal forensic science|forensic science|public administration|bed|fashion designing|diet|law|informatics practice|space is too short to elborated 34 courses|bsc program|bachelor of management|bgm","26,")
		replace C8 = regexr(C8,"physics|phy","16,")

		replace C8 =  regexr(C8,"maths h|math h|mathematics|maths|math","20,")
		
	* introducing a new category for home science
		replace C8 = regexr(C8,"home science|home sci h|bsc h science|home scienece\(p\)|home sci|home sc|bsc\(home sc\)|hom sc|homescience\(bsc\)","30,")

	* for courses which did not have commas in between
		replace C8 = 	"11,25,17,8"	if studentid ==	"14_001"
		replace C8 = 	"11,17,8,21,1"	if studentid ==	"14_029"
		replace C8 = 	"2,7,21,8"	 	if studentid ==	"14_053"
		replace C8 = 	"2,7,21,8"	 	if studentid ==	"14_054"
		replace C8 = 	"11,7,28,1"	 	if studentid ==	"14_061"
		replace C8 = 	"17,28,9,11"	if studentid ==	"14_070"
		replace C8 = 	"7,21,6,20"	 	if studentid ==	"14_334"
		replace C8 = 	"8,21,11,3"	 	if studentid ==	"14_437"
		replace C8 = 	"8,2,28,17"	 	if studentid ==	"14_452"
		replace C8 = 	"8,25,28,16"	if studentid ==	"14_453"
		replace C8 = 	"1,30"	 		if studentid ==	"39_016"
		replace C8 = 	"17,11,28,25"	if studentid ==	"39_045"
		replace C8 = 	"8,17,25,11"	if studentid ==	"39_068"
		replace C8 = 	"17,28,11,8"	if studentid ==	"39_094"
		replace C8 = 	"11,17,25,8"	if studentid ==	"39_129"
		replace C8 = 	"3,21,8,2"	 	if studentid ==	"39_213"
		replace C8 = 	"8,17,25,1"	 	if studentid ==	"39_436"
		replace C8 = 	"8,7,26,20,2"	if studentid ==	"39_ph_21"
		replace C8 = 	"25,1,21,8"	 	if studentid ==	"39_ph_22"
		replace C8 = 	"12,6,19,12,4"	if studentid ==	"52_451"
		replace C8 = 	"8,1,21,23"	 	if studentid ==	"63_105"
		replace C8 = 	"3,2,11,10,7,1"	if studentid ==	"63_073"

	* remove the extra h (this stands for honors)
		replace C8 = subinstr(C8,"h","",.)

	* get rid of any left over letters/characters/commas
		forval i = 1/8{
			replace C8 = regexr(C8,"[a-z]+","")
			replace C8 = regexr(C8,"\(|\)","")
			replace C8 = regexr(C8,"/","")
			replace C8 = regexr(C8,"&|-","")
			//in the encoding I had placed a comma after every number - this command gets rid of every consecutive comma (if any)
			replace C8 = subinstr(C8,",,",",",.)
			replace C8 = subinstr(C8,",  ,",",",.)
			replace C8 = subinstr(C8,", ,",",",.)
			replace C8 = subinstr(C8,",,",",",.)
			replace C8 = subinstr(C8,",  ,",",",.)

		}

	* get rid of extra space (makes the next step easier)
		replace C8 = subinstr(C8," ","",.)

	* because of the encoding - a comma is placed after every number - this command gets rid of any comma at the end or beginning
		replace C8 = substr(C8,1,length(C8)-1) if substr(C8, -1,1)==","
		replace C8 = substr(C8,2,length(C8)) if substr(C8, 1,1)==","
		
	* there are some subjects that are repeated, need to delete the repititions
		gen C8_orig = C8
		egen C8_withchosenmajor = concat(C8 A2), p(",")
		drop C8
		rename C8_withchosenmajor C8
		split C8, p(",")
		destring C81 C82 C83 C84 C85 C86 C87 C88, replace
		drop C8
		reshape long C8, i(studentid) j(C8_id)
		duplicates tag studentid C8 if C8!=., gen(C8_dup)
		tab C8_dup
		
		bys studentid C8: gen C8_num = _n
		drop if C8_dup >= 1 & C8_num >= 2
		drop C8_num C8_dup C8_id
		sort studentid C8
		by studentid: gen C8_id = _n
		reshape wide C8, i(studentid) j(C8_id)
		
		preserve
			reshape long C8, i(studentid) j(C8_id)
			duplicates tag studentid C8 if C8!=., gen(C8_dup)
			assert C8_dup !=1
		restore

		tostring C81, gen(C8_string1)
		forval i=2/8{
			tostring C8`i', replace
			local j = `i' - 1
			egen C8_string`i' = concat(C8_string`j' C8`i') if C8`i'!="", p(,)
			drop C8_string`j'
		}
		
		replace C8_string8 = subinstr(C8_string8, ",.", "", .)
		
		drop C81 C82 C83 C84 C85 C86 C87 C88 C8_orig
		
		rename C8_string8 C8_cleaned
		
		replace C8_cleaned = "" if C8_cleaned == "."
		

		
		
		
		
		
		
		
		
		
		
	

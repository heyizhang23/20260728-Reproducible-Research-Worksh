* ============================================================================================ *
**#                                     Lexis Diagram
* Last Edit: 18 Dec 2024
* ============================================================================================ *

**# Refer: A Lexis Plot in Stata
* https://www.techtips.surveydesign.com.au/post/a-lexis-plot-in-stata

**# Example
* ssc install evhistplot

clear all
set obs 90
set seed 460386

generate patient_id = _n
label variable patient_id "Patient ID Number"

generate dob = runiformint(td(1jan1960),td(31dec1962)) in 1/30
replace  dob = runiformint(td(1jan1970),td(31dec1972)) in 31/60
replace  dob = runiformint(td(1jan1980),td(31dec1982)) in 61/90
label variable dob "Date of Birth"

generate dod = runiformint(td(1jan1985),td(31dec2020))
label variable dod "Date of Death"

generate record_date = runiformint(dob,dod)
label variable record_date "Date Drug Dispensed"

generate drug_type = runiformint(1,5)
label variable drug_type "Type of Drug Prescribed"

evhistplot record_date dod, id(patient_id) start(1jan1960) end(31dec2020) evtype(drug_type) birth(dob) nsub(35)

**# Syntax
evhistplot event_varlist [if] [in], ///
           id(varname) start(date_string) end(date_string) ///
		   [evtype(varname) birth(varname) nsub(integer 100) ///
		   agescale(real 365.25) scatter options]

**# sandbox


**# Syntax
evhistplot event_varlist [if] [in], ///
           id(varname) start(date_string) end(date_string) ///
		   [evtype(varname) birth(varname) nsub(integer 100) ///
		   agescale(real 365.25) scatter options]

/* End of dofile */
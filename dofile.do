******************************************
*0.Get the data 
******************************************
use http://www.stata-press.com/data/r18/iris, clear


******************************************
*1.Print the data
******************************************


list


******************************************
*2.Save the data
******************************************

save "C:\Users\fbizh\OneDrive - University College London\Desktop\irisdata.dta", replace


******************************************
*3.Filter the Setosa data
******************************************
tab iris
tab iris, nolabel

*Setosa == 1 

keep if iris == 1 


save "C:\Users\fbizh\OneDrive - University College London\Desktop\Setosa.dta", replace

******************************************
*4.Spilt the Iris data
******************************************

use http://www.stata-press.com/data/r18/iris, clear

splitsample, generate(svar, replace) split(0.7 0.3) show rseed(16)

frame put iris seplen sepwid petlen petwid if svar==1, into(training)
frame put iris seplen sepwid petlen petwid if svar==2, into(test)
frames dir


cd "C:\Users\rmjdshc\OneDrive - University College London\Iris_repo_stata\"

summarize seplen sepwid petlen
summarize seplen sepwid petlen

******************************************
*5. Frequency
******************************************
table iris

this is edit from Heyi

cd "C:\Users\fbizh\Documents\GitHub\20260728-Reproducible-Research-Worksh"
use "irisdata.dta", clear

** TEST123 123

** From player2 test 123123

** From player2 test456

Heyi command


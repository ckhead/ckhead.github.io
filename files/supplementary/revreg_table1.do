***rounding lx to 0.01 (i.e. <$5,000 -->0)
clear
cap clear matrix
set mem 1g
set matsize 1000
set more off
program drop _all 
macro drop _all
eststo clear
*
use col_regfile09.dta, clear
*LOG
global styr = "1948"
keep if year >= $styr 
*
*gen lx= ln(flow)
**rounding
gen lx= ln(round(flow,0.01))
gen ld=log(distw)
gen lNd = log(pop_d)
gen lNo = log(pop_o)
*
gen lyd =log(gdp_d/pop_d)
gen lyo =log(gdp_o/pop_o)
*
gen byte gatt_b= gatt_o*gatt_d
*LDV
egen dyad = group(iso_o iso_d)
tsset dyad year, yearly
* lags
gen lxL1 = L1.lx
tsset, clear

*
***********************************
*Get the col/indep variables ready*
***********************************
* indepdate is dyadic
*indepdate=. for dyads that were never in a colonial relationship and for ongoing colonies
gen yrsindep = year - indepdate
replace yrsindep = 0 if yrsindep == .
replace yrsindep = 0 if yrsindep <0
*
gen byte  col_a = indepdate == . & col_h==1
*This is a dummy for always colonies (MRT...)
*
gen yrsindepcap = yrsindep 
global cap = 60
replace yrsindepcap = $cap if yrsindepcap >= $cap
set type float
qui tab yrsindepcap, gen(indyrdum)
qui tab year, gen(yr)
*set type double
*
compress
rename comlang_off lang
*
rename comcur cu
rename col_cur col_c
rename col_hist col_h
*********************
*****RHS macros******
*macro drop _all
drop if flow==.
drop iso2_o iso2_d pop_o gdp_o gdpcap_o 

cap eststo clear
global cap1 = $cap + 1
global tvar = "rta  gatt_b cu indyrdum2-indyrdum$cap1"
global tfix = "ld contig lang comleg col_h col_a"
global RHS = "lNo lNd  lyo lyd $tfix $tvar"
*
forvalues x=1(1)$cap1{
local y = `x' - 1
if `x' == $cap1{
label var indyrdum`x' " indep. since `y'+ years"
}
else{
label var indyrdum`x' " indep. since `y' years"
}
}
*
save temp,replace
*
log using ../results\revreg_table1.log, text replace
* regression output
**************
*standard grav
global reg "reg lx $RHS yr3-yr59, robust cluster(dyad)"
cap erase ../figures/freefig_a.dta
statsby " $reg  "  _b _se, saving(../figures/freefig_a) noisily
*
eststo ols
predict lx_hat, xb
cor lx lx_hat
scalar r2_a = round(r(rho)^2,0.001)
di " R-squared "  r2_a
drop lx_hat
*
********
*dyad RE
global reg "xtreg lx $RHS yr3-yr59, robust i(dyad) cluster(dyad)  re"
cap erase ../figures/freefig_b.dta
statsby " $reg  "  _b _se, saving(../figures/freefig_b) noisily
*
eststo re
*
predict lx_hat, xbu
cor lx lx_hat
scalar r2_b = round(r(rho)^2,0.001)
di " R-squared "  r2_b
drop lx_hat
*

*standard grav - L1
global reg "reg lx lxL1 $RHS yr3-yr59, robust cluster(dyad)"
cap erase ../figures/freefig_c.dta
statsby " $reg  "  _b _se, saving(../figures/freefig_c) noisily
*
eststo olsL1

predict lx_hat, xb
cor lx lx_hat
scalar r2_c = round(r(rho)^2,0.001)
di " R-squared "  r2_c
drop lx_hat
*

********
*dyad FE 
global RHS = "lNo lNd  lyo lyd $tvar"
global reg "xtreg lx $RHS yr3-yr59, robust i(dyad) cluster(dyad)  fe"
cap erase ../figures/freefig_d.dta
statsby " $reg  "  _b _se, saving(../figures/freefig_d) noisily
*
eststo fe
*
predict lx_hat, xbu
cor lx lx_hat
scalar r2_d = round(r(rho)^2,0.001)
di " R-squared "  r2_d
drop lx_hat
*

***************
*tetrad FRA-GBR
* example of tetrad with lots of observations
use temp,clear
global tvar = "rta  gatt_b cu indyrdum2-indyrdum$cap1"
global reg "tetrad lx $tvar, k(FRA) ell(GBR)"
cap erase ../figures/freefig_e.dta
statsby " $reg  "  _b _se N=e(N) rmse=e(rmse), saving(../figures/freefig_e) noisily
*
eststo tetfragbr

*
log close
*
***create a column with bogus regressors
use temp,clear 
reg lx rta  gatt_b cu
eststo bogus
********Labelling:***************
label var lNo "ln Pop, origin"  
label var lNd  "ln Pop, dest"
label var lyo  "ln GDP/Pop, origin"
label var lyd  "ln GDP/Pop, dest"
label var  ld "ln Dist (avg)"
label var lang "Shared Language"
label var col_h "Colonial History"
label var col_a "Colony in 2006"
label var comleg "Shared Legal"
label var rta "RTA"
label var gatt_b "Both GATT"
label var contig "Shared Border"
label var cu "Shared Currency"
label var lxL1 "Lagged Exports"
global tfix = "ld contig lang comleg col_h col_a"
global RHS = "lNo lNd  lyo lyd $tfix"
set linesize 255
log using ../results\revreg_table1.txt, text replace
* one repeated column here which needs to be edited with tetrad30 results
esttab ols re olsL1 fe tetfragbr bogus, keep($RHS rta  gatt_b cu lxL1) b(%4.3f) se(%4.3f) r2 scalars(N rmse) starlevels({$^{c}$} 0.1 {$^{b}$} 0.05 {$^{a}$} 0.01)  tex  title() label
di "R-squared*   & "  r2_a " & " r2_b " & " r2_c " & " r2_d " &  n/a  &   n/a  \\"
esttab ols re olsL1 fe tetfragbr bogus, keep($RHS rta  gatt_b cu lxL1) compress r2 scalars(N rmse) starlevels(c 0.1 b 0.05 a 0.01)  b(%4.3f) se(%4.3f) 
log close

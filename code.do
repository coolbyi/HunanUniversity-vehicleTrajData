
use data.dta
global xlist  "pop road eco ind inc"
reghdfe uemis subsidy  $xlist, absorb(city year)  vce(robust)

reghdfe uemis subsidy  $xlist if year==2015, vce(robust)

reghdfe uemis subsidy  $xlist if year==2018, vce(robust)

reghdfe uemis subsidy  $xlist if year==2022, vce(robust)


use 2025data.dta
global xlist  "pop road eco ind inc"
reghdfe uemis subsidy  $xlist, vce(robust)

	
use data.dta
global xlist  "pop road eco ind inc"
reghdfe uemis subsidy  $xlist if yrd==1 , absorb(city year)  vce(robust)

reghdfe uemis subsidy  $xlist if yrd==1 & year==2015 , vce(robust)

reghdfe uemis subsidy  $xlist if yrd==1 & year==2018 , vce(robust)

reghdfe uemis subsidy  $xlist if yrd==1 & year==2022 , vce(robust)

reghdfe uemis subsidy  $xlist if west==1, absorb(city year)  vce(robust)

reghdfe uemis subsidy  $xlist if west==1 & year==2015, vce(robust)

reghdfe uemis subsidy   $xlist if west==1 & year==2018, vce(robust)

reghdfe uemis subsidy   $xlist if west==1 & year==2022, vce(robust)

reghdfe uemis did  $xlist, absorb(city year)  vce(robust)

reghdfe uemis did  $xlist if year==2015, vce(robust)

reghdfe uemis did $xlist if year==2018, vce(robust)

reghdfe uemis did  $xlist if year==2022, vce(robust)

 
ivreghdfe uemis  $xlist (subsidy= new) ,absorb(city year )vce(robust)  first


reghdfe puemis subsidy  $xlist, absorb(city year)  vce(robust)

reghdfe tuemis subsidy  $xlist,absorb( city year)  vce(robust)

reghdfe uemis  subsidy $xlist if municipality ==0, absorb(city year)  vce(robust)

mixed uemis subsidy $X i.year || city: subsidy, cov(unstr)

winsor2  uemis subsidy pop road eco ind inc, cuts(1 99) replace
reghdfe  uemis subsidy  $xlist, absorb(city year)  vce(robust)


reghdfe fuel subsidy  $xlist, absorb(city year)  vce(robust)

reghdfe uemis fuel subsidy  $xlist, absorb(city year)  vce(robust)


use data.dta
global xlist  "pop road eco ind inc"
summarize pub, meanonly
gen pub_c = pub - r(mean)
summarize inf, meanonly
gen inf_c = inf - r(mean)
summarize oil, meanonly
gen oil_c = oil - r(mean)
summarize subsidy, meanonly
gen subsidy_c = subsidy - r(mean)

reghdfe uemis c.subsidy_c##c.pub_c   $xlist ,absorb(city year) vce(robust)

reghdfe uemis c.subsidy_c##c.inf_c   $xlist ,absorb(city year) vce(robust)

reghdfe uemis c.subsidy_c##c.oil_c   $xlist ,absorb(city year) vce(robust)

reghdfe avgspeed c.subsidy_c##c.pub_c   $xlist ,absorb(city year) vce(robust)

reghdfe avgspeed c.subsidy_c##c.inf_c   $xlist ,absorb(city year) vce(robust)

reghdfe avgspeed  c.subsidy_c##c.oil_c   $xlist ,absorb(city year) vce(robust)


thresholdtest uemis subsidy pop road eco ind inc city year ,q(subsidy) 

thresholdtest uemis subsidy pop road eco ind inc city year, q(pub) 

thresholdtest uemis subsidy pop road eco ind inc city year, q(inf) 

thresholdtest uemis subsidy pop road eco ind inc city year, q(oil) 


thresholdtest avgspeed subsidy pop road eco ind inc city year , q(subsidy) 

thresholdtest avgspeed subsidy pop road eco ind inc city year , q(pub) 

thresholdtest avgspeed subsidy pop road eco ind inc city year , q(inf) 

thresholdtest avgspeed subsidy pop road eco ind inc city year , q(oil) 


set seed 24
foreach p in 50 60 70 80 90 100 {
    preserve
    sample `p'
    di "Sample: `p'%"
    thresholdreg uemis subsidy pop road eco ind inc city year, q(tsubsidy)
    restore
}

foreach p in 50 60 70 80 90 100 {
    preserve
    sample `p'
    di "Sample: `p'%"
    thresholdreg uemis subsidy pop road eco ind inc city year, q(tpub)
    restore
}

foreach p in 50 60 70 80 90 100 {
    preserve
    sample `p'
    di "Sample: `p'%"
    thresholdreg uemis subsidy pop road eco ind inc city year, q(tinf)
    restore
}

foreach p in 50 60 70 80 90 100 {
    preserve
    sample `p'
    di "Sample: `p'%"
    thresholdreg uemis subsidy pop road eco ind inc city year, q(toil)
    restore
}

foreach p in 50 60 70 80 90 100 {
    preserve
    sample `p'
    di "Sample: `p'%"
    thresholdreg avgspeed subsidy pop road eco ind inc city year, q(tpub)
    restore
}

foreach p in 50 60 70 80 90 100 {
    preserve
    sample `p'
    di "Sample: `p'%"
    thresholdreg avgspeed subsidy pop road eco ind inc city year, q(tinf)
    restore
}



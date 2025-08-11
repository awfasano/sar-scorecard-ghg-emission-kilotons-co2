

global data  "C:\Users\vgald\OneDrive\Desktop\SAR_DATA\3. Output"
global out   "C:\Users\vgald\OneDrive\Desktop\SAR_DATA\4. Indicators"



******* Emissions 


forvalues i = 2010(1)2022 {
import delimited "$data\GHG\emissions_by_admin0_aggregated_`i'.csv", case(preserve) clear
tempfile  L0_ghg_`i'
save  "`L0_ghg_`i''"
}

use  `L0_ghg_2010' ,clear
forvalues i = 2011(1)2022 {
append using  `L0_ghg_`i''
}

save "$data\GHG\ghg_by_admin0_aggregated.dta" , replace



use  "$data\GHG\ghg_by_admin0_aggregated.dta",  clear
gsort -Disputed  L0_NAME  year
drop   wb_status
gen  variable="total_emission_kt"
gen var_label = "GHG emissions (kilotons CO2)"
rename  total_emission_kt   value 
order   geo_level year sovereign Disputed L0_CODE L0_NAME variable var_label value
tempfile  ghg0
save  "`ghg0'"




forvalues i = 2010(1)2022 {
import delimited "$data\GHG\emissions_by_admin1_aggregated_`i'.csv", case(preserve) clear
tempfile  L1_ghg_`i'
save  "`L1_ghg_`i''"
}

use  `L1_ghg_2010' ,clear
forvalues i = 2011(1)2022 {
append using  `L1_ghg_`i''
}

save "$data\GHG\ghg_by_admin1_aggregated.dta" , replace



use  "$data\GHG\ghg_by_admin1_aggregated.dta",  clear
gsort -Disputed  L0_NAME  L1_NAME  year
drop   wb_status
gen  variable="total_emission_kt"
gen var_label = "GHG emissions (kilotons CO2)"
rename  total_emission_kt   value 
order   geo_level year sovereign Disputed L0_CODE L0_NAME  L1_CODE L1_NAME variable var_label value
tempfile  ghg1
save  "`ghg1'"


forvalues i = 2010(1)2022 {
import delimited "$data\GHG\emissions_by_admin2_aggregated_`i'.csv", case(preserve) clear
tempfile  L2_ghg_`i'
save  "`L2_ghg_`i''"
}

use  `L2_ghg_2010' ,clear
forvalues i = 2011(1)2022 {
append using  `L2_ghg_`i''
}

save "$data\GHG\ghg_by_admin2_aggregated.dta" , replace



use  "$data\GHG\ghg_by_admin2_aggregated.dta",  clear
gsort -Disputed  L0_NAME  L1_NAME  L2_NAME year
drop   wb_status
gen  variable="total_emission_kt"
gen var_label = "GHG emissions (kilotons CO2)"
rename  total_emission_kt   value 
order   geo_level year sovereign Disputed L0_CODE L0_NAME  L1_CODE L1_NAME  L2_CODE L2_NAME variable var_label value
tempfile  ghg2
save  "`ghg2'"





use `ghg0'  , clear
append using  `ghg1'
append using  `ghg2'

order  geo_level year  sovereign Disputed L0_CODE L0_NAME L1_CODE L1_NAME L2_CODE L2_NAME variable var_label value

export delimited using "$out\GHG_spatial_Indicators_Levels_0_1_2.csv", replace









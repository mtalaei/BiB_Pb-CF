*===========================================================================
* Project: 		Toxic Metals & SES - BiB
* Purpose: 		Data management 
* Input files: 	data\master_intact.dta
* Output files: data\master.dta
* Start: 		06 Feb 2025
* Update: 		11 May 2026		 
*===========================================================================

/*
Note: 
global model_11 "$model_6 est_wgt gestational_age_d"  //fetal weight and time at measurement (wk)//
global model_12 "$model_6 birth_weight gestational_age_d" */


*====Working directory.
/*Tra*/ 	cd "C:\Users\qp252519\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data"
/*hmy431*/ 	cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data"


*====Dataset
use "master.dta", clear

**#========TM datasets
use "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\toxic_metals_samples_linked.dta"
drop if ( BiBPersonID =="")      // one row without BiBPersonID and PregnancyID // 
drop if AgeYearsAtCollection==-1807
drop if Pb==. // two participants dropped without Pb measurements. cause Pb is a lot more variable due to random contamination, so assigning LOQ values to missing data is a bit more problematic //
drop if PregnancyID =="" & AgeYearsAtCollection==0 // there are two duplicates (4 rows) for cord blood (two persons). there is one cord blood without pregnancy ID in each pair// two rows deleted.

gen sample_type= AgeYearsAtCollection 
recode sample_type 0=0 7/12=1 15/45=2
label define type_of_sample 0 "cord_blood" 1 "child_blood" 2 "maternal_blood"
label values sample_type type_of_sample
numlabel , add
tab sample_type
tab sample_type , miss
   
recode As .=0.0004      // we used lower limit of LOQ (limit of quantification) that is 0.0004μg/L for As, and 0.0005μg/L for Cd//
recode Cd .=0.0005

*/ Creating three separate TM datasets
*/ child blood dataset
use "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\toxic_metals_samples_linked - Copy.dta"
sort AgeYearsAtCollection
drop if AgeYearsAtCollection<7 | AgeYearsAtCollection>12
rename As As_c_b2
rename Pb Pb_c_b2
rename Cd Cd_c_b2
rename BiBPersonID BiBChildID
rename AgeYearsAtCollection age_c_b
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\TM_child.blood.dta"    
*/ cord blood dataset
use "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\toxic_metals_samples_linked.dta" 
sort AgeYearsAtCollection
keep if AgeYearsAtCollection==0
rename As As_c_c2
rename Pb Pb_c_c2
rename Cd Cd_c_c2
rename BiBPersonID BiBChildID
rename AgeYearsAtCollection age_c_c
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\TM_child.cord.dta"        
*/ mother blood dataset
use "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\toxic_metals_samples_linked.dta" 
sort AgeYearsAtCollection
keep if AgeYearsAtCollection>12
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\TM_mothers.dta"
rename As As_m_b2
label variable As_m_b2 "Arsenic, Maternal Blood (μg/L)"
rename Pb Pb_m_b2
label variable Pb_m_b2 "Lead, Maternal Blood (μg/L)"
rename Cd Cd_m_b2
label variable Cd_m_b2 "Cadmium, Maternal Blood (μg/L)"
rename BiBPersonID BiBMotherID
rename AgeYearsAtCollection age_m_b
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\TM_mother.blood.dta"
                       


**#========Indicators (under scrutiny)	
**#====Sample indicators

//child blood //
codebook has_gu_stored_blood
recode has_gu_stored_blood .=0
ren has_gu_stored_blood child_blood
ren age_gu_stored_blood age_child_bld
la var child_blood "Child at GU blood sample"

//cord blood//
recode cord_blood .=0
label define Cord_blood_sample 0 "No" 1 "Yes"
label values cord_blood Cord_blood_sample
codebook cord_blood
la var cord_blood "Cord blood sample"

// mother blood //
destring BiBPregNumber, replace
codebook SampleType
drop if SampleType!=4
duplicates r BiBPersonID
ren BiBPersonID BiBMotherID
ren age_years age_MotherBld_y
ren age_months age_MotherBld_m
ren SampleType mother_blood
tab mother_blood
recode mother_blood 4=1
label define SampleType 1 "Yes", replace
codebook mother_blood
la var mother_blood "Mother blood sample"
codebook mother_blood
recode mother_blood .=0
label define motherblood 0 "No" 1 "Yes", replace
label values mother_blood motherblood
la var age_MotherBld_y "Mother age at blood sample,y"
la var age_MotherBld_m "Mother age at blood sample,m"

// mother urine//
destring BiBPregNumber, replace
codebook SampleType
drop if SampleType!=8
duplicates r BiBPersonID
ren BiBPersonID BiBMotherID
ren age_years age_MotherUrn_y
ren age_months age_MotherUrn_m
ren SampleType mother_urine
tab mother_urine
recode mother_urine 8=1
label define SampleType 1 "Yes", replace
codebook mother_urine
la var mother_urine "Mother urine sample"
codebook mother_urine
recode mother_urine .=0
label define motherurine 0 "No" 1 "Yes", replace
label values mother_urine motherurine
la var age_MotherUrn_y "Mother age at urine sample,y"
la var age_MotherUrn_m "Mother age at urine sample,m"

gen indicator_all_blood =indicator_all
la var indicator_all_blood "TM BLOOD samples without multiple preg"
egen float indicator_ALL4sample = rowtotal(indicator_all_blood indicator_urine)
recode indicator_ALL4sample 2=1
la var indicator_ALL4sample "All four samples without multiple preg"


la var indicator_urine "indicator of mother urine samples"
//original label: without multiple pregnancy				   
la var indicator_m_b "indicator of mother blood samples"
//original label: without multiple pregnancy: +, 26-28 gestational weeks


**#====Kidney outcome
gen id_kidney=0 
replace id_kidney=1 if (id_ap_diam==1|id_tv_diam==1|id_kcir==1|id_klen==1|id_vefw==1|id_kvol==1) & eclbrthocm==1
tab id_kidney


**#====Analysis indicator
*=====Follow-up and selection status
*Exploring
count if !missing(bdr_summary_percent) | !missing(fdr_summary_percent) ///
| !missing(corsi_summary_percent) 									// At least 1 WM: 6,110
count if missing(CF_composite) & (!missing(bdr_summary_percent) | /// 
!missing(fdr_summary_percent) | !missing(corsi_summary_percent))	// Incomplete WM: 214
tab indicator_all indicator_m_b										// 3099 867
count if indicator_m_b==1 & (!missing(bdr_summary_percent) | /// 
!missing(fdr_summary_percent) | !missing(corsi_summary_percent))	// 2,502
count if indicator_m_b==1 & !missing(CF_composite)					// 2,481
count if indicator_m_b==0 & (!missing(bdr_summary_percent) | /// 
!missing(fdr_summary_percent) | !missing(corsi_summary_percent))	// 3,608
*Generating
gen FoSel_MoB_WM=2 if indicator_m_b==1 & (!missing(bdr_summary_percent) | /// 
!missing(fdr_summary_percent) | !missing(corsi_summary_percent))
recode FoSel_MoB_WM .=1 if indicator_m_b==0 & (!missing(bdr_summary_percent) | /// 
!missing(fdr_summary_percent) | !missing(corsi_summary_percent))
recode FoSel_MoB_WM .=0 if missing(bdr_summary_percent) & ///
missing(fdr_summary_percent) & missing(corsi_summary_percent)
la var FoSel_MoB_WM "Follow-up and selection status: MoB & WM"
la def fosel 0"Lost to follow-up" 1"Not selected" 2"Included"
la val FoSel_MoB_WM fosel
tab FoSel_MoB_WM, mis



**#========TM Mother blood
*=====Pb
*Quintile Pb Mother            
egen float Pb_m_b2_q5 = cut(Pb_m_b2) if indicator_m_b==1, group(5) icode                         
tabstat Pb_m_b2 if indicator_m_b==1, st(median min max) by(Pb_m_b2_q5) format(%9.2f)
label define Pb_m_b2quin 0 "1.33-7.24" 1 "7.24-9.46" 2 "9.47-12.2" 3 "12.2-16.8" 4 "16.8-115", replace
label values Pb_m_b2_q5 Pb_m_b2quin
la var Pb_m_b2_q5 "Quintiles of maternal blood lead concentrations (µg/L)"
recode Pb_m_b2_q5 0=6.01 1=8.39 2=10.8 3=14.1 4=23, gen(Pb_m_b2_q5m)
label var Pb_m_b2_q5m "Median Q5 maternal blood Pb"
tab Pb_m_b2_q5 Pb_m_b2_q5m
*Quartiles Pb Mother            
egen float Pb_m_b2_q4 = cut(Pb_m_b2) if indicator_m_b==1, group(4) icode                         
tabstat Pb_m_b2 if indicator_m_b==1, st(median min max) by(Pb_m_b2_q4) format(%9.2f)
label define Pb_m_b2quar 0 "1.33-7.85" 1 "7.85-10.76" 2 "10.76-15.28" 3 "15.29-115.17", replace
label values Pb_m_b2_q4 Pb_m_b2quar
la var Pb_m_b2_q4 "Quartiles of maternal blood lead concentrations (µg/L)"
recode Pb_m_b2_q4 0=6.42 1=9.17 2=12.65 3=20.75, gen(Pb_m_b2_q4m)
label var Pb_m_b2_q4m "Median Q4 maternal blood Pb"
tab Pb_m_b2_q4 Pb_m_b2_q4m
*Categories of Pb Mother (6 groups)
gen Pb_m_b2_g6=Pb_m_b2_q5
recode Pb_m_b2_g6 4=5 if Pb_m_b2>23
tabstat Pb_m_b2 if indicator_m_b==1, st(median min max) by(Pb_m_b2_g6) format(%9.2f)
label define Pb_m_b2_g6 0 "1.33-7.24" 1 "7.24-9.46" 2 "9.47-12.2" 3 "12.2-16.8" 4 "16.8-22.96" 5 "23.01-115.17", replace
label values Pb_m_b2_g6 Pb_m_b2_g6
la var Pb_m_b2_g6 "Cat of maternal blood lead concentrations (µg/L)"
recode Pb_m_b2_g6 0=6.01 1=8.39 2=10.76 3=14.1 4=19.01 5=30.07, gen(Pb_m_b2_g6m)
label var Pb_m_b2_g6m "Median cat6 maternal blood Pb"
tab Pb_m_b2_g6 Pb_m_b2_g6m
*Pb>50 μg/L
gen Pbcat_m_b2= Pb_m_b2
recode Pbcat_m_b2 min/49.9999=0 50/max=1
label define Pbcatmb_strata2 0 "<50μg/L" 1 ">=50μg/L"
label values Pbcat_m_b2 Pbcatmb_strata2
ci proportions Pbcat_m_b2 if indicator_m_b ==1, exact   // 95% CI //
*Pb>35 μg/L
recode Pb_m_b2 min/34.99=0 35/max=1, gen(Pb_m_b2_b35)
tabstat Pb_m_b2, st(n min max) by(Pb_m_b2_b35) format(%9.2f)
la var Pb_m_b2_b35 "Lead ≥35 μg/L, maternal blood"
la def Pb35 0 "<35 μg/L" 1 "≥35 μg/L"
la val Pb_m_b2_b35 Pb35
*log-transformed
gen lPb_m_b2 = log(Pb_m_b2) if indicator_m_b==1
label variable lPb_m_b2 "ln Lead (μg/L), Maternal Blood"
         
*=====Cd
*Quintile Cd Mother            
egen float Cd_m_b2_q5 = cut(Cd_m_b2) if indicator_m_b==1, group(5) icode                         
tabstat Cd_m_b2 if indicator_m_b==1, st(median min max) by(Cd_m_b2_q5) format(%9.2f)
label define Cd_m_b2quin 0 "0.00-0.12" 1 "0.12-0.19" 2 "0.19-0.27" 3 "0.27-0.45" 4 "0.45-17.4", replace
label values Cd_m_b2_q5 Cd_m_b2quin
la var Cd_m_b2_q5 "Quintiles of maternal blood cadmium concentrations (µg/L)"
recode Cd_m_b2_q5 0=0.09 1=0.15 2=0.22 3=0.34 4=0.77, gen(Cd_m_b2_q5m)
label var Cd_m_b2_q5m "Median Q5 maternal blood Cd"
tab Cd_m_b2_q5 Cd_m_b2_q5m
*Quartiles Cd Mother            
egen float Cd_m_b2_q4 = cut(Cd_m_b2) if indicator_m_b==1, group(4) icode                         
tabstat Cd_m_b2 if indicator_m_b==1, st(median min max) by(Cd_m_b2_q4) format(%9.2f)
label define Cd_m_b2quar 0 "0.00-0.14" 1 "0.14-0.22" 2 "0.22-0.40" 3 "0.40-17.37", replace
label values Cd_m_b2_q4 Cd_m_b2quar
la var Cd_m_b2_q4 "Quartiles of maternal blood cadmium concentrations (µg/L)"
recode Cd_m_b2_q4 0=0.10 1=0.18 2=0.29 3=0.65, gen(Cd_m_b2_q4m)
label var Cd_m_b2_q4m "Median Q4 maternal blood Cd"
tab Cd_m_b2_q4 Cd_m_b2_q4m
*Categories of Cd Mother (6 groups)
gen Cd_m_b2_g6=Cd_m_b2_q5
recode Cd_m_b2_g6 4=5 if Cd_m_b2>.7714882
tabstat Cd_m_b2 if indicator_m_b==1, st(median min max) by( Cd_m_b2_g6 ) format(%9.2f)
label define Cd_m_b2_g6 0 "0.00-0.12" 1 "0.12-0.19" 2 "0.19-0.27" 3 "0.27-0.45" 4 "0.45-0.77" 5 "0.77-17.37", replace
label values Cd_m_b2_g6 Cd_m_b2_g6 
la var Cd_m_b2_g6 "Cat of maternal blood cadmium concentrations (µg/L)"
recode Cd_m_b2_g6 0=0.09 1=0.15 2=0.22 3=0.34 4=0.57 5=1.24, gen(Cd_m_b2_g6m)
label var Cd_m_b2_g6m "Median cat6 maternal blood Cd"
tab Cd_m_b2_g6 Cd_m_b2_g6m
*log-transformed
gen lCd_m_b2 = log(Cd_m_b2) if indicator_m_b==1
label variable lCd_m_b2 "ln Cadmium (μg/L), Maternal Blood"

*=====As
*Quintile As Mother            
egen float As_m_b2_q5 = cut(As_m_b2) if indicator_m_b==1, group(5) icode                         
tabstat As_m_b2 if indicator_m_b==1, st(median min max) by(As_m_b2_q5) format(%9.2f)
label define As_m_b2quin 0 " 0.02-0.27" 1 "0.27-0.56" 2 "0.57-0.99" 3 "0.99-1.96" 4 "1.97-22.9", replace
label values As_m_b2_q5 As_m_b2quin
la var As_m_b2_q5 "Quintiles of maternal blood arsenic concentrations (µg/L)"
recode As_m_b2_q5 0=0.16 1=0.39 2=0.75 3=1.38  4=3.07, gen(As_m_b2_q5m)
label var As_m_b2_q5m "Median Q5 maternal blood As"
tab As_m_b2_q5 As_m_b2_q5m
*Quartiles As Mother            
egen float As_m_b2_q4 = cut(As_m_b2) if indicator_m_b==1, group(4) icode                         
tabstat As_m_b2 if indicator_m_b==1, st(median min max) by(As_m_b2_q4) format(%9.2f)
label define As_m_b2quar 0 "0.02-0.33" 1 "0.33-0.75" 2 "0.75-1.65" 3 "0.99-1.96", replace
label values As_m_b2_q4 As_m_b2quar
la var As_m_b2_q4 "Quartiles of maternal blood arsenic concentrations (µg/L)"
recode As_m_b2_q4 0=0.19 1=0.52 2=1.09 3=2.70, gen(As_m_b2_q4m)
label var As_m_b2_q4m "Median Q4 maternal blood As"
tab As_m_b2_q4 As_m_b2_q4m
*Categories of As Mother (6 groups)
gen As_m_b2_g6=As_m_b2_q5
recode As_m_b2_g6 4=5 if As_m_b2>3.067163
tabstat As_m_b2 if indicator_m_b==1, st(median min max) by( As_m_b2_g6 ) format(%9.2f)
label define As_m_b2_g6 0 "0.02-0.27" 1 "0.27-0.56" 2 "0.57-0.99" 3 "0.99-1.96" 4 "1.97-3.07" 5 "3.07-22.92", replace
label values As_m_b2_g6 As_m_b2_g6
la var As_m_b2_g6 "Cat of maternal blood arsenic concentrations (µg/L)"
recode As_m_b2_g6 0=0.16 1=0.39 2=0.75 3=1.38 4=2.42 5=4.48, gen(As_m_b2_g6m)
label var As_m_b2_g6m "Median cat6 maternal blood As"
tab As_m_b2_g6 As_m_b2_g6m
*log-transformed
gen lAs_m_b2 = log(As_m_b2) if indicator_m_b==1
label variable lAs_m_b2 "ln Arsenic (μg/L), Maternal Blood"


**#========TM Cord blood
label variable Pb_c_c2 "Lead, Cord Blood (μg/L)"
label variable Cd_c_c2 "Cadmium, Cord Blood (μg/L)"
label variable As_c_c2 "Arsenic, Cord Blood (μg/L)"
label variable lPb_c_c2 "ln Lead (μg/L), Cord Blood"
label variable lCd_c_c2 "ln Cadmium (μg/L), Cord Blood"
label variable lAs_c_c2 "ln Arsenic (μg/L), Cord Blood"
*=====Pb
*Quintile Pb Cord             
egen float Pb_c_c2_q5 = cut(Pb_c_c2) if indicator_c_c==1, group(5) icode                         
tabstat Pb_c_c2 if indicator_c_c==1, st(median min max) by(Pb_c_c2_q5) format(%9.2f)
label define Pb_c_c2quin 0 "0.93-6.21" 1 "6.22-8.04" 2 "8.05-10.3" 3 "10.3-14.6" 4 "14.6-85.3", replace
label values Pb_c_c2_q5 Pb_c_c2quin
la var Pb_c_c2_q5 "Quintiles of cord blood lead concentrations (µg/L)"
recode Pb_c_c2_q5 0=5.07 1=7.16 2=9.13 3=12 4=19.2, gen(Pb_c_c2_q5m)
label var Pb_c_c2_q5m "Median Q5 cord Pb"
tab Pb_c_c2_q5 Pb_c_c2_q5m
*Quartiles Pb Cord             
egen float Pb_c_c2_q4 = cut(Pb_c_c2) if indicator_c_c==1, group(4) icode                         
tabstat Pb_c_c2 if indicator_c_c==1, st(median min max) by(Pb_c_c2_q4) format(%9.2f)
label define Pb_c_c2quar 0 "0.93-6.67" 1 "6.67-9.13" 2 "9.13-13.05" 3 "13.06-85.31", replace
label values Pb_c_c2_q4 Pb_c_c2quar
la var Pb_c_c2_q4 "Quartiles of cord blood lead concentrations (µg/L)"
recode Pb_c_c2_q4 0=5.40 1=7.82 2=10.64 3=17.76, gen(Pb_c_c2_q4m)
label var Pb_c_c2_q4m "Median Q4 cord Pb"
tab Pb_c_c2_q4 Pb_c_c2_q4m
*Categories of Pb Cord (6 groups)
gen Pb_c_c2_g6=Pb_c_c2_q5
recode Pb_c_c2_g6 4=5 if Pb_c_c2>19.15
tabstat Pb_c_c2 if indicator_c_c==1, st(median min max) by(Pb_c_c2_g6) format(%9.2f)
label define Pb_c_c2_g6 0 "0.93-6.21" 1 "6.22-8.04" 2 "8.05-10.33" 3 "10.34-14.57" 4 "14.57-19.15" 5 "19.16-85.31", replace
label values Pb_c_c2_g6 Pb_c_c2_g6
la var Pb_c_c2_g6 "Cat of cord blood lead concentrations (µg/L)"
recode Pb_c_c2_g6 0=5.07 1=7.16 2=9.13 3=11.98 4=16.4 5=24.6, gen(Pb_c_c2_g6m)
lab var Pb_c_c2_g6m "Median cat6 cord blood Pb"
tab Pb_c_c2_g6 Pb_c_c2_g6m
*Pb>50 μg/L
gen Pbcat_c_c2= Pb_c_c2
recode Pbcat_c_c2 min/49.9999=0 50/max=1
label define Pbcatcc_strata2 0 "<50μg/L" 1 ">=50μg/L"
label values Pbcat_c_c2 Pbcatcc_strata2
ci proportions Pbcat_c_c2 if indicator_c_c ==1, exact
*Pb>35 μg/L
recode Pb_c_c2 min/34.99=0 35/max=1, gen(Pb_c_c2_b35)
la var Pb_c_c2_b35 "Lead ≥35 μg/L, Cord Blood"
tabstat Pb_c_c2, st(n min max) by(Pb_c_c2_b35) format(%9.2f)
la val Pb_c_c2_b35 Pb35
*log-transformed
gen lPb_c_c2 = log(Pb_c_c2) if indicator_c_c==1

*=====Cd
*Quintile Cd Cord             
egen float Cd_c_c2_q5 = cut( var3152 ) if indicator_c_c==1, group(4) icode
recode Cd_c_c2_q5 0=1 1=2 2=3 3=4
recode Cd_c_c2_q5 .=0 if indicator_c_c ==1
tabstat Cd_c_c2 if indicator_c_c==1, st(median min max) by(Cd_c_c2_q5) format(%9.2f)
label define Cd_c_c2quin 0 "0.0005-0.0005" 1 "0.0009-0.0078" 2 "0.0078-0.0154" 3 "0.0154-0.0315" 4 "0.0315-1.8697", replace
label values Cd_c_c2_q5 Cd_c_c2quin
la var Cd_c_c2_q5 "Categories of cord blood cadmium concentrations (µg/L)"
recode Cd_c_c2_q5 0=0.0005 1=0.0045 2=0.0111 3=0.0217 4=0.0461, gen(Cd_c_c2_q5m)
label var Cd_c_c2_q5m "Median categories cord Cd"
tab Cd_c_c2_q5 Cd_c_c2_q5m
*Quartiles Cd Cord             
egen float Cd_c_c2_q4 = cut( var3152 ) if indicator_c_c==1, group(3) icode
recode Cd_c_c2_q4 0=1 1=2 2=3
recode Cd_c_c2_q4 .=0 if indicator_c_c ==1
tabstat Cd_c_c2 if indicator_c_c==1, st(median min max) by(Cd_c_c2_q4) format(%9.4f)
label define Cd_c_c2quar 0 "0.0005-0.0005" 1 "0.0009-0.0102" 2 "0.0103-0.0243" 3 "0.0244-1.8698", replace
label values Cd_c_c2_q4 Cd_c_c2quar
la var Cd_c_c2_q4 "Categories of cord blood cadmium concentrations (µg/L)"
recode Cd_c_c2_q4 0=0.0005 1=0.0054 2=0.0154 3=0.0406, gen(Cd_c_c2_q4m)
label var Cd_c_c2_q4m "Median categories cord Cd"
tab Cd_c_c2_q4 Cd_c_c2_q4m
*log-transformed
gen lCd_c_c2 = log(Cd_c_c2) if indicator_c_c==1

*=====As
*Quintile As Cord             
egen float As_c_c2_q5 = cut(As_c_c2) if indicator_c_c==1, group(5) icode                         
tabstat As_c_c2 if indicator_c_c==1, st(median min max) by(As_c_c2_q5) format(%9.2f)
label define As_c_c2quin 0 "0.01-0.27" 1 " 0.27-0.61" 2 "0.61-1.25" 3 "1.26-2.67" 4 "2.67-30.2", replace
label values As_c_c2_q5 As_c_c2quin
la var As_c_c2_q5 "Quintiles of cord blood arsenic concentrations (µg/L)"
recode As_c_c2_q5 0=0.16 1=0.41 2=0.86 3=1.81 4=4.65, gen(As_c_c2_q5m)
label var As_c_c2_q5m "Median Q5 cord As"
tab As_c_c2_q5 As_c_c2_q5m
*Quartiles As Cord             
egen float As_c_c2_q4 = cut(As_c_c2) if indicator_c_c==1, group(4) icode                         
tabstat As_c_c2 if indicator_c_c==1, st(median min max) by(As_c_c2_q4) format(%9.2f)
label define As_c_c2quar 0 "0.01-0.33" 1 "0.33-0.86" 2 "0.86-2.17" 3 "2.18-30.20", replace
label values As_c_c2_q4 As_c_c2quar
la var As_c_c2_q4 "Quartiles of cord blood arsenic concentrations (µg/L)"
recode As_c_c2_q4 0=0.19 1=0.55 2=1.37 3=4.02, gen(As_c_c2_q4m)
label var As_c_c2_q4m "Median Q4 cord As"
tab As_c_c2_q4 As_c_c2_q4m
*Categories of As Cord (6 groups)
gen As_c_c2_g6=As_c_c2_q5
recode As_c_c2_g6 4=5 if As_c_c2>4.647859
tabstat As_c_c2 if indicator_c_c==1, st(median min max) by( As_c_c2_g6 ) format(%9.2f)
label define As_c_c2_g6 0 "0.01-0.27" 1 "0.27-0.61" 2 "0.61-1.25" 3 "1.26-2.67" 4 "2.67-4.65" 5 "4.66-30.20", replace
label values As_c_c2_g6 As_c_c2_g6
la var As_c_c2_g6 "Cat of cord blood arsenic concentrations (µg/L)"
recode As_c_c2_g6 0=0.16 1=0.41 2=0.86 3=1.81 4=3.51 5=6.54, gen(As_c_c2_g6m)
lab var As_c_c2_g6m "Median cat6 cord blood As"
tab As_c_c2_g6 As_c_c2_g6m
*log-transformed
gen lAs_c_c2 = log(As_c_c2) if indicator_c_c==1


**#========TM Child blood

gen As_c_b2= As_c_b*10                                    /// change the scale ///
label variable As_c_b2 "Arsenic (μg/L)"
gen Cd_c_b2= Cd_c_b*10
label variable Cd_c_b2 "Cadmium (μg/L)"
gen Pb_c_b2= Pb_c_b*10
label variable Pb_c_b2 "Lead (μg/L)"
gen As_c_c2= As_c_c*10
label variable As_c_c2 "Arsenic (μg/L)"
gen Cd_c_c2= Cd_c_c*10
label variable Cd_c_c2 "Cadmium (μg/L)"
gen Pb_c_c2= Pb_c_c*10
label variable Pb_c_c2 "Lead (μg/L)"
gen As_m_b2= As_m_b*10
label variable As_m_b2 "Arsenic (μg/L)"
gen Cd_m_b2= Cd_m_b*10
label variable Cd_m_b2 "Cadmium (μg/L)"
gen Pb_m_b2= Pb_m_b*10
label variable Pb_m_b2 "Lead (μg/L)"

label variable Pb_c_b2 "Lead, Child Blood (μg/L)"
label variable Cd_c_b2 "Cadmium, Child Blood (μg/L)"
label variable As_c_b2 "Arsenic, Child Blood (μg/L)"
label variable lPb_c_b2 "ln Lead (μg/L), Child Blood"
label variable lCd_c_b2 "ln Cadmium (μg/L), Child Blood"
label variable lAs_c_b2 "ln Arsenic (μg/L), Child Blood"
*=====Pb
*Quintile Pb Child             
egen float Pb_c_b2_q5 = cut(Pb_c_b2) if indicator_c_b==1, group(5) icode                         
tabstat Pb_c_b2 if indicator_c_b==1, st(median min max) by(Pb_c_b2_q5) format(%9.2f)
label define Pb_c_b2quin 0 "1.79-6.14" 1 "6.14-7.89" 2 "7.90-9.86" 3 "9.86-12.8" 4 "12.8-208", replace
label values Pb_c_b2_q5 Pb_c_b2quin
la var Pb_c_b2_q5 "Quintiles of child blood lead concentrations (µg/L)"
recode Pb_c_b2_q5 0=5.25 1=7.10 2=8.81 3=11.1 4=16.3, gen(Pb_c_b2_q5m)
label var Pb_c_b2_q5m "Median Q5 child Pb"
tab Pb_c_b2_q5 Pb_c_b2_q5m
*Quartile Pb Child             
egen float Pb_c_b2_q4 = cut(Pb_c_b2) if indicator_c_b==1, group(4) icode                         
tabstat Pb_c_b2 if indicator_c_b==1, st(median min max) by(Pb_c_b2_q4) format(%9.2f)
label define Pb_c_b2quar 0 "1.79-6.56" 1 "6.57-8.81" 2 " 8.82-12.06" 3 "12.06-208.55", replace
label values Pb_c_b2_q4 Pb_c_b2quar
la var Pb_c_b2_q4 "Quartiles of child blood lead concentrations (µg/L)"
recode Pb_c_b2_q4 0=5.45 1=7.71 2=10.21 3=15.34, gen(Pb_c_b2_q4m)
label var Pb_c_b2_q4m "Median Q4 child Pb"
tab Pb_c_b2_q4 Pb_c_b2_q4m
*Pb>50 μg/L 
gen Pbcat_c_b2= Pb_c_b2
recode Pbcat_c_b2 min/49.9999=0 50/max=1
label define Pbcatcb_strata2 0 "<50μg/L" 1 ">=50μg/L"
label values Pbcat_c_b2 Pbcatcb_strata2
ci proportions Pbcat_c_b2 if indicator_c_b ==1, exact
*Pb>35 μg/L
recode Pb_c_b2 min/34.99=0 35/max=1, gen(Pb_c_b2_b35)
la var Pb_c_b2_b35 "Lead ≥35 μg/L, Child Blood"
tabstat Pb_c_b2, st(n min max) by(Pb_c_b2_b35) format(%9.2f)
la val Pb_c_b2_b35 Pb35
*log-transformed
gen lPb_c_b2 = log(Pb_c_b2) if indicator_c_b==1

*=====Cd
*Quintile Cd Child             
egen float Cd_c_b2_q5 = cut(Cd_c_b2) if indicator_c_b==1, group(5) icode                         
tabstat Cd_c_b2 if indicator_c_b==1, st(median min max) by(Cd_c_b2_q5) format(%9.2f)
label define Cd_c_b2quin 0 "0.00-0.04" 1 " 0.04-0.07" 2 "0.07-0.09" 3 "0.09-0.13" 4 "0.13-3.67", replace
label values Cd_c_b2_q5 Cd_c_b2quin
la var Cd_c_b2_q5 "Quintiles of child blood cadmium concentrations (µg/L)"
recode Cd_c_b2_q5 0=0.02 1=0.05 2=0.08 3=0.11 4=0.17, gen(Cd_c_b2_q5m)
label var Cd_c_b2_q5m "Median Q5 child Cd"
tab Cd_c_b2_q5 Cd_c_b2_q5m
*Quartile Cd Child             
egen float Cd_c_b2_q4 = cut(Cd_c_b2) if indicator_c_b==1, group(4) icode                         
tabstat Cd_c_b2 if indicator_c_b==1, st(median min max) by(Cd_c_b2_q4) format(%9.2f)
label define Cd_c_b2quar 0 "0.00-0.05" 1 "0.05-0.08" 2 "0.08-0.12" 3 "0.12-3.67", replace
label values Cd_c_b2_q4 Cd_c_b2quar
la var Cd_c_b2_q4 "Quartiles of child blood cadmium concentrations (µg/L)"
recode Cd_c_b2_q4 0=0.03 1=0.06 2=0.10 3=0.16, gen(Cd_c_b2_q4m)
label var Cd_c_b2_q4m "Median Q4 child Cd"
tab Cd_c_b2_q4 Cd_c_b2_q4m
*log-transformed
gen lCd_c_b2 = log(Cd_c_b2) if indicator_c_b==1

*=====As
*Quintile As Child             
egen float As_c_b2_q5 = cut(As_c_b2) if indicator_c_b==1, group(5) icode                         
tabstat As_c_b2 if indicator_c_b==1, st(median min max) by(As_c_b2_q5) format(%9.2f)
label define As_c_b2quin 0 "0.00-0.33" 1 "0.33-0.59" 2 "0.59-0.97" 3 "0.97-1.91" 4 "1.91-68", replace
label values As_c_b2_q5 As_c_b2quin
la var As_c_b2_q5 "Quintiles of child blood arsenic concentrations (µg/L)"
recode As_c_b2_q5 0=0.23 1=0.47 2=0.76 3=1.33 4=3.34, gen(As_c_b2_q5m)
label var As_c_b2_q5m "Median Q5 child As"
tab As_c_b2_q5 As_c_b2_q5m
*Quartile As Child             
egen float As_c_b2_q4 = cut(As_c_b2) if indicator_c_b==1, group(4) icode                         
tabstat As_c_b2 if indicator_c_b==1, st(median min max) by(As_c_b2_q4) format(%9.2f)
label define As_c_b2quar 0 "0.00-0.39" 1 "0.39-0.76" 2 "0.76-1.58" 3 "1.58-68.02", replace
label values As_c_b2_q4 As_c_b2quar
la var As_c_b2_q4 "Quartiles of child blood arsenic concentrations (µg/L)"
recode As_c_b2_q4 0=0.26 1=0.55 2=1.04 3=2.81, gen(As_c_b2_q4m)
label var As_c_b2_q4m "Median Q4 child As"
tab As_c_b2_q4 As_c_b2_q4m
*log-transformed
gen lAs_c_b2 = log(As_c_b2) if indicator_c_b==1




**#========TM Urine
label variable Pb_cre_urine "Lead, Maternal Urine (μg/g Creatinine)"
label variable Cd_cre_urine "Cadmium, Maternal Urine (μg/g Creatinine)"
label variable As_cre_urine "Arsenic, Maternal Urine (μg/g Creatinine)"
label variable lPb_cre_urine "ln Lead (μg/g Creatinine), Maternal Urine"
label variable lCd_cre_urine "ln Cadmium (μg/g Creatinine), Maternal Urine"
label variable lAs_cre_urine "ln Arsenic (μg/g Creatinine), Maternal Urine"
*=====Pb
*Quintile Pb Urine           
egen float Pb_cre_urine_q5 = cut(Pb_cre_urine) if indicator_urine==1, group(5) icode
tabstat Pb_cre_urine if indicator_urine==1, st(median min max) by(Pb_cre_urine_q5) format(%9.2f)
label define Pb_cre_urinequin 0 "0.00-0.82" 1 "0.82-1.24" 2 "1.24-1.94" 3 "1.94-3.69" 4 "3.71-1955", replace
label values Pb_cre_urine_q5 Pb_cre_urinequin
la var Pb_cre_urine_q5 "Quintiles of maternal urine lead concentrations (µg/L)"
recode Pb_cre_urine_q5 0=0.64 1=1.02 2=1.52 3=2.60 4=6.95, gen(Pb_cre_urine_q5m)
label var Pb_cre_urine_q5m "Median Q5 maternal urine Pb"
tab Pb_cre_urine_q5 Pb_cre_urine_q5m
*Quartile Pb Urine           
egen float Pb_cre_urine_q4 = cut(Pb_cre_urine) if indicator_urine==1, group(4) icode
tabstat Pb_cre_urine if indicator_urine==1, st(median min max) by(Pb_cre_urine_q4) format(%9.2f)
label define Pb_cre_urinequar 0 "0.00-0.91" 1 "0.91-1.52" 2 "1.52-3.05" 3 "3.05-1955.39", replace
label values Pb_cre_urine_q4 Pb_cre_urinequar
la var Pb_cre_urine_q4 "Quartiles of maternal urine lead concentrations (µg/L)"
recode Pb_cre_urine_q4 0=0.70 1=1.19 2=2.08 3=5.63, gen(Pb_cre_urine_q4m)
label var Pb_cre_urine_q4m "Median Q4 maternal urine Pb"
tab Pb_cre_urine_q4 Pb_cre_urine_q4m

*Categories of Pb Mother (6 groups)
gen Pb_cre_urine_g6 = Pb_cre_urine_q5
recode Pb_cre_urine_g6 4=5 if Pb_cre_urine>6.95
tabstat Pb_cre_urine if indicator_urine ==1, st(median min max) by( Pb_cre_urine_g6 ) format(%9.2f)
label define Pb_cre_urine_g6 0 "0.00-0.82" 1 "0.82-1.24" 2 "1.24-1.94" 3 "1.94-3.69" 4 "3.71-6.94" 5 "6.95-1955.39", replace
label values Pb_cre_urine_g6 Pb_cre_urine_g6
la var Pb_cre_urine_g6 "Cat of maternal urine lead concentrations (µg/g creatinine)"
recode Pb_cre_urine_g6 0=0.64 1=1.02 2=1.52 3=2.60 4=4.83 5=15.23, gen(Pb_cre_urine_g6m)
label var Pb_cre_urine_g6m "Median cat6 maternal urine Pb"
tab Pb_cre_urine_g6 Pb_cre_urine_g6m

*=====Cd
*Quintile Cd Urine           
egen float Cd_cre_urine_q5 = cut(Cd_cre_urine) if indicator_urine==1, group(5) icode                         
tabstat Cd_cre_urine if indicator_urine==1, st(median min max) by(Cd_cre_urine_q5) format(%9.2f)
label define Cd_cre_urinequin 0 "0.00-0.16" 1 "0.16-0.25" 2 "0.25-0.34" 3 "0.35-0.51" 4 "0.52-132", replace
label values Cd_cre_urine_q5 Cd_cre_urinequin
la var Cd_cre_urine_q5 "Quintiles of maternal urine cadmium concentrations (µg/L)"
recode Cd_cre_urine_q5 0=0.11 1=0.21 2=0.29 3=0.42 4=0.72, gen(Cd_cre_urine_q5m)
label var Cd_cre_urine_q5m "Median Q5 maternal urine Cd"
tab Cd_cre_urine_q5 Cd_cre_urine_q5m
*Quartile Cd Urine           
egen float Cd_cre_urine_q4 = cut(Cd_cre_urine) if indicator_urine==1, group(4) icode                         
tabstat Cd_cre_urine if indicator_urine==1, st(median min max) by(Cd_cre_urine_q4) format(%9.2f)
label define Cd_cre_urinequar 0 "0.00-0.18" 1 "0.18-0.29" 2 "0.29-0.46" 3 "0.46-131.70", replace
label values Cd_cre_urine_q4 Cd_cre_urinequar
la var Cd_cre_urine_q4 "Quartiles of maternal urine cadmium concentrations (µg/L)"
recode Cd_cre_urine_q4 0=0.12 1=0.24 2=0.36 3=0.66, gen(Cd_cre_urine_q4m)
label var Cd_cre_urine_q4m "Median Q4 maternal urine Cd"
tab Cd_cre_urine_q4 Cd_cre_urine_q4m

*Categories of Cd Mother (6 groups)
gen Cd_cre_urine_g6 = Cd_cre_urine_q5
recode Cd_cre_urine_g6 4=5 if Cd_cre_urine>0.721
tabstat Cd_cre_urine if indicator_urine ==1, st(median min max) by( Cd_cre_urine_g6 ) format(%9.2f)
label define Cd_cre_urine_g6 0 "0.00-0.16" 1 "0.16-0.25" 2 "0.25-0.34" 3 "0.35-0.51" 4 "0.52-0.72" 5 "0.72-9.71", replace
label values Cd_cre_urine_g6 Cd_cre_urine_g6 
la var Cd_cre_urine_g6 "Cat of maternal urine cadmium concentrations (µg/g creatinine)"
recode Cd_cre_urine_g6 0=0.11 1=0.21 2=0.29 3=0.42 4=0.60 5=1.02, gen(Cd_cre_urine_g6m)
label var Cd_cre_urine_g6m "Median cat6 maternal urine Cd"
tab Cd_cre_urine_g6 Cd_cre_urine_g6m

*=====As
*Quintile As Urine           
egen float As_cre_urine_q5 = cut(As_cre_urine) if indicator_urine==1, group(5) icode                         
tabstat As_cre_urine if indicator_urine==1, st(median min max) by(As_cre_urine_q5) format(%9.2f)
label define As_cre_urinequin 0 "0.00-4.77" 1 "4.78-8.47" 2 "8.47-15.8" 3 "15.8-40.4" 4 "40.7-2588", replace
label values As_cre_urine_q5 As_cre_urinequin
la var As_cre_urine_q5 "Quintiles of maternal urine arsenic concentrations (µg/L)"
recode As_cre_urine_q5 0=3.55 1=6.45 2=11.4 3=23.5 4=75.5, gen(As_cre_urine_q5m)
label var As_cre_urine_q5m "Median Q5 maternal urine As"
tab As_cre_urine_q5 As_cre_urine_q5m
*Quartile As Urine           
egen float As_cre_urine_q4 = cut(As_cre_urine) if indicator_urine==1, group(4) icode                         
tabstat As_cre_urine if indicator_urine==1, st(median min max) by(As_cre_urine_q4) format(%9.2f)
label define As_cre_urinequar 0 "0.00-5.57" 1 "5.59-11.38" 2 "11.40-30.70" 3 "30.71-2588.31", replace
label values As_cre_urine_q4 As_cre_urinequar
la var As_cre_urine_q4 "Quartiles of maternal urine arsenic concentrations (µg/L)"
recode As_cre_urine_q4 0=3.86 1=7.94 2=17.64 3=61.39, gen(As_cre_urine_q4m)
label var As_cre_urine_q4m "Median Q4 maternal urine As"
tab As_cre_urine_q4 As_cre_urine_q4m

*Categories of Cd Mother (6 groups)
gen As_cre_urine_g6 = As_cre_urine_q5
recode As_cre_urine_g6 4=5 if As_cre_urine >75.87
tabstat As_cre_urine if indicator_urine ==1, st(median min max) by( As_cre_urine_g6 ) format(%9.2f)
label define As_cre_urine_g6 0 "0.00-4.77" 1 "4.78-8.47" 2 "8.47-15.76" 3 "15.79-40.37" 4 "40.70-75.53" 5 "75.87-2588.31", replace
label values As_cre_urine_g6 As_cre_urine_g6
la var As_cre_urine_g6 "Cat of maternal urine arsenic concentrations (µg/g creatinine)"
recode As_cre_urine_g6 0=3.55 1=6.45 2=11.38 3=23.45 4=53.24 5=139.11, gen(As_cre_urine_g6m)
label var As_cre_urine_g6m "Median cat6 maternal urine As"
tab As_cre_urine_g6 As_cre_urine_g6m



**#========Covariates

*/ Housing tenure
gen housing=res0hseten
recode housing 3=5 4=3 5=4 6=5 7=5 .=999
label define Housing_tenure 1 "Mortgage" 2 "Owns outright" 3 "Private landlord" 4 "Social housing" 5 "Rent free/Other/Don't know" 999 "Missing"
label values housing Housing_tenure
label variable housing "Housing Tenure"

*/ Maternal age
label variable age_m_b  "Maternal Age at Blood Sampling, y"
gen age_m_b_cat=age_m_b
recode age_m_b_cat 15/23=0 24/27=1 28/31=2 32/45=3
tabstat age_m_b if indicator_m_b ==1, st(median min max) by( age_m_b_cat ) format(%9.2f)
label define maternal_age_cat 0 "15-23" 1 "24-27" 2 "28-31" 3 "32-45", replace
label values age_m_b_cat maternal_age_cat
la var age_m_b_cat "Maternal age_at blood sampling, quartiles"

ren Age_urine age_m_u
label variable age_m_u  "Maternal Age at Urine Sampling, y"
gen age_m_u_cat=age_m_u
recode age_m_u_cat 15/23=0 24/27=1 28/31=2 32/44=3
tabstat age_m_u if indicator_urine==1, st(median min max) by( age_m_u_cat ) format(%9.2f)
label define maternal_age_cat_u 0 "15-23" 1 "24-27" 2 "28-31" 3 "32-44", replace
label values age_m_u_cat maternal_age_cat_u
la var age_m_u_cat "Maternal age_at urine sampling, quartiles"

gen age_m_birth_cat=admincdobagemy
recode age_m_birth_cat 15/23=0 24/27=1 28/31=2 32/49=3
tabstat admincdobagemy if indicator_c_c ==1, st(median min max) by( age_m_birth_cat ) format(%9.2f)
label define maternal_agebirth_cat 0 "15-23" 1 "24-27" 2 "28-31" 3 "32-45", replace
label values age_m_birth_cat maternal_agebirth_cat
la var age_m_birth_cat "Maternal age_at child birth, quartiles"

ren admincdobagemy age_m_atbirth
label variable age_m_atbirth  "Maternal Age at Child Date of Birth, y"


*/ Child age at CF/CKAT/EA assessment (year and month)
gen age_CF_CKAT_y=AgeYears_CKAT
lab var age_CF_CKAT_y "Child age at CF/CKAT assessment, y"
gen age_CF_CKAT_m= AgeMonths_CKAT 
lab var age_CF_CKAT_m "Child age at CF/CKAT assessment, m"

gen age_EA_y= age_years_est_ks12
replace age_EA_y = age_years_est_ks11 if age_years_est_ks12==. & age_years_est_ks11!=.
label var age_EA_y "Child age at edu_attain assessment, y"

gen age_EA_m= age_months_est_ks12 
replace age_EA_m = age_months_est_ks11 if age_months_est_ks12 ==. & age_months_est_ks11!=.
label var age_EA_m "Child age at edu_attain assessment, m"

gen AgeInYears1_2= AgeInMonths1 /12
la var AgeInYears1_2 "Age at GU blood test, years with decimals"

gen age_CF_CKAT_y2 = age_CF_CKAT_m /12
la var age_CF_CKAT_y2 "Child age at CF/CKAT assessment, y with decimals"

gen age_EA_y2= age_EA_m /12
la var age_EA_y2 "Child age at edu_attain assessment, y with decimals"



*/ Child age at ADHD assessment (year and month)
ren AgeYears_growingup age_ADHD_y
la var age_ADHD_y "age at hyperactivity measurements, mean 9.3y"
ren AgeMonths_growingup age_ADHD_m
la var age_ADHD_m "age at hyperactivity measurements, mean 117.26m"




*/ time interval of age at sampling and age at outcome assessment
gen time_interval_CKAT=age_c_b - age_CF_CKAT_y
label variable time_interval_CKAT "Difference of age at sampling and CKAT, y"
gen time_interval_KS1=age_c_b - age_EA_y
label variable time_interval_KS1 "Difference of age at sampling and KA1, y"

gen time_interval_CKAT_m= AgeInMonths1 - age_CF_CKAT_m
label variable time_interval_CKAT_m "Difference of age at sampling and CKAT, m"
gen time_interval_KS1_m= AgeInMonths1 - age_EA_m
label variable time_interval_KS1_m "Difference of age at sampling and KA1, m"



*/ Creating an age variable using two measurements of bioimpedance and anthropometry 
gen bioimpedance_agey=agecy_cgrowth_bioimpedance1
replace bioimpedance_agey = agecy_cgrowth_ResearchData1 if missing( bioimpedance_agey )
gen bioimpedance_hieght= cheight_bioimpedance1 
replace bioimpedance_hieght = cheight_ResearchData1 if missing( bioimpedance_hieght )
recode bioimpedance_agey (0/6 = .)
recode bioimpedance_agey (11/14 = .)
la var bioimpedance_agey "Child age at bioimpedance, y"
la var bioimpedance_hieght "Child height at bioimpedance, cm"



*/ Sex of child
label variable admincgender "Child Sex"
ren admincgender sex


*/ Air pollution 
*/ air pollution in blood
egen float ath_pm25abs_preg_q4 = cut(ath_pm25abs_preg) if indicator_all==1, group(4) icode  
la var ath_pm25abs_preg_q4 "Quartiles of PM2.5 absorbance during pregnancy(μg/m3)"
tabstat ath_pm25abs_preg, st (min max) by( ath_pm25abs_preg_q4 ) format(%9.2f)
label define ath_pm25_abc_pregq4 0 "0.86-1.24" 1 "1.24-1.38" 2 "1.38-1.56" 3 "1.56-4.19" 999 "Missing", replace
label values ath_pm25abs_preg_q4 ath_pm25_abc_pregq4

egen float ath_nox_preg_q4 = cut(ath_nox_preg) if indicator_all==1, group(4) icode
la var ath_nox_preg_q4 "Quartiles of NOx during pregnancy(μg/m3)"
tabstat ath_nox_preg, st (min max) by( ath_nox_preg_q4 ) format(%9.2f)
label define ath_nox_pregq4 0 "14.50-32.06" 1 "32.07-36.19" 2 "36.19-41.21" 3 "41.22-70.65" 999 "Missing", replace
label values ath_nox_preg_q4 ath_nox_pregq4

*/ air poullution in urine
egen float ath_pm25abs_preg_q4u = cut(ath_pm25abs_preg) if indicator_urine==1, group(4) icode
la var ath_pm25abs_preg_q4u "Quartiles of PM2.5 absorbance during pregnancy_urine(μg/m3)"
tabstat ath_pm25abs_preg, st (min max) by( ath_pm25abs_preg_q4u ) format(%9.2f)
label define ath_pm25abs_preg_q4u 0 "0.87-1.22" 1 "1.22-1.36" 2 "1.36-1.52" 3 "1.52-4.08" 999 "Missing", replace
label values ath_pm25abs_preg_q4u ath_pm25abs_preg_q4u
recode ath_pm25abs_preg_q4u .=999

egen float ath_nox_preg_q4u = cut(ath_nox_preg) if indicator_urine==1, group(4) icode
la var ath_nox_preg_q4u "Quartiles of NOx during pregnancy_urine(μg/m3)"
tabstat ath_nox_preg, st (min max) by( ath_nox_preg_q4u ) format(%9.2f)
label define ath_nox_preg_q4u 0 "14.50-31.72" 1 "31.72-35.59" 2 "35.59-40.34" 3 "40.36-58.63" 999 "Missing", replace
label values ath_nox_preg_q4u ath_nox_preg_q4u
recode ath_nox_preg_q4u .=999


*/ Alcohol
recode alc0dr4thm2 2=1 3=1
recode alc0dr4thm2 4=2
label define alc_preg4th 0 "0. No" 1 "1. Yes" 999 "999. Missing", replace
label variable alc0dr4thm2  "Alcohol Since 4th Month of Pregnancy"
ren alc0dr4thm2 alc_4th_preg

*/ BMI
*bioimpedance
tab agecy_cgrowth
drop if agecy_cgrowth==6 | agecy_cgrowth>10
drop has_bioimpedance flag_height flag_weight
tab cbmi, miss    ///missing values ///
gen cbmi2 = cweight / ( cheight /100)^2
format cbmi2 %9.2f  
ren agecm_cgrowth agecm_cgrowth_bio
ren agecy_cgrowth agecy_cgrowth_bio
ren cheight cheight_bio
ren cweight cweight_bio
ren cbmi2 cbmi2_bio
ren cgrowthsource cgrowthsource_bio
ren cbmi cbmi_bio
duplicates tag BiBChildID, generate(d)
bysort BiBChildID : gen i = _n
drop if i >1
duplicates tag BiBChildID, generate(d2)
tab d2
drop d i d2
*NCMP 
tab agecy_cgrowth
drop if agecy_cgrowth==4 | agecy_cgrowth==5
tab cbmi, miss
gen cbmi2 = cweight / ( cheight /100)^2
format cbmi2 %9.2f
ren agecm_cgrowth agecm_cgrowth_nc
ren agecy_cgrowth agecy_cgrowth_nc
ren cheight cheight_nc
ren cweight cweight_nc
ren cbmi2 cbmi2_nc
ren cgrowthsource cgrowthsource_nc
ren czheiuk90 czheiuk90_nc
ren czweiuk90 czweiuk90_nc
ren czbmiuk90 czbmiuk90_nc
ren cbmi cbmi_nc
duplicates tag BiBChildID, generate(d)
bysort BiBChildID : gen i = _n
drop if i >1
duplicates tag BiBChildID, generate(d2)
tab d2
drop d i d2
drop has_growth flag_height flag_weight
*primary care - around 35% without height data and 6% without weight data
tab agecy_cgrowth
drop if agecy_cgrowth>10 | agecy_cgrowth<7
gen cbmi2 = cweight / ( cheight /100)^2
format cbmi2 %9.2f
ren agecm_cgrowth agecm_cgrowth_pr
ren agecy_cgrowth agecy_cgrowth_pr
ren cheight cheight_pr
ren cweight cweight_pr
ren cbmi2 cbmi2_pr
ren cgrowthsource cgrowthsource_pr
ren czheiuk90 czheiuk90_pr
ren czweiuk90 czweiuk90_pr
ren czbmiuk90 czbmiuk90_pr
ren cbmi cbmi_pr
drop has_growth flag_height flag_weight
duplicates tag BiBChildID, generate(d)
tab d
bysort BiBChildID : gen i = _n
drop if i >1
duplicates tag BiBChildID, generate(d2)
tab d2
drop d i d2
*research data - around 37% without height data and 3.5% without weight data 
tab agecy_cgrowth
drop if agecy_cgrowth>10 | agecy_cgrowth<7
tab agecy_cgrowth
gen cbmi2 = cweight / ( cheight /100)^2
format cbmi2 %9.2f
ren agecm_cgrowth agecm_cgrowth_re
ren agecy_cgrowth agecy_cgrowth_re
ren cheight cheight_re
ren cweight cweight_re
ren cbmi2 cbmi2_re
ren cgrowthsource cgrowthsource_re
ren czheiuk90 czheiuk90_re
ren czweiuk90 czweiuk90_re
ren czbmiuk90 czbmiuk90_re
ren cbmi cbmi_re
drop has_growth flag_height flag_weight
duplicates tag BiBChildID, generate(d)
tab d
bysort BiBChildID : gen i = _n
drop if i >1
duplicates tag BiBChildID, generate(d2)
tab d2
drop d i d2

compare ageBP agecy_cgrowth_re if var3026 ==1
gen agedif_re=ageBP - agecy_cgrowth_re
tab agedif_re
recode agedif_re -3=. -2=. -1=. 1=. 2=. 3=.
gen cbmi2_re2 = cbmi2_re if agedif_re ==0
format cbmi2_re2 %9.2f

compare ageBP agecy_cgrowth_bio if var3026 ==1
gen agedif_bio=ageBP - agecy_cgrowth_bio 
tab agedif_bio
recode agedif_bio -3=. -2=. -1=. 1=. 2=. 3=.
tab agedif_bio
gen cbmi2_bio2 = cbmi2_bio if agedif_bio ==0
format cbmi2_bio2 %9.2f

compare ageBP agecy_cgrowth_pr if var3026 ==1
gen agedif_pr=ageBP - agecy_cgrowth_pr 
tab agedif_pr
recode agedif_pr -3=. -2=. -1=. 1=. 2=. 3=.
tab agedif_pr 
gen cbmi2_pr2 = cbmi2_pr if agedif_pr==0
format cbmi2_pr2 %9.2f

compare ageBP agecy_cgrowth_nc if var3026 ==1
gen agedif_nc=ageBP - agecy_cgrowth_nc
tab agedif_nc
recode agedif_nc -4=. -3=. -2=. -1=. 
tab agedif_nc
gen cbmi2_nc2 = cbmi2_nc if agedif_nc ==0
format cbmi2_nc2 %9.2f

gen bmi_children= cbmi2_re2
format bmi_children %9.2f
replace bmi_children = cbmi2_bio2 if missing( bmi_children )
replace bmi_children = cbmi2_pr2 if missing( bmi_children )
replace bmi_children = cbmi2_nc2 if missing( bmi_children )
gen bmi_mother = bkfmumbkwt / ( mms0height /100)^2		/*Weight from booking gAge 10w*/
gen bmi_mother2 = mms0weight / ( mms0height /100)^2		/*Weight from recruitment gAge 26w*/

*Mother's BMI categories
gen bmi_mother_cat=1 if !missing(bmi_mother) & (bmi_mother<18.50)
replace bmi_mother_cat=2 if !missing(bmi_mother) & (bmi_mother>=18.50) & (bmi_mother<25.00)
replace bmi_mother_cat=3 if !missing(bmi_mother) & (bmi_mother>=25.00) & (bmi_mother<30.00)
replace bmi_mother_cat=4 if !missing(bmi_mother) & (bmi_mother>=30.00)
replace bmi_mother_cat=999 if missing(bmi_mother) 
label define lb_bmi 1 "<18.50" 2 "18.50-24.99" 3 "25.00-29.99" 4 ">=30.00" 999 "missing", replace
label values bmi_mother_cat lb_bmi
la var bmi_mother_cat "Categories of mother's BMI (kg/m2) at booking"
tab bmi_mother_cat, missing



*/ Construction age band
encode ParticipantType, generate (participants)    
numlabel ,add
tab participants
drop if participants!=1
tab participants
duplicates tag BiBPersonID , generate(d)
duplicates drop BiBPersonID, force
gen construction_age_band2=construction_age_band
recode construction_age_band2 4=3 5=4 6=4 7=4 8=4 9=4 10=4 11=4
label define construction 1 "Before 1900" 2 "1900-1929" 3 "1930-1966" 4 "1967 Onwards" 999 "Missing"
label values construction_age_band2 onstruction
ren construction_age_band2 construction_age
label variable construction_age_band "House construction age band"

*/ Birth weight
gen eclbirthwt2=eclbirthwt
ren eclbirthwt2 birth_weight
compare eclbirthwt birth_weight
label variable birth_weight "Birth Weight (g)"

*Birth weight categories
egen float birth_weight_q4 = cut(birth_weight), group(4) icode   
recode birth_weight_q4 (. = 999)                     
tabstat birth_weight, st(median min max) by(birth_weight_q4) format(%9.2f)
label define lb_birth_weight 0 "480-2870" 1 "2871-3215" 2 "3216-3558" 3 "3559-5800" 999 "missing", replace
label values birth_weight_q4 lb_birth_weight
la var birth_weight_q4 "Quartiles of birth weight (g)"
tab birth_weight_q4, missing

*/ Gestational age
ed eclgestday eclgestwds eclgestwks
gen eclgestday2=eclgestday
ren eclgestday2 gestational_age_d
compare eclgestday gestational_age_d
gen eclgestwds2=eclgestwds
ren eclgestwds2 gestational_age_wd
compare eclgestwds gestational_age_wd
gen eclgestwks2=eclgestwks
ren eclgestwks2 gestational_age_w
compare eclgestwks gestational_age_w
ed eclgestday gestational_age_d eclgestwds gestational_age_wd eclgestwks gestational_age_w
label variable gestational_age_d "Gestational Age at birth (day)"
label variable gestational_age_w "Gestational Age at birth (week)"
label variable gestational_age_wd "Gestational Age at birth (week and day)"
gen gestational_age_m=gestational_age_w/4.345
label variable gestational_age_m "Gestational Age at birth (month)"
ren qad0gestwk gestational_age_ques
*/ transformation of gestational age 
gen reflect_gestational_age_d = 314 - gestational_age_d   //313 is the highest value of gestational_age_d - 1 would add to the highest value //
gen l_Ges_Age = log( reflect_gestational_age_d )
la var l_Ges_Age "Gestational age,day (log mirroring)"

*Gestational age - Premature birth
gen premature = 1 if !missing(gestational_age_w) & (gestational_age_w <37)
replace premature = 0 if !missing(gestational_age_w) & (gestational_age_w >=37)
replace premature = 999 if missing(gestational_age_w)
lab var premature "Premature birth (<37 weeks)"
lab def lb_premature 0 "Normal birth" 1 "Premature birth" 999 "missing"
lab val premature lb_premature
tab premature

*Gestational age - Quartiles
egen float gestational_age_q4 = cut(gestational_age_d), group(4) icode
recode gestational_age_q4 (. = 999)                      
tabstat gestational_age_d, st(median min max) by(gestational_age_q4) format(%9.2f)
label define lb_gestational_age_q4 0 "174-270" 1 "271-277" 2 "278-284" 3 "285-313" 999 "missing", replace
label values gestational_age_q4 lb_gestational_age_q4
lab var gestational_age_q4 "Quartiles of gestational age at birth (day)"
tab gestational_age_q4

*/ Benefits
egen float benefits = rowtotal(ben0carall ben0chdben ben0chdtxc ben0disbla ben0houseb ben0incapb ben0incsup ben0otherb ben0pencrd ben0wrktxc ben0intjsa )            
recode benefits 0=999 1=1 11=1 12=1 14=1 13=1 15=1 16=1 17=1 18=1 19=1 20=1 21=1 22=2
label define benefitss 1 "yes" 2 "no" 999 "missing"
label values benefits benefitss
label variable benefits "Benefits"

*/ Ethnicity
*child
gen ethnicity_c= ethnicity5_c                 
recode ethnicity_c 2=3 3=2 4=3 5=3
label define ethnicity_child_cat 1 "white" 2 "asian" 3 "other"
label variable ethnicity_c "Ethnicity Child"

*mother
gen ethnicity_m= ethnicity5_m                   
recode ethnicity_m 2=3 3=2 4=3 5=3
label define ethnicity_mothers_cat 1 "white" 2 "asian" 3 "other"
rename ethnicity_m2 ethnicity_m
label variable ethnicity_m "Ethnicity Mother"

*Country of birth (Mother)
recode org0mumbct min/6=1 11/14=2 7/10=3 15/17=3 .=4, gen(CoBirth)
la var CoBirth "Mother's country of birth"
la def CoBir 1"UK" 2"South Asia" 3"Other" 4"Missing"
la val CoBirth CoBir
tab org0mumbct CoBirth

*/ Smoking and ETS
*mother smoking
gen smk04thmth3= smk04thmth     //there are some skip questions in the questionnaire //
recode smk04thmth3 .=1 if smk0regsmk==4
recode smk04thmth3 .=999
label variable smk04thmth3 "Mother Smoking Since 4th Month of Pregnancy"
ren smk04thmth3 smk_4th_preg

*mother smoking status
gen smk_4th_preg_sts =0 if smk_4th_preg==1
replace smk_4th_preg_sts =1 if smk_4th_preg==2|smk_4th_preg==3|smk_4th_preg==4
lab var smk_4th_preg_sts "Mother Smoking Status Since 4th Month of Pregnancy"
lab def smk_sts 0 "Non-smoking" 1 "Smoking"
lab val smk_4th_preg_sts smk_sts
tab smk_4th_preg_sts if indicator_m_b==1, missing


*ETS in mothers
gen smk0expcig2=smk0expcig   
recode smk0expcig2 2=1 3=2 1=3 .=999
label define ETS_mothers 1 "No" 2 "<1 hour/day" 3 ">=1 hour/day" 999 "Missing"
label values smk0expcig2 ETS_mothers
label variable smk0expcig2 "Environmental Tobacco Smoke, Mother"
ren smk0expcig2 smk_ETS_m

*ETS in children
gen guadtSmokeSameHouse2=guadtSmokeSameHouse    
recode guadtSmokeSameHouse2 4=3 .=3
label define ETS_child 1 "No" 2 "Yes" 3 "Not wish/not know/missing"
label values guadtSmokeSameHouse2 ETS_child
label variable guadtSmokeSameHouse2 "Environmental Tobacco Smoke, Child"
ren guadtSmokeSameHouse2 smk_ETS_c

* /Parity
gen eclregpart2=eclregpart
recode eclregpart 4=3 5=3 6=3 7=3 8=3 9=3 10=3 .=999
label define Parity 0 "0" 1 "1" 2 "2" 3 "3=<" 999 "999. Missing"
label values eclregpart2 Parity
label variable eclregpart2 "Parity"
ren eclregpart2 parity

*/ IMD
gen imd_2010_decile_nat2=imd_2010_decile_nat
recode imd_2010_decile_nat 1=1 2=2 3=3 4=3 5=4 6=4 7=4 8=4 9=4 10=4 .=999
label define IMD 1 "decile1" 2 "decile2" 3 "decile3_4" 4 "decile5_10" 999 "missing"
label values imd_2010_decile_nat IMD
label variable imd_2010_decile_nat "Index of Multiple Deprivation_2010"
ren imd_2010_decile_nat imd_2010

*/ Education mother
gen edu0mumede2=edu0mumede
recode edu0mumede2 1=1 2=2 3=3 4=4 5=5 6=5 7=5 .=999
label define education_mother 1 "<5 GCSE equivalent" 2 "5 GCSE equivalent" 3 "A-level equivalent" 4 "Higher than A-level" 5 "Other/don't know/foreign unknown" 999 "missing" 
label values edu0mumede2 education_mother
label variable edu0mumede2 "Education Mother"
ren edu0mumede2 edu_m

*/ Employment mother
gen job0mumemp2=job0mumemp
recode job0mumemp2 .=999
label define employment_mother 1 "Currently employed" 2 "Previously employed" 3 "Never employed" 999 "missing" 
label values job0mumemp2 employment_mother
label variable job0mumemp2 "Employment Mother"
ren job0mumemp2 employ_m

*/ Employment father
gen job0fthemp2=job0fthemp
recode job0fthemp2 1=1 2=2 3=3 4=4 5=4 6=4 .=999
label define employment_father 1 "Employed-Non-Manual" 2 "Employed-Manual" 3 "Self-employed" 4 "student/unemployed/don't know" 999 "missing" 
label values job0fthemp2 employment_father	
label variable job0fthemp2 "Employment Father"
ren job0fthemp2 employ_f

*/ indicator of Child & Mother
gen indicator_CM=indicator_c_b
recode indicator_CM 0=.
recode indicator_CM 1=0 if indicator_m_b==0
la var indicator_CM "Indicator of Child & Mother"
label define indicator_CM 0 "Just_Child" 1 "Child&Mother"
label values indicator_CM indicator_CM


*/ Gestational diabetes
use master, clear
tab drvgesdiab, missing //missing: 422//
gen ges_dm = drvgesdiab
replace ges_dm = 999 if drvgesdiab ==.
lab var ges_dm "Gestational diabetes"
label define lges_dm 1 "No" 2 "Yes" 999 "missing" 
label val ges_dm lges_dm
tab ges_dm
save master, replace


*/ Blood pressure
* DBP at 28w gest
use master, clear
sum ecldbp28wk 
gen ges_dbp_28w = ecldbp28wk
lab var ges_dbp_28w "Diastolic blood pressure at 28 wks"
sum ges_dbp_28w 
save master, replace

* SBP at 28w gest
use master, clear
sum eclsbp28wk 
gen ges_sbp_28w = eclsbp28wk
lab var ges_sbp_28w "Systolic blood pressure at 28 wks"
sum ges_sbp_28w 
save master, replace

* DBP at 36w gest
use master, clear
sum ecldbp36wk        
gen ges_dbp_36w = ecldbp36wk
lab var ges_dbp_36w "Diastolic blood pressure at 36 wks"
sum ges_dbp_36w 
save master, replace

* SBP at 36w gest
use master, clear
sum eclsbp36wk 
gen ges_sbp_36w = eclsbp36wk
lab var ges_sbp_36w "Systolic blood pressure at 36 wks"
sum ges_sbp_36w 
save master, replace


*/ Pre-eclampsia
use master, clear
tab bkfpreeclm, missing //missing: 955//
gen pre_ec = bkfpreeclm
replace pre_ec = 999 if bkfpreeclm ==.
lab var pre_ec "Pre-eclampsia"
label define lpre_ec 1 "No" 2 "Yes" 999 "missing" 
label val pre_ec lpre_ec
tab pre_ec
save master, replace


*/ Est fetal weight at scan
use master, clear
sum renalfetalwgt                   //1,787//
gen kwgt = renalfetalwgt
lab var kwgt "Est fetal weight at kidney scan (kg)"
sum kwgt
save master, replace  

*/ Est fetal weight at scan: quartiles
egen float kwgt_q4 = cut(kwgt), group(4) icode   
recode kwgt_q4 (. = 999)                     
tabstat kwgt, st(median min max) by(kwgt_q4) format(%9.2f)
label define lb_kwgt_q4 0 "1.00-2.08" 1 "2.08-2.21" 2 "2.21-2.38" 3 "2.38-3.45" 999 "missing", replace
label values kwgt_q4 lb_kwgt_q4
la var kwgt_q4 "Quartiles of est fetal weight at kidney scan"
tab kwgt_q4, missing

*/ Gestational age at scan
use master, clear
sum renalgestage                    //1,801//
gen kges_age = renalgestage
lab var kges_age "Gestational age at kidney scan (day)"
sum kges_age
save master, replace

*/ Gestational age at scan: quartiles
egen float kges_age_q4 = cut(kges_age), group(4) icode
recode kges_age_q4 (. = 999)                      
tabstat kges_age, st(median min max) by(kges_age_q4) format(%9.2f)
label define lb_kges_age_q4 0 "218-236" 1 "237-238" 2 "239" 3 "240-272" 999 "missing", replace
label values kges_age_q4 lb_kges_age_q4
lab var kges_age_q4 "Quartiles of gestational age at kidney scan (day)"
tab kges_age_q4
save master, replace

*Window of kidney scan
gen kges_age_wd = 1 if !missing(kges_age) & (kges_age >=227) & (kges_age <=242)
replace kges_age_wd = 0 if !missing(kges_age) & (kges_age <227|kges_age>242)
replace kges_age_wd = 999 if missing(kges_age)
label define lb_kges_age_wd 0 "Outside of window" 1 "Within window" 999 "missing", replace
label values kges_age_wd lb_kges_age_wd
lab var kges_age_wd "Fetal ultrasound scan window"
tab kges_age_wd
save master, replace


*/ Vitamin supplements
tab vit0ironpr  //2,046 - Iron during pregnancy//
tab vit0othmvd  //383 - Description of other multivitamins taken during pregnancy//
tab vit0othmvp  //328 - Other multivitamins during pregnancy//
tab vit0othvpd  //903 - Description of other vitamins and dietary supplements taken during pregnancy//
tab vit0othvpr  //903 - Other vitamins and dietary supplements during pregnancy//
tab vit0pregca  //1,669 - Pregnacare multivitamins during pregnancy//
tab vit0sanatp  //224 - Sanatogen prenatal multivitamins during pregnancy//
tab vit0vitcpr  //130 - Vitamin C during pregnancy//
tab vit0vitdpr  //131 - Vitamin D during pregnancy//
tab vit0vitepr  //26 - Vitamin E during pregnancy//
tab vit0vitipr  //11,440 - Taken any vitamins or iron tablets in last 4 weeks of pregnancy//

*Iron
use master, clear
tab vit0ironpr
tab vit0ironpr, nolab                   
gen iron_preg = 1 if vit0ironpr==1 
replace iron_preg = 2 if vit0ironpr==2|vit0ironpr==3|vit0ironpr==4|vit0ironpr==5
replace iron_preg = 999 if iron_preg==.
lab var iron_preg "Iron intake during pregnancy"
lab def liron 1 "Daily" 2 "Less daily" 999 "missing"
lab val iron_preg liron 
tab iron_preg
save master, replace
                          

*Any vitamins (last 4 weeks of pregnancy)
use master, clear
tab vit0vitipr
tab vit0vitipr, nolab                   
gen vit_preg = 1 if vit0vitipr==1 
replace vit_preg = 2 if vit0vitipr==2
replace vit_preg = 999 if vit0vitipr==.|vit0vitipr==3
lab var vit_preg "Vitamin intake (last 4 weeks of pregnancy)"
lab def lvit 1 "Yes" 2 "No" 999 "missing"
lab val vit_preg lvit 
tab vit_preg
save master, replace

use master, clear              
keep if !missing(vit0ironpr) & id_ap_diam==1
count                           //combine with kidney outcomes: 260//

use master, clear              
keep if (!missing(vit0pregca)|!missing(vit0sanatp)) & id_ap_diam==1
count                           //combine with kidney outcomes: 374//

use master, clear              
keep if (vit_preg==1|vit_preg==2) & id_ap_diam==1
count                           //combine with kidney outcomes: 1,794//


*Extract month from date of recruitment (~date of sampling):
extrdate month rec_mon=adminmrecdate
lab var rec_mon "Month of recruitment"
lab def lb_mon 1 "Jan" 2 "Feb" 3 "Mar" 4 "Apr" 5 "May" 6 "Jun" 7 "Jul" 8 "Aug" 9 "Sep" 10 "Oct" 11 "Nov" 12 "Dec"
lab val rec_mon lb_mon
tab rec_mon

*Categorize month of sampling into 4 seasons:
recode rec_mon (3/5 = 1) (6/8 = 2) (9/11 = 3) (12 1/2 = 4), gen(rec_sea)
lab var rec_sea "Season of recruitment"
lab def lb_sea 1 "Spring" 2 "Summer" 3 "Autumn" 4 "Winter"
lab val rec_sea lb_sea
tab rec_sea
save master, replace



**#========Outcomes

**#====CF
*Cognitive function (Working memory)
gen bdr_summary_percent=bdr_summary*100
label variable bdr_summary_percent "Backward Digit Recall (CF)_percent, 7-10 y"
gen fdr_summary_percent=fdr_summary*100
label variable fdr_summary_percent "Forward Digit Recall (CF)_percent, 7-10 y"
gen corsi_summary_percent=corsi_summary*100
label variable corsi_summary_percent "Corsi (CF)_percent, 7-10 y"

*Composite CF (WM)
egen CF_composite = rmean(bdr_summary_percent fdr_summary_percent corsi_summary_percent) ///
	if !missing(bdr_summary_percent, fdr_summary_percent, corsi_summary_percent)
sum bdr_summary_percent fdr_summary_percent corsi_summary_percent CF_composite if indicator_all==1
la var CF_composite "Working Memory Composite (7-10y), %"
hist CF_composite


**#====CKAT
gen Rmedian_RMSE= 1/ median_RMSE     // reciprocal transformation //
gen Rmedian_PLT= 1/ median_PLT
gen Rmedian_pPA= 1/ median_pPA

label variable Rmedian_RMSE "Tracking (CKAT)_reciprocal, 7-10 y"
label variable Rmedian_PLT "Aiming (CKAT)_reciprocal, 7-10 y"
label variable Rmedian_pPA "Steering (CKAT)_reciprocal, 7-10 y"
label variable CKAT_composite "CKAT Composite Score, 7-10 y"

zscore Rmedian_RMSE        
zscore Rmedian_PLT
zscore Rmedian_pPA
egen float CKAT_composite = rowmean(z_Rmedian_RMSE z_Rmedian_PLT z_Rmedian_pPA)


**#====Educational attainment
*==Science
gen ks1_post2016_science2= ks1_post2016_science   // dichotomize science score //
tab ks1_post2016_science
tab ks1_post2016_science2
recode ks1_post2016_science2 3=. 4=.
tab ks1_post2016_science2
recode ks1_post2016_science2 1=0 2=1
label define science_score 0 "below standard" 1 "At/Above standard"
label values ks1_post2016_science2 science_score
ren ks1_post2016_science2 science
label variable science "Science (KS1), 6-7y"
tab ks1_post2016_science science

*==Maths
gen ks1_post2016_maths2= ks1_post2016_maths  //categorizing maths score into 3 categories //
recode ks1_post2016_maths2 1=0 2=0 3=0 4=1 5=2 6=. 7=.
label define maths_score 0 "below standard" 1 "at standard" 2 "above standard"
label values ks1_post2016_maths2 maths_score
tab ks1_post2016_maths2
ren ks1_post2016_maths2 maths
label variable maths "Maths (KS1), 6-7y"
tab ks1_post2016_maths maths

codebook maths
recode maths 2=1, gen(maths_b)
la var maths_b "Maths, binary"
la val maths_b compositeKS1
tab maths maths_b, mis

*==Reading
gen ks1_post2016_reading2= ks1_post2016_reading  //categorizing reading score into 3 categories //
recode ks1_post2016_reading2 1=0 2=0 3=0 4=1 5=2 6=. 7=.
label define reading_score 0 "below standard" 1 "at standard" 2 "above standard"
label values ks1_post2016_reading2 reading_score
tab ks1_post2016_reading2
ren ks1_post2016_reading2 reading
label variable reading "Reading (KS1), 6-7y"
tab ks1_post2016_reading reading

codebook reading
recode reading 2=1, gen(reading_b)
la var reading_b "Reading, binary"
la val reading_b compositeKS1
tab reading reading_b, mis

*==Writing
gen ks1_post2016_writing2= ks1_post2016_writing   //categorizing writing score into 3 categories //
recode ks1_post2016_writing2 1=0 2=0 3=0 4=1 5=2 6=. 7=.
label define writing_score 0 "below standard" 1 "at standard" 2 "above standard"
label values ks1_post2016_writing2 writing_score
tab ks1_post2016_writing2
ren ks1_post2016_writing2 writing
label variable writing "Writing (KS1), 6-7y"
tab ks1_post2016_writing writing

codebook writing
recode writing 2=1, gen(writing_b)
la var writing_b "Writing, binary"
la val writing_b compositeKS1
tab writing writing_b, mis

*==Composite
generate var3365 = . in 1
recode var3365 .=0
recode var3365 0=1 if science==1
recode var3365 0=1 if maths ==2
recode var3365 0=1 if reading ==2
recode var3365 0=1 if writing ==2
ren var3365 composite_KS1
label define compositeKS1 0 "At standard" 1 "Below standard"
label values composite_KS1 compositeKS1
label variable composite_KS1 "Composite (all KS1), 6-7 y"
recode composite_KS1 0=. 1=. if writing==. | reading==. | maths==. | science==.
codebook composite_KS1
recode composite_KS1 1=0 0=1
label define compositeKS1 0 "Below standard" 1 "At standard or above", replace
label values composite_KS1 compositeKS1
codebook composite_KS1
//label variable composite_KS1 "Composite EA (all KS1), 6-7 y"
label variable composite_KS1 "Educational attainment (binary, KS1), 6-7 y"


*QC by MT for Composite
foreach vv in science maths reading writing { 
	tab `vv' 
	}
gen EA_composite=1 if science==1 & inrange(maths,1,2) & inrange(reading,1,2) & inrange(writing,1,2)
recode EA_composite .=0 if !mi(science, maths, reading, writing)
la var EA_composite "Composite (all KS1), 6-7 y"
tab composite_KS1 EA_composite, mi			/*identical*/

*Composite, expanded definition
gen EA_composite_g4=science + maths_b + reading_b + writing_b if !missing(science, maths_b, reading_b, writing_b)
//la var EA_composite_g4 "Composite EA (all KS1 6-7y), at or above standard"
la var EA_composite_g4 "Educational attainment (topics ≥ standard, KS1), 6-7 y"
la def composite_4 0"None" 1"One" 2"Two" 3"Three" 4"All"
la val EA_composite_g4 composite_4
tab EA_composite_g4 if indicator_all==1
codebook EA_composite_g4
hist EA_composite_g4

recode EA_composite_g4 2/3=1 4=2, gen(EA_composite_t) 
//la var EA_composite_t "Composite EA (all KS1 6-7y), sum"
la var EA_composite_t "Educational attainment (ternary, KS1), 6-7 y"
la def composite_t 0"All below standard" 1"1-3 at or above standard" 2"All at or above standard"
la val EA_composite_t composite_t
tab EA_composite_t if indicator_all==1
tab composite_KS1 EA_composite_t
codebook EA_composite_t
hist EA_composite_t

foreach vv in science maths_b reading_b writing_b EA_composite_g4 EA_composite_t {
	tab `vv' if indicator_all==1, mis
}


**#====ADHD
gen ADHD=Hyperactivity_Score_growingup
recode ADHD min/6=0 7/max=1
la var ADHD "Hyperactivity score≥7 @7y"
label define hyperactivity 0 "No" 1 "Yes"
label values ADHD hyperactivity
codebook ADHD


**#====Blood pressure
label variable systolic "Mean Systolic BP, 7-10 y"
label variable diastolic "Mean Diastolic BP, 7-10 y"


**#====Kidney
*==AP diameter
*Check descriptive stats
use "master.dta", clear
count 	//master_intact: 13,959; master: 13,858 --> excluded: 101?//

sum renallkidapdiamav, detail
sum renalrkidapdiamav, detail

*Check missing
count if !missing(renallkidapdiamav) //master_intact: 1,574; master:  1,573//
count if !missing(renalrkidapdiamav) //master_intact: 1,570; master: 1,569//
count if !missing(renallkidapdiamav)|!missing(renalrkidapdiamav) //1,794//
count if !missing(renallkidapdiamav) & !missing(renalrkidapdiamav) //master_intact: 1,349; master: 1,348//

*Create indicator for AP diameter (with at least one measure available)
gen id_ap_diam = 0
replace id_ap_diam = 1 if !missing(renallkidapdiamav)|!missing(renalrkidapdiamav)
lab var id_ap_diam "Indicator of non-missing AP diameter"
tab id_ap_diam						

*Create derived AP diameter as average of left and right AP diameters (if both available) or either left or right AP diameter (which available) 
gen float ap_diam = (renallkidapdiamav + renalrkidapdiamav)/2 if !missing(renallkidapdiamav) & !missing(renalrkidapdiamav) 
replace ap_diam = renallkidapdiamav if !missing(renallkidapdiamav) & missing(renalrkidapdiamav)
replace ap_diam = renalrkidapdiamav if missing(renallkidapdiamav) & !missing(renalrkidapdiamav)
lab var ap_diam "Anteroposterior diameter (cm)"
hist ap_diam
sum ap_diam, detail                    

	
*==Transverse diameter
*Check descriptive stats
sum renalltsdiamav, detail
sum renalrtsdiamav, detail

*Check missing
count if !missing(renalltsdiamav) //master_intact: 1,574; master: 1,573//
count if !missing(renalrtsdiamav) //master_intact: 1,566; master: 1,565//
count if !missing(renalltsdiamav) & !missing(renalrtsdiamav) //master_intact: 1,345; master: 1,344//
count if !missing(renalltsdiamav)|!missing(renalrtsdiamav) //master_intact: 1,795; master: 1,794//

*Create indicator for transverse diameter (with at least one measure available)
gen id_tv_diam = 0 
replace id_tv_diam = 1 if !missing(renalltsdiamav)|!missing(renalrtsdiamav)
lab var id_tv_diam "Indicator of transverse diameter"
tab id_tv_diam					

*Create derived transverse diameter as average of left and right transverse diameters (if both available) or either left or right transverse diameter (which available) 
gen float tv_diam = (renalltsdiamav + renalrtsdiamav)/2 if !missing(renalltsdiamav) & !missing(renalrtsdiamav) 
replace tv_diam = renalltsdiamav if !missing(renalltsdiamav) & missing(renalrtsdiamav) 
replace tv_diam = renalrtsdiamav if missing(renalltsdiamav) & !missing(renalrtsdiamav) 
lab var tv_diam "Transverse diameter (cm)"
hist tv_diam
sum tv_diam, detail                    


*==Circumference
*Check descriptive stats
sum renallkidcircav, detail
sum renalrkidcircav, detail

*Check missing
count if !missing(renallkidcircav) //1,574//
count if !missing(renalrkidcircav) //1,570//
count if !missing(renallkidcircav) & !missing(renalrkidcircav) //1,350//
count if !missing(renallkidcircav)|!missing(renalrkidcircav) //1,794//

*Create indicator for kidney circumference (with at least one measure available)
gen id_kcir = 0 
replace id_kcir = 1 if !missing(renallkidcircav)|!missing(renalrkidcircav)
lab var id_kcir "Indicator of kidney circumference"
tab id_kcir				

*Create derived kidney circumference as average of left and right kidney circumferences (if both available) or either left or right kidney circumference (which available) 
gen float kcir = (renallkidcircav + renalrkidcircav)/2 if !missing(renallkidcircav) & !missing(renalrkidcircav) 
replace kcir = renallkidcircav if !missing(renallkidcircav) & missing(renalrkidcircav) 
replace kcir = renalrkidcircav if missing(renallkidcircav) & !missing(renalrkidcircav) 
lab var kcir "Kidney circumference (cm)"
hist kcir
sum kcir, detail                    

	
*==Kidney length
*Check descriptive stats
sum renallkidlgthav, detail
sum renalrkidlgthav, detail

*Check missing
count if !missing(renallkidlgthav) //1,573//
count if !missing(renalrkidlgthav) //1,572//
count if !missing(renallkidlgthav) & !missing(renalrkidlgthav) //1,351//
count if !missing(renallkidlgthav)|!missing(renalrkidlgthav) //1,794//

*Create indicator for kidney length (with at least one measure available)
gen id_klen = 0 
replace id_klen = 1 if !missing(renallkidlgthav)|!missing(renalrkidlgthav)
lab var id_klen "Indicator of kidney length"
tab id_klen				

*Create derived kidney length as average of left and right kidney length (if both available) or either left or right kidney length (which available) 
gen float klen = (renallkidlgthav + renalrkidlgthav)/2 if !missing(renallkidlgthav) & !missing(renalrkidlgthav) 
replace klen = renallkidlgthav if !missing(renallkidlgthav) & missing(renalrkidlgthav) 
replace klen = renalrkidlgthav if missing(renallkidlgthav) & !missing(renalrkidlgthav) 
lab var klen "Kidney length (cm)"
hist klen
sum klen, detail                    

	
*==Renal volume/est fetal weight
*Check descriptive stats
sum renallrvefw, detail
sum renalrrvefw, detail

*Check missing
count if !missing(renallrvefw) //1,562//
count if !missing(renalrrvefw) //1,554//
count if !missing(renallrvefw) & !missing(renalrrvefw) //1,336//
count if !missing(renallrvefw)|!missing(renalrrvefw) //1,780//

*Create indicator for renal volume/est fetal weight (with at least one measure available)
gen id_vefw = 0 
replace id_vefw = 1 if !missing(renallrvefw)|!missing(renalrrvefw)
lab var id_vefw "Indicator of renal volume/est fetal weight"
tab id_vefw				

*Create derived kidney length as average of left and right kidney length (if both available) or either left or right kidney length (which available) 
gen float vefw = (renallrvefw + renalrrvefw)/2 if !missing(renallrvefw) & !missing(renalrrvefw) 
replace vefw = renallrvefw if !missing(renallrvefw) & missing(renalrrvefw) 
replace vefw = renalrrvefw if missing(renallrvefw) & !missing(renalrrvefw) 
lab var vefw "Renal volume / estimated fetal weight (cubic cm/kg)"
hist vefw
sum vefw, detail                    

	
*==Volume (cubic centimetre)
*Check descriptive stats
sum renallvol, detail
sum renalrvol, detail

*Check missing
count if !missing(renallvol) //1,572//
count if !missing(renalrvol) //1,565//
count if !missing(renallvol) & !missing(renalrvol) //1,343//
count if !missing(renallvol)|!missing(renalrvol) //1,794//

*Create indicator for kidney volume (cubic centimetre) (with at least one measure available)
gen id_kvol = 0 
replace id_kvol = 1 if !missing(renallvol)|!missing(renalrvol)
lab var id_kvol "Indicator of kidney volume (cubic centimetre)"
tab id_kvol				

*Create derived kidney length as average of left and right kidney length (if both available) or either left or right kidney length (which available) 
gen float kvol = (renallvol + renalrvol)/2 if !missing(renallvol) & !missing(renalrvol) 
replace kvol = renallvol if !missing(renallvol) & missing(renalrvol) 
replace kvol = renalrvol if missing(renallvol) & !missing(renalrvol) 
lab var kvol "Renal volume (cubic cm)", replace
hist kvol
sum kvol, detail                    

*QC by Mo 	(could be omitted)
egen kvol_test=rmean(renallvol renalrvol)	/*Not saved*/
compare kvol kvol_test				/*Mo vs Tra: Perfect match*/
compare vol kvol_test				/*Mo vs Yaser: Perfect match*/
compare AP_diam	ap_diam
compare diam	tv_diam
compare circ	kcir
compare length	klen
compare vol_weight	vefw
compare vol	kvol
drop AP_diam diam circ length vol_weight vol
codebook ap_diam tv_diam kcir klen vefw kvol


*==Renal function
codebook cystatinc Cr_ReB 		//Cystatic C from serum		Creatinine (umol/L)
sum cystatinc Cr_ReB
*Sampling ages: age correction for Cystatic, 1 case
sum agey_Cys if agey_Cys>0
replace agey_Cys=9.47 if agey_Cys<0
sum agem_Cys if agem_Cys>0
replace agem_Cys=119 if agem_Cys<0
sum agey_Cys agem_Cys, d

**Le Bricon
//Note: (ml/min per 1.73 m2)		eGFR= (78/Cys) + 4
gen eGFR_LB = (78/cystatinc) + 4
la var eGFR_LB "eGFR by LeBricon, ml/min per 1.73 m{sup:2}"
hist eGFR_LB

**Larsson
//Note: (ml/min)					eGFR= 77.24 × (Cys^−1.2623)
gen eGFR_La = 77.24 * (cystatinc^(-1.2623))
la var eGFR_La "eGFR by Larsson, ml/min"
hist eGFR_La

pwcorr eGFR_LB eGFR_La				//0.9997

**Zappitelli
//Note: (ml/min per 1.73 m2)		eGFR= (507.76×e^0.003×height)/(Cys^0.635×Cr^0.547) 
//Comparing Cystatic and Creatining sampling age
sum agey_Cys agey_ReB		//9.46 vs 9.53
sum agem_Cys agem_ReB		//119.05 vs 119.80
count if !missing(agem_Cys) & !missing(agem_ReB)		//1,480
count if !missing(cystatinc) & !missing(Cr_ReB)			//1,480
count if agem_Cys == agem_ReB & !missing(agem_Cys)  	//1,421
			//Note: Blood samples for 1,421 out of 1,480 were collected at the same time
*Height
sum agecy_cgrowth_re cheight_re							//8y
sum bioimpedance_agey bioimpedance_hieght				//7.8y
sum bioimpedance_agey agecy_cgrowth_re agey_Cys			//7.8 vs 8.0 vs 9.5 years
count if !missing(bioimpedance_hieght) & missing(cheight_re) & !missing(cystatinc) //64
count if missing(bioimpedance_hieght) & !missing(cheight_re) & !missing(cystatinc) //102
gen height_8y=bioimpedance_hieght
replace height_8y=cheight_re if missing(height_8y)
sum bioimpedance_hieght cheight_re height_8y 
//Note: Height at DXA was the closest to Cystatic at around 9y but limited ~500

gen eGFR_Za = 507.76 * exp(0.003*height_8y)/(cystatinc^(0.635) * Cr_ReB^(0.547))
la var eGFR_Za "eGFR by Zappitelli, ml/min per 1.73 m2"

sum eGFR_LB eGFR_La eGFR_Za
/*  Variable |        Obs        Mean    Std. dev.       Min        Max
-------------+---------------------------------------------------------
     eGFR_LB |      1,534    97.50913    9.446214   52.14815   138.4828
     eGFR_La |      1,534    97.27423    12.35442   42.01182   153.6268
     eGFR_Za |      1,404    106.5546    13.20437   46.83192   157.3464		*/

pwcorr eGFR_LB eGFR_La eGFR_Za
/*           |  eGFR_LB  eGFR_La  eGFR_Za
-------------+---------------------------
     eGFR_LB |   1.0000 
     eGFR_La |   0.9997   1.0000 
     eGFR_Za |   0.7699   0.7689   1.0000 		*/



**#========Missing
*/ Missing indicators for all covariates and SES_covariates
generate indicator_miss_all = . in 1
recode indicator_miss_all .=0
recode indicator_miss_all 0=1 if imd_2010==999 | housing==999 | construction_age==999 | benefits==999 | edu_m==999 | employ_m==999 | employ_f==999 | smk_4th_preg==999 | smk_ETS_m==999 | alc_4th_preg==999 | parity==999 | ath_pm25abs_preg_q4==999 | ath_nox_preg_q4==999
tab indicator_m_b indicator_miss_all
tab indicator_c_c indicator_miss_all
lab var indicator_miss_all "indicator of all miss covariates"
label define miss_all 0 "No" 1 "Yes", replace
label values indicator_miss_all miss_all

generate indicator_miss_SES = . in 1
recode indicator_miss_SES .=0
recode indicator_miss_SES 0=1 if imd_2010==999 | housing==999 | benefits==999 | edu_m==999 | employ_m==999
tab indicator_m_b indicator_miss_SES
tab indicator_c_c indicator_miss_SES
lab var indicator_miss_SES "Missing in SES covariates"
label define miss_SES 0 "No" 1 "Yes", replace
label values indicator_miss_SES miss_SES

*/ defining missing category as real missing
codebook employ_f
gen employ_f_SeA=employ_f
recode employ_f_SeA 999=.
lab var employ_f_SeA "Employment fahter_without miss cat_sensitivity analysis"

codebook construction_age
gen construction_age_SeA=construction_age
recode construction_age_SeA 999=.
lab var construction_age_SeA "construction age_without miss cat_sensitivity analysis"

*/ indicator of complete case analyses: excluding employ_f and construction age band
generate indicator_miss_all_CompleteCase = . in 1
recode indicator_miss_all_CompleteCase .=0
recode indicator_miss_all_CompleteCase 0=1 if imd_2010==999 | housing==999 | benefits==999 | edu_m==999 | employ_m==999 | smk_4th_preg==999 | smk_ETS_m==999 | alc_4th_preg==999 | parity==999 | ath_pm25abs_preg_q4==999 | ath_nox_preg_q4==999
lab var indicator_miss_all_CompleteCase "indicator of all miss covariates excluding employ_f construction"
label define miss_all_CompleteCase 0 "No" 1 "Yes", replace
label values indicator_miss_all_CompleteCase miss_all_CompleteCase
tab indicator_miss_all_CompleteCase



generate indicator_miss_all_CompleteCaseU = . in 1
recode indicator_miss_all_CompleteCaseU .=0
recode indicator_miss_all_CompleteCaseU 0=1 if imd_2010==999 | housing==999 | benefits==999 | edu_m==999 | employ_m==999 | smk_4th_preg==999 | smk_ETS_m==999 | alc_4th_preg==999 | parity==999 | ath_pm25abs_preg_q4u==999 | ath_nox_preg_q4u==999
lab var indicator_miss_all_CompleteCaseU "indicator of all miss covariates excluding employ_f construction_urine"
label define miss_all_CompleteCaseU 0 "No" 1 "Yes", replace
label values indicator_miss_all_CompleteCaseU miss_all_CompleteCaseU
tab indicator_miss_all_CompleteCaseU




gen indicator_all= duplicate_pregnancy
lab var indicator_all "TM BLOOD samples without multiple preg"
recode indicator 1=0 2=0
egen float Pb_all = rowtotal(Pb_c_c Pb_m_b Pb_c_b)
recode indicator_all 0=1 if Pb_all!=0
tab indicator_all, miss
gen indicator_c_c= duplicate_pregnancy
recode indicator_c_c 1=0 2=0
recode indicator_c_c 0=1 if Pb_c_c!=.
gen indicator_c_b= duplicate_pregnancy
recode indicator_c_b 1=0 2=0
recode indicator_c_b 0=1 if Pb_c_b!=.
gen indicator_m_b= duplicate_pregnancy
recode indicator_m_b 1=0 2=0
recode indicator_m_b 0=1 if Pb_m_b!=.
tab indicator_c_c, miss
tab indicator_c_b, miss
tab indicator_m_b, miss
tab indicator_all, miss
gen indicator_m_b2= indicator_m_b
gen indicator_c_b2= indicator_c_b
gen indicator_c_c2= indicator_c_c
gen indicator_all2 = indicator_all
duplicates tag BiBMotherID if indicator_all ==1, generate(dm2)
order dm2, after(BiBMotherID)
gsort -indicator_all + BiBMotherID + PregnancyID
recode indicator_m_b 1=0 if indicator_all==0
recode indicator_c_b 1=0 if indicator_all==0
recode indicator_c_c 1=0 if indicator_all==0



//biosamples_blood test///
bysort BiBChildID : gen time = _n    
order time, after(BiBChildID)
reshape wide TotalTests TestDateOrder AgeInYears AgeInMonths MonthTestDate YearTestDate, i( BiBChildID ) j( time )
la var AgeInYears1 "1_Age at GU blood test, years"
la var AgeInYears2 "2_Age at GU blood test, years"
la var AgeInMonths1 "1_Age at GU blood test, months"
la var AgeInMonths2 "2_Age at GU blood test, months"
la var MonthTestDate1 "1_month at GU blood test"
la var MonthTestDate2 "2_month at GU blood test"
la var YearTestDate1 "1_year at GU blood test"
la var YearTestDate2 "2_year at GU blood test"
la var TotalTests "Total blood tests at GU"








**#========Save
save "master.dta", replace








**#========Lachlan
/*hmy431*/ 	cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data"

*====Dataset
use "master.dta", clear

/*Pb_m_b2 Cd_m_b2 As_m_b2
lPb_m_b2 lCd_m_b2 lAs_m_b2

label variable Pb_c_c2 "Lead, Cord's Blood (μg/L)"
label variable Cd_c_c2 "Cadmium, Cord's Blood (μg/L)"
label variable As_c_c2 "Arsenic, Cord's Blood (μg/L)"
label variable lPb_c_c2 "ln Lead (μg/L), Cord's Blood"
label variable lCd_c_c2 "ln Cadmium (μg/L), Cord's Blood"
label variable lAs_c_c2 "ln Arsenic (μg/L), Cord's Blood"


label variable Pb_c_b2 "Lead, Child's Blood (μg/L)"
label variable Cd_c_b2 "Cadmium, Child's Blood (μg/L)"
label variable As_c_b2 "Arsenic, Child's Blood (μg/L)"
label variable lPb_c_b2 "ln Lead (μg/L), Child's Blood"
label variable lCd_c_b2 "ln Cadmium (μg/L), Child's Blood"
label variable lAs_c_b2 "ln Arsenic (μg/L), Child's Blood"*/

keep BiBPregNumber PregnancyID BiBMotherID BiBChildID ///
	Pb_m_b2 Cd_m_b2 As_m_b2 lPb_m_b2 lCd_m_b2 lAs_m_b2 ///
	Pb_c_c2 Cd_c_c2 As_c_c2 lPb_c_c2 lCd_c_c2 lAs_c_c2 ///
	Pb_c_b2 Cd_c_b2 As_c_b2 lPb_c_b2 lCd_c_b2 lAs_c_b2 
save "GWAS\TMs_GWAS.dta", replace
export excel using "GWAS\TMs_GWAS.xls", firstrow(variables) replace
export delimited using "GWAS\TMs_GWAS.csv", replace



















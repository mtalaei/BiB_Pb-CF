*===========================================================================
* Project: 		Toxic Metals & SES - BiB
* Purpose: 		Merging datasets 
* Input files: 	Multiple BiB files
* Output files: data\master_intact.dta
* Start: 		20 Oct 2024
* Update: 		02 April 2025
*===========================================================================

*====Working directory.
/*wpw489*/ 	cd "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
/*hmy431*/ 	cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"


*====Dataset
use "data\master.dta", clear

/*
*/
**#============Merging data sets (TMs, children, mothers)
/* there are three sample types files including mother blood, cord blood, and child blood - each sample type file was separately merged with linkage file to replace missing IDs */
use "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\1996_BiB_CohortInfo.id_linkage.dta" 
sort BiBChildID
drop if BiBChildID==""
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\TM_child.blood.dta"
keep if _merge==3
drop _merge
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\linkage_child.blood.dta"
                       // count=1,128 //
				 
use "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\1996_BiB_CohortInfo.id_linkage.dta" 
sort BiBChildID
drop if BiBChildID==""
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\TM_child.cord.dta"
keep if _merge==3
drop _merge
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\linkage_child.cord.dta"
                      // count=2,924 //				 

use "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\1996_BiB_CohortInfo.id_linkage.dta" 
merge m:m BiBMotherID PregnancyID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\TM_mother.blood.dta"
keep if _merge==3
drop _merge
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\linkage_mother.blood.dta"
                        // count=3,231 //


						
*/ Merging child datasets - there are different data files of children based on numerous projects of BiB
use "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_CohortInfo.id_linkage.dta" 
count
ed
sort BiBChildID
drop if BiBChildID ==""
count
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_ChildGrowth.anthropometry_wide.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_ChildGrowth.bioimpedance_wide.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_ChildGrowth.growth_NCMP_wide.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_ChildGrowth.growth_PrimaryCare_wide.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_ChildGrowth.growth_ResearchData_wide.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_CohortInfo.child_info.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_Education_Record.edrecs_ks1_1.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_Education_Record.edrecs_ks1_2.dta"
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_Education_Record.edrecs_ks2.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_GrowingUp.blood_pressure_wide.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_GrowingUp.child_survey_adult_comp.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_MeDALL.medall_skinprick.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_Pregnancy.eclipse_baby.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_PrimarySchoolYears.ckat_data_bib.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_PrimarySchoolYears.ef_task_bdr_bib.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_PrimarySchoolYears.ef_task_corsi_bib.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_PrimarySchoolYears.ef_task_fdr_bib.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_SDQs.GrowingUp_sdq.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\1996_BiB_SDQs.StartingSchool_sdq.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\ATHLETE_air_pollution_child.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\AsthmaCases.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\EczemaCases.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\HayFeverCases.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\Ethnicity_child.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\PSYsdq_PSYchildinfo - Copy_wide.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\Pb_isotope_samples_linked_child.dta"
count
drop _merge
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\Pb_isotope_samples_linked - cord.dta"
count
drop _merge
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\Child_merged.dta"
                        // count=13,858 //

*/ Merging mother datasets - there are different data files of mothers based on numerous projects of BiB
use "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\1996_BiB_CohortInfo.id_linkage.dta" 
merge m:1 BiBMotherID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\1996_BiB_CohortInfo.mother_info.dta"
count
drop _merge
merge m:1 BiBMotherID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\1996_BiB_GrowingUp.adult_survey.dta"
drop if _merge==2
count
drop _merge
merge m:1 BiBMotherID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\1996_BiB_Pregnancy.matrecs_bib_mum.dta"
count
drop _merge
merge m:1 BiBMotherID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\Ethnicity_mother.dta"
count
drop _merge
merge m:m BiBMotherID BiBPregNumber using "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\1996_BiB_Baseline.base_m_survey.dta"
count
drop _merge
merge m:m BiBMotherID BiBPregNumber using "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\1996_BiB_Pregnancy.eclipse_preg.dta"
count
drop _merge
merge m:m BiBMotherID BiBPregNumber using "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\1996_BiB_Pregnancy.fetal_renal.dta"
count
drop _merge
merge m:m BiBMotherID PregnancyID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\BiB_air_pollution.dta"
count
drop _merge
merge m:m BiBMotherID PregnancyID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\Pb_isotope_samples_linked_mother.dta"
count
drop _merge
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\Mother_merged.dta"	
rename dm duplicate_mother
rename dp duplicate_pregnancy
order duplicate_mother duplicate_pregnancy, first
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\Mother_merged.dta", replace	
                 //  count=13,959 //
		  
		  
*/ Merging all datasets to creat master intact dataset
use "C:\Users\wpw489\Queen Mary, University of London\BiB data\mother\Mother_merged.dta" 
merge m:1 BiBMotherID BiBPregNumber PregnancyID BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\child\Child_merged.dta"
count
drop _merge
merge m:1 BiBMotherID BiBPregNumber PregnancyID BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\linkage_child.blood.dta"
count
drop _merge
merge m:m BiBMotherID BiBPregNumber PregnancyID BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\linkage_mother.blood.dta"
count
drop _merge
merge m:m BiBMotherID BiBPregNumber PregnancyID BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\BiB data\TM\linkage_child.cord.dta"
count
drop _merge
save "C:\Users\wpw489\Queen Mary, University of London\BiB data\master_intact.dta"

						
						
						

**#============BMI
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data_modified\child\1996_BiB_ChildGrowth.growth_ResearchData.dta"
count
drop _merge

merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data_modified\child\1996_BiB_ChildGrowth.bioimpedance.dta"
count
drop _merge

merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data_modified\child\1996_BiB_ChildGrowth.growth_PrimaryCare.dta"
count
drop _merge

merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data_modified\child\1996_BiB_ChildGrowth.growth_NCMP.dta"
count
drop _merge




**#============Construction age band
merge 1:m property_id using "C:\Users\wpw489\OneDrive - Queen Mary, University of London\Desktop\geo\1996_BiB_Geographic.bib_geog_person.dta"
duplicates drop BiBPersonID, force
ren BiBPersonID BiBChildID
drop if BiBChildID==""






**#============Blood test, DNAm, Genotyping
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\1996_BiB_CohortInfo.person_info - Child.dta"
ren MonthOfBirth MonthOfBirth_child
ren YearOfBirth YearOfBirth_child
merge m:m BiBMotherID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\1996_BiB_CohortInfo.person_info - mother.dta"
ren MonthOfBirth MonthOfBirth_mother
ren YearOfBirth YearOfBirth_mother
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\1996_BiB_Biosamples.cord_bloods.dta"

merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\1996_BiB_Biosamples.blood_tests_wide.dta"
drop if _merge==2
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\1996_BiB_CohortInfo.dnam_info - child.dta"

merge m:1 BiBMotherID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\1996_BiB_CohortInfo.dnam_info - mother.dta"

merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\1996_BiB_CohortInfo.genotyping_info - child.dta"

merge m:m BiBMotherID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\1996_BiB_CohortInfo.genotyping_info.dta"


**#============Sample indicators
merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\1996_BiB_Biobank.current_samples.dta"

merge 1:1 BiBChildID using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\BiB_GrowingUp__participant_pathway.dta"

 merge m:1 BiBMotherID PregnancyID  BiBPregNumber using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\new\BiB_Biobank__current_samples - mblood.dta"

 merge m:1 BiBMotherID PregnancyID BiBPregNumber using "C:\Users\wpw489\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\BiB_Biobank__current_samples_ murine.dta"

 //New address: use "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB\data\TM\urine_toxic_metal_samples_linked.dta"


**#============Save Intact
save "data\master_intact.dta", replace

 
**#============Renal function & Folate 
*===Biosamples: Renal_blood_tests					10 vars, 1,720 obs
import delimited "data\data_original\Addtions_Sep2025_SP516Seif Shaheen20250929131150\SP516_BiB_Biosamples.renal_blood_tests.csv", clear
save "data\data_original\Addtions_Sep2025_SP516Seif Shaheen20250929131150\SP516_BiB_Biosamples.renal_blood_tests.dta"

duplicates report bibpersonid 					/*Copies	1: 1704	2:16*/
list bibpersonid testdate testdateorder ageinmonths sodium creatinine if totaltests==2
*Note: not clear why 8 second assessments were done; I kept the first one arbitrarily. 
drop if testdateorder==2
drop testdateorder 
rename testdate testdate_ReB
rename totaltests totaltests_ReB
rename ageinyears agey_ReB
rename ageinmonths agem_ReB
rename sodium Na_ReB
la var Na_ReB "Sodium (mmol/L)"
rename potassium K_ReB
la var K_ReB "Potassium (mmol/L)"
rename urea Ur_ReB
la var Ur_ReB "Urea (mmol/L)"
rename creatinine Cr_ReB
la var Cr_ReB "Creatinine (umol/L)"
misstable sum Na_ReB K_ReB Ur_ReB Cr_ReB		/*Na 4 K 65 missing*/
gen BiBChildID = bibpersonid
sort BiBChildID
save "data\child\SP516_BiB_Biosamples.renal_blood_tests_m.dta", replace
*Merge
use "data\master.dta", clear
merge 1:1 BiBChildID using "data\child\SP516_BiB_Biosamples.renal_blood_tests_m.dta"
drop if _merge==2 		/*59*/
drop _merge
sort BiBChildID
* Matched                             1,653
save "data\master.dta", replace


*===Biosamples: Renal_cystatinc					4 vars, 1,534 obs
import delimited "data\data_original\Addtions_Sep2025_SP516Seif Shaheen20250929131150\SP516_BiB_Biosamples.renal_cystatinc.csv", clear
save "data\data_original\Addtions_Sep2025_SP516Seif Shaheen20250929131150\SP516_BiB_Biosamples.renal_cystatinc.dta"

duplicates report bibpersonid 					/*Copies	1: 1534*/
rename age_in_months agem_Cys
rename age_in_years agey_Cys
la var cystatinc "Cystatic C from serum"
misstable sum agem_Cys agey_Cys cystatinc		/*None missing*/
gen BiBChildID = bibpersonid
sort BiBChildID
save "data\child\SP516_BiB_Biosamples.renal_cystatinc_m.dta", replace

*Merge
use "data\master.dta", clear
merge 1:1 BiBChildID using "data\child\SP516_BiB_Biosamples.renal_cystatinc_m.dta"
drop _merge
sort BiBChildID
* Matched                             1,534
save "data\master.dta", replace

*===GrowingUp: Renal_urines						12 vars, 705 obs
import delimited "data\data_original\Addtions_Sep2025_SP516Seif Shaheen20250929131150\SP516_BiB_GrowingUp.renal_urines.csv", clear
save "data\data_original\Addtions_Sep2025_SP516Seif Shaheen20250929131150\SP516_BiB_GrowingUp.renal_urines.dta"

duplicates report bibpersonid 					/*Copies	1: 701	2:4*/
list bibpersonid age_in_months urine_rbp urine_creat urine_creat_low urine_album urine_album_low urine_prot urine_prot_low alb_creat_rat prot_creat_rat if bibpersonid=="B1156371" | bibpersonid=="B1191683"			/*only B1191683 at 115m contains data*/
drop if bibpersonid=="B1156371"
drop if bibpersonid=="B1191683" & age_in_months==118
rename age_in_months agem_ReU
rename age_in_years agey_ReU
rename urine_rbp RBP_ReU
la var RBP_ReU "Urine RBP result mg/L"
rename urine_creat Cr_ReU
la var Cr_ReU "Urine creatinine (GU)"
rename urine_creat_low Cr_ReU_b
la var Cr_ReU_b "Urine creatinine below 1.00 (GU)"
rename urine_album Alb_ReU
la var Alb_ReU "Urine albumin (GU)"
rename urine_album_low Alb_ReU_b
la var Alb_ReU_b "Urine albumin below 3.00 (GU)"
rename urine_prot Prot_ReU
la var Prot_ReU "Urine protein (GU)"
rename urine_prot_low Prot_ReU_b
la var Prot_ReU_b "Urine protein below 0.06 (GU)"
rename alb_creat_rat AlbProt_ReU
la var AlbProt_ReU "Urine albumin creatinine ratio (GU)"
rename prot_creat_rat ProtCr_ReU
la var ProtCr_ReU "Urine protein creatinine ratio (GU)"
misstable sum RBP_ReU Cr_ReU Cr_ReU_b Alb_ReU Alb_ReU_b Prot_ReU Prot_ReU_b AlbProt_ReU ProtCr_ReU		/*1-374*/
gen BiBChildID = bibpersonid
sort BiBChildID
save "data\child\SP516_BiB_GrowingUp.renal_urines_m.dta", replace

*Merge
use "data\master.dta", clear
merge 1:1 BiBChildID using "data\child\SP516_BiB_GrowingUp.renal_urines_m.dta"
drop _merge
sort BiBChildID
* Matched                             702
save "data\master.dta", replace


*===Pregnancy: Matrecs								2 vars, 10,939 obs
import delimited "data\data_original\Addtions_Sep2025_SP516Seif Shaheen20250929131150\SP516_BiB_Pregnancy.matrecs_bib_preg.csv", clear
duplicates report bibpersonid 					/*Copies	2:1724 	3:54*/
duplicates report bibpersonid bibpregnumber		/*Copies	2:0*/
save "data\data_original\Addtions_Sep2025_SP516Seif Shaheen20250929131150\SP516_BiB_Pregnancy.matrecs_bib_preg.dta", replace

misstable sum prnbpfolicacid		/*30*/
rename bibpersonid BiBMotherID  
rename bibpregnumber BiBPregNumber
sort BiBMotherID BiBPregNumber
save "data\mother\SP516_BiB_Pregnancy.matrecs_bib_preg_m.dta", replace

*Merge
use "data\master.dta", clear
duplicates report BiBMotherID BiBPregNumber 	/*Copies	2:354 	3:9; twins & triplets*/
duplicates report BiBMotherID BiBPregNumber if indicator_m_b==1
sort BiBMotherID BiBPregNumber
merge m:1  BiBMotherID BiBPregNumber using "data\mother\SP516_BiB_Pregnancy.matrecs_bib_preg_m.dta"
drop if _merge==2 		/*1*/
drop _merge
* Matched                             11,080
save "data\master.dta", replace


*===Investigating duplicates
use "data\mother\1996_BiB_CohortInfo.id_linkage.dta" 
duplicates report BiBMotherID  					/*Copies	1: 11007	2:2776	3:168	4:8*/
duplicates report BiBMotherID PregnancyID 		/*Copies	1: 13596	2:354	3:9*/
duplicates report BiBMotherID BiBPregNumber 	/*Copies	1: 13596	2:354	3:9*/
duplicates report BiBMotherID BiBChildID 		/*Copies	1: 13957	2:2*/
*Note: The dataset includes 13,455 singleton births, 177 sets of twins, and three sets of triplets (177*2=354) [https://borninbradford.nhs.uk/wp-content/uploads/2025/08/BiB_Data_Summary_v1.0_06August2025.pdf].





































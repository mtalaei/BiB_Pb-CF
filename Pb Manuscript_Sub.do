*===========================================================================
* Project: 		Toxic Metals & SES - BiB
* Purpose: 		Lead Manuscript 
* Input files: 	data\master.dta
* Output files: Various
* Start: 		06 Nov 2025
* Update: 		22 May 2026
*===========================================================================

ssc install xbrcspline, replace

**#===Working directory
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
              
*====Dataset
use "data\master.dta", clear


**#=======Text 
*==Age at blood/urine samples (Methods)
tabstat gestational_age_ques if indicator_m_b==1, statistics(n min max mean sd p50)
tabstat gestational_age_ques if indicator_urine==1, statistics(n min max mean sd p50)
tabstat gestational_age_w if indicator_c_c==1, statistics(n min max mean sd p50)
tabstat age_c_b if indicator_c_b==1, statistics(n min max mean sd p50)
*==Age at outcome assessments (Methods)
tabstat AgeYears_CKAT if indicator_m_b==1, statistics(n min max mean sd p50)
tabstat age_years_est_ks12 if indicator_m_b==1, statistics(n min max mean sd p50)

*==Distributions 
tabstat Pb_m_b2 if indicator_m_b ==1, statistics(n p50 iqr min max) format(%9.3g)
tabstat Pb_c_c2 if indicator_c_c ==1, statistics(n p50 iqr min max) format(%9.3g)
tabstat Pb_c_b2 if indicator_c_b ==1, statistics(n p50 iqr min max) format(%9.3g)
tabstat Pb_cre_urine if indicator_urine ==1, statistics(n p50 iqr min max) format(%9.3g)
count if Pb_urine==0.00005 & indicator_urine ==1      //70 below the LOQ

*==Educational attainment (Results)
tab composite_KS1
tab composite_KS1 if indicator_m_b==1
tab EA_composite_t
tab EA_composite_t if indicator_m_b==1

*==Percentile on RCS graphs
*Mob-CKAT 
local iff indicator_m_b==1
local var Pb_m_b2
local val 17
quietly count if `iff'
local tot=r(N)
quietly count if `var' < `val' & `iff'
local pctile = round(r(N) / `tot' * 100, 0.1)
di as text "`val' is approximately at the " as result "`pctile'" as text "th percentile"


**#=======Tables

**#===Table 1: Mother blood descriptives
	*Exposures: 	ethnicity_m imd_2010 housing construction_age benefits edu_m employ_m employ_f age_m_b_cat parity smk_4th_preg smk_ETS_m alc_4th_preg ath_pm25abs_preg_q4 ath_nox_preg_q4
	*Outcomes: 		Pb_m_b2
putexcel set outputs\Tables_BiB_Mother_blood.xlsx, sheet(Median(IQR)) modify
*Total
dtable if indicator_m_b==1, ///
	continuous(Pb_m_b2 , statistics( median iqr)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (result#result) (var)
putexcel A1 = collect
*Ethnicity mother
dtable if indicator_m_b==1, by(ethnicity_m, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (ethnicity_m#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A3 = collect
*IMD 2010
dtable if indicator_m_b==1, by(imd_2010, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (imd_2010#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A8 = collect
*Housing tenure
dtable if indicator_m_b==1, by(housing, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (housing#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A15 = collect
*Construction Age Band
dtable  if indicator_m_b==1, by(construction_age, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (construction_age#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A23 = collect
*Benefits
dtable if indicator_m_b==1, by(benefits, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (benefits#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A30 = collect
*Education mother
dtable if indicator_m_b==1, by(edu_m, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (edu_m#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A35 = collect
*Employment mother
dtable if indicator_m_b==1, by(employ_m, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (employ_m#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A43 = collect
*Employment father
dtable if indicator_m_b==1, by(employ_f, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (employ_f#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A49 = collect
*Mother Age at Blood Sampling
dtable  if indicator_m_b==1, by(age_m_b_cat, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (age_m_b_cat#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A56 = collect
*Parity
dtable  if indicator_m_b==1, by(parity, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (parity#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A62 = collect
*Smoking since 4th month of preg
dtable if indicator_m_b==1, by(smk_4th_preg, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (smk_4th_preg#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A69 = collect
*Environmental tobacco smoke Mother
dtable  if indicator_m_b==1, by(smk_ETS_m, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (smk_ETS_m#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A76 = collect
*Alcohol Since 4th Month of Pregnancy
dtable  if indicator_m_b==1, by(alc_4th_preg, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (alc_4th_preg#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A82 = collect
*PM2.5 absorbance during pregnancy(μg/m3)
dtable  if indicator_m_b==1, by(ath_pm25abs_preg_q4, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (ath_pm25abs_preg_q4#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A87 = collect
*NOx during pregnancy(μg/m3)
dtable  if indicator_m_b==1, by(ath_nox_preg_q4, tests nototals) ///
	continuous(Pb_m_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (ath_nox_preg_q4#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A94 = collect

*==Kruskal-Wallis test excluding missing category
*IMD 2010
foreach ee in Pb_m_b2 {
	kwallis `ee' if imd_2010 !=999 & indicator_m_b==1, by(imd_2010)
}
*Housing tenure
foreach ee in Pb_m_b2 {
	kwallis `ee' if housing !=999 & indicator_m_b==1, by(housing)
}
*Construction Age Band
foreach ee in Pb_m_b2 {
	kwallis `ee' if construction_age !=999 & indicator_m_b==1, by(construction_age)
}
*Benefits
foreach ee in Pb_m_b2 {
	kwallis `ee' if benefits !=999 & indicator_m_b==1, by(benefits)
}
*Education mother
foreach ee in Pb_m_b2 {
	kwallis `ee' if edu_m !=999 & indicator_m_b==1, by(edu_m)
}
*Employment mother
foreach ee in Pb_m_b2 {
	kwallis `ee' if employ_m !=999 & indicator_m_b==1, by(employ_m)
}
*Employment father
foreach ee in Pb_m_b2 {
	kwallis `ee' if employ_f !=999 & indicator_m_b==1, by(employ_f)
}
*Parity
foreach ee in Pb_m_b2 {
	kwallis `ee' if parity !=999 & indicator_m_b==1, by(parity)
}
*Smoking since 4th month of pregnancy
foreach ee in Pb_m_b2 {
	kwallis `ee' if smk_4th_preg !=999 & indicator_m_b==1, by(smk_4th_preg)
}
*Environmental tobacco smoke Mother
foreach ee in Pb_m_b2 {
	kwallis `ee' if smk_ETS_m !=999 & indicator_m_b==1, by(smk_ETS_m)
}
*Alcohol Since 4th Month of Pregnancy
foreach ee in Pb_m_b2 {
	kwallis `ee' if alc_4th_preg !=999 & indicator_m_b==1, by(alc_4th_preg)
}
*PM2.5 absorbance during pregnancy(μg/m3)
foreach ee in Pb_m_b2 {
	kwallis `ee' if ath_pm25abs_preg_q4 !=999 & indicator_m_b==1, by(ath_pm25abs_preg_q4)
}
*NOx during pregnancy(μg/m3)
foreach ee in Pb_m_b2 {
	kwallis `ee' if ath_nox_preg_q4 !=999 & indicator_m_b==1, by(ath_nox_preg_q4)
}


**#===Table 1: Mother blood GMRs
/*To produce the geometric mean ratios for toxic metal concentrations according to SES indicators/ethnicity mutually adjusted for each other plus age, active and passive smoking, parity, alcohol, constructiuon age-band, ath_pm25abs_preg_q4 and ath_nox_preg_q4
	Exposures: 		ethnicity_m imd_2010 housing construction_age benefits edu_m employ_m employ_f  
	Outcomes: 		lPb_m_b2 
	Covariates: 	age_m_b_cat parity smk_4th_preg smk_ETS_m alc_4th_preg ath_pm25abs_preg_q4 ath_nox_preg_q4 	*/
collect clear
collect create Pb_model
collect: quietly: regress lPb_m_b2 i.ethnicity_m ib4.imd_2010 i.housing ib4.construction_age i.benefits i.edu_m i.employ_m i.employ_f i.age_m_b_cat i.parity i.smk_4th_preg i.smk_ETS_m i.alc_4th_preg i.ath_pm25abs_preg_q4 i.ath_nox_preg_q4 if indicator_m_b==1,  eform(gm/ratio) robust 
collect style use codes\collect\CoCI_style.stjson, override
collect label use codes\collect\GMR_lbl.stjson, modify
*Preview
collect preview, name(Pb_model)
*Export
collect title "Lead (Pb)", name(Pb_model)
collect export outputs\Tables_BiB_mother_blood.xlsx, name(Pb_model) sheet(GMR) cell(A1) modify


**#===Table 1: Cord blood descriptives
	*Exposures: 	ethnicity_c imd_2010 housing construction_age benefits edu_m employ_m employ_f age_m_birth_cat sex parity smk_4th_preg smk_ETS_m alc_4th_preg ath_pm25abs_preg_q4 ath_nox_preg_q4
	*Outcomes: 		Pb_c_c2
putexcel set outputs\Tables_BiB_Cord_blood.xlsx, sheet(Median(IQR)) modify
*Total
dtable if indicator_c_c==1, ///
	continuous(Pb_c_c2 , statistics( median iqr)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (result#result) (var)
putexcel A1 = collect
*Ethnicity child
dtable if indicator_c_c==1, by(ethnicity_c, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (ethnicity_c#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A3 = collect
*IMD 2010
dtable if indicator_c_c==1, by(imd_2010, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (imd_2010#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A8 = collect
*Housing tenure
dtable if indicator_c_c==1, by(housing, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (housing#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A15 = collect
*Construction Age Band
dtable  if indicator_c_c==1, by(construction_age, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (construction_age#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A23 = collect
*Benefits
dtable if indicator_c_c==1, by(benefits, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (benefits#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A30 = collect
*Education mother
dtable if indicator_c_c==1, by(edu_m, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (edu_m#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A35 = collect
*Employment mother
dtable if indicator_c_c==1, by(employ_m, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (employ_m#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A43 = collect
*Employment father
dtable if indicator_c_c==1, by(employ_f, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (employ_f#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A49 = collect
*Mother Age at Child Date of Birth
dtable  if indicator_c_c==1, by(age_m_birth_cat, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (age_m_birth_cat#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A56 = collect
*Child Sex
dtable  if indicator_c_c==1, by(sex, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (sex#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A62 = collect
*Parity
dtable  if indicator_c_c==1, by(parity, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (parity#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A66 = collect
*Smoking since 4th month of preg
dtable if indicator_c_c==1, by(smk_4th_preg, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (smk_4th_preg#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A73 = collect
*Environmental tobacco smoke Mother
dtable  if indicator_c_c==1, by(smk_ETS_m, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (smk_ETS_m#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A80 = collect
*Alcohol Since 4th Month of Pregnancy
dtable  if indicator_c_c==1, by(alc_4th_preg, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (alc_4th_preg#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A86 = collect
*PM2.5 absorbance during pregnancy(μg/m3)
dtable  if indicator_c_c==1, by(ath_pm25abs_preg_q4, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (ath_pm25abs_preg_q4#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A91 = collect
*NOx during pregnancy(μg/m3)
dtable  if indicator_c_c==1, by(ath_nox_preg_q4, tests nototals) ///
	continuous(Pb_c_c2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (ath_nox_preg_q4#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A98 = collect

*==Kruskal-Wallis test excluding missing category
*IMD 2010
foreach ee in Pb_c_c2 {
	kwallis `ee' if imd_2010 !=999 & indicator_c_c==1, by(imd_2010)
}
*Housing tenure
foreach ee in Pb_c_c2 {
	kwallis `ee' if housing !=999 & indicator_c_c==1, by(housing)
}
*Construction Age Band
foreach ee in Pb_c_c2 {
	kwallis `ee' if construction_age !=999 & indicator_c_c==1, by(construction_age)
}
*Benefits
foreach ee in Pb_c_c2 {
	kwallis `ee' if benefits !=999 & indicator_c_c==1, by(benefits)
}
*Education mother
foreach ee in Pb_c_c2 {
	kwallis `ee' if edu_m !=999 & indicator_c_c==1, by(edu_m)
}
*Employment mother
foreach ee in Pb_c_c2 {
	kwallis `ee' if employ_m !=999 & indicator_c_c==1, by(employ_m)
}
*Employment father
foreach ee in Pb_c_c2 {
	kwallis `ee' if employ_f !=999 & indicator_c_c==1, by(employ_f)
}
*Parity
foreach ee in Pb_c_c2 {
	kwallis `ee' if parity !=999 & indicator_c_c==1, by(parity)
}
*Smoking since 4th month of pregnancy
foreach ee in Pb_c_c2 {
	kwallis `ee' if smk_4th_preg !=999 & indicator_c_c==1, by(smk_4th_preg)
}
*Environmental tobacco smoke Mother
foreach ee in Pb_c_c2 {
	kwallis `ee' if smk_ETS_m !=999 & indicator_c_c==1, by(smk_ETS_m)
}
*Alcohol Since 4th Month of Pregnancy
foreach ee in Pb_c_c2 {
	kwallis `ee' if alc_4th_preg !=999 & indicator_c_c==1, by(alc_4th_preg)
}
*PM2.5 absorbance during pregnancy(μg/m3)
foreach ee in Pb_c_c2 {
	kwallis `ee' if ath_pm25abs_preg_q4 !=999 & indicator_c_c==1, by(ath_pm25abs_preg_q4)
}
*NOx during pregnancy(μg/m3)
foreach ee in Pb_c_c2 {
	kwallis `ee' if ath_nox_preg_q4 !=999 & indicator_c_c==1, by(ath_nox_preg_q4)
}


**#===Table 1: Cord blood GMRs
/*To produce the geometric mean ratios for toxic metal concentrations according to SES indicators/ethnicity mutually adjusted for each other plus age, sex, active and passive smoking, parity, alcohol, construction age-band, ath_pm25abs_preg_q4 and ath_nox_preg_q4
	Exposures: 		ethnicity_c imd_2010 housing construction_age benefits edu_m employ_m employ_f  
	Outcomes: 		lPb_c_c2
	Covariates: 	age_m_birth_cat sex parity smk_4th_preg smk_ETS_m alc_4th_preg ath_pm25abs_preg_q4 ath_nox_preg_q4  	*/
collect clear
collect create Pb_model
collect: quietly: regress lPb_c_c2 i.ethnicity_c ib4.imd_2010 i.housing ib4.construction_age i.benefits i.edu_m i.employ_m i.employ_f i.age_m_birth_cat i.sex i.parity i.smk_4th_preg i.smk_ETS_m i.alc_4th_preg i.ath_pm25abs_preg_q4 i.ath_nox_preg_q4 if indicator_c_c==1,  eform(gm/ratio) robust
collect style use codes\collect\CoCI_style.stjson, override
collect label use codes\collect\GMR_lbl.stjson, modify
*Preview
collect preview, name(Pb_model)
*Export
collect title "Lead (Pb)", name(Pb_model)
collect export outputs\Tables_BiB_cord_blood.xlsx, name(Pb_model) sheet(GMR) cell(A1) modify


**#===Table 2: RCS Estimation -5μg/L from Median
/*Sample	nk	knots		out				if				Reg			func	Row		
  Mother							Pb_m_b2	Models_BiB_CF_CKAT_mother-blood	$model_6
			3	10 50 90	CKAT_composite	indicator_m_b	regress		[]		2		%5.4f
			3	10 50 90	Rmedian_RMSE										3		%5.4f
			3	20 60 95	Rmedian_PLT											4		%5.4f
  Cord								Pb_c_c2	Models_BiB_CF_CKAT_cord-blood	$model_6
			3	20 60 95	CF_composite	indicator_c_c	regress		[]		5		%4.2f
			3	10 50 90	corsi_summary_percent								6
  Child								Pb_c_b2	Models_BiB_CF_CKAT_child-blood	$model_5
			3	20 60 95	CF_composite	indicator_c_b						7
			3	20 60 95	bdr_summary_percent									8
			3	20 60 95	fdr_summary_percent									9
									Pb_c_b2	Models_BiB_EA_child-blood		$model_5
			3	10 50 90	composite_KS1	indicator_c_b	logistic	eform	10
			3	10 50 90	reading			indicator_c_b	logistic	eform	11
			3	10 50 90	writing			indicator_c_b	logistic	eform	12  */
  
*========Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"

*========Dataset
use "data\master.dta", clear

*========Model
macro drop _all
do codes\Models_BiB_CF_CKAT_child-blood.do
global model "$model_5" 	
			
*========Excel
putexcel set outputs\Tables_RCS_temp.xlsx, sheet(Margin_50%_m5) modify
 
*=Mrgin  									+5 from 20 %tile  		
*----->Defining
global expo Pb_c_b2							//Exposure: EE
local nk 3									//No. of Knots
local knots 10 50 90						//Position of knots in %ile
global out writing							//Outcome: OO
local ref_ptile 50							//Reference level, percentile
local change -5								//Change of interest, actual scale
global iff if indicator_c_b==1				//if clause
global regcom logistic						//Estimation commands: regress/ologit/logistic
global regfunc eform						//Empty if regress, eform if ologit/logistic
local rw 12									//Row in Excel (+1)
*----->Run
replace ${expo} = float(${expo})			//Resolving floating point precision  
global expolbl: variable label ${expo}		//Label of exposure	
global outlbl: variable label ${out}		
_pctile ${expo} $iff, p(`knots')  			//To make splines according to the knots
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
set more off								//To run regression and test linearity
$regcom ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 	
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
tempvar cdiff
local p_temp2= `ref'+`change' 
gen cdiff=abs(${expo}-`p_temp2')
gsort cdiff
local val = ${expo}[_n==1]
xblc ${expo}_spl*, covname(${expo}) at(`val') reference(`ref') $regfunc
local BetaCI : display %4.2f `r(estimate)' " ("  %4.2f `r(lb)' ","  %4.2f `r(ub)' ")"
putexcel A1="Exposure" B1="Reference value" C1="Comparison vlaue"  ///
	D1="Outcome" E1="β/OR (95% CI)" F1="P-value" G1="N" H1="P for overall association" ///
	I1="P for non-linearity", bold fpattern(solid,gold)
putexcel A`rw' = "${expolbl}" B`rw' = `ref' C`rw' = `val' D`rw' ="${outlbl}" ///
	E`rw' = "`BetaCI'" F`rw' = `r(p)' G`rw' = (string(`nn', "%5.0f")) ///
	H`rw' = `poa' I`rw' = `pnl', names nformat(number_d2) 
drop ${expo}_spl? diff cdiff


**#===Table S1: LTF vs not-selected vs included
collect clear
local colvar FoSel_MoB_WM
local catvar1 ethnicity_m
local catvars "imd_2010 housing construction_age benefits edu_m employ_m employ_f age_m_b_cat parity smk_4th_preg smk_ETS_m alc_4th_preg ath_pm25abs_preg_q4 ath_nox_preg_q4"
putexcel set outputs\Tables_BiB_temp.xlsx, sheet(`colvar') modify
dtable i.`catvar1', by(`colvar', tests nototals) ///
	factor(i.`catvar1', statistics(fvfrequency fvpercent) test(pearson)) ///
	nformat(%9.1f fvpercent) name(T1)
foreach catvar in `catvars' {
	dtable, by(`colvar', tests nototals) column( by(hide) ) nosample ///
	factor(`catvar', statistics(fvfrequency fvpercent) test(pearson)) name(T_`catvar')
	local tablelist `tablelist' T_`catvar'
}
collect combine Combined = T1 `tablelist'
collect levelsof var
collect style autolevels var _N _hide 1.ethnicity_m 2.ethnicity_m 3.ethnicity_m ///
		1.imd_2010 2.imd_2010 3.imd_2010 4.imd_2010 999.imd_2010 ///
		1.housing 2.housing 3.housing 4.housing 5.housing 999.housing ///
		1.construction_age 2.construction_age 3.construction_age ///
		4.construction_age 999.construction_age ///
		0.benefits 1.benefits 999.benefits ///
		1.edu_m 2.edu_m 3.edu_m 4.edu_m 5.edu_m 999.edu_m ///
		1.employ_m 2.employ_m 3.employ_m 999.employ_m ///
		1.employ_f 2.employ_f 3.employ_f 4.employ_f 999.employ_f ///
		0.age_m_b_cat 1.age_m_b_cat 2.age_m_b_cat 3.age_m_b_cat ///
		0.parity 1.parity 2.parity 3.parity 999.parity ///
		1.smk_4th_preg 2.smk_4th_preg 3.smk_4th_preg 4.smk_4th_preg 999.smk_4th_preg ///
		1.smk_ETS_m 2.smk_ETS_m 3.smk_ETS_m 999.smk_ETS_m ///
		0.alc_4th_preg 1.alc_4th_preg 999.alc_4th_preg ///
		0.ath_nox_preg_q4 1.ath_nox_preg_q4 2.ath_nox_preg_q4 ///
		3.ath_nox_preg_q4 999.ath_nox_preg_q4 ///
		0.ath_pm25abs_preg_q4 1.ath_pm25abs_preg_q4 2.ath_pm25abs_preg_q4 ///
		3.ath_pm25abs_preg_q4 999.ath_pm25abs_preg_q4, clear
collect layout (var) (`colvar'#result)
putexcel A1 = collect

*Post hoc test
net install dunntest, from(https://alexisdinno.com/stata)
dunntest ethnicity_m, by(FoSel_MoB_WM) ma(hs) list nokwallis
foreach catvar in ethnicity_m imd_2010 housing construction_age benefits edu_m employ_m employ_f age_m_b_cat parity smk_4th_preg smk_ETS_m alc_4th_preg ath_pm25abs_preg_q4 ath_nox_preg_q4 {
	display " "
	local catvarl: variable label `catvar'
	display "================================================= " "`catvarl'"
	dunntest `catvar', by(FoSel_MoB_WM) ma(bh) list nokwallis 
}    
    
**#===Table S2 & S3
//[Not applicable]

**#===Table S4: Correlations TM
spearman Pb_m_b2 Pb_cre_urine if indicator_m_b ==1 & indicator_urine ==1, stats(rho p) 
spearman Pb_m_b2 Pb_c_b2 if indicator_m_b ==1 & indicator_c_b ==1, stats(rho p) 
spearman Pb_m_b2 Pb_c_c2 if indicator_m_b ==1 & indicator_c_c ==1, stats(rho p) 

spearman Pb_c_c2 Pb_cre_urine if indicator_c_c ==1 & indicator_urine ==1, stats(rho p)
spearman Pb_c_c2 Pb_c_b2 if indicator_c_c ==1 & indicator_c_b ==1, stats(rho p)

spearman Pb_c_b2 Pb_cre_urine if indicator_c_b ==1 & indicator_urine ==1, stats(rho p)


**#===Table S5: Pb>50 or >35 per ethnicity 
*Note the difference between maternal and child ethnicity
tab ethnicity_m ethnicity_c
*Mother 50
collect clear
table (ethnicity_m) (Pbcat_m_b2) () if indicator_m_b == 1, ///
    statistic(frequency) statistic(percent, across(Pbcat_m_b2)) ///
    totals(Pbcat_m_b2)
collect style cell result[frequency], nformat(%6.0f)
collect style cell result[percent],   nformat(%6.1f) sformat("(%s%%)")
collect style column, extraspace(1)
collect composite define combined = frequency percent, delimiter(" ")
collect layout (ethnicity_m) (Pbcat_m_b2#result[combined]) 
collect export "outputs\table_temp.xlsx", as(xlsx) sheet("Pb_cat") cell(A1) modify
*Mother 35	 
collect clear
table (ethnicity_m) (Pb_m_b2_b35) () if indicator_m_b == 1, ///
    statistic(frequency) statistic(percent, across(Pb_m_b2_b35)) ///
    totals(Pb_m_b2_b35)
collect style cell result[frequency], nformat(%6.0f)
collect style cell result[percent],   nformat(%6.1f) sformat("(%s%%)")
collect style column, extraspace(1)
collect composite define combined = frequency percent, delimiter(" ")
collect layout (ethnicity_m) (Pb_m_b2_b35#result[combined]) 
collect export "outputs\table_temp.xlsx", as(xlsx) sheet("Pb_cat") cell(D1) modify
*Cord 50
collect clear
table (ethnicity_m) (Pbcat_c_c2) () if indicator_c_c == 1, ///
    statistic(frequency) statistic(percent, across(Pbcat_c_c2)) ///
    totals(Pbcat_c_c2)
collect style cell result[frequency], nformat(%6.0f)
collect style cell result[percent],   nformat(%6.1f) sformat("(%s%%)")
collect style column, extraspace(1)
collect composite define combined = frequency percent, delimiter(" ")
collect layout (ethnicity_m) (Pbcat_c_c2#result[combined]) 
collect export "outputs\table_temp.xlsx", as(xlsx) sheet("Pb_cat") cell(G1) modify
*Cord 35	
collect clear
table (ethnicity_m) (Pb_c_c2_b35) () if indicator_c_c == 1, ///
    statistic(frequency) statistic(percent, across(Pb_c_c2_b35)) ///
    totals(Pb_c_c2_b35)
collect style cell result[frequency], nformat(%6.0f)
collect style cell result[percent],   nformat(%6.1f) sformat("(%s%%)")
collect style column, extraspace(1)
collect composite define combined = frequency percent, delimiter(" ")
collect layout (ethnicity_m) (Pb_c_c2_b35#result[combined]) 
collect export "outputs\table_temp.xlsx", as(xlsx) sheet("Pb_cat") cell(J1) modify
*Child 50
collect clear
table (ethnicity_m) (Pbcat_c_b2) () if indicator_c_b == 1, ///
    statistic(frequency) statistic(percent, across(Pbcat_c_b2)) ///
    totals(Pbcat_c_b2)
collect style cell result[frequency], nformat(%6.0f)
collect style cell result[percent],   nformat(%6.1f) sformat("(%s%%)")
collect style column, extraspace(1)
collect composite define combined = frequency percent, delimiter(" ")
collect layout (ethnicity_m) (Pbcat_c_b2#result[combined]) 
collect export "outputs\table_temp.xlsx", as(xlsx) sheet("Pb_cat") cell(M1) modify
*Child 35	  
collect clear
table (ethnicity_m) (Pb_c_b2_b35) () if indicator_c_b == 1, ///
    statistic(frequency) statistic(percent, across(Pb_c_b2_b35)) ///
    totals(Pb_c_b2_b35)
collect style cell result[frequency], nformat(%6.0f)
collect style cell result[percent],   nformat(%6.1f) sformat("(%s%%)")
collect style column, extraspace(1)
collect composite define combined = frequency percent, delimiter(" ")
collect layout (ethnicity_m) (Pb_c_b2_b35#result[combined]) 
collect export "outputs\table_temp.xlsx", as(xlsx) sheet("Pb_cat") cell(P1) modify

*Check
tab Pbcat_m_b2 if indicator_m_b == 1
tab Pb_m_b2_b35 if indicator_m_b == 1
tab Pbcat_c_c2 if indicator_c_c == 1
tab Pb_c_c2_b35 if indicator_c_c == 1  
tab Pbcat_c_b2 if indicator_c_b == 1
tab Pb_c_b2_b35 if indicator_c_b == 1


**#===Table S6: Ethnicity-Country of birth
*Mother 
tabstat Pb_m_b2 if indicator_m_b ==1, ///
	statistics(mean sd p50 iqr min max range count) by(CoBirth) f(%5.2f)
tabstat Pb_m_b2 if indicator_m_b==1 & CoBirth==1, ///
	statistics(mean sd p50 iqr min max range count) by(ethnicity_m) f(%5.2f) 	//Combined
*Cord
tabstat Pb_c_c2 if indicator_c_c ==1, ///
	statistics(mean sd p50 iqr min max count) by(CoBirth) f(%5.2f)
*Child
tabstat Pb_c_b2 if indicator_c_b ==1, ///
	statistics(mean sd p50 iqr min max count) by(CoBirth) f(%5.2f) 
*Urine
tabstat Pb_urine if indicator_urine ==1, ///
	statistics(mean sd p50 iqr min max count) by(CoBirth) f(%5.2f)
tabstat Pb_cre_urine if indicator_urine ==1, ///
	statistics(mean sd p50 iqr min max count) by(CoBirth) f(%5.2f)

*==Country of birth & ethnicity
*Pb>50 μg/L  
tab CoBirth Pbcat_m_b2 if indicator_m_b ==1, row chi
tab ethnicity_m Pbcat_m_b2 if indicator_m_b ==1 & CoBirth==1, row chi
*Pb>35 μg/L 
tab CoBirth Pb_m_b2_b35 if indicator_m_b ==1, row chi
tab ethnicity_m Pb_m_b2_b35 if indicator_m_b ==1 & CoBirth==1, row chi

by ethnicity_m, sort: tab CoBirth Pbcat_m_b2 if indicator_m_b ==1, row chi		// MoB //

by ethnicity_m, sort: tab CoBirth Pb_m_b2_b35 if indicator_m_b ==1, row chi		// MoB //


**#===Table S7: Child blood descriptives
	*Exposures: 	ethnicity_c imd_2010 housing construction_age benefits edu_m employ_m employ_f age_c_b2 sex smk_ETS_c
	*Outcomes: 		Pb_c_b2
	
putexcel set outputs\Tables_BiB_Child_blood.xlsx, sheet(Median(IQR)) modify
*Total
dtable if indicator_c_b==1, ///
	continuous(Pb_c_b2 , statistics( median iqr)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (result#result) (var)
putexcel A1 = collect
*Ethnicity child
dtable if indicator_c_b==1, by(ethnicity_c, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (ethnicity_c#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A3 = collect
*IMD 2010
dtable if indicator_c_b==1, by(imd_2010, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (imd_2010#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A8 = collect
*Housing tenure
dtable if indicator_c_b==1, by(housing, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (housing#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A15 = collect
*Construction Age Band
dtable  if indicator_c_b==1, by(construction_age, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (construction_age#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A23 = collect
*Benefits
dtable if indicator_c_b==1, by(benefits, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (benefits#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A30 = collect
*Education mother
dtable if indicator_c_b==1, by(edu_m, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (edu_m#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A35 = collect
*Employment mother
dtable if indicator_c_b==1, by(employ_m, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (employ_m#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A43 = collect
*Employment father
dtable if indicator_c_b==1, by(employ_f, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (employ_f#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A49 = collect
*Child Age at Sampling
dtable  if indicator_c_b==1, by(age_c_b2, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (age_c_b2#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A56 = collect
*Child Sex
dtable  if indicator_c_b==1, by(sex, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (sex#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A60 = collect
*Environmental Tobacco Smoke, Child
dtable if indicator_c_b==1, by(smk_ETS_c, tests nototals) ///
	continuous(Pb_c_b2 , statistics( median iqr) test(kwallis)) ///
	sformat("(%s)" iqr) nformat(%9.2f median iqr) 
collect layout (smk_ETS_c#result#result) (var)
collect style header var, level(hide)
collect style header var[_N], level(hide)
putexcel A64 = collect

*==Kruskal-Wallis test excluding missing category
*IMD 2010
foreach ee in Pb_c_b2 {
	kwallis `ee' if imd_2010 !=999 & indicator_c_b==1, by(imd_2010)
}
*Housing tenure
foreach ee in Pb_c_b2 {
	kwallis `ee' if housing !=999 & indicator_c_b==1, by(housing)
}
*Construction Age Band
foreach ee in Pb_c_b2 {
	kwallis `ee' if construction_age !=999 & indicator_c_b==1, by(construction_age)
}
*Benefits
foreach ee in Pb_c_b2 {
	kwallis `ee' if benefits !=999 & indicator_c_b==1, by(benefits)
}
*Education mother
foreach ee in Pb_c_b2 {
	kwallis `ee' if edu_m !=999 & indicator_c_b==1, by(edu_m)
}
*Employment mother
foreach ee in Pb_c_b2 {
	kwallis `ee' if employ_m !=999 & indicator_c_b==1, by(employ_m)
}
*Employment father
foreach ee in Pb_c_b2 {
	kwallis `ee' if employ_f !=999 & indicator_c_b==1, by(employ_f)
}
*Environmental tobacco smoke Mother
foreach ee in Pb_c_b2 {
	kwallis `ee' if smk_ETS_c !=999 & indicator_c_b==1, by(smk_ETS_c)
}


**#===Table S7: Child blood GMRs
/*To produce the geometric mean ratios for toxic metal concentrations according to SES indicators/ethnicity mutually adjusted for each other plus age, sex, and passive smoking
	Exposures: 		ethnicity_c imd_2010 housing construction_age benefits edu_m employ_m employ_f 
	Outcomes: 		lPb_c_b2
	Covariates: 	age_c_b2 sex smk_ETS_c		*/
collect clear
*Pb
collect create Pb_model
collect: quietly: regress lPb_c_b2 i.ethnicity_c ib4.imd_2010 i.housing ib4.construction_age i.benefits i.edu_m i.employ_m i.employ_f i.age_c_b2 i.sex i.smk_ETS_c if indicator_c_b==1,  eform(gm/ratio) robust 
collect style use codes\collect\CoCI_style.stjson, override
collect label use codes\collect\GMR_lbl.stjson, modify
*Preview
collect preview, name(Pb_model)
*Export
collect title "Lead (Pb)", name(Pb_model)
collect export outputs\Tables_BiB_Child_blood.xlsx, name(Pb_model) sheet(GMR) cell(A1) modify


**#======Figures

**#===Figure 1: RCS-Mother Blood Pb-CKAT composite
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
graph drop _all
macro drop _all
do codes\Models_BiB_CF_CKAT_mother-blood.do
global model "$model_6"

*----->Defining
global expo Pb_m_b2						//Exposure
local ref_ptile 15						//Reference level in %ile
local nk 3								//No. of Knots
local knots 10 50 90					//Position of knots in %ile
global out CKAT_composite				//Outcome: OO
global iff if indicator_m_b==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-0.4(0.1)0.4, angle(horiz) format(%3.1fc) ) ///		
	xlabel(0(5)55, format(%9.0fc)) ytitle("Fine Motor Skills score") ///	
	xtitle("Maternal blood lead (μg/L)", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(0.4 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc))) 				//Y2 scale
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_MoB_Pb-ComCKAT.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_MoB_Pb-ComCKAT.tif", replace width(1200)

/*Lead, Maternal Blood (μg/L) —— Composite Score (CKAT), 7-10 y 
 Knots position:               6.01   10.8     23
 Reference value:              Percentile 15 (6.69)
 P for overall association:   .039
 P for non-linearity:         .027
 N included in the analysis:   2506
 N excluded for the graph:     0 and 30		*/


 **#===Figure 2: RCS-Cord Blood Pb-WM composite
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
graph drop _all
macro drop _all
do codes\Models_BiB_CF_CKAT_cord-blood.do
global model "$model_6"

*----->Defining
global expo Pb_c_c2						//Exposure
local ref_ptile 25						//Reference level in %ile
local nk 3								//No. of Knots
local knots 20 60 95					//Position of knots in %ile
global out CF_composite					//Outcome: OO
global iff if indicator_c_c==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-8(2)8, angle(horiz) format(%3.1fc) ) ///		
	xlabel(0(5)50, format(%9.0fc)) ytitle("Working Memory score, %") ///	
	xtitle("Cord blood lead (μg/L)", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(8 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc))) 				//Y2 scale
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_CoB_Pb-ComCF.gph", replace			
graph export "outputs\graphs\Pb_Manuscript\RCS_CoB_Pb-ComCF.tif", replace width(1200)

/*Lead, Cord Blood (μg/L) —— Composit Working Memory (7-10y), % 
 Knots position:               6.21   10.3   24.6
 Reference value:              25 %ile (6.66)
 P for overall association:   .078
 P for non-linearity:         .03
 N included in the analysis:   2446
 N excluded for the graph:     0 and 29		*/
 

 **#===Figure 3: RCS-Child Blood Pb-WM composite
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
graph drop _all
macro drop _all
do codes\Models_BiB_CF_CKAT_child-blood.do
global model "$model_5"

*----->Defining
global expo Pb_c_b2						//Exposure
local ref_ptile 25						//Reference level in %ile
local nk 3								//No. of Knots
local knots 20 60 95					//Position of knots in %ile
global out CF_composite					//Outcome: OO
global iff if indicator_c_b==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-8(2)8, angle(horiz) format(%3.1fc) ) ///		
	xlabel(0(5)40, format(%9.0fc)) ytitle("Working Memory score, %") ///	
	xtitle("Child blood lead (μg/L)", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(8 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc))) 				//Y2 scale
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-ComCF.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-ComCF.tif", replace width(1200)

/*Lead, Child Blood (μg/L) —— Composit Working Memory (7-10y), % 
 Knots position:               6.14   9.86   20.1
 Reference value:              25 %ile (6.62)
 P for overall association:   .018
 P for non-linearity:         .063
 N included in the analysis:   1064
 N excluded for the graph:     0 and 11		*/
 

 **#===Figure 4: RCS-Child Blood Pb-EA composite
*==Working directory
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
graph drop _all
macro drop _all
do codes\Models_BiB_EA_child-blood.do
global model "$model_5"

*----->Defining
global expo Pb_c_b2							//Exposure
local ref_ptile 15							//Reference level in %ile
local nk 3									//No. of Knots
local knots 10 50 90						//Position of knots in %ile
global out composite_KS1					//Outcome: OO
global iff if indicator_c_b==1				//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
ologit ${out} ${expo}_spl* $model $iff, or cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') ///
matknots(knots) eform gen(con hr lb ub)
_pctile ${expo}, p(0.01 99.0)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), scheme(s1mono) ///
	ylabel(0.25 0.33 0.5 0.67 1 1.5 2 3 4, angle(horiz) format(%3.2fc))  ///	//Y1 scale
	yscale(log range(0.25 4)) ytitle("OR for educational attainment") ///	
	xlabel(0(5)40, format(%9.0fc)) xtitle("Child blood lead (μg/L)", margin(medsmall)) ///	//X scale
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(1, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Odds Ratio") size(small)) ///
	text(4 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc))) 				//Y2 scale
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-ComEA.gph", replace 	
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-ComEA.tif", replace width(1200)

/*Lead, Child Blood (μg/L) —— Educational attainment (binary, KS1), 6-7 y 
 Knots position:               5.26   8.82   16.3
 Reference value:              15 %ile (5.73)
 P for overall association:   .102
 P for non-linearity:         .033
 N included in the analysis:   1051
 N excluded for the graph:     0 and 11		*/ 


**#===Figures S1-4
//Not applicable
//Note: Flow diagram  & DAGs

**#===Figure S5: Histogram All 
*Mother blood
summarize Pb_m_b2 if indicator_m_b==1, d
local m=r(p50)
local low=r(p25)
local high=r(p75)
twoway histogram Pb_m_b2 if indicator_m_b==1 & inrange(Pb_m_b2,0,100), start(0) color(orange%50)lcolor(orange%70) percent ylabel(0(10)40, nogrid) xtitle("Maternal blood lead (µg/L)") xlabel(0(10)100) || scatteri 0 `m' 1 `m', recast(line) yaxis(2) scale(0.8) ylabel(none, axis(2)) ytitle("", axis(2)) lc(cranberry) lp(dash) text(35 `m' `"Median (Q1-Q3) = `=string(`m',"%6.3g")' (`=string(`low',"%6.3g")'-`=string(`high',"%6.3g")')"', color(cranberry) placement(2)) legend(off) title("{bf:A}", position(11) size(medsmall)) name(Gr1, replace)
count if indicator_m_b ==1 & inrange(Pb_m_b2,100,2000)			//3

*Urine
summarize Pb_cre_urine if indicator_urine ==1, d
local m=r(p50)
local low=r(p25)
local high=r(p75)
twoway histogram Pb_cre_urine if indicator_urine ==1 & inrange(Pb_cre_urine,0,40), start(0) color(orange%50)lcolor(orange%70) percent ylabel(0(10)40, nogrid) xtitle("Maternal urine lead (μg/g Creatinine)") xlabel(0(5)40) || scatteri 0 `m' 1 `m', recast(line) yaxis(2) scale(0.8) ylabel(none, axis(2)) ytitle("", axis(2)) lc(cranberry) lp(dash) text(35 `m' `"Median (Q1-Q3) = `=string(`m',"%6.3g")' (`=string(`low',"%6.3g")'-`=string(`high',"%6.3g")')"', color(cranberry) placement(2)) legend(off) title("{bf:B}", position(11) size(medsmall)) name(Gr2, replace)
count if indicator_urine ==1 & inrange(Pb_cre_urine,40,2000)			//68

*Cord blood
summarize Pb_c_c2 if indicator_c_c==1, d
local m=r(p50)
local low=r(p25)
local high=r(p75)
twoway histogram Pb_c_c2 if indicator_c_c==1, start(0) color(orange%50)lcolor(orange%70) percent ylabel(0(10)40, nogrid) xtitle("Cord blood lead (μg/L)") xlabel(0(10)100) || scatteri 0 `m' 1 `m', recast(line) yaxis(2) scale(0.8) ylabel(none, axis(2)) ytitle("", axis(2)) lc(cranberry) lp(dash) text(35 `m' `"Median (Q1-Q3) = `=string(`m',"%6.3g")' (`=string(`low',"%6.3g")'-`=string(`high',"%6.3g")')"', color(cranberry) placement(2)) legend(off) title("{bf:C}", position(11) size(medsmall)) name(Gr3, replace)
count if indicator_c_c ==1 & inrange(Pb_c_c2,100,2000)			//0

*Child blood
summarize Pb_c_b2 if indicator_c_b==1, d
local m=r(p50)
local low=r(p25)
local high=r(p75)
twoway histogram Pb_c_b2 if indicator_c_b==1 & inrange(Pb_c_b2,0,100), start(0) color(orange%50)lcolor(orange%70) percent ylabel(0(10)40, nogrid) xtitle("Child blood lead (μg/L)") xlabel(0(10)100) || scatteri 0 `m' 1 `m', recast(line) yaxis(2) scale(0.8) ylabel(none, axis(2)) ytitle("", axis(2)) lc(cranberry) lp(dash) text(35 `m' `"Median (Q1-Q3) = `=string(`m',"%6.3g")' (`=string(`low',"%6.3g")'-`=string(`high',"%6.3g")')"', color(cranberry) placement(2)) legend(off) title("{bf:D}", position(11) size(medsmall)) name(Gr4, replace)
count if indicator_c_b ==1 & inrange(Pb_c_b2,100,2000)			//1

*Save
graph combine Gr1 Gr2 Gr3 Gr4, cols(2) 
graph export "outputs\graphs\Hist_Lead_allSamples.tif", replace width(1500)


**#===Figure S6: KDE Ethnicity 
* First store the variable label
local xlab1 : variable label lPb_m_b2
local xlab2 : variable label lPb_cre_urine
local xlab3 : variable label lPb_c_c2
local xlab4 : variable label lPb_c_b2
local eth1 : label (ethnicity_m) 1
local eth2 : label (ethnicity_m) 2

twoway ///
	kdensity lPb_m_b2 if ethnicity_m == 1 || ///
	kdensity lPb_m_b2 if ethnicity_m == 2, ///
	xtitle("`xlab1'") xlabel(0(1)5, format(%4.0fc) nogrid) ///
	ytitle("Probability density") ylabel(0(0.2)1, format(%4.1fc) nogrid) ///
	legend(order(1 "`eth1'" 2 "`eth2'") size(medsmall) position(1) ring(0)) ///
	title("{bf:A}", position(11) size(medsmall)) name(Gr1, replace)
twoway ///
	kdensity lPb_cre_urine if ethnicity_m==1 & indicator_urine==1 & inrange(lPb_cre_urine,-5,5) || ///
	kdensity lPb_cre_urine if ethnicity_m == 2 & indicator_urine==1 & inrange(lPb_cre_urine,-5,5), ///
	xtitle("`xlab2'") xlabel(0(1)5, format(%4.0fc) nogrid) ///
	ytitle("Probability density") ylabel(0(0.2)1, format(%4.1fc) nogrid) ///
	legend(order(1 "`eth1'" 2 "`eth2'") size(medsmall) position(1) ring(0)) ///
	title("{bf:B}", position(11) size(medsmall)) name(Gr2, replace)
twoway ///
	kdensity lPb_c_c2 if ethnicity_m == 1 || ///
	kdensity lPb_c_c2 if ethnicity_m == 2, ///
	xtitle("`xlab3'") xlabel(0(1)5, format(%4.0fc) nogrid) ///
	ytitle("Probability density") ylabel(0(0.2)1, format(%4.1fc) nogrid) ///
	legend(order(1 "`eth1'" 2 "`eth2'") size(medsmall) position(1) ring(0)) ///
	title("{bf:C}", position(11) size(medsmall)) name(Gr3, replace)
twoway ///
	kdensity lPb_c_b2 if ethnicity_m == 1 || ///
	kdensity lPb_c_b2 if ethnicity_m == 2, ///
	xtitle("`xlab4'") xlabel(0(1)5, format(%4.0fc) nogrid) ///
	ytitle("Probability density") ylabel(0(0.2)1, format(%4.1fc) nogrid) ///
	legend(order(1 "`eth1'" 2 "`eth2'") size(medsmall) position(1) ring(0)) ///
	title("{bf:D}", position(11) size(medsmall)) name(Gr4, replace)
	
graph combine Gr1 Gr2 Gr3 Gr4
graph export "outputs\graphs\KDE_Lead_Ethn_allSamples.tif", replace width(1500)


**#===Figure S7: RCS-Mother Blood Pb-CKAT

**#Figure S7a: RCS-Mother Blood Pb-Tracking
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
graph drop _all
macro drop _all
do codes\Models_BiB_CF_CKAT_mother-blood.do
global model "$model_6"


*----->Defining
global expo Pb_m_b2						//Exposure
local ref_ptile 15						//Reference level in %ile
local nk 3								//No. of Knots
local knots 10 50 90					//Position of knots in %ile
global out Rmedian_RMSE					//Outcome: OO
global iff if indicator_m_b==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-0.01(0.002)0.01, angle(horiz) format(%4.3fc) ) ///		
	xlabel(0(5)55, format(%9.0fc)) ytitle("Tracking mean difference") ///	
	xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(0.01 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			//Y2 scale
	title("{bf:A}", position(11) size(medsmall)) name(Gr1, replace))
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Gr1 "outputs\graphs\Pb_Manuscript\RCS_MoB_Pb-Tracking.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_MoB_Pb-Tracking.tif", replace width(1200)

/*Lead, Maternal Blood (μg/L) —— Tracking (CKAT)_reciprocal, 7-10 y 
 Knots position:               6.01   10.8     23
 Reference value:              15 %ile (6.69)
 P for overall association:   .044
 P for non-linearity:         .017
 N included in the analysis:   2503
 N excluded for the graph:     0 and 30		*/


**#Figure S7b: RCS-Mother Blood Pb-Aiming
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
macro drop _all
do codes\Models_BiB_CF_CKAT_mother-blood.do
global model "$model_6"


*----->Defining
global expo Pb_m_b2						//Exposure
local ref_ptile 25						//Reference level in %ile
local nk 3								//No. of Knots
local knots 20 60 95					//Position of knots in %ile
global out Rmedian_PLT					//Outcome: OO
global iff if indicator_m_b==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-0.04(0.01)0.04, angle(horiz) format(%4.2fc) ) ///		
	xlabel(0(5)55, format(%9.0fc)) ytitle("Aiming mean difference") ///	
	xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(0.04 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///		//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			//Y2 scale
	title("{bf:B}", position(11) size(medsmall)) name(Gr2, replace))
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Gr2 "outputs\graphs\Pb_Manuscript\RCS_MoB_Pb-Aiming.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_MoB_Pb-Aiming.tif", replace width(1200)

/*Lead, Maternal Blood (μg/L) —— Aiming (CKAT)_reciprocal, 7-10 y 
 Knots position:               7.24   12.2   30.1
 Reference value:              25 %ile (7.88)
 P for overall association:   .016
 P for non-linearity:         .014
 N included in the analysis:   2504
 N excluded for the graph:     0 and 30		*/
 
 
**#Figure S7c: RCS-Mother Blood Pb-Steering
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
macro drop _all
do codes\Models_BiB_CF_CKAT_mother-blood.do
global model "$model_6"


*----->Defining
global expo Pb_m_b2						//Exposure
local ref_ptile 15						//Reference level in %ile
local nk 3								//No. of Knots
local knots 10 50 90					//Position of knots in %ile
global out Rmedian_pPA					//Outcome: OO
global iff if indicator_m_b==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-0.04(0.01)0.04, angle(horiz) format(%4.2fc) ) ///		
	xlabel(0(5)55, format(%9.0fc)) ytitle("Steering mean difference") ///	
	xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(0.04 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///		//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			//Y2 scale
	title("{bf:C}", position(11) size(medsmall)) name(Gr3, replace))
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Gr3 "outputs\graphs\Pb_Manuscript\RCS_MoB_Pb-Steering.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_MoB_Pb-Steering.tif", replace width(1200)

/*Lead, Maternal Blood (μg/L) —— Steering (CKAT)_reciprocal, 7-10 y 
 Knots position:               6.01   10.8     23
 Reference value:              15 %ile (6.69)
 P for overall association:   .83
 P for non-linearity:         .865
 N included in the analysis:   2504
 N excluded for the graph:     0 and 30		*/
 
 
*Combine
graph combine Gr1 Gr2 Gr3, iscale(0.6) 
graph export "outputs\graphs\Pb_Manuscript\RCS_MoB_Pb-CKAT_3Combined.tif", replace width(1200)


**#===Figure S8: RCS-Cord Blood Pb-WM

**#Figure S8a: RCS-Cord Blood Pb-BDR
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
graph drop _all
macro drop _all
do codes\Models_BiB_CF_CKAT_cord-blood.do
global model "$model_6"

*----->Defining
global expo Pb_c_c2						//Exposure
local ref_ptile 15						//Reference level in %ile
local nk 3								//No. of Knots
local knots 20 60 95					//Position of knots in %ile
global out bdr_summary_percent			//Outcome: OO
global iff if indicator_c_c==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-8(2)8, angle(horiz) format(%3.1fc) ) ///		
	xlabel(0(5)50, format(%9.0fc)) ytitle("BDR mean difference, %") ///	
	xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(8 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			
	title("{bf:A}", position(11) size(medsmall)) name(Gr1, replace))
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_CoB_Pb-BDR.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_CoB_Pb-BDR.tif", replace width(1500)

/*Lead, Cord Blood (μg/L) —— Backward Digit Recall (CF)_percent, 7-10 y 
 Knots position:               6.21   10.3   24.6
 Reference value:              15 %ile (5.70)
 P for overall association:   .095
 P for non-linearity:         .03
 N included in the analysis:   2451
 N excluded for the graph:     0 and 29		*/
 

**#Figure S8b: RCS-Cord Blood Pb-FDR
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
macro drop _all
do codes\Models_BiB_CF_CKAT_cord-blood.do
global model "$model_6"

*----->Defining
global expo Pb_c_c2						//Exposure
local ref_ptile 15						//Reference level in %ile
local nk 3								//No. of Knots
local knots 10 50 90					//Position of knots in %ile
global out fdr_summary_percent			//Outcome: OO
global iff if indicator_c_c==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-8(2)8, angle(horiz) format(%3.1fc) ) ///		
	xlabel(0(5)50, format(%9.0fc)) ytitle("FDR mean difference, %") ///	
	xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(8 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			
	title("{bf:B}", position(11) size(medsmall)) name(Gr2, replace))
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_CoB_Pb-FDR.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_CoB_Pb-FDR.tif", replace width(1500)

/*Lead, Cord Blood (μg/L) —— Forward Digit Recall (CF)_percent, 7-10 y 
 Knots position:               5.07   9.13   19.1
 Reference value:              15 %ile (5.70)
 P for overall association:   .559
 P for non-linearity:         .323
 N included in the analysis:   2456
 N excluded for the graph:     0 and 29		*/
 
 
**#Figure S8c: RCS-Cord Blood Pb-Corsi
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
macro drop _all
do codes\Models_BiB_CF_CKAT_cord-blood.do
global model "$model_6"

*----->Defining
global expo Pb_c_c2						//Exposure
local ref_ptile 15						//Reference level in %ile
local nk 3								//No. of Knots
local knots 10 50 90					//Position of knots in %ile
global out corsi_summary_percent		//Outcome: OO
global iff if indicator_c_c==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-8(2)8, angle(horiz) format(%3.1fc) ) ///		
	xlabel(0(5)50, format(%9.0fc)) ytitle("Corsi mean difference, %") ///	
	xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(8 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			
	title("{bf:C}", position(11) size(medsmall)) name(Gr3, replace))
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_CoB_Pb-Corsi.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_CoB_Pb-Corsi.tif", replace width(1500)

/*Lead, Cord Blood (μg/L) —— Corsi (CF)_percent, 7-10 y 
 Knots position:               5.07   9.13   19.1
 Reference value:              15 %ile (5.70)
 P for overall association:   .024
 P for non-linearity:         .073
 N included in the analysis:   2454
 N excluded for the graph:     0 and 29		*/
 
*Combine
graph combine Gr1 Gr2 Gr3, iscale(0.6) 
graph export "outputs\graphs\Pb_Manuscript\RCS_CoB_Pb-WM_3Combined.tif", replace width(1500)


**#===Figure S9: RCS-Child Blood Pb-WM

**#Figure S9a: RCS-Child Blood Pb-BDR
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
graph drop _all
macro drop _all
do codes\Models_BiB_CF_CKAT_child-blood.do
global model "$model_5"

*----->Defining
global expo Pb_c_b2						//Exposure
local ref_ptile 25						//Reference level in %ile
local nk 3								//No. of Knots
local knots 20 60 95					//Position of knots in %ile
global out bdr_summary_percent			//Outcome: OO
global iff if indicator_c_b==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-8(2)8, angle(horiz) format(%3.1fc) ) ///		
	xlabel(0(5)40, format(%9.0fc)) ytitle("BDR mean difference, %") ///	
	xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(8 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			
	title("{bf:A}", position(11) size(medsmall)) name(Gr1, replace))
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-BDR.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-BDR.tif", replace width(1500)

/*Lead, Child Blood (μg/L) —— Backward Digit Recall (CF)_percent, 7-10 y 
 Knots position:               6.14   9.86   20.1
 Reference value:              25 %ile (6.62)
 P for overall association:   .001
 P for non-linearity:         .001
 N included in the analysis:   1064
 N excluded for the graph:     0 and 11		*/
 

**#Figure S9b: RCS-Child Blood Pb-FDR
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
macro drop _all
do codes\Models_BiB_CF_CKAT_child-blood.do
global model "$model_5"

*----->Defining
global expo Pb_c_b2						//Exposure
local ref_ptile 15						//Reference level in %ile
local nk 3								//No. of Knots
local knots 10 50 90					//Position of knots in %ile
global out fdr_summary_percent			//Outcome: OO
global iff if indicator_c_b==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-8(2)8, angle(horiz) format(%3.1fc) ) ///		
	xlabel(0(5)40, format(%9.0fc)) ytitle("FDR mean difference, %") ///	
	xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(8 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			
	title("{bf:B}", position(11) size(medsmall)) name(Gr2, replace))
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-FDR.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-FDR.tif", replace width(1500)

/*Lead, Child Blood (μg/L) —— Forward Digit Recall (CF)_percent, 7-10 y 
 Knots position:               5.26   8.82   16.3
 Reference value:              15 %ile (5.73)
 P for overall association:   .035
 P for non-linearity:         .323
 N included in the analysis:   1064
 N excluded for the graph:     0 and 11		*/
 
 
**#Figure S9c: RCS-Child Blood Pb-Corsi
*==Working directory.
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
macro drop _all
do codes\Models_BiB_CF_CKAT_child-blood.do
global model "$model_5"

*----->Defining
global expo Pb_c_b2						//Exposure
local ref_ptile 15						//Reference level in %ile
local nk 3								//No. of Knots
local knots 10 50 90					//Position of knots in %ile
global out corsi_summary_percent		//Outcome: OO
global iff if indicator_c_b==1			//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
regress ${out} ${expo}_spl* $model $iff, cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') matknots(knots) gen(con hr lb ub)
_pctile ${expo}, p(0.01 99)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), ///
	scheme(s1mono) ylabel(-8(2)8, angle(horiz) format(%3.1fc) ) ///		
	xlabel(0(5)40, format(%9.0fc)) ytitle("Corsi mean difference, %") ///	
	xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(0, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Regression coefficient (β)") size(small)) ///
	text(8 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			
	title("{bf:C}", position(11) size(medsmall)) name(Gr3, replace))
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-Corsi.gph", replace				
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-Corsi.tif", replace width(1500)

/*Lead, Child Blood (μg/L) —— Corsi (CF)_percent, 7-10 y 
 Knots position:               5.26   8.82   16.3
 Reference value:              15 %ile (5.73)
 P for overall association:   .756
 P for non-linearity:         .895
 N included in the analysis:   1064
 N excluded for the graph:     0 and 11		*/
 
*Combine
graph combine Gr1 Gr2 Gr3, iscale(0.6) 
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-WM_3Combined.tif", replace width(1500)


**#===Figure S10: RCS-Child Blood Pb-EA
 
**#Figure S10a: RCS-Child Blood Pb-Science
*==Working directory
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
graph drop _all
macro drop _all
do codes\Models_BiB_EA_child-blood.do
global model "$model_5"

*----->Defining
global expo Pb_c_b2							//Exposure
local ref_ptile 15							//Reference level in %ile
local nk 3									//No. of Knots
local knots 10 50 90						//Position of knots in %ile
global out science							//Outcome: OO
global iff if indicator_c_b==1				//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
ologit ${out} ${expo}_spl* $model $iff, or cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') ///
matknots(knots) eform gen(con hr lb ub)
_pctile ${expo}, p(0.01 99.0)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), scheme(s1mono) ///
	ylabel(0.25 0.33 0.5 0.67 1 1.5 2 3 4, angle(horiz) format(%3.2fc))  ///	
	yscale(log range(0.25 4)) ytitle("OR for science at/above standard") ///	
	xlabel(0(5)40, format(%9.0fc)) xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(1, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Odds Ratio") size(small)) ///
	text(4 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			
	title("{bf:A}", position(11) size(medsmall)) name(Gr1, replace)) 			
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-Science.gph", replace 	
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-Science.tif", replace width(1500)

/*Lead, Child Blood (μg/L) —— Science (KS1), 6-7 y 
 Knots position:               5.26   8.82   16.3
 Reference value:              15 %ile (5.73)
 P for overall association:   .404
 P for non-linearity:         .188
 N included in the analysis:   1054
 N excluded for the graph:     0 and 11		*/ 
 
 
**#Figure S10b: RCS-Child Blood Pb-Reading
*==Working directory
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
macro drop _all
do codes\Models_BiB_EA_child-blood.do
global model "$model_5"

*----->Defining
global expo Pb_c_b2							//Exposure
local ref_ptile 15							//Reference level in %ile
local nk 3									//No. of Knots
local knots 10 50 90						//Position of knots in %ile
global out reading							//Outcome: OO
global iff if indicator_c_b==1				//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
ologit ${out} ${expo}_spl* $model $iff, or cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') ///
matknots(knots) eform gen(con hr lb ub)
_pctile ${expo}, p(0.01 99.0)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), scheme(s1mono) ///
	ylabel(0.25 0.33 0.5 0.67 1 1.5 2 3 4, angle(horiz) format(%3.2fc))  ///	
	yscale(log range(0.25 4)) ytitle("OR for reading at/above standard") ///	
	xlabel(0(5)40, format(%9.0fc)) xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(1, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Odds Ratio") size(small)) ///
	text(4 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			
	title("{bf:B}", position(11) size(medsmall)) name(Gr2, replace))
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-Reading.gph", replace 	
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-Reading.tif", replace width(1500)

/*Lead, Child Blood (μg/L) —— Reading (KS1), 6-7 y 
 Knots position:               5.26   8.82   16.3
 Reference value:              15 %ile (5.73)
 P for overall association:   .062
 P for non-linearity:         .036
 N included in the analysis:   1053
 N excluded for the graph:     0 and 11		*/ 


**#Figure S10c: RCS-Child Blood Pb-Writing
*==Working directory
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
macro drop _all
do codes\Models_BiB_EA_child-blood.do
global model "$model_5"

*----->Defining
global expo Pb_c_b2							//Exposure
local ref_ptile 15							//Reference level in %ile
local nk 3									//No. of Knots
local knots 10 50 90						//Position of knots in %ile
global out writing							//Outcome: OO
global iff if indicator_c_b==1				//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
ologit ${out} ${expo}_spl* $model $iff, or cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') ///
matknots(knots) eform gen(con hr lb ub)
_pctile ${expo}, p(0.01 99.0)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), scheme(s1mono) ///
	ylabel(0.25 0.33 0.5 0.67 1 1.5 2 3 4, angle(horiz) format(%3.2fc))  ///	
	yscale(log range(0.25 4)) ytitle("OR for writing at/above standard") ///	
	xlabel(0(5)40, format(%9.0fc)) xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(1, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Odds Ratio") size(small)) ///
	text(4 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			
	title("{bf:C}", position(11) size(medsmall)) name(Gr3, replace)) 				//Y2 scale
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-Writing.gph", replace 	
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-Writing.tif", replace width(1500)

/*Lead, Child Blood (μg/L) —— Writing (KS1), 6-7 y 
 Knots position:               5.26   8.82   16.3
 Reference value:              15 %ile (5.73)
 P for overall association:   .039
 P for non-linearity:         .011
 N included in the analysis:   1051
 N excluded for the graph:     0 and 11		*/ 

 
 
**#Figure S10d: RCS-Child Blood Pb-Maths
*==Working directory
/*hmy431*/ cd "C:\Users\hmy431\Queen Mary, University of London\MRC_ToxicMetals - Documents\BiB"
*==Dataset
use "data\master.dta", clear
*==Model
macro drop _all
do codes\Models_BiB_EA_child-blood.do
global model "$model_5"

*----->Defining
global expo Pb_c_b2							//Exposure
local ref_ptile 15							//Reference level in %ile
local nk 3									//No. of Knots
local knots 10 50 90						//Position of knots in %ile
global out maths							//Outcome: OO
global iff if indicator_c_b==1				//if clause
*----->Run
replace ${expo} = float(${expo})
replace ${expo} = round(${expo},0.01)
global expolbl: variable label ${expo}		
global outlbl: variable label ${out}	
_pctile ${expo} $iff, p(`knots') 
quietly forv i=1/`nk' {
	local knot`i' : display %6.3g r(r`i')
	local knotn `knotn' `knot`i''
}
mkspline ${expo}_spl=${expo} $iff, knots(`knotn') cubic displayknots
mat knots = r(knots)
ologit ${out} ${expo}_spl* $model $iff, or cformat(%9.2f) 
local nn=e(N)
testparm ${expo}_spl* 				
local poa=round(r(p), 0.001)
local nkm1 = `nk' - 1
quietly forv i=2/`nkm1' {
	local splist `splist' ${expo}_spl`i'
}
testparm `splist' 				
local pnl=round(r(p), 0.001) 
_pctile ${expo}, p(`ref_ptile')
local p_temp = r(r1)
gen diff=abs(${expo}-`p_temp')
gsort diff
local ref = ${expo}[_n==1]
quietly levelsof ${expo}
quietly xbrcspline ${expo}_spl, values(`r(levels)') ref(`ref') ///
matknots(knots) eform gen(con hr lb ub)
_pctile ${expo}, p(0.01 99.0)				//To drop extremes//
local cut_lo = r(r1)
local cut_hi = r(r2)
quietly count $iff & ${expo}<`cut_lo' & !missing(${expo})
local Ncutlo = r(N)
quietly count $iff & ${expo}>`cut_hi' & !missing(${expo})
local Ncuthi = r(N)
sum ${expo} $iff, d
local med=r(p50)
*----->Graph
twoway  ///
|| (line lb ub hr con if inrange(con,`cut_lo',`cut_hi'), ///
	lp(- - l) lc(cranberry*0.6 cranberry*0.6 maroon) yaxis(1)), scheme(s1mono) ///
	ylabel(0.25 0.33 0.5 0.67 1 1.5 2 3 4, angle(horiz) format(%3.2fc))  ///	
	yscale(log range(0.25 4)) ytitle("OR for maths at/above standard") ///	
	xlabel(0(5)40, format(%9.0fc)) xtitle("${expolbl}", margin(medsmall)) ///
	xline(`med', lc(blue*0.4) lw(thin) lp(shortdash))  ///
	yline(1, lc(gs12) lw(thin)) plotregion(lcolor(none)) ///
	legend(cols(1) region(fcolor(white) lcolor(none)) position(1) ring(0) ///
	order( 2 "Upper and lower band 95% CI" 3 "Odds Ratio") size(small)) ///
	text(4 `med' "Median", place(c) size(vsmall) color(blue*0.5) ///			//Median
	box bcolor(white) margin(t+5 b+1)) ///										
|| (hist ${expo} if inrange(${expo},`cut_lo',`cut_hi'), ///
	percent bin(30) lwidth(vthin) yaxis(2) fcolor(none) /// 
	lcolor(gs12) ytitle("Proportion of Population (%)", ///
	axis(2)) ylabel(0(5)40, axis(2) angle(horiz) format(%2.0fc)) ///			
	title("{bf:D}", position(11) size(medsmall)) name(Gr4, replace)) 				//Y2 scale
drop ${expo}_spl* diff con hr lb ub
di ""	////
	_newline "${expolbl} —— ${outlbl} "      				///
	_newline " Knots position:        	 " "`knotn'"  	///
	_newline " Reference value: 		 " `ref_ptile' " %ile" " (" %4.2f `ref' ")" ///
	_newline " P for overall association: 	" `poa'   	///
	_newline " P for non-linearity: 	" `pnl'			///
	_newline " N included in the analysis:	 " `nn'		///
	_newline " N excluded for the graph:	 "	 "`Ncutlo' and `Ncuthi'"  

graph save Graph "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-Maths.gph", replace 	
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-Maths.tif", replace width(1500)

/*Lead, Child Blood (μg/L) —— Maths (KS1), 6-7 y 
 Knots position:               5.26   8.82   16.3
 Reference value:              15 %ile (5.73)
 P for overall association:   .316
 P for non-linearity:         .2
 N included in the analysis:   1053
 N excluded for the graph:     0 and 11		*/ 
 
 
*Combine
graph combine Gr1 Gr2 Gr3 Gr4, iscale(0.6) 
graph export "outputs\graphs\Pb_Manuscript\RCS_ChiB_Pb-EA_4Combined.tif", replace width(1500)




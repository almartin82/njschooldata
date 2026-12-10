# Package index

## Enrollment Data

Functions for fetching and processing NJ school enrollment data

- [`fetch_enr()`](https://almartin82.github.io/njschooldata/reference/fetch_enr.md)
  : Gets and processes a NJ enrollment file
- [`fetch_enr_cached()`](https://almartin82.github.io/njschooldata/reference/fetch_enr_cached.md)
  : Fetch enrollment data with caching
- [`fetch_enr_years()`](https://almartin82.github.io/njschooldata/reference/fetch_enr_years.md)
  : Fetch multiple years of enrollment data with progress
- [`get_available_years()`](https://almartin82.github.io/njschooldata/reference/get_available_years.md)
  : Get available end years under default selectors
- [`get_data_registry()`](https://almartin82.github.io/njschooldata/reference/get_data_registry.md)
  : What this package holds, serves and is missing, by family and year
- [`tidy_enr()`](https://almartin82.github.io/njschooldata/reference/tidy_enr.md)
  : Tidy enrollment data
- [`enr_grade_aggs()`](https://almartin82.github.io/njschooldata/reference/enr_grade_aggs.md)
  : Custom Enrollment Grade Level Aggregates
- [`id_enr_aggs()`](https://almartin82.github.io/njschooldata/reference/id_enr_aggs.md)
  : Identify enrollment aggregation levels
- [`attach_nces_ids()`](https://almartin82.github.io/njschooldata/reference/attach_nces_ids.md)
  : Attach federal NCES ids to an enrollment data frame

## Assessment Data (NJSLA/PARCC)

Functions for NJSLA (2019+) and PARCC (2015-2018) assessment results

- [`fetch_parcc()`](https://almartin82.github.io/njschooldata/reference/fetch_parcc.md)
  : Gets and cleans up a PARCC data file
- [`fetch_all_parcc()`](https://almartin82.github.io/njschooldata/reference/fetch_all_parcc.md)
  : Fetch all PARCC results
- [`fetch_all_parcc_with_progress()`](https://almartin82.github.io/njschooldata/reference/fetch_all_parcc_with_progress.md)
  : Fetch all PARCC/NJSLA results with progress
- [`fetch_njgpa()`](https://almartin82.github.io/njschooldata/reference/fetch_njgpa.md)
  : Fetch NJGPA (NJ Graduation Proficiency Assessment) data
- [`fetch_all_njgpa()`](https://almartin82.github.io/njschooldata/reference/fetch_all_njgpa.md)
  : Fetch all NJGPA results
- [`fetch_access()`](https://almartin82.github.io/njschooldata/reference/fetch_access.md)
  : Fetch ACCESS for ELLs data
- [`fetch_all_access()`](https://almartin82.github.io/njschooldata/reference/fetch_all_access.md)
  : Fetch all ACCESS for ELLs results
- [`parcc_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/parcc_aggregate_calcs.md)
  : Aggregate multiple PARCC rows and produce summary statistics
- [`parcc_percentile_rank()`](https://almartin82.github.io/njschooldata/reference/parcc_percentile_rank.md)
  : Assessment proficiency percentile rank
- [`parcc_perf_level_counts()`](https://almartin82.github.io/njschooldata/reference/parcc_perf_level_counts.md)
  : PARCC counts by performance level
- [`tidy_parcc_subgroup()`](https://almartin82.github.io/njschooldata/reference/tidy_parcc_subgroup.md)
  : Tidy PARCC subgroup names

## Assessment Data (Legacy - NJASK/HSPA/GEPA)

Functions for historical NJ assessment data (2004-2014)

- [`fetch_old_nj_assess()`](https://almartin82.github.io/njschooldata/reference/fetch_old_nj_assess.md)
  : a simplified interface into NJ assessment data
- [`fetch_njask()`](https://almartin82.github.io/njschooldata/reference/fetch_njask.md)
  : gets and processes a NJASK file
- [`fetch_hspa()`](https://almartin82.github.io/njschooldata/reference/fetch_hspa.md)
  : gets and processes a HSPA file
- [`fetch_gepa()`](https://almartin82.github.io/njschooldata/reference/fetch_gepa.md)
  : gets and processes a GEPA file
- [`tidy_nj_assess()`](https://almartin82.github.io/njschooldata/reference/tidy_nj_assess.md)
  : tidies NJ assessment data

## Graduation Data

Functions for graduation rates and counts

- [`fetch_grad_rate()`](https://almartin82.github.io/njschooldata/reference/fetch_grad_rate.md)
  : Fetch Grad Rate
- [`fetch_grad_count()`](https://almartin82.github.io/njschooldata/reference/fetch_grad_count.md)
  : Fetch Grad Counts
- [`fetch_6yr_grad_rate()`](https://almartin82.github.io/njschooldata/reference/fetch_6yr_grad_rate.md)
  : Fetch 6-Year Graduation Rate data
- [`fetch_all_6yr_grad_rate()`](https://almartin82.github.io/njschooldata/reference/fetch_all_6yr_grad_rate.md)
  : Fetch all 6-Year Graduation Rate data
- [`id_grad_aggs()`](https://almartin82.github.io/njschooldata/reference/id_grad_aggs.md)
  : Identify graduation aggregation levels
- [`grate_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/grate_aggregate_calcs.md)
  : Aggregate multiple grad rate rows and produce summary statistics
- [`gcount_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/gcount_aggregate_calcs.md)
  : Aggregate multiple grad count rows and produce summary statistics
- [`grate_percentile_rank()`](https://almartin82.github.io/njschooldata/reference/grate_percentile_rank.md)
  : Graduation rate percentile rank
- [`grate_validation_summary()`](https://almartin82.github.io/njschooldata/reference/grate_validation_summary.md)
  : Get graduation rate validation summary
- [`recover_suppressed_grate()`](https://almartin82.github.io/njschooldata/reference/recover_suppressed_grate.md)
  : Recover suppressed district graduation rates from school data

## Chronic Absence

Cross-state standard interface for chronic absenteeism data

- [`fetch_absence()`](https://almartin82.github.io/njschooldata/reference/fetch_absence.md)
  : Fetch Chronic Absenteeism Data (Cross-State Standard)
- [`fetch_absence_multi()`](https://almartin82.github.io/njschooldata/reference/fetch_absence_multi.md)
  : Fetch Chronic Absenteeism Data for Multiple Years
- [`tidy_absence()`](https://almartin82.github.io/njschooldata/reference/tidy_absence.md)
  : Tidy chronic absenteeism data

## School Performance Reports (SPR)

Functions for SPR database data (2017-2025)

- [`fetch_spr_data()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_data.md)
  : Fetch SPR Data (raw sheet reader)
- [`list_spr_sheets()`](https://almartin82.github.io/njschooldata/reference/list_spr_sheets.md)
  : List Available SPR Sheets
- [`fetch_chronic_absenteeism()`](https://almartin82.github.io/njschooldata/reference/fetch_chronic_absenteeism.md)
  : Fetch Chronic Absenteeism Data
- [`fetch_absenteeism_by_grade()`](https://almartin82.github.io/njschooldata/reference/fetch_absenteeism_by_grade.md)
  : Fetch Absenteeism by Grade
- [`fetch_days_absent()`](https://almartin82.github.io/njschooldata/reference/fetch_days_absent.md)
  : Fetch Days Absent Data
- [`fetch_sat_participation()`](https://almartin82.github.io/njschooldata/reference/fetch_sat_participation.md)
  : Fetch SAT/ACT/PSAT Participation Data
- [`fetch_sat_performance()`](https://almartin82.github.io/njschooldata/reference/fetch_sat_performance.md)
  : Fetch SAT/ACT/PSAT Performance Data
- [`fetch_ap_participation()`](https://almartin82.github.io/njschooldata/reference/fetch_ap_participation.md)
  : Fetch AP/IB Participation and Performance Data
- [`fetch_ap_performance()`](https://almartin82.github.io/njschooldata/reference/fetch_ap_performance.md)
  : Fetch AP/IB Performance Data (Alias)
- [`fetch_ib_participation()`](https://almartin82.github.io/njschooldata/reference/fetch_ib_participation.md)
  : Fetch IB Participation Data
- [`fetch_advanced_course_access()`](https://almartin82.github.io/njschooldata/reference/fetch_advanced_course_access.md)
  : Fetch Advanced-Coursework Access & Equity Data
- [`fetch_postsecondary_enrollment()`](https://almartin82.github.io/njschooldata/reference/fetch_postsecondary_enrollment.md)
  : Fetch Postsecondary Enrollment Rates from SPR Databases
- [`fetch_cte_participation()`](https://almartin82.github.io/njschooldata/reference/fetch_cte_participation.md)
  : Fetch CTE Participation Data
- [`fetch_industry_credentials()`](https://almartin82.github.io/njschooldata/reference/fetch_industry_credentials.md)
  : Fetch Industry Valued Credentials Data
- [`fetch_work_based_learning()`](https://almartin82.github.io/njschooldata/reference/fetch_work_based_learning.md)
  : Fetch Work-Based Learning Data
- [`fetch_apprenticeship_data()`](https://almartin82.github.io/njschooldata/reference/fetch_apprenticeship_data.md)
  : Fetch Apprenticeship Data
- [`fetch_biliteracy_seal()`](https://almartin82.github.io/njschooldata/reference/fetch_biliteracy_seal.md)
  : Fetch Seal of Biliteracy Data
- [`fetch_biliteracy_summary()`](https://almartin82.github.io/njschooldata/reference/fetch_biliteracy_summary.md)
  : Fetch Seal-of-Biliteracy Summary (2024-25)
- [`fetch_biliteracy_trends()`](https://almartin82.github.io/njschooldata/reference/fetch_biliteracy_trends.md)
  : Fetch Seal-of-Biliteracy Multi-Year Trend (2024-25)
- [`fetch_biliteracy_by_group()`](https://almartin82.github.io/njschooldata/reference/fetch_biliteracy_by_group.md)
  : Fetch Seal-of-Biliteracy Seal-Earning Rate by Student Group
  (2024-25)
- [`fetch_violence_vandalism_hib()`](https://almartin82.github.io/njschooldata/reference/fetch_violence_vandalism_hib.md)
  : Fetch Violence/Vandalism/HIB Data
- [`fetch_restraint_seclusion()`](https://almartin82.github.io/njschooldata/reference/fetch_restraint_seclusion.md)
  : Fetch Restraint & Seclusion Incidents (school-level)
- [`fetch_disciplinary_removals()`](https://almartin82.github.io/njschooldata/reference/fetch_disciplinary_removals.md)
  : Fetch Disciplinary Removals Data
- [`fetch_teacher_experience()`](https://almartin82.github.io/njschooldata/reference/fetch_teacher_experience.md)
  : Fetch Teacher Experience Data
- [`fetch_staff_evaluations()`](https://almartin82.github.io/njschooldata/reference/fetch_staff_evaluations.md)
  : Fetch Summative Educator Evaluation Rating Distributions
- [`fetch_certificated_staff()`](https://almartin82.github.io/njschooldata/reference/fetch_certificated_staff.md)
  : Fetch Certificated-Staff FTE Counts (position x race x gender)
- [`fetch_staff_demographics()`](https://almartin82.github.io/njschooldata/reference/fetch_staff_demographics.md)
  : Fetch Staff Demographics Data
- [`fetch_staff_ratios()`](https://almartin82.github.io/njschooldata/reference/fetch_staff_ratios.md)
  : Fetch Student-Staff Ratio Data
- [`fetch_spr_admin_experience()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_admin_experience.md)
  : Fetch Administrator Experience
- [`fetch_spr_staff_counts()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_staff_counts.md)
  : Fetch Staff Counts
- [`fetch_spr_staff_demo_subject()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_staff_demo_subject.md)
  : Fetch Teacher Demographics by Subject Area
- [`fetch_spr_staff_education()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_staff_education.md)
  : Fetch Teacher and Administrator Education
- [`fetch_spr_staff_retention()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_staff_retention.md)
  : Fetch Teacher and Administrator One-Year Retention
- [`fetch_spr_teacher_exp_subject()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_teacher_exp_subject.md)
  : Fetch Teacher Experience by Subject Area
- [`fetch_spr_educator_equity()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_educator_equity.md)
  : Fetch Statewide Educator Equity Metrics
- [`fetch_dropout_rates()`](https://almartin82.github.io/njschooldata/reference/fetch_dropout_rates.md)
  : Fetch Dropout Rate Data
- [`fetch_essa_status()`](https://almartin82.github.io/njschooldata/reference/fetch_essa_status.md)
  : Fetch ESSA Accountability Status
- [`fetch_spr_essa_targets()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_essa_targets.md)
  : Fetch ESSA Long-Term-Goal Targets
- [`fetch_spr_accountability_summative()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_accountability_summative.md)
  : Fetch ESSA Summative Accountability Scores
- [`fetch_spr_tsi()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_tsi.md)
  : Fetch Targeted Support and Improvement (TSI) Identification
- [`fetch_spr_essa_status_counts()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_essa_status_counts.md)
  : Fetch ESSA Accountability Status Counts (district/state)
- [`fetch_spr_grad_pathways()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_grad_pathways.md)
  : Fetch Graduation Pathways
- [`fetch_spr_home_language()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_home_language.md)
  : Fetch Enrollment by Home Language
- [`fetch_spr_naep()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_naep.md)
  : Fetch NAEP Achievement Results
- [`fetch_spr_proficiency_by_test()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_proficiency_by_test.md)
  : Fetch NJSLA Proficiency by Test Variant
- [`fetch_spr_science_grade()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_science_grade.md)
  : Fetch NJSLA Science Proficiency by Grade
- [`fetch_spr_elp_progress()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_elp_progress.md)
  : Fetch Progress Toward English Language Proficiency
- [`fetch_spr_grad_cohort()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_grad_cohort.md)
  : Fetch Graduation Cohort Profile (4/5/6-Year)
- [`fetch_spr_fed_grad()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_fed_grad.md)
  : Fetch Federally Reported Graduation Rates (ESSA ACGR)
- [`fetch_sgp()`](https://almartin82.github.io/njschooldata/reference/fetch_sgp.md)
  : Fetch Student Growth Percentile (SGP) Data
- [`fetch_school_day()`](https://almartin82.github.io/njschooldata/reference/fetch_school_day.md)
  : Fetch School-Day Length & Instructional Time
- [`fetch_device_ratios()`](https://almartin82.github.io/njschooldata/reference/fetch_device_ratios.md)
  : Fetch Student-to-Device Ratios
- [`fetch_math_course_enrollment()`](https://almartin82.github.io/njschooldata/reference/fetch_math_course_enrollment.md)
  : Fetch Math Course Enrollment Data

## School/District Directories

Functions for school and district metadata

- [`fetch_directory()`](https://almartin82.github.io/njschooldata/reference/fetch_directory.md)
  : Fetch the current New Jersey education directory
  (directory-contract/v1)
- [`get_school_directory()`](https://almartin82.github.io/njschooldata/reference/get_school_directory.md)
  : Get the current NJ school directory
- [`get_district_directory()`](https://almartin82.github.io/njschooldata/reference/get_district_directory.md)
  : Get the current NJ district directory

## Charter Aggregations

Functions for charter school sector aggregations

- [`charter_sector_enr_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_enr_aggs.md)
  : Calculate Charter Sector Enrollment Aggregates
- [`charter_sector_gcount_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_gcount_aggs.md)
  : Calculate Charter Sector Grad Count aggregates
- [`charter_sector_grate_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_grate_aggs.md)
  : Calculate Charter Sector Grad Rate aggregates
- [`charter_sector_matric_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_matric_aggs.md)
  : Calculate Charter Sector postsecondary matriculation aggregates
- [`charter_sector_parcc_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_parcc_aggs.md)
  : Calculate Charter Sector PARCC aggregates
- [`charter_sector_spec_pop_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_spec_pop_aggs.md)
  : Calculate Charter Sector Special Populations Aggregates
- [`charter_sector_sped_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_sped_aggs.md)
  : Calculate Charter Sector SPED Aggregates
- [`allpublic_enr_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_enr_aggs.md)
  : Calculate All Public Enrollment Aggregates
- [`allpublic_gcount_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_gcount_aggs.md)
  : Calculate Charter Sector Grad Count aggregates
- [`allpublic_grate_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_grate_aggs.md)
  : Calculate All Public Grad Rate aggregates
- [`allpublic_matric_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_matric_aggs.md)
  : Calculate All Public matriculation aggregates
- [`allpublic_parcc_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_parcc_aggs.md)
  : Calculate All Public Options PARCC Aggregates
- [`allpublic_spec_pop_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_spec_pop_aggs.md)
  : Calculate All City Special Populations aggregates
- [`allpublic_sped_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_sped_aggs.md)
  : Calculate Charter Sector SPED aggregates
- [`id_charter_hosts()`](https://almartin82.github.io/njschooldata/reference/id_charter_hosts.md)
  : Identify charter host districts

## English Learners

English Learner / Multilingual Learner population (counts + share of
enrollment)

- [`fetch_ell()`](https://almartin82.github.io/njschooldata/reference/fetch_ell.md)
  : Fetch New Jersey English Learner (EL) population data
- [`fetch_ell_multi()`](https://almartin82.github.io/njschooldata/reference/fetch_ell_multi.md)
  : Fetch NJ English Learner population data for multiple years
- [`get_available_ell_years()`](https://almartin82.github.io/njschooldata/reference/get_available_ell_years.md)
  : Get English Learner population years
- [`tidy_ell()`](https://almartin82.github.io/njschooldata/reference/tidy_ell.md)
  : Tidy English Learner population data

## Special Populations

Functions for special education and other subgroup data

- [`fetch_sped()`](https://almartin82.github.io/njschooldata/reference/fetch_sped.md)
  : Fetch Special Education Classification Data
- [`fetch_sped_by_grade()`](https://almartin82.github.io/njschooldata/reference/fetch_sped_by_grade.md)
  : Fetch students with an active IEP by district and grade
- [`fetch_sped_share()`](https://almartin82.github.io/njschooldata/reference/fetch_sped_share.md)
  : Fetch the share of students with IEPs, district rows by grade band
  or school rows
- [`sped_all_vs_all()`](https://almartin82.github.io/njschooldata/reference/sped_all_vs_all.md)
  : Specification 1: all students against all students
- [`sped_like_for_like()`](https://almartin82.github.io/njschooldata/reference/sped_like_for_like.md)
  : Specification 2: like for like by grade band
- [`sped_pool()`](https://almartin82.github.io/njschooldata/reference/sped_pool.md)
  : Pool special education rows into one share
- [`sped_grade_band()`](https://almartin82.github.io/njschooldata/reference/sped_grade_band.md)
  : Grade band of a school's span
- [`fetch_sped_placement()`](https://almartin82.github.io/njschooldata/reference/fetch_sped_placement.md)
  : Fetch NJ Special Education Placement / Educational Environment data
- [`fetch_sped_placement_multi()`](https://almartin82.github.io/njschooldata/reference/fetch_sped_placement_multi.md)
  : Fetch NJ SPED placement data for multiple years
- [`get_raw_sped_placement()`](https://almartin82.github.io/njschooldata/reference/get_raw_sped_placement.md)
  : Read one raw sheet from the SPED placement workbook
- [`fetch_reportcard_special_pop()`](https://almartin82.github.io/njschooldata/reference/fetch_reportcard_special_pop.md)
  : Fetch Special Population data
- [`fetch_chronic_absenteeism()`](https://almartin82.github.io/njschooldata/reference/fetch_chronic_absenteeism.md)
  : Fetch Chronic Absenteeism Data
- [`fetch_all_chronic_absenteeism()`](https://almartin82.github.io/njschooldata/reference/fetch_all_chronic_absenteeism.md)
  : Fetch all Chronic Absenteeism data
- [`sped_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/sped_aggregate_calcs.md)
  : Aggregate multiple sped rows and produce summary statistics
- [`spec_pop_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/spec_pop_aggregate_calcs.md)
  : Aggregate multiple special populations rows and produce summary
  statistics

## Other Data Sources

Additional NJ DOE data functions

- [`fetch_msgp()`](https://almartin82.github.io/njschooldata/reference/fetch_msgp.md)
  : Fetch mSGP
- [`fetch_tges()`](https://almartin82.github.io/njschooldata/reference/fetch_tges.md)
  : Fetch Cleaned Taxpayer's Guide to Educational Spending
- [`fetch_many_tges()`](https://almartin82.github.io/njschooldata/reference/fetch_many_tges.md)
  : Fetch Multiple Cleaned Taxpayer's Guides to Educational Spending
- [`fetch_dfg()`](https://almartin82.github.io/njschooldata/reference/fetch_dfg.md)
  : Fetch NJ District Factor Group (DFG) data
- [`fetch_postsecondary()`](https://almartin82.github.io/njschooldata/reference/fetch_postsecondary.md)
  : Legacy Postsecondary Enrollment Trends Workbook
- [`get_one_rc_database()`](https://almartin82.github.io/njschooldata/reference/get_one_rc_database.md)
  : Get Raw Report Card Database
- [`get_merged_rc_database()`](https://almartin82.github.io/njschooldata/reference/get_merged_rc_database.md)
  : Combines school and district Performance Reports for 2017-on, when
  two files were released.
- [`get_rc_databases()`](https://almartin82.github.io/njschooldata/reference/get_rc_databases.md)
  : Get multiple RC databases
- [`get_dfg_districts()`](https://almartin82.github.io/njschooldata/reference/get_dfg_districts.md)
  : Get districts in a specific District Factor Group
- [`get_dfg_a_districts()`](https://almartin82.github.io/njschooldata/reference/get_dfg_a_districts.md)
  : Get DFG A districts (highest-need peer group)

## School Facilities

Public NJDOE, NJGIN, and NJSDA facilities sources on a canonical long
schema, with geometry available through a separate GIS companion.

- [`fetch_facilities()`](https://almartin82.github.io/njschooldata/reference/fetch_facilities.md)
  : Fetch New Jersey school facilities data
- [`fetch_facilities_multi()`](https://almartin82.github.io/njschooldata/reference/fetch_facilities_multi.md)
  : Fetch New Jersey facilities data for multiple years
- [`fetch_facility_gis()`](https://almartin82.github.io/njschooldata/reference/fetch_facility_gis.md)
  : Fetch New Jersey school facility geometry
- [`get_available_facilities()`](https://almartin82.github.io/njschooldata/reference/get_available_facilities.md)
  : What facilities categories are available for New Jersey
- [`get_raw_facilities()`](https://almartin82.github.io/njschooldata/reference/get_raw_facilities.md)
  : Fetch raw New Jersey facilities source data

## School Finance (Uniform)

The cross-state-uniform finance front door. Consolidates per-pupil
spending (TGES) and total K-12 state aid onto one tidy schema with a
standard metric vocabulary, so cross-state code works unchanged.

- [`fetch_finance()`](https://almartin82.github.io/njschooldata/reference/fetch_finance.md)
  : Fetch NJ school finance in the canonical cross-state schema
- [`fetch_finance_multi()`](https://almartin82.github.io/njschooldata/reference/fetch_finance_multi.md)
  : Fetch multiple years of NJ school finance
- [`get_available_finance_years()`](https://almartin82.github.io/njschooldata/reference/get_available_finance_years.md)
  : Get declared finance years served under default selectors

## Source Coverage and Provenance

Authoritative year validation and request-level source status. Source
status is separate from row-level observation/value status.

- [`get_valid_years()`](https://almartin82.github.io/njschooldata/reference/get_valid_years.md)
  : Get valid years for a data type
- [`validate_end_year()`](https://almartin82.github.io/njschooldata/reference/validate_end_year.md)
  : Validate end_year parameter
- [`get_source_results()`](https://almartin82.github.io/njschooldata/reference/get_source_results.md)
  : Inspect source-request status and provenance

## State Aid

Per-district K-12 state aid by category (equalization, special
education, transportation, security, school choice, …) from the NJ DOE
Office of School Finance. The revenue-subsidy counterpart to the TGES
spending data.

- [`fetch_state_aid()`](https://almartin82.github.io/njschooldata/reference/fetch_state_aid.md)
  : Fetch NJ K-12 State Aid by District and Category
- [`fetch_many_state_aid()`](https://almartin82.github.io/njschooldata/reference/fetch_many_state_aid.md)
  : Fetch Multiple Years of NJ K-12 State Aid

## TGES Fiscal Analysis

Comparative-fiscal helpers built on fetch_tges(): reshape spending, rank
within peer groups, and screen for fiscal red flags.

- [`tges_composition()`](https://almartin82.github.io/njschooldata/reference/tges_composition.md)
  : Build a per-pupil spending composition table
- [`tges_percentile_rank()`](https://almartin82.github.io/njschooldata/reference/tges_percentile_rank.md)
  : Percentile-rank a TGES metric within a peer group
- [`tges_efficiency()`](https://almartin82.github.io/njschooldata/reference/tges_efficiency.md)
  : Spend-versus-outcome efficiency frontier
- [`tges_revenue_mix()`](https://almartin82.github.io/njschooldata/reference/tges_revenue_mix.md)
  : Decompose where a district's school dollars come from
- [`tges_fund_balance_health()`](https://almartin82.github.io/njschooldata/reference/tges_fund_balance_health.md)
  : Fund-balance health: budgeted vs actual and excess surplus
- [`tges_federal_exposure()`](https://almartin82.github.io/njschooldata/reference/tges_federal_exposure.md)
  : ESSER-cliff exposure: did recurring spending ride one-time federal
  money?
- [`tges_staffing()`](https://almartin82.github.io/njschooldata/reference/tges_staffing.md)
  : Staffing ratios, median salaries, and the benefits squeeze
- [`tges_red_flags()`](https://almartin82.github.io/njschooldata/reference/tges_red_flags.md)
  : Red-flag scan: where a district sits in the top or bottom decile of
  peers
- [`tges_real_growth()`](https://almartin82.github.io/njschooldata/reference/tges_real_growth.md)
  : Decompose per-pupil spending growth into real cost vs the enrollment
  effect
- [`tges_excluded_costs()`](https://almartin82.github.io/njschooldata/reference/tges_excluded_costs.md)
  : What the budgetary per-pupil figure leaves out (incl. on-behalf TPAF
  pension)

## TGES Cross-District Comparison

The comparative layer that reasons across districts and over time: build
data-driven peer sets, score the spend-versus-outcome efficiency
frontier, test convergence, track budget drift, price gaps in dollars,
measure funding volatility, and assemble multi-district scorecards.

- [`tges_find_peers()`](https://almartin82.github.io/njschooldata/reference/tges_find_peers.md)
  : Find a district's data-driven structural peers
- [`tges_frontier()`](https://almartin82.github.io/njschooldata/reference/tges_frontier.md)
  : Spend-versus-outcome efficiency frontier (free-disposal hull)
- [`tges_convergence()`](https://almartin82.github.io/njschooldata/reference/tges_convergence.md)
  : Beta-convergence of spending across a peer group
- [`tges_composition_drift()`](https://almartin82.github.io/njschooldata/reference/tges_composition_drift.md)
  : Ranked composition-share drift versus peers
- [`tges_gap_cost()`](https://almartin82.github.io/njschooldata/reference/tges_gap_cost.md)
  : Translate a peer gap into per-pupil and total dollars
- [`tges_volatility()`](https://almartin82.github.io/njschooldata/reference/tges_volatility.md)
  : Year-to-year funding volatility, ranked against peers
- [`tges_compare()`](https://almartin82.github.io/njschooldata/reference/tges_compare.md)
  : A side-by-side fiscal scorecard for a named set of districts

## Utilities

Helper functions and lookups

- [`pad_grade()`](https://almartin82.github.io/njschooldata/reference/pad_grade.md)
  : Pad grade level
- [`pad_cds()`](https://almartin82.github.io/njschooldata/reference/pad_cds.md)
  : Pad CDS fields
- [`pad_leading()`](https://almartin82.github.io/njschooldata/reference/pad_leading.md)
  : Pad leading digits
- [`trim_whitespace()`](https://almartin82.github.io/njschooldata/reference/trim_whitespace.md)
  : Trim whitespace
- [`slugify_district()`](https://almartin82.github.io/njschooldata/reference/slugify_district.md)
  : Slugify a district name for URL use
- [`enrich_grad_count()`](https://almartin82.github.io/njschooldata/reference/enrich_grad_count.md)
  : Enrich report card matriculation percentages with grad counts
- [`enrich_matric_counts()`](https://almartin82.github.io/njschooldata/reference/enrich_matric_counts.md)
  : Enrich matriculation rates with counts from grad counts
- [`enrich_rc_enrollment()`](https://almartin82.github.io/njschooldata/reference/enrich_rc_enrollment.md)
  : Enrich report card subgroup percentages with counts derived from the
  same entity/year's published total enrollment
- [`enrich_school_city_ward()`](https://almartin82.github.io/njschooldata/reference/enrich_school_city_ward.md)
  : Enrich School Data with City Ward
- [`enrich_school_latlong()`](https://almartin82.github.io/njschooldata/reference/enrich_school_latlong.md)
  : Enrich School Data with Lat / Long
- [`validate_end_year()`](https://almartin82.github.io/njschooldata/reference/validate_end_year.md)
  : Validate end_year parameter
- [`validate_grade()`](https://almartin82.github.io/njschooldata/reference/validate_grade.md)
  : Validate grade parameter
- [`validate_grate_aggregation()`](https://almartin82.github.io/njschooldata/reference/validate_grate_aggregation.md)
  : Validate graduation rate aggregation

## Caching

Cache management functions

- [`njsd_cache_clear()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_clear.md)
  : Clear the session cache
- [`njsd_cache_enable()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_enable.md)
  : Enable or disable the session cache
- [`njsd_cache_enabled()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_enabled.md)
  : Check if caching is enabled
- [`njsd_cache_info()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_info.md)
  : Get cache statistics and information
- [`njsd_cache_list()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_list.md)
  : List all cached items
- [`njsd_cache_remove()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_remove.md)
  : Remove a specific item from cache
- [`njsd_progress_enable()`](https://almartin82.github.io/njschooldata/reference/njsd_progress_enable.md)
  : Enable or disable progress indicators

## All Other Functions

Additional exported functions

- [`SUBGROUP_PAIRS`](https://almartin82.github.io/njschooldata/reference/SUBGROUP_PAIRS.md)
  : Standard subgroup pairs for gap analysis
- [`add_dfg()`](https://almartin82.github.io/njschooldata/reference/add_dfg.md)
  : Add DFG classification to district data
- [`add_favorable_percentile_rank()`](https://almartin82.github.io/njschooldata/reference/add_favorable_percentile_rank.md)
  : Add favorable-direction percentile rank columns for a registered
  metric
- [`add_percentile_rank()`](https://almartin82.github.io/njschooldata/reference/add_percentile_rank.md)
  : Add percentile rank columns for any metric
- [`add_subgroup_std()`](https://almartin82.github.io/njschooldata/reference/add_subgroup_std.md)
  : Add standardized subgroup labels
- [`agg_enr_column_order()`](https://almartin82.github.io/njschooldata/reference/agg_enr_column_order.md)
  : Helper function to return aggregate enrollment columns in correct
  order
- [`agg_enr_pct_total()`](https://almartin82.github.io/njschooldata/reference/agg_enr_pct_total.md)
  : Helper function to support calculating pct_total on aggregate enr
  dataframes
- [`agg_spec_pop_column_order()`](https://almartin82.github.io/njschooldata/reference/agg_spec_pop_column_order.md)
  : Helper function to return aggregate special populations columns in
  correct order
- [`agg_sped_column_order()`](https://almartin82.github.io/njschooldata/reference/agg_sped_column_order.md)
  : Helper function to return aggregate sped columns in correct order
- [`allpublic_enr_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_enr_aggs.md)
  : Calculate All Public Enrollment Aggregates
- [`allpublic_gcount_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_gcount_aggs.md)
  : Calculate Charter Sector Grad Count aggregates
- [`allpublic_grate_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_grate_aggs.md)
  : Calculate All Public Grad Rate aggregates
- [`allpublic_matric_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_matric_aggs.md)
  : Calculate All Public matriculation aggregates
- [`allpublic_parcc_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_parcc_aggs.md)
  : Calculate All Public Options PARCC Aggregates
- [`allpublic_spec_pop_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_spec_pop_aggs.md)
  : Calculate All City Special Populations aggregates
- [`allpublic_sped_aggs()`](https://almartin82.github.io/njschooldata/reference/allpublic_sped_aggs.md)
  : Calculate Charter Sector SPED aggregates
- [`analyze_course_access_equity()`](https://almartin82.github.io/njschooldata/reference/analyze_course_access_equity.md)
  : Analyze Course Access Equity
- [`analyze_retention_patterns()`](https://almartin82.github.io/njschooldata/reference/analyze_retention_patterns.md)
  : Analyze Staff Retention Patterns
- [`annotate_metric()`](https://almartin82.github.io/njschooldata/reference/annotate_metric.md)
  : Attach metric metadata to a data frame
- [`assert_no_break_span()`](https://almartin82.github.io/njschooldata/reference/assert_no_break_span.md)
  : Assert a year span does not cross an era break
- [`assign_entity_flags()`](https://almartin82.github.io/njschooldata/reference/assign_entity_flags.md)
  : Assign standard entity-level flags
- [`attach_nces_ids()`](https://almartin82.github.io/njschooldata/reference/attach_nces_ids.md)
  : Attach federal NCES ids to an enrollment data frame
- [`calc_ap_access_rate()`](https://almartin82.github.io/njschooldata/reference/calc_ap_access_rate.md)
  : Calculate AP/IB Access Rate
- [`calc_discipline_rates_by_subgroup()`](https://almartin82.github.io/njschooldata/reference/calc_discipline_rates_by_subgroup.md)
  : Calculate Discipline Rates by Subgroup
- [`calc_staff_diversity_metrics()`](https://almartin82.github.io/njschooldata/reference/calc_staff_diversity_metrics.md)
  : Calculate Staff Diversity Metrics
- [`calc_stem_participation_rate()`](https://almartin82.github.io/njschooldata/reference/calc_stem_participation_rate.md)
  : Calculate STEM Participation Rate
- [`calc_student_staff_ratio()`](https://almartin82.github.io/njschooldata/reference/calc_student_staff_ratio.md)
  : Calculate and Analyze Student-Staff Ratios
- [`calculate_access_rate()`](https://almartin82.github.io/njschooldata/reference/calculate_access_rate.md)
  : Calculate equity access rate
- [`calculate_agg_parcc_prof()`](https://almartin82.github.io/njschooldata/reference/calculate_agg_parcc_prof.md)
  : Aggregate PARCC results across multiple grade levels
- [`calculate_subgroup_gap()`](https://almartin82.github.io/njschooldata/reference/calculate_subgroup_gap.md)
  : Calculate achievement gap between two subgroups
- [`charter_city`](https://almartin82.github.io/njschooldata/reference/charter_city.md)
  : Charter School Host District Mapping
- [`charter_host_apportionment`](https://almartin82.github.io/njschooldata/reference/charter_host_apportionment.md)
  : Multi-Campus Charter Host-City Apportionment
- [`charter_market_share()`](https://almartin82.github.io/njschooldata/reference/charter_market_share.md)
  : Calculate charter market share for host cities
- [`charter_sector_enr_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_enr_aggs.md)
  : Calculate Charter Sector Enrollment Aggregates
- [`charter_sector_gcount_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_gcount_aggs.md)
  : Calculate Charter Sector Grad Count aggregates
- [`charter_sector_grate_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_grate_aggs.md)
  : Calculate Charter Sector Grad Rate aggregates
- [`charter_sector_matric_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_matric_aggs.md)
  : Calculate Charter Sector postsecondary matriculation aggregates
- [`charter_sector_parcc_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_parcc_aggs.md)
  : Calculate Charter Sector PARCC aggregates
- [`charter_sector_spec_pop_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_spec_pop_aggs.md)
  : Calculate Charter Sector Special Populations Aggregates
- [`charter_sector_sped_aggs()`](https://almartin82.github.io/njschooldata/reference/charter_sector_sped_aggs.md)
  : Calculate Charter Sector SPED Aggregates
- [`check_url_accessible()`](https://almartin82.github.io/njschooldata/reference/check_url_accessible.md)
  : Check if a URL is accessible
- [`city_ecosystem_summary()`](https://almartin82.github.io/njschooldata/reference/city_ecosystem_summary.md)
  : Summarize sector performance within a city
- [`clean_cds_fields()`](https://almartin82.github.io/njschooldata/reference/clean_cds_fields.md)
  : Clean up CDS field names
- [`clean_rc_subgroups()`](https://almartin82.github.io/njschooldata/reference/clean_rc_subgroups.md)
  : Clean report card subgroup names to canonical lowercase form
- [`clean_sped_df()`](https://almartin82.github.io/njschooldata/reference/clean_sped_df.md)
  : Clean SPED data
- [`collapse_agg_names()`](https://almartin82.github.io/njschooldata/reference/collapse_agg_names.md)
  : Collapse repeated names in aggregation output
- [`compare_discipline_across_years()`](https://almartin82.github.io/njschooldata/reference/compare_discipline_across_years.md)
  : Compare Discipline Across Years
- [`county_name_to_id()`](https://almartin82.github.io/njschooldata/reference/county_name_to_id.md)
  : Map NJ county names to 2-digit county ID codes
- [`define_peer_group()`](https://almartin82.github.io/njschooldata/reference/define_peer_group.md)
  : Define a peer comparison group
- [`dfg_percentile_rank()`](https://almartin82.github.io/njschooldata/reference/dfg_percentile_rank.md)
  : Calculate DFG peer percentile for any metric
- [`district_matric_aggs()`](https://almartin82.github.io/njschooldata/reference/district_matric_aggs.md)
  : Aggregates matriculation data by district
- [`download_and_clean_pr()`](https://almartin82.github.io/njschooldata/reference/download_and_clean_pr.md)
  : Download and clean performance report data
- [`ecosystem_trend()`](https://almartin82.github.io/njschooldata/reference/ecosystem_trend.md)
  : Track sector ecosystem dynamics over time
- [`enr_grade_aggs()`](https://almartin82.github.io/njschooldata/reference/enr_grade_aggs.md)
  : Custom Enrollment Grade Level Aggregates
- [`enrich_grad_count()`](https://almartin82.github.io/njschooldata/reference/enrich_grad_count.md)
  : Enrich report card matriculation percentages with grad counts
- [`enrich_matric_counts()`](https://almartin82.github.io/njschooldata/reference/enrich_matric_counts.md)
  : Enrich matriculation rates with counts from grad counts
- [`enrich_rc_enrollment()`](https://almartin82.github.io/njschooldata/reference/enrich_rc_enrollment.md)
  : Enrich report card subgroup percentages with counts derived from the
  same entity/year's published total enrollment
- [`enrich_school_city_ward()`](https://almartin82.github.io/njschooldata/reference/enrich_school_city_ward.md)
  : Enrich School Data with City Ward
- [`enrich_school_latlong()`](https://almartin82.github.io/njschooldata/reference/enrich_school_latlong.md)
  : Enrich School Data with Lat / Long
- [`era_breaks`](https://almartin82.github.io/njschooldata/reference/era_breaks.md)
  : Era Break Metadata
- [`extract_rc_AP()`](https://almartin82.github.io/njschooldata/reference/extract_rc_AP.md)
  : Extract Report Card Advanced Placement Data
- [`extract_rc_SAT()`](https://almartin82.github.io/njschooldata/reference/extract_rc_SAT.md)
  : Extract Report Card SAT School Averages
- [`extract_rc_cds()`](https://almartin82.github.io/njschooldata/reference/extract_rc_cds.md)
  : Extract Report Card CDS
- [`extract_rc_college_matric()`](https://almartin82.github.io/njschooldata/reference/extract_rc_college_matric.md)
  : Extract Report Card Matriculation Rates
- [`extract_rc_enrollment()`](https://almartin82.github.io/njschooldata/reference/extract_rc_enrollment.md)
  : Extract Report Card Enrollment
- [`fetch_6yr_grad_rate()`](https://almartin82.github.io/njschooldata/reference/fetch_6yr_grad_rate.md)
  : Fetch 6-Year Graduation Rate data
- [`fetch_absence()`](https://almartin82.github.io/njschooldata/reference/fetch_absence.md)
  : Fetch Chronic Absenteeism Data (Cross-State Standard)
- [`fetch_absence_multi()`](https://almartin82.github.io/njschooldata/reference/fetch_absence_multi.md)
  : Fetch Chronic Absenteeism Data for Multiple Years
- [`fetch_absenteeism_by_grade()`](https://almartin82.github.io/njschooldata/reference/fetch_absenteeism_by_grade.md)
  : Fetch Absenteeism by Grade
- [`fetch_access()`](https://almartin82.github.io/njschooldata/reference/fetch_access.md)
  : Fetch ACCESS for ELLs data
- [`fetch_advanced_course_access()`](https://almartin82.github.io/njschooldata/reference/fetch_advanced_course_access.md)
  : Fetch Advanced-Coursework Access & Equity Data
- [`fetch_all_6yr_grad_rate()`](https://almartin82.github.io/njschooldata/reference/fetch_all_6yr_grad_rate.md)
  : Fetch all 6-Year Graduation Rate data
- [`fetch_all_access()`](https://almartin82.github.io/njschooldata/reference/fetch_all_access.md)
  : Fetch all ACCESS for ELLs results
- [`fetch_all_chronic_absenteeism()`](https://almartin82.github.io/njschooldata/reference/fetch_all_chronic_absenteeism.md)
  : Fetch all Chronic Absenteeism data
- [`fetch_all_njgpa()`](https://almartin82.github.io/njschooldata/reference/fetch_all_njgpa.md)
  : Fetch all NJGPA results
- [`fetch_all_parcc()`](https://almartin82.github.io/njschooldata/reference/fetch_all_parcc.md)
  : Fetch all PARCC results
- [`fetch_all_parcc_with_progress()`](https://almartin82.github.io/njschooldata/reference/fetch_all_parcc_with_progress.md)
  : Fetch all PARCC/NJSLA results with progress
- [`fetch_ap_participation()`](https://almartin82.github.io/njschooldata/reference/fetch_ap_participation.md)
  : Fetch AP/IB Participation and Performance Data
- [`fetch_ap_performance()`](https://almartin82.github.io/njschooldata/reference/fetch_ap_performance.md)
  : Fetch AP/IB Performance Data (Alias)
- [`fetch_apprenticeship_data()`](https://almartin82.github.io/njschooldata/reference/fetch_apprenticeship_data.md)
  : Fetch Apprenticeship Data
- [`fetch_arrests()`](https://almartin82.github.io/njschooldata/reference/fetch_arrests.md)
  : Fetch Student Arrests (by Student Group / Grade)
- [`fetch_arts_enrollment()`](https://almartin82.github.io/njschooldata/reference/fetch_arts_enrollment.md)
  : Fetch Visual and Performing Arts Enrollment Data
- [`fetch_biliteracy_by_group()`](https://almartin82.github.io/njschooldata/reference/fetch_biliteracy_by_group.md)
  : Fetch Seal-of-Biliteracy Seal-Earning Rate by Student Group
  (2024-25)
- [`fetch_biliteracy_seal()`](https://almartin82.github.io/njschooldata/reference/fetch_biliteracy_seal.md)
  : Fetch Seal of Biliteracy Data
- [`fetch_biliteracy_summary()`](https://almartin82.github.io/njschooldata/reference/fetch_biliteracy_summary.md)
  : Fetch Seal-of-Biliteracy Summary (2024-25)
- [`fetch_biliteracy_trends()`](https://almartin82.github.io/njschooldata/reference/fetch_biliteracy_trends.md)
  : Fetch Seal-of-Biliteracy Multi-Year Trend (2024-25)
- [`fetch_certificated_staff()`](https://almartin82.github.io/njschooldata/reference/fetch_certificated_staff.md)
  : Fetch Certificated-Staff FTE Counts (position x race x gender)
- [`fetch_chronic_absenteeism()`](https://almartin82.github.io/njschooldata/reference/fetch_chronic_absenteeism.md)
  : Fetch Chronic Absenteeism Data
- [`fetch_courses()`](https://almartin82.github.io/njschooldata/reference/fetch_courses.md)
  : Fetch Course, CTE, and College-Career Data
- [`fetch_cs_enrollment()`](https://almartin82.github.io/njschooldata/reference/fetch_cs_enrollment.md)
  : Fetch Computer Science Enrollment Data
- [`fetch_cte_participation()`](https://almartin82.github.io/njschooldata/reference/fetch_cte_participation.md)
  : Fetch CTE Participation Data
- [`fetch_days_absent()`](https://almartin82.github.io/njschooldata/reference/fetch_days_absent.md)
  : Fetch Days Absent Data
- [`fetch_device_ratios()`](https://almartin82.github.io/njschooldata/reference/fetch_device_ratios.md)
  : Fetch Student-to-Device Ratios
- [`fetch_dfg()`](https://almartin82.github.io/njschooldata/reference/fetch_dfg.md)
  : Fetch NJ District Factor Group (DFG) data
- [`fetch_directory()`](https://almartin82.github.io/njschooldata/reference/fetch_directory.md)
  : Fetch the current New Jersey education directory
  (directory-contract/v1)
- [`fetch_disciplinary_removals()`](https://almartin82.github.io/njschooldata/reference/fetch_disciplinary_removals.md)
  : Fetch Disciplinary Removals Data
- [`fetch_dropout_rates()`](https://almartin82.github.io/njschooldata/reference/fetch_dropout_rates.md)
  : Fetch Dropout Rate Data
- [`fetch_ell()`](https://almartin82.github.io/njschooldata/reference/fetch_ell.md)
  : Fetch New Jersey English Learner (EL) population data
- [`fetch_ell_multi()`](https://almartin82.github.io/njschooldata/reference/fetch_ell_multi.md)
  : Fetch NJ English Learner population data for multiple years
- [`fetch_enr()`](https://almartin82.github.io/njschooldata/reference/fetch_enr.md)
  : Gets and processes a NJ enrollment file
- [`fetch_enr_cached()`](https://almartin82.github.io/njschooldata/reference/fetch_enr_cached.md)
  : Fetch enrollment data with caching
- [`fetch_enr_years()`](https://almartin82.github.io/njschooldata/reference/fetch_enr_years.md)
  : Fetch multiple years of enrollment data with progress
- [`fetch_essa_chronic_absenteeism()`](https://almartin82.github.io/njschooldata/reference/fetch_essa_chronic_absenteeism.md)
  : Fetch ESSA Chronic Absenteeism data
- [`fetch_essa_progress()`](https://almartin82.github.io/njschooldata/reference/fetch_essa_progress.md)
  : Fetch ESSA Accountability Progress
- [`fetch_essa_status()`](https://almartin82.github.io/njschooldata/reference/fetch_essa_status.md)
  : Fetch ESSA Accountability Status
- [`fetch_facilities()`](https://almartin82.github.io/njschooldata/reference/fetch_facilities.md)
  : Fetch New Jersey school facilities data
- [`fetch_facilities_multi()`](https://almartin82.github.io/njschooldata/reference/fetch_facilities_multi.md)
  : Fetch New Jersey facilities data for multiple years
- [`fetch_facility_gis()`](https://almartin82.github.io/njschooldata/reference/fetch_facility_gis.md)
  : Fetch New Jersey school facility geometry
- [`fetch_finance()`](https://almartin82.github.io/njschooldata/reference/fetch_finance.md)
  : Fetch NJ school finance in the canonical cross-state schema
- [`fetch_finance_multi()`](https://almartin82.github.io/njschooldata/reference/fetch_finance_multi.md)
  : Fetch multiple years of NJ school finance
- [`fetch_gepa()`](https://almartin82.github.io/njschooldata/reference/fetch_gepa.md)
  : gets and processes a GEPA file
- [`fetch_grad_count()`](https://almartin82.github.io/njschooldata/reference/fetch_grad_count.md)
  : Fetch Grad Counts
- [`fetch_grad_rate()`](https://almartin82.github.io/njschooldata/reference/fetch_grad_rate.md)
  : Fetch Grad Rate
- [`fetch_hib_investigations()`](https://almartin82.github.io/njschooldata/reference/fetch_hib_investigations.md)
  : Fetch HIB (Harassment, Intimidation, Bullying) Investigations
- [`fetch_hspa()`](https://almartin82.github.io/njschooldata/reference/fetch_hspa.md)
  : gets and processes a HSPA file
- [`fetch_ib_participation()`](https://almartin82.github.io/njschooldata/reference/fetch_ib_participation.md)
  : Fetch IB Participation Data
- [`fetch_industry_credentials()`](https://almartin82.github.io/njschooldata/reference/fetch_industry_credentials.md)
  : Fetch Industry Valued Credentials Data
- [`fetch_many_state_aid()`](https://almartin82.github.io/njschooldata/reference/fetch_many_state_aid.md)
  : Fetch Multiple Years of NJ K-12 State Aid
- [`fetch_many_tges()`](https://almartin82.github.io/njschooldata/reference/fetch_many_tges.md)
  : Fetch Multiple Cleaned Taxpayer's Guides to Educational Spending
- [`fetch_math_course_enrollment()`](https://almartin82.github.io/njschooldata/reference/fetch_math_course_enrollment.md)
  : Fetch Math Course Enrollment Data
- [`fetch_msgp()`](https://almartin82.github.io/njschooldata/reference/fetch_msgp.md)
  : Fetch mSGP
- [`fetch_njask()`](https://almartin82.github.io/njschooldata/reference/fetch_njask.md)
  : gets and processes a NJASK file
- [`fetch_njgpa()`](https://almartin82.github.io/njschooldata/reference/fetch_njgpa.md)
  : Fetch NJGPA (NJ Graduation Proficiency Assessment) data
- [`fetch_old_nj_assess()`](https://almartin82.github.io/njschooldata/reference/fetch_old_nj_assess.md)
  : a simplified interface into NJ assessment data
- [`fetch_parcc()`](https://almartin82.github.io/njschooldata/reference/fetch_parcc.md)
  : Gets and cleans up a PARCC data file
- [`fetch_police_notifications()`](https://almartin82.github.io/njschooldata/reference/fetch_police_notifications.md)
  : Fetch Police Notifications
- [`fetch_police_notifications_detail()`](https://almartin82.github.io/njschooldata/reference/fetch_police_notifications_detail.md)
  : Fetch Police Notifications Detail (by Student Group / Grade)
- [`fetch_postsecondary()`](https://almartin82.github.io/njschooldata/reference/fetch_postsecondary.md)
  : Legacy Postsecondary Enrollment Trends Workbook
- [`fetch_postsecondary_enrollment()`](https://almartin82.github.io/njschooldata/reference/fetch_postsecondary_enrollment.md)
  : Fetch Postsecondary Enrollment Rates from SPR Databases
- [`fetch_reportcard_special_pop()`](https://almartin82.github.io/njschooldata/reference/fetch_reportcard_special_pop.md)
  : Fetch Special Population data
- [`fetch_restraint_seclusion()`](https://almartin82.github.io/njschooldata/reference/fetch_restraint_seclusion.md)
  : Fetch Restraint & Seclusion Incidents (school-level)
- [`fetch_sat_participation()`](https://almartin82.github.io/njschooldata/reference/fetch_sat_participation.md)
  : Fetch SAT/ACT/PSAT Participation Data
- [`fetch_sat_performance()`](https://almartin82.github.io/njschooldata/reference/fetch_sat_performance.md)
  : Fetch SAT/ACT/PSAT Performance Data
- [`fetch_school_day()`](https://almartin82.github.io/njschooldata/reference/fetch_school_day.md)
  : Fetch School-Day Length & Instructional Time
- [`fetch_science_course_enrollment()`](https://almartin82.github.io/njschooldata/reference/fetch_science_course_enrollment.md)
  : Fetch Science Course Enrollment Data
- [`fetch_sgp()`](https://almartin82.github.io/njschooldata/reference/fetch_sgp.md)
  : Fetch Student Growth Percentile (SGP) Data
- [`fetch_social_studies_enrollment()`](https://almartin82.github.io/njschooldata/reference/fetch_social_studies_enrollment.md)
  : Fetch Social Studies Enrollment Data
- [`fetch_sped()`](https://almartin82.github.io/njschooldata/reference/fetch_sped.md)
  : Fetch Special Education Classification Data
- [`fetch_sped_by_grade()`](https://almartin82.github.io/njschooldata/reference/fetch_sped_by_grade.md)
  : Fetch students with an active IEP by district and grade
- [`fetch_sped_environment()`](https://almartin82.github.io/njschooldata/reference/fetch_sped_environment.md)
  : Fetch NJ IDEA Indicator 5C by LEA
- [`fetch_sped_placement()`](https://almartin82.github.io/njschooldata/reference/fetch_sped_placement.md)
  : Fetch NJ Special Education Placement / Educational Environment data
- [`fetch_sped_placement_multi()`](https://almartin82.github.io/njschooldata/reference/fetch_sped_placement_multi.md)
  : Fetch NJ SPED placement data for multiple years
- [`fetch_sped_share()`](https://almartin82.github.io/njschooldata/reference/fetch_sped_share.md)
  : Fetch the share of students with IEPs, district rows by grade band
  or school rows
- [`fetch_spr_accountability_summative()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_accountability_summative.md)
  : Fetch ESSA Summative Accountability Scores
- [`fetch_spr_admin_experience()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_admin_experience.md)
  : Fetch Administrator Experience
- [`fetch_spr_data()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_data.md)
  : Fetch SPR Data (raw sheet reader)
- [`fetch_spr_educator_equity()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_educator_equity.md)
  : Fetch Statewide Educator Equity Metrics
- [`fetch_spr_elp_progress()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_elp_progress.md)
  : Fetch Progress Toward English Language Proficiency
- [`fetch_spr_enrollment_by_group()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_enrollment_by_group.md)
  : Fetch enrollment share by student group from the School Performance
  Reports
- [`fetch_spr_essa_status_counts()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_essa_status_counts.md)
  : Fetch ESSA Accountability Status Counts (district/state)
- [`fetch_spr_essa_targets()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_essa_targets.md)
  : Fetch ESSA Long-Term-Goal Targets
- [`fetch_spr_fed_grad()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_fed_grad.md)
  : Fetch Federally Reported Graduation Rates (ESSA ACGR)
- [`fetch_spr_grad_cohort()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_grad_cohort.md)
  : Fetch Graduation Cohort Profile (4/5/6-Year)
- [`fetch_spr_grad_pathways()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_grad_pathways.md)
  : Fetch Graduation Pathways
- [`fetch_spr_home_language()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_home_language.md)
  : Fetch Enrollment by Home Language
- [`fetch_spr_naep()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_naep.md)
  : Fetch NAEP Achievement Results
- [`fetch_spr_proficiency_by_test()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_proficiency_by_test.md)
  : Fetch NJSLA Proficiency by Test Variant
- [`fetch_spr_science_grade()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_science_grade.md)
  : Fetch NJSLA Science Proficiency by Grade
- [`fetch_spr_staff_counts()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_staff_counts.md)
  : Fetch Staff Counts
- [`fetch_spr_staff_demo_subject()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_staff_demo_subject.md)
  : Fetch Teacher Demographics by Subject Area
- [`fetch_spr_staff_education()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_staff_education.md)
  : Fetch Teacher and Administrator Education
- [`fetch_spr_staff_retention()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_staff_retention.md)
  : Fetch Teacher and Administrator One-Year Retention
- [`fetch_spr_teacher_exp_subject()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_teacher_exp_subject.md)
  : Fetch Teacher Experience by Subject Area
- [`fetch_spr_tsi()`](https://almartin82.github.io/njschooldata/reference/fetch_spr_tsi.md)
  : Fetch Targeted Support and Improvement (TSI) Identification
- [`fetch_stability()`](https://almartin82.github.io/njschooldata/reference/fetch_stability.md)
  : Fetch NJ high school cohort persistence
- [`fetch_staff_demographics()`](https://almartin82.github.io/njschooldata/reference/fetch_staff_demographics.md)
  : Fetch Staff Demographics Data
- [`fetch_staff_evaluations()`](https://almartin82.github.io/njschooldata/reference/fetch_staff_evaluations.md)
  : Fetch Summative Educator Evaluation Rating Distributions
- [`fetch_staff_ratios()`](https://almartin82.github.io/njschooldata/reference/fetch_staff_ratios.md)
  : Fetch Student-Staff Ratio Data
- [`fetch_state_aid()`](https://almartin82.github.io/njschooldata/reference/fetch_state_aid.md)
  : Fetch NJ K-12 State Aid by District and Category
- [`fetch_teacher_experience()`](https://almartin82.github.io/njschooldata/reference/fetch_teacher_experience.md)
  : Fetch Teacher Experience Data
- [`fetch_tges()`](https://almartin82.github.io/njschooldata/reference/fetch_tges.md)
  : Fetch Cleaned Taxpayer's Guide to Educational Spending
- [`fetch_violence_vandalism_hib()`](https://almartin82.github.io/njschooldata/reference/fetch_violence_vandalism_hib.md)
  : Fetch Violence/Vandalism/HIB Data
- [`fetch_work_based_learning()`](https://almartin82.github.io/njschooldata/reference/fetch_work_based_learning.md)
  : Fetch Work-Based Learning Data
- [`fetch_world_language_enrollment()`](https://almartin82.github.io/njschooldata/reference/fetch_world_language_enrollment.md)
  : Fetch World Language Enrollment Data
- [`gap_percentile_rank()`](https://almartin82.github.io/njschooldata/reference/gap_percentile_rank.md)
  : Rank entities by achievement gap within peer group
- [`gap_trajectory()`](https://almartin82.github.io/njschooldata/reference/gap_trajectory.md)
  : Track achievement gap trends over time
- [`gcount_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/gcount_aggregate_calcs.md)
  : Aggregate multiple grad count rows and produce summary statistics
- [`geocoded`](https://almartin82.github.io/njschooldata/reference/geocoded.md)
  : Geocoded School Addresses
- [`get_assessment_selectors()`](https://almartin82.github.io/njschooldata/reference/get_assessment_selectors.md)
  : Discover assessment request selectors
- [`get_available_ell_years()`](https://almartin82.github.io/njschooldata/reference/get_available_ell_years.md)
  : Get English Learner population years
- [`get_available_facilities()`](https://almartin82.github.io/njschooldata/reference/get_available_facilities.md)
  : What facilities categories are available for New Jersey
- [`get_available_finance_years()`](https://almartin82.github.io/njschooldata/reference/get_available_finance_years.md)
  : Get declared finance years served under default selectors
- [`get_available_years()`](https://almartin82.github.io/njschooldata/reference/get_available_years.md)
  : Get available end years under default selectors
- [`get_data_registry()`](https://almartin82.github.io/njschooldata/reference/get_data_registry.md)
  : What this package holds, serves and is missing, by family and year
- [`get_dfg_a_districts()`](https://almartin82.github.io/njschooldata/reference/get_dfg_a_districts.md)
  : Get DFG A districts (highest-need peer group)
- [`get_dfg_districts()`](https://almartin82.github.io/njschooldata/reference/get_dfg_districts.md)
  : Get districts in a specific District Factor Group
- [`get_district_directory()`](https://almartin82.github.io/njschooldata/reference/get_district_directory.md)
  : Get the current NJ district directory
- [`get_era_breaks()`](https://almartin82.github.io/njschooldata/reference/get_era_breaks.md)
  : Get era break metadata
- [`get_essa_file()`](https://almartin82.github.io/njschooldata/reference/get_essa_file.md)
  : Get an ESSA comprehensive or targeted accountability file
- [`get_merged_rc_database()`](https://almartin82.github.io/njschooldata/reference/get_merged_rc_database.md)
  : Combines school and district Performance Reports for 2017-on, when
  two files were released.
- [`get_one_rc_database()`](https://almartin82.github.io/njschooldata/reference/get_one_rc_database.md)
  : Get Raw Report Card Database
- [`get_percentile_cols()`](https://almartin82.github.io/njschooldata/reference/get_percentile_cols.md)
  : Get percentile cols
- [`get_raw_facilities()`](https://almartin82.github.io/njschooldata/reference/get_raw_facilities.md)
  : Fetch raw New Jersey facilities source data
- [`get_raw_sped_placement()`](https://almartin82.github.io/njschooldata/reference/get_raw_sped_placement.md)
  : Read one raw sheet from the SPED placement workbook
- [`get_rc_databases()`](https://almartin82.github.io/njschooldata/reference/get_rc_databases.md)
  : Get multiple RC databases
- [`get_school_directory()`](https://almartin82.github.io/njschooldata/reference/get_school_directory.md)
  : Get the current NJ school directory
- [`get_source_results()`](https://almartin82.github.io/njschooldata/reference/get_source_results.md)
  : Inspect source-request status and provenance
- [`get_standalone_rc_database()`](https://almartin82.github.io/njschooldata/reference/get_standalone_rc_database.md)
  : Get Standalone Raw Report Card Database
- [`get_valid_grades()`](https://almartin82.github.io/njschooldata/reference/get_valid_grades.md)
  : Get valid grades for an assessment type and year
- [`get_valid_years()`](https://almartin82.github.io/njschooldata/reference/get_valid_years.md)
  : Get valid years for a data type
- [`grate_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/grate_aggregate_calcs.md)
  : Aggregate multiple grad rate rows and produce summary statistics
- [`grate_percentile_rank()`](https://almartin82.github.io/njschooldata/reference/grate_percentile_rank.md)
  : Graduation rate percentile rank
- [`grate_validation_summary()`](https://almartin82.github.io/njschooldata/reference/grate_validation_summary.md)
  : Get graduation rate validation summary
- [`id_charter_hosts()`](https://almartin82.github.io/njschooldata/reference/id_charter_hosts.md)
  : Identify charter host districts
- [`id_enr_aggs()`](https://almartin82.github.io/njschooldata/reference/id_enr_aggs.md)
  : Identify enrollment aggregation levels
- [`id_grad_aggs()`](https://almartin82.github.io/njschooldata/reference/id_grad_aggs.md)
  : Identify graduation aggregation levels
- [`identify_focus_schools()`](https://almartin82.github.io/njschooldata/reference/identify_focus_schools.md)
  : Identify Focus Schools
- [`kill_padformulas()`](https://almartin82.github.io/njschooldata/reference/kill_padformulas.md)
  : Kill Excel Formula Padding For Numeric Strings
- [`layout_gepa`](https://almartin82.github.io/njschooldata/reference/layout_gepa.md)
  : GEPA Fixed-Width File Layout
- [`layout_gepa05`](https://almartin82.github.io/njschooldata/reference/layout_gepa05.md)
  : GEPA 2005 Fixed-Width File Layout
- [`layout_gepa06`](https://almartin82.github.io/njschooldata/reference/layout_gepa06.md)
  : GEPA 2006 Fixed-Width File Layout
- [`layout_hspa`](https://almartin82.github.io/njschooldata/reference/layout_hspa.md)
  : HSPA Fixed-Width File Layout
- [`layout_hspa04`](https://almartin82.github.io/njschooldata/reference/layout_hspa04.md)
  : HSPA 2004 Fixed-Width File Layout
- [`layout_hspa05`](https://almartin82.github.io/njschooldata/reference/layout_hspa05.md)
  : HSPA 2005 Fixed-Width File Layout
- [`layout_hspa06`](https://almartin82.github.io/njschooldata/reference/layout_hspa06.md)
  : HSPA 2006 Fixed-Width File Layout
- [`layout_hspa10`](https://almartin82.github.io/njschooldata/reference/layout_hspa10.md)
  : HSPA 2010 Fixed-Width File Layout
- [`layout_njask`](https://almartin82.github.io/njschooldata/reference/layout_njask.md)
  : NJASK Fixed-Width File Layout
- [`layout_njask04`](https://almartin82.github.io/njschooldata/reference/layout_njask04.md)
  : NJASK 2004 Fixed-Width File Layout
- [`layout_njask05`](https://almartin82.github.io/njschooldata/reference/layout_njask05.md)
  : NJASK 2005 Fixed-Width File Layout
- [`layout_njask06gr3`](https://almartin82.github.io/njschooldata/reference/layout_njask06gr3.md)
  : NJASK 2006 Grade 3 Fixed-Width File Layout
- [`layout_njask06gr5`](https://almartin82.github.io/njschooldata/reference/layout_njask06gr5.md)
  : NJASK 2006 Grade 5 Fixed-Width File Layout
- [`layout_njask07gr3`](https://almartin82.github.io/njschooldata/reference/layout_njask07gr3.md)
  : NJASK 2007 Grade 3 Fixed-Width File Layout
- [`layout_njask07gr5`](https://almartin82.github.io/njschooldata/reference/layout_njask07gr5.md)
  : NJASK 2007 Grade 5 Fixed-Width File Layout
- [`layout_njask09`](https://almartin82.github.io/njschooldata/reference/layout_njask09.md)
  : NJASK 2009 Fixed-Width File Layout
- [`layout_njask10`](https://almartin82.github.io/njschooldata/reference/layout_njask10.md)
  : NJASK 2010 Fixed-Width File Layout
- [`list_metrics()`](https://almartin82.github.io/njschooldata/reference/list_metrics.md)
  : List registered metrics
- [`list_spr_sheets()`](https://almartin82.github.io/njschooldata/reference/list_spr_sheets.md)
  : List Available SPR Sheets
- [`load_metric_registry()`](https://almartin82.github.io/njschooldata/reference/load_metric_registry.md)
  : Load the bundled metric registry
- [`matric_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/matric_aggregate_calcs.md)
  : Aggregate multiple postsecondary matriculation rows and produce
  summary statistics
- [`matric_column_order()`](https://almartin82.github.io/njschooldata/reference/matric_column_order.md)
  : Matriculation column order
- [`metric_meta()`](https://almartin82.github.io/njschooldata/reference/metric_meta.md)
  : Look up metadata for one metric
- [`njsd_cache_clear()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_clear.md)
  : Clear the session cache
- [`njsd_cache_enable()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_enable.md)
  : Enable or disable the session cache
- [`njsd_cache_enabled()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_enabled.md)
  : Check if caching is enabled
- [`njsd_cache_info()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_info.md)
  : Get cache statistics and information
- [`njsd_cache_list()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_list.md)
  : List all cached items
- [`njsd_cache_remove()`](https://almartin82.github.io/njschooldata/reference/njsd_cache_remove.md)
  : Remove a specific item from cache
- [`njsd_progress_enable()`](https://almartin82.github.io/njschooldata/reference/njsd_progress_enable.md)
  : Enable or disable progress indicators
- [`njsd_workbook_cache_clear()`](https://almartin82.github.io/njschooldata/reference/njsd_workbook_cache_clear.md)
  : Remove legacy download folders left by older versions
- [`njsd_workbook_cache_dir()`](https://almartin82.github.io/njschooldata/reference/njsd_workbook_cache_dir.md)
  : Legacy SPR workbook cache directory
- [`njsd_workbook_cache_info()`](https://almartin82.github.io/njschooldata/reference/njsd_workbook_cache_info.md)
  : Inspect legacy SPR workbooks left by older versions
- [`nwk_address_addendum`](https://almartin82.github.io/njschooldata/reference/nwk_address_addendum.md)
  : Newark Address Addendum
- [`pad_cds()`](https://almartin82.github.io/njschooldata/reference/pad_cds.md)
  : Pad CDS fields
- [`pad_grade()`](https://almartin82.github.io/njschooldata/reference/pad_grade.md)
  : Pad grade level
- [`pad_leading()`](https://almartin82.github.io/njschooldata/reference/pad_leading.md)
  : Pad leading digits
- [`parcc_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/parcc_aggregate_calcs.md)
  : Aggregate multiple PARCC rows and produce summary statistics
- [`parcc_percentile_rank()`](https://almartin82.github.io/njschooldata/reference/parcc_percentile_rank.md)
  : Assessment proficiency percentile rank
- [`parcc_perf_level_counts()`](https://almartin82.github.io/njschooldata/reference/parcc_perf_level_counts.md)
  : PARCC counts by performance level
- [`percentile_rank()`](https://almartin82.github.io/njschooldata/reference/percentile_rank.md)
  : Percentile Rank
- [`percentile_rank_trend()`](https://almartin82.github.io/njschooldata/reference/percentile_rank_trend.md)
  : Calculate percentile rank change over time
- [`print(`*`<njsd_cache_info>`*`)`](https://almartin82.github.io/njschooldata/reference/print.njsd_cache_info.md)
  : Print cache information
- [`prog_codes`](https://almartin82.github.io/njschooldata/reference/prog_codes.md)
  : NJ Program Codes
- [`rc_numeric_cleaner()`](https://almartin82.github.io/njschooldata/reference/rc_numeric_cleaner.md)
  : Report Card Numeric Data Cleaner
- [`recover_suppressed_grate()`](https://almartin82.github.io/njschooldata/reference/recover_suppressed_grate.md)
  : Recover suppressed district graduation rates from school data
- [`sector_gap()`](https://almartin82.github.io/njschooldata/reference/sector_gap.md)
  : Calculate performance gap between charter and district sectors
- [`sector_percentile_comparison()`](https://almartin82.github.io/njschooldata/reference/sector_percentile_comparison.md)
  : Compare percentile ranks across sectors
- [`slugify_district()`](https://almartin82.github.io/njschooldata/reference/slugify_district.md)
  : Slugify a district name for URL use
- [`spec_pop_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/spec_pop_aggregate_calcs.md)
  : Aggregate multiple special populations rows and produce summary
  statistics
- [`sped_aggregate_calcs()`](https://almartin82.github.io/njschooldata/reference/sped_aggregate_calcs.md)
  : Aggregate multiple sped rows and produce summary statistics
- [`sped_all_vs_all()`](https://almartin82.github.io/njschooldata/reference/sped_all_vs_all.md)
  : Specification 1: all students against all students
- [`sped_grade_band()`](https://almartin82.github.io/njschooldata/reference/sped_grade_band.md)
  : Grade band of a school's span
- [`sped_like_for_like()`](https://almartin82.github.io/njschooldata/reference/sped_like_for_like.md)
  : Specification 2: like for like by grade band
- [`sped_lookup_map`](https://almartin82.github.io/njschooldata/reference/sped_lookup_map.md)
  : Special Education District Lookup Map
- [`sped_pool()`](https://almartin82.github.io/njschooldata/reference/sped_pool.md)
  : Pool special education rows into one share
- [`sped_position()`](https://almartin82.github.io/njschooldata/reference/sped_position.md)
  : Place a pooled focal group on a distribution of comparison rows
- [`standardize_subgroup()`](https://almartin82.github.io/njschooldata/reference/standardize_subgroup.md)
  : Standardize subgroup labels
- [`subgroup_crosswalk`](https://almartin82.github.io/njschooldata/reference/subgroup_crosswalk.md)
  : Subgroup Standardization Crosswalk
- [`tag_era()`](https://almartin82.github.io/njschooldata/reference/tag_era.md)
  : Tag rows with era identifiers
- [`tges_compare()`](https://almartin82.github.io/njschooldata/reference/tges_compare.md)
  : A side-by-side fiscal scorecard for a named set of districts
- [`tges_composition()`](https://almartin82.github.io/njschooldata/reference/tges_composition.md)
  : Build a per-pupil spending composition table
- [`tges_composition_drift()`](https://almartin82.github.io/njschooldata/reference/tges_composition_drift.md)
  : Ranked composition-share drift versus peers
- [`tges_convergence()`](https://almartin82.github.io/njschooldata/reference/tges_convergence.md)
  : Beta-convergence of spending across a peer group
- [`tges_efficiency()`](https://almartin82.github.io/njschooldata/reference/tges_efficiency.md)
  : Spend-versus-outcome efficiency frontier
- [`tges_excluded_costs()`](https://almartin82.github.io/njschooldata/reference/tges_excluded_costs.md)
  : What the budgetary per-pupil figure leaves out (incl. on-behalf TPAF
  pension)
- [`tges_federal_exposure()`](https://almartin82.github.io/njschooldata/reference/tges_federal_exposure.md)
  : ESSER-cliff exposure: did recurring spending ride one-time federal
  money?
- [`tges_find_peers()`](https://almartin82.github.io/njschooldata/reference/tges_find_peers.md)
  : Find a district's data-driven structural peers
- [`tges_frontier()`](https://almartin82.github.io/njschooldata/reference/tges_frontier.md)
  : Spend-versus-outcome efficiency frontier (free-disposal hull)
- [`tges_fund_balance_health()`](https://almartin82.github.io/njschooldata/reference/tges_fund_balance_health.md)
  : Fund-balance health: budgeted vs actual and excess surplus
- [`tges_gap_cost()`](https://almartin82.github.io/njschooldata/reference/tges_gap_cost.md)
  : Translate a peer gap into per-pupil and total dollars
- [`tges_name_cleaner()`](https://almartin82.github.io/njschooldata/reference/tges_name_cleaner.md)
  : TGES name cleaner
- [`tges_percentile_rank()`](https://almartin82.github.io/njschooldata/reference/tges_percentile_rank.md)
  : Percentile-rank a TGES metric within a peer group
- [`tges_real_growth()`](https://almartin82.github.io/njschooldata/reference/tges_real_growth.md)
  : Decompose per-pupil spending growth into real cost vs the enrollment
  effect
- [`tges_red_flags()`](https://almartin82.github.io/njschooldata/reference/tges_red_flags.md)
  : Red-flag scan: where a district sits in the top or bottom decile of
  peers
- [`tges_revenue_mix()`](https://almartin82.github.io/njschooldata/reference/tges_revenue_mix.md)
  : Decompose where a district's school dollars come from
- [`tges_staffing()`](https://almartin82.github.io/njschooldata/reference/tges_staffing.md)
  : Staffing ratios, median salaries, and the benefits squeeze
- [`tges_volatility()`](https://almartin82.github.io/njschooldata/reference/tges_volatility.md)
  : Year-to-year funding volatility, ranked against peers
- [`tidy_absence()`](https://almartin82.github.io/njschooldata/reference/tidy_absence.md)
  : Tidy chronic absenteeism data
- [`tidy_budgetary_per_pupil_cost()`](https://almartin82.github.io/njschooldata/reference/tidy_budgetary_per_pupil_cost.md)
  : Tidy Budgetary Per Pupil data frame
- [`tidy_ell()`](https://almartin82.github.io/njschooldata/reference/tidy_ell.md)
  : Tidy English Learner population data
- [`tidy_enr()`](https://almartin82.github.io/njschooldata/reference/tidy_enr.md)
  : Tidy enrollment data
- [`tidy_nj_assess()`](https://almartin82.github.io/njschooldata/reference/tidy_nj_assess.md)
  : tidies NJ assessment data
- [`tidy_parcc_subgroup()`](https://almartin82.github.io/njschooldata/reference/tidy_parcc_subgroup.md)
  : Tidy PARCC subgroup names
- [`tidy_tges_data()`](https://almartin82.github.io/njschooldata/reference/tidy_tges_data.md)
  : Tidy list of TGES data frames
- [`tidy_vitstat()`](https://almartin82.github.io/njschooldata/reference/tidy_vitstat.md)
  : Tidy Vital Statistics
- [`track_essa_progress_over_time()`](https://almartin82.github.io/njschooldata/reference/track_essa_progress_over_time.md)
  : Track ESSA Progress Over Time
- [`trim_whitespace()`](https://almartin82.github.io/njschooldata/reference/trim_whitespace.md)
  : Trim whitespace
- [`trunc2()`](https://almartin82.github.io/njschooldata/reference/trunc2.md)
  : Truncate with configurable precision
- [`validate_end_year()`](https://almartin82.github.io/njschooldata/reference/validate_end_year.md)
  : Validate end_year parameter
- [`validate_grade()`](https://almartin82.github.io/njschooldata/reference/validate_grade.md)
  : Validate grade parameter
- [`validate_grate_aggregation()`](https://almartin82.github.io/njschooldata/reference/validate_grate_aggregation.md)
  : Validate graduation rate aggregation
- [`verify_data_urls()`](https://almartin82.github.io/njschooldata/reference/verify_data_urls.md)
  : Verify all configured URLs for a data type
- [`ward_enr_aggs()`](https://almartin82.github.io/njschooldata/reference/ward_enr_aggs.md)
  : Aggregates enrollment data by ward
- [`ward_gcount_aggs()`](https://almartin82.github.io/njschooldata/reference/ward_gcount_aggs.md)
  : Aggregates grad counts data by ward
- [`ward_grate_aggs()`](https://almartin82.github.io/njschooldata/reference/ward_grate_aggs.md)
  : Aggregates grad rate data by ward
- [`ward_matric_aggs()`](https://almartin82.github.io/njschooldata/reference/ward_matric_aggs.md)
  : Aggregates matriculation data by ward
- [`ward_parcc_aggs()`](https://almartin82.github.io/njschooldata/reference/ward_parcc_aggs.md)
  : Aggregates assessment data by ward

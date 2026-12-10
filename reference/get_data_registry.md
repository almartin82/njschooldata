# What this package holds, serves and is missing, by family and year

Computed offline at call time from the package's own coverage table, its
source-contract manifests and its two known-fact files. There is no
stored copy to fall out of date. Status \`not_searched\` means nobody
has looked: read it as unknown, never as absent.

## Usage

``` r
get_data_registry(family = NULL, end_year = NULL)
```

## Arguments

- family:

  Optional family to keep, such as \`"enrollment"\`.

- end_year:

  Optional years to keep.

## Value

A data frame with one row per family, year and source. See
\`vignette("data-sources")\` for the columns.

## Examples

``` r
reg <- get_data_registry()
subset(reg, status == "served")
#>     state           family end_year                               source_id
#> 1      NJ          absence     2017           essa_accountability_workbooks
#> 2      NJ          absence     2017     school_performance_reports_database
#> 3      NJ          absence     2018           essa_accountability_workbooks
#> 4      NJ          absence     2018     school_performance_reports_database
#> 5      NJ          absence     2019           essa_accountability_workbooks
#> 6      NJ          absence     2019     school_performance_reports_database
#> 8      NJ          absence     2021     school_performance_reports_database
#> 9      NJ          absence     2022           essa_accountability_workbooks
#> 10     NJ          absence     2022     school_performance_reports_database
#> 11     NJ          absence     2023           essa_accountability_workbooks
#> 12     NJ          absence     2023     school_performance_reports_database
#> 13     NJ          absence     2024           essa_accountability_workbooks
#> 14     NJ          absence     2024     school_performance_reports_database
#> 15     NJ          absence     2025     school_performance_reports_database
#> 30     NJ       assessment     2004            legacy_nj_assessment_results
#> 31     NJ       assessment     2005            legacy_nj_assessment_results
#> 32     NJ       assessment     2006            legacy_nj_assessment_results
#> 33     NJ       assessment     2007            legacy_nj_assessment_results
#> 34     NJ       assessment     2008            legacy_nj_assessment_results
#> 35     NJ       assessment     2009            legacy_nj_assessment_results
#> 36     NJ       assessment     2010            legacy_nj_assessment_results
#> 37     NJ       assessment     2011            legacy_nj_assessment_results
#> 38     NJ       assessment     2012            legacy_nj_assessment_results
#> 39     NJ       assessment     2013            legacy_nj_assessment_results
#> 40     NJ       assessment     2014            legacy_nj_assessment_results
#> 41     NJ       assessment     2015          njsla_parcc_results_data_files
#> 42     NJ       assessment     2016          njsla_parcc_results_data_files
#> 43     NJ       assessment     2017          njsla_parcc_results_data_files
#> 44     NJ       assessment     2018          njsla_parcc_results_data_files
#> 45     NJ       assessment     2019          njsla_parcc_results_data_files
#> 48     NJ       assessment     2022                 access_for_ells_results
#> 49     NJ       assessment     2022                njgpa_results_data_files
#> 50     NJ       assessment     2022          njsla_parcc_results_data_files
#> 51     NJ       assessment     2023                 access_for_ells_results
#> 52     NJ       assessment     2023                njgpa_results_data_files
#> 53     NJ       assessment     2023          njsla_parcc_results_data_files
#> 54     NJ       assessment     2024                 access_for_ells_results
#> 55     NJ       assessment     2024                njgpa_results_data_files
#> 56     NJ       assessment     2024          njsla_parcc_results_data_files
#> 57     NJ       assessment     2025                 access_for_ells_results
#> 58     NJ       assessment     2025                njgpa_results_data_files
#> 59     NJ       assessment     2025          njsla_parcc_results_data_files
#> 60     NJ       assessment     2026                njgpa_results_data_files
#> 61     NJ       assessment     2026          njsla_parcc_results_data_files
#> 63     NJ              ell     2006                 fall_enrollment_reports
#> 64     NJ              ell     2007                 fall_enrollment_reports
#> 65     NJ              ell     2008                 fall_enrollment_reports
#> 66     NJ              ell     2009                 fall_enrollment_reports
#> 67     NJ              ell     2010                 fall_enrollment_reports
#> 68     NJ              ell     2011                 fall_enrollment_reports
#> 69     NJ              ell     2012                 fall_enrollment_reports
#> 70     NJ              ell     2013                 fall_enrollment_reports
#> 71     NJ              ell     2014                 fall_enrollment_reports
#> 72     NJ              ell     2015                 fall_enrollment_reports
#> 73     NJ              ell     2016                 fall_enrollment_reports
#> 74     NJ              ell     2017                 fall_enrollment_reports
#> 75     NJ              ell     2018                 fall_enrollment_reports
#> 76     NJ              ell     2019                 fall_enrollment_reports
#> 77     NJ              ell     2020                 fall_enrollment_reports
#> 78     NJ              ell     2021                 fall_enrollment_reports
#> 79     NJ              ell     2022                 fall_enrollment_reports
#> 80     NJ              ell     2023                 fall_enrollment_reports
#> 81     NJ              ell     2024                 fall_enrollment_reports
#> 82     NJ              ell     2025                 fall_enrollment_reports
#> 83     NJ              ell     2026                 fall_enrollment_reports
#> 84     NJ       enrollment     1999                 fall_enrollment_reports
#> 85     NJ       enrollment     2000                 fall_enrollment_reports
#> 86     NJ       enrollment     2001                 fall_enrollment_reports
#> 87     NJ       enrollment     2002                 fall_enrollment_reports
#> 88     NJ       enrollment     2003                 fall_enrollment_reports
#> 89     NJ       enrollment     2004                 fall_enrollment_reports
#> 90     NJ       enrollment     2005                 fall_enrollment_reports
#> 91     NJ       enrollment     2006                 fall_enrollment_reports
#> 92     NJ       enrollment     2007                 fall_enrollment_reports
#> 93     NJ       enrollment     2008                 fall_enrollment_reports
#> 94     NJ       enrollment     2009                 fall_enrollment_reports
#> 95     NJ       enrollment     2010                 fall_enrollment_reports
#> 96     NJ       enrollment     2011                 fall_enrollment_reports
#> 97     NJ       enrollment     2012                 fall_enrollment_reports
#> 98     NJ       enrollment     2013                 fall_enrollment_reports
#> 99     NJ       enrollment     2014                 fall_enrollment_reports
#> 100    NJ       enrollment     2015                 fall_enrollment_reports
#> 101    NJ       enrollment     2016                 fall_enrollment_reports
#> 102    NJ       enrollment     2017                 fall_enrollment_reports
#> 103    NJ       enrollment     2018                 fall_enrollment_reports
#> 104    NJ       enrollment     2019                 fall_enrollment_reports
#> 105    NJ       enrollment     2020                 fall_enrollment_reports
#> 106    NJ       enrollment     2021                 fall_enrollment_reports
#> 107    NJ       enrollment     2022                 fall_enrollment_reports
#> 108    NJ       enrollment     2023                 fall_enrollment_reports
#> 109    NJ       enrollment     2024                 fall_enrollment_reports
#> 110    NJ       enrollment     2025                 fall_enrollment_reports
#> 111    NJ       enrollment     2026                 fall_enrollment_reports
#> 115    NJ          finance     2001 taxpayers_guide_to_educational_spending
#> 116    NJ          finance     2002 taxpayers_guide_to_educational_spending
#> 117    NJ          finance     2003 taxpayers_guide_to_educational_spending
#> 118    NJ          finance     2004 taxpayers_guide_to_educational_spending
#> 119    NJ          finance     2005 taxpayers_guide_to_educational_spending
#> 120    NJ          finance     2006 taxpayers_guide_to_educational_spending
#> 121    NJ          finance     2007 taxpayers_guide_to_educational_spending
#> 122    NJ          finance     2008 taxpayers_guide_to_educational_spending
#> 123    NJ          finance     2009 taxpayers_guide_to_educational_spending
#> 124    NJ          finance     2010 taxpayers_guide_to_educational_spending
#> 125    NJ          finance     2011 taxpayers_guide_to_educational_spending
#> 126    NJ          finance     2012 taxpayers_guide_to_educational_spending
#> 127    NJ          finance     2013 taxpayers_guide_to_educational_spending
#> 128    NJ          finance     2014 taxpayers_guide_to_educational_spending
#> 129    NJ          finance     2015 taxpayers_guide_to_educational_spending
#> 130    NJ          finance     2016 taxpayers_guide_to_educational_spending
#> 131    NJ          finance     2017 taxpayers_guide_to_educational_spending
#> 132    NJ          finance     2018 taxpayers_guide_to_educational_spending
#> 133    NJ          finance     2019              state_aid_district_details
#> 134    NJ          finance     2019 taxpayers_guide_to_educational_spending
#> 135    NJ          finance     2020              state_aid_district_details
#> 136    NJ          finance     2020 taxpayers_guide_to_educational_spending
#> 137    NJ          finance     2021              state_aid_district_details
#> 138    NJ          finance     2021 taxpayers_guide_to_educational_spending
#> 139    NJ          finance     2022              state_aid_district_details
#> 140    NJ          finance     2022 taxpayers_guide_to_educational_spending
#> 141    NJ          finance     2023              state_aid_district_details
#> 142    NJ          finance     2023 taxpayers_guide_to_educational_spending
#> 143    NJ          finance     2024              state_aid_district_details
#> 144    NJ          finance     2024 taxpayers_guide_to_educational_spending
#> 145    NJ          finance     2025              state_aid_district_details
#> 146    NJ          finance     2026              state_aid_district_details
#> 147    NJ          finance     2027                  nj287_state_aid_parent
#> 150    NJ       graduation     2011 adjusted_cohort_graduation_rate_reports
#> 151    NJ       graduation     2012 adjusted_cohort_graduation_rate_reports
#> 152    NJ       graduation     2013 adjusted_cohort_graduation_rate_reports
#> 153    NJ       graduation     2014 adjusted_cohort_graduation_rate_reports
#> 154    NJ       graduation     2015 adjusted_cohort_graduation_rate_reports
#> 155    NJ       graduation     2016 adjusted_cohort_graduation_rate_reports
#> 156    NJ       graduation     2017 adjusted_cohort_graduation_rate_reports
#> 157    NJ       graduation     2018 adjusted_cohort_graduation_rate_reports
#> 158    NJ       graduation     2019 adjusted_cohort_graduation_rate_reports
#> 159    NJ       graduation     2020 adjusted_cohort_graduation_rate_reports
#> 160    NJ       graduation     2021 adjusted_cohort_graduation_rate_reports
#> 161    NJ       graduation     2021     school_performance_reports_database
#> 162    NJ       graduation     2022 adjusted_cohort_graduation_rate_reports
#> 163    NJ       graduation     2022     school_performance_reports_database
#> 164    NJ       graduation     2023 adjusted_cohort_graduation_rate_reports
#> 165    NJ       graduation     2023     school_performance_reports_database
#> 166    NJ       graduation     2024 adjusted_cohort_graduation_rate_reports
#> 167    NJ       graduation     2024     school_performance_reports_database
#> 168    NJ       graduation     2025 adjusted_cohort_graduation_rate_reports
#> 169    NJ       graduation     2025     school_performance_reports_database
#> 170    NJ             sped     2015      idea_618_public_reporting_archives
#> 171    NJ             sped     2016      idea_618_public_reporting_archives
#> 172    NJ             sped     2017      idea_618_public_reporting_archives
#> 173    NJ             sped     2018      idea_618_public_reporting_archives
#> 174    NJ             sped     2019      idea_618_public_reporting_archives
#> 175    NJ             sped     2020      idea_618_public_reporting_archives
#> 176    NJ             sped     2021      idea_618_public_reporting_archives
#> 177    NJ             sped     2022  idea_618_district_classification_rates
#> 178    NJ             sped     2022       opra_response_iep_counts_by_grade
#> 179    NJ             sped     2023  idea_618_district_classification_rates
#> 180    NJ             sped     2023       opra_response_iep_counts_by_grade
#> 181    NJ             sped     2024  idea_618_district_classification_rates
#> 182    NJ             sped     2024       opra_response_iep_counts_by_grade
#> 183    NJ             sped     2025  idea_618_district_classification_rates
#> 184    NJ             sped     2025       opra_response_iep_counts_by_grade
#> 185    NJ             sped     2026       opra_response_iep_counts_by_grade
#> 186    NJ sped_environment     2023        local_special_education_profiles
#> 187    NJ sped_environment     2024        local_special_education_profiles
#> 188    NJ sped_environment     2025        local_special_education_profiles
#> 190    NJ       sped_share     2023                  nj_sped_share_snapshot
#> 191    NJ       sped_share     2023       opra_response_iep_counts_by_grade
#> 192    NJ       sped_share     2024                  nj_sped_share_snapshot
#> 193    NJ       sped_share     2024       opra_response_iep_counts_by_grade
#> 194    NJ       sped_share     2025                  nj_sped_share_snapshot
#> 195    NJ       sped_share     2025       opra_response_iep_counts_by_grade
#> 196    NJ       sped_share     2026                  nj_sped_share_snapshot
#> 197    NJ       sped_share     2026       opra_response_iep_counts_by_grade
#> 200    NJ        stability     2024                   nj_stability_snapshot
#> 201    NJ        stability     2025                   nj_stability_snapshot
#>     variant status    mode                        fetcher n_source_files
#> 1      <NA> served package fetch_essa_chronic_absenteeism              1
#> 2      <NA> served package                  fetch_absence              0
#> 3      <NA> served package fetch_essa_chronic_absenteeism              1
#> 4      <NA> served package                  fetch_absence              0
#> 5      <NA> served package fetch_essa_chronic_absenteeism              1
#> 6      <NA> served package                  fetch_absence              0
#> 8      <NA> served package                  fetch_absence              0
#> 9      <NA> served package fetch_essa_chronic_absenteeism              1
#> 10     <NA> served package                  fetch_absence              0
#> 11     <NA> served package fetch_essa_chronic_absenteeism              1
#> 12     <NA> served package                  fetch_absence              0
#> 13     <NA> served package fetch_essa_chronic_absenteeism              1
#> 14     <NA> served package                  fetch_absence              0
#> 15     <NA> served package                  fetch_absence              0
#> 30     <NA> served    live            fetch_old_nj_assess              0
#> 31     <NA> served    live            fetch_old_nj_assess              0
#> 32     <NA> served    live            fetch_old_nj_assess              0
#> 33     <NA> served    live            fetch_old_nj_assess              0
#> 34     <NA> served    live            fetch_old_nj_assess              0
#> 35     <NA> served    live            fetch_old_nj_assess              0
#> 36     <NA> served    live            fetch_old_nj_assess              0
#> 37     <NA> served    live            fetch_old_nj_assess              0
#> 38     <NA> served    live            fetch_old_nj_assess              0
#> 39     <NA> served    live            fetch_old_nj_assess              0
#> 40     <NA> served    live            fetch_old_nj_assess              0
#> 41     <NA> served package                    fetch_parcc             18
#> 42     <NA> served package                    fetch_parcc             18
#> 43     <NA> served package                    fetch_parcc             18
#> 44     <NA> served package                    fetch_parcc             18
#> 45     <NA> served package                    fetch_parcc             20
#> 48     <NA> served package                   fetch_access              1
#> 49     <NA> served package                    fetch_njgpa              2
#> 50     <NA> served package                    fetch_parcc             19
#> 51     <NA> served package                   fetch_access              1
#> 52     <NA> served package                    fetch_njgpa              2
#> 53     <NA> served package                    fetch_parcc             19
#> 54     <NA> served package                   fetch_access              1
#> 55     <NA> served package                    fetch_njgpa              2
#> 56     <NA> served package                    fetch_parcc             19
#> 57     <NA> served package                   fetch_access              1
#> 58     <NA> served package                    fetch_njgpa              2
#> 59     <NA> served package                    fetch_parcc             19
#> 60     <NA> served package                    fetch_njgpa              2
#> 61     <NA> served package                    fetch_parcc             19
#> 63     <NA> served package                      fetch_ell              0
#> 64     <NA> served package                      fetch_ell              0
#> 65     <NA> served package                      fetch_ell              0
#> 66     <NA> served package                      fetch_ell              0
#> 67     <NA> served package                      fetch_ell              0
#> 68     <NA> served package                      fetch_ell              0
#> 69     <NA> served package                      fetch_ell              0
#> 70     <NA> served package                      fetch_ell              0
#> 71     <NA> served package                      fetch_ell              0
#> 72     <NA> served package                      fetch_ell              0
#> 73     <NA> served package                      fetch_ell              0
#> 74     <NA> served package                      fetch_ell              0
#> 75     <NA> served package                      fetch_ell              0
#> 76     <NA> served package                      fetch_ell              0
#> 77     <NA> served package                      fetch_ell              0
#> 78     <NA> served package                      fetch_ell              0
#> 79     <NA> served package                      fetch_ell              0
#> 80     <NA> served package                      fetch_ell              0
#> 81     <NA> served package                      fetch_ell              0
#> 82     <NA> served package                      fetch_ell              0
#> 83     <NA> served package                      fetch_ell              0
#> 84     <NA> served package                      fetch_enr              1
#> 85     <NA> served package                      fetch_enr              1
#> 86     <NA> served package                      fetch_enr              1
#> 87     <NA> served package                      fetch_enr              1
#> 88     <NA> served package                      fetch_enr              1
#> 89     <NA> served package                      fetch_enr              1
#> 90     <NA> served package                      fetch_enr              1
#> 91     <NA> served package                      fetch_enr              1
#> 92     <NA> served package                      fetch_enr              1
#> 93     <NA> served package                      fetch_enr              1
#> 94     <NA> served package                      fetch_enr              1
#> 95     <NA> served package                      fetch_enr              1
#> 96     <NA> served package                      fetch_enr              1
#> 97     <NA> served package                      fetch_enr              1
#> 98     <NA> served package                      fetch_enr              1
#> 99     <NA> served package                      fetch_enr              1
#> 100    <NA> served package                      fetch_enr              1
#> 101    <NA> served package                      fetch_enr              1
#> 102    <NA> served package                      fetch_enr              1
#> 103    <NA> served package                      fetch_enr              1
#> 104    <NA> served package                      fetch_enr              1
#> 105    <NA> served package                      fetch_enr              1
#> 106    <NA> served package                      fetch_enr              1
#> 107    <NA> served package                      fetch_enr              1
#> 108    <NA> served package                      fetch_enr              1
#> 109    <NA> served package                      fetch_enr              1
#> 110    <NA> served package                      fetch_enr              1
#> 111    <NA> served package                      fetch_enr              1
#> 115    <NA> served package                  fetch_finance              1
#> 116    <NA> served package                  fetch_finance              1
#> 117    <NA> served package                  fetch_finance              1
#> 118    <NA> served package                  fetch_finance              1
#> 119    <NA> served package                  fetch_finance              1
#> 120    <NA> served package                  fetch_finance              1
#> 121    <NA> served package                  fetch_finance              1
#> 122    <NA> served package                  fetch_finance              1
#> 123    <NA> served package                  fetch_finance              1
#> 124    <NA> served package                  fetch_finance              1
#> 125    <NA> served package                  fetch_finance              1
#> 126    <NA> served package                  fetch_finance              1
#> 127    <NA> served package                  fetch_finance              1
#> 128    <NA> served package                  fetch_finance              1
#> 129    <NA> served package                  fetch_finance              1
#> 130    <NA> served package                  fetch_finance              1
#> 131    <NA> served package                  fetch_finance              1
#> 132    <NA> served package                  fetch_finance              1
#> 133    <NA> served package fetch_finance; fetch_state_aid              1
#> 134    <NA> served package                  fetch_finance              1
#> 135    <NA> served package fetch_finance; fetch_state_aid              1
#> 136    <NA> served package                  fetch_finance              1
#> 137    <NA> served package fetch_finance; fetch_state_aid              1
#> 138    <NA> served package                  fetch_finance              1
#> 139    <NA> served package fetch_finance; fetch_state_aid              1
#> 140    <NA> served package                  fetch_finance              1
#> 141    <NA> served package fetch_finance; fetch_state_aid              1
#> 142    <NA> served package                  fetch_finance              1
#> 143    <NA> served package fetch_finance; fetch_state_aid              1
#> 144    <NA> served package                  fetch_finance              1
#> 145    <NA> served package fetch_finance; fetch_state_aid              1
#> 146    <NA> served package fetch_finance; fetch_state_aid              1
#> 147    <NA> served package                fetch_state_aid              1
#> 150    <NA> served package                fetch_grad_rate              1
#> 151    <NA> served package                fetch_grad_rate              2
#> 152    <NA> served package                fetch_grad_rate              2
#> 153    <NA> served package                fetch_grad_rate              2
#> 154    <NA> served package                fetch_grad_rate              2
#> 155    <NA> served package                fetch_grad_rate              2
#> 156    <NA> served package                fetch_grad_rate              2
#> 157    <NA> served package                fetch_grad_rate              2
#> 158    <NA> served package                fetch_grad_rate              2
#> 159    <NA> served package                fetch_grad_rate              1
#> 160    <NA> served package                fetch_grad_rate              1
#> 161    <NA> served package            fetch_6yr_grad_rate              0
#> 162    <NA> served package                fetch_grad_rate              1
#> 163    <NA> served package            fetch_6yr_grad_rate              0
#> 164    <NA> served package                fetch_grad_rate              1
#> 165    <NA> served package            fetch_6yr_grad_rate              0
#> 166    <NA> served package                fetch_grad_rate              1
#> 167    <NA> served package            fetch_6yr_grad_rate              0
#> 168    <NA> served package                fetch_grad_rate              1
#> 169    <NA> served package            fetch_6yr_grad_rate              0
#> 170    <NA> served package                     fetch_sped              1
#> 171    <NA> served package                     fetch_sped              1
#> 172    <NA> served package                     fetch_sped              1
#> 173    <NA> served package                     fetch_sped              1
#> 174    <NA> served package                     fetch_sped              1
#> 175    <NA> served package                     fetch_sped              1
#> 176    <NA> served package                     fetch_sped              1
#> 177    <NA> served package                     fetch_sped              1
#> 178    <NA> served package            fetch_sped_by_grade              0
#> 179    <NA> served package                     fetch_sped              1
#> 180    <NA> served package            fetch_sped_by_grade              0
#> 181    <NA> served package                     fetch_sped              1
#> 182    <NA> served package            fetch_sped_by_grade              0
#> 183    <NA> served package                     fetch_sped              1
#> 184    <NA> served package            fetch_sped_by_grade              0
#> 185    <NA> served package            fetch_sped_by_grade              0
#> 186    <NA> served package         fetch_sped_environment              0
#> 187    <NA> served package         fetch_sped_environment              0
#> 188    <NA> served package         fetch_sped_environment              1
#> 190    <NA> served package               fetch_sped_share              0
#> 191    <NA> served package               fetch_sped_share              0
#> 192    <NA> served package               fetch_sped_share              0
#> 193    <NA> served package               fetch_sped_share              0
#> 194    <NA> served package               fetch_sped_share              0
#> 195    <NA> served package               fetch_sped_share              0
#> 196    <NA> served package               fetch_sped_share              0
#> 197    <NA> served package               fetch_sped_share              0
#> 200    <NA> served package                fetch_stability              0
#> 201    <NA> served package                fetch_stability              0
#>     n_derived_files    bytes
#> 1                 0  3442626
#> 2                 0        0
#> 3                 0  3631234
#> 4                 0        0
#> 5                 0  3672490
#> 6                 0        0
#> 8                 0        0
#> 9                 0  2751149
#> 10                0        0
#> 11                0  2697380
#> 12                0        0
#> 13                0  2597391
#> 14                0        0
#> 15                0        0
#> 30                0        0
#> 31                0        0
#> 32                0        0
#> 33                0        0
#> 34                0        0
#> 35                0        0
#> 36                0        0
#> 37                0        0
#> 38                0        0
#> 39                0        0
#> 40                0        0
#> 41                0 22077840
#> 42                0 24627880
#> 43                0 25577534
#> 44                0 26314506
#> 45                0 27897867
#> 48                0   980487
#> 49                0  1243105
#> 50                0 25406340
#> 51                0   860682
#> 52                0  1392029
#> 53                0 25580754
#> 54                0   887457
#> 55                0  1305275
#> 56                0 25765921
#> 57                0   907180
#> 58                0  1325824
#> 59                0 26074275
#> 60                0  1754271
#> 61                0 34544672
#> 63                0        0
#> 64                0        0
#> 65                0        0
#> 66                0        0
#> 67                0        0
#> 68                0        0
#> 69                0        0
#> 70                0        0
#> 71                0        0
#> 72                0        0
#> 73                0        0
#> 74                0        0
#> 75                0        0
#> 76                0        0
#> 77                0        0
#> 78                0        0
#> 79                0        0
#> 80                0        0
#> 81                0        0
#> 82                0        0
#> 83                0        0
#> 84                0   465739
#> 85                0   536664
#> 86                0   446887
#> 87                0   485025
#> 88                0   459473
#> 89                0   537620
#> 90                0   456027
#> 91                0   459687
#> 92                0   481166
#> 93                0   569533
#> 94                0   575500
#> 95                0  1338684
#> 96                0  1095496
#> 97                0  2591290
#> 98                0  2578254
#> 99                0  2339971
#> 100               0  2616791
#> 101               0  2619194
#> 102               0  2627985
#> 103               0  2634898
#> 104               0  2678851
#> 105               0   763907
#> 106               0   733786
#> 107               0   734021
#> 108               0  1119856
#> 109               0  1061242
#> 110               0  1095121
#> 111               0  1061437
#> 115               0   572766
#> 116               0   585513
#> 117               0  1140308
#> 118               0  2259434
#> 119               0  2283208
#> 120               0  2294833
#> 121               0  1331465
#> 122               0  2325550
#> 123               0  2213595
#> 124               0  2358982
#> 125               0   590610
#> 126               0   649722
#> 127               0   599308
#> 128               0   593519
#> 129               0   802071
#> 130               0   804033
#> 131               0   810538
#> 132               0   970438
#> 133               0  1292364
#> 134               0  1040892
#> 135               0  1642279
#> 136               0  1343893
#> 137               0   921846
#> 138               0  1110723
#> 139               0  1867828
#> 140               0  1621328
#> 141               0  1760402
#> 142               0   871679
#> 143               0   961889
#> 144               0   772998
#> 145               0  1088273
#> 146               0    77477
#> 147               0    77136
#> 150               0   152576
#> 151               0  1331186
#> 152               0   373695
#> 153               0   377170
#> 154               0   381277
#> 155               0   399324
#> 156               0   401845
#> 157               0   574120
#> 158               0   608863
#> 159               0   534643
#> 160               0   536015
#> 161               0        0
#> 162               0   567385
#> 163               0        0
#> 164               0   548651
#> 165               0        0
#> 166               0   563820
#> 167               0        0
#> 168               0   563176
#> 169               0        0
#> 170               0  2492370
#> 171               0  3266204
#> 172               0  3131574
#> 173               0  4313159
#> 174               0  7937226
#> 175               0  5551373
#> 176               0  7510855
#> 177               0    91960
#> 178               0        0
#> 179               0    50069
#> 180               0        0
#> 181               0    46536
#> 182               0        0
#> 183               0   200265
#> 184               0        0
#> 185               0        0
#> 186               0        0
#> 187               0        0
#> 188               1  6766325
#> 190               0        0
#> 191               0        0
#> 192               0        0
#> 193               0        0
#> 194               0        0
#> 195               0        0
#> 196               0        0
#> 197               0        0
#> 200               0        0
#> 201               0        0
#>                                                                                                                                                            source_url
#> 1   https://www.nj.gov/education/title1/accountability/docs/18/Final%202016-17%20Accountability%20Workbook%20File,%20Comprehensive%20Support%20and%20Improvement.xlsx
#> 2                                                                                                                                                                <NA>
#> 3   https://www.nj.gov/education/title1/accountability/docs/18/Final%202017-18%20Accountability%20Workbook%20File,%20Comprehensive%20Support%20and%20Improvement.xlsx
#> 4                                                                                                                                                                <NA>
#> 5           https://www.nj.gov/education/title1/accountability/docs/19/2018-19%20Accountability%20Workbook%20File,%20Comprehensive%20Support%20and%20Improvement.xlsx
#> 6                                                                                                                                                                <NA>
#> 8                                                                                                                                                                <NA>
#> 9                                                     https://www.nj.gov/education/title1/accountability/docs/22/Public_Comprehensive_Workbook_File_January_2023.xlsx
#> 10                                                                                                                                                               <NA>
#> 11                     https://www.nj.gov/education/title1/accountability/docs/2024/2022_2023_Accountability_Workbook_File_Comprehensive_Support_and_Improvement.xlsx
#> 12                                                                                                                                                               <NA>
#> 13                       https://www.nj.gov/education/title1/accountability/docs/2024/2023_24_Accountability_Workbook_File_Comprehensive_Support_and_Improvement.xlsx
#> 14                                                                                                                                                               <NA>
#> 15                                                                                                                                                               <NA>
#> 30                                                                                                                                                               <NA>
#> 31                                                                                                                                                               <NA>
#> 32                                                                                                                                                               <NA>
#> 33                                                                                                                                                               <NA>
#> 34                                                                                                                                                               <NA>
#> 35                                                                                                                                                               <NA>
#> 36                                                                                                                                                               <NA>
#> 37                                                                                                                                                               <NA>
#> 38                                                                                                                                                               <NA>
#> 39                                                                                                                                                               <NA>
#> 40                                                                                                                                                               <NA>
#> 41                                                                                      https://www.nj.gov/education/assessment/results/reports/1415/parcc/ELA03.xlsx
#> 42                                                                                     https://www.nj.gov/education/assessment/results/reports/1516/spring/ELA03.xlsx
#> 43                                                                                     https://www.nj.gov/education/assessment/results/reports/1617/spring/ELA03.xlsx
#> 44                                                                                    https://www.nj.gov/education/assessment/results/reports/1718/spring/ELA004.xlsx
#> 45                                                            https://www.nj.gov/education/assessment/results/reports/1819/spring/ELA04%20NJSLA%20DATA%202018-19.xlsx
#> 48                                                                 https://www.nj.gov/education/assessment/results/reports/2122/dlm/ACCESS_ELLS_DataFile_2021-22.xlsx
#> 49                                                                  https://www.nj.gov/education/assessment/results/reports/2122/spring/ELAGP_NJGPA_DATA_2021-22.xlsx
#> 50                                                                  https://www.nj.gov/education/assessment/results/reports/2122/spring/ELA04_NJSLA_DATA_2021-22.xlsx
#> 51                                                              https://www.nj.gov/education/assessment/results/reports/2223/access/ACCESS_ELLS_DataFile_2022-23.xlsx
#> 52                                                                   https://www.nj.gov/education/assessment/results/reports/2223/njgpa/ELAGP_NJGPA_DATA_2022-23.xlsx
#> 53                                                                  https://www.nj.gov/education/assessment/results/reports/2223/spring/ELA04_NJSLA_DATA_2022-23.xlsx
#> 54                                                              https://www.nj.gov/education/assessment/results/reports/2324/access/ACCESS_ELLS_DataFile_2023-24.xlsx
#> 55                                                                   https://www.nj.gov/education/assessment/results/reports/2324/njgpa/ELAGP_NJGPA_DATA_2023-24.xlsx
#> 56                                                                  https://www.nj.gov/education/assessment/results/reports/2324/spring/ELA04_NJSLA_DATA_2023-24.xlsx
#> 57                                                              https://www.nj.gov/education/assessment/results/reports/2425/access/ACCESS_ELLS_DataFile_2024-25.xlsx
#> 58                                                             https://www.nj.gov/education/assessment/results/reports/2425/njgpa/ELAGP%20NJGPA%20DATA%202024-25.xlsx
#> 59                                                            https://www.nj.gov/education/assessment/results/reports/2425/spring/ELA04%20NJSLA%20DATA%202024-25.xlsx
#> 60                                                                   https://www.nj.gov/education/assessment/results/reports/2526/njgpa/ELAGP_NJGPA_DATA_2025_26.xlsx
#> 61                                                                   https://www.nj.gov/education/assessment/results/reports/2526/njsla/ELA03_NJSLA_DATA_2025_26.xlsx
#> 63                                                                                                                                                               <NA>
#> 64                                                                                                                                                               <NA>
#> 65                                                                                                                                                               <NA>
#> 66                                                                                                                                                               <NA>
#> 67                                                                                                                                                               <NA>
#> 68                                                                                                                                                               <NA>
#> 69                                                                                                                                                               <NA>
#> 70                                                                                                                                                               <NA>
#> 71                                                                                                                                                               <NA>
#> 72                                                                                                                                                               <NA>
#> 73                                                                                                                                                               <NA>
#> 74                                                                                                                                                               <NA>
#> 75                                                                                                                                                               <NA>
#> 76                                                                                                                                                               <NA>
#> 77                                                                                                                                                               <NA>
#> 78                                                                                                                                                               <NA>
#> 79                                                                                                                                                               <NA>
#> 80                                                                                                                                                               <NA>
#> 81                                                                                                                                                               <NA>
#> 82                                                                                                                                                               <NA>
#> 83                                                                                                                                                               <NA>
#> 84                                                                                                 https://www.nj.gov/education/doedata/enr/enr99/enrollment_9899.zip
#> 85                                                                                                 https://www.nj.gov/education/doedata/enr/enr00/enrollment_9900.zip
#> 86                                                                                                 https://www.nj.gov/education/doedata/enr/enr01/enrollment_0001.zip
#> 87                                                                                                 https://www.nj.gov/education/doedata/enr/enr02/enrollment_0102.zip
#> 88                                                                                                 https://www.nj.gov/education/doedata/enr/enr03/enrollment_0203.zip
#> 89                                                                                                 https://www.nj.gov/education/doedata/enr/enr04/enrollment_0304.zip
#> 90                                                                                                 https://www.nj.gov/education/doedata/enr/enr05/enrollment_0405.zip
#> 91                                                                                                 https://www.nj.gov/education/doedata/enr/enr06/enrollment_0506.zip
#> 92                                                                                                 https://www.nj.gov/education/doedata/enr/enr07/enrollment_0607.zip
#> 93                                                                                                 https://www.nj.gov/education/doedata/enr/enr08/enrollment_0708.zip
#> 94                                                                                                 https://www.nj.gov/education/doedata/enr/enr09/enrollment_0809.zip
#> 95                                                                                                 https://www.nj.gov/education/doedata/enr/enr10/enrollment_0910.zip
#> 96                                                                                                 https://www.nj.gov/education/doedata/enr/enr11/enrollment_1011.zip
#> 97                                                                                                 https://www.nj.gov/education/doedata/enr/enr12/enrollment_1112.zip
#> 98                                                                                                 https://www.nj.gov/education/doedata/enr/enr13/enrollment_1213.zip
#> 99                                                                                                 https://www.nj.gov/education/doedata/enr/enr14/enrollment_1314.zip
#> 100                                                                                                https://www.nj.gov/education/doedata/enr/enr15/enrollment_1415.zip
#> 101                                                                                                https://www.nj.gov/education/doedata/enr/enr16/enrollment_1516.zip
#> 102                                                                                                https://www.nj.gov/education/doedata/enr/enr17/enrollment_1617.zip
#> 103                                                                                                https://www.nj.gov/education/doedata/enr/enr18/enrollment_1718.zip
#> 104                                                                                                https://www.nj.gov/education/doedata/enr/enr19/enrollment_1819.zip
#> 105                                                                                                https://www.nj.gov/education/doedata/enr/enr20/enrollment_1920.zip
#> 106                                                                                                https://www.nj.gov/education/doedata/enr/enr21/enrollment_2021.zip
#> 107                                                                                                https://www.nj.gov/education/doedata/enr/enr22/enrollment_2122.zip
#> 108                                                                                                https://www.nj.gov/education/doedata/enr/enr23/enrollment_2223.zip
#> 109                                                                                                https://www.nj.gov/education/doedata/enr/enr24/enrollment_2324.zip
#> 110                                                                                                https://www.nj.gov/education/doedata/enr/enr25/enrollment_2425.zip
#> 111                                                                                                https://www.nj.gov/education/doedata/enr/enr26/Enrollment_2526.zip
#> 115                                                                                                              https://www.nj.gov/education/guide/docs/2001_CSG.zip
#> 116                                                                                                              https://www.nj.gov/education/guide/docs/2002_CSG.zip
#> 117                                                                                                              https://www.nj.gov/education/guide/docs/2003_CSG.zip
#> 118                                                                                                              https://www.nj.gov/education/guide/docs/2004_CSG.zip
#> 119                                                                                                              https://www.nj.gov/education/guide/docs/2005_CSG.zip
#> 120                                                                                                              https://www.nj.gov/education/guide/docs/2006_CSG.zip
#> 121                                                                                                              https://www.nj.gov/education/guide/docs/2007_CSG.zip
#> 122                                                                                                              https://www.nj.gov/education/guide/docs/2008_CSG.zip
#> 123                                                                                                              https://www.nj.gov/education/guide/docs/2009_CSG.zip
#> 124                                                                                                              https://www.nj.gov/education/guide/docs/2010_CSG.zip
#> 125                                                                                                             https://www.nj.gov/education/guide/docs/2011_TGES.zip
#> 126                                                                                                             https://www.nj.gov/education/guide/docs/2012_TGES.zip
#> 127                                                                                                             https://www.nj.gov/education/guide/docs/2013_TGES.zip
#> 128                                                                                                             https://www.nj.gov/education/guide/docs/2014_TGES.zip
#> 129                                                                                                             https://www.nj.gov/education/guide/docs/2015_TGES.zip
#> 130                                                                                                             https://www.nj.gov/education/guide/docs/2016_TGES.zip
#> 131                                                                                                             https://www.nj.gov/education/guide/docs/2017_TGES.zip
#> 132                                                                                                             https://www.nj.gov/education/guide/docs/2018_TGES.zip
#> 133                                                                                                        https://www.nj.gov/education/stateaid/zippedfiles/1819.zip
#> 134                                                                                                             https://www.nj.gov/education/guide/docs/2019_TGES.zip
#> 135                                                                                                        https://www.nj.gov/education/stateaid/zippedfiles/1920.zip
#> 136                                                                                                             https://www.nj.gov/education/guide/docs/2020_TGES.zip
#> 137                                                                                                        https://www.nj.gov/education/stateaid/zippedfiles/2021.zip
#> 138                                                                                                             https://www.nj.gov/education/guide/docs/2021_TGES.zip
#> 139                                                                                                        https://www.nj.gov/education/stateaid/zippedfiles/2122.zip
#> 140                                                                                                             https://www.nj.gov/education/guide/docs/2022_TGES.zip
#> 141                                                                                                        https://www.nj.gov/education/stateaid/zippedfiles/2223.zip
#> 142                                                                                                             https://www.nj.gov/education/guide/docs/2023_TGES.zip
#> 143                                                                                                        https://www.nj.gov/education/stateaid/zippedfiles/2324.zip
#> 144                                                                                                    https://www.nj.gov/education/guide/docs/2024/TGES24_Zipped.zip
#> 145                                                                                                        https://www.nj.gov/education/stateaid/zippedfiles/2425.zip
#> 146                                                                                         https://www.nj.gov/education/stateaid/2526/FY26_GBM_District_Details.xlsx
#> 147                                                                                         https://www.nj.gov/education/stateaid/2627/FY27_GBM_District_Details.xlsx
#> 150                                                                                       https://www.nj.gov/education/spr/adddata/doc/acgrdocs/ACGR2012_gradrate.xls
#> 151                                                                                            https://www.nj.gov/education/spr/adddata/doc/acgrdocs/ACGR2012_grd.xls
#> 152                                                                                         https://www.nj.gov/education/spr/adddata/doc/acgrdocs/ACGR2013_4Year.xlsx
#> 153                                                                                         https://www.nj.gov/education/spr/adddata/doc/acgrdocs/ACGR2014_4Year.xlsx
#> 154                                                                                         https://www.nj.gov/education/spr/adddata/doc/acgrdocs/ACGR2015_4Year.xlsx
#> 155                                                                                         https://www.nj.gov/education/spr/adddata/doc/acgrdocs/ACGR2016_4Year.xlsx
#> 156                                                                                         https://www.nj.gov/education/spr/adddata/doc/acgrdocs/ACGR2017_4Year.xlsx
#> 157                                                                               https://www.nj.gov/education/spr/adddata/doc/acgrdocs/ACGR2018_4YearGraduation.xlsx
#> 158                                  https://www.nj.gov/education/spr/adddata/doc/acgrdocs/ACGR2019_Cohort2019_4-YearAdjustedCohortGraduationRatesByStudentGroup.xlsx
#> 159                                   https://www.nj.gov/education/spr/adddata/doc/acgrdocs/Cohort2020_4YearAdjustedCohortGraduationRatesandCountsbyStudentGroup.xlsx
#> 160                                   https://www.nj.gov/education/spr/adddata/doc/acgrdocs/Cohort2021_4YearAdjustedCohortGraduationRatesandCountsbyStudentGroup.xlsx
#> 161                                                                                                                                                              <NA>
#> 162                                   https://www.nj.gov/education/spr/adddata/doc/acgrdocs/Cohort2022_4YearAdjustedCohortGraduationRatesandCountsbyStudentGroup.xlsx
#> 163                                                                                                                                                              <NA>
#> 164                                            https://www.nj.gov/education/spr/adddata/doc/acgrdocs/Cohort2023_4YearAdjustedCohortGraduationRatesbyStudentGroup.xlsx
#> 165                                                                                                                                                              <NA>
#> 166                                            https://www.nj.gov/education/spr/adddata/doc/acgrdocs/Cohort2024_4YearAdjustedCohortGraduationRatesbyStudentGroup.xlsx
#> 167                                                                                                                                                              <NA>
#> 168                                            https://www.nj.gov/education/spr/adddata/doc/acgrdocs/Cohort2025_4YearAdjustedCohortGraduationRatesbyStudentGroup.xlsx
#> 169                                                                                                                                                              <NA>
#> 170                                                                                       https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2014.zip
#> 171                                                                                       https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2015.zip
#> 172                                                                                       https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2016.zip
#> 173                                                                                       https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2017.zip
#> 174                                                                                       https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2018.zip
#> 175                                                                                       https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2019.zip
#> 176                                                                                       https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2020.zip
#> 177                                                        https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2022%20data/Lea_Classification_Pub.xlsx
#> 178                                                                                                                                                              <NA>
#> 179               https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2022public618data/District_Enrollment_vs_SpecialED_Rates_Publicdata_3_21Age.xlsx
#> 180                                                                                                                                                              <NA>
#> 181                                  https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2023_618data/DistrictWide_ClassificationRate_2324_public.xlsx
#> 182                                                                                                                                                              <NA>
#> 183                               https://www.nj.gov/education/specialed/monitor/ideapublicdata/docs/2025_618data/2025IDEA618PublicReporting_ClassificationRates.xlsx
#> 184                                                                                                                                                              <NA>
#> 185                                                                                                                                                              <NA>
#> 186                                                                                                                                                              <NA>
#> 187                                                                                                                                                              <NA>
#> 188                                                                                       https://public.tableau.com/workbooks/SPPAPRLocalProfiles.twb?showVizHome=no
#> 190                                                                                                                                                              <NA>
#> 191                                                                                                                                                              <NA>
#> 192                                                                                                                                                              <NA>
#> 193                                                                                                                                                              <NA>
#> 194                                                                                                                                                              <NA>
#> 195                                                                                                                                                              <NA>
#> 196                                                                                                                                                              <NA>
#> 197                                                                                                                                                              <NA>
#> 200                                                                                                                                                              <NA>
#> 201                                                                                                                                                              <NA>
#>                              publisher publisher_type
#> 1   New Jersey Department of Education      state_doe
#> 2   New Jersey Department of Education      state_doe
#> 3   New Jersey Department of Education      state_doe
#> 4   New Jersey Department of Education      state_doe
#> 5   New Jersey Department of Education      state_doe
#> 6   New Jersey Department of Education      state_doe
#> 8   New Jersey Department of Education      state_doe
#> 9   New Jersey Department of Education      state_doe
#> 10  New Jersey Department of Education      state_doe
#> 11  New Jersey Department of Education      state_doe
#> 12  New Jersey Department of Education      state_doe
#> 13  New Jersey Department of Education      state_doe
#> 14  New Jersey Department of Education      state_doe
#> 15  New Jersey Department of Education      state_doe
#> 30  New Jersey Department of Education      state_doe
#> 31  New Jersey Department of Education      state_doe
#> 32  New Jersey Department of Education      state_doe
#> 33  New Jersey Department of Education      state_doe
#> 34  New Jersey Department of Education      state_doe
#> 35  New Jersey Department of Education      state_doe
#> 36  New Jersey Department of Education      state_doe
#> 37  New Jersey Department of Education      state_doe
#> 38  New Jersey Department of Education      state_doe
#> 39  New Jersey Department of Education      state_doe
#> 40  New Jersey Department of Education      state_doe
#> 41  New Jersey Department of Education      state_doe
#> 42  New Jersey Department of Education      state_doe
#> 43  New Jersey Department of Education      state_doe
#> 44  New Jersey Department of Education      state_doe
#> 45  New Jersey Department of Education      state_doe
#> 48  New Jersey Department of Education      state_doe
#> 49  New Jersey Department of Education      state_doe
#> 50  New Jersey Department of Education      state_doe
#> 51  New Jersey Department of Education      state_doe
#> 52  New Jersey Department of Education      state_doe
#> 53  New Jersey Department of Education      state_doe
#> 54  New Jersey Department of Education      state_doe
#> 55  New Jersey Department of Education      state_doe
#> 56  New Jersey Department of Education      state_doe
#> 57  New Jersey Department of Education      state_doe
#> 58  New Jersey Department of Education      state_doe
#> 59  New Jersey Department of Education      state_doe
#> 60  New Jersey Department of Education      state_doe
#> 61  New Jersey Department of Education      state_doe
#> 63  New Jersey Department of Education      state_doe
#> 64  New Jersey Department of Education      state_doe
#> 65  New Jersey Department of Education      state_doe
#> 66  New Jersey Department of Education      state_doe
#> 67  New Jersey Department of Education      state_doe
#> 68  New Jersey Department of Education      state_doe
#> 69  New Jersey Department of Education      state_doe
#> 70  New Jersey Department of Education      state_doe
#> 71  New Jersey Department of Education      state_doe
#> 72  New Jersey Department of Education      state_doe
#> 73  New Jersey Department of Education      state_doe
#> 74  New Jersey Department of Education      state_doe
#> 75  New Jersey Department of Education      state_doe
#> 76  New Jersey Department of Education      state_doe
#> 77  New Jersey Department of Education      state_doe
#> 78  New Jersey Department of Education      state_doe
#> 79  New Jersey Department of Education      state_doe
#> 80  New Jersey Department of Education      state_doe
#> 81  New Jersey Department of Education      state_doe
#> 82  New Jersey Department of Education      state_doe
#> 83  New Jersey Department of Education      state_doe
#> 84  New Jersey Department of Education      state_doe
#> 85  New Jersey Department of Education      state_doe
#> 86  New Jersey Department of Education      state_doe
#> 87  New Jersey Department of Education      state_doe
#> 88  New Jersey Department of Education      state_doe
#> 89  New Jersey Department of Education      state_doe
#> 90  New Jersey Department of Education      state_doe
#> 91  New Jersey Department of Education      state_doe
#> 92  New Jersey Department of Education      state_doe
#> 93  New Jersey Department of Education      state_doe
#> 94  New Jersey Department of Education      state_doe
#> 95  New Jersey Department of Education      state_doe
#> 96  New Jersey Department of Education      state_doe
#> 97  New Jersey Department of Education      state_doe
#> 98  New Jersey Department of Education      state_doe
#> 99  New Jersey Department of Education      state_doe
#> 100 New Jersey Department of Education      state_doe
#> 101 New Jersey Department of Education      state_doe
#> 102 New Jersey Department of Education      state_doe
#> 103 New Jersey Department of Education      state_doe
#> 104 New Jersey Department of Education      state_doe
#> 105 New Jersey Department of Education      state_doe
#> 106 New Jersey Department of Education      state_doe
#> 107 New Jersey Department of Education      state_doe
#> 108 New Jersey Department of Education      state_doe
#> 109 New Jersey Department of Education      state_doe
#> 110 New Jersey Department of Education      state_doe
#> 111 New Jersey Department of Education      state_doe
#> 115 New Jersey Department of Education      state_doe
#> 116 New Jersey Department of Education      state_doe
#> 117 New Jersey Department of Education      state_doe
#> 118 New Jersey Department of Education      state_doe
#> 119 New Jersey Department of Education      state_doe
#> 120 New Jersey Department of Education      state_doe
#> 121 New Jersey Department of Education      state_doe
#> 122 New Jersey Department of Education      state_doe
#> 123 New Jersey Department of Education      state_doe
#> 124 New Jersey Department of Education      state_doe
#> 125 New Jersey Department of Education      state_doe
#> 126 New Jersey Department of Education      state_doe
#> 127 New Jersey Department of Education      state_doe
#> 128 New Jersey Department of Education      state_doe
#> 129 New Jersey Department of Education      state_doe
#> 130 New Jersey Department of Education      state_doe
#> 131 New Jersey Department of Education      state_doe
#> 132 New Jersey Department of Education      state_doe
#> 133 New Jersey Department of Education      state_doe
#> 134 New Jersey Department of Education      state_doe
#> 135 New Jersey Department of Education      state_doe
#> 136 New Jersey Department of Education      state_doe
#> 137 New Jersey Department of Education      state_doe
#> 138 New Jersey Department of Education      state_doe
#> 139 New Jersey Department of Education      state_doe
#> 140 New Jersey Department of Education      state_doe
#> 141 New Jersey Department of Education      state_doe
#> 142 New Jersey Department of Education      state_doe
#> 143 New Jersey Department of Education      state_doe
#> 144 New Jersey Department of Education      state_doe
#> 145 New Jersey Department of Education      state_doe
#> 146 New Jersey Department of Education      state_doe
#> 147 New Jersey Department of Education      state_doe
#> 150 New Jersey Department of Education      state_doe
#> 151 New Jersey Department of Education      state_doe
#> 152 New Jersey Department of Education      state_doe
#> 153 New Jersey Department of Education      state_doe
#> 154 New Jersey Department of Education      state_doe
#> 155 New Jersey Department of Education      state_doe
#> 156 New Jersey Department of Education      state_doe
#> 157 New Jersey Department of Education      state_doe
#> 158 New Jersey Department of Education      state_doe
#> 159 New Jersey Department of Education      state_doe
#> 160 New Jersey Department of Education      state_doe
#> 161 New Jersey Department of Education      state_doe
#> 162 New Jersey Department of Education      state_doe
#> 163 New Jersey Department of Education      state_doe
#> 164 New Jersey Department of Education      state_doe
#> 165 New Jersey Department of Education      state_doe
#> 166 New Jersey Department of Education      state_doe
#> 167 New Jersey Department of Education      state_doe
#> 168 New Jersey Department of Education      state_doe
#> 169 New Jersey Department of Education      state_doe
#> 170 New Jersey Department of Education      state_doe
#> 171 New Jersey Department of Education      state_doe
#> 172 New Jersey Department of Education      state_doe
#> 173 New Jersey Department of Education      state_doe
#> 174 New Jersey Department of Education      state_doe
#> 175 New Jersey Department of Education      state_doe
#> 176 New Jersey Department of Education      state_doe
#> 177 New Jersey Department of Education      state_doe
#> 178 New Jersey Department of Education      state_doe
#> 179 New Jersey Department of Education      state_doe
#> 180 New Jersey Department of Education      state_doe
#> 181 New Jersey Department of Education      state_doe
#> 182 New Jersey Department of Education      state_doe
#> 183 New Jersey Department of Education      state_doe
#> 184 New Jersey Department of Education      state_doe
#> 185 New Jersey Department of Education      state_doe
#> 186 New Jersey Department of Education      state_doe
#> 187 New Jersey Department of Education      state_doe
#> 188 New Jersey Department of Education      state_doe
#> 190 New Jersey Department of Education      state_doe
#> 191 New Jersey Department of Education      state_doe
#> 192 New Jersey Department of Education      state_doe
#> 193 New Jersey Department of Education      state_doe
#> 194 New Jersey Department of Education      state_doe
#> 195 New Jersey Department of Education      state_doe
#> 196 New Jersey Department of Education      state_doe
#> 197 New Jersey Department of Education      state_doe
#> 200 New Jersey Department of Education      state_doe
#> 201 New Jersey Department of Education      state_doe
#>                                                                         title
#> 1   ESSA accountability workbook files, Comprehensive Support and Improvement
#> 2        School Performance Reports downloadable data, school detail database
#> 3   ESSA accountability workbook files, Comprehensive Support and Improvement
#> 4        School Performance Reports downloadable data, school detail database
#> 5   ESSA accountability workbook files, Comprehensive Support and Improvement
#> 6        School Performance Reports downloadable data, school detail database
#> 8        School Performance Reports downloadable data, school detail database
#> 9   ESSA accountability workbook files, Comprehensive Support and Improvement
#> 10       School Performance Reports downloadable data, school detail database
#> 11  ESSA accountability workbook files, Comprehensive Support and Improvement
#> 12       School Performance Reports downloadable data, school detail database
#> 13  ESSA accountability workbook files, Comprehensive Support and Improvement
#> 14       School Performance Reports downloadable data, school detail database
#> 15       School Performance Reports downloadable data, school detail database
#> 30                           NJASK GEPA and HSPA original state summary files
#> 31                           NJASK GEPA and HSPA original state summary files
#> 32                           NJASK GEPA and HSPA original state summary files
#> 33                           NJASK GEPA and HSPA original state summary files
#> 34                           NJASK GEPA and HSPA original state summary files
#> 35                           NJASK GEPA and HSPA original state summary files
#> 36                           NJASK GEPA and HSPA original state summary files
#> 37                           NJASK GEPA and HSPA original state summary files
#> 38                           NJASK GEPA and HSPA original state summary files
#> 39                           NJASK GEPA and HSPA original state summary files
#> 40                           NJASK GEPA and HSPA original state summary files
#> 41                    NJSLA and PARCC results data files by grade and subject
#> 42                    NJSLA and PARCC results data files by grade and subject
#> 43                    NJSLA and PARCC results data files by grade and subject
#> 44                    NJSLA and PARCC results data files by grade and subject
#> 45                    NJSLA and PARCC results data files by grade and subject
#> 48                                         ACCESS for ELLs results data files
#> 49            New Jersey Graduation Proficiency Assessment results data files
#> 50                    NJSLA and PARCC results data files by grade and subject
#> 51                                         ACCESS for ELLs results data files
#> 52            New Jersey Graduation Proficiency Assessment results data files
#> 53                    NJSLA and PARCC results data files by grade and subject
#> 54                                         ACCESS for ELLs results data files
#> 55            New Jersey Graduation Proficiency Assessment results data files
#> 56                    NJSLA and PARCC results data files by grade and subject
#> 57                                         ACCESS for ELLs results data files
#> 58            New Jersey Graduation Proficiency Assessment results data files
#> 59                    NJSLA and PARCC results data files by grade and subject
#> 60            New Jersey Graduation Proficiency Assessment results data files
#> 61                    NJSLA and PARCC results data files by grade and subject
#> 63                                                    Fall Enrollment Reports
#> 64                                                    Fall Enrollment Reports
#> 65                                                    Fall Enrollment Reports
#> 66                                                    Fall Enrollment Reports
#> 67                                                    Fall Enrollment Reports
#> 68                                                    Fall Enrollment Reports
#> 69                                                    Fall Enrollment Reports
#> 70                                                    Fall Enrollment Reports
#> 71                                                    Fall Enrollment Reports
#> 72                                                    Fall Enrollment Reports
#> 73                                                    Fall Enrollment Reports
#> 74                                                    Fall Enrollment Reports
#> 75                                                    Fall Enrollment Reports
#> 76                                                    Fall Enrollment Reports
#> 77                                                    Fall Enrollment Reports
#> 78                                                    Fall Enrollment Reports
#> 79                                                    Fall Enrollment Reports
#> 80                                                    Fall Enrollment Reports
#> 81                                                    Fall Enrollment Reports
#> 82                                                    Fall Enrollment Reports
#> 83                                                    Fall Enrollment Reports
#> 84                                                    Fall Enrollment Reports
#> 85                                                    Fall Enrollment Reports
#> 86                                                    Fall Enrollment Reports
#> 87                                                    Fall Enrollment Reports
#> 88                                                    Fall Enrollment Reports
#> 89                                                    Fall Enrollment Reports
#> 90                                                    Fall Enrollment Reports
#> 91                                                    Fall Enrollment Reports
#> 92                                                    Fall Enrollment Reports
#> 93                                                    Fall Enrollment Reports
#> 94                                                    Fall Enrollment Reports
#> 95                                                    Fall Enrollment Reports
#> 96                                                    Fall Enrollment Reports
#> 97                                                    Fall Enrollment Reports
#> 98                                                    Fall Enrollment Reports
#> 99                                                    Fall Enrollment Reports
#> 100                                                   Fall Enrollment Reports
#> 101                                                   Fall Enrollment Reports
#> 102                                                   Fall Enrollment Reports
#> 103                                                   Fall Enrollment Reports
#> 104                                                   Fall Enrollment Reports
#> 105                                                   Fall Enrollment Reports
#> 106                                                   Fall Enrollment Reports
#> 107                                                   Fall Enrollment Reports
#> 108                                                   Fall Enrollment Reports
#> 109                                                   Fall Enrollment Reports
#> 110                                                   Fall Enrollment Reports
#> 111                                                   Fall Enrollment Reports
#> 115                                  Taxpayers' Guide to Educational Spending
#> 116                                  Taxpayers' Guide to Educational Spending
#> 117                                  Taxpayers' Guide to Educational Spending
#> 118                                  Taxpayers' Guide to Educational Spending
#> 119                                  Taxpayers' Guide to Educational Spending
#> 120                                  Taxpayers' Guide to Educational Spending
#> 121                                  Taxpayers' Guide to Educational Spending
#> 122                                  Taxpayers' Guide to Educational Spending
#> 123                                  Taxpayers' Guide to Educational Spending
#> 124                                  Taxpayers' Guide to Educational Spending
#> 125                                  Taxpayers' Guide to Educational Spending
#> 126                                  Taxpayers' Guide to Educational Spending
#> 127                                  Taxpayers' Guide to Educational Spending
#> 128                                  Taxpayers' Guide to Educational Spending
#> 129                                  Taxpayers' Guide to Educational Spending
#> 130                                  Taxpayers' Guide to Educational Spending
#> 131                                  Taxpayers' Guide to Educational Spending
#> 132                                  Taxpayers' Guide to Educational Spending
#> 133                            State aid summaries, district details workbook
#> 134                                  Taxpayers' Guide to Educational Spending
#> 135                            State aid summaries, district details workbook
#> 136                                  Taxpayers' Guide to Educational Spending
#> 137                            State aid summaries, district details workbook
#> 138                                  Taxpayers' Guide to Educational Spending
#> 139                            State aid summaries, district details workbook
#> 140                                  Taxpayers' Guide to Educational Spending
#> 141                            State aid summaries, district details workbook
#> 142                                  Taxpayers' Guide to Educational Spending
#> 143                            State aid summaries, district details workbook
#> 144                                  Taxpayers' Guide to Educational Spending
#> 145                            State aid summaries, district details workbook
#> 146                            State aid summaries, district details workbook
#> 147                           FY2027 Governor Budget Message District Details
#> 150                                   Adjusted Cohort Graduation Rate Reports
#> 151                                   Adjusted Cohort Graduation Rate Reports
#> 152                                   Adjusted Cohort Graduation Rate Reports
#> 153                                   Adjusted Cohort Graduation Rate Reports
#> 154                                   Adjusted Cohort Graduation Rate Reports
#> 155                                   Adjusted Cohort Graduation Rate Reports
#> 156                                   Adjusted Cohort Graduation Rate Reports
#> 157                                   Adjusted Cohort Graduation Rate Reports
#> 158                                   Adjusted Cohort Graduation Rate Reports
#> 159                                   Adjusted Cohort Graduation Rate Reports
#> 160                                   Adjusted Cohort Graduation Rate Reports
#> 161      School Performance Reports downloadable data, school detail database
#> 162                                   Adjusted Cohort Graduation Rate Reports
#> 163      School Performance Reports downloadable data, school detail database
#> 164                                   Adjusted Cohort Graduation Rate Reports
#> 165      School Performance Reports downloadable data, school detail database
#> 166                                   Adjusted Cohort Graduation Rate Reports
#> 167      School Performance Reports downloadable data, school detail database
#> 168                                   Adjusted Cohort Graduation Rate Reports
#> 169      School Performance Reports downloadable data, school detail database
#> 170                         IDEA Part B public reporting, yearly archive zips
#> 171                         IDEA Part B public reporting, yearly archive zips
#> 172                         IDEA Part B public reporting, yearly archive zips
#> 173                         IDEA Part B public reporting, yearly archive zips
#> 174                         IDEA Part B public reporting, yearly archive zips
#> 175                         IDEA Part B public reporting, yearly archive zips
#> 176                         IDEA Part B public reporting, yearly archive zips
#> 177               IDEA Part B public reporting, district classification rates
#> 178 Response to OPRA request C255254, active IEP counts by district and grade
#> 179               IDEA Part B public reporting, district classification rates
#> 180 Response to OPRA request C255254, active IEP counts by district and grade
#> 181               IDEA Part B public reporting, district classification rates
#> 182 Response to OPRA request C255254, active IEP counts by district and grade
#> 183               IDEA Part B public reporting, district classification rates
#> 184 Response to OPRA request C255254, active IEP counts by district and grade
#> 185 Response to OPRA request C255254, active IEP counts by district and grade
#> 186                                          Local Special Education Profiles
#> 187                                          Local Special Education Profiles
#> 188                                          Local Special Education Profiles
#> 190            IDEA classification, OPRA IEP grade counts and Fall Enrollment
#> 191 Response to OPRA request C255254, active IEP counts by district and grade
#> 192            IDEA classification, OPRA IEP grade counts and Fall Enrollment
#> 193 Response to OPRA request C255254, active IEP counts by district and grade
#> 194            IDEA classification, OPRA IEP grade counts and Fall Enrollment
#> 195 Response to OPRA request C255254, active IEP counts by district and grade
#> 196            IDEA classification, OPRA IEP grade counts and Fall Enrollment
#> 197 Response to OPRA request C255254, active IEP counts by district and grade
#> 200               School Performance Reports six-year high school persistence
#> 201               School Performance Reports six-year high school persistence
#>          year_basis
#> 1   school_year_end
#> 2   school_year_end
#> 3   school_year_end
#> 4   school_year_end
#> 5   school_year_end
#> 6   school_year_end
#> 8   school_year_end
#> 9   school_year_end
#> 10  school_year_end
#> 11  school_year_end
#> 12  school_year_end
#> 13  school_year_end
#> 14  school_year_end
#> 15  school_year_end
#> 30  school_year_end
#> 31  school_year_end
#> 32  school_year_end
#> 33  school_year_end
#> 34  school_year_end
#> 35  school_year_end
#> 36  school_year_end
#> 37  school_year_end
#> 38  school_year_end
#> 39  school_year_end
#> 40  school_year_end
#> 41  school_year_end
#> 42  school_year_end
#> 43  school_year_end
#> 44  school_year_end
#> 45  school_year_end
#> 48  school_year_end
#> 49  school_year_end
#> 50  school_year_end
#> 51  school_year_end
#> 52  school_year_end
#> 53  school_year_end
#> 54  school_year_end
#> 55  school_year_end
#> 56  school_year_end
#> 57  school_year_end
#> 58  school_year_end
#> 59  school_year_end
#> 60  school_year_end
#> 61  school_year_end
#> 63  school_year_end
#> 64  school_year_end
#> 65  school_year_end
#> 66  school_year_end
#> 67  school_year_end
#> 68  school_year_end
#> 69  school_year_end
#> 70  school_year_end
#> 71  school_year_end
#> 72  school_year_end
#> 73  school_year_end
#> 74  school_year_end
#> 75  school_year_end
#> 76  school_year_end
#> 77  school_year_end
#> 78  school_year_end
#> 79  school_year_end
#> 80  school_year_end
#> 81  school_year_end
#> 82  school_year_end
#> 83  school_year_end
#> 84  school_year_end
#> 85  school_year_end
#> 86  school_year_end
#> 87  school_year_end
#> 88  school_year_end
#> 89  school_year_end
#> 90  school_year_end
#> 91  school_year_end
#> 92  school_year_end
#> 93  school_year_end
#> 94  school_year_end
#> 95  school_year_end
#> 96  school_year_end
#> 97  school_year_end
#> 98  school_year_end
#> 99  school_year_end
#> 100 school_year_end
#> 101 school_year_end
#> 102 school_year_end
#> 103 school_year_end
#> 104 school_year_end
#> 105 school_year_end
#> 106 school_year_end
#> 107 school_year_end
#> 108 school_year_end
#> 109 school_year_end
#> 110 school_year_end
#> 111 school_year_end
#> 115     fiscal_year
#> 116     fiscal_year
#> 117     fiscal_year
#> 118     fiscal_year
#> 119     fiscal_year
#> 120     fiscal_year
#> 121     fiscal_year
#> 122     fiscal_year
#> 123     fiscal_year
#> 124     fiscal_year
#> 125     fiscal_year
#> 126     fiscal_year
#> 127     fiscal_year
#> 128     fiscal_year
#> 129     fiscal_year
#> 130     fiscal_year
#> 131     fiscal_year
#> 132     fiscal_year
#> 133     fiscal_year
#> 134     fiscal_year
#> 135     fiscal_year
#> 136     fiscal_year
#> 137     fiscal_year
#> 138     fiscal_year
#> 139     fiscal_year
#> 140     fiscal_year
#> 141     fiscal_year
#> 142     fiscal_year
#> 143     fiscal_year
#> 144     fiscal_year
#> 145     fiscal_year
#> 146     fiscal_year
#> 147     fiscal_year
#> 150     cohort_year
#> 151     cohort_year
#> 152     cohort_year
#> 153     cohort_year
#> 154     cohort_year
#> 155     cohort_year
#> 156     cohort_year
#> 157     cohort_year
#> 158     cohort_year
#> 159     cohort_year
#> 160     cohort_year
#> 161 school_year_end
#> 162     cohort_year
#> 163 school_year_end
#> 164     cohort_year
#> 165 school_year_end
#> 166     cohort_year
#> 167 school_year_end
#> 168     cohort_year
#> 169 school_year_end
#> 170 school_year_end
#> 171 school_year_end
#> 172 school_year_end
#> 173 school_year_end
#> 174 school_year_end
#> 175 school_year_end
#> 176 school_year_end
#> 177 school_year_end
#> 178 school_year_end
#> 179 school_year_end
#> 180 school_year_end
#> 181 school_year_end
#> 182 school_year_end
#> 183 school_year_end
#> 184 school_year_end
#> 185 school_year_end
#> 186 school_year_end
#> 187 school_year_end
#> 188 school_year_end
#> 190 school_year_end
#> 191 school_year_end
#> 192 school_year_end
#> 193 school_year_end
#> 194 school_year_end
#> 195 school_year_end
#> 196 school_year_end
#> 197 school_year_end
#> 200 school_year_end
#> 201 school_year_end
#>                                                                   landing_url
#> 1                         https://www.nj.gov/education/title1/accountability/
#> 2                                  https://www.nj.gov/education/spr/download/
#> 3                         https://www.nj.gov/education/title1/accountability/
#> 4                                  https://www.nj.gov/education/spr/download/
#> 5                         https://www.nj.gov/education/title1/accountability/
#> 6                                  https://www.nj.gov/education/spr/download/
#> 8                                  https://www.nj.gov/education/spr/download/
#> 9                         https://www.nj.gov/education/title1/accountability/
#> 10                                 https://www.nj.gov/education/spr/download/
#> 11                        https://www.nj.gov/education/title1/accountability/
#> 12                                 https://www.nj.gov/education/spr/download/
#> 13                        https://www.nj.gov/education/title1/accountability/
#> 14                                 https://www.nj.gov/education/spr/download/
#> 15                                 https://www.nj.gov/education/spr/download/
#> 30                   https://www.nj.gov/education/assessment/results/reports/
#> 31                   https://www.nj.gov/education/assessment/results/reports/
#> 32                   https://www.nj.gov/education/assessment/results/reports/
#> 33                   https://www.nj.gov/education/assessment/results/reports/
#> 34                   https://www.nj.gov/education/assessment/results/reports/
#> 35                   https://www.nj.gov/education/assessment/results/reports/
#> 36                   https://www.nj.gov/education/assessment/results/reports/
#> 37                   https://www.nj.gov/education/assessment/results/reports/
#> 38                   https://www.nj.gov/education/assessment/results/reports/
#> 39                   https://www.nj.gov/education/assessment/results/reports/
#> 40                   https://www.nj.gov/education/assessment/results/reports/
#> 41                                                                       <NA>
#> 42                                                                       <NA>
#> 43                                                                       <NA>
#> 44                                                                       <NA>
#> 45                                                                       <NA>
#> 48                   https://www.nj.gov/education/assessment/results/reports/
#> 49                   https://www.nj.gov/education/assessment/results/reports/
#> 50                                                                       <NA>
#> 51                   https://www.nj.gov/education/assessment/results/reports/
#> 52                   https://www.nj.gov/education/assessment/results/reports/
#> 53                                                                       <NA>
#> 54                   https://www.nj.gov/education/assessment/results/reports/
#> 55                   https://www.nj.gov/education/assessment/results/reports/
#> 56                                                                       <NA>
#> 57                   https://www.nj.gov/education/assessment/results/reports/
#> 58                   https://www.nj.gov/education/assessment/results/reports/
#> 59                                                                       <NA>
#> 60                   https://www.nj.gov/education/assessment/results/reports/
#> 61                                                                       <NA>
#> 63                                  https://www.nj.gov/education/doedata/enr/
#> 64                                  https://www.nj.gov/education/doedata/enr/
#> 65                                  https://www.nj.gov/education/doedata/enr/
#> 66                                  https://www.nj.gov/education/doedata/enr/
#> 67                                  https://www.nj.gov/education/doedata/enr/
#> 68                                  https://www.nj.gov/education/doedata/enr/
#> 69                                  https://www.nj.gov/education/doedata/enr/
#> 70                                  https://www.nj.gov/education/doedata/enr/
#> 71                                  https://www.nj.gov/education/doedata/enr/
#> 72                                  https://www.nj.gov/education/doedata/enr/
#> 73                                  https://www.nj.gov/education/doedata/enr/
#> 74                                  https://www.nj.gov/education/doedata/enr/
#> 75                                  https://www.nj.gov/education/doedata/enr/
#> 76                                  https://www.nj.gov/education/doedata/enr/
#> 77                                  https://www.nj.gov/education/doedata/enr/
#> 78                                  https://www.nj.gov/education/doedata/enr/
#> 79                                  https://www.nj.gov/education/doedata/enr/
#> 80                                  https://www.nj.gov/education/doedata/enr/
#> 81                                  https://www.nj.gov/education/doedata/enr/
#> 82                                  https://www.nj.gov/education/doedata/enr/
#> 83                                  https://www.nj.gov/education/doedata/enr/
#> 84                                  https://www.nj.gov/education/doedata/enr/
#> 85                                  https://www.nj.gov/education/doedata/enr/
#> 86                                  https://www.nj.gov/education/doedata/enr/
#> 87                                  https://www.nj.gov/education/doedata/enr/
#> 88                                  https://www.nj.gov/education/doedata/enr/
#> 89                                  https://www.nj.gov/education/doedata/enr/
#> 90                                  https://www.nj.gov/education/doedata/enr/
#> 91                                  https://www.nj.gov/education/doedata/enr/
#> 92                                  https://www.nj.gov/education/doedata/enr/
#> 93                                  https://www.nj.gov/education/doedata/enr/
#> 94                                  https://www.nj.gov/education/doedata/enr/
#> 95                                  https://www.nj.gov/education/doedata/enr/
#> 96                                  https://www.nj.gov/education/doedata/enr/
#> 97                                  https://www.nj.gov/education/doedata/enr/
#> 98                                  https://www.nj.gov/education/doedata/enr/
#> 99                                  https://www.nj.gov/education/doedata/enr/
#> 100                                 https://www.nj.gov/education/doedata/enr/
#> 101                                 https://www.nj.gov/education/doedata/enr/
#> 102                                 https://www.nj.gov/education/doedata/enr/
#> 103                                 https://www.nj.gov/education/doedata/enr/
#> 104                                 https://www.nj.gov/education/doedata/enr/
#> 105                                 https://www.nj.gov/education/doedata/enr/
#> 106                                 https://www.nj.gov/education/doedata/enr/
#> 107                                 https://www.nj.gov/education/doedata/enr/
#> 108                                 https://www.nj.gov/education/doedata/enr/
#> 109                                 https://www.nj.gov/education/doedata/enr/
#> 110                                 https://www.nj.gov/education/doedata/enr/
#> 111                                 https://www.nj.gov/education/doedata/enr/
#> 115                                       https://www.nj.gov/education/guide/
#> 116                                       https://www.nj.gov/education/guide/
#> 117                                       https://www.nj.gov/education/guide/
#> 118                                       https://www.nj.gov/education/guide/
#> 119                                       https://www.nj.gov/education/guide/
#> 120                                       https://www.nj.gov/education/guide/
#> 121                                       https://www.nj.gov/education/guide/
#> 122                                       https://www.nj.gov/education/guide/
#> 123                                       https://www.nj.gov/education/guide/
#> 124                                       https://www.nj.gov/education/guide/
#> 125                                       https://www.nj.gov/education/guide/
#> 126                                       https://www.nj.gov/education/guide/
#> 127                                       https://www.nj.gov/education/guide/
#> 128                                       https://www.nj.gov/education/guide/
#> 129                                       https://www.nj.gov/education/guide/
#> 130                                       https://www.nj.gov/education/guide/
#> 131                                       https://www.nj.gov/education/guide/
#> 132                                       https://www.nj.gov/education/guide/
#> 133                                    https://www.nj.gov/education/stateaid/
#> 134                                       https://www.nj.gov/education/guide/
#> 135                                    https://www.nj.gov/education/stateaid/
#> 136                                       https://www.nj.gov/education/guide/
#> 137                                    https://www.nj.gov/education/stateaid/
#> 138                                       https://www.nj.gov/education/guide/
#> 139                                    https://www.nj.gov/education/stateaid/
#> 140                                       https://www.nj.gov/education/guide/
#> 141                                    https://www.nj.gov/education/stateaid/
#> 142                                       https://www.nj.gov/education/guide/
#> 143                                    https://www.nj.gov/education/stateaid/
#> 144                                       https://www.nj.gov/education/guide/
#> 145                                    https://www.nj.gov/education/stateaid/
#> 146                                    https://www.nj.gov/education/stateaid/
#> 147 https://www.nj.gov/education/stateaid/2627/FY27_GBM_District_Details.xlsx
#> 150                                 https://www.nj.gov/education/spr/adddata/
#> 151                                 https://www.nj.gov/education/spr/adddata/
#> 152                                 https://www.nj.gov/education/spr/adddata/
#> 153                                 https://www.nj.gov/education/spr/adddata/
#> 154                                 https://www.nj.gov/education/spr/adddata/
#> 155                                 https://www.nj.gov/education/spr/adddata/
#> 156                                 https://www.nj.gov/education/spr/adddata/
#> 157                                 https://www.nj.gov/education/spr/adddata/
#> 158                                 https://www.nj.gov/education/spr/adddata/
#> 159                                 https://www.nj.gov/education/spr/adddata/
#> 160                                 https://www.nj.gov/education/spr/adddata/
#> 161                                https://www.nj.gov/education/spr/download/
#> 162                                 https://www.nj.gov/education/spr/adddata/
#> 163                                https://www.nj.gov/education/spr/download/
#> 164                                 https://www.nj.gov/education/spr/adddata/
#> 165                                https://www.nj.gov/education/spr/download/
#> 166                                 https://www.nj.gov/education/spr/adddata/
#> 167                                https://www.nj.gov/education/spr/download/
#> 168                                 https://www.nj.gov/education/spr/adddata/
#> 169                                https://www.nj.gov/education/spr/download/
#> 170                                                                      <NA>
#> 171                                                                      <NA>
#> 172                                                                      <NA>
#> 173                                                                      <NA>
#> 174                                                                      <NA>
#> 175                                                                      <NA>
#> 176                                                                      <NA>
#> 177            https://www.nj.gov/education/specialed/monitor/ideapublicdata/
#> 178                                                                      <NA>
#> 179            https://www.nj.gov/education/specialed/monitor/ideapublicdata/
#> 180                                                                      <NA>
#> 181            https://www.nj.gov/education/specialed/monitor/ideapublicdata/
#> 182                                                                      <NA>
#> 183            https://www.nj.gov/education/specialed/monitor/ideapublicdata/
#> 184                                                                      <NA>
#> 185                                                                      <NA>
#> 186          https://www.nj.gov/education/specialed/monitor/dataandresources/
#> 187          https://www.nj.gov/education/specialed/monitor/dataandresources/
#> 188          https://www.nj.gov/education/specialed/monitor/dataandresources/
#> 190            https://www.nj.gov/education/specialed/monitor/ideapublicdata/
#> 191                                                                      <NA>
#> 192            https://www.nj.gov/education/specialed/monitor/ideapublicdata/
#> 193                                                                      <NA>
#> 194            https://www.nj.gov/education/specialed/monitor/ideapublicdata/
#> 195                                                                      <NA>
#> 196            https://www.nj.gov/education/specialed/monitor/ideapublicdata/
#> 197                                                                      <NA>
#> 200                                https://www.nj.gov/education/spr/download/
#> 201                                https://www.nj.gov/education/spr/download/
#>     reason evidence checked_on
#> 1     <NA>     <NA>       <NA>
#> 2     <NA>     <NA>       <NA>
#> 3     <NA>     <NA>       <NA>
#> 4     <NA>     <NA>       <NA>
#> 5     <NA>     <NA>       <NA>
#> 6     <NA>     <NA>       <NA>
#> 8     <NA>     <NA>       <NA>
#> 9     <NA>     <NA>       <NA>
#> 10    <NA>     <NA>       <NA>
#> 11    <NA>     <NA>       <NA>
#> 12    <NA>     <NA>       <NA>
#> 13    <NA>     <NA>       <NA>
#> 14    <NA>     <NA>       <NA>
#> 15    <NA>     <NA>       <NA>
#> 30    <NA>     <NA>       <NA>
#> 31    <NA>     <NA>       <NA>
#> 32    <NA>     <NA>       <NA>
#> 33    <NA>     <NA>       <NA>
#> 34    <NA>     <NA>       <NA>
#> 35    <NA>     <NA>       <NA>
#> 36    <NA>     <NA>       <NA>
#> 37    <NA>     <NA>       <NA>
#> 38    <NA>     <NA>       <NA>
#> 39    <NA>     <NA>       <NA>
#> 40    <NA>     <NA>       <NA>
#> 41    <NA>     <NA>       <NA>
#> 42    <NA>     <NA>       <NA>
#> 43    <NA>     <NA>       <NA>
#> 44    <NA>     <NA>       <NA>
#> 45    <NA>     <NA>       <NA>
#> 48    <NA>     <NA>       <NA>
#> 49    <NA>     <NA>       <NA>
#> 50    <NA>     <NA>       <NA>
#> 51    <NA>     <NA>       <NA>
#> 52    <NA>     <NA>       <NA>
#> 53    <NA>     <NA>       <NA>
#> 54    <NA>     <NA>       <NA>
#> 55    <NA>     <NA>       <NA>
#> 56    <NA>     <NA>       <NA>
#> 57    <NA>     <NA>       <NA>
#> 58    <NA>     <NA>       <NA>
#> 59    <NA>     <NA>       <NA>
#> 60    <NA>     <NA>       <NA>
#> 61    <NA>     <NA>       <NA>
#> 63    <NA>     <NA>       <NA>
#> 64    <NA>     <NA>       <NA>
#> 65    <NA>     <NA>       <NA>
#> 66    <NA>     <NA>       <NA>
#> 67    <NA>     <NA>       <NA>
#> 68    <NA>     <NA>       <NA>
#> 69    <NA>     <NA>       <NA>
#> 70    <NA>     <NA>       <NA>
#> 71    <NA>     <NA>       <NA>
#> 72    <NA>     <NA>       <NA>
#> 73    <NA>     <NA>       <NA>
#> 74    <NA>     <NA>       <NA>
#> 75    <NA>     <NA>       <NA>
#> 76    <NA>     <NA>       <NA>
#> 77    <NA>     <NA>       <NA>
#> 78    <NA>     <NA>       <NA>
#> 79    <NA>     <NA>       <NA>
#> 80    <NA>     <NA>       <NA>
#> 81    <NA>     <NA>       <NA>
#> 82    <NA>     <NA>       <NA>
#> 83    <NA>     <NA>       <NA>
#> 84    <NA>     <NA>       <NA>
#> 85    <NA>     <NA>       <NA>
#> 86    <NA>     <NA>       <NA>
#> 87    <NA>     <NA>       <NA>
#> 88    <NA>     <NA>       <NA>
#> 89    <NA>     <NA>       <NA>
#> 90    <NA>     <NA>       <NA>
#> 91    <NA>     <NA>       <NA>
#> 92    <NA>     <NA>       <NA>
#> 93    <NA>     <NA>       <NA>
#> 94    <NA>     <NA>       <NA>
#> 95    <NA>     <NA>       <NA>
#> 96    <NA>     <NA>       <NA>
#> 97    <NA>     <NA>       <NA>
#> 98    <NA>     <NA>       <NA>
#> 99    <NA>     <NA>       <NA>
#> 100   <NA>     <NA>       <NA>
#> 101   <NA>     <NA>       <NA>
#> 102   <NA>     <NA>       <NA>
#> 103   <NA>     <NA>       <NA>
#> 104   <NA>     <NA>       <NA>
#> 105   <NA>     <NA>       <NA>
#> 106   <NA>     <NA>       <NA>
#> 107   <NA>     <NA>       <NA>
#> 108   <NA>     <NA>       <NA>
#> 109   <NA>     <NA>       <NA>
#> 110   <NA>     <NA>       <NA>
#> 111   <NA>     <NA>       <NA>
#> 115   <NA>     <NA>       <NA>
#> 116   <NA>     <NA>       <NA>
#> 117   <NA>     <NA>       <NA>
#> 118   <NA>     <NA>       <NA>
#> 119   <NA>     <NA>       <NA>
#> 120   <NA>     <NA>       <NA>
#> 121   <NA>     <NA>       <NA>
#> 122   <NA>     <NA>       <NA>
#> 123   <NA>     <NA>       <NA>
#> 124   <NA>     <NA>       <NA>
#> 125   <NA>     <NA>       <NA>
#> 126   <NA>     <NA>       <NA>
#> 127   <NA>     <NA>       <NA>
#> 128   <NA>     <NA>       <NA>
#> 129   <NA>     <NA>       <NA>
#> 130   <NA>     <NA>       <NA>
#> 131   <NA>     <NA>       <NA>
#> 132   <NA>     <NA>       <NA>
#> 133   <NA>     <NA>       <NA>
#> 134   <NA>     <NA>       <NA>
#> 135   <NA>     <NA>       <NA>
#> 136   <NA>     <NA>       <NA>
#> 137   <NA>     <NA>       <NA>
#> 138   <NA>     <NA>       <NA>
#> 139   <NA>     <NA>       <NA>
#> 140   <NA>     <NA>       <NA>
#> 141   <NA>     <NA>       <NA>
#> 142   <NA>     <NA>       <NA>
#> 143   <NA>     <NA>       <NA>
#> 144   <NA>     <NA>       <NA>
#> 145   <NA>     <NA>       <NA>
#> 146   <NA>     <NA>       <NA>
#> 147   <NA>     <NA>       <NA>
#> 150   <NA>     <NA>       <NA>
#> 151   <NA>     <NA>       <NA>
#> 152   <NA>     <NA>       <NA>
#> 153   <NA>     <NA>       <NA>
#> 154   <NA>     <NA>       <NA>
#> 155   <NA>     <NA>       <NA>
#> 156   <NA>     <NA>       <NA>
#> 157   <NA>     <NA>       <NA>
#> 158   <NA>     <NA>       <NA>
#> 159   <NA>     <NA>       <NA>
#> 160   <NA>     <NA>       <NA>
#> 161   <NA>     <NA>       <NA>
#> 162   <NA>     <NA>       <NA>
#> 163   <NA>     <NA>       <NA>
#> 164   <NA>     <NA>       <NA>
#> 165   <NA>     <NA>       <NA>
#> 166   <NA>     <NA>       <NA>
#> 167   <NA>     <NA>       <NA>
#> 168   <NA>     <NA>       <NA>
#> 169   <NA>     <NA>       <NA>
#> 170   <NA>     <NA>       <NA>
#> 171   <NA>     <NA>       <NA>
#> 172   <NA>     <NA>       <NA>
#> 173   <NA>     <NA>       <NA>
#> 174   <NA>     <NA>       <NA>
#> 175   <NA>     <NA>       <NA>
#> 176   <NA>     <NA>       <NA>
#> 177   <NA>     <NA>       <NA>
#> 178   <NA>     <NA>       <NA>
#> 179   <NA>     <NA>       <NA>
#> 180   <NA>     <NA>       <NA>
#> 181   <NA>     <NA>       <NA>
#> 182   <NA>     <NA>       <NA>
#> 183   <NA>     <NA>       <NA>
#> 184   <NA>     <NA>       <NA>
#> 185   <NA>     <NA>       <NA>
#> 186   <NA>     <NA>       <NA>
#> 187   <NA>     <NA>       <NA>
#> 188   <NA>     <NA>       <NA>
#> 190   <NA>     <NA>       <NA>
#> 191   <NA>     <NA>       <NA>
#> 192   <NA>     <NA>       <NA>
#> 193   <NA>     <NA>       <NA>
#> 194   <NA>     <NA>       <NA>
#> 195   <NA>     <NA>       <NA>
#> 196   <NA>     <NA>       <NA>
#> 197   <NA>     <NA>       <NA>
#> 200   <NA>     <NA>       <NA>
#> 201   <NA>     <NA>       <NA>
get_data_registry(family = "enrollment", end_year = 2024)
#>     state     family end_year               source_id variant status    mode
#> 109    NJ enrollment     2024 fall_enrollment_reports    <NA> served package
#>       fetcher n_source_files n_derived_files   bytes
#> 109 fetch_enr              1               0 1061242
#>                                                             source_url
#> 109 https://www.nj.gov/education/doedata/enr/enr24/enrollment_2324.zip
#>                              publisher publisher_type                   title
#> 109 New Jersey Department of Education      state_doe Fall Enrollment Reports
#>          year_basis                               landing_url reason evidence
#> 109 school_year_end https://www.nj.gov/education/doedata/enr/   <NA>     <NA>
#>     checked_on
#> 109       <NA>
```

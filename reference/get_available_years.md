# Get available end years under default selectors

Reports years served by a type's fetcher. NJ fetchers automatically use
verified held sources where available and have no \`source\` argument.
Coverage is computed offline from the declarations the fetchers enforce.
Years requiring non-default selectors or private stores are excluded.
Registry \`package\` mode describes the default configuration;
\`options(njschooldata.release_sources = FALSE)\` makes release-backed
cells download live.

## Usage

``` r
get_available_years(type = NULL)
```

## Arguments

- type:

  A single fetch family name, such as \`"enrollment"\`, or \`NULL\` for
  all declared types.

## Value

With \`type\`, a sorted, unique integer vector of school year ends. With
\`NULL\`, a data frame with columns \`type\`, \`end_year\`, and
\`fetcher\`, ordered by type and year. Gaps in coverage remain visible.

## Details

Enrollment, absence, graduation, finance, sped, sped_by_grade,
sped_share, ell, graduation_count, graduation_6yr, assessment_access,
state_aid and essa_chronic_absence coverage is declared. Absence
excludes 2020, when chronic absenteeism was not published. Assessment
requires explicit grade/course and subject selectors. Other known fetch
families raise an error containing "coverage not yet declared".

## Examples

``` r
get_available_years("enrollment")
#>  [1] 1999 2000 2001 2002 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012 2013
#> [16] 2014 2015 2016 2017 2018 2019 2020 2021 2022 2023 2024 2025 2026
get_available_years()
#>                     type end_year                        fetcher
#> 70               absence     2017                  fetch_absence
#> 71               absence     2018                  fetch_absence
#> 72               absence     2019                  fetch_absence
#> 73               absence     2021                  fetch_absence
#> 74               absence     2022                  fetch_absence
#> 75               absence     2023                  fetch_absence
#> 76               absence     2024                  fetch_absence
#> 77               absence     2025                  fetch_absence
#> 40            assessment     2015                    fetch_parcc
#> 41            assessment     2016                    fetch_parcc
#> 42            assessment     2017                    fetch_parcc
#> 43            assessment     2018                    fetch_parcc
#> 44            assessment     2019                    fetch_parcc
#> 45            assessment     2022                    fetch_parcc
#> 46            assessment     2023                    fetch_parcc
#> 47            assessment     2024                    fetch_parcc
#> 48            assessment     2025                    fetch_parcc
#> 49            assessment     2026                    fetch_parcc
#> 169    assessment_access     2022                   fetch_access
#> 170    assessment_access     2023                   fetch_access
#> 171    assessment_access     2024                   fetch_access
#> 172    assessment_access     2025                   fetch_access
#> 29     assessment_legacy     2004            fetch_old_nj_assess
#> 30     assessment_legacy     2005            fetch_old_nj_assess
#> 31     assessment_legacy     2006            fetch_old_nj_assess
#> 32     assessment_legacy     2007            fetch_old_nj_assess
#> 33     assessment_legacy     2008            fetch_old_nj_assess
#> 34     assessment_legacy     2009            fetch_old_nj_assess
#> 35     assessment_legacy     2010            fetch_old_nj_assess
#> 36     assessment_legacy     2011            fetch_old_nj_assess
#> 37     assessment_legacy     2012            fetch_old_nj_assess
#> 38     assessment_legacy     2013            fetch_old_nj_assess
#> 39     assessment_legacy     2014            fetch_old_nj_assess
#> 50      assessment_njgpa     2022                    fetch_njgpa
#> 51      assessment_njgpa     2023                    fetch_njgpa
#> 52      assessment_njgpa     2024                    fetch_njgpa
#> 53      assessment_njgpa     2025                    fetch_njgpa
#> 54      assessment_njgpa     2026                    fetch_njgpa
#> 113                  ell     2006                      fetch_ell
#> 114                  ell     2007                      fetch_ell
#> 115                  ell     2008                      fetch_ell
#> 116                  ell     2009                      fetch_ell
#> 117                  ell     2010                      fetch_ell
#> 118                  ell     2011                      fetch_ell
#> 119                  ell     2012                      fetch_ell
#> 120                  ell     2013                      fetch_ell
#> 121                  ell     2014                      fetch_ell
#> 122                  ell     2015                      fetch_ell
#> 123                  ell     2016                      fetch_ell
#> 124                  ell     2017                      fetch_ell
#> 125                  ell     2018                      fetch_ell
#> 126                  ell     2019                      fetch_ell
#> 127                  ell     2020                      fetch_ell
#> 128                  ell     2021                      fetch_ell
#> 129                  ell     2022                      fetch_ell
#> 130                  ell     2023                      fetch_ell
#> 131                  ell     2024                      fetch_ell
#> 132                  ell     2025                      fetch_ell
#> 133                  ell     2026                      fetch_ell
#> 1             enrollment     1999                      fetch_enr
#> 2             enrollment     2000                      fetch_enr
#> 3             enrollment     2001                      fetch_enr
#> 4             enrollment     2002                      fetch_enr
#> 5             enrollment     2003                      fetch_enr
#> 6             enrollment     2004                      fetch_enr
#> 7             enrollment     2005                      fetch_enr
#> 8             enrollment     2006                      fetch_enr
#> 9             enrollment     2007                      fetch_enr
#> 10            enrollment     2008                      fetch_enr
#> 11            enrollment     2009                      fetch_enr
#> 12            enrollment     2010                      fetch_enr
#> 13            enrollment     2011                      fetch_enr
#> 14            enrollment     2012                      fetch_enr
#> 15            enrollment     2013                      fetch_enr
#> 16            enrollment     2014                      fetch_enr
#> 17            enrollment     2015                      fetch_enr
#> 18            enrollment     2016                      fetch_enr
#> 19            enrollment     2017                      fetch_enr
#> 20            enrollment     2018                      fetch_enr
#> 21            enrollment     2019                      fetch_enr
#> 22            enrollment     2020                      fetch_enr
#> 23            enrollment     2021                      fetch_enr
#> 24            enrollment     2022                      fetch_enr
#> 25            enrollment     2023                      fetch_enr
#> 26            enrollment     2024                      fetch_enr
#> 27            enrollment     2025                      fetch_enr
#> 28            enrollment     2026                      fetch_enr
#> 182 essa_chronic_absence     2017 fetch_essa_chronic_absenteeism
#> 183 essa_chronic_absence     2018 fetch_essa_chronic_absenteeism
#> 184 essa_chronic_absence     2019 fetch_essa_chronic_absenteeism
#> 185 essa_chronic_absence     2022 fetch_essa_chronic_absenteeism
#> 186 essa_chronic_absence     2023 fetch_essa_chronic_absenteeism
#> 187 essa_chronic_absence     2024 fetch_essa_chronic_absenteeism
#> 78               finance     2001                  fetch_finance
#> 79               finance     2002                  fetch_finance
#> 80               finance     2003                  fetch_finance
#> 81               finance     2004                  fetch_finance
#> 82               finance     2005                  fetch_finance
#> 83               finance     2006                  fetch_finance
#> 84               finance     2007                  fetch_finance
#> 85               finance     2008                  fetch_finance
#> 86               finance     2009                  fetch_finance
#> 87               finance     2010                  fetch_finance
#> 88               finance     2011                  fetch_finance
#> 89               finance     2012                  fetch_finance
#> 90               finance     2013                  fetch_finance
#> 91               finance     2014                  fetch_finance
#> 92               finance     2015                  fetch_finance
#> 93               finance     2016                  fetch_finance
#> 94               finance     2017                  fetch_finance
#> 95               finance     2018                  fetch_finance
#> 96               finance     2019                  fetch_finance
#> 97               finance     2020                  fetch_finance
#> 98               finance     2021                  fetch_finance
#> 99               finance     2022                  fetch_finance
#> 100              finance     2023                  fetch_finance
#> 101              finance     2024                  fetch_finance
#> 102              finance     2025                  fetch_finance
#> 103              finance     2026                  fetch_finance
#> 55            graduation     2011                fetch_grad_rate
#> 56            graduation     2012                fetch_grad_rate
#> 57            graduation     2013                fetch_grad_rate
#> 58            graduation     2014                fetch_grad_rate
#> 59            graduation     2015                fetch_grad_rate
#> 60            graduation     2016                fetch_grad_rate
#> 61            graduation     2017                fetch_grad_rate
#> 62            graduation     2018                fetch_grad_rate
#> 63            graduation     2019                fetch_grad_rate
#> 64            graduation     2020                fetch_grad_rate
#> 65            graduation     2021                fetch_grad_rate
#> 66            graduation     2022                fetch_grad_rate
#> 67            graduation     2023                fetch_grad_rate
#> 68            graduation     2024                fetch_grad_rate
#> 69            graduation     2025                fetch_grad_rate
#> 164       graduation_6yr     2021            fetch_6yr_grad_rate
#> 165       graduation_6yr     2022            fetch_6yr_grad_rate
#> 166       graduation_6yr     2023            fetch_6yr_grad_rate
#> 167       graduation_6yr     2024            fetch_6yr_grad_rate
#> 168       graduation_6yr     2025            fetch_6yr_grad_rate
#> 150     graduation_count     2012               fetch_grad_count
#> 151     graduation_count     2013               fetch_grad_count
#> 152     graduation_count     2014               fetch_grad_count
#> 153     graduation_count     2015               fetch_grad_count
#> 154     graduation_count     2016               fetch_grad_count
#> 155     graduation_count     2017               fetch_grad_count
#> 156     graduation_count     2018               fetch_grad_count
#> 157     graduation_count     2019               fetch_grad_count
#> 158     graduation_count     2020               fetch_grad_count
#> 159     graduation_count     2021               fetch_grad_count
#> 160     graduation_count     2022               fetch_grad_count
#> 161     graduation_count     2023               fetch_grad_count
#> 162     graduation_count     2024               fetch_grad_count
#> 163     graduation_count     2025               fetch_grad_count
#> 134                 sped     2015                     fetch_sped
#> 135                 sped     2016                     fetch_sped
#> 136                 sped     2017                     fetch_sped
#> 137                 sped     2018                     fetch_sped
#> 138                 sped     2019                     fetch_sped
#> 139                 sped     2020                     fetch_sped
#> 140                 sped     2021                     fetch_sped
#> 141                 sped     2022                     fetch_sped
#> 142                 sped     2023                     fetch_sped
#> 143                 sped     2024                     fetch_sped
#> 144                 sped     2025                     fetch_sped
#> 145        sped_by_grade     2022            fetch_sped_by_grade
#> 146        sped_by_grade     2023            fetch_sped_by_grade
#> 147        sped_by_grade     2024            fetch_sped_by_grade
#> 148        sped_by_grade     2025            fetch_sped_by_grade
#> 149        sped_by_grade     2026            fetch_sped_by_grade
#> 110     sped_environment     2023         fetch_sped_environment
#> 111     sped_environment     2024         fetch_sped_environment
#> 112     sped_environment     2025         fetch_sped_environment
#> 104           sped_share     2023               fetch_sped_share
#> 105           sped_share     2024               fetch_sped_share
#> 106           sped_share     2025               fetch_sped_share
#> 107           sped_share     2026               fetch_sped_share
#> 108            stability     2024                fetch_stability
#> 109            stability     2025                fetch_stability
#> 173            state_aid     2019                fetch_state_aid
#> 174            state_aid     2020                fetch_state_aid
#> 175            state_aid     2021                fetch_state_aid
#> 176            state_aid     2022                fetch_state_aid
#> 177            state_aid     2023                fetch_state_aid
#> 178            state_aid     2024                fetch_state_aid
#> 179            state_aid     2025                fetch_state_aid
#> 180            state_aid     2026                fetch_state_aid
#> 181            state_aid     2027                fetch_state_aid
coverage <- get_available_years()
subset(coverage, end_year == max(end_year))
#>          type end_year         fetcher
#> 181 state_aid     2027 fetch_state_aid
```

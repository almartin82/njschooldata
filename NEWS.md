# njschooldata 0.11.14

* `fetch_start_strong(2021)` serves the fall 2020 Start Strong pilot: NJDOE's
  district totals by test. Districts chose to take part.
* `validate_end_year()` stopped with "subscript out of bounds" for some years
  outside the valid run. It now says the year is not published, or not held by
  this package, and lists the valid years. This reaches `fetch_parcc(2010, 3, "ela")`,
  `fetch_essa_chronic_absenteeism(2010)`, `get_one_rc_database(2002)`,
  `get_standalone_rc_database()` and `get_merged_rc_database()`. Other messages
  and all results are unchanged.

# njschooldata 0.11.13

* `fetch_absence_multi()` stopped with "subscript out of bounds" when a requested
  year was outside the published run, such as 2001. It now stops with the message
  `fetch_absence()` gives, which lists the supported years. With
  `allow_partial = TRUE` it warns, names the year and returns the others.
  `get_rc_databases()` had the same fault for years such as 2002 and now says the
  year is not published. Requests that worked before return the same rows.

# njschooldata 0.11.12

Chronic absence.

* 2016-17 zeros that mean attendance was not reported are now missing, with a new
  last column, `zero_rate_unreported`, set to `TRUE`. In `fetch_absence(2017)` and
  `fetch_chronic_absenteeism(2017)` that is 26 school rows and 19 district rows.
  The evidence is in the same workbook: eight schools print 96 to 100 percent of
  students with 0 absences for the whole year, and no other school prints more
  than 60. The schools are 05-0475-050, 13-3570-003, 31-4010-060, 31-4010-150,
  31-4010-301, 80-6090-977, 80-6091-974 and 80-6320-920; the districts are the
  three charter districts among them. The other 611 school zeros and 933 district
  zeros are unchanged.
* `fetch_absence(2017, type = "by_grade")` and `fetch_absenteeism_by_grade(2017)`
  now return the printed rates for schools (12,947 rows) and districts (6,683
  rows), as well as the 14 statewide rows. 35 school and 15 district zeros at the
  entities above are missing and flagged. If you relied on the 2017 district
  result holding only statewide rows, add `filter(is_state)`.
* 2025 uses the names every other year uses. In `fetch_absence()`,
  `fetch_chronic_absenteeism()` and `fetch_absenteeism_by_grade()`,
  `"hispanic/latino"` is now `"hispanic"` (2,359 school and 649 district and state
  rows), and grades are `"PK"`, `"KG"`, `"1"` to `"12"`, not `"Grade 5"` (12,832
  school and 6,816 district and state rows). If you filter 2025 on the old names,
  drop the `"/latino"` and the `"Grade "`.
* `fetch_absence(type = "essa")` and `fetch_essa_chronic_absenteeism()` now return
  16 school rows that were missing, the first of each sheet: 01-0010-050,
  01-0010-060, 01-0110-010, 01-0110-030 and 01-0110-050 in 2017, 2018 and 2019, and
  01-0010-050 in 2022. The "end of worksheet" row they returned as a school in
  every year is gone. For 23-1290-160 in 2022, `attendance_native_american` was 1
  because the workbook holds the word TRUE in that cell; it is now missing.
* The columns named `attendance_*` in that result are the percent of students who
  were not chronically absent. They are not attendance rates. The names are
  unchanged; the help pages now say so.

# njschooldata 0.11.11

Graduation.

* `fetch_grad_rate(methodology = "5 year")`: `four_yr_grad_rate` now has the
  printed four-year rate for the classes of 2012 (394 schools), 2015 (396), 2016
  (404), 2017 (410), 2018 (719 rows) and 2019 (725). Those 3,048 rates were
  missing because their column headings carry the class year.
* The class of 2019 file no longer returns its "end of spreadsheet" marker as a
  school. The result has 732 rows, not 733.
* The help page warns about the class of 2014: in NJDOE's file the five-year
  column repeats the class of 2013 rates. The numbers are served as printed.
* No other graduation value changes.

# njschooldata 0.11.10

Assessments. Values, flags and names change below; no column is removed or
renamed.

* Wrong values corrected: `fetch_old_nj_assess(grade = 11, tidy = TRUE)` served
  0% partially proficient, 0% proficient and 0% advanced on HSPA rows where
  nobody had a valid score or the count is masked: 4,801 rows in 2004, 30 in
  2005 and 39 in 2007. NJDOE prints zeros there as filler. The three percents are
  now missing, and a new column, `level_percent_zero_fill`, is `TRUE` on those
  rows. A 0 beside other printed levels is unchanged.
* Statewide group rows are no longer flagged as districts. In tidy NJASK, GEPA
  and HSPA results for 2004-2014, `county_code` `"NS"`, `"SN"`, `"N"`, `"O"` and
  `"S"` rows (11,551 rows over all years, grades and subjects) had
  `is_district = TRUE`. So did the 1,190 "DFG Not Designated" rows of
  `fetch_parcc()` for 2015-2018 (279, 303, 303 and 305), which keep
  `is_dfg = TRUE`. The rows and their numbers are unchanged. Before, a sum over
  `filter(is_district)` counted the state again. If you worked around that by
  dropping those codes, you can stop. To get the rows, filter on `county_code`,
  or on `is_dfg` for PARCC.
* Printed cells that were missing are now served in tidy NJASK, GEPA and HSPA
  results:
    * `number_apa`, students given the alternate assessment: 273,693 cells in
      NJASK grades 3 and 4 (2006-2008) and GEPA (2006-2007).
    * `number_enrolled` in NJASK grades 3 and 4 (2004-2008) and GEPA
      (2004-2007): 343,043 printed counts. Those files print one count per
      student group, with no subject, so it is repeated on each subject's row
      (966,985 rows). Do not add it across subjects.
    * `special_needs`: `"Y"` for districts and schools in a special needs
      (Abbott) district, 1,015,463 rows in 2004-2014. It is missing otherwise,
      where the file prints a blank. The column is now character.
    * HSPA science in March 2007 for students who are not economically
      disadvantaged: 663 rows with results (statewide 79,268 valid scores, 20.8%,
      66.2% and 13.0%). `layout_hspa10` gains its eight columns, bytes 2751 to
      2790, so tidy HSPA results for 2007-2011 have one more group row per school
      in science, empty in 2008-2011 like the other science rows.
* Student group names in tidy `fetch_parcc()` and `fetch_njgpa()` results now
  match the names other years use:
    * 2026: `"PACIFIC ISLANDER"` is `"pacific_islander"`, `"MULTI-RACIAL"` is
      `"other"`, `"CURRENT - NJML"` is `"lep_current"` and `"FORMER - NJML"` is
      `"lep_former"`.
    * 2019 science: `"ENGLISH LEARNERS"` is `"lep_current_former"` (2,813 rows).

  If you filter on the old capitals, switch to these names; a filter written for
  2022-2025 now works for 2026. The groups printed for the first time in 2026
  keep their printed names: `"MULTILINGUAL LEARNER (ML)- YES"` and `"- NO"`,
  `"IEP - YES"` and `"IEP - NO"`, `"504"` and `"DECLINED-TO-REPORT"`.
* `fetch_parcc()` and `fetch_njgpa()` return an ordinary tibble, not a row-wise
  one, and are faster.
* The `fetch_dlm()` help says which rows are not served: 23 rows of the 2026
  files that print one student and no group name.

# njschooldata 0.11.9

* 2016-17 chronic absenteeism by school (`fetch_absence(2017)` and
  `fetch_chronic_absenteeism(2017)`): 6,539 of the 21,079 rates served before
  were a 0 that NJDOE prints where it withholds a small group's rate. They are
  now missing, and a new column at the end, `zero_rate_withheld`, is `TRUE` on those
  rows. The evidence is the row's own target, printed as `**`; no row with that
  mask prints any rate but 0. The other 637 zeros sit beside a printed target
  and are unchanged. District rates are unchanged.
* `fetch_absence(type = "by_grade", level = "district")` and
  `fetch_absenteeism_by_grade()` now serve NJDOE's statewide chronic absence
  rate for each grade, on the `is_state` rows. NJDOE prints it in a separate
  column the package did not read. In 2018, 2019 and 2022-2025, 84 state rows
  that were missing a rate now have one. For 2017, 14 statewide rows are new;
  they are the only 2017 rows by grade. The 2021 rates were already served.
* Philip's Academy Charter School of Paterson (80-6106, school code 997) is now
  flagged `is_school`, not `is_district`, in every school-level Performance
  Reports sheet, not only `SchoolDay`. This corrects the two flags on 3,381
  workbook rows across 2017-2025 and changes no other value. It was the only
  school with this problem.
* `fetch_absence()` and `fetch_chronic_absenteeism()` now serve 2013-2016 at
  school level, from the school Performance Report workbooks. Those years print
  one schoolwide rate per school, with no district, state or student group rows.
  The 2013-2015 workbooks list no school with a grade 12.
  `fetch_absence(2016, type = "days_absent")` serves the days-absent bands.
* `fetch_absence()` and `fetch_chronic_absenteeism()` add a last column,
  `chronically_absent_count`: the number of chronically absent students as
  printed, 2018-2019 and 2021-2025. It is missing where NJDOE masks it and in
  years without a printed count.
* `fetch_dropout_by_group()` is new: one-year dropout rates by school and
  student group, 2002-2016. Cells that are not rates are missing, with the
  printed token kept: program groups in 2006 and 2007, all groups and school
  totals in 2011, and English learners in 2012. See the help page.
* `fetch_attendance_rate()` is new: average daily attendance by school and grade,
  2002-2011. It is a different measure from chronic absenteeism and is kept out
  of `fetch_absence()`.
* `fetch_report_card_grad_rate()` is new: the graduation rate New Jersey printed
  for the classes of 2001 to 2010, before the four-year cohort rate. Do not join
  it to `fetch_grad_rate()`.
* `fetch_report_card_assessment()` is new: 2002 and 2003 statewide test results
  by race, gender and program, including spring 2003, which had no source here.
* `fetch_grad_rate(methodology = "5 year")` now covers the classes of 2020 to
  2024. `end_year` is the class year, as before: `2024` is the class of 2023-24,
  measured after a fifth year in 2025. The class's printed four-year rate is
  returned in `four_yr_grad_rate`.
* `fetch_grad_rate_crosstab()` is new: four-, five- and six-year rates for every
  school, district and the state by gender, race, English learner status and
  disability status, alone and combined, under both the state and the federal
  definition. Four-year classes of 2019-2025, five-year 2018-2024, six-year 2023.
* `fetch_grad_count()` now covers the classes of 1998 to 2010, with graduates by
  school, race and gender. Race and gender totals are sums of printed cells and
  are flagged in `is_rollup`, a column these years add. There is no cohort count
  before 2012. The class of 1998 Asian and American Indian cells are missing
  because the file's two column headings appear to be reversed.
* `fetch_early_assessment()` is new: the ESPA (grade 4, 1999-2002), GEPA (grade
  8, 2000-2002) and first HSPA (grade 11, 2002) by school, for general
  education, special education, limited English proficient and all students.
  `fetch_hspt()` is new: the grade 11 HSPT given in October 1998, 1999 and 2000.
* `fetch_njbct()` is new: the end-of-course biology test, 2010 to 2017, by
  school and student group. `fetch_njask_science()` is new: grade 4 and 8
  science for 2015 to 2017, after the rest of NJASK ended.
* `fetch_apa()` now covers 2006 to 2014 as well, in language arts, mathematics
  and science. NJDOE prints it for the state and district groupings only.
* `fetch_dlm()` now covers 2016 and 2017, statewide only, in language arts and
  mathematics.
* `fetch_access()` now covers 2026.
* Some of these NJDOE files are read from their public address, or from an
  Internet Archive capture where the department has taken the file down, rather
  than from the package's own copies. Each is checked against a recorded SHA-256
  and refused if it has changed.

* `fetch_postsecondary_enrollment()` now serves 2024 and 2025 from NJDOE's
  standalone postsecondary enrollment workbooks (2023-24 and 2024-25), which
  print school, district and state rows. Classes of 2023 through 2025 are
  covered (the class of 2025 has a fall rate only). The workbooks are held
  byte for byte in the package's release assets and read offline. Printed
  "<10%" cells keep only an upper bound (`value_format == "below"`).

# njschooldata 0.11.8

* Keep printed `*` and `N` codes in 2017-2024 credential counts returned
  by `fetch_spr_data()` and `fetch_industry_credentials()`. Blank cells
  remain missing, including the unused cells on 2017 district total rows.

# njschooldata 0.11.7

* Preserve suppressed cluster counts marked `*` in the 2024-25 SPR credential
  sheet. See `?fetch_industry_credentials` for the school-level join of rates to
  published totals and NJDOE's two school-specific cautions.
* Recognize school code 997 as a school in the SPR SchoolDay sheets,
  retaining Philip's Academy in Paterson when filtering on `is_school`.
* List `industry_credentials` counts and `school_day` durations in
  `get_available_years()` for 2017-2025.

# njschooldata 0.11.6

* Preserve printed split district totals and add flagged whole-district sums
  for Manalapan-Englishtown (2008-2010) and Scotch Plains-Fanwood (2010).
  Exclude `is_district_part` rows for whole-district analysis. Missing parts
  stay missing. Repair the split SCHOOL ONE name while retaining its printed
  name. Flag the publisher's repeated Katzenbach district rows (2019), serving
  the Mercer copy once at district grain. Give the county-50 Rutgers-Douglass
  entity (2000) county-qualified identity `50-3530`, preserving native codes.
  Exact cases and source notes ship in `extdata/enrollment-district-cases.*`.
  Processed enrollment caches are session-only; restart R to apply this repair.

# njschooldata 0.11.5

* Assessment 2022-2025 is now served from held workbooks. The request grid
  asked for a grade-10 ELA workbook NJDOE does not list for those years, so
  `fetch_all_parcc()` failed by default and the years read as live. ELA grades
  now come from one rule (3-11 through 2018, 3-10 in 2019, 3-9 from 2022),
  used by the grid, `get_valid_grades()`, parameter validation and
  `calculate_agg_parcc_prof()`. The four gap rows added in 0.11.4 are removed.

# njschooldata 0.11.4

* Add 181 original PARCC/NJSLA publisher workbooks for 2015-2019 and 2022-2026
  to the verified release store, using the existing assessment parser.
* Correct the 2019 science URLs to NJDOE's linked `SC05.xlsx`, `SC08.xlsx` and
  `SC11.xlsx` workbooks. These files are published and parse normally.
* Record the unpublished grade-10 ELA workbook requests for 2022-2025 as gaps.
  The other workbooks are held; those four incomplete request grids remain live.
* Held-source tests retain access to warm source stores when parsed caches are
  isolated.

# njschooldata 0.11.3

* Hold the original IDEA-618 classification archives for end years 2015-2018
  in verified release assets. Default calls use the existing ZIP and workbook
  readers without contacting NJDOE.

# njschooldata 0.11.2

* Offline coverage tests now parse every locally held cell and check the URLs
  actually requested against the registry, with explicit counts for cold stores.
* Stability and special-education environment coverage names the bundled extracts
  those fetchers read. Held-file integrity failures retain their error class
  through finance, English Learner composition, and optional DFG acquisition.

# njschooldata 0.11.1

* Available-year modes now follow the complete source dependencies in the shipped
  and release manifests. Held years report package mode without contacting NJDOE.
* Hold the complete ACCESS 2022-2025, NJGPA ELA/math 2022-2026 and ESSA
  chronic-absence 2017-2019/2022-2024 workbooks as verified release assets.
  All use the existing fetchers and parsers.

# njschooldata (development version)

* New `fetch_spr_enrollment_by_group(end_year, level)`: the School Performance
  Reports enrollment share by student group in one long layout for 2016-17
  through 2024-25 (`subgroup`, numeric `pct`, verbatim `pct_published`). NJDOE
  published this sheet long in 2016-17, wide afterward, as text in 2024-25, and
  with five school years per sheet in 2024-25; the function keeps the requested
  year only and moves no value. Ranges, bounds and suppression notes stay as
  published text with `pct = NA`.
* `fetch_spr_data()` is documented as a raw sheet reader: it returns each
  year's sheet in NJDOE's layout and points to the tidy fetchers.
* Tidy fetchers now return one schema for every supported year (columns,
  order, classes): the School Performance Reports wrappers absorb the 2024-25
  redesign's renamed columns, drop a redundant `school_year` after filtering to
  the requested year, carry columns NJDOE added or dropped as `NA` in the years
  they were not published, and keep differently defined measures distinct
  (for example, day-count and percent-of-days absence bands). No published
  value changes. `fetch_dropout_rates(2025)` now returns 2024-25 rows only;
  earlier years come from their own year's report.
* `fetch_essa_status()`, `fetch_teacher_experience()` and
  `fetch_cte_participation()` refuse 2017 and 2018, and `fetch_absence()`
  refuses years whose sheet NJDOE did not publish, instead of failing on a
  missing sheet.
* New schema-consistency test (contract v1): each tidy fetcher must return the
  same columns, order and classes, one year per call, for every supported year.

# njschooldata 0.11.0

* Synchronize Python bindings and their generated compatibility contract with
  R 0.11.0; this Python release supports R versions >=0.11.0 and <0.12.0.
* Hold five-year ACGR workbooks for 2012-2019, standalone School Performance
  Reports databases for 2012-2016, and November 10, 2026 facilities captures
  (SDA allocation, lead SOA, active capital index and 14 project pages) in
  immutable release `sources-2026-11-10`. Every read verifies SHA-256 and length;
  a held URL never falls back to the publisher.
  A failed held project detail page stops the snapshot instead of returning a
  shorter project list.
* Remove the five persistent download folders. Unheld downloads and placement
  extraction use per-call temporary files. Enrollment `raw_path` now points to
  a session-local copy that expires when R exits.
* Facilities CDS and NJGIN registers are live on every call. `use_cache` remains
  accepted by facilities functions for compatibility, with no effect. Snapshot
  workbooks remain held even with `use_cache = FALSE`; the allocation and lead
  parsers still join the live CDS register.
* Keep `njsd_workbook_cache_dir()` and `njsd_workbook_cache_info()` to inspect
  legacy SPR files. `njsd_workbook_cache_clear()` removes all five old folders
  by default, or selected-year SPR files when a year is supplied, while keeping
  the verified historical release store. The former `workbook_cache` option
  no longer controls downloads.

# njschooldata 0.10.0

* Multi-year and multi-source requests follow one rule for every year
  (`allow_partial` behaves as it does in the other state packages):
  - a year whose parser fails on good bytes (`parse_error`) now stops the
    request even with `allow_partial = TRUE`; it used to be dropped from the
    frame. Downloaded bytes that are not the file (an HTML error page, a
    truncated or broken archive, the wrong type) are now reported as
    `source_unavailable` and stay droppable under `allow_partial = TRUE`;
  - an error that is neither a classified source failure nor an njsd parse
    error is re-raised as it is. It used to be reported as
    `source_unavailable`, which blamed NJ DOE for a package bug;
  - a year that comes back with no rows stops with `njsd_empty_year_error`
    in both modes;
  - with `allow_partial = TRUE`, a request where nothing was served and at
    least one year failed at the source stops with
    `njsd_no_year_served_error`; a request whose every year is a declared gap
    still returns the empty frame with the gaps attached.
* `fetch_directory()` screens source rows one at a time. A row with a missing
  or malformed county, district or school code, a school row with no name, or
  a CSV row whose field count does not match the header (and that the known
  repairs cannot restore) is withheld, named in an `nj_directory_row_rejected`
  warning, listed in `attr(result, "rejected_source_rows")` and counted in
  `meta$quality$rejected_source_row_count`. It no longer fails the whole
  directory. A file with widespread damage (more than five rows and more than
  1% of rows) still fails as a parse error, and a failure to clean a good
  download is now a `directory_parse_error`, not a declared upstream miss.
* Multi-year fetchers called with `allow_partial = TRUE` now warn
  (`njsd_partial_result`) when they return fewer years than requested, and
  every combined result carries `requested_years` and `missing_years`
  attributes. A strict failure's message keeps each underlying error.
* The on-disk source caches recover from a crashed download: an acquisition
  lock whose owner on this machine has exited (or an owner-less lock older
  than two hours) is reclaimed with a warning, a live owner is waited for,
  and the acquisition sidecar is written before the payload, so a process
  that dies mid-promotion leaves a plain miss rather than an entry that
  needs manual repair. `njsd_workbook_cache_clear()` reclaims dead locks.

* `fetch_enr()` keeps NJ DOE's published program rates from 2023 on: wide
  `<field>_published_pct` (percent) and tidy `published_pct` (fraction) for free
  lunch, reduced lunch, English learners, migrant, military and homeless. Tidy
  `pct` is still the count divided by the row total. The State worksheet's
  published program counts are served by grade, a masked count stays `NA` even
  when a rate is printed, and the worksheet's "End of worksheet" footer row is
  dropped.
* Tidy enrollment adds a statewide `non_binary` subgroup for 2023 onward, with
  its published count and rate. NJ DOE's 2023-24 file (`end_year` 2024) prints
  0 in every statewide Non-Binary cell (2023 shows 675, 2025 shows 633):
  zeros for a category it did not collect that year. Those 2024 rows are served
  as not reported (`n_students`, `pct` and `published_pct` `NA`,
  `value_source = "not_reported"`), never as zero students.

* `fetch_sped_by_grade()` adds students with an active IEP by district, charter
  school and grade for 2021-22 through 2025-26, from NJDOE's response to OPRA
  request C255254. The workbook ships with the package and is verified by
  SHA-256 on read. Counts under 5 stay suppressed as `NA`. 2025-26 looks
  incomplete and warns.

* `fetch_finance()` now reads the revised K-12 aid totals for 2019–2021,
  recognizes FY2019's statewide row, and reconciles district aid to the printed
  workbook totals. Finance coverage now includes every year from 2001–2026.
* SPR downloads now use versioned, URL-specific cache keys for acquisitions
  without metadata, preserving legacy files and enforcing the existing source
  identity checks. The 2017 reader joins published entity names from the same
  workbook's header sheet. Absence coverage now declares 2017–2019 and
  2021–2025, with rates verified against the school SPR workbooks.

* **Breaking change:** `get_available_years(type = NULL)` now reports explicit
  served end years under default selectors. Use `get_available_years("enrollment")`
  for the sorted integer vector (1999–2026). Calling without a type returns a
  data frame with `type`, `end_year`, and `fetcher` columns, replacing the former
  enrollment vector. Undeclared families error with "coverage not yet declared".
* Python `get_available_years(type=None)` returns a `list[int]` when typed and
  a pandas DataFrame when untyped. Coverage is derived offline from the registry
  enforced by the enrollment fetcher and verified against every claimed year.

* District profiles add retained-source-tested NJSLA grade proficiency and paired
  subgroup gaps, suspension trends, HIB/police tables, and teacher workforce
  detail. Missing source cells remain missing and comparisons keep native grain.
* Profile percentages use explicit source units; values below one percent are
  no longer inflated by a magnitude heuristic, and fractional enrollment counts
  remain visible. Enrollment years no longer receive thousands separators.
* District profiles show both suspension measures against same-year peers, with
  gaps in district and peer lines preserved. Published HIB investigation totals
  remain visible when confirmed counts are unavailable; absent assessment
  subgroup pairs leave the gap section explicitly unavailable.

## njschooldata 0.9.27

* Enrollment results retain official source bytes and provenance, select grade
  count columns without percentage rows, and preserve published English learner
  counts.
* Enrollment cache entries now refetch when retained source bytes are missing or
  changed, and grade-header drift fails loudly.

## One cache root, and a test suite that stays out of yours

* Every on-disk cache -- SPR workbooks, SPED placement workbooks, and the
  facilities source snapshots -- now resolves through a single root.
  `options(njschooldata.cache_dir)` still wins; the new `NJSCHOOLDATA_CACHE_DIR`
  environment variable is consulted next; `tools::R_user_dir("njschooldata",
  "cache")` remains the default, so nothing moves unless you move it.
* `facilities_cache_dir()` had been reading `tools::R_user_dir()` directly and
  honoured no override at all. It does now.
* The test suite redirects that root into a per-process temp directory, so
  running the tests no longer reads or writes the workbooks cached on the
  machine running them. A test that passed only because a large workbook
  happened to be warm now fails honestly, and no test can leave a value behind
  for an ordinary call to serve.

## Source and release contracts hardened

* Pull-request R and Python tests are deterministic and fixture-backed. Live NJ
  DOE checks require `NJSCHOOLDATA_LIVE_TESTS=true` and run in a separate
  scheduled/manual canary that distinguishes source outages from parser or
  contract regressions.
* One source registry now owns aliases, raw/tidy year coverage, deliberate
  gaps, URLs, content types, and permitted hosts. Validated downloads carry
  provenance and distinguish `source_unavailable` from `parse_error`.
* Finance and profile-site builds are strict by default. Partial results require
  an explicit opt-in and retain machine-readable source/build manifests.
* Python 0.9.26 validates the loaded R package against `>=0.9.26,<0.10.0` and
  checks curated wrapper signatures and coverage documentation against R.

## Fixed silent id fabrication in `pad_leading()`

* `pad_leading()` now pads only strings containing digits. It no longer sends
  native identifiers through numeric coercion, so scientific-notation-like
  identifiers, unusually long values, real `NA`, and NJ DOE placeholders such
  as `"N.A."` remain exactly as published.

## Directory converted to directory-contract/v1

* `fetch_directory()` now takes ZERO arguments and returns the canonical triple
  `list(entities, roles, meta)` defined by directory-contract/v1, replacing the
  old `fetch_directory(level, use_cache)` data-frame interface. Entities are one
  row per organization (district / school); roles are long, one row per
  organization-role assignment. Native identifiers are New Jersey's
  County-District-School (CDS) codes: `district_id` = county + district (6
  digits), `school_id` = county + district + school (9 digits), verbatim with
  leading zeros preserved. Verbatim job titles are kept in `title_raw`; the
  canonical `role` comes from the visible, ordered role map in
  `R/directory_role_map.R` (e.g. "Chief School Administrator" ->
  `superintendent`, "Lead of Charter School" -> `superintendent`). Coverage:
  district superintendents, business administrators, and special-education
  coordinators; school principals. Source-declared vacancies are `person_name`
  `NA` with `title_raw` retained. Unreachable sources return `source_status`
  `source_unavailable` with empty tables and complete meta.
* `get_district_directory()` and `get_school_directory()` remain exported as
  compatibility front doors returning the historical flattened data frames;
  they now use the same registered Homeroom sources and validated transport as
  the canonical contract. `clear_directory_cache()` is removed. Internal raw
  and processing helpers remain available to package consumers such as
  `geo.R`.

# njschooldata 0.9.26

## NJGPA and Science subgroup fix (district grain unlocked)

* `process_parcc()` now maps the NJGPA and Science file columns so `subgroup`
  carries the actual student group ("All Students", "White", ...) and
  `subgroup_type` carries the category ("Total", "Race/Ethnicity", ...),
  matching the ELA/Math files. Previously the two were reversed for these
  assessments, so every district and school row surfaced with category labels
  in `subgroup` and subgroup-keyed consumers (e.g. filtering to
  `"total_population"`) silently found nothing. NJGPA district-level results
  (2022+) are now fully usable.
* `tidy_parcc_subgroup()` learned the 2024-25 label set: "Black or African
  American" (mapped before the shorter "African American" so it can't be
  mangled), "Multilingual Learners" / "Current - Ml" / "Former - Ml" (same
  tokens as the ELL-era labels), and "Non-Binary/Undesignated".

## Postsecondary enrollment (college-going) restored from the SPR databases

* New `fetch_postsecondary_enrollment(end_year, level)` reads the National
  Student Clearinghouse postsecondary enrollment rates from the School
  Performance Reports databases (end_years 2017-2023): a fall-after-graduation
  window (class of the report year) and a 16-month window (class of the prior
  year), by student group, with 2yr/4yr (and 16-month public/private,
  in-state/out-of-state) splits carried as shares of enrollees. Values are
  numeric lower/upper pairs: point values have equal bounds, the 2023 report's
  ranges keep their published bounds (never midpointed), and suppressed cells
  stay `NA`. The sheets' "Statewide" student-group rows are promoted to
  deduplicated state-reference rows (`is_state`) so each entity has exactly one
  "total population" row of its own. 2024 (sheets shipped empty) and 2025
  (sheets removed) stop with an explanatory error: those classes are an
  upstream gap.
* The legacy `fetch_postsecondary()` now errors with an explanation: the
  standalone trends workbook it downloaded was removed from the NJ DOE site
  (HTTP 404, July 2026). Use `fetch_postsecondary_enrollment()`.
* `fetch_spr_data()` gains a `clean_subgroups` argument (default `TRUE`,
  unchanged behavior) so sheet-specific fetchers can opt out of subgroup
  standardization when a sheet's raw labels carry meaning the cleaner would
  collapse.

## Fetch fixes

* `fetch_njgpa(2022, ...)` works again: the first (2021-22) administration is
  posted under the spring results directory, not the njgpa directory used by
  2023+.
* `fetch_parcc(2019, "GEO", "math")` works again: the lone 2018-19 NJSLA
  geometry file is named plain "GEO" upstream (ALG01/ALG02 keep their zeros
  that year).
* `fetch_math_course_enrollment()` now normalizes the 2024-25 "Grade 08" style
  labels to the bare "8" used by earlier years, filters the 2024-25 sheet to
  the requested school year, and returns course enrollment counts as numerics
  with suppression markers ("N", "n/a") as `NA` -- a masked count is missing,
  never zero.

# njschooldata 0.9.17

## Federal NCES id linkage

* `fetch_enr()` now attaches federal NCES identifiers to enrollment in BOTH
  wide and tidy output: `nces_dist` (7-digit `LEAID`) on district and school
  rows, and `nces_sch` (12-digit `NCESSCH`) on school rows. These let NJ
  districts and schools join cleanly to the national NCES universe. Identifiers
  only — all data values still come from NJ DOE.
* New exported helper `attach_nces_ids()` performs the exact CDS → NCES join
  against a bundled, identifiers-only crosswalk
  (`inst/extdata/crosswalk/nj_nces_crosswalk.csv`); unmatched/ambiguous entities
  stay `NA`, never a guessed id. Coverage is ~95% of districts and ~97% of
  schools (CCD 2024 + NJ DOE directory vintage).
* New re-runnable build script `data-raw/build_nces_crosswalk.R` regenerates the
  crosswalk and cross-validates every LEAID against the CCD 2024 NJ universe.

## Documentation

* `?fetch_msgp` / `?get_and_process_msgp` now document that district-level
  rows (`is_district == TRUE`) are only produced for `end_year >= 2016`,
  and that NJ DOE never published district mSGP in the public Performance
  Report database for 2012-2015. The pre-2016 `sgp` sheet contains only
  school-level rows (confirmed by inspecting the 2011-12 through 2014-15
  workbooks and the 2014-15 layout doc); district mSGP summaries from
  that era were distributed confidentially through NJ SMART / NJDOE
  Homeroom under TEACHNJ / AchieveNJ and require per-district credentials.
  The roxygen also corrects the stale "valid values are currently 2012-2018"
  upper bound to 2012-2019. Closes #114.

# njschooldata 0.9.15

## Bug fixes

* `get_one_rc_database()` / `fetch_msgp()` / `get_and_process_msgp()` now
  resolve again for end_years 2012-2019. NJ DOE retired the
  `rc.doe.state.nj.us` host (now 301-redirects to `nj.gov/education/spr/`)
  and removed the `/education/schoolperformance/archive/` tree, so every
  Performance Report database URL hardcoded in `R/report_card.R` had been
  returning 404 with no replacement on the public site. The bulk PR
  databases now live in two places:

  - 2011-12 through 2014-15 (legacy single-workbook era):
    `nj.gov/education/spr/download/archive/<YYYYYY>/<file>` -- same
    filenames as the old tree, just a different host path.
  - 2015-16 through 2018-19 (split school/district workbooks):
    `nj.gov/education/sprreports/download/DataFiles/<YYYY-YYYY>/`, with
    `PerformanceReports.xlsx` renamed to `Database_SchoolDetail.xlsx`
    and `DistrictPerformanceReports.xlsx` renamed to
    `Database_DistrictStateDetail.xlsx`. 2015-16 has no separate
    district workbook; the school workbook carries
    `SchoolMedian`/`DistrictMedian`/`StatewideMedian` columns, which is
    what `get_and_process_msgp(2016)` already expects.

  `njdoe_base_urls$performance` in `R/config_urls.R` is updated for the
  same reason. The dead URL pattern in `R/report_card.R:71-75,171-176`
  was confirmed 404 across all 11 entries; the new pattern was
  discovered by reading `nj.gov/education/spr/download/script/download.js`
  (the SPR Download page builds its file list dynamically) and verified
  with end-to-end fetches for 2012, 2014, 2016, and 2017.

* `tests/testthat/test_msgp.R` now includes `is_charter` in the expected
  column list for sgp 2016/2017/2018/2019. The `is_charter` flag was
  added to `get_and_process_msgp()` output in commit `8eb714c8` but the
  column-name assertions in the test were never updated, so all four
  `sgp works with <year> data` tests had been failing on master with a
  spurious "expected[8:10]" mismatch unrelated to the URL fix.

# njschooldata 0.9.14

## Bug fixes

* `tidy_nj_assess()` now emits a single canonical value for the
  `school_code` column on district-aggregate rows in NJASK / HSPA / GEPA
  output (issue #26). The raw NJ DOE fixed-width files encode
  district-aggregate rows with either a whitespace-only `School_Code`
  field or the literal sentinel `"000"`, depending on year and layout
  revision. Before this fix, both encodings could appear in the same
  tidy output, so `filter(school_code == "000")` and
  `filter(is.na(school_code))` silently disagreed about which rows were
  district aggregates. After this fix, both encodings collapse to
  `NA_character_`, matching the convention `process_parcc()` already
  uses for PARCC tidy output. `is.na(school_code)` is now the single
  correct test for "not a school" across the cross-format pipeline.

# njschooldata 0.9.13

## New features

* `fetch_sped_placement()` now covers end_years 2020-2024 in addition to
  the 2025 path that shipped in v0.9.12 (PR #278). NJ DOE changed
  publication conventions multiple times across this range -- 2020/2021
  ship as annual `.zip` archives bundling 8+ subgroup-specific workbooks
  each, 2022-2024 publish those workbooks loose under three distinct
  `docs/{year}*/` directory conventions, and 2025 consolidates everything
  into one workbook. The fetcher transparently downloads, extracts (for
  zip years), and parses every variant into the same tidy schema that
  shipped in v1.
* The public API and the tidy output schema are unchanged: a 2024 call
  returns the same columns as a 2025 call, so any downstream code written
  against the v1 schema keeps working as soon as it bumps the year range.
  Pre-2025 district 5-21 workbooks publish counts only (no percent
  column), so `percent` is `NA` in those rows and `subgroup_total` is
  derived from the visible-count sum.
* Every `(end_year, age_group, level)` combination across 2020-2025 now
  returns data. The pre-2025 state-level slices that NJ DOE published
  only as PDFs (state 5-21 for end_years 2020-2022 and state 3-5 for
  end_years 2020-2022 -- six slices total) ship as bundled CSVs
  transcribed from those PDFs, alongside per-slice `_source.json` audit
  trails that record the source URL, PDF SHA-256, transcription
  timestamp, and notes on any data anomalies in the published PDFs
  (misaligned percent tables, copy-paste errors, etc.). Bundled CSVs
  live under
  `inst/extdata/sped-placement-pdf-transcribed/`.
* The 2023 state 5-21 placement file
  (`StateWide_PlacemnetData_5-21Age_2223_nonpublic.xlsx`, with NJ DOE's
  "Placemnet" typo preserved) is now wired into the file map; the
  pre-2025 state parser was extended to handle the slightly different
  section-header layout that file uses (`Measure` in column 1 instead
  of a separate `Race` label row).
* `fetch_sped_placement_multi(2020:2025)` returns one bound tibble
  covering the whole range. Per-year network failures still surface as
  warnings and skip the affected year, but no slice is short-circuited
  any more.
* On-disk cache extended with a `file_label` so per-subgroup workbooks
  cache to distinct paths under
  `tools::R_user_dir("njschooldata", "cache")/sped-placement/`. Pre-2025
  years are static snapshots, so subsequent calls are free.

# njschooldata 0.9.12

## New features

* `fetch_sped_placement()` exposes the NJ DOE IDEA Section 618 "Student
  Count and Educational Environment" workbook -- the placement / Least
  Restrictive Environment dataset that complements the existing
  `fetch_sped()` classification-rate fetcher. Returns counts and percents
  of students with disabilities by educational setting (eg "In General
  Education for 80% or More of the Day", "Separate School", "Residential
  Facility"), at the district (school-age and preschool) and state
  levels. The state output ships five marginal breakdowns (by age, by
  disability category, by race/ethnicity, by gender, and by multilingual-
  learner status). Tidy output uses the standard `county_id` /
  `district_id` naming, snake_case subgroup labels (`total`, `black`,
  `hispanic`, `lep`, ...), and the cross-state entity flags
  (`is_state`, `is_district`, `is_charter`). The large workbook (~3 MB,
  10 sheets) is cached on disk via the same mechanism as the SPR
  workbooks (`spr_cached_workbook()`), so the second call in any session
  is effectively free. Currently supports SY2024-25 only -- earlier
  years are published on nj.gov but spread across a dozen subgroup-
  specific files (and some are PDF-only); pre-2020 requires an OPRA
  request. (Closes #46.)
* `fetch_sped_placement_multi()` is a multi-year convenience wrapper
  that calls `fetch_sped_placement()` per year and binds the results,
  warning on (but not failing for) unsupported years -- so downstream
  multi-year code keeps working as more years come online.

# njschooldata 0.9.11

## New features

* `fetch_police_notifications_detail()` and `fetch_arrests()` expose the SPR
  StudentGroup x Grade detail sheets that report police-notification and
  arrest counts by student subgroup (race, gender, ED, SwD) and by grade
  level. Both first appear in SY2023-24 (end_year 2024) under legacy aliases
  (`PoliceNotificationByStuGroup`, `StuArrestbyStudentGroupGradelev`) and
  carry through to SY2024-25 (end_year 2025) under the redesigned names
  (`PoliceNotificationsGroupGrade`, `ArrestsStudentGroupGrade`). Each row
  preserves the raw `student_group_grade` label and adds normalized
  `subgroup` + `grade_level` columns ("PK", "K", "01"-"12", or "TOTAL" for
  subgroup marginals) so downstream code can filter on the two dimensions
  independently. The 2024-25 `ArrestsStudentGroupGrade` sheet ships with
  column headers mistakenly copy-pasted from the Police Notifications detail
  sheet (`Police_Count` etc.); `fetch_arrests()` renames those to the
  canonical `arrested_*` prefix used by the 2024 sheet, so the public API is
  consistent across years. Fully closes #191.
* `calc_discipline_rates_by_subgroup()` gains a `by_grade = FALSE` argument.
  When `TRUE` and the input carries a `grade_level` column,
  `grade_level` is added to the per-entity grouping keys so discipline rates
  and risk ratios are computed within each (entity x grade) cell. Default
  `FALSE` preserves the existing per-subgroup behavior. Pairs naturally with
  the new Group/Grade detail fetchers for disproportionality analysis.

## Bug fixes

* `common_fwf_req()` (the workhorse fixed-width parser behind `fetch_njask()`,
  `fetch_hspa()`, `fetch_gepa()`, and `fetch_old_nj_assess()`) no longer
  fails with `"Overlapping specification not supported"` on the legacy
  NJASK/HSPA/GEPA layouts. Every layout encodes the composite county-
  district-school identifier (positions 1-9) alongside its decomposed parts
  (`County_Code` 1-2, `District_Code` 3-6, `School_Code` 7-9), and several
  also carry a `RECORD_KEY` (1-9). The parser now detects these redundant
  composites, drops them before calling `readr::fwf_positions()`, and
  reconstructs them post-parse by concatenating the component parts. The
  on-disk layout metadata is untouched, so it remains a faithful description
  of the upstream NJ DOE file format. (#47, #53)

## Improvements

* `tidy_nj_assess()` (used by `fetch_old_nj_assess(tidy = TRUE)` for
  NJASK/HSPA/GEPA) now emits the same seven entity-selector flag columns
  as tidy PARCC/NJSLA output: `is_state`, `is_dfg`, `is_district`,
  `is_school`, `is_charter`, `is_charter_sector`, `is_allpublic`. Cross-format
  code that already does `filter(is_district)` / `filter(is_state)` on PARCC
  results now works identically on legacy assessment data. Closes #96.

## Documentation

* New vignette, "The Head First Analyst's Guide to NJ TGES" (also in
  `dev-docs/tges-analyst-guide.md`). Ten common analytical traps in the
  Taxpayers' Guide to Education Spending and how to avoid them: the three
  different "per pupil" numbers, the resident-vs-sent-pupil denominator that
  breaks cross-district subtraction, county special-services outliers, nominal
  vs real dollars, actuals vs budgeted years, within-peer-group ranks, the ESSER
  cliff inside Total Spending, why state aid does not predict spending, the
  guide-year vs `end_year` mismatch, and average-row / district-code hygiene.
  Each points at the relevant analysis helper.

# njschooldata 0.9.10

## New features

* `fetch_state_aid()` and `fetch_many_state_aid()` pull the NJ DOE Office of
  School Finance K-12 State Aid "District Details" workbook: per-district aid by
  category (equalization, educational adequacy, school choice, transportation,
  special education, security, adjustment, vocational expansion stabilization,
  military impact) plus the year totals. Output is long/tidy, one row per district
  per category, with `is_aid_category` distinguishing the categories from the
  totals/difference columns. This is the state-aid (revenue subsidy) counterpart
  to the spending data in `fetch_tges()`.
  - Category names are normalized across years, so the label drift in the source
    ("Choice Aid" vs "School Choice Aid"; "Special Education Categorical Aid" vs
    "Special Education Aid") collapses to one cross-year name.
  - The fetcher tries the current-year direct workbook URL first, then falls back
    to the archived per-year zip bundle and locates the district-details member
    by name (which also drifts across years). Valid years are 2019 and later.
  - Note: `transportation_aid` is a formula subsidy, not transportation cost, and
    runs well below a district's actual spending; see the TGES dev-doc.

# njschooldata 0.9.9

## New features

* Total Spending Detail is now parsed. The `Detail_FY##.xlsx` workbooks that ship
  inside the 2024+ TGES bundles were passing through un-tidied (their real header
  sits on row 3 under a description banner). `get_raw_tges()` now skips the banner
  and `tidy_total_spending_detail()` cleans them into six per-pupil component
  columns (general current expense, capital outlay, grants & entitlements, food
  service, locally-issued debt service, SDA debt service) that sum to the
  published total. Tables surface as `DETAIL_FY24` / `DETAIL_FY23` in
  `fetch_tges()` output.
* `tges_excluded_costs()` joins Total Spending Detail to CSG1 to expose, per
  district-year, everything the budgetary per-pupil figure leaves out, including
  the state-paid on-behalf TPAF pension. It returns the six components plus two
  differences: `excluded_total_pp` (total spending minus budgetary, the full
  wedge) and `gce_excess_pp` (general current expense minus budgetary, roughly
  transportation + on-behalf TPAF + tuition + judgments). Because budgetary cost
  divides by resident enrollment while the Detail figures divide by enrollment
  plus sent pupils, the helper carries `sent_pupil_share` and a `residual_reliable`
  flag so sending districts (where the per-pupil subtraction breaks down) are
  marked. Neither difference isolates pension on its own; no public TGES file
  breaks out the on-behalf TPAF line.

# njschooldata 0.9.8

## Bug fixes

* The Taxpayers' Guide to Educational Spending (TGES) fetchers work again. NJ DOE
  retired the old `state.nj.us/education/guide/{year}/` URLs (every one now
  returns a 404) and moved the files under `nj.gov/education/guide/docs/`.
  `fetch_tges()` and `get_raw_tges()` build the current URLs and cover 2001-2025,
  adding 2020-2025 (including the 2024/2025 per-year bundle layout). 1999 and 2000
  are dropped because NJ links them but the downloads 404 at the source.

## Other TGES parsing fixes (surfaced while restoring the fetcher)

* District ranks no longer vanish. From 2019 on, ranks ship as "rank|out_of"
  (e.g. "33|57") and were being coerced to all-NA; they are now parsed to the
  integer rank via `parse_rank()`.
* Personnel tables (CSG16-19) no longer emit duplicate columns. The year mask
  mis-split the modern 4-digit codes (`strat0016`/`strat0116`) and CSG19's
  `farat01`/`farat02` suffixes.
* Budget tables (CSG3/7/9/11) keep both percentage columns distinct (cost as a
  share of total budget vs. of salaries) instead of collapsing them into one.
* CSG14 (employee benefits as a share of salaries) reshapes over its full 3-year
  window instead of being squeezed into a 2-year personnel layout.
* `tidy_vitstat()` returns spending, revenue mix, and ratios as numbers rather
  than character.
* Missing-data markers ("N.R." Not Reported, "N.A." Not Applicable) coerce
  cleanly to NA without warnings.

## New features

* A comparative fiscal-analysis toolkit in `R/tges_analysis.R` points the
  peer-benchmarking engine (built for outcomes) at dollars. Three core functions:
  - `tges_composition()` reshapes the per-category indicators into one row per
    district-year with each category as a per-pupil dollar plus its share of
    budgetary per-pupil cost.
  - `tges_percentile_rank()` ranks any TGES metric within a peer group
    (TGES enrollment band, DFG, county, or statewide).
  - `tges_efficiency()` joins per-pupil spend to a caller-supplied outcome
    percentile and labels the spend-vs-outcome quadrant.
* Six comparative helpers on top of those:
  - `tges_revenue_mix()` decomposes VITSTAT into revenue shares and per-pupil
    dollar attribution (local property tax vs. state aid vs. federal).
  - `tges_fund_balance_health()` joins CSG20/CSG21 and flags structural deficit
    (declining actual balance) and excess surplus over the statutory cap.
  - `tges_federal_exposure()` screens the ESSER cliff off the federal revenue
    share: pre-pandemic baseline vs. ESSER-window peak, flagged when per-pupil
    spending grew during the surge.
  - `tges_staffing()` reshapes CSG16-19 and CSG14 into a negotiation dashboard
    (student/teacher, student/administrator, faculty/administrator ratios, median
    salaries, and benefits as a share of salaries).
  - `tges_red_flags()` loops the rank wrapper across every major indicator and
    surfaces a district's top/bottom-decile placements within its peers.
  - `tges_real_growth()` decomposes per-pupil spending growth into a real-cost
    component and an enrollment (denominator) component that sum to the total,
    with optional caller-supplied price deflator for real-terms growth.
* A cross-district comparative layer that reasons across districts (and over
  time) rather than one rank at a time:
  - `tges_find_peers()` builds a data-driven peer set by scaled Euclidean
    distance over enrollment, per-pupil cost, composition, and revenue mix, and
    feeds the new `peer = "custom"` mode of `tges_percentile_rank()`.
  - `tges_frontier()` scores each district against the free-disposal-hull
    spend-versus-outcome efficiency frontier (0-1) and names the district that
    reaches at least its outcome for less money (no solver dependency).
  - `tges_convergence()` regresses spending growth on starting level within a
    peer group to test beta-convergence (are the gaps closing or widening?).
  - `tges_composition_drift()` measures how each spending share moved between
    two years and ranks the move against peers.
  - `tges_gap_cost()` translates a peer gap (e.g. classroom share vs. the DFG A
    median) into per-pupil and district-wide dollars.
  - `tges_volatility()` measures year-to-year funding volatility (coefficient of
    variation plus typical/worst swing) and ranks it within the peer group.
  - `tges_compare()` assembles a side-by-side fiscal scorecard for a named set
    of districts (the counterfactual-cities table).

## Articles

* New "Following the Money" spending deep-dives built entirely on `fetch_tges()`:
  South Orange-Maplewood (a property-tax suburb) and Newark (an *Abbott* district
  where state aid funds ~80% of the budget). Each traces 25 years of per-pupil
  spending, revenue mix, benefits, facilities, and the classroom dollar; the
  Newark article also compares the district to its largest charter networks.
* "What Did Newark's Gains Cost? A DFG A Fiscal Brief" applies the comparative
  toolkit to benchmark Newark against its 37 highest-need DFG A peers on revenue
  mix, classroom share, real vs. enrollment-driven cost growth, ESSER exposure,
  staffing, and a one-page red-flag scan.
* "Newark on the Efficiency Frontier: Do the Dollars Pay Off?" works the new
  cross-district layer end to end: data-driven peers, the spend-versus-graduation
  efficiency frontier, the dollar cost of closing the classroom-share gap, DFG A
  spending convergence, composition drift, federal-funding volatility, and a
  five-city scorecard.

## Tests

* Added a comprehensive TGES test suite: unit tests for the URL builder and rank
  parser plus live ground-truth and round-trip fidelity tests that pin real
  district values and verify the wide-to-long reshape neither invents nor drops
  rows across the full 2001-2025 range.
* The comparative toolkit is covered by `test-tges-analysis.R` (synthetic-fixture
  unit tests for the reshape/rank/join/decomposition math plus live integration).
  The cross-district layer adds 34 more cases that pin the free-disposal-hull
  scores and references, convergence/divergence signs, signed composition drift,
  the share-to-dollars gap math, volatility ranking, and the scorecard assembly,
  with live checks against the 2024 guide and DFG A graduation outcomes.

# njschooldata 0.9.7

## New features

* New School Performance Report (SPR) fetchers for the redesigned 2024-25
  databases:
  - ESSA accountability: `fetch_spr_essa_targets()` (six long-term-goal
    indicators), `fetch_spr_accountability_summative()`, `fetch_spr_tsi()`,
    `fetch_spr_essa_status_counts()`, and a fixed district-level
    `fetch_essa_status()`.
  - Graduation, language, and assessment: `fetch_spr_grad_pathways()`,
    `fetch_spr_home_language()`, `fetch_spr_naep()`.
  - Staff: `fetch_spr_admin_experience()`, `fetch_spr_staff_counts()`,
    `fetch_spr_staff_demo_subject()`, `fetch_spr_staff_education()`,
    `fetch_spr_staff_retention()`, `fetch_spr_teacher_exp_subject()`,
    `fetch_spr_educator_equity()`.

* Historical coverage: the 2024-25 SPR fetchers were extended backward to the
  earliest year each source sheet exists with a structure that maps to the
  redesigned shape without fabrication (e.g. `fetch_spr_home_language()` and
  `fetch_spr_staff_education()` to 2018, `fetch_spr_naep()` to 2017,
  `fetch_spr_grad_pathways()` across 2018-2022 and 2024). Years where the
  underlying sheet is absent or reports a different measure error with an
  explanatory message rather than guessing a mapping.

* `fetch_sgp()` (median Student Growth Percentiles) now supports pre-2025 years:
  `type = "by_grade"` and `type = "trends"` back to 2018, and
  `type = "by_performance_level"` to 2023. SY2019-20 through SY2021-22 remain
  unavailable (NJ produced no SGP during the COVID assessment pause), and the
  pre-2020 by-performance-level sheet (a growth-band percentage distribution,
  not a median SGP) stays gated. Pre-2025 `trends` rows preserve the legacy
  `MetTarget` flag in new `ela_met_target` / `math_met_target` columns.

## Performance

* SPR Excel workbooks are now cached on disk (per year + level), so a workbook
  is downloaded from NJ DOE at most once and reused across sheet reads and
  across sessions -- reading a second sheet from the 2024-25 District file drops
  from ~12s to ~0.1s. New helpers: `njsd_workbook_cache_dir()`,
  `njsd_workbook_cache_info()`, `njsd_workbook_cache_clear()`. Relocate the
  cache with `options(njschooldata.cache_dir =)` or disable it with
  `options(njschooldata.workbook_cache = FALSE)`. Downloads are validated as
  real `.xlsx` files (ZIP signature) before caching, so an HTTP error or
  bot-protection page is never cached or parsed as data.

# njschooldata 0.9.6

## Infrastructure

* Live geocoding in `enrich_school_latlong(use_cache = FALSE)` now uses the
  CRAN package `tidygeocoder` instead of the GitHub-only, CRAN-archived
  `placement` package. The new path cascades through the keyless US Census
  geocoder and OpenStreetMap (Nominatim), with an optional Google pass when an
  `api_key` is supplied. This removes the `Remotes: DerekYves/placement` entry
  from `DESCRIPTION`, so dependency resolution no longer touches a GitHub remote
  (which had been intermittently failing CI with "Bad GitHub credentials").
  The default cached path (`use_cache = TRUE`, the bundled `geocoded_cached`
  dataset, itself built with tidygeocoder) is unchanged.

# njschooldata 0.9.5

## Bug fixes

* `fetch_disciplinary_removals()` now requests the correct discipline-removals
  sheet for every supported year. The sheet has been renamed several times in
  the NJ DOE Database_SchoolDetail workbooks: `DisciplinaryRemovals` for
  end_years 2018-2023, `DisciplinaryRemovalsByStudgroup` for end_year 2024, and
  `RemovalsStudentGroupGrade` for end_year 2025+. Previously the function asked
  for `DisciplinaryRemovalsByStudgroup` for all of 2017-2024, so it returned no
  data for 2018-2023 (the sheet does not exist in those years). SY2016-17
  (end_year 2017) has no discipline-removals sheet at all.

## Test fixes

* SPR tests: corrected the stale year-range assertions to expect
  "SPR data available for years 2017-2025" and to treat end_year 2026 (not
  2025) as out of range, since 2025 is now valid.
* SPR tests: `list_spr_sheets()` returns a plain character vector, so the
  `list_spr_sheets` tests now use `expect_type(x, "character")` instead of the
  incorrect `expect_s3_class(x, "character")` (a character vector has no S3
  class, so the old assertion always failed when run online).
* SPR tests: replaced the misspelled, nonexistent `"GraduatonRateTrendsProgress"`
  sheet with the confirmed `"GraduationRateTrendsProgress"` sheet from the
  2023-24 workbook.
* Fixed a self-comparison in `track_essa_progress_over_time()`: the school_id
  filter used `dplyr::filter(school_id == school_id)`, which data-masked both
  sides to the column and ignored the argument. It now uses `.env$school_id`,
  and a new offline unit test covers both the filtered and unfiltered paths.
* Hardened the SPR test suite with `skip_on_cran()` + `skip_if_offline()` guards
  on every networked block so the suite degrades gracefully offline.


# njschooldata 0.9.4

## New features

* New `fetch_sgp()` fetches NJ Student Growth Percentile (median SGP / mSGP)
  data from the redesigned 2024-25 SPR databases. Three `type` options map to
  the three source sheets: `"trends"` (`StudentGrowthTrends`, median SGP by
  student group for ELA and Math, with statewide comparison columns),
  `"by_grade"` (`StudentGrowthbyGrade`, by subject and grade), and
  `"by_performance_level"` (`StudentGrowthByPerformLevel`, by subject and prior
  NJSLA performance level). The entity median is normalized to a level-agnostic
  `*_median_sgp` column (school value at `level = "school"`, district value at
  `level = "district"`), and suppressed cells ("Fewer than 10 testers") are
  mapped to `NA` with the reason retained in the companion `*_category` column.
  Only `end_year = 2025` is supported for now; pre-2025 SPR databases store SGP
  in differently-shaped, differently-named sheets, which is a documented
  follow-up.

## Bug fixes

* `fetch_essa_status(end_year, level = "district")` works for SY2024-25
  (`end_year = 2025`). The 2024-25 redesign removed the
  `ESSAAccountabilityStatus` sheet from the District/State workbook and replaced
  it with `ESSAAccountabilityStatusList` (per-entity status, the structural
  analogue of the legacy sheet) and `ESSAAccountabilityStatusCounts` (aggregate
  CSI/ATSI/TSI tallies). District-level 2025+ requests now map to
  `ESSAAccountabilityStatusList`. School-level requests continue to use
  `ESSAAccountabilityStatus` for all years, and pre-2025 behavior is unchanged.


# njschooldata 0.9.3

## New features

* School Performance Reports (SPR) fetchers now support SY2024-25 (`end_year`
  2025). NJ DOE heavily restructured the 2024-25 SPR workbooks: the column
  header row moved from row 1 to row 4, ~10 source sheets were renamed, and many
  value columns gained `_School`/`_State` suffixes. `get_spr_url()` accepts
  2017-2025, and `fetch_spr_data()` skips the three preamble rows for 2025+.
* Sheet renames are handled per source for 2025 while keeping 2017-2024
  behavior intact: chronic absenteeism (`ChronicAbsenteeismStudentGroup`),
  chronic absenteeism by grade (`ChronicAbsenteeismGrade`),
  violence/vandalism/HIB (`IncidentsbyType`), SAT/ACT/PSAT participation
  (`PSATSATACT_Participation`), SAT/ACT/PSAT performance (joined from
  `PSATSATACT_AverageScore` + `PSATSATACT_Benchmark`), CTE
  (`CTEParticipants_*` columns), industry credentials
  (`IndustryValuedCredClusters`), work-based learning (`WorkBasedLearning`),
  social studies (`SocStudiesCoursePart`), world languages
  (`WorldLanguagesCoursePart`), computer science (`CompSciITCoursePart`),
  visual/performing arts (`VisualPerformingArts`), seal of biliteracy
  (`SealofBiliteracy_Language`), and ESSA progress (`ESSAAccountabilityTrends`).
* SAT participation and SAT performance 2025 sheets are now multi-year trend
  tables; the fetchers filter to the requested academic year via the new
  internal `filter_spr_to_year()` helper so the output keeps its historical
  single-year, one-row-per-school shape.
* `clean_spr_subgroups()` maps the new 2024-25 "All Students" total label to
  `total population`, and the SPR statewide aggregate row (CDS code
  `State`/`State`) is now correctly flagged with `is_state`.
* Assessment fetchers (`fetch_parcc()`/NJSLA, `fetch_njgpa()`, `fetch_access()`,
  plus `fetch_all_parcc()`/`fetch_all_njgpa()`/`fetch_all_access()`) now cover
  SY2024-25 (`end_year = 2025`). NJ DOE reverted to the 2019-era space-encoded
  filenames for 2025 (e.g. `ELA03%20NJSLA%20DATA%202024-25.xlsx`); the URL
  builders now use spaces for 2019 and 2025+ and underscores for 2022-2024.
  `PARCC_VALID_YEARS` extends to 2025. Schemas are unchanged from 2024.
* Extend the 4-year and 6-year graduation fetchers to SY2024-25 (end_year
  2025). `fetch_grad_rate(2025, "4 year")`, `fetch_grad_count(2025)`, and
  `fetch_6yr_grad_rate(2025)` (school and district) now work. NJ DOE
  restructured the SY2024-25 files: the 4-year ACGR file (`Cohort2025`)
  renamed `Graduation Rate` -> `Adjusted Cohort Graduation Rate` and
  `Cohort Count` -> `Adjusted Cohort Count`; the SPR 6-year cohort data moved
  from the `6YrGraduationCohortProfile` sheet to the combined
  `GraduationCohortProfile` sheet (filtered on `CohortType == "6-Year"`, header
  on row 4, `_School`/`_District`/`_State` column suffixes, percent-string rate
  values). Subgroup labels renamed by NJ DOE (`Total` -> `All Students`,
  `Hispanic` -> `Hispanic/Latino`) are normalized back to the package's
  standard names so cross-year filters keep working.

## Bug fixes

* `fetch_disciplinary_removals()` was broken for every year: it requested a
  sheet `"DisciplinaryRemovals"` that has never existed. It now selects the real
  sheet per year (`DisciplinaryRemovalsByStudgroup` for 2017-2024,
  `RemovalsStudentGroupGrade` for 2025) and standardizes the student-group/grade
  column to `student_group_grade`.
* `fetch_apprenticeship_data()` no longer errors on its year-column rename
  (the `dplyr::rename()` mapping was inverted, naming columns that did not
  exist); the rename is now correctly directed and skipped when the columns are
  absent.
* `fetch_spr_data()` drops the trailing `"end of worksheet"` sentinel row that
  the 2024-25 sheets append.
* `get_raw_sla()` now maps the Geometry math test code `GEO` to `GEO01`, which
  NJ DOE has used since 2022. The old `gsub("ALG", "ALG0", ...)` step left `GEO`
  unchanged, so `fetch_parcc(year, "GEO", "math")` silently 404'd for 2022-2024.
  Geometry results now fetch for all of 2022-2025.
* `fetch_6yr_grad_rate()` no longer fabricates suppressed-district rates. The
  SPR cohort profiles repeat the statewide reference rate in `State:`/`_State`
  columns on every district row, and the 2025 district path filled those onto
  ordinary districts whose own rate was blank (suppressed, fewer than 10
  students) via an unconditional `coalesce(..._District, ..._State)`. For 2024-25
  this had assigned the statewide subgroup rate to ~2,700 suppressed
  district-subgroup rows. The fallback to the `State:`/`_State` columns is now
  restricted to the statewide aggregate row, so suppressed districts stay `NA`.
* `fetch_6yr_grad_rate()` now flags the statewide aggregate row with `is_state`
  for 2017-2024 as well, and populates that row's rate. Every SPR cohort profile
  stores the literal string `"State"` in the statewide row's
  CountyCode/DistrictCode instead of the numeric `99`/`9999` codes; the
  normalization that was added for 2025 now runs for all years, and the legacy
  district path fills the statewide row's rate from the `State:` columns, so the
  statewide 6-year rate is no longer silently dropped for older years.

## Known follow-ups

* `fetch_ap_participation()` is not yet available for 2025. The 2024-25
  `AP_IB_Dual_Participation` SPR sheet is malformed at the school level (many
  rows per school with no disambiguating column), so a reliable
  one-row-per-school mapping cannot be derived without fabricating data. The
  2025 path raises an informative error; 2017-2024 are unaffected.

# njschooldata 0.9.2

## Bug fixes

* `fetch_enr()` now works end-to-end for 1999-2009. Pre-2010 NJDOE files arrive
  with combined "01-ATLANTIC" strings in the `COUNTY` / `DISTRICT` / `SCHOOL`
  columns. `clean_enr_names()` renames those to `county_name` / `district_name`
  / `school_name`, and `split_enr_cols()` is what creates the matching `*_id`
  columns by splitting on `"-"`. `process_enr()` previously called the
  `dplyr::mutate(county_id = ...)` cleanup step *before* `split_enr_cols()`,
  so every pre-2010 year errored on "object 'county_id' not found." Reordered
  so `split_enr_cols()` runs first.
* `ENR_VALID_YEARS` extended back to 1999. The earlier note that "1999 was
  removed from the NJ DOE website" turned out to be stale; the 1998-99 ZIP
  is still hosted at `/education/doedata/enr/enr99/enrollment_9899.zip` and
  parses cleanly after the fix above.

## Data notes

* The full enrollment panel is now 1999-2026 (28 years). State Hispanic
  enrollment grew every single year from 1999-2025 and posted its first
  decline (-6,318, -1.3%) in 2025-26.

# njschooldata 0.9.1

## New features

* `fetch_enr()` now supports 2026 (2025-26 fall enrollment). `ENR_VALID_YEARS`
  and the enrollment `year_ranges` extend to 2026.
* `get_raw_enr()` is resilient to NJ DOE's filename capitalization: the 2025-26
  file shipped as `Enrollment_2526.zip` (capital E) versus the historical
  lowercase `enrollment_*.zip`. The fetcher now tries both.

## Bug fixes

* Fixed `fetch_grad_rate()` for all years. In 2026 NJ DOE retired the
  `/schoolperformance/grad/` tree and moved every cohort file to
  `/spr/adddata/doc/acgrdocs/`; the old URLs began returning a 404 HTML page
  that failed to open as xlsx. All 4-year (2011-2024) and 5-year (2012-2019)
  URLs now point at the current location.
* Fixed a long-standing state-level grade-8 dropout. NJ DOE ships the label
  "Eight Grade" (sic) as a *row value* on the State worksheet; the existing
  typo fix only corrected column names, so state 8th-grade enrollment (~100k
  students) silently landed in an NA-grade row for all 2020+ years. State
  grade-8 totals now map to "08" and match the sum of district grade-8 totals.
  State and district/school totals are unchanged.

## Data notes

* 2026 K-12 enrollment fell 1.90% (state total 1.72%) from 2025 - the first
  real decline in years. Verified as genuine demographic change: cohort
  retention 2025->2026 sits in [0.975, 1.013] for every grade, PreK rose while
  K-12 fell, and the state total reproduces NJ DOE's published 1,357,450
  exactly. No definition or coverage change.

## Tests

* Extended enrollment year-coverage tests with 2026 pins and added structural
  invariants (state = sum of districts, PK + K12UG = total, state grade-8
  regression, cohort-retention believability).
* Fixed stale `test_validation.R` assertions that expected 1999 enrollment to
  be valid (1999 was removed from the NJ DOE website; the range starts at 2000).

## Documentation

* Refreshed the enrollment vignette and README to the 2020-2026 window, with all
  15 stories recomputed and the committed `figure-html` charts regenerated so the
  published site reflects 2026. Plot chunks now default to `cache = FALSE` to
  prevent stale cached figures.

# njschooldata 0.9.0

## New features

* Extended data support through 2024-2025 school year
* `fetch_enr()` supports 2024 and 2025 data
* `fetch_parcc()` supports 2024 NJSLA data
* Added GitHub Actions CI/CD workflows

## Breaking changes

* Minimum R version now 4.1.0 (was 3.5.0)

## Internal changes

* Migrated tests to testthat 3e edition
* Replaced deprecated `ensurer::ensure_that()` with base R validation
* Replaced deprecated `dplyr::summarise_each()` with `across()`
* Replaced deprecated `dplyr::rbind_all()` with `bind_rows()`
* Fixed deprecated function calls

## njschooldata 0.8.19

## New features

`get_school_directory` and `get_district_directory` updated to reflect new NJDOE pages / format.


## njschooldata 0.8.18

## New features

`fetch_enr` supports 2023 data.


## njschooldata 0.8.17

## Bugfixes
- More explicit namespace prefixes for functions
- Moved some dependencies to imports


## njschooldata 0.8.16

## New features

`get_district_directory()` and `get_school_directory()` read in metadata about schools and districts (eg, NCES ids!)


## njschooldata 0.8.15

## New features

`fetch_enr` supports 2022 data.  several bugfixes for older years.


## njschooldata 0.8.14

## New features

`lookup_peer_percentile` function to gauge where an aggregation falls in the distribution of measured/actual schools/districts. 


## njschooldata 0.8.13

## New features

* postsecondary matriculation aggregations - `district_matric_aggs` and `allpublic_matric_aggs`

* bug fixes for mSGP and for njsla/parcc assessment file location changes


## njschooldata 0.8.12

## New features

* `K12UG` aggregate published - K12 w/ ungraded students.


## njschooldata 0.8.11

## New features

* `ward_grate_aggs()` and `ward_gcount_aggs()` calculate grad rate and grad count for supported ward geographies


## njschooldata 0.8.10

## New features

* `charter_sector_spec_pop_aggs()` and `allpublic_spec_pop_aggs()` calculate sector wide special population aggregations
* `charter_sector_sped_aggs()` and `allpublic_sped_aggs()` calculate sector-wide SPED aggregations
* `extract_rc_enrollment()` extracts and cleans spring enrollment data from report card databases
* `fetch_enr` now also returns the count and percentage of free *or* reduced lunch students

## njschooldata 0.8.9

## New features

* `ward_parcc_aggs()` aggregates PARCC data for city ward / neighborhood geographies (currently supported: Newark)


## njschooldata 0.8.8

## New features

* `fetch_grad_rate()` and `fetch_grad_count()` support 2019 data


## njschooldata 0.8.7

## New features

* `fetch_msgp()` supports 2019 data

* msgp data supports new subgroups: female, male, homeless, foster care, military-connected, migrant


## njschooldata 0.8.6

## New features

* `get_reportcard_special_pop()` supports 2019 data


## njschooldata 0.8.3

## New features

* `fetch_parcc()` supports 2019 NJSLA data


## njschooldata 0.8.2

## New features

* `enrich_school_latlong()` will add the address and latitude / longitude of a school

* `enrich_school_city_ward()` will return the relevant administrative subdivision of a school for supported cities.  Currently supported: Newark

* `enrich_school_city_neighborhood()` will return the relevant neighborhood subdivision for supported cities.  Currently supported: Newark


# njschooldata 0.8.1

## New features

* `fetch_msgp()` reads msgp data from report card files.

* `fetch_reportcard_special_pop()`


# njschooldata 0.8.0

## New features

* Method for combining school/district Report Card data.

* PARCC Percentile Rank functions are more thoroughly tested, with some errors corrected.


# njschooldata 0.7.9

## New features

* Grad Count data (`fetch_grad_count`) from 1999-present.
* Grad rate and count charter sector and all public aggregations.


# njschooldata 0.7.8

## New features

* `fetch_grate` takes a calc type argument, and will return 5 year cohort grad rates for 2012-present.



# njschooldata 0.7.7

## New features

* `statewide_peer_percentile` will calculate PARCC scale and proficiency percentile rank across NJ.
* `dfg_peer_percentile` will calculate PARCC scale and proficiency percentile rank across NJ.



# njschooldata 0.7.6

## New features

* `charter_sector_parcc_aggs` will calculate PARCC composites for city charter sectors.
* `allpublic_parcc_aggs` will calculate PARCC composites across city and charter schools.

## Breaking changes

* PARCC functions now return `_id` (ie `district_id`, `school_id`) instead of `_code`.  This closes [#65](https://github.com/almartin82/njschooldata/issues/65) and makes school/district identifiers consistent across enrollment and PARCC assessment files.

* `parcc_aggregate_calcs` expects a field called `is_charter`. 



# njschooldata 0.7.5

## New features

* `enr_grade_aggs` will calculate some common grade level aggregations.
- Any K (half + full day K)
- K-12 enrollment (exclude pre-k)
- K-8 enrollment
- HS



# njschooldata 0.7.4

## New features

* `friendly_district_names` will make a legibile vector of unique district names, one per district_id.
* `district_name_to_id` reverses it, giving ids from names.



# njschooldata 0.7.3

## New features

* can calculate aggregates of all public school options in a given city with `allpublic_enr_aggs()`.


# njschooldata 0.7.2

## New features

* older (largely closed) charter schools added to `charter_city` table to allow for accurate calculations of longitudinal charter sector statistics.



# njschooldata 0.7.1

## New features

* can calculate charter sector (eg, charters in Jersey City) enrollment stats using `charter_sector_enr_aggs()`



# njschooldata 0.7.0

## New features

* can pass `tidy = TRUE` argument to `fetch_enr()` to get subgroups tidied
* fetch enr aggregates gender subgroups into racial subgroups (white_m + white_f = white)



# njschooldata 0.6.1

## New features

* ability to standardize / clean / label Taxpayers Guide data with `tidy_tges_data()` 



# njschooldata 0.6

## New features

* ability to read in Taxpayers Guide to Educational Spending data files with `get_raw_tges(2016)` and `fetch_tges(2017)` 



# njschooldata 0.5.2

## New features

* ability to read in Federal ESSA (Every Student Succeeds Act) accountability data files with `get_essa_file(2017)`.



# njschooldata 0.5.1

## New features

* extensions of NJ School Report Card functions with `extract_rc_college_matric()` and  `extract_rc_AP()`.
* ability to put county/district/school names onto longitudinal report card data sets.



# njschooldata 0.5

## New features

* support for for PARCC data via the `fetch_parcc()` family of functions.
* support for NJ School Report Card / Performance Report data via the `get_rc_databases()` function
* ability to read longitudinal NJ Report Card SAT data via `extract_pr_SAT()`



# njschooldata 0.4

## New features

* support for HS graduation data via the `fetch_grate()` family of functions



# njschooldata 0.3

## New features

* a `tidy = TRUE` argument to `fetch_nj_assess` that converts the wide data files to long, enabling easier longitudinal analysis

## Bug fixes

* resolved various file layout errors and problems (that were silently dropping data when fixed-width files were read in!)



# njschooldata 0.2

## New features

* support for enrollment data



# njschooldata 0.1

## New features

* support for NJASK and other assessment data

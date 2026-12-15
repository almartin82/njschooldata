# Known printed enrollment district cases

`enrollment-district-cases.csv` keys exact exceptions by end year, printed
district code, printed district name and county code. Sources are the retained
NJDOE fall enrollment ZIPs, read through the normal verified source resolver.
No name heuristic or enrollment constant supplies a result.

* Manalapan-Englishtown, 2008-2010: REG and DAW are printed district parts.
  DAW contains school 120 (printed ES EARLY LEARNING CENTER); from 2011 that
  school is inside the district total.
* Scotch Plains-Fanwood, 2010: REG and SCH are printed district parts.
  The original `enr.xls` puts `SCOTCH PLAINS-FANWOOD SCH` in DISTRICT_NAME
  and `OOL ONE` in SCHOOL_NAME for school 070. This field boundary splits
  SCHOOL ONE. Serve the repaired school name and retain `printed_school_name`.
  School 070 is inside the district total in the other 2006-2012 files.
* Katzenbach, 2019: EnrollmentReport.xlsx prints identical district counts
  twice, under Agency and Mercer. Preserve both rows, flag the Agency copy
  `is_publisher_duplicate`, and exclude that copy from `is_district`.
* Rutgers-Douglass, 2000: STAT_ENR.CSV prints district 3530 under county 50
  as STATE DEPT OPERATED SCH, separate from New Brunswick in county 23.
  There is no existing enrollment convention for this collision. Use the
  county-qualified `district_id = "50-3530"`, flag `is_state_operated`, and
  retain the printed native code in `source_district_id`. `cds_code` remains
  the original county/district/school combination. No new state code is claimed.

Both wide and tidy output retain these flags and `district_total_note`.
Whole-district rows use `is_rollup = TRUE`. Each count is the plain sum of the
two printed cells with the same program and grade; a missing count stays NA,
and a missing program/grade row produces no rollup. Printed district rows
remain with `is_district_part = TRUE`. Select tidy district totals with
`is_district & !is_county & !is_district_part`, `program_code == "55"`,
`grade_level == "TOTAL"`, and `subgroup == "total_enrollment"`.
For wide output use school 999, district other than 9999, and exclude both
`is_district_part` and `is_publisher_duplicate` at program 55 / grade TOTAL.

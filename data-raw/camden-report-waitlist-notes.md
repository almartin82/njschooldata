# Camden annual report waiting lists

The NJDOE [Renaissance reports index](https://www.nj.gov/education/chartsch/renaissance/reports/)
hosts school-submitted reports. The two Table 1 extracts have different rules
and reporting units. Both describe a current list. Neither gives a specific
list observation date. Cover and submission dates are not list dates.

- [Uncommon Schools Camden Prep](https://www.nj.gov/education/chartsch/renaissance/reports/docs/camden/2024/CamdenPrep_AnnualReport_24.pdf),
  PDF page 3, cites 6A:11-4.6(a)2 for the 2024–25 charter list. The source
  label mentions grade level but prints a single 0. Within district/region is
  0 and nonresident is N/A. N/A remains missing in the numeric column.
  The original is 2,155,742 bytes, SHA-256
  `78b53d0640071d555d81dd6335165796f9d84d08a6a550bd028aae22736ea103`.
- [KIPP Cooper Norcross, A New Jersey Nonprofit Corporation](https://www.nj.gov/education/chartsch/renaissance/reports/docs/camden/2022/2022KIPP_AnnualReport.pdf),
  PDF page 4, printed page 3, cites 6A:31-4.5(a) for the 2022–23 list.
  The Renaissance project reports 85 total, 70 within district/region and
  15 nonresident. The PDF text reading order places the residence values
  before the wrapped word “residence.” The parser accounts for that layout.
  The original is 1,323,714 bytes, SHA-256
  `2ed52967168c3066459bb0fd6cd27c7911ac0b2cb1e3290884b4a2bc0ae88e52`.

The source contracts verify the unchanged PDFs before parsing. No application
counts, individual grade counts, campus allocations or statewide totals are
derived from these reports.

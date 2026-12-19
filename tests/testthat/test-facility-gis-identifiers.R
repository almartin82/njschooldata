test_that("NJGIN point retains the published county and school identifiers", {
  # NJGIN layer 0, queried for CDS 01-0010-050 with outSR=4326.
  feature <- jsonlite::fromJSON(test_path("njschooldata-njgin-attales.json"))
  raw <- as.data.frame(Filter(Negate(is.null), feature$attributes),
                       stringsAsFactors = FALSE)
  raw$.longitude <- feature$geometry$x
  raw$.latitude <- feature$geometry$y
  result <- facility_gis_frame(raw, sf = FALSE)
  expect_identical(result$county_id, feature$attributes$COUNTYCODE)
  expect_identical(result$district_id, feature$attributes$DIST_CODE)
  expect_identical(result$school_id, feature$attributes$SCHOOLCODE)
  expect_identical(result$entity_id, feature$attributes$OGIS_ID)
  expect_identical(result$street_address, feature$attributes$ADDRESS1)
  expect_equal(result$longitude, feature$geometry$x)
  expect_equal(result$latitude, feature$geometry$y)

  raw$OGIS_ID <- NA_character_
  expect_identical(facility_gis_frame(raw, FALSE)$entity_id, "01-0010-050")
  raw$COUNTYCODE <- NA_character_
  expect_true(is.na(facility_gis_frame(raw, FALSE)$entity_id))
})

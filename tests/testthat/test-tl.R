context("tl")

test_that("tl", {
  
  skip_on_cran()
  
  sp <- c("Dendrocygna autumnalis", "Dendrocygna bicolor")
  id <- c("ITIS:180092", "ITIS:179913")
  #' 
  #' ## example uses "itis_test" provider for illustration only:
  x <- tl(sp, "itis_test")
  expect_is(x, "data.frame")
  expect_gt(dim(x)[[1]], 1)  
  
  x <- tl(id, "itis_test")
  expect_is(x, "data.frame")
  expect_gt(dim(x)[[1]], 1)  
  
  x <- tl(c(sp, id), "itis_test")
  expect_is(x, "data.frame")
  expect_gt(dim(x)[[1]], 1)  
  
  
})


test_that("get_ids", {
  
  sp <- c("Dendrocygna autumnalis", "Dendrocygna bicolor")
  x <- get_ids(sp, "itis_test")
  expect_identical(unname(x), c("ITIS:175044", "ITIS:175046"))
})


test_that("get_names", {
  
  id <- c("ITIS:180092", "ITIS:179913")
  x <- get_names(id, "itis_test")
  expect_true("Homo sapiens" %in% x)
  
})



test_that("get_ids finds names stored in lower case", {
  skip_on_cran()
  dir <- tempfile()
  db <- lmdb_init(lmdb_path("ott", "2021", dir))
  df <- data.frame(taxonID = c("OTT:770315", NA),
                   scientificName = c("homo sapiens", "homo cafer"),
                   acceptedNameUsageID = "OTT:770315",
                   genus = "Homo", specificEpithet = "sapiens")
  lmdb_importer(df, db)
  db$close()
  x <- get_ids("Homo sapiens", "ott", version = "2021", dir = dir)
  expect_identical(unname(x), "OTT:770315")
})

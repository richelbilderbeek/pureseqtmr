test_that("C++ functions can only be called by symbol", {
  # CRAN gives a NOTE if this is not the case
  dll <- getLoadedDLLs()[["pureseqtmr"]]
  expect_false(dll[["dynamicLookup"]])
  expect_error(
    .Call("_pureseqtmr_load_fasta_file_as_tibble_cpp_raw", PACKAGE = "pureseqtmr"),
    "not available for .Call"
  )
})

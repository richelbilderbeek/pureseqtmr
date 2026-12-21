test_that("use", {
  withr::with_envvar(c(APPVEYOR = NA, GITHUB_ACTIONS = NA, TRAVIS = NA), {
    expect_false(is_on_appveyor())
    expect_false(is_on_github_actions())
    expect_false(is_on_travis())
    expect_false(is_on_ci())
  })
  withr::with_envvar(c(TRAVIS = "true"), {
    expect_true(is_on_travis())
    expect_true(is_on_ci())
  })
})

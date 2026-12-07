// Plan-only checks for the site buckets.

variables {
  regions          = ["eu-west-2"]
  state_passphrase = "a-long-test-passphrase"
}

run "names_include_the_region" {
  command = plan

  assert {
    condition     = aws_s3_bucket.site["eu-west-2"].bucket == "docs-default-eu-west-2"
    error_message = "Bucket names should end with their region."
  }
}

run "rejects_a_short_passphrase" {
  command = plan

  variables {
    state_passphrase = "short"
  }

  expect_failures = [var.state_passphrase]
}

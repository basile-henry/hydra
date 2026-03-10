use feature 'unicode_strings';
use strict;
use warnings;
use Setup;
use Test2::V0;

# Test 1: meta.requiredSystemFeatures routes builds to matching machines.
# Configure the local machine to support "test-meta-feature".
my $ctx = test_context(
  nix_config => q|
    system-features = test-meta-feature
  |
);

my $builds = $ctx->makeAndEvaluateJobset(
  expression => "meta-required-system-features.nix",
  build => 1,
);

my $build = $builds->{"requireMetaFeature"};
is($build->finished, 1, "Build should be finished.");
is($build->buildstatus, 0, "Build should succeed when machine has the meta-required feature.");

# Verify the meta feature was stored in the database.
is($build->requiredsystemfeatures, "test-meta-feature",
  "requiredSystemFeatures column should contain the meta feature.");

# Test 2: meta.requiredSystemFeatures causes build to fail when no
# machine supports the feature.
my $ctx2 = test_context();

my $builds2 = $ctx2->makeAndEvaluateJobset(
  expression => "meta-required-system-features.nix",
  build => 1,
);

my $build2 = $builds2->{"requireMetaFeature"};
is($build2->finished, 1, "Build should be finished.");
is($build2->buildstatus, 9, "Build should fail with 'unsupported system type' when machine lacks the meta feature.");

done_testing;

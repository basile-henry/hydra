with import ./config.nix;
{
  # This job has no derivation-level requiredSystemFeatures,
  # but uses meta.requiredSystemFeatures to request a feature.
  # The derivation hash is unaffected by meta attributes.
  requireMetaFeature =
    mkDerivation {
      name = "empty-dir-meta-feature";
      builder = ./empty-dir-builder.sh;
      meta.requiredSystemFeatures = [ "test-meta-feature" ];
    };
}

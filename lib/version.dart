// Kept free of Flutter, so it can be tested on any CI runner.
String releaseName(String version, String commit) => commit.isEmpty ? version : '$version+${commit.substring(0, commit.length < 7 ? commit.length : 7)}';

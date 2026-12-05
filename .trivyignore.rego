# New tar advisories that only tar 8 fixes arrive often, and npm and renovate still depend on tar 7.
# See docs/03_image.md.
#
# Remove this file when both of these hold:
# - The npm of every Node version in the Dockerfile bundles tar 8.0.2 or later.
#   Check: npm view npm@<version> dependencies.tar, for the npm that each Node release ships.
# - Every package in the pinned RENOVATE_VERSION depends on tar 8.0.2 or later. Renovate 45.15.3 itself
#   depends on tar 8.0.2, but its dependencies @yarnpkg/core and node-gyp still pull tar 7.
#   Check: npm ls tar in /opt/renovate of the image
# Trivy does not warn when this policy stops matching, so nothing reminds you.
package trivy

import rego.v1

default ignore := false

tar7_paths := [
	`^opt/nvm/versions/node/v[0-9.]+/lib/node_modules/npm/node_modules/tar/package\.json$`,
	`^opt/renovate/node_modules/(.+/node_modules/)?tar/package\.json$`,
]

ignore if {
	input.PkgName == "tar"
	startswith(input.InstalledVersion, "7.")
	some pattern in tar7_paths
	regex.match(pattern, input.PkgPath)
}

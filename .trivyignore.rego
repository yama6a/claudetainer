# New tar advisories that only tar 8 fixes arrive often, and npm and renovate still depend on tar 7.
# Remove this file once npm and renovate both depend on tar 8.0.2 or later. See docs/03_image.md.
package trivy

import rego.v1

default ignore := false

tar7_paths := [
	`^opt/nvm/versions/node/v[0-9.]+/lib/node_modules/npm/node_modules/tar/package\.json$`,
	`^opt/renovate/node_modules/tar/package\.json$`,
]

ignore if {
	input.PkgName == "tar"
	startswith(input.InstalledVersion, "7.")
	some pattern in tar7_paths
	regex.match(pattern, input.PkgPath)
}

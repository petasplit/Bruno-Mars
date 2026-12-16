# Bruno-Mars

Scanner project import for authorized defensive testing.

## Contents

- `artifacts/scanner-project.zip`: source, playbooks, tests, scripts, benchmarks, configuration, and tool integration code.
- `artifacts/nuclei-templates.zip`: complete local Nuclei template set.
- `artifacts/manifest.json`: chunk sizes, ordering, and Git blob SHA-1 values.
- `artifacts/reassemble-archives.ps1`: deterministic reassembly script.

Run the reassembly script from the `artifacts` directory, then extract the archives. Generated reports/state, local SDK/tool caches, helper payload binaries, and the generated `scanner.exe` are intentionally excluded because they are machine-specific and exceed GitHub file limits; rebuild with `scripts/build-scanner.ps1`.

# SPDX-FileCopyrightText: 2025 Yale University
# SPDX-License-Identifier: Apache-2.0

import "common.just"

# Run spell checker
spellcheck:
  typos --config "{{ config_dir }}/typos.toml"

# Update component's changelog
update-changelog outdir component version="":
  #!/usr/bin/env -S sh -eu -o allexport
  test -f "./cliff.env" && . "./cliff.env"
  export cliff_commit_scope="{{ component }}"
  # Generate changelog...
  git cliff --config "{{ config_dir }}/cliff.toml" \
    {{ if version == "" { "--bump" } else { "--tag \"" + component + "-" + version + "\"" } }} \
    --tag-pattern "{{ component }}-.+" \
    --prepend "{{ outdir }}/CHANGELOG.md" \
    --unreleased
  # Replace repository placeholder with the real URL
  sed -i "s|<REPO-URL>|https://github.com/${GITHUB_REPO}|" "{{ outdir }}/CHANGELOG.md"

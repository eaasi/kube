# SPDX-FileCopyrightText: 2025 Yale University
# SPDX-License-Identifier: Apache-2.0

import "common.just"

# Run chart linter
helm-lint chart:
  helm lint "{{ chart_dir / chart }}"

# Run chart linter
helm-lint-all:
  #!/usr/bin/env -S sh -eu
  charts=$(ls "{{ chart_dir }}/")
  for chart in ${charts}; do
    just helm-lint "${chart}"
  done

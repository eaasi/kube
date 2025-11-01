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

# Run chart validator
helm-validate chart="*":
  docker run -t --rm --network="host" \
    --workdir="/data" \
    --volume="$PWD:/data" \
    --volume="$(helm env HELM_CACHE_HOME):/root/.cache/helm:ro" \
    --volume="$(helm env HELM_CONFIG_HOME):/root/.config/helm:ro" \
    "quay.io/helmpack/chart-testing:v3.14.0" \
    ct lint --config "{{ config_dir }}/chart-testing.yaml" \
      --helm-dependency-extra-args "--skip-refresh" \
      {{ if chart == "*" { "--all" } else { '--charts "' + (chart_dir / chart) + '"' } }}

# SPDX-FileCopyrightText: 2025 Yale University
# SPDX-License-Identifier: Apache-2.0

import "common.just"

# Run spell checker
spellcheck:
  typos --config "{{ config_dir }}/typos.toml"

#!/usr/bin/env bash
# Push only materials JSON to the EasyStore share. See json_sync.sh for options.
SUBDIR=resources/materials exec bash "$(dirname "$0")/json_sync.sh" push

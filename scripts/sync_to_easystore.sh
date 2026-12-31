#!/usr/bin/env bash
# Push data/json-data to the EasyStore share. See json_sync.sh for options.
exec bash "$(dirname "$0")/json_sync.sh" push

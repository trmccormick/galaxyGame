#!/usr/bin/env bash
# Pull data/json-data from the EasyStore share. See json_sync.sh for options.
exec bash "$(dirname "$0")/json_sync.sh" pull

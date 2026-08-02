#!/usr/bin/env bash
set -euo pipefail
# Thin wrapper — delegates to selective Python downloader
pip3 install --quiet gdown
python3 scripts/download-dataset.py \
    "1wGiEnu4OkWrjPxfx5ZTROnU37-5UDoPM" \
    "Telecom" \
    "" \
    2020_05_26 2020_05_27 2020_05_28 2020_05_31

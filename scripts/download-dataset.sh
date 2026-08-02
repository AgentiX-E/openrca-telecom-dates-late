#!/usr/bin/env bash
set -euo pipefail

# ──────────────────────────────────────────────────────
# OpenRCA Dataset Download Script
# Repo: openrca-telecom-dates-late
# System: Telecom | Slice: dates-late
# Dates: 2020_05_26, 2020_05_27, 2020_05_28, 2020_05_31
# Raw: ~12 GB | Compressed: ~6 GB
# ──────────────────────────────────────────────────────

GOOGLE_DRIVE_FOLDER="1wGiEnu4OkWrjPxfx5ZTROnU37-5UDoPM"
DATASET_ROOT="dataset"

echo "📥 Downloading OpenRCA dataset from Google Drive..."
echo "   Folder ID: ${GOOGLE_DRIVE_FOLDER}"
echo "   Target: Telecom — dates-late (2020_05_26, 2020_05_27, 2020_05_28, 2020_05_31)"

# Install gdown if missing
pip install -q gdown

# Download entire OpenRCA dataset (68 GB total, filtered after)
gdown --folder "https://drive.google.com/drive/folders/${GOOGLE_DRIVE_FOLDER}" \
      -O "${DATASET_ROOT}/" \
      --remaining-ok

echo ""
echo "📂 Filtering to keep only target dates..."
python3 scripts/filter-dates.py

# Report size
echo ""
echo "📊 Dataset size after filtering:"
du -sh "${DATASET_ROOT}/" 2>/dev/null || true

echo ""
echo "✅ Download + filter complete for telecom-late"

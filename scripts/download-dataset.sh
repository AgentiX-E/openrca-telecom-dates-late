#!/usr/bin/env bash
set -euo pipefail

echo "=========================================="
echo "OpenRCA Dataset Download"
echo "  System:   Telecom"
echo "  CloudBed: "
echo "  Dates:    2020_05_26 2020_05_27 2020_05_28 2020_05_31"
echo "  Free disk: $(df -h . | tail -1 | awk '{print $4}')"
echo "=========================================="

pip3 install --quiet gdown
python3 scripts/download-dataset.py     "1wGiEnu4OkWrjPxfx5ZTROnU37-5UDoPM"     "Telecom"     ""     2020_05_26 2020_05_27 2020_05_28 2020_05_31

echo ""
echo "Final dataset size:"
du -sh dataset/ 2>/dev/null || true
echo "Done."

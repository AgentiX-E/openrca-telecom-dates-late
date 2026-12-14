#!/usr/bin/env python3
"""Filter OpenRCA dataset — keep only target date directories for this shard.

Repo: openrca-telecom-dates-late
System: Telecom
Dates: 2020_05_26, 2020_05_27, 2020_05_28, 2020_05_31
"""

import shutil
import os

KEEP_DATES = [
        "2020_05_26",
        "2020_05_27",
        "2020_05_28",
        "2020_05_29",
        "2020_05_30",
        "2020_05_31",
    ]

DATASET_DIR = "dataset/Telecom/telemetry"


def main():
    if not os.path.isdir(DATASET_DIR):
        print(f"[SKIP] Dataset directory {DATASET_DIR} not found — nothing to filter")
        return

    all_dirs = sorted(os.listdir(DATASET_DIR))
    kept = []
    removed = []

    for d in all_dirs:
        dir_path = os.path.join(DATASET_DIR, d)
        if not os.path.isdir(dir_path):
            continue
        if d in KEEP_DATES:
            kept.append(d)
        else:
            print(f"  Removing: {d}")
            shutil.rmtree(dir_path)
            removed.append(d)

    print(f"\nFilter complete:")
    print(f"  Kept ({len(kept)}): {', '.join(kept)}")
    print(f"  Removed ({len(removed)}): {', '.join(removed) if removed else '(none)'}")

    # Verify all expected dates exist
    for expected in KEEP_DATES:
        if expected not in kept:
            print(f"[WARN] Expected date {expected} not found in dataset!")


if __name__ == "__main__":
    main()

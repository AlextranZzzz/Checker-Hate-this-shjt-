#!/usr/bin/env python3
"""Sync or check version across plugin.json, .claude-plugin/plugin.json, and .claude-plugin/marketplace.json."""

from __future__ import annotations

import argparse
import json
import pathlib
import sys


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true", help="Exit 1 if versions differ without modifying files")
    parser.add_argument("--version", default=None, help="Set new version across all manifests")
    args = parser.parse_args()

    root = pathlib.Path(__file__).resolve().parent.parent
    files = [
        root / "plugin.json",
        root / ".claude-plugin" / "plugin.json",
        root / ".claude-plugin" / "marketplace.json",
    ]

    root_manifest = json.loads(files[0].read_text(encoding="utf-8"))
    target_version = args.version or root_manifest["version"]

    failed = False
    for path in files:
        data = json.loads(path.read_text(encoding="utf-8"))
        current = data["plugins"][0]["version"] if path.name == "marketplace.json" else data["version"]
        if current == target_version:
            print(f"{path.relative_to(root)}: {current} (in sync)")
            continue
        if args.check:
            print(f"ERROR: {path.relative_to(root)} version is {current}, expected {target_version}", file=sys.stderr)
            failed = True
            continue
        if path.name == "marketplace.json":
            data["plugins"][0]["version"] = target_version
        else:
            data["version"] = target_version
        path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
        print(f"{path.relative_to(root)}: {current} -> {target_version}")

    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())

#!/usr/bin/env python3
"""Fail a pull-request check when its changed paths lack owner-approved scope."""

from __future__ import annotations

import os
import subprocess


def fail(message: str) -> None:
    print(f"CHANGE SCOPE CHECK: FAIL — {message}")
    raise SystemExit(1)


def main() -> None:
    base_ref = os.environ.get("BASE_REF", "").strip()
    labels = {
        item.strip()
        for item in os.environ.get("PR_LABELS", "").split(",")
        if item.strip()
    }
    body = os.environ.get("PR_BODY", "")

    if "owner-approved-scope" not in labels:
        fail("missing owner-applied 'owner-approved-scope' label")

    marker = "Approved-Paths:"
    if marker not in body:
        fail("PR body must contain an Approved-Paths: section")

    scope_text = body.split(marker, 1)[1]
    approved: set[str] = set()
    for raw_line in scope_text.splitlines():
        line = raw_line.strip()
        if not line:
            if approved:
                break
            continue
        if line.startswith("- "):
            line = line[2:].strip()
        elif line.startswith("* "):
            line = line[2:].strip()
        if line.startswith("`") and line.endswith("`"):
            line = line[1:-1]
        if not line or line.startswith("#") or line.startswith("<!--"):
            continue
        if "*" in line or line.startswith("/") or ".." in line.split("/"):
            fail(f"scope entries must be exact relative paths: {line}")
        approved.add(line)

    if not approved:
        fail("Approved-Paths section is empty")

    if not base_ref:
        fail("BASE_REF was not provided")

    subprocess.run(
        ["git", "fetch", "--no-tags", "origin", base_ref],
        check=True,
    )
    result = subprocess.run(
        ["git", "diff", "--name-only", "--diff-filter=ACDMRTUXB",
         f"origin/{base_ref}...HEAD"],
        check=True,
        capture_output=True,
        text=True,
    )
    changed = {line.strip() for line in result.stdout.splitlines() if line.strip()}
    unexpected = sorted(changed - approved)

    print("Approved exact paths:")
    for path in sorted(approved):
        print(f"  + {path}")
    print("Changed paths:")
    for path in sorted(changed):
        print(f"  {'OK' if path in approved else 'BLOCKED'} {path}")

    if unexpected:
        fail("changed paths outside owner-approved scope: " + ", ".join(unexpected))

    print("CHANGE SCOPE CHECK: PASS")


if __name__ == "__main__":
    main()

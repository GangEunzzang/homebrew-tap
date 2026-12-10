"""Keep a cask on the newest Threadline release.

  bump-cask.py pick <cask> <stable|beta> <releases.json>   prints the tag to move to, if any
  bump-cask.py write <cask> <tag> <dmg dir>                 sets version and sha256s from the DMGs
"""
import hashlib
import json
import re
import sys
from pathlib import Path

TAG = re.compile(r"^v(\d+)\.(\d+)\.(\d+)(?:-([0-9A-Za-z.-]+))?$")
VERSION_LINE = re.compile(r'^  version "([^"]+)"$', re.M)


def key(tag):
    major, minor, patch, pre = TAG.match(tag).groups()
    core = (int(major), int(minor), int(patch))
    if pre is None:
        return core, (1,)
    parts = tuple((0, int(p), "") if p.isdigit() else (1, 0, p) for p in pre.split("."))
    return core, (0,) + parts


def pick(cask_path, track, releases_path):
    current = "v" + VERSION_LINE.search(Path(cask_path).read_text()).group(1)
    releases = json.loads(Path(releases_path).read_text())
    tags = [
        r["tag_name"] for r in releases
        if not r["draft"] and TAG.match(r["tag_name"]) and (track == "beta" or not r["prerelease"])
    ]
    if tags:
        newest = max(tags, key=key)
        if key(newest) > key(current):
            print(newest)


def write(cask_path, tag, dmg_dir):
    version = tag[1:]
    sums = {}
    for arch in ("aarch64", "x64"):
        dmg = Path(dmg_dir) / f"Threadline_{version}_{arch}.dmg"
        if not dmg.is_file():
            sys.exit(f"{tag} has no {dmg.name}")
        sums[arch] = hashlib.sha256(dmg.read_bytes()).hexdigest()

    cask = Path(cask_path).read_text()
    cask = VERSION_LINE.sub(f'  version "{version}"', cask, count=1)
    cask = re.sub(r'(sha256 arm:\s+)"[0-9a-f]{64}"', rf'\g<1>"{sums["aarch64"]}"', cask, count=1)
    cask = re.sub(r'(intel:\s+)"[0-9a-f]{64}"', rf'\g<1>"{sums["x64"]}"', cask, count=1)
    Path(cask_path).write_text(cask)


if __name__ == "__main__":
    command, *args = sys.argv[1:]
    {"pick": pick, "write": write}[command](*args)

"""Build, install and release Quest Bags for RestedXP.

    python -I install.py              zip to dist/ + share zip in D:/Stuff/wow + copy into the AddOns folder
    python -I install.py --release    the same, then a GitHub release (tag v<version>) with the zip
                                      and release.json (WowUp-CF "Install from URL")

The version comes from QuestBags_RXP/QuestBags_RXP.toc. An existing installed copy is moved to
D:/Stuff/wow/QuestBags_RXP_backup-<timestamp> first.
"""
import json
import os
import re
import shutil
import subprocess
import sys
import time
import zipfile

ROOT = os.path.dirname(os.path.abspath(__file__))
NAME = "QuestBags_RXP"
SRC = os.path.join(ROOT, NAME)
DIST = os.path.join(ROOT, "dist")
SHARE_DIR = os.path.dirname(ROOT)  # D:/Stuff/wow
ADDONS = r"D:\Games\World of Warcraft\_forever_\Interface\AddOns"
REPO = "adminmh-git/QuestBags_RXP"


def version():
    toc = open(os.path.join(SRC, NAME + ".toc"), encoding="utf-8").read()
    return re.search(r"^## Version:\s*(\S+)", toc, re.M).group(1)


def write_zip(path, extra=None):
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as z:
        for base, _, files in os.walk(SRC):
            for f in files:
                full = os.path.join(base, f)
                z.write(full, os.path.join(NAME, os.path.relpath(full, SRC)))
        for arcname, full in (extra or {}).items():
            z.write(full, arcname)


def build(ver):
    os.makedirs(DIST, exist_ok=True)
    name = f"{NAME}-{ver}-forever.zip"
    path = os.path.join(DIST, name)
    write_zip(path)
    meta = {"releases": [{"name": NAME, "version": ver, "filename": name, "nolib": False,
                          "metadata": [{"flavor": "forever", "interface": 16001}]}]}
    with open(os.path.join(DIST, "release.json"), "w", encoding="utf-8") as fh:
        json.dump(meta, fh, indent=2)
    # Share zip for friends: addon folder + README.txt at the root
    share = os.path.join(SHARE_DIR, f"{NAME}_v{ver}.zip")
    write_zip(share, {"README.txt": os.path.join(ROOT, "share_README.txt")})
    print("share zip", share)
    return path


def install():
    target = os.path.join(ADDONS, NAME)
    if os.path.isdir(target):
        backup = os.path.join(SHARE_DIR, NAME + "_backup-" + time.strftime("%Y%m%d-%H%M%S"))
        shutil.move(target, backup)
        print("old copy moved to", backup)
    shutil.copytree(SRC, target)
    print("installed to", target)


def release(ver, zip_path, notes):
    tag = "v" + ver
    subprocess.run(["git", "tag", "-f", tag], cwd=ROOT, check=True)
    subprocess.run(["git", "push", "origin", tag, "--force"], cwd=ROOT, check=True)
    subprocess.run(["gh", "release", "create", tag, zip_path, os.path.join(DIST, "release.json"),
                    "-R", REPO, "--title", f"Quest Bags for RestedXP {ver}", "--notes", notes],
                   cwd=ROOT, check=True)


def changelog_notes(ver):
    text = open(os.path.join(ROOT, "CHANGELOG.md"), encoding="utf-8").read()
    m = re.search(r"^## " + re.escape(ver) + r"[^\n]*\n(.*?)(?=^## |\Z)", text, re.M | re.S)
    return m.group(1).strip() if m else f"Quest Bags for RestedXP {ver}"


if __name__ == "__main__":
    ver = version()
    z = build(ver)
    print("built", z)
    install()
    if "--release" in sys.argv:
        release(ver, z, changelog_notes(ver))

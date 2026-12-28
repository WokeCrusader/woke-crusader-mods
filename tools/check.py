#!/usr/bin/env python3
"""Checks that data, lists and pages fit together. Run from the repository's main folder: python3 tools/check.py [--online]"""
import json, pathlib, re, sys, urllib.request
R = pathlib.Path(__file__).resolve().parent.parent; bad = []
for D in sorted(R.glob("*/data")):
    G = D.parent; mods = {m["name"]: m for m in json.loads((D / "mods.json").read_text(encoding="utf-8"))["mods"]}
    for n, m in mods.items():
        if m["file"] != n + ".zip" or not m["url"].endswith(f"/{m['release']}/{m['file']}"): bad.append(f"{n}: file, release and url don't match")
        if not re.fullmatch("[0-9a-f]{64}", m["sha256"]): bad.append(f"{n}: checksum")
        page = R / m["page"] / "README.md"
        if not page.exists() or m["url"] not in (t := page.read_text(encoding="utf-8")) or m["sha256"] not in t: bad.append(f"{n}: page is missing or out of date")
        bad += [f"{n}: needs {x}, which is not here" for x in m["needs"] if x not in mods]
        if "--online" in sys.argv:
            try:
                with urllib.request.urlopen(urllib.request.Request(m["url"], method="HEAD")) as r:
                    if int(r.headers["Content-Length"]) != m["size"]: bad.append(f"{n}: size online differs")
            except OSError as e: bad.append(f"{n}: {e}")
    for p in json.loads((D / "packs.json").read_text(encoding="utf-8"))["packs"]:
        want = [mods[n]["url"] for n in p["mods"] if n in mods]
        if len(want) != len(p["mods"]): bad.append(f"list {p['id']}: a mod is not here")
        if sorted((G / "experiences" / f"{p['id']}-urls.txt").read_text().split()) != sorted(want): bad.append(f"list {p['id']}: links are out of date")
        for n in p["mods"]: bad += [f"list {p['id']}: {n} needs {x}" for x in mods.get(n, {}).get("needs", []) if x not in p["mods"]]
for p in R.rglob("*.md"):
    if ".git" in p.parts or p.name == "CLAUDE.md": continue
    for l in re.findall(r'(?:\]\(|src="|href=")(?!https?:|#)([^)"#]+)', p.read_text(encoding="utf-8")):
        if not (p.parent / l).exists(): bad.append(f"{p.relative_to(R)}: broken link {l}")
bad += [f"zip in git: {p.relative_to(R)}" for p in R.rglob("*.zip") if ".git" not in p.parts]
print("\n".join(bad) or "OK"); sys.exit(bool(bad))

"""Check collection links, unique sources, and host configuration without running compilers."""
import json
import re
from pathlib import Path
from urllib.parse import unquote

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
primary = (ROOT / "README.md").read_text(encoding="utf-8")
extension = (HERE / "README.md").read_text(encoding="utf-8")
games = json.loads((HERE / "engines.json").read_text(encoding="utf-8"))


def sources(document, directory):
    rows = re.findall(r"^\| (?:\d+ \| )?\[([^]]+)\]\(([^)]+)\)", document, re.M)
    return [(name, (directory / unquote(path)).resolve()) for name, path in rows]


for doc, base in [(primary, ROOT), (extension, HERE)]:
    for link in re.findall(r"\]\(([^)]+)\)", doc):
        if not link.startswith(("https:", "http:", "#")):
            path = (base / unquote(link.split("#")[0])).resolve()
            assert path.is_relative_to(ROOT) and path.is_file(), path

top, extras = primary.split("## Top 50", 1)[1].split("## Five esoteric languages", 1)
original = sources(top, ROOT)
added = sources(extension, HERE)
bonus = sources(extras, ROOT)
assert (len(original), len(added), len(bonus)) == (100, 200, 5)
combined = original + added + bonus
assert len({name.casefold() for name, _ in combined}) == 305
assert len({str(path).casefold() for _, path in combined}) == 305
assert all(path.stat().st_size for _, path in combined)
ranks = list(map(int, re.findall(r"^\| (\d+) \|", extension, re.M)))
assert ranks == sorted(set(ranks)) and len(ranks) == 200
templates = {path.name for _, path in added if path.suffix == ".in"}
assert templates == {path.name for path in HERE.glob("*.in")}
assert templates == {game["file"] for game in games.values()}
assert len(templates) == len(games)
for name, spec in games.items():
    template = (HERE / spec["file"]).read_text(encoding="utf-8")
    assert {"@A@", "@G@"} <= set(re.findall(r"@[AGN]@", template)), name
    assert spec["cmd"] and spec["mode"] in {"code", "text"}, name
    assert f"python3 play.py {name}`" in extension, name

print(f"100 + 200 distinct sources, 5 bonus games and {len(games)} hosted engines checked.")

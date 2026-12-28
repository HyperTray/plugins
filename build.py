"""Generate a single reviewable snapshot. Never run contributed scripts in CI."""
import json
import re
import subprocess
from pathlib import Path

plugins = []
for folder in sorted(Path("plugins").iterdir()):
    p = json.loads((folder / "plugin.json").read_text())
    assert p["id"] == folder.name and re.fullmatch("[a-z0-9-]+", folder.name)
    assert p["name"] and p["description"] and re.fullmatch(r"\d+\.\d+\.\d+", p["version"])
    assert 30 <= p["interval"] <= 86400
    keys = set()
    for field in p["parameters"]:
        key = field["key"]
        assert re.fullmatch("HT_[A-Z0-9_]+", key) and key not in keys
        assert field["label"] and isinstance(field["value"], str)
        keys.add(key)
    assert len(p["actions"]) <= 8
    assert all(re.fullmatch("[a-zA-Z0-9_-]{1,64}", k) for k in p["actions"])
    p["files"] = {}
    for filename in [p["entry"], *p["actions"].values()]:
        assert re.fullmatch(r"[a-z0-9_-]+\.sh", filename)
        file = folder / filename
        assert not file.is_symlink() and file.stat().st_size <= 131072
        subprocess.run(["/bin/bash", "-n", str(file)], check=True)
        p["files"][filename] = file.read_text()
    plugins.append(p)

data = json.dumps(dict(schema=1, plugins=plugins), indent=2, ensure_ascii=False) + "\n"
assert len(data.encode()) <= 4000000
Path("catalog.json").write_text(data)

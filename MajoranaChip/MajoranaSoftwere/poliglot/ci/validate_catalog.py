import json, pathlib
for p in pathlib.Path("catalog").glob("*.json"): json.loads(p.read_text(encoding="utf-8"))
print("catalog-json: valid")

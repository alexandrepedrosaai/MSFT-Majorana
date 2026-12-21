import json, pathlib
r=json.loads(pathlib.Path("reports/baseline.json").read_text())
assert r["fileCount"]==1000 and r["lineCount"]==3000000 and r["adapterCount"]==900
print("structural-conformance: passed")

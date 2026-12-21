from pathlib import Path
files=[p for p in Path(".").rglob("*") if p.is_file()]
assert len(files)==1000, len(files)
print("files: 1000")

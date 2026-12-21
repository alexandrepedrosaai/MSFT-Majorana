from pathlib import Path
def n(p):
 b=p.read_bytes(); return b.count(b"\n") + (bool(b) and not b.endswith(b"\n"))
print(sum(n(p) for p in Path(".").rglob("*") if p.is_file()))

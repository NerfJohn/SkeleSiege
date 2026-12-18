"""Regenerate the SkeleSiege block tags from the block-list structures.

Usage (from the repo root):  python tools/gen_block_tags.py

Reads   data/skelesiege/structure/lists/can_destroy_can_place_on.nbt
        data/skelesiege/structure/lists/can_place_on.nbt
Writes  data/skelesiege/tags/block/can_destroy.json   (blocks in the first list)
        data/skelesiege/tags/block/can_place_on.json  (#can_destroy + blocks in the second list)

Each structure's palette is the list: block states are ignored, air/structure_void are skipped.
"""
import gzip, io, json, os, struct

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LISTS = os.path.join(ROOT, "data", "skelesiege", "structure", "lists")
TAGS = os.path.join(ROOT, "data", "skelesiege", "tags", "block")
SKIP = {"minecraft:air", "minecraft:cave_air", "minecraft:void_air", "minecraft:structure_void"}


def _tag(f, t):
    if t == 1: return struct.unpack(">b", f.read(1))[0]
    if t == 2: return struct.unpack(">h", f.read(2))[0]
    if t == 3: return struct.unpack(">i", f.read(4))[0]
    if t == 4: return struct.unpack(">q", f.read(8))[0]
    if t == 5: return struct.unpack(">f", f.read(4))[0]
    if t == 6: return struct.unpack(">d", f.read(8))[0]
    if t == 7: return f.read(_tag(f, 3))
    if t == 8: return f.read(struct.unpack(">H", f.read(2))[0]).decode("utf-8")
    if t == 9:
        et, n = _tag(f, 1), _tag(f, 3)
        return [_tag(f, et) for _ in range(n)]
    if t == 10:
        d = {}
        while (tt := _tag(f, 1)) != 0:
            key = _tag(f, 8)
            d[key] = _tag(f, tt)
        return d
    if t == 11: return [_tag(f, 3) for _ in range(_tag(f, 3))]
    if t == 12: return [_tag(f, 4) for _ in range(_tag(f, 3))]
    raise ValueError(f"unknown NBT tag type {t}")


def palette(name):
    with gzip.open(os.path.join(LISTS, name)) as g:
        f = io.BytesIO(g.read())
    root_type = _tag(f, 1)
    _tag(f, 8)  # root name
    ids = []
    for state in _tag(f, root_type)["palette"]:
        if state["id"] not in SKIP and state["id"] not in ids:
            ids.append(state["id"])
    return sorted(ids)


def write(name, values):
    with open(os.path.join(TAGS, name), "w", newline="\n") as out:
        json.dump({"replace": False, "values": values}, out, indent=2)
        out.write("\n")
    print(f"{name}: {len(values)} entries")


destroy = palette("can_destroy_can_place_on.nbt")
place_only = [b for b in palette("can_place_on.nbt") if b not in destroy]
write("can_destroy.json", destroy)
write("can_place_on.json", ["#skelesiege:can_destroy"] + place_only)

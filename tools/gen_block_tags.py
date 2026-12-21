"""Regenerate the SkeleSiege block tags from the block-list structures.

Usage (from the repo root):  python tools/gen_block_tags.py

Reads   data/skelesiege/structure/lists/can_destroy.nbt    blocks that can be broken (and placed on)
        data/skelesiege/structure/lists/can_place_on.nbt   blocks that can only be placed on
        data/skelesiege/structure/lists/no_interact.nbt    blocks players can't touch at all
Writes  data/skelesiege/tags/block/can_destroy.json   (first list)
        data/skelesiege/tags/block/can_place_on.json  (#can_destroy + second list)
        data/skelesiege/tags/block/map_allowed.json   (#can_place_on + third list + air), used by
                                                     the map editor's block check
        data/skelesiege/tags/block/erosion_soft.json  (first list minus logs and wool), what regular
                                                     erosion turns to air

Each structure's palette is the list: block states are ignored, air/structure_void are skipped.
Wall-mounted variants (torch -> wall_torch, sign -> wall_sign, ...) are added automatically.
A block in more than one list, or an erosion marker block in any list, is an error.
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


# Wall-mounted block for each floor block that has one (the item places either).
def variants(ids):
    out = []
    for b in ids:
        name = b.split(":", 1)[1]
        v = None
        if name == "torch": v = "wall_torch"
        elif name.endswith("_torch"): v = name[:-len("torch")] + "wall_torch"
        elif name.endswith("_hanging_sign"): v = name[:-len("hanging_sign")] + "wall_hanging_sign"
        elif name.endswith("_sign") and not name.endswith("_wall_sign"): v = name[:-len("sign")] + "wall_sign"
        elif name.endswith("_banner") and not name.endswith("_wall_banner"): v = name[:-len("banner")] + "wall_banner"
        elif name.endswith("_coral_fan"): v = name[:-len("fan")] + "wall_fan"
        elif name.endswith(("_head", "_skull")) and "_wall_" not in name:
            i = name.rindex("_"); v = name[:i] + "_wall" + name[i:]
        if v and "minecraft:" + v not in ids:
            out.append("minecraft:" + v)
    return sorted(ids + out)


def write(name, values):
    with open(os.path.join(TAGS, name), "w", newline="\n") as out:
        json.dump({"replace": False, "values": values}, out, indent=2)
        out.write("\n")
    print(f"{name}: {len(values)} entries")


lists = {n: palette(n + ".nbt") for n in ("can_destroy", "can_place_on", "no_interact")}
names = list(lists)
for i, a in enumerate(names):
    for b in names[i + 1:]:
        both = sorted(set(lists[a]) & set(lists[b]))
        if both:
            raise SystemExit(f"error: in both {a} and {b}: {', '.join(both)}")

# Erosion markers (skelesiege:erosion/internal/mark): they must stay out of every list.
MARKERS = {"minecraft:" + b for b in ("magenta_terracotta", "lime_terracotta", "pink_terracotta", "cyan_terracotta",
                                      "purple_terracotta", "brown_terracotta", "stripped_crimson_stem",
                                      "stripped_warped_stem")}
for n in names:
    used = sorted(MARKERS & set(lists[n]))
    if used:
        raise SystemExit(f"error: erosion marker blocks in {n}: {', '.join(used)}")

write("can_destroy.json", variants(lists["can_destroy"]))
write("can_place_on.json", ["#skelesiege:can_destroy"] + variants(lists["can_place_on"]))
write("map_allowed.json", ["#skelesiege:can_place_on"] + variants(lists["no_interact"]) +
      ["minecraft:air", "minecraft:cave_air"])
write("erosion_soft.json", [b for b in variants(lists["can_destroy"]) if not b.endswith(("_log", "_wool"))])

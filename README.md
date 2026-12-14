# SkeleSiege
"Dwarves vs. Zombies" esque game I've wanted to make for a while- vibe coding for time saving.

## Step 1: Map Maker
- support for making tileable gen map
- support both generating/saving piece (as head, mid, tail)
- support for generating random map at bottom of world (start of map centered on xz = 0)
- map details
    - head + 6 mids + tail (each piece 8-9 blocks long in x direction)
    - together forms xd=66, zd=11, yd=18 box (bottom of bedrock, walls/ceiling of black stained glass)
    - internal box (xd=64, zd=9, yd=16) is map-"centered" on 7 blocks above bottom (ie xyz = 0, relative 7, 0)
        - can go 6 blocks up/down and have 3 blocks of working space
- default "generate" sections
    - 6 layers of stone with 1 layer of grass capping
    - streak of obsidian replaces grass down center
- saving piece to type (head, mid, tail) allows it to be picked for map generation
- can remove piece from lineup
- possible "check" features
    - check piece to save has obsidian on "relative y=7" on open sides (for pieces to line up)
    - check obsidian path is unbroken (allow next obsidian block to go +- 1 block in z or y- not both)
- upon map generation, add an armor stand at xz=0 mark on top of obsidian (for future reference)

## Usage (Step 1 datapack)
Targets Minecraft Java 26.4+ (`pack.mcmeta` min_format 129). Copy or clone this folder into `<world>/datapacks/`, then `/reload`.

| Command | What it does |
|---|---|
| `/function skelesiege:help` | List commands |
| `/function skelesiege:editor/new {type:"mid"}` | Fresh `head`/`mid`/`tail` piece with default terrain in the editor (x≈10000), teleports you there |
| `/function skelesiege:editor/load {type:"mid",name:"bridge"}` | Load a saved piece into the editor |
| `/function skelesiege:editor/check` | Run the obsidian path check |
| `/function skelesiege:editor/save {name:"bridge"}` | Check, then save (same name overwrites) |
| `/function skelesiege:editor/force_save {name:"bridge"}` | Save without the check |
| `/function skelesiege:pieces/list` | Show the piece pool |
| `/function skelesiege:pieces/remove {type:"mid",name:"bridge"}` | Remove a piece from the pool |
| `/function skelesiege:map/generate_byok` | Random arena from the pool (default sections where a type has none) |
| `/function skelesiege:map/clear` | Wipe the arena |

### Coordinates
- Arena: x -1..64, y -64..-47, z -5..5. Bedrock floor y=-64, glass ceiling y=-47, path height y=-57.
- Head = x -1..7 (x=-1 is the end wall), mids = 8..15, 16..23, ... 48..55, tail = 56..64 (x=64 is the end wall).
- Every piece's path starts and ends with obsidian at y=-57, z=0 (editor: x=10000 and x=10007).
- Path rule: each step moves x+1, and changes at most one of y or z by 1.
- Origin armor stand (tag `skelesiege_origin`) stands on the obsidian at x=0, z=0.

### Notes
- Pieces are stored **in the world**, in a library at x 20000..20119, z 0..119, y -63..-48 (144 slots), with names in `storage skelesiege:pieces`. Structure-block saves triggered by redstone only save to memory in Java, so a datapack can't write `.nbt` files reliably. To share pieces, share the world.
- The arena, editor and library chunks are force-loaded.
- Piece names: stick to lowercase letters, digits, `_` and `-`. Avoid quotes.
- The path check temporarily uses `structure_void` as a marker, so don't build with structure voids inside pieces.

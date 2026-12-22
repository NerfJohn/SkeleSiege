"""Regenerate the SkeleSiege item loot tables (data/skelesiege/loot_table/item/<id>.json).

Usage (from the repo root):  python tools/gen_items.py

Every item shares the same base: custom name (no italics/bold), purple lore, custom_data
{skelesiege:{item:<id>, tool:<bool>}}, the can_break/can_place_on block lists, fast mainhand
attacks (attack speed 1024) and a tooltip that hides the components the lore describes.
Edit ITEMS below, then rerun. Also update the item list in data/skelesiege/function/load.mcfunction.
"""
import json, os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "data", "skelesiege", "loot_table", "item")

TOOL, SUPPLY, EQUIP, SPECIAL = "aqua", "gold", "red", "light_purple"

FAST_ATTACK = {"type": "minecraft:attack_speed", "id": "skelesiege:fast_attack",
               "amount": 1020.0, "operation": "add_value", "slot": "mainhand"}
TOOL_DAMAGE = {"type": "minecraft:attack_damage", "id": "skelesiege:tool_damage",
               "amount": 2.0, "operation": "add_value", "slot": "mainhand"}

# id: (base item, name, color, lore lines, is tool, extra components, extra hidden components)
ITEMS = {
    # Tools
    "sturdy_pickaxe": ("iron_pickaxe", "Sturdy Pickaxe", TOOL,
                       ["N-block: Craft Armor", "Hold: +1 Dmg, KB-Reflow"], True, {
        "minecraft:attribute_modifiers": [TOOL_DAMAGE, FAST_ATTACK,
            {"type": "minecraft:knockback_resistance", "id": "skelesiege:kb_resist",
             "amount": 1.0, "operation": "add_value", "slot": "mainhand"}],
        "minecraft:enchantments": {"minecraft:knockback": 1, "minecraft:unbreaking": 3},
        "minecraft:enchantment_glint_override": False,
    }, []),
    "sharp_axe": ("iron_axe", "Sharp Axe", TOOL,
                  ["N-block: Craft Potion", "Hold: +1 Dmg, STR-Rebuff"], True, {
        "minecraft:attribute_modifiers": [TOOL_DAMAGE, FAST_ATTACK],
        "minecraft:enchantments": {"minecraft:unbreaking": 3},
        "minecraft:enchantment_glint_override": False,
    }, []),
    "solid_shovel": ("iron_shovel", "Solid Shovel", TOOL,
                     ["N-block: Craft Wall III", "Hold: +1 Dmg"], True, {
        "minecraft:attribute_modifiers": [TOOL_DAMAGE, FAST_ATTACK],
        "minecraft:enchantments": {"minecraft:unbreaking": 3},
        "minecraft:enchantment_glint_override": False,
    }, []),
    "middling_stew": ("suspicious_stew", "Middling Stew", TOOL,
                      ["Eat: Start Round", "Hold: +1 Regen"], False, {
        "minecraft:food": {"nutrition": 0, "saturation": 0.0, "can_always_eat": True},
        "minecraft:suspicious_stew_effects": [],
        "!minecraft:use_remainder": {},
    }, []),
    # Supplies
    "shiny_gold": ("raw_gold", "Shiny Gold", SUPPLY, ["N-block: +5 Gold"], False, {}, []),
    "crushed_pebbles": ("melon_seeds", "Crushed Pebbles", SUPPLY, ["N-block: Craft Wall I"], False, {}, []),
    "chipped_iron": ("iron_nugget", "Chipped Iron", SUPPLY, ["N-block: +1 Gold"], False, {}, []),
    "broken_hilt": ("stick", "Broken Hilt", SUPPLY, ["N-block: Craft Dim Torch"], False, {}, []),
    # Equipment
    "hearty_armor": ("iron_chestplate", "Hearty Armor", EQUIP, ["Wear: +1 Regen, +20 Health"], False, {
        # Replaces the chestplate's own modifiers, so it gives no armor points.
        "minecraft:attribute_modifiers": [
            {"type": "minecraft:max_health", "id": "skelesiege:hearty_health",
             "amount": 20.0, "operation": "add_value", "slot": "chest"},
            FAST_ATTACK],
    }, []),
    "kazie_potion": ("splash_potion", "Kazie Potion", EQUIP,
                     ["Throw: AoE Dmg, STR + HLTH", "Inventory: Auto STR + HLTH"], False, {
        # Fire resistance color. The 1-minute Hero of the Village is a hidden marker: advancement
        # skelesiege:effects/kazie_splash removes it at once and applies the Kazie effects instead.
        "minecraft:potion_contents": {"custom_color": 16750848, "custom_effects": [
            {"id": "minecraft:hero_of_the_village", "amplifier": 0, "duration": 1200,
             "show_particles": False, "show_icon": False}]},
        "minecraft:max_stack_size": 64,
    }, ["minecraft:potion_contents"]),
    "wall_iii": ("polished_andesite", "Wall III", EQUIP, ["Place: 3-layer barrier"], False, {}, []),
    "wall_i": ("gravel", "Wall I", EQUIP, ["Place: 1-layer barrier"], False, {}, []),
    "dim_torch": ("soul_torch", "Dim Torch", EQUIP, ["Place: 1-layer lighting"], False, {}, []),
    # Special
    # A normal fire charge: lights fire on a #can_place_on block, detected by advancement
    # skelesiege:item/membrance_flame.
    "membrance_flame": ("fire_charge", "Membrance Flame", SPECIAL, ["Place: Revive Player"], False, {}, []),
}


def table(item_id, base, name, color, lore, tool, extra, hidden):
    comps = {
        "minecraft:custom_name": {"text": name, "color": color, "italic": False, "bold": False},
        "minecraft:lore": [{"text": "> " + line, "color": "dark_purple", "italic": False} for line in lore],
        "minecraft:custom_data": {"skelesiege": {"item": item_id, "tool": tool}},
        "minecraft:can_break": {"blocks": "#skelesiege:can_destroy"},
        "minecraft:can_place_on": {"blocks": "#skelesiege:can_place_on"},
        "minecraft:tooltip_display": {"hidden_components": [
            "minecraft:attribute_modifiers", "minecraft:enchantments",
            "minecraft:can_break", "minecraft:can_place_on"] + hidden},
        "minecraft:attribute_modifiers": [FAST_ATTACK],
    }
    for key, value in extra.items():
        if key.startswith("!") and key[1:] in comps:
            del comps[key[1:]]
        else:
            comps[key] = value
    return {"pools": [{"rolls": 1, "entries": [{
        "type": "minecraft:item", "name": "minecraft:" + base,
        "modifier": {"components": comps, "type": "minecraft:set_components"}}]}]}


keep = set()
for item_id, spec in ITEMS.items():
    path = os.path.join(OUT, item_id + ".json")
    keep.add(item_id + ".json")
    with open(path, "w", newline="\n") as out:
        json.dump(table(item_id, *spec), out, indent=2)
        out.write("\n")
for f in os.listdir(OUT):
    if f.endswith(".json") and f not in keep:
        os.remove(os.path.join(OUT, f))
        print("removed", f)
print(f"{len(ITEMS)} item tables written")

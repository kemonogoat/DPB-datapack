# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# eye tick 54
playsound minecraft:block.beacon.power_select master @a ~ ~ ~ 2.1 2.0
playsound minecraft:block.end_portal.spawn master @a ~ ~ ~ 1.4 1.6
playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 1.4 0.5
playsound minecraft:block.amethyst_block.chime master @a ~ ~ ~ 2.1 1.782
playsound minecraft:block.note_block.chime master @a ~ ~ ~ 1.05 1.782
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
execute unless score $fv dke.vrt matches 1 run dpbvfx vfig ea_54 1
execute if score $fv dke.vrt matches 1 run dpbvfx vfig ea_54 0

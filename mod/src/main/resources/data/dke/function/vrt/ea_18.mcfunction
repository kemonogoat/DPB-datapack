# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# eye tick 18
playsound minecraft:block.beacon.power_select master @a ~ ~ ~ 2.1 0.8
playsound minecraft:block.end_portal_frame.fill master @a ~ ~ ~ 2.1 0.7
playsound minecraft:block.respawn_anchor.charge master @a ~ ~ ~ 2.1 0.8
playsound minecraft:block.amethyst_block.resonate master @a ~ ~ ~ 2.1 0.7
playsound minecraft:block.amethyst_block.chime master @a ~ ~ ~ 2.1 0.749
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
execute unless score $fv dke.vrt matches 1 run dpbvfx vfig ea_18 1
execute if score $fv dke.vrt matches 1 run dpbvfx vfig ea_18 0

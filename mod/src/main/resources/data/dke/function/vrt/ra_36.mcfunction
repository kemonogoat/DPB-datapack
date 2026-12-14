# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# rune tick 36
playsound minecraft:block.beacon.activate master @a ~ ~ ~ 2.8 1.5
playsound minecraft:block.beacon.power_select master @a ~ ~ ~ 2.8 1.5
playsound minecraft:block.respawn_anchor.charge master @a ~ ~ ~ 2.8 1.3
playsound minecraft:entity.evoker.prepare_summon master @a ~ ~ ~ 2.8 1.5
playsound minecraft:block.end_portal_frame.fill master @a ~ ~ ~ 2.8 1.3
playsound minecraft:block.conduit.activate master @a ~ ~ ~ 2.8 1.2
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
execute unless score $fv dke.vrt matches 1 run dpbvfx vfig ra_36 1
execute if score $fv dke.vrt matches 1 run dpbvfx vfig ra_36 0

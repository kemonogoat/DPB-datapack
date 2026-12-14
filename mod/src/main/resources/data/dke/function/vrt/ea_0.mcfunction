# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# eye tick 0
playsound minecraft:entity.warden.sonic_charge master @a ~ ~ ~ 2.1 1.0
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1.4 1.3
playsound minecraft:block.beacon.activate master @a ~ ~ ~ 2.1 0.5
playsound minecraft:entity.illusioner.prepare_mirror master @a ~ ~ ~ 1.4 0.8
playsound minecraft:block.amethyst_block.chime master @a ~ ~ ~ 2.1 0.5
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
execute unless score $fv dke.vrt matches 1 run dpbvfx vfig ea_0 1
execute if score $fv dke.vrt matches 1 run dpbvfx vfig ea_0 0

# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# t=60 (3.0 s exactos): FRAME 4 listo -> dispara el hook #end_magic:eye_ready
execute unless score $act dke.ds matches 1 run playsound minecraft:block.beacon.activate master @a ~ ~ ~ 2.8 2.0
execute if score $act dke.ds matches 1 run playsound minecraft:block.beacon.activate master @a ~ ~ ~ 2.1 2.0
execute if predicate dke:chance40 unless score $act dke.ds matches 1 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1.4 0.6
execute if predicate dke:chance40 if score $act dke.ds matches 1 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1.05 0.6
execute unless score $act dke.ds matches 1 run playsound minecraft:block.end_portal_frame.fill master @a ~ ~ ~ 2.1 0.5
execute if score $act dke.ds matches 1 run playsound minecraft:block.end_portal_frame.fill master @a ~ ~ ~ 1.575 0.5
execute unless score $act dke.ds matches 1 run playsound minecraft:entity.evoker.cast_spell master @a ~ ~ ~ 2.1 0.5
execute if score $act dke.ds matches 1 run playsound minecraft:entity.evoker.cast_spell master @a ~ ~ ~ 1.575 0.5
execute unless score $act dke.ds matches 1 run playsound minecraft:entity.wither.spawn master @a ~ ~ ~ 2.8 0.9
execute if score $act dke.ds matches 1 run playsound minecraft:entity.wither.spawn master @a ~ ~ ~ 2.1 0.9
execute unless score $act dke.ds matches 1 run playsound minecraft:entity.lightning_bolt.thunder master @a ~ ~ ~ 2.8 0.6
execute if score $act dke.ds matches 1 run playsound minecraft:entity.lightning_bolt.thunder master @a ~ ~ ~ 2.1 0.6
execute unless score $act dke.ds matches 1 run playsound minecraft:block.end_portal.spawn master @a ~ ~ ~ 2.1 0.5
execute if score $act dke.ds matches 1 run playsound minecraft:block.end_portal.spawn master @a ~ ~ ~ 1.575 0.5
execute if predicate dke:chance40 unless score $act dke.ds matches 1 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1.4 0.5
execute if predicate dke:chance40 if score $act dke.ds matches 1 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1.05 0.5
function dke:vrt/ea_f4
function dke:vrt/ea_g4
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
dpbvfx vfig ea_60 1

# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# t=60 (3.0 s exactos): FRAME 4 listo -> dispara el hook #end_magic:rune_ready
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 2.8 0.6
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 2.8 0.9
playsound minecraft:entity.dragon_fireball.explode master @a ~ ~ ~ 2.8 0.7
playsound minecraft:entity.lightning_bolt.thunder master @a ~ ~ ~ 2.8 0.5
playsound minecraft:block.beacon.activate master @a ~ ~ ~ 2.8 0.5
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1.4 0.5
playsound minecraft:block.end_portal_frame.fill master @a ~ ~ ~ 2.8 0.5
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 2.8 0.5
playsound minecraft:entity.dragon_fireball.explode master @a ~ ~ ~ 2.8 0.5
playsound minecraft:entity.firework_rocket.large_blast_far master @a ~ ~ ~ 2.8 0.6
playsound minecraft:entity.wither.break_block master @a ~ ~ ~ 2.8 0.6
function dke:sfx/sb3
function dke:vrt/ra_f4
function dke:vrt/ra_g4
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
dpbvfx vfig ra_60 1

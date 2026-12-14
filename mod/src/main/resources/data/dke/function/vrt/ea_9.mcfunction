# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# eye tick 9
playsound minecraft:entity.ender_dragon.flap master @a ~ ~ ~ 1.05 1.8
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
execute unless score $fv dke.vrt matches 1 run dpbvfx vfig ea_9 1
execute if score $fv dke.vrt matches 1 run dpbvfx vfig ea_9 0

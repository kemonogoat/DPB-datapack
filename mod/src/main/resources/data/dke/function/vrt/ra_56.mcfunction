# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# rune tick 56
playsound minecraft:block.beacon.power_select master @a ~ ~ ~ 2.1 1.36
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
execute unless score $fv dke.vrt matches 1 run dpbvfx vfig ra_56 1
execute if score $fv dke.vrt matches 1 run dpbvfx vfig ra_56 0

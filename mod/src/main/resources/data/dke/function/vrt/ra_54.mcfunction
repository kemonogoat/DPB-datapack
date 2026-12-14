# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# rune tick 54
playsound minecraft:block.beacon.power_select master @a ~ ~ ~ 2.8 1.6
playsound minecraft:block.end_portal.spawn master @a ~ ~ ~ 1.4 1.8
playsound minecraft:entity.warden.sonic_charge master @a ~ ~ ~ 2.1 1.4
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
execute unless score $fv dke.vrt matches 1 run dpbvfx vfig ra_54 1
execute if score $fv dke.vrt matches 1 run dpbvfx vfig ra_54 0

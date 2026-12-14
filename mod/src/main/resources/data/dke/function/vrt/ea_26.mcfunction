# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# eye tick 26
playsound minecraft:block.amethyst_block.resonate master @a ~ ~ ~ 2.1 1.0
playsound minecraft:block.amethyst_block.chime master @a ~ ~ ~ 2.1 0.891
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
execute unless score $fv dke.vrt matches 1 run dpbvfx vfig ea_26 1
execute if score $fv dke.vrt matches 1 run dpbvfx vfig ea_26 0

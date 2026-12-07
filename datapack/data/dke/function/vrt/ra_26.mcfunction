# rune tick 26
# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)
execute unless score $fv dke.vrt matches 1 run dpbvfx vfig ra_26 1
execute if score $fv dke.vrt matches 1 run dpbvfx vfig ra_26 0

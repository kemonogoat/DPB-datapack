# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# hook de dke:grid/wave_land (una cuadricula acaba de caer)
execute unless score $hcb dke.hc matches 2 run return 0
# v41: cuadros con flash: golden spear instantanea a quien este dentro al caer
execute as @e[type=minecraft:marker,tag=dke.egf] at @s run function dke:hc/cell_chk
tag @a remove dke.egs
kill @e[type=minecraft:marker,tag=dke.egf]
scoreboard players add $hcl dke.hc 1
# FURIOUS SHOT (en lugar de furious fission) se pide en la 15a caida; empieza en cuanto termine el ataque en curso; empieza en cuanto termine el ataque en curso
execute if score $hcl dke.hc matches 15 run scoreboard players set $hcff dke.hc 1

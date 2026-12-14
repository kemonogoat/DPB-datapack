# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# Ultimate v122: explosion central de FURIOUS DIVE: estallido rojo, anillos y onda expansiva animada roja. Ejecutor: punto de la explosion. Forzar: /function dke:force/furious_dive
function dke:vfx/burst {r:5,c:"[1.0,0.1,0.1]"}
execute positioned ~ ~1 ~ run function dke:vfx/ar_10 {c:"[1.0,0.55,0.1]",s:2.2}
data modify storage dke:dvx fx set value {rc:"[1.0,0.15,0.1]",tc:"[1.0,0.3,0.1]",wc:"[1.0,0.45,0.2]",wt:"[0.8,0.05,0.05]"}
execute positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.dvsw","dke.dvsw_n"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.dvsw_n] dke.dva 0
tag @e[type=minecraft:marker,tag=dke.dvsw_n] remove dke.dvsw_n

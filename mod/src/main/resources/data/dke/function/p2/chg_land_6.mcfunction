# DPB mod 1.0.69: parte de ABYSSAL CHARGES (Prime)
# impacto de una charge de radio 6: marcador de fuego (7 s = 140 ticks), fuego, efecto wither y aliento de dragon
summon minecraft:marker ~ ~ ~ {Tags:["dke.chg.fire","dke.chg.fnew"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.chg.fnew] dke.cgr 6
scoreboard players set @e[type=minecraft:marker,tag=dke.chg.fnew] dke.cgt 0
tag @e[type=minecraft:marker,tag=dke.chg.fnew] remove dke.chg.fnew

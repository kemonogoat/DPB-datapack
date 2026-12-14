# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v136: el taladro formado empieza a caer en diagonal. Ejecutor: global. Forzar: /function dke:force/soul_drill
scoreboard players set $ph dke.sd 2
scoreboard players set $t dke.sd 0
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.wither.shoot hostile @a[distance=..96] ~ ~ ~ 2 0.5

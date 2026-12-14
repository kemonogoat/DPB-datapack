# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v132: sonido de taladro: bloques rompiendose y golpes metalicos al azar. Ejecutor: global. Forzar: /function dke:force/soul_drill
execute store result score $r dke.sd run random value 1..4
execute if score $r dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run playsound minecraft:block.deepslate.break hostile @a[distance=..48] ~ ~ ~ 1.6 0.6
execute if score $r dke.sd matches 2 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run playsound minecraft:block.stone.break hostile @a[distance=..48] ~ ~ ~ 1.6 0.5
execute if score $r dke.sd matches 3 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run playsound minecraft:block.netherite_block.hit hostile @a[distance=..48] ~ ~ ~ 1.6 0.6
execute if score $r dke.sd matches 4 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run playsound minecraft:block.anvil.hit hostile @a[distance=..48] ~ ~ ~ 0.7 0.5
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run playsound minecraft:block.grindstone.use hostile @a[distance=..48] ~ ~ ~ 0.6 0.5

# Ultimate v198: a23: marcador de giro del laser (dke.cpnlr) bajo el dragon / ejecutor: dragon / forzar: /function dke:force/cp/a23
kill @e[type=minecraft:marker,tag=dke.cpnlr]
summon minecraft:marker ~ ~-1 ~ {Tags:["dke.cpn","dke.cpnlr"]}
playsound minecraft:block.bell.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.2
dpbvfx fx charge ~ ~-1 ~ ~ ~ ~ ff13f8 3.5 20
scoreboard players set $lcx dke.f1 0

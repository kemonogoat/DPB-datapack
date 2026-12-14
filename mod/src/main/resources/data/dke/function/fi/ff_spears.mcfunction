# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# ejecutor: dragon. 10 golden spears en puntos al azar dentro del radio (spreadplayers sobre suelo), todas a la vez, 1 solo sonido. Caen 20 ticks despues (todas juntas) y desaparecen al explotar
kill @e[type=minecraft:marker,tag=dke.ffm]
summon minecraft:marker ~ ~ ~ {Tags:["dke.ffm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ffm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ffm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ffm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ffm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ffm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ffm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ffm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ffm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ffm"]}
spreadplayers ~ ~ 4 31 false @e[type=minecraft:marker,tag=dke.ffm]
execute as @e[type=minecraft:marker,tag=dke.ffm] at @s positioned ~ ~3.8 ~ run function dke:gsp/new_q
kill @e[type=minecraft:marker,tag=dke.ffm]
playsound minecraft:entity.elder_guardian.curse hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 1

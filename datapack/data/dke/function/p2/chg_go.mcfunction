# Ultimate v24: ataque regular de Prime: 6 charges de fuego morado (radios 2, 2, 4, 2, 6, 4 y velocidades distintas) en ~2,5 s. Ejecutor: dragon
kill @e[type=minecraft:marker,tag=dke.chg.q]
summon minecraft:marker ~ ~ ~ {Tags:["dke.chg.q"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.chg.q] dke.cgt 0
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8

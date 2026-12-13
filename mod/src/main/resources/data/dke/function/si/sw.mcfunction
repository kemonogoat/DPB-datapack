# Ultimate v184: onda expansiva en el aire tras la explosion (t 341-372) / DPB mod 1.0.2b: la dibuja el mod (/dpbvfx shockwave): 22 anillos concentricos colores del End hasta 680 bloques (los de dentro mas debiles) con 3 ecos, fogonazo de luz en pantalla (1.0.2e) y temblor de camara / ejecutor: servidor (si/run) / forzar: automatico
scoreboard players operation #w dke.si = $t dke.si
scoreboard players remove #w dke.si 341
execute if score #w dke.si matches 0 as @e[type=minecraft:marker,tag=dke.si.x] at @s run playsound minecraft:entity.lightning_bolt.thunder hostile @a ~ ~ ~ 20 0.6 1
execute if score #w dke.si matches 0 as @e[type=minecraft:marker,tag=dke.si.x] at @s run playsound minecraft:entity.warden.sonic_boom hostile @a ~ ~ ~ 20 0.5 1
execute if score #w dke.si matches 0 as @e[type=minecraft:marker,tag=dke.si.x] at @s run dpbvfx shockwave ~ ~ ~ 680 65 110
execute if score #w dke.si matches 0 run dpbvfx shake 0.75 30 fade
execute if score #w dke.si matches 4 as @a[predicate=dke:music_zone] at @s run playsound minecraft:entity.generic.explode hostile @s ~ ~ ~ 1 0.5 1
execute if score #w dke.si matches 18 as @a[predicate=dke:music_zone] at @s run playsound minecraft:entity.generic.explode hostile @s ~ ~ ~ 0.7 0.4 1

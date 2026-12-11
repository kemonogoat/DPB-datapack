# DPB mod 1.0.10: sonidos vanilla de la invocacion, en capas y al compas de cada fase; salen del centro o del huevo, y el volumen (alcance) marca la mezcla con la musica / ejecutor: servidor (si/run, t -28 a 372) / forzar: function dke:force/summon_intro
# Dragones: tierra, cuerpo que crece, rugido con la cabeza completa y vuelo
execute if score $t dke.si matches -28 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run playsound minecraft:block.end_portal.spawn hostile @a ~ ~ ~ 2 0.5
execute if score $t dke.si matches -27 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run playsound minecraft:entity.ender_dragon.ambient hostile @a ~ ~ ~ 3 0.6
execute if score $t dke.si matches -18 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 2.5 0.6
execute if score $t dke.si matches -8 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 3 0.7
execute if score $t dke.si matches 2 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 3 0.8
execute if score $t dke.si matches 13 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run playsound minecraft:entity.ender_dragon.growl hostile @a ~ ~ ~ 6 0.85
execute if score $t dke.si matches 20 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 4 0.9
execute if score $t dke.si matches 27 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 5 1.05
execute if score $t dke.si matches 33 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 5 1.2
execute if score $t dke.si matches 38 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 6 1.4
# Huevo: los dragones se deshacen y se enciende la luz de debajo
execute if score $t dke.si matches 42 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.beacon.activate hostile @a ~ ~ ~ 5 0.7
execute if score $t dke.si matches 43 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 5 0.8
execute if score $t dke.si matches 60 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.beacon.ambient hostile @a ~ ~ ~ 4 0.8
execute if score $t dke.si matches 74 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 4 1.1
execute if score $t dke.si matches 96 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 4 0.9
execute if score $t dke.si matches 118 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.beacon.ambient hostile @a ~ ~ ~ 4 0.9
# Esferas: el tono sube segun se acercan
execute if score $t dke.si matches 178 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.firework_rocket.twinkle hostile @a ~ ~ ~ 4 0.7
execute if score $t dke.si matches 184 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 5 0.7
execute if score $t dke.si matches 190 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 5 0.9
execute if score $t dke.si matches 196 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 5 1.1
execute if score $t dke.si matches 201 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 6 1.3
execute if score $t dke.si matches 206 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 6 1.5
execute if score $t dke.si matches 210 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 6 1.8
execute if score $t dke.si matches 214 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.firework_rocket.twinkle hostile @a ~ ~ ~ 6 1.3
# Alas: capa tensa que sube y silencio corto antes del climax (269-275)
execute if score $t dke.si matches 230 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.respawn_anchor.charge hostile @a ~ ~ ~ 5 0.6
execute if score $t dke.si matches 231 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 2.5 1.3
execute if score $t dke.si matches 240 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.respawn_anchor.charge hostile @a ~ ~ ~ 5 0.75
execute if score $t dke.si matches 246 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 3 1.1
execute if score $t dke.si matches 250 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.respawn_anchor.charge hostile @a ~ ~ ~ 6 0.95
execute if score $t dke.si matches 259 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.respawn_anchor.charge hostile @a ~ ~ ~ 6 1.2
execute if score $t dke.si matches 262 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 4 0.9
execute if score $t dke.si matches 267 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.respawn_anchor.charge hostile @a ~ ~ ~ 7 1.5
# Climax de las alas
execute if score $t dke.si matches 276 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.firework_rocket.large_blast hostile @a ~ ~ ~ 10 0.7
execute if score $t dke.si matches 276 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.lightning_bolt.thunder hostile @a ~ ~ ~ 6 0.5
execute if score $t dke.si matches 276 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 8 0.5
execute if score $t dke.si matches 277 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.player.levelup hostile @a ~ ~ ~ 5 1.4
execute if score $t dke.si matches 282 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.firework_rocket.twinkle hostile @a ~ ~ ~ 6 0.9
execute if score $t dke.si matches 296 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:block.beacon.ambient hostile @a ~ ~ ~ 5 1.2
# Gran aletazo (t327) y los dos golpes de la subida
execute if score $t dke.si matches 327 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 10 0.5
execute if score $t dke.si matches 327 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.wind_charge.wind_burst hostile @a ~ ~ ~ 10 0.6
execute if score $t dke.si matches 328 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.breeze.slide hostile @a ~ ~ ~ 8 0.7
execute if score $t dke.si matches 334 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 10 0.7
execute if score $t dke.si matches 334 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.wind_charge.wind_burst hostile @a ~ ~ ~ 8 0.8
execute if score $t dke.si matches 338 as @e[type=minecraft:block_display,tag=dke.si.e,limit=1] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 10 0.95
# Techo de cristal: golpe y grietas que corren (341-353), rotura (356) y cola; los trozos que caen suenan desde el mod
execute if score $t dke.si matches 342 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.glass.break hostile @s ~ ~12 ~ 0.9 0.5
execute if score $t dke.si matches 345 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.amethyst_cluster.break hostile @s ~6 ~12 ~ 0.8 0.6
execute if score $t dke.si matches 348 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.glass.break hostile @s ~-6 ~12 ~4 0.6 0.8
execute if score $t dke.si matches 351 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.amethyst_cluster.break hostile @s ~ ~12 ~-6 0.8 0.8
execute if score $t dke.si matches 353 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.glass.break hostile @s ~5 ~12 ~5 0.7 1
execute if score $t dke.si matches 356 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.glass.break hostile @s ~ ~8 ~ 1 0.5
execute if score $t dke.si matches 356 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.glass.break hostile @s ~4 ~8 ~ 1 0.7
execute if score $t dke.si matches 356 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.amethyst_cluster.break hostile @s ~-4 ~8 ~ 1 0.5
execute if score $t dke.si matches 358 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.glass.break hostile @s ~ ~10 ~5 1 0.9
execute if score $t dke.si matches 361 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.glass.break hostile @s ~-5 ~10 ~ 0.8 1.2
execute if score $t dke.si matches 364 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.amethyst_block.chime hostile @s ~ ~10 ~ 1 0.6
execute if score $t dke.si matches 367 as @a[predicate=dke:music_zone] at @s run playsound minecraft:block.glass.break hostile @s ~ ~12 ~-5 0.5 1.5

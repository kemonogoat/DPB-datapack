# ejecutor: cada ghast de GHASTMINE (siempre, aunque el ataque ya haya terminado). dke.gm = ticks de vida
scoreboard players add @s dke.gm 1
execute if score @s dke.gm matches 1..299 if predicate true_ending:chance/10_percent run particle minecraft:dust{color:[1.0,0.075,0.973],scale:1} ~ ~1.5 ~ 1.2 1.2 1.2 0 2 force @a[distance=..96]
# a los 15 s (300): inmortal (y sigue asi hasta que termina el laser), aviso de laser
execute if score @s dke.gm matches 300 run data modify entity @s Invulnerable set value 1b
execute if score @s dke.gm matches 300 run tag @s add dke.gm.im
execute if score @s dke.gm matches 300..339 run particle minecraft:end_rod ~ ~1.5 ~ 1.5 1.5 1.5 0.05 3 force @a[distance=..96]
execute if score @s dke.gm matches 300..339 run particle minecraft:dust{color:[1.0,0.075,0.973],scale:2} ~ ~1.5 ~ 1.5 1.5 1.5 0 6 force @a[distance=..96]
# apunta al jugador mas cercano
execute if score @s dke.gm matches 300..340 if entity @p[gamemode=!spectator,predicate=dke:dragon_lair] facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair] eyes run tp @s ~ ~ ~ ~ ~
# 340..663: UN solo laser en ESPIRAL del dragon TE (true_ending:boss/phase_laser, bosstime 2251..2574 = k 0..323): empieza apuntando hacia abajo, gira en yaw 4.5/9/4.5/2.25/1.125 por tick y sube el pitch -1/-0.43/-0.25 por tick
# v252: sonidos del dragon TE al disparar su laser (true_ending:boss/phase_laser, enderman.stare), ademas de los custom
execute if score @s dke.gm matches 340 run playsound minecraft:entity.enderman.stare hostile @a[distance=..256] ~ ~ ~ 3.36 1.5
execute if score @s dke.gm matches 340 run playsound minecraft:entity.enderman.stare hostile @a[distance=..256] ~ ~ ~ 3.36 1.2
execute if score @s dke.gm matches 360 run playsound minecraft:entity.enderman.stare hostile @a[distance=..256] ~ ~ ~ 3.36 1
# v252: sonidos del dragon TE al disparar su laser (true_ending:boss/phase_laser, enderman.stare), ademas de los custom
execute if score @s dke.gm matches 340 run playsound minecraft:entity.enderman.stare hostile @a[distance=..256] ~ ~ ~ 3.36 1.5
execute if score @s dke.gm matches 340 run playsound minecraft:entity.enderman.stare hostile @a[distance=..256] ~ ~ ~ 3.36 1.2
execute if score @s dke.gm matches 360 run playsound minecraft:entity.enderman.stare hostile @a[distance=..256] ~ ~ ~ 3.36 1
execute if score @s dke.gm matches 340 run function dke:gm/start_spiral
execute if score @s dke.gm matches 340..663 run function dke:gm/emit
execute if score @s dke.gm matches 370..389 at @s run tp @s ~ ~ ~ ~4.5 ~
execute if score @s dke.gm matches 390..549 at @s run tp @s ~ ~ ~ ~9 ~
execute if score @s dke.gm matches 550..609 at @s run tp @s ~ ~ ~ ~4.5 ~
execute if score @s dke.gm matches 610..639 at @s run tp @s ~ ~ ~ ~2.25 ~
execute if score @s dke.gm matches 640..649 at @s run tp @s ~ ~ ~ ~1.125 ~
execute if score @s dke.gm matches 400..409 at @s run tp @s ~ ~ ~ ~ ~-1
execute if score @s dke.gm matches 410..469 at @s run tp @s ~ ~ ~ ~ ~-0.43
execute if score @s dke.gm matches 470..569 at @s run tp @s ~ ~ ~ ~ ~-0.25
# v203: sonidos propios (3 pares carga/explosion segun el orden de aparicion dke.gmi). La carga empieza 93-94 ticks antes del laser (tick 247/246/247, el ghast aun es mortal); si el ghast muere antes de 340 se corta la carga y no suena explosion (gm/watch)
execute if score @s dke.gmi matches 1 if score @s dke.gm matches 247 run function dke:gm/ch1
execute if score @s dke.gmi matches 2 if score @s dke.gm matches 246 run function dke:gm/ch2
execute if score @s dke.gmi matches 3 if score @s dke.gm matches 247 run function dke:gm/ch3
execute if score @s dke.gmi matches 1..3 if score @s dke.gm matches 340 run function dke:gm/ex
# 665: muere
# Ultimate v119: aura que late y zona de peligro. Forzar: /function dke:force/ghastmine
function dke:gm/fx
execute if score @s dke.gm matches 665.. run function dke:gm/die

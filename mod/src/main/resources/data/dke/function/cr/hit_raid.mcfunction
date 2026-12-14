# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: jugador alcanzado por una amatista del dragon (la primera). Crea el shulker, borra las demas amatistas del dragon y termina el ataque del dragon.
scoreboard players set $hit dke.cr 1
scoreboard players set $crhit dke.cr 1
execute if score $st dke.cb matches 1.. run return 0
execute unless score @s dke.pid matches 0.. run function dke:cr/idnew
# v272: variante (50 % fuego = BLAZE, 50 % hielo = BREEZE; 2 = sonido, ya no sale por azar). Se tira antes para invocar la entidad correspondiente
function dke:cr/pick
execute if score $pend dke.cb matches 1 run return run function dke:cb/hb_start
# comando de prueba: $cvf 0..6 fuerza la variante
execute if score $cvf dke.cr matches 0..10 run scoreboard players operation $cvr dke.cr = $cvf dke.cr
scoreboard players reset $cvf dke.cr
execute if score $cvr dke.cr matches 0 run summon minecraft:blaze ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cr.nsh"]}
execute if score $cvr dke.cr matches 1 run summon minecraft:breeze ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cr.nsh"]}
execute if score $cvr dke.cr matches 3 run summon minecraft:blaze ~ ~ ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cr.nsh"]}
execute if score $cvr dke.cr matches 5 run summon minecraft:breeze ~ ~ ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cr.nsh"]}
execute if score $cvr dke.cr matches 6 run summon minecraft:blaze ~ ~ ~ {NoAI:1b,NoGravity:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cr.nsh"]}
execute if score $cvr dke.cr matches 8 run summon minecraft:breeze ~ ~ ~ {NoAI:1b,NoGravity:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cr.nsh"]}
execute if score $cvr dke.cr matches 9 run summon minecraft:breeze ~ ~ ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cr.nsh"]}
execute if score $cvr dke.cr matches 10 run summon minecraft:blaze ~ ~ ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cr.nsh"]}
execute if score $cvr dke.cr matches 4 run summon minecraft:breeze ~ ~ ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cr.nsh"]}
execute if score $cvr dke.cr matches 7 run function dke:cr/ls_spawn
execute if score $cvr dke.cr matches 8 run function dke:cr/far_place
execute if score $cvr dke.cr matches 10 run function dke:cr/far_place
# v58: el resto de variantes nacen a 2 bloques sobre el suelo
execute unless score $cvr dke.cr matches 7..8 unless score $cvr dke.cr matches 10 as @e[tag=dke.cr.nsh] at @s positioned over motion_blocking_no_leaves run tp @s ~ ~2 ~
scoreboard players operation @e[tag=dke.cr.nsh] dke.crp = @s dke.pid
scoreboard players set @e[tag=dke.cr.nsh] dke.crt 0
scoreboard players set @e[tag=dke.cr.nsh] dke.crs 0
scoreboard players set @e[tag=dke.cr.nsh] dke.crw 0
scoreboard players set @e[tag=dke.cr.nsh] dke.crn 0
# variante: 50 % fuego (0, glow amarillo) / 50 % hielo (1, glow azul claro); siempre aparece uno. El shulker de sonido (2) sigue definido pero ya no sale por azar
scoreboard players operation @e[tag=dke.cr.nsh] dke.crv = $cvr dke.cr
scoreboard players set @e[tag=dke.cr.nsh] dke.crhit 0
team join dke_cr_fire @e[tag=dke.cr.nsh,scores={dke.crv=0}]
team join dke_cr_ice @e[tag=dke.cr.nsh,scores={dke.crv=1}]
team join dke_cr_blast @e[tag=dke.cr.nsh,scores={dke.crv=3}]
team join dke_cr_sonic @e[tag=dke.cr.nsh,scores={dke.crv=4}]
team join dke_cr_bguard @e[tag=dke.cr.nsh,scores={dke.crv=5}]
team join dke_cr_bfang @e[tag=dke.cr.nsh,scores={dke.crv=6}]
team join dke_cr_life @e[tag=dke.cr.nsh,scores={dke.crv=7}]
team join dke_cr_necro @e[tag=dke.cr.nsh,scores={dke.crv=8}]
team join dke_cr_spark @e[tag=dke.cr.nsh,scores={dke.crv=9}]
team join dke_cr_mine @e[tag=dke.cr.nsh,scores={dke.crv=10}]
team join dke_cr_sound @e[tag=dke.cr.nsh,scores={dke.crv=2}]
data modify entity @e[tag=dke.cr.nsh,scores={dke.crv=2},limit=1] Invulnerable set value 0b
# DPB mod 1.0.19: nombre flotante "V<variante> <NOMBRE>" encima de cada mob de la raid (numeracion de dke.crv) / ejecutor: cristal golpeado / forzar: /function dke:force/crystal_raid_mob_v {v:N}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=0},limit=1] {CustomName:'{"text":"V0 FIRE BLAZE","color":"gold","bold":true}',CustomNameVisible:1b}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=1},limit=1] {CustomName:'{"text":"V1 ICE BREEZE","color":"aqua","bold":true}',CustomNameVisible:1b}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=2},limit=1] {CustomName:'{"text":"V2 SOUND SHULKER","color":"dark_aqua","bold":true}',CustomNameVisible:1b}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=3},limit=1] {CustomName:'{"text":"V3 BLAST","color":"gold","bold":true}',CustomNameVisible:1b}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=4},limit=1] {CustomName:'{"text":"V4 SONIC","color":"aqua","bold":true}',CustomNameVisible:1b}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=5},limit=1] {CustomName:'{"text":"V5 BREEZE GUARDIAN","color":"white","bold":true}',CustomNameVisible:1b}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=6},limit=1] {CustomName:'{"text":"V6 BLAZE FANG","color":"red","bold":true}',CustomNameVisible:1b}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=7},limit=1] {CustomName:'{"text":"V7 LIFE STEAL","color":"dark_red","bold":true}',CustomNameVisible:1b}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=8},limit=1] {CustomName:'{"text":"V8 NECROBREEZE","color":"dark_purple","bold":true}',CustomNameVisible:1b}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=9},limit=1] {CustomName:'{"text":"V9 SPARK BREEZE","color":"dark_gray","bold":true}',CustomNameVisible:1b}
data merge entity @e[tag=dke.cr.nsh,scores={dke.crv=10},limit=1] {CustomName:'{"text":"V10 MINES BLAZE","color":"light_purple","bold":true}',CustomNameVisible:1b}
tag @e[tag=dke.cr.nsh] remove dke.cr.nsh
kill @e[type=minecraft:item_display,tag=dke.cr.s,scores={dke.crk=0}]

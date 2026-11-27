# v116: una bala quieta (sin objetivo = sin homing, sin gravedad) que espera $sbd ticks antes de salir recta. Queda con la etiqueta dke.sbn hasta que el que llama la quita.
summon minecraft:shulker_bullet ~ ~ ~ {NoGravity:1b,Invulnerable:1b,Steps:0,Motion:[0.0d,0.0d,0.0d],Tags:["dke.bullet","dke.entity","dke.requires_dragon","dke.sb","dke.sbn","dke.sbnew"]}
scoreboard players operation @e[type=minecraft:shulker_bullet,tag=dke.sbnew] dke.sbd = $sbd dke.compat
scoreboard players set @e[type=minecraft:shulker_bullet,tag=dke.sbnew] dke.sbl 0
tag @e[type=minecraft:shulker_bullet,tag=dke.sbnew] remove dke.sbnew

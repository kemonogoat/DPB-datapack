# Ultimate v213: efectos de carga estilo spin dash (edh/c_fx: brillo multicolor, particulas hacia la rueda, polvo detras) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v212: apunta tambien a jugadores en creativo (el dano sigue sin afectarles) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: carga (96 ticks, lo que dura el sonido): gira cada vez mas rapido; los 2 primeros segundos mira al jugador mas cercano, lo marca y dibuja la ruta en rojo; despues la ruta queda fija (morada) y espera; al acabar sale (spindash shot, estado 4) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
scoreboard players operation $v dke.edh = @s dke.edht
scoreboard players operation $v dke.edh /= #12 dke.edh
particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~-1 ~ 0.6 0.3 0.6 0.1 2 force @a[distance=..96]
execute if score @s dke.edht matches ..40 facing entity @p[gamemode=!spectator] feet run tp @s ~ ~ ~ ~ 0
execute if score @s dke.edht matches ..40 at @p[gamemode=!spectator] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:1.5} ~ ~2.5 ~ 0.3 0.05 0.3 0 3 force @a[distance=..96]
scoreboard players operation $m dke.edh = @s dke.edht
scoreboard players operation $m dke.edh %= #3 dke.edh
execute if score @s dke.edht matches ..40 if score $m dke.edh matches 0 run scoreboard players set $rc dke.edh 1
execute if score @s dke.edht matches 41.. if score $m dke.edh matches 0 run scoreboard players set $rc dke.edh 2
execute if score $m dke.edh matches 0 at @s rotated as @s run function dke:edh/rt_go
execute if score @s dke.edht matches 40 run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..64] ~ ~ ~ 1.5 1.6
function dke:edh/c_fx
execute if score @s dke.edht matches 96.. run function dke:edh/w_shot

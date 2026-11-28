# ejecutor: mina de Chimera (dke.cb.mn). Se arma a los 40 ticks, vive 15 s; si un jugador la toca explotan todas las de su grupo (dke.cbg). Ignora al dragon (explosion simulada, solo jugadores)
scoreboard players add @s dke.lst 1
execute if score @s dke.lst matches 300.. run return run function dke:cr/mn_gone
execute if score @s dke.lst matches 40 run function dke:cr/mn_arm
execute if score @s dke.lst matches 40.. positioned ~-1.1 ~-0.3 ~-1.1 if entity @a[gamemode=!spectator,dx=2.2,dy=2.5,dz=2.2,limit=1] run function dke:cb/mn_trig

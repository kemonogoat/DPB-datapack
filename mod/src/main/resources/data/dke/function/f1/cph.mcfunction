# Ultimate v88: golpe de los ataques nuevos de Chaos Prison / torres de Prime. Ejecutor: jugador. $(d) = dano (magia: ignora armadura). Enfriamiento de 1 s por jugador (dke.f1cd) para que un ataque no golpee cada tick
execute if score @s dke.f1cd matches 1.. run return 0
scoreboard players set @s dke.f1cd 20
$execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run return run damage @s $(d) minecraft:magic by @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1]
$damage @s $(d) minecraft:magic

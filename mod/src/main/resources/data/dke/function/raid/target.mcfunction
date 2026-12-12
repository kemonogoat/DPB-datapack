# v332: reparte los mobs de la raid entre los jugadores (supervivencia/aventura en la isla): mob n -> jugador (n mod nº de jugadores). Con 1 jugador, todos a el. Se "fija" haciendo 0,01 de dano generico (sin empuje) del jugador al mob: el mob lo toma como atacante (HurtByTargetGoal) sin importar distancia (follow_range 128) ni linea de vision.
scoreboard players set $tgc dke.raid 200
execute store result score $np dke.raid if entity @a[predicate=dke:dragon_lair,gamemode=!creative,gamemode=!spectator]
execute unless score $np dke.raid matches 1.. run return 0
scoreboard players set $i dke.raid 0
execute as @a[predicate=dke:dragon_lair,gamemode=!creative,gamemode=!spectator] run function dke:raid/tg_num
scoreboard players set $j dke.raid 0
execute as @e[tag=dke.raider] run function dke:raid/tg_mob
execute as @a[predicate=dke:dragon_lair,gamemode=!creative,gamemode=!spectator] run function dke:raid/tg_pl

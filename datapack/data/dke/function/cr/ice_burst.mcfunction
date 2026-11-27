# Ejecutor: shulker de hielo. Empieza una rafaga de 3 balas (una cada 6 ticks = 0,3 s) hacia la ultima marca; la vara sigue en mano hasta la 3.a
scoreboard players add @s dke.crn 1
scoreboard players set @s dke.crs 7
scoreboard players set @s dke.crw 0
function dke:cr/ice_bullet

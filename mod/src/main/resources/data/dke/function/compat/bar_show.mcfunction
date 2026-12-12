# ejecutor: dragon. Color/estilo de la barra segun la fase (cada segundo)
execute if score @s dke.phase matches 0 run bossbar set dke:phase color white
execute if score @s dke.phase matches 0 run bossbar set dke:phase style progress
execute if score @s dke.phase matches 1 run bossbar set dke:phase color blue
execute if score @s dke.phase matches 1 run bossbar set dke:phase style notched_6
execute if score @s dke.phase matches 3 run bossbar set dke:phase color purple
execute if score @s dke.phase matches 3 run bossbar set dke:phase style notched_12
execute if score @s dke.phase matches 4 run bossbar set dke:phase color red
execute if score @s dke.phase matches 4 run bossbar set dke:phase style notched_20

# Ultimate v172: cuenta de la curacion del sonic boom; al acabar se quita la regeneracion / ejecutor: jugador con dke.sbh > 0 / forzar: no
scoreboard players remove @s dke.sbh 1
execute if score @s dke.sbh matches ..0 run effect clear @s minecraft:regeneration

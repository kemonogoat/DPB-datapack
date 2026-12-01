# Ultimate v172: SONIC BOOM del warden de la raid al 50 %: tras el golpe se devuelve la mitad del dano recibido en ese tick (dke.dmt en decimas / 20 = vida a curar) con regeneracion VI (1 de vida por tick) durante esos ticks (bw_heal) / ejecutor: jugador golpeado (advancement dke:raid_sboom) / forzar: no
advancement revoke @s only dke:raid_sboom
scoreboard players operation @s dke.sbh = @s dke.dmt
scoreboard players operation @s dke.sbh /= #20 dke.raid
execute unless score @s dke.sbh matches 1.. run return 0
scoreboard players add @s dke.sbh 1
effect give @s minecraft:regeneration 2 5 true

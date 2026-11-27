# ejecutor: jugador alcanzado por un fragmento sonoro, en su posicion. Sin daño directo: acumula; 3 impactos => 10 de daño que ignora armadura + nausea 15 s
particle minecraft:sonic_boom ~ ~1 ~ 0 0 0 0 1 force
scoreboard players add @s dke.csn 1
scoreboard players set @s dke.cst 40
execute unless score @s dke.csl = $hu dke.cr run function dke:cr/sn_snd
execute if score @s dke.csn matches 3.. run function dke:cr/sn_dmg

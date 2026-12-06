# Ultimate v221: destello cian del mod; ejecutor: jugador / forzar: Crystal Raid o Chimera
# ejecutor: jugador alcanzado por un fragmento sonoro, en su posicion. Sin daño directo: acumula; 3 impactos => 10 de daño que ignora armadura + nausea 15 s
function dke:dv/c {c:"flash ~ ~1 ~ 4ff0e0 2.2 6"}
function dke:dv/c {c:"sparks ~ ~1 ~ 4ff0e0 8 0.3 10"}
scoreboard players add @s dke.csn 1
scoreboard players set @s dke.cst 40
execute unless score @s dke.csl = $hu dke.cr run function dke:cr/sn_snd
execute if score @s dke.csn matches 3.. run function dke:cr/sn_dmg

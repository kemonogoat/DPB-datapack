execute if score $a dke.f1 matches 1.. run return run function dke:f1/atk_tick
execute if score $hr dke.f1 matches 1.. run return run function dke:f1/rest_tick
execute unless score @s trueEnding_bosstime matches 219 run return 0
# Ultimate v117: MODO TEST: Chaos Prison no elige ataque (los forzados siguen). Activar: /function dke:test/on (o test/toggle), quitar: /function dke:test/off
execute if score $test dke.compat matches 1 run return 0
execute if score $c dke.f1 matches 1.. run scoreboard players remove $c dke.f1 1
execute if score $c dke.f1 matches 1.. run return 0
# v61: orden ALEATORIO (bolsa): cada ataque 1..13 sale una vez por vuelta, sin repetir el ultimo; a11 (id 11) y a13 (id 13) solo con torres libres y cristales activos
function dke:f1/pick
scoreboard players operation $a dke.f1 = $i dke.f1
scoreboard players set $t dke.f1 0
execute if score $a dke.f1 matches 11 run scoreboard players set $big dke.f1 1
execute if score $a dke.f1 matches 13 run scoreboard players set $big dke.f1 1

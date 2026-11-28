# Ultimate v139: PRUEBA QTE: una espada de diamante cae 4 bloques delante del jugador, se clava en el suelo y con clic derecho empieza un QTE de pulsar E (12 veces en 3 s) para sacarla. Ejecutor: jugador. Forzar: /function dke:qte/test_sword
scoreboard objectives add dke.qs dummy
scoreboard objectives add dke.qscd dummy
scoreboard objectives add dke.qss dummy
scoreboard objectives add dke.qst dummy
function dke:qte/clear
function dke:qte/setup {id:"dke_sword"}
execute positioned ^ ^ ^4 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.qs","dke.qs.g","dke.qs.n"]}
execute as @e[type=minecraft:marker,tag=dke.qs.n,limit=1] at @s run function dke:qte/sword_spawn

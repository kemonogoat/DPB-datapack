# Ultimate v140: empieza la cadena de QTE de la espada (parte A: pulsar E). Respaldo de 6 s por si el mod no responde. Antes v139: un solo QTE de 3 s. Ejecutor: jugador. Forzar: clic derecho en la espada de /function dke:qte/test_sword
tag @s add dke.qs.p
scoreboard players set @s dke.qscd 120
scoreboard players set @s dke.qss 0
scoreboard players set @s dke.qst 0
playsound minecraft:item.armor.equip_chain player @s ~ ~ ~ 1 0.6
function dke:qte/play {id:"dke_sword_a"}

# Ultimate v139: empieza el QTE de la espada (6 s de respaldo por si el mod no responde). Ejecutor: jugador. Forzar: clic derecho en la espada de /function dke:qte/test_sword
tag @s add dke.qs.p
scoreboard players set @s dke.qscd 120
playsound minecraft:item.armor.equip_chain player @s ~ ~ ~ 1 0.6
function dke:qte/play {id:"dke_sword"}

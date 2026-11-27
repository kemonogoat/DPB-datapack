# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# v113: laser de torre/cristal (rayo + explosion instantanea, sin aviso esquivable) DESACTIVADO en fase 2. Reactivar: /scoreboard players set $lsrx dke.compat 1
function dke:fx/cp/laser
execute unless score $lsrx dke.compat matches 1 run return 0
tag @s add dke.charging
scoreboard players reset @s dke.time
execute as @a[predicate=dke:dragon_lair,gamemode=!creative,gamemode=!spectator] at @s run playsound block.end_portal_frame.fill block @s ~ ~ ~ 0.7 1.6
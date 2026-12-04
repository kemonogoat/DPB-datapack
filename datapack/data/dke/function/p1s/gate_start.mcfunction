# Ultimate v171: inicio con el ojo de ender en vez del shulker / ejecutor: servidor (p1s/begin) / forzar: function dke:p1s/gate_start
# v301: al inicio de la pelea (p1s/begin) un shulker con glow en medio de la isla. Mientras $p1w = 1 NO se activa Set of Fools (ni ataques de torre ni raid ni etapas): hay que dispararle (proyectil) para recibir un golpe -> gate_hit
scoreboard players set $p1w dke.compat 1
kill @e[tag=dke.gsh]
function dke:p1s/gate_spawn
tellraw @a[predicate=dke:dragon_lair] {"text":"Golpea o dispara al ojo de ender del centro de la isla para comenzar la pelea.","color":"light_purple"}

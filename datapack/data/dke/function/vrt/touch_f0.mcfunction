# v292: contador propio por figura (antes $n se reiniciaba una sola vez y el primer rayo gastaba los 80 pasos: los extra no tenian hitbox ni lineas)
scoreboard players set $n dke.vrt 0
function dke:vrt/touch_f

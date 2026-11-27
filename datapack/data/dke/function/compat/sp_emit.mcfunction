# Ultimate v56 (sobre v34): INVOCACION. qt 1549: salen 10 beacons simetricos (anillo cada 36 grados) y son los primeros en llegar; desde 1719 (1,5 s antes que en v34) llega el chorro cada vez mas rapido. Antes: qt 1549..1975. Beacons que vienen desde fuera de la isla hacia dentro y se acumulan en un pilar central; torbellino de particulas; ojos de ender (ultimos 5 s); pulsos de vision nocturna.
execute if score $qt dke.compat matches 1549 in minecraft:the_end positioned 0 0 0 positioned over motion_blocking run function dke:compat/sp_init
execute if score $qt dke.compat matches 1549 as @e[type=minecraft:marker,tag=dke.sp.e,limit=1] at @s run function dke:compat/sp_ring
# v56: el chorro empieza 1,5 s antes (1719 en vez de 1749) para sincronizar con la musica
execute if score $qt dke.compat matches 1719..1975 as @e[type=minecraft:marker,tag=dke.sp.e,limit=1] at @s run function dke:compat/sp_step
execute if score $qt dke.compat matches 1749..1975 as @e[type=minecraft:marker,tag=dke.sp.pv,limit=1] at @s run function dke:compat/sp_vortex
execute if score $qt dke.compat matches 1876 as @e[type=minecraft:marker,tag=dke.sp.pv,limit=1] at @s run function dke:compat/sp_eye_spawn
execute if score $qt dke.compat matches 1876..1975 as @e[type=minecraft:marker,tag=dke.sp.pv,limit=1] at @s run function dke:compat/sp_eye_tick
function dke:compat/sp_nv

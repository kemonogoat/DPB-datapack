# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v204: guarda donde esta el jugador mas cercano al taladro (suelo, marcador dke.fdr.rt) y empieza la espera de 3 s antes del salto ($jw 60) / ejecutor: global / forzar: /function dke:force/furious_drill
kill @e[type=minecraft:marker,tag=dke.fdr.rt]
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] at @p[gamemode=!spectator,distance=..96] positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.fdr.rt"]}
execute at @e[type=minecraft:marker,tag=dke.fdr.rt,limit=1] run dpbvfx puff glow ~ ~0.2 ~ 1 0 1 0 30 2.0 [1.0,0.15,0.3]
scoreboard players set $jw dke.sd 60

scoreboard players add $f dke.ds 1
scoreboard players add $pf dke.ds 1
# v202: cada recorrido (zig-zag o espiral) dura 7 s (140 ticks); si no ha terminado se corta
execute if score $pf dke.ds matches 140.. run return run function dke:ds/round_end
execute if score $f dke.ds matches 20 run function dke:ds/clear_warn
execute if score $act dke.vrt matches 0 as @e[type=minecraft:ender_dragon,tag=dke.ds.mark,limit=1] at @s run function dke:ds/vsel
execute if score $kind dke.ds matches 1 run function dke:ds/spiral_tick
execute as @e[type=minecraft:marker,tag=dke.ds.hd,tag=!dke.ds.done,tag=!dke.ds.spi] at @s run function dke:ds/hstep
# haz del dragon a cada cabeza. DPB mod 1.0.6: lasers del mod (rojo casi rosa intenso / negro, con brillo rojo y ultravioleta,
# helice de pixeles y chispas en el impacto) en vez del raycast de particulas (bm_a/bm_b/bm_sp borrados). Forzar: /function dke:force/deathstrike
execute at @n[type=minecraft:marker,tag=dke.ds.top] positioned ~ ~-1 ~ as @n[type=minecraft:marker,tag=dke.ds.ha,tag=!dke.ds.done] run dpbvfx dslineto ~ ~ ~ @s redlaser 0.6 3
execute at @n[type=minecraft:marker,tag=dke.ds.top] positioned ~ ~-1 ~ as @n[type=minecraft:marker,tag=dke.ds.hb,tag=!dke.ds.done] run dpbvfx dslineto ~ ~ ~ @s blacklaser 0.7 3
# DPB mod 1.0.8: sonido fuerte del laser en cada cabeza (cada 2 ticks)
execute if score $m dke.ds matches 0 as @e[type=minecraft:marker,tag=dke.ds.hd,tag=!dke.ds.done] at @s run function dke:ds/lz_sfx
# 5: los 2 lasers en el centro a la vez (cooldown $mt)
execute if score $mt dke.ds matches 1.. run scoreboard players remove $mt dke.ds 1
execute if score $mt dke.ds matches 0 at @n[type=minecraft:marker,tag=dke.ds.top] positioned -3 -64 -3 if entity @e[type=minecraft:marker,tag=dke.ds.ha,tag=!dke.ds.done,dx=5,dy=400,dz=5,limit=1] if entity @e[type=minecraft:marker,tag=dke.ds.hb,tag=!dke.ds.done,dx=5,dy=400,dz=5,limit=1] run function dke:ds/meet
execute unless entity @e[type=minecraft:marker,tag=dke.ds.hd,tag=!dke.ds.done,limit=1] run function dke:ds/round_end

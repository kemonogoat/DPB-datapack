# DPB mod 1.0.69: parte de REAPER (Prime)
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# cada tick mientras $rp>=1 (desde p2/sched). rp 1..20: marca (1 s, lock de posicion en 14); 20..25: laser (sin dano) con comprobacion de impacto; tras un impacto, 5 tajos cada 8 ticks.
scoreboard players add $rp dke.sq 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.rpr.mark,limit=1] run return run function dke:rpr/end
execute unless entity @a[tag=dke.rpr.t,gamemode=!spectator,limit=1] run return run function dke:rpr/end
execute if score $rp dke.sq matches 2..40 if score 2tick trueEnding_clock matches 1 as @a[tag=dke.rpr.t] at @s run function dke:rpr/mark
execute if score $rp dke.sq matches 20 as @a[tag=dke.rpr.t,limit=1] at @s run summon minecraft:marker ~ ~1 ~ {Tags:["dke.rpr.lk"]}
# v193: 1 s (20 ticks) entre el bloqueo de posicion (20) y el disparo (40): linea de aviso fina desde el dragon + aro en el punto bloqueado, para poder esquivar
execute if score $rp dke.sq matches 21..39 if score 2tick trueEnding_clock matches 1 as @e[type=minecraft:ender_dragon,tag=dke.rpr.mark,limit=1] at @s positioned ~ ~1 ~ facing entity @n[type=minecraft:marker,tag=dke.rpr.lk] feet run function dke:rpr/warn_go
execute if score $rp dke.sq matches 21..39 if score 2tick trueEnding_clock matches 1 as @e[type=minecraft:marker,tag=dke.rpr.lk] at @s run dpbvfx shape glow 2 0 [1.0,0.0,0.0] 0,-0.9,0,0.7,0.05,0.7,0,10
execute if score $rp dke.sq matches 40 as @e[type=minecraft:ender_dragon,tag=dke.rpr.mark,limit=1] at @s positioned ~ ~1 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.rpr.o"]}
execute if score $rp dke.sq matches 40 as @e[type=minecraft:marker,tag=dke.rpr.o,limit=1] at @s facing entity @n[type=minecraft:marker,tag=dke.rpr.lk] feet run tp @s ~ ~ ~ ~ ~
execute if score $rp dke.sq matches 40 run function dke:sfx/sb1
# Ultimate v115: marca (guadana, anillo, latidos), carga y sonidos del rayo. Ejecutor: global. Forzar: /function dke:force/reaper
execute if score $rp dke.sq matches 2..40 as @a[tag=dke.rpr.t] at @s run function dke:rpr/mark_fx
execute if score $rp dke.sq matches 2 as @a[tag=dke.rpr.t] at @s run playsound dke:fx.rpr.mark hostile @a[distance=..48] ~ ~ ~ 2.5 1
execute if score $rp dke.sq matches 14 as @a[tag=dke.rpr.t] at @s run playsound dke:fx.rpr.mark hostile @a[distance=..48] ~ ~ ~ 2.5 1
execute if score $rp dke.sq matches 23 as @a[tag=dke.rpr.t] at @s run playsound dke:fx.rpr.mark hostile @a[distance=..48] ~ ~ ~ 2.5 1
execute if score $rp dke.sq matches 30 as @a[tag=dke.rpr.t] at @s run playsound dke:fx.rpr.mark hostile @a[distance=..48] ~ ~ ~ 2.5 1
execute if score $rp dke.sq matches 35 as @a[tag=dke.rpr.t] at @s run playsound dke:fx.rpr.mark hostile @a[distance=..48] ~ ~ ~ 2.5 1
execute if score $rp dke.sq matches 38 as @a[tag=dke.rpr.t] at @s run playsound dke:fx.rpr.mark hostile @a[distance=..48] ~ ~ ~ 2.5 1
execute if score $rp dke.sq matches 28 as @e[type=minecraft:ender_dragon,tag=dke.rpr.mark,limit=1] at @s run playsound dke:fx.rpr.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
execute if score $rp dke.sq matches 28..39 as @e[type=minecraft:ender_dragon,tag=dke.rpr.mark,limit=1] at @s run function dke:rpr/charge
execute if score $rp dke.sq matches 40 as @e[type=minecraft:ender_dragon,tag=dke.rpr.mark,limit=1] at @s run playsound dke:fx.rpr.beam hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
execute if score $rp dke.sq matches 40..46 as @e[type=minecraft:marker,tag=dke.rpr.o,limit=1] at @s run function dke:rpr/fire
execute if score $rh dke.sq matches 1 if score $rs dke.sq matches 0 run scoreboard players set $rs dke.sq 1
execute if score $rs dke.sq matches 1.. run function dke:rpr/slashes
execute if score $rh dke.sq matches 0 if score $rp dke.sq matches 60.. run function dke:rpr/end
execute if score $rp dke.sq matches 400.. run function dke:rpr/end

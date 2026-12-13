# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.42: apaga el aura de orbe del ojo / ejecutor: servidor / forzar: function dke:force/cp_intro
# Ultimate v191: + explosion de particulas (cpx_burst, cpx_tick). Ultimate v190: la estrella y el eco chocan en el ojo (el golpe cp_intro ya sono en la pausa, cpi_pause): explosion, se borra la intro y empieza Chaos Prison al instante; el gateway se abre en el centro al empezar (gw_tick) / ejecutor: servidor (s3 tick 233) / forzar: automatico
execute as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s run function dke:p1s/star_break
kill @e[type=minecraft:marker,tag=dke.p1gw]
# Ultimate v191: explosion de particulas que se alejan del centro (rafaga ahora + anillos que crecen en cpx_tick)
kill @e[type=minecraft:marker,tag=dke.cpx]
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.p1s","dke.cpx"]}
scoreboard players set $cxt dke.p1s 0
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run function dke:p1s/cpx_burst
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.p1s","dke.p1gw"]}
execute unless entity @e[type=minecraft:marker,tag=dke.p1gw] at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run summon minecraft:marker ~ ~2 ~ {Tags:["dke.p1s","dke.p1gw"]}
scoreboard players set $gwt dke.p1s 0
kill @e[type=minecraft:item_display,tag=dke.p1orb]
kill @e[type=minecraft:item_display,tag=dke.p1star]
execute in minecraft:the_end run dpbvfx orb p1eye off ~ ~ ~ 000000 0 0 0
kill @e[type=minecraft:item_display,tag=dke.cptr]
kill @e[type=minecraft:item_display,tag=dke.cpk]
kill @e[type=minecraft:marker,tag=dke.cpc]
kill @e[type=minecraft:marker,tag=dke.ptw]
tag @e[type=minecraft:ender_dragon] remove dke.p1dsc
execute at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run tp @e[type=minecraft:ender_dragon,tag=dke.p1pre,limit=1] ~ ~ ~
execute as @e[type=minecraft:ender_dragon,tag=dke.p1pre,limit=1] at @s run function dke:p1s/chaos_begin
execute as @e[type=minecraft:ender_dragon,tag=dke.started,scores={dke.phase=1},limit=1] at @s run dpbvfx shape portal 1 0 C060FF 0,0,0,3,1,3,1,200
execute as @e[type=minecraft:ender_dragon,tag=dke.started,scores={dke.phase=1},limit=1] at @s run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.8 0.6
kill @e[type=minecraft:marker,tag=dke.p1tgt]
# DPB mod 1.0.2g: la prision estalla: onda expansiva de anillos y golpe de camara / ejecutor: servidor (p1s/s3, t233) / forzar: function dke:force/cp_intro
execute at @e[type=minecraft:marker,tag=dke.p1gw,limit=1] run dpbvfx shockwave ~ ~ ~ 240 0 70
dpbvfx shake 0.7 26 fade

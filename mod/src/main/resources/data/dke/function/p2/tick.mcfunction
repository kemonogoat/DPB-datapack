# Ultimate v138: los efectos que quedan de los ataques llevan "if score $run dke.gate matches 1" (modo reposo de dke:gate/tick). Ejecutor: servidor. Forzar: /function dke:gate/on
function dke:bed/gtick
function dke:gm/watch
execute if score $run dke.gate matches 1 as @e[type=minecraft:ghast,tag=dke.gm] at @s run function dke:gm/g
function dke:dg/tick
execute if score $run dke.gate matches 1 as @e[type=minecraft:item_display,tag=dke.cr.s] at @s run function dke:cr/s_tick
execute if score $run dke.gate matches 1 as @e[tag=dke.cr.sh] at @s run function dke:cr/sh_tick
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.cr.fh] at @s run function dke:cr/fg_head
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.ls.p] at @s run function dke:cr/ls_p
execute if score $run dke.gate matches 1 as @e[type=minecraft:item_display,tag=dke.cr.tr] at @s run function dke:cr/sp_fly
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.cr.cg] at @s run function dke:cr/sp_cg
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.cr.ib] at @s run function dke:cr/ib_tick
execute if score $run dke.gate matches 1 as @e[type=minecraft:item_display,tag=dke.cr.mn] at @s run function dke:cr/mn_tick
function dke:cr/ptick
execute if score $run dke.gate matches 1 as @e[type=minecraft:item_display,tag=dke.cr.pj] at @s run function dke:cr/bp_tick
function dke:cr/ct_tick
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.vwave] at @s run function dke:p2/vwave_tick
# v63: $p2off = 1 mientras el modo prueba ($p2test=1) este activo y haya un dragon real de fase 2 (dke.phase=3): TRU.E y el dragon_tick de DKE no lanzan nada salvo el dive con onda vertical
scoreboard players set $p2off dke.compat 0
# v71: durante la intro de Chimera Blaze las torres/cristales y el dragon no atacan
execute if score $st dke.cb matches 2 run scoreboard players set $p2off dke.compat 1
execute if score $p2test dke.compat matches 1 if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},limit=1] run scoreboard players set $p2off dke.compat 1
# Ultimate v123: MODO TEST: $p2off = 1 (sin ataques de TRU.E, del tipo de dragon, cristales lanzadores ni pilares). Activar: /function dke:test/on
execute if score $test dke.compat matches 1 run scoreboard players set $p2off dke.compat 1
# v187: planificador de ataques de Prime (cooldown 4 s, secuencias de 3 + 8 s, DEATHSTRIKE por vida)
execute in minecraft:the_end run function dke:cb/tick
function dke:p2/sched
# v353: dashes verticales del dragon
function dke:mv/tick
# v361: UGLY IMPACT
execute if score $act dke.ui matches 1 run function dke:ui/tick
# Ultimate v126: metralla y grieta de UGLY IMPACT (siguen vivas tras acabar el ataque). Forzar: /function dke:force/ugly_impact
execute if score $run dke.gate matches 1 as @e[type=minecraft:item_display,tag=dke.ui.mini] at @s run function dke:ui/mini_tick
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.ui.rift] at @s run function dke:ui/rift_tick
# Ultimate v127: onda expansiva rosa de UGLY IMPACT. Forzar: /function dke:force/ugly_impact
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.ui.wave] at @s run function dke:ui/wave
# Ultimate v132: SOUL DRILL. Forzar: /function dke:force/soul_drill
execute if score $act dke.sd matches 1 run function dke:sd/tick
execute if score $run dke.gate matches 1 unless score $act dke.sd matches 1 as @e[type=minecraft:block_display,tag=dke.sd.p] at @s run function dke:sd/p_tick
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1},nbt={Silent:1b}] at @s run function dke:f1/flap
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},nbt={Silent:1b}] at @s run function dke:f1/flap
# v97: GRAVITY-SHOCK (antes que VIRTUE y BLAST)
function dke:gsh/tick
# v106: HYPER-SHOCK - ELIMINADO COMPLETAMENTE EN v4
# v68: ataque del laser reescrito (dke:lzr/*), sin nada del codigo anterior
function dke:lzr/tick
# v77: ataque VIRTUE
function dke:vrt/tick
# v108: ENDER BLADE
function dke:ebl/tick
# v140: DEATHSTRIKE
function dke:ds/tick
# v155: GOLDEN SPEAR (lanzas, dke:gsp/*)
function dke:gsp/tick
# v156: OMNI-TRIDENT
function dke:omt/tick
# v259: ceguera de 0,5 s del disparo del shulker (Crystal Raid)
execute as @a[scores={dke.crb=1..}] run function dke:cr/blind_tick

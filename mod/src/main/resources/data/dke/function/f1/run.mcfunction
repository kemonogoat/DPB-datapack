# DPB mod 1.0.41: los rayos los crea f1/hz_summon / ejecutor: el de siempre / forzar: empieza la Chaos Prison
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# v51: el ciclo de ataques espera a que termine la intro del dragon
function dke:fx/cp/trail
execute if entity @s[scores={dke.intro=..209}] run return 0
execute if entity @s[tag=dke.hold] run return 0
execute if score $p1w dke.compat matches 1 run return 0
execute unless score $init dke.f1 matches 1 run function dke:f1/init
execute as @e[type=minecraft:marker,tag=dke.f1tw] at @s run function dke:f1/wall_tick
execute as @e[type=minecraft:item_display,tag=dke.f1bm] at @s run function dke:f1/bm_tick
execute as @e[type=minecraft:item_display,tag=dke.f1wmine] at @s run function dke:f1/wmine_tick
execute as @e[type=minecraft:pillager,tag=dke.f1pil] at @s run function dke:f1/pil_tick
execute as @e[type=minecraft:item_display,tag=dke.f1eye] at @s run function dke:f1/eye_tick
execute as @e[type=minecraft:wither_skeleton,tag=dke.f1wsk] at @s run function dke:f1/wsk_tick
execute unless entity @a[gamemode=!spectator,predicate=dke:dragon_lair,limit=1] run return 0
# v178: en la fase 1 "¿?" (dke.phase=0) solo hay ataques de torre: sin ciclo de ataques del dragon ni pasivos
execute unless score @s dke.phase matches 0 run function dke:f1/cycle
# DPB mod 1.0.20: sin ataques de torre en Set of Fools (dke.phase 0): no hay cristales / ejecutor: dragon / forzar: automatico
execute unless score @s dke.phase matches 0 run function dke:f1/towers
# Ultimate v124: MODO TEST: sin pasivos ni zonas de peligro en Chaos Prison (los force/cp/* siguen). Activar: /function dke:test/on
execute unless score $test dke.compat matches 1 unless score @s dke.phase matches 0 run function dke:f1/passives
execute unless score $test dke.compat matches 1 unless score @s dke.phase matches 0 unless entity @e[type=minecraft:marker,tag=dke.hazard.center,limit=1] in minecraft:the_end positioned 0 0 0 positioned over motion_blocking rotated 0 0 run function dke:f1/hz_summon
execute as @e[type=minecraft:marker,tag=dke.f1bolt] at @s run function dke:f1/bolt_tick
execute unless score @s dke.phase matches 0 run function dke:f1/hz_speed
scoreboard players remove @a[scores={dke.hzx=1..}] dke.hzx 1

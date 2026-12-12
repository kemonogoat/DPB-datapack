# DPB mod 1.0.39: cristales y tick del dragon pasados a Java (dpb.ai.dragon.DragonTick, dpb.island.EndCrystals) / ejecutor: servidor cada segundo / forzar: corre solo
# Ultimate v138: mientras la pelea este apagada (nadie ha entrado al End) solo se vuelve a agendar. Ejecutor: servidor. Forzar: /function dke:gate/on
execute unless score $on dke.gate matches 1 run return run schedule function dke:tick_1s 1s replace
# Ultimate v163: sin endermans naturales en la isla central mientras no hay dragon
function dke:isl/cull
execute in minecraft:the_end positioned 6.5 0 0 if loaded ~ ~ ~ positioned over motion_blocking if score $$dke.global dke.alive matches 1 unless entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] run function dke:ender_dragon_death
execute as @a at @s run function dke:tick_1s_player
execute as @e[type=#dke:entities_1s,tag=dke.ticking] at @s run function dke:tick_1s_entities
# Ultimate v196: sin jaula de obsidiana en los cristales fuera de Set of Fools (raid/cg_clear) / ejecutor: servidor / forzar: function dke:raid/cg_clear
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1..4},limit=1] run function dke:raid/cg_clear
# DPB mod 1.0: quien se quedo en modo aventura por la isla vieja (tag dke.adv, ya no existe) vuelve a supervivencia / ejecutor: servidor / forzar: automatico
execute as @a[tag=dke.adv] run gamemode survival @s[gamemode=adventure]
tag @a[tag=dke.adv] remove dke.adv
# DPB mod 1.0: nadie se queda invisible en la arena (el mod ademas bloquea el efecto en el End) / ejecutor: servidor
effect clear @a[predicate=dke:dragon_lair] minecraft:invisibility
schedule function dke:tick_1s 1s replace

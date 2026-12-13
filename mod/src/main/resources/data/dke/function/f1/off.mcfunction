# DPB mod 1.0.40: ataques 26-32 de la Chaos Prison (Java PrisonAttacks: slam, meteors, rods, servants, bounce, sonic, igloo) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a26..a32
# Ultimate v198: ataques nuevos del dragon a20-a25 (dke:cpn/*: shulkers, flechas, espadas del suelo, laser, huevo de creeper, bebe jinete) en la bolsa de Chaos Prison. Al apagar Chaos Prison se borra todo lo de a20-a25, tambien las balas de shulker. Ejecutor: global. Forzar: /function dke:force/cp/stop
# Ultimate v97: nuevo ataque de torre t31 CRISTAL LASER (dke:f1/t31, lc_*). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/t31
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: global. Forzar: /function dke:force/cp/a<N> o t<N>
scoreboard players set $dke.f1 dke.compat 0
execute if score $init dke.f1 matches 1 as @e[type=minecraft:marker,tag=dke.f1tw] at @s run function dke:f1/walls_off
execute if score $init dke.f1 matches 1 run kill @e[tag=dke.hz_arm]
execute if score $init dke.f1 matches 1 run kill @e[tag=dke.hazard]
execute if score $init dke.f1 matches 1 run kill @e[tag=dke.hazard.center]
execute if score $init dke.f1 matches 1 run kill @e[type=minecraft:item_display,tag=dke.landmine]
scoreboard players reset $init dke.f1
kill @e[type=minecraft:marker,tag=dke.f1bolt]
kill @e[type=minecraft:marker,tag=dke.f1pos]
kill @e[type=minecraft:marker,tag=dke.f1rm]
kill @e[type=minecraft:marker,tag=dke.f1drm]
kill @e[type=minecraft:marker,tag=dke.f1fh]
kill @e[type=minecraft:marker,tag=dke.f1fend]
kill @e[type=minecraft:creeper,tag=dke.f1cre]
scoreboard players set $big dke.f1 0
kill @e[type=minecraft:item_display,tag=dke.f1bm]
kill @e[type=minecraft:marker,tag=dke.f1bpos]
kill @e[type=minecraft:marker,tag=dke.f1ref]
kill @e[type=minecraft:ghast,tag=dke.f1gh]
kill @e[type=minecraft:marker,tag=dke.f1smk]
scoreboard players set $hr dke.f1 0
scoreboard players set $h dke.f1 0
tag @e[type=minecraft:end_crystal] remove dke.f1hc
kill @e[type=minecraft:pillager,tag=dke.f1pil]
kill @e[type=minecraft:item_display,tag=dke.f1wmine]
kill @e[type=minecraft:marker,tag=dke.f1prm]
kill @e[type=minecraft:wither_skeleton,tag=dke.f1wsk]
kill @e[type=minecraft:warden,tag=dke.intromob]
kill @e[type=minecraft:wither,tag=dke.intromob]
tag @a remove dke.f1xt
tag @a remove dke.f1xd
kill @e[type=minecraft:marker,tag=dke.f1xmt]
kill @e[type=minecraft:marker,tag=dke.f1xmd]
kill @e[type=minecraft:firework_rocket,tag=dke.f1fw]
kill @e[type=minecraft:arrow,tag=dke.f1ar]
function dke:f1/lc_clean
kill @e[type=minecraft:item_display,tag=dke.f1eye]
kill @e[type=minecraft:item_display,tag=dke.f1tb]
kill @e[type=minecraft:arrow,tag=dke.f1tbarr]
# DPB mod 1.0.35: quita las flechas del mod (TowerFx) / ejecutor: servidor / forzar: /dpb attack cp/stop
dpbhook tower clear
# Ultimate v88
scoreboard players set $cqa dke.f1 0
scoreboard players set $cqt dke.f1 0
kill @e[tag=dke.cpn]
dpbhook cpx stop
# Ultimate v199: sin espera de a11/a13 al apagar Chaos Prison
scoreboard players set $wbig dke.f1 0

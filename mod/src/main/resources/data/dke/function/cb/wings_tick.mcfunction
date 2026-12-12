# Ultimate v218: alas (billboard: siempre miran al jugador) en la espalda de Chimera x3 y aleteo amplio segun capturas/alas.png: sube despacio casi vertical (+55, 9 ticks), baja de golpe (-70, 4 ticks) y se recoloca (-15); ciclo de 18 ticks; cada golpe hacia abajo empuja el cuerpo hacia arriba (impulso del mod DPB AI). Tambien mueve el modelo (mdl_tick). Ejecutor: global. Forzar: /function dke:force/chimera_blaze
execute unless entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run kill @e[type=minecraft:item_display,tag=dke.cb.wing]
execute unless entity @e[type=minecraft:blaze,tag=dke.cb.clone,limit=1] run kill @e[type=minecraft:item_display,tag=dke.cb.cwing]
function dke:cb/mdl_tick
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s rotated ~ 0 positioned ^ ^7 ^-1.5 run tp @e[type=minecraft:item_display,tag=dke.cb.wing] ~ ~ ~
scoreboard players add $wc dke.cb 1
execute if score $wc dke.cb matches 1 run function dke:cb/wings_k {s:0.4617,n:-0.4617,c:0.8870,y:1.2,d:9}
execute if score $wc dke.cb matches 10 run function dke:cb/wings_k {s:-0.5736,n:0.5736,c:0.8192,y:-1.5,d:4}
execute if score $wc dke.cb matches 14 run function dke:cb/wings_k {s:-0.1305,n:0.1305,c:0.9914,y:-0.4,d:4}
execute if score $wc dke.cb matches 10 run function dke:cb/ai {c:"impulse 0 0.12 0"}
execute if score $wc dke.cb matches 18.. run scoreboard players set $wc dke.cb 0

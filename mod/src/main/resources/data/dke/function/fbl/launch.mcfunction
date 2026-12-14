# DPB mod 1.0.69: parte de FURIOUS BLAST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFA62E, blanco -> 2E9BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v129: lanza una mina en direccion y fuerza al azar (cae a 6, 9 o 12 bloques). Ejecutor: marcador dke.lzr.zone. Forzar: /function dke:force/furious_blast
summon minecraft:item_display ~ ~0.5 ~ {Tags:["dke.fbl.m","dke.fbl.mn"],item:{id:"illagerinvasion:magical_fire_charge",count:1},item_display:"fixed",teleport_duration:1,view_range:6f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.4f,1.4f,1.4f],translation:[0f,0f,0f]}}
execute as @e[type=minecraft:item_display,tag=dke.fbl.mn] store result entity @s Rotation[0] float 1 run random value 0..359
execute store result score $fr dke.fbl run random value 1..3
# Ultimate v130: ultima explosion (ronda 3): 200% mas lejos (18, 27 o 36 bloques). Forzar: /function dke:force/furious_blast
execute if score $rep dke.lzr matches 3 run scoreboard players add $fr dke.fbl 3
execute if score $fr dke.fbl matches 1 run tag @e[type=minecraft:item_display,tag=dke.fbl.mn] add dke.fbl.s1
execute if score $fr dke.fbl matches 2 run tag @e[type=minecraft:item_display,tag=dke.fbl.mn] add dke.fbl.s2
execute if score $fr dke.fbl matches 3 run tag @e[type=minecraft:item_display,tag=dke.fbl.mn] add dke.fbl.s3
execute if score $fr dke.fbl matches 4 run tag @e[type=minecraft:item_display,tag=dke.fbl.mn] add dke.fbl.s4
execute if score $fr dke.fbl matches 5 run tag @e[type=minecraft:item_display,tag=dke.fbl.mn] add dke.fbl.s5
execute if score $fr dke.fbl matches 6 run tag @e[type=minecraft:item_display,tag=dke.fbl.mn] add dke.fbl.s6
scoreboard players set @e[type=minecraft:item_display,tag=dke.fbl.mn] dke.fbl 0
# DPB mod 1.0.23: estela morada de la mina (VFX trail). Forzar: /dpb attack furious_blast
dpbvfx trail @e[type=minecraft:item_display,tag=dke.fbl.mn] F29E2C 0.35 10 0.5
tag @e[type=minecraft:item_display,tag=dke.fbl.mn] remove dke.fbl.mn
playsound minecraft:entity.blaze.shoot hostile @a[distance=..48] ~ ~ ~ 1.2 0.8

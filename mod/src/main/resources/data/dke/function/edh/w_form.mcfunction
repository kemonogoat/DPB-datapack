# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v214: los cuadrados llegan desde 7 / 5 / 2.5 bloques segun el tamano de la rueda / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: formacion de la rueda grande: el ojo reune 4 cuadrados de obsidiana (uno cada 5 ticks, llegan volando desde 7 bloques); a los 22 ticks el ojo desaparece y empieza la carga / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
scoreboard players set $v dke.edh 1
dpbvfx puff portal ~ ~ ~ 0 0 0 2.5 25 1 B040FF
execute if score @s dke.edhl matches 1 if score @s dke.edht matches 1 run function dke:edh/mk_d {o:0,b:"obsidian",dx:7,dy:2,dz:0,td:5}
execute if score @s dke.edhl matches 1 if score @s dke.edht matches 6 run function dke:edh/mk_d {o:4,b:"crying_obsidian",dx:-7,dy:2,dz:0,td:5}
execute if score @s dke.edhl matches 1 if score @s dke.edht matches 11 run function dke:edh/mk_d {o:8,b:"obsidian",dx:0,dy:2,dz:7,td:5}
execute if score @s dke.edhl matches 1 if score @s dke.edht matches 16 run function dke:edh/mk_d {o:12,b:"crying_obsidian",dx:0,dy:2,dz:-7,td:5}
execute if score @s dke.edhl matches 2 if score @s dke.edht matches 1 run function dke:edh/mk_d {o:0,b:"obsidian",dx:5,dy:1.5,dz:0,td:5}
execute if score @s dke.edhl matches 2 if score @s dke.edht matches 6 run function dke:edh/mk_d {o:4,b:"crying_obsidian",dx:-5,dy:1.5,dz:0,td:5}
execute if score @s dke.edhl matches 2 if score @s dke.edht matches 11 run function dke:edh/mk_d {o:8,b:"obsidian",dx:0,dy:1.5,dz:5,td:5}
execute if score @s dke.edhl matches 2 if score @s dke.edht matches 16 run function dke:edh/mk_d {o:12,b:"crying_obsidian",dx:0,dy:1.5,dz:-5,td:5}
execute if score @s dke.edhl matches 3 if score @s dke.edht matches 1 run function dke:edh/mk_d {o:0,b:"obsidian",dx:2.5,dy:0.8,dz:0,td:5}
execute if score @s dke.edhl matches 3 if score @s dke.edht matches 6 run function dke:edh/mk_d {o:4,b:"crying_obsidian",dx:-2.5,dy:0.8,dz:0,td:5}
execute if score @s dke.edhl matches 3 if score @s dke.edht matches 11 run function dke:edh/mk_d {o:8,b:"obsidian",dx:0,dy:0.8,dz:2.5,td:5}
execute if score @s dke.edhl matches 3 if score @s dke.edht matches 16 run function dke:edh/mk_d {o:12,b:"crying_obsidian",dx:0,dy:0.8,dz:-2.5,td:5}
execute if score @s dke.edht matches 1 run playsound minecraft:block.respawn_anchor.charge hostile @a[distance=..64] ~ ~ ~ 1.5 0.6
execute if score @s dke.edht matches 6 run playsound minecraft:block.respawn_anchor.charge hostile @a[distance=..64] ~ ~ ~ 1.5 0.75
execute if score @s dke.edht matches 11 run playsound minecraft:block.respawn_anchor.charge hostile @a[distance=..64] ~ ~ ~ 1.5 0.9
execute if score @s dke.edht matches 16 run playsound minecraft:block.respawn_anchor.charge hostile @a[distance=..64] ~ ~ ~ 1.5 1.05
execute if score @s dke.edht matches 22.. run function dke:edh/w_formed

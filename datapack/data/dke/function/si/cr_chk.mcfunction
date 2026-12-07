# DPB mod 1.0.2g: isla tras matar al dragon: sin perlas; si hay un cristal del End en cada uno de los 4 sitios de las perlas (bordes N, E, S, O del portal, a 7 bloques) empieza la invocacion completa igual que con las perlas / ejecutor: servidor (si/pl_chk, cada s) / forzar: poner los 4 cristales o function dke:si/cr_go
function dke:si/pl_off
scoreboard players set #cr dke.si 0
execute in minecraft:the_end if entity @e[type=minecraft:end_crystal,x=6.5,y=40,z=-0.5,dx=1,dy=60,dz=1,limit=1] run scoreboard players add #cr dke.si 1
execute in minecraft:the_end if entity @e[type=minecraft:end_crystal,x=-7.5,y=40,z=-0.5,dx=1,dy=60,dz=1,limit=1] run scoreboard players add #cr dke.si 1
execute in minecraft:the_end if entity @e[type=minecraft:end_crystal,x=-0.5,y=40,z=6.5,dx=1,dy=60,dz=1,limit=1] run scoreboard players add #cr dke.si 1
execute in minecraft:the_end if entity @e[type=minecraft:end_crystal,x=-0.5,y=40,z=-7.5,dx=1,dy=60,dz=1,limit=1] run scoreboard players add #cr dke.si 1
execute if score #cr dke.si matches 4 run function dke:si/cr_go

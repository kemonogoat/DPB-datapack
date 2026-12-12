# DPB mod 1.0.2g: los 4 cristales del End se rompen en luz (sin explosion) y empieza la invocacion / ejecutor: servidor (si/cr_chk) / forzar: function dke:si/cr_go
execute in minecraft:the_end as @e[type=minecraft:end_crystal,x=-8,y=40,z=-8,dx=16,dy=60,dz=16] at @s run function dke:si/cr_pop
scoreboard players set $dead dke.si 0
function dke:si/start

# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v216: con $fur 1 la rueda lleva el tag dke.edh.f (FURIOUS EYE DASH) / ejecutor: rueda nueva / forzar: /function dke:force/furious_eye_dash
# Ultimate v211: EYE DASH: datos de la rueda nueva; en carga (hijas) salen ya los 4 cuadrados / ejecutor: rueda nueva / forzar: /function dke:force/eye_dash
tag @s remove dke.edh.n
execute if score $fur dke.edh matches 1 run tag @s add dke.edh.f
tp @s ~ ~ ~ ~ 0
scoreboard players operation @s dke.edhi = $id dke.edh
scoreboard players operation @s dke.edhl = $l dke.edh
scoreboard players operation @s dke.edh = $st dke.edh
scoreboard players set @s dke.edht 0
scoreboard players set @s dke.edhk 0
scoreboard players set @s dke.fmvy 0
execute if score $st dke.edh matches 2 run function dke:edh/mk_d {o:0,b:"obsidian",dx:0,dy:0,dz:0,td:1}
execute if score $st dke.edh matches 2 run function dke:edh/mk_d {o:4,b:"crying_obsidian",dx:0,dy:0,dz:0,td:1}
execute if score $st dke.edh matches 2 run function dke:edh/mk_d {o:8,b:"obsidian",dx:0,dy:0,dz:0,td:1}
execute if score $st dke.edh matches 2 run function dke:edh/mk_d {o:12,b:"crying_obsidian",dx:0,dy:0,dz:0,td:1}
execute if score $st dke.edh matches 2 run function dke:edh/w_chg0

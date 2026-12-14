# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# FURIOUS VIRTUE-V t=61 (1 s tras aparecer los 3 beacons); base VIRTUE-V t=101 (v129) (v95): la figura desaparece y sale un beacon NUEVO desde el suelo hacia el jugador. Objetivo: el jugador marcado dke.vrt.t; si no esta, el mas cercano; si no hay ninguno, sale en la direccion del marcador. Ejecutor: global.
kill @e[type=minecraft:item_display,tag=dke.vrv.bc]
scoreboard players set $lf dke.vrt 0
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s positioned over motion_blocking if entity @a[tag=dke.vrt.t,gamemode=!spectator,limit=1] facing entity @a[tag=dke.vrt.t,gamemode=!spectator,limit=1] feet rotated ~ 0 run function dke:vrt/launch_go_f
execute if score $lf dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s positioned over motion_blocking if entity @p[gamemode=!spectator] facing entity @p[gamemode=!spectator] feet rotated ~ 0 run function dke:vrt/launch_go_f
execute if score $lf dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s positioned over motion_blocking rotated ~ 0 run function dke:vrt/launch_go_f
function dke:vrt/end

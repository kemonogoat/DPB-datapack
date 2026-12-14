# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v148: W completada: borra el hacha clavada y crea el hacha voladora dke.ebx en C+3 (sube y cae girando) con el mismo enlace dke.ebqi. Ejecutor: hacha clavada dke.ebq, en C. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
summon minecraft:item_display ~ ~3 ~ {item:{id:"minecraft:netherite_axe",count:1,components:{"minecraft:custom_model_data":4210061}},item_display:"fixed",transformation:{left_rotation:{angle:0f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]},brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:1,Tags:["dke.ebx","dke.ebqx","dke.ebx.new"]}
scoreboard players operation @e[type=minecraft:item_display,tag=dke.ebx.new] dke.ebqi = @s dke.ebqi
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebx.new] dke.ebx 0
tag @e[type=minecraft:item_display,tag=dke.ebx.new] remove dke.ebx.new
playsound minecraft:block.anvil.land player @a[distance=..48] ~ ~2 ~ 1 1.4
playsound minecraft:block.stone.break player @a[distance=..48] ~ ~ ~ 1.5 0.6
dpbvfx shape shard 1 0 FFA96A 0,0.5,0,0.8,0.3,0.8,0.2,40
kill @s

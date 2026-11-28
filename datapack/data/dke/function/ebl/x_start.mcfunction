# Ultimate v145: hacha de canto (right_rotation 90 grados en Y). Ejecutor: marcador. Forzar: /function dke:force/ender_blade
# Ultimate v143: hacha bloqueada: quita el hacha levantada y crea el hacha voladora dke.ebx (sube y cae girando). Sin dano ni explosion. Ejecutor: marcador dke.ebl.c con dke.ebl.cb, en C. Forzar: /function dke:force/ender_blade y acertar los QTE
kill @e[type=minecraft:item_display,tag=dke.ebl.axa,distance=..7]
summon minecraft:item_display ~ ~3 ~ {item:{id:"minecraft:netherite_axe",count:1,components:{"minecraft:custom_model_data":4210061}},item_display:"fixed",transformation:{left_rotation:{angle:0f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]},brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:1,Tags:["dke.ebx","dke.ebx.new"]}
scoreboard players operation @e[type=minecraft:item_display,tag=dke.ebx.new] dke.ebl = @s dke.ebl
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebx.new] dke.ebx 0
tag @e[type=minecraft:item_display,tag=dke.ebx.new] remove dke.ebx.new
playsound minecraft:item.shield.block player @a[distance=..48] ~ ~2 ~ 2 0.6
playsound minecraft:block.anvil.land player @a[distance=..48] ~ ~2 ~ 1 1.4
particle minecraft:electric_spark ~ ~3 ~ 0.8 0.8 0.8 0.8 50 force @a[distance=..64]
particle minecraft:flash ~ ~3 ~ 0 0 0 0 1 force @a[distance=..96]

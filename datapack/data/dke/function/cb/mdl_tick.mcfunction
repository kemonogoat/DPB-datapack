# Ultimate v219: modelo 2.5 bloques mas abajo (translation y 2.9). v218: cada tick el modelo sigue al blaze (posicion y giro del mod DPB AI), los escudos giran (45 grados cada 10 ticks, interpolado) y el brillo del blaze pasa al modelo (el blaze invisible no brilla: se veria su silueta). Ejecutor: global (desde wings_tick). Forzar: /function dke:force/chimera_blaze
execute unless entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run return run kill @e[type=minecraft:item_display,tag=dke.cb.mdl]
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run tp @e[type=minecraft:item_display,tag=dke.cb.mdl] ~ ~ ~ ~ 0
scoreboard players add $ss dke.cb 1
execute if score $ss dke.cb matches 80.. run scoreboard players set $ss dke.cb 0
execute if score $ss dke.cb matches 0 as @e[type=minecraft:item_display,tag=dke.cb.ms] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0.38268f,0f,0.92388f],right_rotation:[0f,0f,0f,1f],scale:[10.8f,10.8f,10.8f],translation:[0f,2.9f,0f]}}
execute if score $ss dke.cb matches 10 as @e[type=minecraft:item_display,tag=dke.cb.ms] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0.70711f,0f,0.70711f],right_rotation:[0f,0f,0f,1f],scale:[10.8f,10.8f,10.8f],translation:[0f,2.9f,0f]}}
execute if score $ss dke.cb matches 20 as @e[type=minecraft:item_display,tag=dke.cb.ms] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0.92388f,0f,0.38268f],right_rotation:[0f,0f,0f,1f],scale:[10.8f,10.8f,10.8f],translation:[0f,2.9f,0f]}}
execute if score $ss dke.cb matches 30 as @e[type=minecraft:item_display,tag=dke.cb.ms] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,1.00000f,0f,0.00000f],right_rotation:[0f,0f,0f,1f],scale:[10.8f,10.8f,10.8f],translation:[0f,2.9f,0f]}}
execute if score $ss dke.cb matches 40 as @e[type=minecraft:item_display,tag=dke.cb.ms] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0.92388f,0f,-0.38268f],right_rotation:[0f,0f,0f,1f],scale:[10.8f,10.8f,10.8f],translation:[0f,2.9f,0f]}}
execute if score $ss dke.cb matches 50 as @e[type=minecraft:item_display,tag=dke.cb.ms] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0.70711f,0f,-0.70711f],right_rotation:[0f,0f,0f,1f],scale:[10.8f,10.8f,10.8f],translation:[0f,2.9f,0f]}}
execute if score $ss dke.cb matches 60 as @e[type=minecraft:item_display,tag=dke.cb.ms] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0.38268f,0f,-0.92388f],right_rotation:[0f,0f,0f,1f],scale:[10.8f,10.8f,10.8f],translation:[0f,2.9f,0f]}}
execute if score $ss dke.cb matches 70 as @e[type=minecraft:item_display,tag=dke.cb.ms] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0.00000f,0f,-1.00000f],right_rotation:[0f,0f,0f,1f],scale:[10.8f,10.8f,10.8f],translation:[0f,2.9f,0f]}}
# brillo: el modelo brilla con el color del equipo del blaze mientras tenga equipo (glow_cd / bstart lo meten, done lo saca)
data modify entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] Glowing set value 0b
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,team=dke_cb_1,limit=1] run team join dke_cb_1 @e[type=minecraft:item_display,tag=dke.cb.mdl,team=!dke_cb_1]
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,team=dke_cr_fire,limit=1] run team join dke_cr_fire @e[type=minecraft:item_display,tag=dke.cb.mdl,team=!dke_cr_fire]
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,team=dke_cr_ice,limit=1] run team join dke_cr_ice @e[type=minecraft:item_display,tag=dke.cb.mdl,team=!dke_cr_ice]
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,team=dke_cr_blast,limit=1] run team join dke_cr_blast @e[type=minecraft:item_display,tag=dke.cb.mdl,team=!dke_cr_blast]
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,team=dke_cr_sonic,limit=1] run team join dke_cr_sonic @e[type=minecraft:item_display,tag=dke.cb.mdl,team=!dke_cr_sonic]
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,team=dke_cr_bfang,limit=1] run team join dke_cr_bfang @e[type=minecraft:item_display,tag=dke.cb.mdl,team=!dke_cr_bfang]
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,team=dke_cr_necro,limit=1] run team join dke_cr_necro @e[type=minecraft:item_display,tag=dke.cb.mdl,team=!dke_cr_necro]
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,team=dke_cr_spark,limit=1] run team join dke_cr_spark @e[type=minecraft:item_display,tag=dke.cb.mdl,team=!dke_cr_spark]
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,team=dke_cr_mine,limit=1] run team join dke_cr_mine @e[type=minecraft:item_display,tag=dke.cb.mdl,team=!dke_cr_mine]
execute store success score $gwn dke.cb if entity @e[type=minecraft:blaze,tag=dke.cb.boss,team=!,limit=1]
execute if score $gwn dke.cb = $gwl dke.cb run return 0
scoreboard players operation $gwl dke.cb = $gwn dke.cb
execute if score $gwn dke.cb matches 1 as @e[type=minecraft:item_display,tag=dke.cb.mdl] run data modify entity @s Glowing set value 1b
execute if score $gwn dke.cb matches 0 as @e[type=minecraft:item_display,tag=dke.cb.mdl] run data modify entity @s Glowing set value 0b
execute if score $gwn dke.cb matches 0 run team leave @e[type=minecraft:item_display,tag=dke.cb.mdl]

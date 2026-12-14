# DPB mod 1.0.69: parte de UGLY IMPACT (Prime)
# Ultimate v127: espadas 50% mas grandes (6,75). Antes v126: UGLY IMPACT: las 2 espadas aparecen LEJOS (a 20 bloques a cada lado del eje, 7 de alto) y se acercan girando con estela rosa hasta cruzarse en t=50. Ejecutor: marcador central dke.ui.c (rotado como el eje). Forzar: /function dke:force/ugly_impact
summon minecraft:item_display ^20 ^7 ^ {Tags:["dke.ui.sw","dke.ui.swr","dke.ui.new"],item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:custom_model_data":4210060}},item_display:"fixed",brightness:{sky:15,block:15},view_range:3.0f,teleport_duration:1,interpolation_duration:2,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[6.75f,6.75f,6.75f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:item_display ^-20 ^7 ^ {Tags:["dke.ui.sw","dke.ui.swl","dke.ui.new"],item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:custom_model_data":4210060}},item_display:"fixed",brightness:{sky:15,block:15},view_range:3.0f,teleport_duration:1,interpolation_duration:2,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0.7071f,0.7071f],scale:[6.75f,6.75f,6.75f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=dke.ui.new] store result entity @s Rotation[0] float 1 run scoreboard players get $yaw dke.ui
tag @e[type=minecraft:item_display,tag=dke.ui.new] remove dke.ui.new
# DPB mod 1.0.32: las espadas salen de los lados del dragon y vuelan en curva hasta el punto de impacto (Java UglyBlades), con estela VFX / ejecutor: marcador dke.ui.c rotado / forzar: /dpb attack ugly_impact
dpbhook uiblades
execute as @e[type=minecraft:item_display,tag=dke.ui.sw] at @s run function dke:ui/sw_pop
# DPB mod 1.0.33: estela turquesa (complementaria del carmesi de UGLY IMPACT). Ejecutor: global (ui/wait). Forzar: /dpb attack ugly_impact
dpbvfx trail @e[type=minecraft:item_display,tag=dke.ui.sw] 2EFFD9 1.1 16 0.9
playsound minecraft:entity.illusioner.cast_spell hostile @a[distance=..64] ~ ~ ~ 2 0.7

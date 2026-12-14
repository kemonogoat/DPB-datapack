# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v152: borra la espada que crecia girando (dke.ebl.sg) al aparecer la espada del corte. Ejecutor: marcador C o jugador en ~ ~1 ~. Forzar: /function dke:force/ender_blade
# Ultimate v145: espada bloqueada (lado l): la misma espada 3D del tajo aparece girada hacia atras (-35 grados) y entra hasta el jugador; la anima ebl/sb_one (choque, rebote, temblor). Vive 16 ticks. Ejecutor: marcador bloqueado en C+1. Forzar: /function dke:force/ender_blade y acertar el QTE
kill @e[type=minecraft:item_display,tag=dke.ebl.sg,distance=..10]
summon minecraft:item_display ~3.18 ~ ~-3.23 {Rotation:[-35f,0f],item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:custom_model_data":4210060}},item_display:"fixed",transformation:[-1.22745,-5.7782,0.0,0.0,0.0,0.0,5.90434,0.0,-5.7782,1.22745,0.0,0.0,0.0,0.0,0.0,1.0],brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:3,Tags:["dke.ebl.d","dke.ebl.sb","dke.ebl.sbl"]}
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.di] dke.ebx 0
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.di] dke.eblL 16
tag @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.di] add dke.ebl.di
playsound dke:fx.ebl.swing hostile @a[distance=..32] ~ ~ ~ 2 1.2

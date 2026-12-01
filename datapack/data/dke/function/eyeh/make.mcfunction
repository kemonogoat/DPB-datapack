# Ultimate v171: OJO DE ENDER golpeable (como el del final de Set of Fools) que sustituye a los shulkers del inicio (dke.gsh) y de los descansos (dke.rfb): ojo flotante con glow (item_display), shulker invisible con la etiqueta tg (flechas/advancement y vida), interaccion tg (cuerpo a cuerpo: attack) y texto txt / ejecutor: servidor, en el suelo del centro / forzar: execute positioned 0 81 0 run function dke:eyeh/make {tg:"dke.rfb",txt:"Prueba"}
$summon minecraft:item_display ~ ~1.5 ~ {Tags:["$(tg)","dke.eyh"],item:{id:"minecraft:ender_eye",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},view_range:4f,Glowing:1b,glow_color_override:10204415,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2.5f,2.5f,2.5f],right_rotation:[0f,0f,0f,1f]}}
$summon minecraft:shulker ~ ~ ~ {Tags:["$(tg)"],NoAI:1b,Silent:1b,PersistenceRequired:1b,Peek:100b,AttachFace:0b,Color:10b,Health:1000.0f,attributes:[{id:"minecraft:generic.max_health",base:1000.0d}],DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b}]}
$summon minecraft:interaction ~ ~ ~ {Tags:["$(tg)","dke.eyh"],width:2.6f,height:3f,response:1b}
$summon minecraft:text_display ~ ~3.6 ~ {Tags:["$(tg)","dke.eyh"],billboard:"center",text:'{"text":"$(txt)","color":"light_purple","bold":true}',background:0,see_through:0b,brightness:{block:15,sky:15}}
particle minecraft:reverse_portal ~ ~1.5 ~ 0.5 0.5 0.5 1 120 force @a[distance=..200]
particle minecraft:flash ~ ~1.5 ~ 0 0 0 0 1 force @a[distance=..200]
playsound minecraft:block.end_portal_frame.fill hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6 0.4
playsound minecraft:entity.ender_eye.launch hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5 0.4

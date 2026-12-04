# Ultimate v198: a22: crea la espada bajo tierra (punta hacia arriba, sube en sw_tick 21) con polvo de end stone y sonido / ejecutor: marcador dke.cpnsw / forzar: /function dke:force/cp/a22
summon minecraft:item_display ~ ~ ~ {Tags:["dke.cpn","dke.cpnswd"],item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:custom_model_data":4210060}},item_display:"fixed",brightness:{sky:15,block:15},view_range:2.0f,transformation:{translation:[0f,-2.6f,0f],left_rotation:[0f,0f,-0.38268f,0.92388f],scale:[2.5f,2.5f,2.5f],right_rotation:[0f,0f,0f,1f]}}
particle minecraft:block{block_state:"minecraft:end_stone"} ~ ~0.2 ~ 0.6 0.2 0.6 0.1 40 force @a[distance=..64]
particle minecraft:crit ~ ~1 ~ 0.3 1 0.3 0.3 20 force @a[distance=..64]
playsound minecraft:item.trident.riptide_1 hostile @a[distance=..32] ~ ~ ~ 1.5 1.4
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..32] ~ ~ ~ 1.5 0.7

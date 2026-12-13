# Ultimate v195: aparecen las 2 llaves dentro de la prision (trial key naranja dke.pk1, ominosa celeste dke.pk2) y su marcador de giro dke.pkm (centro del dragon) / ejecutor: marcador del cubo dke.p1cube / forzar: automatico (p1s/pk_tick, en Chaos Prison)
summon minecraft:marker ~ ~-1 ~ {Tags:["dke.p1s","dke.pkm"]}
summon minecraft:item_display ^ ^0.5 ^17 {Tags:["dke.p1s","dke.pk","dke.pk1"],item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:1,view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2.4f,2.4f,2.4f]}}
summon minecraft:item_display ^ ^-2.5 ^-17 {Tags:["dke.p1s","dke.pk","dke.pk2"],item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:1,view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2.4f,2.4f,2.4f]}}
playsound minecraft:block.vault.open_shutter hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8
playsound minecraft:block.trial_spawner.ominous_activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8
# DPB mod 1.0.17: estelas, destello y energia del mod en vez de particulas / ejecutor: marcador dke.p1cube / forzar: automatico
dpbvfx trail @e[type=minecraft:item_display,tag=dke.pk1,limit=1] ff9e38 0.7 16 1
dpbvfx trail @e[type=minecraft:item_display,tag=dke.pk2,limit=1] 54edff 0.7 16 1
dpbvfx flash ~ ~-1 ~ b04cff 12 10
# DPB mod 1.0.35: las llaves las dibuja el mod (item_display vacio): giran sobre si mismas, flotan, laten y sueltan chispas (TowerFx) / ejecutor: marcador dke.p1cube / forzar: entrar en la Chaos Prison
dpbhook tower key @e[type=minecraft:item_display,tag=dke.pk1,limit=1] 0
dpbhook tower key @e[type=minecraft:item_display,tag=dke.pk2,limit=1] 1

# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v192: aparecen las 2 llaves con flash (luego bajan con remolino, key_down): llave de prueba (naranja) arriba de la figura y llave ominosa (celeste) abajo / ejecutor: marcador dke.cpc (rotado) / forzar: automatico (s3 tick 100)
summon minecraft:item_display ^ ^21 ^ {Tags:["dke.p1s","dke.cpk","dke.cpk1"],item:{id:"minecraft:trial_key",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:1,view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[3.2f,3.2f,3.2f]}}
summon minecraft:item_display ^ ^-21 ^ {Tags:["dke.p1s","dke.cpk","dke.cpk2"],item:{id:"minecraft:ominous_trial_key",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:1,view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[3.2f,3.2f,3.2f]}}
dpbvfx puff flash ^ ^21 ^ 0 0 0 0 1 1 FFFFFF
dpbvfx puff flash ^ ^-21 ^ 0 0 0 0 1 1 FFFFFF
playsound minecraft:block.vault.open_shutter hostile @a[predicate=dke:dragon_lair] ^ ^21 ^ 6 0.8 0.5
playsound minecraft:block.trial_spawner.ominous_activate hostile @a[predicate=dke:dragon_lair] ^ ^-21 ^ 6 0.8 0.5

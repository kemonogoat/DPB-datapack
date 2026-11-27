# Ultimate v126: estallido rosa/portal donde aparece una espada. Ejecutor: posicion de la espada (ui/wait). Forzar: /function dke:force/ugly_impact
particle minecraft:reverse_portal ~ ~ ~ 0.8 0.8 0.8 0.15 60 force @a[distance=..128]
particle minecraft:dust{color:[1.0,0.55,0.85],scale:2.0} ~ ~ ~ 1.0 1.0 1.0 0 30 force @a[distance=..128]
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
playsound minecraft:item.trident.return hostile @a[distance=..64] ~ ~ ~ 1.5 0.6

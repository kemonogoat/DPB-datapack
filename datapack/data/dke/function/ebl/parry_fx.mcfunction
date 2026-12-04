# Ultimate v143: bloqueo de espada (chispas + sonido). PENDIENTE: cambiar por el sonido custom dke:fx.ebl.parry cuando este en EPB Resources. Ejecutor: jugador que bloquea, en su posicion. Forzar: /execute at @s run function dke:ebl/parry_fx
playsound minecraft:item.shield.block player @a[distance=..32] ~ ~ ~ 1.6 0.8
playsound minecraft:block.anvil.place player @a[distance=..32] ~ ~ ~ 0.7 1.7
playsound minecraft:entity.player.attack.crit player @a[distance=..32] ~ ~ ~ 1.2 0.7
particle minecraft:electric_spark ~ ~1.2 ~ 0.4 0.4 0.4 0.6 30 force @a[distance=..64]
particle minecraft:crit ~ ~1.2 ~ 0.3 0.3 0.3 0.5 20 force @a[distance=..64]
particle minecraft:flash ~ ~1.2 ~ 0 0 0 0 1 force @s

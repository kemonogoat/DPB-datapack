# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v143: bloqueo de espada (chispas + sonido). PENDIENTE: cambiar por el sonido custom dke:fx.ebl.parry cuando este en EPB Resources. Ejecutor: jugador que bloquea, en su posicion. Forzar: /execute at @s run function dke:ebl/parry_fx
playsound minecraft:item.shield.block player @a[distance=..32] ~ ~ ~ 1.6 0.8
playsound minecraft:block.anvil.place player @a[distance=..32] ~ ~ ~ 0.7 1.7
playsound minecraft:entity.player.attack.crit player @a[distance=..32] ~ ~ ~ 1.2 0.7
dpbvfx shape spark 1 0 A0E8FF 0,1.2,0,0.4,0.4,0.4,0.6,30
dpbvfx shape spark 1 0 FFF2B0 0,1.2,0,0.3,0.3,0.3,0.5,20
dpbvfx puff flash ~ ~1.2 ~ 0 0 0 0 1 1 FFA96A

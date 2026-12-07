# DPB mod 1.0: rayo de neon morado del mod (dpbvfx bolt: emisivo, con ramas y destello en el suelo) en vez del rayo vanilla, con su trueno / ejecutor: marcador en el suelo (seq_bolt, sp_drop) / forzar: execute positioned ~ ~ ~ run function dke:compat/neon_bolt
dpbvfx bolt ~ ~ ~ c14cff 60
playsound minecraft:entity.lightning_bolt.thunder weather @a[distance=..200] ~ ~ ~ 6 0.8 0.3
playsound minecraft:entity.lightning_bolt.impact weather @a[distance=..60] ~ ~ ~ 2 0.9
particle minecraft:dragon_breath ~ ~0.3 ~ 0.6 0.1 0.6 0.04 20 force @a[distance=..120]

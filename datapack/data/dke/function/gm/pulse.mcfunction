# Ultimate v119: un latido del aura: anillo rosa alrededor del ghast y destello de dust. Ejecutor: ghast. Forzar: /function dke:force/ghastmine
function dke:vfx/ar_3 {c:"[1.0,0.075,0.973]",s:1.8}
particle minecraft:dust{color:[1.0,0.6,0.98],scale:2.4} ~ ~1.5 ~ 1.6 1.6 1.6 0 10 force @a[distance=..160]
particle minecraft:end_rod ~ ~1.5 ~ 0 0 0 0.15 6 force @a[distance=..160]

# Ultimate v116: estela del tridente en vuelo: dust $(vc)/$(bk) y portal. Ejecutor: tridente (dke.ev.f). Forzar: /function dke:force/evolved_vortex
$particle minecraft:dust{color:$(vc),scale:1.6} ~ ~ ~ 0.08 0.08 0.08 0 3 force @a[distance=..128]
$particle minecraft:dust{color:$(bk),scale:1.2} ~ ~ ~ 0.15 0.15 0.15 0 2 force @a[distance=..128]
particle minecraft:portal ~ ~ ~ 0.2 0.2 0.2 0.3 2 force @a[distance=..128]

# Ultimate v116: estela curva del brazo: dust $(ac)/$(bk) y portal. Ejecutor: brazo (item_display dke.ev.b). Forzar: /function dke:force/evolved_vortex
$particle minecraft:dust{color:$(ac),scale:2.0} ~ ~0.4 ~ 0.2 0.3 0.2 0 2 force @a[distance=..128]
$particle minecraft:dust{color:$(bk),scale:1.6} ~ ~1.6 ~ 0.25 0.8 0.25 0 2 force @a[distance=..128]
execute if predicate dke:chance/50 run particle minecraft:portal ~ ~1 ~ 0.3 0.8 0.3 0.4 1 force @a[distance=..128]

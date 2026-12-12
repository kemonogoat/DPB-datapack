# Ultimate v118: LIBRERIA: carga que converge (portal + dust $(c)). Ejecutor: punto de carga. Uso: function dke:vfx/conv {c:"[r,g,b]"}.
particle minecraft:portal ~ ~ ~ 1.6 1.6 1.6 0.8 8 force @a[distance=..128]
particle minecraft:reverse_portal ~ ~ ~ 0.2 0.2 0.2 0.05 3 force @a[distance=..128]
$particle minecraft:dust{color:$(c),scale:1.6} ~ ~ ~ 0.7 0.7 0.7 0 4 force @a[distance=..128]

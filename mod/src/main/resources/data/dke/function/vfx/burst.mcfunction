# Ultimate v118: LIBRERIA: estallido de color: flash, dust $(c), end_rod y anillo en el suelo de radio $(r). Ejecutor: punto del estallido. Uso: function dke:vfx/burst {r:3,c:"[r,g,b]"}.
particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(c),scale:2.2} ~ ~0.6 ~ 0.8 0.6 0.8 0 30 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.6 ~ 0 0 0 0.25 14 force @a[distance=..128]
$function dke:vfx/gr_$(r) {c:"$(c)",s:1.6}

# Ultimate v121: destello final e implosion: flash, anillos blancos y rojos y estallido. Ejecutor: centro. Forzar: /function dke:force/ender_fission (o furious_fission)
particle minecraft:flash ~ ~ ~ 0 0 0 0 3 force @a[distance=..160]
function dke:vfx/burst {r:4,c:"[1.0,0.1,0.1]"}
function dke:vfx/ar_8 {c:"[1.0,1.0,1.0]",s:2.2}
function dke:vfx/ar_12 {c:"[1.0,0.1,0.1]",s:2.0}
execute positioned over motion_blocking run function dke:vfx/swave

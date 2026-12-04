# Ultimate v119: explosion del rayo del ghast: anillo rosa de radio 4 y humo de colores (efecto ligero porque se repite por tick). Ejecutor: punto de impacto. Forzar: /function dke:force/ghastmine
function dke:vfx/gr_4 {c:"[1.0,0.075,0.973]",s:1.2}
particle minecraft:dust{color:[0.55,0.1,0.6],scale:2.0} ~ ~0.8 ~ 1 0.5 1 0 4 force @a[distance=..160]
particle minecraft:entity_effect{color:[1.0,0.3,0.95,1.0]} ~ ~0.8 ~ 1 0.6 1 1 6 force @a[distance=..160]

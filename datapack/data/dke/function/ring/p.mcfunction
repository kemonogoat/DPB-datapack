# fuego morado REAL (illagerinvasion:magic_fire) en un punto del anillo; se repone cada tick en puntos al azar (anillo permanente)
setblock ~ ~ ~ illagerinvasion:magic_fire keep
particle minecraft:dust_color_transition{from_color:[0.72,0.1,1.0],to_color:[0.3,0.0,0.55],scale:1.2} ~ ~0.6 ~ 0.2 0.3 0.2 0 1 force @a[distance=..110]

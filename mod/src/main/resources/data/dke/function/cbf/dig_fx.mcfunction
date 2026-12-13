# Ultimate v220: efecto de excavar en el suelo (humo oscuro + chispas + sonido) / ejecutor: posicion del suelo / forzar: /function dke:force/chimera_fire
function dke:cbf/vfx {c:"smoke ~ ~0.3 ~ 3a2a22 3 8 40"}
function dke:cbf/vfx {c:"sparks ~ ~0.3 ~ ff7a1a 14 0.5 20"}
playsound minecraft:block.gravel.break hostile @a[distance=..64] ~ ~ ~ 2 0.6

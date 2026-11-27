# Ultimate v119: circulo de invocacion en la cima de la torre: anillos que suben y $(p). Ejecutor: blaze/breeze. Forzar: /function dke:force/sniper_tower
$function dke:vfx/ar_3 {c:"$(c)",s:1.6}
$execute positioned ~ ~1.5 ~ run function dke:vfx/ar_2 {c:"$(c)",s:1.2}
$particle minecraft:$(p) ~ ~0.5 ~ 1.2 0.2 1.2 0.03 4 force @a[distance=..160]
execute if score $stt dke.stw matches 1 run particle minecraft:end_rod ~ ~1 ~ 0 0 0 0.3 20 force @a[distance=..160]

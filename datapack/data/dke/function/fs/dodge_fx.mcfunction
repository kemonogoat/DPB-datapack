# Ultimate v119: rastro del dodge: anillo $(c) y estela en el dragon. Ejecutor: dragon. Forzar: /function dke:force/furious_shot
$particle minecraft:dust{color:$(c),scale:2.5} ~ ~1 ~ 2.5 1.5 2.5 0 10 force @a[distance=..160]
$particle minecraft:$(p) ~ ~1 ~ 2 1 2 0.02 6 force @a[distance=..160]
$function dke:vfx/ar_4 {c:"$(h)",s:1.6}

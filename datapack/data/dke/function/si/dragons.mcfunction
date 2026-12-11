# DPB mod 1.0.10: 2 dragones blancos de luz, uno a cada lado, brotan del suelo, se forman por etapas (dibujo capturas/dragones.png) y vuelan en arco al punto donde sale el huevo (70 ticks = 3,5 s, los dibuja el mod: IntroFx) / ejecutor: servidor (si/run, t-28) / forzar: function dke:force/summon_intro
execute as @e[type=minecraft:marker,tag=dke.si.c,limit=1] run dpbvfx figure @s dragons 1 0 70

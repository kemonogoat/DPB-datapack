# DPB mod 1.0: ISLA JARDIN: REINICIO DE LA ISLA (Java: dpb.island.IslandService.reset): quita el dragon, pilares sin cristales, pincho con el portal apagado, plataforma de llegada y jardin nuevo; pone $init dke.isl 4 / ejecutor: cualquiera / forzar: /dpb reset island
execute in minecraft:the_end run kill @e[type=#dke:isl_animals,x=0,y=60,z=0,distance=..170]
dpbhook island reset

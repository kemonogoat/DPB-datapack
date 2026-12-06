# Ultimate v210: REGENERACION DEL TERRENO: clone masked de la copia a la isla + particulas / ejecutor: servidor (desde rg/restore) / forzar: /function dke:force/regen_tnt
$execute in minecraft:the_end run clone $(sx1) $(y1) $(z1) $(sx2) $(y2) $(z2) $(x1) $(y1) $(z1) masked
$execute in minecraft:the_end run particle minecraft:reverse_portal $(x1) $(y1) $(z1) 2 2 2 0.05 40 normal

# DPB mod 1.0.69: ATAQUE FURIOUS BLAST | Prime (fase 3), FURIOUS | id 30
# DPB mod 1.0.69: ATAQUE que hace: BLAST con suelo de obsidiana agrietada que quema y minas en cada impacto / ejecutor: dragon / forzar: /dpb attack furious_blast
# Ultimate v129: FURIOUS BLAST (id 30): el BLAST original (dke:lzr/*) con $fur dke.lzr = 1; en cada impacto suelo de obsidiana con grietas que queman y minas de Mines Blaze. Ejecutor: dragon. Forzar: /function dke:force/furious_blast
execute if score $act dke.lzr matches 1 run return 0
scoreboard players set $fur dke.lzr 1
function dke:lzr/start
execute unless score $act dke.lzr matches 1 run scoreboard players set $fur dke.lzr 0

# Ultimate v89: en Set of Fools (fase 0) el nombre va con la fuente invisible dke:blank (antes texto vacio, y la barra vanilla podia mostrar "Ender Dragon"). Ejecutor: dragon. Forzar: automatico cada segundo
# Nombre del dragon (la barra vanilla usa el CustomName) y de la barra de color. Se reaplica cada segundo.
execute if score @s dke.phase matches 0 run data modify entity @s CustomName set value '{"font":"dke:blank","text":"Set of Fools"}'
# DPB mod 1.0: con la raid en curso la barra dice la oleada (DPB mod 1.0.2g: entre oleadas solo "Raid", sin "Descanso") / ejecutor: dragon / forzar: automatico
execute if score $bars dke.compat matches 1 if score @s dke.phase matches 0 unless score $rd dke.raid matches 1 run bossbar set dke:phase name {"text":"Set of Fools","color":"#D8B4FE"}
execute if score $bars dke.compat matches 1 if score @s dke.phase matches 0 if score $rd dke.raid matches 1 if score $rt dke.raid matches -1 run bossbar set dke:phase name [{"text":"Raid · Oleada ","color":"#FF6B6B"},{"score":{"name":"$rw","objective":"dke.raid"}},{"text":"/7"}]
execute if score $bars dke.compat matches 1 if score @s dke.phase matches 0 if score $rd dke.raid matches 1 unless score $rt dke.raid matches -1 run bossbar set dke:phase name {"text":"Raid","color":"#FFB4B4"}
execute if score @s dke.phase matches 1 run data modify entity @s CustomName set value '{"font":"dke:blank","text":"Chaos Prison","color":"#D8B4FE"}'
execute if score $bars dke.compat matches 1 if score @s dke.phase matches 1 run bossbar set dke:phase name {"text":"Chaos Prison","color":"#D8B4FE"}
execute if score @s dke.phase matches 3 run data modify entity @s CustomName set value '{"font":"dke:blank","text":"Ender Dragon Prime","color":"#8E24FF","bold":true}'
execute if score $bars dke.compat matches 1 if score @s dke.phase matches 3 run bossbar set dke:phase name {"text":"Ender Dragon Prime","color":"#8E24FF","bold":true}
execute if score @s dke.phase matches 4 run data modify entity @s CustomName set value '{"font":"dke:blank","text":"The Final Roar","color":"dark_purple","bold":true}'
execute if score $bars dke.compat matches 1 if score @s dke.phase matches 4 run bossbar set dke:phase name {"text":"The Final Roar","color":"dark_purple","bold":true}

# v199: el dragon lleva su nombre real (el resourcepack/ETF elige modelo y textura por nombre: *Prison, *Prime, *Roar) pero escrito con la fuente invisible dke:blank, asi la barra vanilla (transparente) no muestra texto; el nombre visible es el de la barra propia dke:phase

# durante el dialogo (dke.seq>=1) sin nombre -> modelo/textura vanilla
execute if score @s dke.seq matches 1.. run data modify entity @s CustomName set value '{"text":""}'
execute unless score @s dke.phase matches 0..1 unless score @s dke.phase matches 3 unless score @s dke.seq matches 1.. run data modify entity @s Silent set value 0b
# v212: en Ender Dragon Prime el dragon va Silent (quita el rugido ambiente cliente); p2/ambient lo repone al 40 % de frecuencia y 50 % de volumen
execute if score @s dke.phase matches 3 run data modify entity @s Silent set value 1b

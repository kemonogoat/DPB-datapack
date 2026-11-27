# Ultimate v117: quita el MODO TEST: vuelven los ataques automaticos. Ejecutor: cualquiera. Activar: /function dke:test/on (o test/toggle), quitar: /function dke:test/off
scoreboard players set $test dke.compat 0
tellraw @a [{"text":"[DKE] ","color":"dark_purple"},{"text":"Modo test DESACTIVADO: vuelven los ataques automaticos.","color":"gray"}]

# Ultimate v117: alterna el MODO TEST. Ejecutor: cualquiera. Activar: /function dke:test/on (o test/toggle), quitar: /function dke:test/off
execute if score $test dke.compat matches 1 run return run function dke:test/off
function dke:test/on

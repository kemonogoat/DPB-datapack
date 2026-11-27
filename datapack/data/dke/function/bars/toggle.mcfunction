# Ultimate v89: activa/desactiva las barras de vida invisibles (dke:phase, dke:raid). Si se ven, las oculta; si no, las muestra (modo manual). Ejecutor: jugador. Forzar: este comando
execute if score $bars dke.compat matches 1 run return run function dke:bars/off
function dke:bars/on

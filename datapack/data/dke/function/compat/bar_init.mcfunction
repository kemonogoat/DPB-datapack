# Ultimate v89: crea las barras y deja el modo de barras en automatico si no estaba puesto ($barm). Ejecutor: global (load). Forzar: /reload
execute unless score $barm dke.compat matches 0..2 run scoreboard players set $barm dke.compat 0
# Barras propias. v-ultimate: dke:phase y dke:raid se crean YA y se reparten a todos los jugadores cada tick (bar_keep), siempre en color rosa+vacio cuando no se usan (el rosa es transparente en el resourcepack).
# Asi llegan al cliente ANTES que la barra invisible del dragon vanilla y quedan arriba, sin hueco.
bossbar add dke:phase {"text":""}
bossbar add dke:raid {"text":""}
bossbar set dke:raid max 1
function dke:compat/bar_hide
function dke:compat/raid_bar_hide
scoreboard players set $dke.colorbar dke.compat 1
function dke:compat/bar_keep

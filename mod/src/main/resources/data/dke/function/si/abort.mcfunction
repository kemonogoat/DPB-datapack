# Ultimate v184: aparecio un dragon por otro lado: se cancela la animacion / ejecutor: servidor (si/run) / forzar: function dke:si/abort
function dke:si/kill
scoreboard players set $si dke.si 0
scoreboard players set $go dke.si 0
stopsound @a music dke:music.si_p1
stopsound @a music dke:music.si_p2
# DPB mod 1.0.2: la camara cinematografica vuelve ya a cada jugador / forzar: function dke:si/abort
dpbvfx cinestop @a

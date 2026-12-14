# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# Ultimate v122: el kanji se deshace en ceniza los ultimos 24 ticks y se dispersa al terminar. Ejecutor: marcador dke.ds.kj. Forzar: /function dke:force/deathstrike
execute if score $dsp dke.sq matches 1..24 run function dke:ds/ash_p

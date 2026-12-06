# Ultimate v210: REGENERACION DEL TERRENO: cuenta atras de una zona rota; a los 20 s la regenera / ejecutor: marcador dke.rgr / forzar: /function dke:force/regen_tnt
scoreboard players remove @s dke.rg 1
execute if score @s dke.rg matches ..0 at @s run function dke:rg/restore

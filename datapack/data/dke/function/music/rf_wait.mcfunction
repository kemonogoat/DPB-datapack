# 8 s de oscuridad en silencio; luego vuelve la musica de la fase (p1_pre)
scoreboard players add $pmt dke.compat 1
execute if score $pmt dke.compat matches 160.. run scoreboard players reset @a dke.pmh
execute if score $pmt dke.compat matches 160.. run scoreboard players set $pmn dke.compat 1

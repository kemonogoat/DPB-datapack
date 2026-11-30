# Ultimate v162: apaga el ambiente; si empieza Set of Fools ($pmn 1, o aparece el dragon nuevo con $p1on 1) welcome NO se corta y se conserva dke.ma (p1s/begin lo pasa a dke.pmh) / ejecutor: servidor / forzar: function dke:music/ambient_off
scoreboard players set #keep dke.compat 0
execute if score $pmn dke.compat matches 1 run scoreboard players set #keep dke.compat 1
execute if score $md dke.compat matches 1 if score $mdone dke.compat matches 0 if score $p1on dke.compat matches 1 run scoreboard players set #keep dke.compat 1
execute if score #keep dke.compat matches 0 run stopsound @a * dke:music.p1_pre
execute if score #keep dke.compat matches 0 run scoreboard players reset @a dke.ma
scoreboard players set $amb dke.compat 0

# Descanso de 10 s tras la hiper carga: $big=1 mantiene torres y pasivos pausados; cycle no inicia ataques
scoreboard players remove $hr dke.f1 1
execute if score $hr dke.f1 matches ..0 run scoreboard players set $big dke.f1 0
execute if score $hr dke.f1 matches ..0 run scoreboard players set $c dke.f1 20
execute if score $hr dke.f1 matches ..0 run scoreboard players operation $tc dke.f1 = $tcv dke.f1

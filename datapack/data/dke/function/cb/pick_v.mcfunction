execute store result score $ra dke.cb run random value 0..7
execute if score $ra dke.cb matches 0 run scoreboard players set $vx dke.cb 0
execute if score $ra dke.cb matches 1 run scoreboard players set $vx dke.cb 1
execute if score $ra dke.cb matches 2 run scoreboard players set $vx dke.cb 3
execute if score $ra dke.cb matches 3 run scoreboard players set $vx dke.cb 4
execute if score $ra dke.cb matches 4 run scoreboard players set $vx dke.cb 6
execute if score $ra dke.cb matches 5 run scoreboard players set $vx dke.cb 9
execute if score $ra dke.cb matches 6 run scoreboard players set $vx dke.cb 8
execute if score $ra dke.cb matches 7 run scoreboard players set $vx dke.cb 10

# reinicio completo (al empezar/terminar fase 3, force/stop, muerte del dragon)
execute if score $st dke.cb matches 1.. run function dke:cb/end
function dke:cb/mus_end
execute if score $dhid dke.cb matches 1 run function dke:cb/dr_show
scoreboard players set $st dke.cb 0
scoreboard players set $done dke.cb 0
scoreboard players set $rs dke.cb 0
scoreboard players set $pend dke.cb 0

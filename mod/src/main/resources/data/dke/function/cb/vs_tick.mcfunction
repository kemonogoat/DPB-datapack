# Ultimate v217: multiplicador de velocidad del vuelo (mod DPB AI) ($vm, %): cada 15 s (300 ticks) se elige al azar mitad (50, 15 s), doble (200, 1 s), triple (300, 1 s) o cuadruple (400, 5 s), distinto del anterior; despues de doble/triple/cuadruple vuelve la velocidad normal (100) hasta completar los 15 s
scoreboard players add $vsw dke.cb 1
execute if score $vsw dke.cb matches 300.. run function dke:cb/vs_pick
execute if score $vsw dke.cb matches 20 if score $vm dke.cb matches 200..300 run function dke:cb/vs_norm
execute if score $vsw dke.cb matches 100 if score $vm dke.cb matches 400.. run function dke:cb/vs_norm

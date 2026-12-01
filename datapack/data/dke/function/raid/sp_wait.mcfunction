# Ultimate v172: rayo de aparicion esperando a la particula del pincho: cuenta; a los 30 ticks se suelta solo (seguro) / ejecutor: marcador dke.rsb con dke.rsw / forzar: automatico (raid/sp_tick)
scoreboard players add @s dke.rpt 1
execute if score @s dke.rpt matches 30.. run function dke:raid/sp_go

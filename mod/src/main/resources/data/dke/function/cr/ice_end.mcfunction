# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
kill @e[type=minecraft:item_display,tag=dke.cr.h,distance=..4]
scoreboard players set @s dke.crw 0
scoreboard players operation @s dke.crm = @s dke.crn
scoreboard players operation @s dke.crm %= $4 dke.cr
execute if score @s dke.crm matches 1..3 run scoreboard players set @s dke.crs 2
execute if score @s dke.crm matches 0 run scoreboard players set @s dke.crs 5
execute if score @s dke.crm matches 0 if score @s dke.crn matches 12.. run scoreboard players set @s dke.crs 6
# v283 SNIPER TOWER: tras la 10.a rafaga muere
execute if entity @s[tag=dke.st] if score @s dke.crn matches 10.. run scoreboard players set @s dke.crs 6
execute if score @s dke.crs matches 5 run dpbhook dset invul 1

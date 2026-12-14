# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# v58 ejecutor: mob de Crystal Raid. Inmune a cualquier dano que no venga de un jugador (ataques del dragon, torres, explosiones...): si la vida baja sin marca de jugador (dke.crph), se restaura
execute store result score @s dke.crh run dpbhook dget health 1
execute if score @s dke.crh matches ..999 unless score @s dke.crph matches 1.. run data modify entity @s Health set value 1000f
execute if score @s dke.crph matches 1.. run scoreboard players remove @s dke.crph 1

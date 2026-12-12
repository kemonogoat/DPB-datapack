# SONIC BOOM sin solapar: si ya sono uno en los ultimos 3 ticks (en cualquier ataque, torres o dragon) no suena otro
execute if score $sb dke.sfx matches 1.. run return 0
scoreboard players set $sb dke.sfx 3
playsound minecraft:entity.warden.sonic_boom hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3.5 0.85 1

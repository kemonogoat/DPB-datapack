data modify storage dke:compat ender_target set from entity @s AngryAt
execute store success score #diff dke.compat run data modify storage dke:compat ender_target set from storage dke:compat dragon_uuid
execute if score #diff dke.compat matches 0 run data modify entity @s AngerTime set value 1



fill ~ ~2 ~ ~ ~-2 ~ air replace iron_bars


particle block{block_state:"minecraft:iron_bars"} ~ ~ ~ .5 1 .5 0 75 force @a[distance=..128]

playsound block.chain.break block @a[distance=..128] ~ ~ ~ 2.8 .6
playsound block.chain.break block @a[distance=..128] ~ ~ ~ 2.8 2
playsound entity.generic.explode block @a[distance=..128] ~ ~ ~ 2.8 1.2
particle explosion ~ ~ ~ 1 1 1 0 2 force @a[distance=..128]
particle dragon_breath ~ ~ ~ 0 0 0 .2 25 force @a[distance=..128]
particle large_smoke ~ ~ ~ 0 0 0 .2 5 force @a[distance=..128]
particle flash ~ ~ ~ 0 0 0 .2 2 force @a[distance=..128]

kill @s
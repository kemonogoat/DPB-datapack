# DPB mod 1.0.44: dragon de Chaos Prison durante su muerte vanilla: visible, mudo, quieto y subiendo 0,1 bloques por tick (como la muerte vanilla) / ejecutor: el dragon (compat/seq_dragon_hold) / forzar: /dpb skip chaos
data modify entity @s Invisible set value 0b
dpbhook dset silent 1
execute at @s run tp @s ~ ~0.1 ~

# v96: flash "el doble de grande". El comando particle no permite escalar el flash (tamano fijo del cliente), asi que se lanzan 5 flashes solapados: centro + 4 a 3,5 bloques en el plano de la figura (^izq / ^arriba). Ejecutor: marcador de la figura.
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
particle minecraft:flash ^3.5 ^ ^ 0 0 0 0 1 force @a[distance=..128]
particle minecraft:flash ^-3.5 ^ ^ 0 0 0 0 1 force @a[distance=..128]
particle minecraft:flash ^ ^3.5 ^ 0 0 0 0 1 force @a[distance=..128]
particle minecraft:flash ^ ^-3.5 ^ 0 0 0 0 1 force @a[distance=..128]

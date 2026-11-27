# LOG de ARREGLOS del datapack v115 → v116 (para pasarlos a otra versión)

Cada arreglo dice **qué problema había**, **qué archivos toca** y **cómo aplicarlo**:

- **NUEVO** → copiar el archivo entero (está completo aquí abajo).
- **MODIFICADO** → aplicar el diff (`-` línea que se quita, `+` línea que se pone). Si la otra versión cambió ese archivo, aplicar solo las líneas `+`/`-` a mano.

Atajo: `v115_a_v116_datapack.patch` (junto a este archivo) tiene todo junto. En la carpeta del datapack de la otra versión: `patch -p2 --dry-run < v115_a_v116_datapack.patch` (si no da errores, quitar `--dry-run`). Lo que falle, aplicarlo a mano con este log.

Rutas relativas a la carpeta del datapack (`data/...`).

## 1. Barras de vida arriba sin hueco

**Problema / arreglo:** La barra vanilla del dragón y `true_ending:extra_health` son rosas (transparentes en el resourcepack) pero ocupan sitio. El cliente apila las barras en el orden en que le llegan: si `dke:phase`/`dke:raid` se le quitan al jugador y se vuelven a dar, quedan DEBAJO de la invisible → hueco. Arreglo: las barras propias nunca sueltan jugadores (ocultar = rosa + sin nombre) y `extra_health` nunca tiene jugadores.

**Cómo aplicarlo:** Comprobar en la otra versión: que NINGUNA función haga `bossbar set dke:phase players` / `dke:raid players` vacío ni `true_ending:extra_health players @a...` (buscar con `grep -rn "bossbar set .* players" data/`). Si ya estás en el End al instalarlo, salir y volver al mundo una vez.

### MODIFICADO `data/dke/function/compat/bar_keep.mcfunction`

```diff
@@ -1,2 +1,5 @@
 # Ultimate v89: barras propias (dke:phase, dke:raid) visibles solo si toca. $barm dke.compat: 0 = automatico (por defecto: ocultas hasta que empieza la pelea al disparar al shulker), 1 = siempre visibles, 2 = siempre ocultas. $bars = estado actual (1 visibles). Ejecutor: global, cada tick desde compat/phase_tick. Forzar: /function dke:bars/toggle (o bars/on, bars/off, bars/auto)
+# v116 (barras arriba sin hueco): las barras propias NUNCA sueltan a los jugadores. Antes se vaciaban fuera de la pelea y, al volver a llenarse, el cliente las ponia DEBAJO de la barra invisible del dragon vanilla (rosa transparente) => hueco arriba.
+# Ahora se reparten a todos siempre (llegan al cliente al entrar al mundo, antes que la del dragon) y "ocultar" = rosa + sin nombre. La barra vanilla queda la ultima: su hueco cae debajo y no se ve.
+execute store result score $barsp dke.compat run scoreboard players get $bars dke.compat
 scoreboard players set $bars dke.compat 0
@@ -4,6 +7,9 @@ execute if score $barm dke.compat matches 0 unless score $p1w dke.compat matches
 execute if score $barm dke.compat matches 1 run scoreboard players set $bars dke.compat 1
-execute if score $bars dke.compat matches 1 run bossbar set dke:phase players @a
-execute if score $bars dke.compat matches 1 run bossbar set dke:raid players @a
-execute if score $bars dke.compat matches 0 run bossbar set dke:phase players
-execute if score $bars dke.compat matches 0 run bossbar set dke:raid players
-execute if score $bars dke.compat matches 0 run bossbar set true_ending:extra_health players
+bossbar set dke:phase players @a
+bossbar set dke:raid players @a
+# la barra extra de True Ending es rosa (invisible) y solo ocupaba un hueco: no se reparte nunca (su valor se sigue calculando)
+bossbar set true_ending:extra_health players
+execute if score $bars dke.compat matches 0 run function dke:compat/bar_hide
+execute if score $bars dke.compat matches 0 run function dke:compat/raid_bar_hide
+# al pasar de oculto a visible se aplica ya el nombre/color (sin esperar al siguiente segundo)
+execute if score $bars dke.compat matches 1 unless score $barsp dke.compat matches 1 run function dke:compat/bar_reveal
```

### NUEVO `data/dke/function/compat/bar_reveal.mcfunction`

```mcfunction
# v116: las barras pasan de ocultas a visibles: nombre, color y estilo al instante. Ejecutor: global (compat/bar_keep)
execute as @e[type=minecraft:ender_dragon,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] run function dke:compat/phase_name
execute as @e[type=minecraft:ender_dragon,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] run function dke:compat/bar_show
# raid en curso / Chimera Blaze: restaura su barra (mientras estaba oculta se borraba cada tick)
execute if score $rd dke.raid matches 1 run bossbar set dke:raid name {"text":"Set of Fools - Raid","color":"red"}
execute if score $rd dke.raid matches 1 run bossbar set dke:raid color red
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run bossbar set dke:raid name {"text":"CHIMERA BLAZE","color":"red","bold":true}
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run bossbar set dke:raid color red
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run bossbar set dke:raid max 500
```

### MODIFICADO `data/dke/function/compat/phase_bar.mcfunction`

```diff
@@ -3,2 +3,2 @@ execute store result bossbar dke:phase value run data get entity @s Health
 execute if score 20tick trueEnding_clock matches 1 run function dke:compat/phase_name
-execute if score 20tick trueEnding_clock matches 1 run function dke:compat/bar_show
+execute if score $bars dke.compat matches 1 if score 20tick trueEnding_clock matches 1 run function dke:compat/bar_show
```

### MODIFICADO `data/dke/function/compat/phase_name.mcfunction`

```diff
@@ -3,9 +3,9 @@
 execute if score @s dke.phase matches 0 run data modify entity @s CustomName set value '{"font":"dke:blank","text":"Set of Fools"}'
-execute if score @s dke.phase matches 0 run bossbar set dke:phase name {"text":"Set of Fools","color":"#D8B4FE"}
+execute if score $bars dke.compat matches 1 if score @s dke.phase matches 0 run bossbar set dke:phase name {"text":"Set of Fools","color":"#D8B4FE"}
 execute if score @s dke.phase matches 1 run data modify entity @s CustomName set value '{"font":"dke:blank","text":"Chaos Prison","color":"#D8B4FE"}'
-execute if score @s dke.phase matches 1 run bossbar set dke:phase name {"text":"Chaos Prison","color":"#D8B4FE"}
+execute if score $bars dke.compat matches 1 if score @s dke.phase matches 1 run bossbar set dke:phase name {"text":"Chaos Prison","color":"#D8B4FE"}
 execute if score @s dke.phase matches 3 run data modify entity @s CustomName set value '{"font":"dke:blank","text":"Ender Dragon Prime","color":"#8E24FF","bold":true}'
-execute if score @s dke.phase matches 3 run bossbar set dke:phase name {"text":"Ender Dragon Prime","color":"#8E24FF","bold":true}
+execute if score $bars dke.compat matches 1 if score @s dke.phase matches 3 run bossbar set dke:phase name {"text":"Ender Dragon Prime","color":"#8E24FF","bold":true}
 execute if score @s dke.phase matches 4 run data modify entity @s CustomName set value '{"font":"dke:blank","text":"The Final Roar","color":"dark_purple","bold":true}'
-execute if score @s dke.phase matches 4 run bossbar set dke:phase name {"text":"The Final Roar","color":"dark_purple","bold":true}
+execute if score $bars dke.compat matches 1 if score @s dke.phase matches 4 run bossbar set dke:phase name {"text":"The Final Roar","color":"dark_purple","bold":true}
```

### MODIFICADO `data/true_ending/function/boss/a_main.mcfunction`

```diff
@@ -17,3 +17,3 @@ execute if score dragonhealth trueEnding_settings matches 1025.. if score @s tru
 execute if score @s trueEnding_health_extra matches ..0 run bossbar set true_ending:extra_health players
-execute if score 20tick trueEnding_clock matches 1 if score @s trueEnding_health_extra matches 1.. positioned 0 80 0 run bossbar set true_ending:extra_health players @a[distance=..180]
+execute if score 20tick trueEnding_clock matches 1 if score @s trueEnding_health_extra matches 1.. positioned 0 80 0 run bossbar set true_ending:extra_health players
```

### MODIFICADO `data/true_ending/function/boss/init/1024_2048_make_bossbars_proportionate.mcfunction`

```diff
@@ -20,3 +20,3 @@ execute store result bossbar true_ending:extra_health max run scoreboard players
 bossbar set true_ending:extra_health visible true
-execute positioned 0 80 0 run bossbar set true_ending:extra_health players @a[distance=..128]
+execute positioned 0 80 0 run bossbar set true_ending:extra_health players
```

### MODIFICADO `data/true_ending/function/boss/init/2048_above.mcfunction`

```diff
@@ -15,3 +15,3 @@ execute store result bossbar true_ending:extra_health max run scoreboard players
 bossbar set true_ending:extra_health visible true
-execute positioned 0 80 0 run bossbar set true_ending:extra_health players @a[distance=..128]
+execute positioned 0 80 0 run bossbar set true_ending:extra_health players
```

## 2. Balas de shulker rectas (sin pared)

**Problema / arreglo:** Antes: anillo de 12-13 `shulker_bullet` teledirigidas (zigzag, pared). Ahora: racimo de 12 balas entre el dragón y un jugador; cada una espera 0..44 ticks y sale recta (sin `Target`, `NoGravity`) a 0,8 bloques/tick.

**Cómo aplicarlo:** Necesita: objetivos `dke.sbd` y `dke.sbl` en `load`, y la línea `execute if entity @e[type=minecraft:shulker_bullet,tag=dke.sb,limit=1] run function dke:sb/tick` en un tick global (aquí `compat/phase_tick`). Para usarlo en cualquier otro ataque: `function dke:sb/volley {d:<distancia>,h:<altura>}` desde la posición del dragón; luego `tag @e[type=minecraft:shulker_bullet,tag=dke.sbn] remove dke.sbn`.

### NUEVO `data/dke/function/sb/volley.mcfunction`

```mcfunction
# v116 BALAS DE SHULKER RECTAS. Sustituye al anillo de 12 balas teledirigidas (hacian una "pared" y zigzagueaban).
# Ejecutor: cualquiera, en la posicion de origen (dragon / centro). Macro: d = distancia del racimo al origen, h = altura.
# Se forma un racimo de 12 balas entre el origen y un jugador al azar (fuera del hitbox del dragon) y se disparan UNA A UNA (cada 4 ticks) en linea recta al jugador.
$execute facing entity @r[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] feet rotated ~ 0 positioned ^ ^$(h) ^$(d) run function dke:sb/ring
```

### NUEVO `data/dke/function/sb/ring.mcfunction`

```mcfunction
# v116: 12 balas en circulo (radio 2) mirando al jugador; retraso 0,4..44 ticks (dke.sbd). Ejecutor: posicion del racimo (sb/volley)
scoreboard players set $sbd dke.compat 0
execute positioned ^2.0 ^0.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^1.73 ^1.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^1.0 ^1.73 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^0.0 ^2.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-1.0 ^1.73 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-1.73 ^1.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-2.0 ^0.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-1.73 ^-1.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-1.0 ^-1.73 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-0.0 ^-2.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^1.0 ^-1.73 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^1.73 ^-1.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
particle minecraft:reverse_portal ~ ~ ~ 1.5 1.5 1.5 0.05 40 force @a[distance=..96]
playsound minecraft:entity.shulker.open hostile @a[distance=..80] ~ ~ ~ 2 0.8
```

### NUEVO `data/dke/function/sb/spawn.mcfunction`

```mcfunction
# v116: una bala quieta (sin objetivo = sin homing, sin gravedad) que espera $sbd ticks antes de salir recta. Queda con la etiqueta dke.sbn hasta que el que llama la quita.
summon minecraft:shulker_bullet ~ ~ ~ {NoGravity:1b,Invulnerable:1b,Steps:0,Motion:[0.0d,0.0d,0.0d],Tags:["dke.bullet","dke.entity","dke.requires_dragon","dke.sb","dke.sbn","dke.sbnew"]}
scoreboard players operation @e[type=minecraft:shulker_bullet,tag=dke.sbnew] dke.sbd = $sbd dke.compat
scoreboard players set @e[type=minecraft:shulker_bullet,tag=dke.sbnew] dke.sbl 0
tag @e[type=minecraft:shulker_bullet,tag=dke.sbnew] remove dke.sbnew
```

### NUEVO `data/dke/function/sb/tick.mcfunction`

```mcfunction
# v116: balas rectas (dke.sb). Ejecutor: global, cada tick desde compat/phase_tick (solo si hay alguna)
execute as @e[type=minecraft:shulker_bullet,tag=dke.sb] at @s run function dke:sb/step
```

### NUEVO `data/dke/function/sb/step.mcfunction`

```mcfunction
# ejecutor: bala dke.sb. dke.sbd = ticks que faltan para salir (-1 = ya en vuelo), dke.sbl = ticks de vida (15 s maximo)
scoreboard players add @s dke.sbl 1
execute if score @s dke.sbl matches 300.. run return run kill @s
execute if score @s dke.sbd matches 1.. run return run scoreboard players remove @s dke.sbd 1
execute if score @s dke.sbd matches 0 run function dke:sb/launch
```

### NUEVO `data/dke/function/sb/launch.mcfunction`

```mcfunction
# ejecutor: bala, en su posicion. Elige un jugador al azar y sale en linea recta hacia sus ojos a 0,8 bloques/tick (Motion calculado con un marcador en 0 0 0)
scoreboard players set @s dke.sbd -1
tag @r[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] add dke.sbt
execute unless entity @a[tag=dke.sbt,limit=1] run return run kill @s
execute unless entity @e[type=minecraft:marker,tag=dke.sbv,limit=1] run summon minecraft:marker 0.0 0.0 0.0 {Tags:["dke.sbv"]}
execute facing entity @a[tag=dke.sbt,limit=1] eyes positioned 0.0 0.0 0.0 run tp @e[type=minecraft:marker,tag=dke.sbv,limit=1] ^ ^ ^0.8
data modify entity @s Motion set from entity @e[type=minecraft:marker,tag=dke.sbv,limit=1] Pos
tag @a[tag=dke.sbt] remove dke.sbt
playsound minecraft:entity.shulker.shoot hostile @a[distance=..64] ~ ~ ~ 1.5 1.1
particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.03 5 force @a[distance=..64]
```

### MODIFICADO `data/dke/function/f1/bullets.mcfunction`

```diff
@@ -1,17 +1,7 @@
 # Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
-# 12 balas de shulker en anillo (radio 16, +4 de altura: fuera del hitbox del dragon) hacia jugadores al azar. Sin sonido de disparo.
+# v116: 12 balas de shulker RECTAS hacia el jugador (dke:sb/*), una cada 4 ticks, desde un racimo a 16 bloques y +4 de altura (fuera del hitbox del dragon). Antes: anillo teledirigido (pared).
 function dke:fx/cp/void
-execute rotated ~0 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~30 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~60 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~90 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~120 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~150 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~180 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~210 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~240 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~270 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~300 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~330 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute as @e[type=minecraft:shulker_bullet,tag=dke.bullet] run data modify entity @s Target set from entity @a[limit=1,sort=random,gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] UUID
+function dke:sb/volley {d:16,h:4}
+tag @e[type=minecraft:shulker_bullet,tag=dke.sbn] add dke.fxt
+tag @e[type=minecraft:shulker_bullet,tag=dke.sbn] remove dke.sbn
 execute unless entity @a[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] run kill @e[type=minecraft:shulker_bullet,tag=dke.bullet]
```

### MODIFICADO `data/dke/function/dragons/shared_behavior/attack_generic/summon_shulker_bullets.mcfunction`

```diff
@@ -1,17 +1,5 @@
+# v116: 12 balas de shulker RECTAS hacia el jugador (dke:sb/*), una cada 4 ticks, desde un racimo a 10 bloques del dragon. Antes: anillo de 13 teledirigidas (pared).
 playsound entity.shulker.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3.5 0.85 1
-execute rotated ~0 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~30 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~60 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~90 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~120 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~150 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~180 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~210 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~240 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~270 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~300 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~330 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute rotated ~360 0 run summon shulker_bullet ^ ^ ^10 {Steps:128,Tags:[dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
-execute as @e[tag=dke.bullet] at @s run data modify entity @s Target set from entity @a[limit=1,sort=random,gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] UUID
-# v9: si no hay jugador al que apuntar, las balas se eliminan (no van rectas sin objetivo)
+function dke:sb/volley {d:10,h:0}
+tag @e[type=minecraft:shulker_bullet,tag=dke.sbn] remove dke.sbn
 execute unless entity @a[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] run kill @e[type=minecraft:shulker_bullet,tag=dke.bullet]
```

### MODIFICADO `data/dke/function/compat/phase_tick.mcfunction`

```diff
@@ -9,2 +9,4 @@ execute as @e[type=minecraft:ender_dragon,tag=dke.phase_init,tag=!trueEnding_mir
 function dke:compat/bar_keep
+# v116: balas de shulker rectas
+execute if entity @e[type=minecraft:shulker_bullet,tag=dke.sb,limit=1] run function dke:sb/tick
 execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] run function dke:compat/bar_hide
```

### MODIFICADO `data/dke/function/load.mcfunction`

```diff
@@ -233,2 +233,6 @@ scoreboard players set $L dke.p1s 80
 scoreboard objectives add dke.pmh dummy
+scoreboard objectives add dke.sbd dummy
+scoreboard objectives add dke.sbl dummy
+# v116: salida del mundo (para relanzar la musica al volver)
+scoreboard objectives add dke.left minecraft.custom:minecraft.leave_game
 scoreboard players set $pml1 dke.compat 2585
```

## 3. Música: zona más grande (±192) en vez de ±100

**Problema / arreglo:** La plataforma de llegada está en x=100 y el predicado de música era ±100: al moverte por el borde la pista se paraba y volvía a empezar. Arreglo: predicado nuevo `dke:music_zone` y en TODAS las funciones de música `predicate=dke:dragon_lair` → `predicate=dke:music_zone` (y `!dke:dragon_lair` → `!dke:music_zone`).

**Cómo aplicarlo:** En otra versión basta con: copiar `predicate/music_zone.json` y ejecutar en la carpeta del datapack:

```
sed -i 's/predicate=!dke:dragon_lair/predicate=!dke:music_zone/g; s/predicate=dke:dragon_lair/predicate=dke:music_zone/g' \
  data/dke/function/music/*.mcfunction data/dke/function/cb/mus_*.mcfunction data/dke/function/p1s/sting.mcfunction
```

y en `compat/seq_run` solo la línea del `playsound dke:music.trial_intro`. NO cambiar `dragon_lair` en el resto (es la zona de juego).

### NUEVO `data/dke/predicate/music_zone.json`

```mcfunction
{
  "condition": "minecraft:entity_properties",
  "entity": "this",
  "predicate": {
    "location": {
      "position": {
        "x": { "min": -192, "max": 192 },
        "z": { "min": -192, "max": 192 }
      },
      "dimension": "minecraft:the_end"
    }
  }
}
```

### MODIFICADO `data/dke/function/music/final_run.mcfunction`

```diff
@@ -1,3 +1,3 @@
-execute as @a[predicate=dke:dragon_lair] run function dke:music/final_player
-execute as @a[predicate=!dke:dragon_lair,scores={dke.mf=0..}] run function dke:music/final_leave
+execute as @a[predicate=dke:music_zone] run function dke:music/final_player
+execute as @a[predicate=!dke:music_zone,scores={dke.mf=0..}] run function dke:music/final_leave
 execute store success score $m34 dke.compat if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4,dke.seq=0}]
```

### MODIFICADO `data/dke/function/music/inter_play.mcfunction`

```diff
@@ -1,2 +1,2 @@
 scoreboard players set $ist dke.compat 0
-execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.inter music @s ~ ~ ~ 1 1 1
+execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.inter music @s ~ ~ ~ 1 1 1
```

### MODIFICADO `data/dke/function/music/p1m_tick.mcfunction`

```diff
@@ -10,3 +10,3 @@ execute if score $pmn dke.compat matches 11 run function dke:music/rf_tick
 execute if score $pmn dke.compat matches 12 run function dke:music/rf_wait
-execute as @a[predicate=dke:dragon_lair] run function dke:music/p1m_player
-execute as @a[predicate=!dke:dragon_lair,scores={dke.pmh=0..}] run function dke:music/p1m_leave
+execute as @a[predicate=dke:music_zone] run function dke:music/p1m_player
+execute as @a[predicate=!dke:music_zone,scores={dke.pmh=0..}] run function dke:music/p1m_leave
```

### MODIFICADO `data/dke/function/music/pf_tick.mcfunction`

```diff
@@ -2,4 +2,4 @@
 scoreboard players add $pmt dke.compat 1
-execute as @a[predicate=dke:dragon_lair,tag=!dke.pfd] run function dke:music/pf_player
-execute unless entity @a[predicate=dke:dragon_lair,tag=!dke.pfd] run scoreboard players add $pfw dke.compat 1
+execute as @a[predicate=dke:music_zone,tag=!dke.pfd] run function dke:music/pf_player
+execute unless entity @a[predicate=dke:music_zone,tag=!dke.pfd] run scoreboard players add $pfw dke.compat 1
 execute if score $pfw dke.compat matches 62.. run function dke:music/pf_done
```

### MODIFICADO `data/dke/function/music/rf_tick.mcfunction`

```diff
@@ -2,4 +2,4 @@
 scoreboard players add $pmt dke.compat 1
-execute as @a[predicate=dke:dragon_lair,tag=!dke.pfd] run function dke:music/rf_player
-execute unless entity @a[predicate=dke:dragon_lair,tag=!dke.pfd] run scoreboard players add $pfw dke.compat 1
+execute as @a[predicate=dke:music_zone,tag=!dke.pfd] run function dke:music/rf_player
+execute unless entity @a[predicate=dke:music_zone,tag=!dke.pfd] run scoreboard players add $pfw dke.compat 1
 execute if score $pfw dke.compat matches 62.. run function dke:music/rf_done
```

### MODIFICADO `data/dke/function/cb/mus_intro.mcfunction`

```diff
@@ -6,2 +6,2 @@ stopsound @a * dke:music.cb_theme
 scoreboard players reset @a dke.mf
-execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.cb_intro music @s ~ ~ ~ 1 1 1
+execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cb_intro music @s ~ ~ ~ 1 1 1
```

### MODIFICADO `data/dke/function/cb/mus_theme.mcfunction`

```diff
@@ -5,2 +5,3 @@ stopsound @a * dke:music.cb_intro
 stopsound @a * dke:music.trial_fase
-execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.cb_theme music @s ~ ~ ~ 1 1 1
+execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cb_theme music @s ~ ~ ~ 1 1 1
+tag @a[predicate=dke:music_zone] add dke.cbm
```

### MODIFICADO `data/dke/function/p1s/sting.mcfunction`

```diff
@@ -2,2 +2,2 @@
 function dke:p1s/orb_glow
-execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.cp_intro music @s ~ ~ ~ 1 1 1
+execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cp_intro music @s ~ ~ ~ 1 1 1
```

### MODIFICADO `data/dke/function/compat/seq_run.mcfunction`

```diff
@@ -31,3 +31,3 @@ execute if predicate dke:chance40 if score $qt dke.compat matches 72 as @a[predi
 # ---- musica: pista intro (Trial of the Insane, 22,04 s = 441 ticks) en qt=1507; su golpe (429 ticks) cae en qt=1936 = "LA MUERTE"; fase 2 en qt=1976 (2 s despues)
-execute if score $qt dke.compat matches 1549 as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.trial_intro music @s ~ ~ ~ 1 1 1
+execute if score $qt dke.compat matches 1549 as @a[predicate=dke:music_zone] at @s run playsound dke:music.trial_intro music @s ~ ~ ~ 1 1 1
 # ---- transformaciones: huevo -> endermite -> shulker -> enderman -> dragon
```

## 4. Música: relanzar al volver al mundo

**Problema / arreglo:** Al salir y volver, el cliente pierde la música pero las marcas de inicio de pista seguían puestas → silencio hasta el siguiente bucle (hasta 4 min).

**Cómo aplicarlo:** Necesita el objetivo `scoreboard objectives add dke.left minecraft.custom:minecraft.leave_game` en `load` y la llamada en `compat/music_tick` justo después del `time query gametime`.

### NUEVO `data/dke/function/music/rejoin.mcfunction`

```mcfunction
# v116: el jugador acaba de volver a entrar al mundo. Su cliente perdio toda la musica, pero sus marcas de inicio seguian puestas => silencio hasta el siguiente bucle (hasta 4 min).
# Se borran sus marcas para que p1m/final/ambient le relancen la pista que toque ya. Ejecutor: jugador (compat/music_tick)
scoreboard players reset @s dke.left
scoreboard players reset @s dke.pmh
scoreboard players reset @s dke.mf
scoreboard players reset @s dke.ma
tag @s remove dke.cbm
```

### MODIFICADO `data/dke/function/compat/music_tick.mcfunction`

```diff
@@ -6,2 +6,4 @@ execute if score $m2d dke.compat matches 1.. run scoreboard players remove $m2d
 execute store result score $now dke.compat run time query gametime
+# v116: jugadores que vuelven al mundo: relanzar su musica
+execute as @a[scores={dke.left=1..}] run function dke:music/rejoin
 execute store success score $mf dke.compat if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1}]
```

### MODIFICADO `data/dke/function/load.mcfunction`

```diff
@@ -233,2 +233,6 @@ scoreboard players set $L dke.p1s 80
 scoreboard objectives add dke.pmh dummy
+scoreboard objectives add dke.sbd dummy
+scoreboard objectives add dke.sbl dummy
+# v116: salida del mundo (para relanzar la musica al volver)
+scoreboard objectives add dke.left minecraft.custom:minecraft.leave_game
 scoreboard players set $pml1 dke.compat 2585
```

## 5. Música: transiciones de la raid sin cortes

**Problema / arreglo:** `rm_set5/7/9` hacían `stopsound` y `playsound` del MISMO sonido en el mismo tick (el cliente podía perderlo) y `rm_adv` lo relanzaba a los 3 ticks (tartamudeo). Arreglo: no se para la pista que se va a lanzar y se quita el relanzamiento.

**Cómo aplicarlo:** Regla general para cualquier versión: nunca `stopsound X` + `playsound X` del mismo evento en el mismo tick.

### MODIFICADO `data/dke/function/music/rm_set5.mcfunction`

```diff
@@ -1,2 +1,3 @@
 # v330: musica de la raid: intro de la oleada 4. Sustituye a dke:music.p1_pre ($pmn=5); p1m_tick/rm_adv encadenan el tema siguiente.
+# v116: NO se hace stopsound de la pista que se va a lanzar (raid_intro) en el mismo tick: el cliente podia perder el playsound (por eso existia el relanzamiento a los 3 ticks, que daba un tartamudeo).
 scoreboard players set $pmn dke.compat 5
@@ -4,3 +5,2 @@ scoreboard players set $pmt dke.compat 0
 stopsound @a * dke:music.p1_pre
-stopsound @a * dke:music.raid_intro
 stopsound @a * dke:music.raid_theme_45
@@ -10,2 +10,2 @@ scoreboard players reset @a dke.pmh
 # v333: arranque inmediato para los jugadores de la isla (sin esperar al siguiente tick de p1m_player)
-execute as @a[predicate=dke:dragon_lair] at @s run function dke:music/p1m_start
+execute as @a[predicate=dke:music_zone] at @s run function dke:music/p1m_start
```

### MODIFICADO `data/dke/function/music/rm_set7.mcfunction`

```diff
@@ -1,2 +1,3 @@
 # v330: musica de la raid: intro de la oleada 6. Sustituye a dke:music.p1_pre ($pmn=7); p1m_tick/rm_adv encadenan el tema siguiente.
+# v116: NO se hace stopsound de la pista que se va a lanzar (raid_intro) en el mismo tick: el cliente podia perder el playsound (por eso existia el relanzamiento a los 3 ticks, que daba un tartamudeo).
 scoreboard players set $pmn dke.compat 7
@@ -4,3 +5,2 @@ scoreboard players set $pmt dke.compat 0
 stopsound @a * dke:music.p1_pre
-stopsound @a * dke:music.raid_intro
 stopsound @a * dke:music.raid_theme_45
@@ -10,2 +10,2 @@ scoreboard players reset @a dke.pmh
 # v333: arranque inmediato para los jugadores de la isla (sin esperar al siguiente tick de p1m_player)
-execute as @a[predicate=dke:dragon_lair] at @s run function dke:music/p1m_start
+execute as @a[predicate=dke:music_zone] at @s run function dke:music/p1m_start
```

### MODIFICADO `data/dke/function/music/rm_set9.mcfunction`

```diff
@@ -1,2 +1,3 @@
 # v330: musica de la raid: fin de la raid. Sustituye a dke:music.p1_pre ($pmn=9); p1m_tick/rm_adv encadenan el tema siguiente.
+# v116: NO se hace stopsound de la pista que se va a lanzar (raid_end) en el mismo tick: el cliente podia perder el playsound (por eso existia el relanzamiento a los 3 ticks, que daba un tartamudeo).
 scoreboard players set $pmn dke.compat 9
@@ -7,5 +8,4 @@ stopsound @a * dke:music.raid_theme_45
 stopsound @a * dke:music.raid_theme_final
-stopsound @a * dke:music.raid_end
 scoreboard players reset @a dke.pmh
 # v333: arranque inmediato para los jugadores de la isla (sin esperar al siguiente tick de p1m_player)
-execute as @a[predicate=dke:dragon_lair] at @s run function dke:music/p1m_start
+execute as @a[predicate=dke:music_zone] at @s run function dke:music/p1m_start
```

### MODIFICADO `data/dke/function/music/rm_adv.mcfunction`

```diff
@@ -8,6 +8,2 @@ execute if score $pmn dke.compat matches 9 if score $pmt dke.compat matches 280.
 execute if score $pmn dke.compat matches 9 if score $pmt dke.compat matches 280.. run scoreboard players set $pmn dke.compat 1
-# v363: seguro: a los 3 ticks de empezar la intro (pmn 5 o 7) se relanza una vez por si el primer playsound se perdio tras los stopsound
-execute if score $pmn dke.compat matches 5 if score $pmt dke.compat matches 3 run stopsound @a * dke:music.raid_intro
-execute if score $pmn dke.compat matches 7 if score $pmt dke.compat matches 3 run stopsound @a * dke:music.raid_intro
-execute if score $pmn dke.compat matches 5 if score $pmt dke.compat matches 3 as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.raid_intro music @s ~ ~ ~ 1 1 1
-execute if score $pmn dke.compat matches 7 if score $pmt dke.compat matches 3 as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.raid_intro music @s ~ ~ ~ 1 1 1
+# v116: quitado el relanzamiento de raid_intro a los 3 ticks (cortaba la intro); rm_set5/7 ya no paran la pista que lanzan
```

## 6. Tema de Chimera Blaze para quien llega tarde

**Problema / arreglo:** El tema de Chimera solo sonaba a los que estaban en la isla al empezar. Ahora suena también a quien entra en la zona (o vuelve al mundo) y se corta al salir. Tag `dke.cbm`.

### MODIFICADO `data/dke/function/cb/mus_tick.mcfunction`

```diff
@@ -4 +4,6 @@ execute if score $cmm dke.cb matches 2 if score $cmt dke.cb matches 2482.. run f
 execute if score $cmm dke.cb matches 3 if score $cmt dke.cb matches 4053.. run function dke:cb/mus_to_cb
+# v116: el tema de Chimera tambien suena a quien entra en la zona (o vuelve al mundo) con el tema ya en marcha; al salir de la zona se corta
+execute if score $cmm dke.cb matches 2 as @a[predicate=dke:music_zone,tag=!dke.cbm] at @s run playsound dke:music.cb_theme music @s ~ ~ ~ 1 1 1
+execute if score $cmm dke.cb matches 2 run tag @a[predicate=dke:music_zone] add dke.cbm
+execute as @a[predicate=!dke:music_zone,tag=dke.cbm] run stopsound @s * dke:music.cb_theme
+tag @a[predicate=!dke:music_zone,tag=dke.cbm] remove dke.cbm
```

### MODIFICADO `data/dke/function/cb/mus_theme.mcfunction`

```diff
@@ -5,2 +5,3 @@ stopsound @a * dke:music.cb_intro
 stopsound @a * dke:music.trial_fase
-execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.cb_theme music @s ~ ~ ~ 1 1 1
+execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cb_theme music @s ~ ~ ~ 1 1 1
+tag @a[predicate=dke:music_zone] add dke.cbm
```

### MODIFICADO `data/dke/function/cb/mus_to_cb.mcfunction`

```diff
@@ -3,3 +3,4 @@ scoreboard players set $cmm dke.cb 2
 scoreboard players set $cmt dke.cb 0
-execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.cb_theme music @s ~ ~ ~ 1 1 1
+execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cb_theme music @s ~ ~ ~ 1 1 1
 function dke:cb/fw_chimera
+tag @a[predicate=dke:music_zone] add dke.cbm
```

### MODIFICADO `data/dke/function/cb/mus_to_prime.mcfunction`

```diff
@@ -3,3 +3,4 @@ scoreboard players set $cmm dke.cb 3
 scoreboard players set $cmt dke.cb 0
-execute as @a[predicate=dke:dragon_lair] run function dke:music/final_start
+execute as @a[predicate=dke:music_zone] run function dke:music/final_start
 function dke:cb/fw_dragon
+tag @a remove dke.cbm
```

### MODIFICADO `data/dke/function/cb/mus_end.mcfunction`

```diff
@@ -5 +5,2 @@ stopsound @a * dke:music.cb_theme
 scoreboard players set $cmm dke.cb 0
+tag @a remove dke.cbm
```

## 7. Optimización: fades con macros

**Problema / arreglo:** `pf_go`, `rf_go` y `final_fade_go` tenían 65/112/102 líneas `if score ... matches N run playsound ..._N`. Ahora calculan N una vez y llaman a una macro.

**Cómo aplicarlo:** Si la otra versión añade más clips (más N), solo hay que subir el rango `0..64` / `0..111` / `0..101` del `execute if score @s dke.mt matches ...`.

### MODIFICADO `data/dke/function/music/pf_go.mcfunction`

```diff
@@ -1,66 +1,5 @@
+# v116 (optimizado): antes eran 65 lineas "if score ... matches N run playsound ...pf_N"; ahora una macro. Clip pf_N = tramo N (2 s) de la pista con fade-out de 3 s
 stopsound @s * dke:music.p1_pre
-execute if score @s dke.mt matches 0 run playsound dke:music.pf_0 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 1 run playsound dke:music.pf_1 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 2 run playsound dke:music.pf_2 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 3 run playsound dke:music.pf_3 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 4 run playsound dke:music.pf_4 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 5 run playsound dke:music.pf_5 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 6 run playsound dke:music.pf_6 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 7 run playsound dke:music.pf_7 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 8 run playsound dke:music.pf_8 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 9 run playsound dke:music.pf_9 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 10 run playsound dke:music.pf_10 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 11 run playsound dke:music.pf_11 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 12 run playsound dke:music.pf_12 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 13 run playsound dke:music.pf_13 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 14 run playsound dke:music.pf_14 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 15 run playsound dke:music.pf_15 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 16 run playsound dke:music.pf_16 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 17 run playsound dke:music.pf_17 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 18 run playsound dke:music.pf_18 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 19 run playsound dke:music.pf_19 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 20 run playsound dke:music.pf_20 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 21 run playsound dke:music.pf_21 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 22 run playsound dke:music.pf_22 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 23 run playsound dke:music.pf_23 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 24 run playsound dke:music.pf_24 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 25 run playsound dke:music.pf_25 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 26 run playsound dke:music.pf_26 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 27 run playsound dke:music.pf_27 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 28 run playsound dke:music.pf_28 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 29 run playsound dke:music.pf_29 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 30 run playsound dke:music.pf_30 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 31 run playsound dke:music.pf_31 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 32 run playsound dke:music.pf_32 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 33 run playsound dke:music.pf_33 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 34 run playsound dke:music.pf_34 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 35 run playsound dke:music.pf_35 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 36 run playsound dke:music.pf_36 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 37 run playsound dke:music.pf_37 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 38 run playsound dke:music.pf_38 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 39 run playsound dke:music.pf_39 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 40 run playsound dke:music.pf_40 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 41 run playsound dke:music.pf_41 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 42 run playsound dke:music.pf_42 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 43 run playsound dke:music.pf_43 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 44 run playsound dke:music.pf_44 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 45 run playsound dke:music.pf_45 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 46 run playsound dke:music.pf_46 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 47 run playsound dke:music.pf_47 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 48 run playsound dke:music.pf_48 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 49 run playsound dke:music.pf_49 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 50 run playsound dke:music.pf_50 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 51 run playsound dke:music.pf_51 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 52 run playsound dke:music.pf_52 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 53 run playsound dke:music.pf_53 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 54 run playsound dke:music.pf_54 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 55 run playsound dke:music.pf_55 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 56 run playsound dke:music.pf_56 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 57 run playsound dke:music.pf_57 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 58 run playsound dke:music.pf_58 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 59 run playsound dke:music.pf_59 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 60 run playsound dke:music.pf_60 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 61 run playsound dke:music.pf_61 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 62 run playsound dke:music.pf_62 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 63 run playsound dke:music.pf_63 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 64 run playsound dke:music.pf_64 music @s ~ ~ ~ 1 1 1
+execute store result storage dke:music clip.n int 1 run scoreboard players get @s dke.mt
+execute if score @s dke.mt matches 0..64 run function dke:music/clip_pf with storage dke:music clip
+
```

### MODIFICADO `data/dke/function/music/rf_go.mcfunction`

```diff
@@ -1 +1,2 @@
+# v116 (optimizado): antes eran 112 lineas "if score ... matches N run playsound ...rf_N"; ahora una macro. Clip rf_N = tramo N (2 s) de la pista con fade-out de 3 s
 stopsound @s * dke:music.raid_theme_45
@@ -3,113 +4,4 @@ stopsound @s * dke:music.raid_theme_final
 stopsound @s * dke:music.raid_intro
-execute if score @s dke.mt matches 0 run playsound dke:music.rf_0 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 1 run playsound dke:music.rf_1 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 2 run playsound dke:music.rf_2 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 3 run playsound dke:music.rf_3 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 4 run playsound dke:music.rf_4 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 5 run playsound dke:music.rf_5 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 6 run playsound dke:music.rf_6 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 7 run playsound dke:music.rf_7 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 8 run playsound dke:music.rf_8 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 9 run playsound dke:music.rf_9 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 10 run playsound dke:music.rf_10 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 11 run playsound dke:music.rf_11 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 12 run playsound dke:music.rf_12 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 13 run playsound dke:music.rf_13 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 14 run playsound dke:music.rf_14 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 15 run playsound dke:music.rf_15 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 16 run playsound dke:music.rf_16 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 17 run playsound dke:music.rf_17 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 18 run playsound dke:music.rf_18 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 19 run playsound dke:music.rf_19 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 20 run playsound dke:music.rf_20 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 21 run playsound dke:music.rf_21 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 22 run playsound dke:music.rf_22 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 23 run playsound dke:music.rf_23 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 24 run playsound dke:music.rf_24 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 25 run playsound dke:music.rf_25 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 26 run playsound dke:music.rf_26 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 27 run playsound dke:music.rf_27 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 28 run playsound dke:music.rf_28 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 29 run playsound dke:music.rf_29 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 30 run playsound dke:music.rf_30 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 31 run playsound dke:music.rf_31 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 32 run playsound dke:music.rf_32 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 33 run playsound dke:music.rf_33 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 34 run playsound dke:music.rf_34 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 35 run playsound dke:music.rf_35 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 36 run playsound dke:music.rf_36 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 37 run playsound dke:music.rf_37 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 38 run playsound dke:music.rf_38 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 39 run playsound dke:music.rf_39 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 40 run playsound dke:music.rf_40 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 41 run playsound dke:music.rf_41 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 42 run playsound dke:music.rf_42 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 43 run playsound dke:music.rf_43 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 44 run playsound dke:music.rf_44 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 45 run playsound dke:music.rf_45 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 46 run playsound dke:music.rf_46 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 47 run playsound dke:music.rf_47 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 48 run playsound dke:music.rf_48 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 49 run playsound dke:music.rf_49 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 50 run playsound dke:music.rf_50 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 51 run playsound dke:music.rf_51 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 52 run playsound dke:music.rf_52 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 53 run playsound dke:music.rf_53 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 54 run playsound dke:music.rf_54 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 55 run playsound dke:music.rf_55 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 56 run playsound dke:music.rf_56 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 57 run playsound dke:music.rf_57 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 58 run playsound dke:music.rf_58 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 59 run playsound dke:music.rf_59 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 60 run playsound dke:music.rf_60 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 61 run playsound dke:music.rf_61 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 62 run playsound dke:music.rf_62 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 63 run playsound dke:music.rf_63 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 64 run playsound dke:music.rf_64 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 65 run playsound dke:music.rf_65 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 66 run playsound dke:music.rf_66 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 67 run playsound dke:music.rf_67 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 68 run playsound dke:music.rf_68 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 69 run playsound dke:music.rf_69 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 70 run playsound dke:music.rf_70 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 71 run playsound dke:music.rf_71 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 72 run playsound dke:music.rf_72 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 73 run playsound dke:music.rf_73 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 74 run playsound dke:music.rf_74 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 75 run playsound dke:music.rf_75 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 76 run playsound dke:music.rf_76 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 77 run playsound dke:music.rf_77 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 78 run playsound dke:music.rf_78 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 79 run playsound dke:music.rf_79 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 80 run playsound dke:music.rf_80 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 81 run playsound dke:music.rf_81 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 82 run playsound dke:music.rf_82 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 83 run playsound dke:music.rf_83 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 84 run playsound dke:music.rf_84 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 85 run playsound dke:music.rf_85 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 86 run playsound dke:music.rf_86 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 87 run playsound dke:music.rf_87 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 88 run playsound dke:music.rf_88 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 89 run playsound dke:music.rf_89 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 90 run playsound dke:music.rf_90 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 91 run playsound dke:music.rf_91 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 92 run playsound dke:music.rf_92 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 93 run playsound dke:music.rf_93 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 94 run playsound dke:music.rf_94 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 95 run playsound dke:music.rf_95 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 96 run playsound dke:music.rf_96 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 97 run playsound dke:music.rf_97 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 98 run playsound dke:music.rf_98 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 99 run playsound dke:music.rf_99 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 100 run playsound dke:music.rf_100 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 101 run playsound dke:music.rf_101 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 102 run playsound dke:music.rf_102 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 103 run playsound dke:music.rf_103 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 104 run playsound dke:music.rf_104 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 105 run playsound dke:music.rf_105 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 106 run playsound dke:music.rf_106 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 107 run playsound dke:music.rf_107 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 108 run playsound dke:music.rf_108 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 109 run playsound dke:music.rf_109 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 110 run playsound dke:music.rf_110 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 111 run playsound dke:music.rf_111 music @s ~ ~ ~ 1 1 1
+execute store result storage dke:music clip.n int 1 run scoreboard players get @s dke.mt
+execute if score @s dke.mt matches 0..111 run function dke:music/clip_rf with storage dke:music clip
+
```

### MODIFICADO `data/dke/function/music/final_fade_go.mcfunction`

```diff
@@ -1 +1,2 @@
+# v116 (optimizado): antes 102 lineas "if score ... matches N run playsound ...ff_N"; ahora una macro. Clip ff_N = tramo N (2 s) del bucle final con fade-out de 3 s
 scoreboard players operation @s dke.mt = $now dke.compat
@@ -4,104 +5,4 @@ scoreboard players operation @s dke.mt /= $40 dke.compat
 stopsound @s * dke:music.trial_fase
-execute if score @s dke.mt matches 0 at @s run playsound dke:music.ff_0 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 1 at @s run playsound dke:music.ff_1 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 2 at @s run playsound dke:music.ff_2 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 3 at @s run playsound dke:music.ff_3 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 4 at @s run playsound dke:music.ff_4 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 5 at @s run playsound dke:music.ff_5 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 6 at @s run playsound dke:music.ff_6 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 7 at @s run playsound dke:music.ff_7 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 8 at @s run playsound dke:music.ff_8 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 9 at @s run playsound dke:music.ff_9 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 10 at @s run playsound dke:music.ff_10 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 11 at @s run playsound dke:music.ff_11 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 12 at @s run playsound dke:music.ff_12 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 13 at @s run playsound dke:music.ff_13 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 14 at @s run playsound dke:music.ff_14 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 15 at @s run playsound dke:music.ff_15 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 16 at @s run playsound dke:music.ff_16 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 17 at @s run playsound dke:music.ff_17 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 18 at @s run playsound dke:music.ff_18 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 19 at @s run playsound dke:music.ff_19 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 20 at @s run playsound dke:music.ff_20 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 21 at @s run playsound dke:music.ff_21 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 22 at @s run playsound dke:music.ff_22 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 23 at @s run playsound dke:music.ff_23 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 24 at @s run playsound dke:music.ff_24 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 25 at @s run playsound dke:music.ff_25 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 26 at @s run playsound dke:music.ff_26 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 27 at @s run playsound dke:music.ff_27 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 28 at @s run playsound dke:music.ff_28 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 29 at @s run playsound dke:music.ff_29 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 30 at @s run playsound dke:music.ff_30 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 31 at @s run playsound dke:music.ff_31 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 32 at @s run playsound dke:music.ff_32 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 33 at @s run playsound dke:music.ff_33 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 34 at @s run playsound dke:music.ff_34 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 35 at @s run playsound dke:music.ff_35 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 36 at @s run playsound dke:music.ff_36 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 37 at @s run playsound dke:music.ff_37 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 38 at @s run playsound dke:music.ff_38 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 39 at @s run playsound dke:music.ff_39 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 40 at @s run playsound dke:music.ff_40 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 41 at @s run playsound dke:music.ff_41 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 42 at @s run playsound dke:music.ff_42 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 43 at @s run playsound dke:music.ff_43 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 44 at @s run playsound dke:music.ff_44 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 45 at @s run playsound dke:music.ff_45 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 46 at @s run playsound dke:music.ff_46 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 47 at @s run playsound dke:music.ff_47 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 48 at @s run playsound dke:music.ff_48 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 49 at @s run playsound dke:music.ff_49 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 50 at @s run playsound dke:music.ff_50 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 51 at @s run playsound dke:music.ff_51 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 52 at @s run playsound dke:music.ff_52 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 53 at @s run playsound dke:music.ff_53 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 54 at @s run playsound dke:music.ff_54 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 55 at @s run playsound dke:music.ff_55 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 56 at @s run playsound dke:music.ff_56 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 57 at @s run playsound dke:music.ff_57 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 58 at @s run playsound dke:music.ff_58 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 59 at @s run playsound dke:music.ff_59 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 60 at @s run playsound dke:music.ff_60 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 61 at @s run playsound dke:music.ff_61 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 62 at @s run playsound dke:music.ff_62 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 63 at @s run playsound dke:music.ff_63 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 64 at @s run playsound dke:music.ff_64 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 65 at @s run playsound dke:music.ff_65 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 66 at @s run playsound dke:music.ff_66 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 67 at @s run playsound dke:music.ff_67 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 68 at @s run playsound dke:music.ff_68 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 69 at @s run playsound dke:music.ff_69 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 70 at @s run playsound dke:music.ff_70 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 71 at @s run playsound dke:music.ff_71 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 72 at @s run playsound dke:music.ff_72 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 73 at @s run playsound dke:music.ff_73 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 74 at @s run playsound dke:music.ff_74 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 75 at @s run playsound dke:music.ff_75 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 76 at @s run playsound dke:music.ff_76 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 77 at @s run playsound dke:music.ff_77 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 78 at @s run playsound dke:music.ff_78 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 79 at @s run playsound dke:music.ff_79 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 80 at @s run playsound dke:music.ff_80 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 81 at @s run playsound dke:music.ff_81 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 82 at @s run playsound dke:music.ff_82 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 83 at @s run playsound dke:music.ff_83 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 84 at @s run playsound dke:music.ff_84 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 85 at @s run playsound dke:music.ff_85 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 86 at @s run playsound dke:music.ff_86 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 87 at @s run playsound dke:music.ff_87 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 88 at @s run playsound dke:music.ff_88 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 89 at @s run playsound dke:music.ff_89 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 90 at @s run playsound dke:music.ff_90 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 91 at @s run playsound dke:music.ff_91 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 92 at @s run playsound dke:music.ff_92 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 93 at @s run playsound dke:music.ff_93 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 94 at @s run playsound dke:music.ff_94 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 95 at @s run playsound dke:music.ff_95 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 96 at @s run playsound dke:music.ff_96 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 97 at @s run playsound dke:music.ff_97 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 98 at @s run playsound dke:music.ff_98 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 99 at @s run playsound dke:music.ff_99 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 100 at @s run playsound dke:music.ff_100 music @s ~ ~ ~ 1 1 1
-execute if score @s dke.mt matches 101 at @s run playsound dke:music.ff_101 music @s ~ ~ ~ 1 1 1
+execute store result storage dke:music clip.n int 1 run scoreboard players get @s dke.mt
+execute if score @s dke.mt matches 0..101 at @s run function dke:music/clip_ff with storage dke:music clip
 scoreboard players reset @s dke.mf
```

### NUEVO `data/dke/function/music/clip_pf.mcfunction`

```mcfunction
# v116: macro: lanza dke:music.pf_$(n) al jugador
$playsound dke:music.pf_$(n) music @s ~ ~ ~ 1 1 1
```

### NUEVO `data/dke/function/music/clip_rf.mcfunction`

```mcfunction
# v116: macro: lanza dke:music.rf_$(n) al jugador
$playsound dke:music.rf_$(n) music @s ~ ~ ~ 1 1 1
```

### NUEVO `data/dke/function/music/clip_ff.mcfunction`

```mcfunction
# v116: macro: lanza dke:music.ff_$(n) al jugador
$playsound dke:music.ff_$(n) music @s ~ ~ ~ 1 1 1
```

## Otros archivos cambiados

- Ninguno más (solo `pack.mcmeta` y `README_DKE.txt`: número de versión y changelog).

## Lista de variables / objetos nuevos (para no pisarlos en otra versión)

| Tipo | Nombre | Uso |
|---|---|---|
| objetivo | `dke.sbd` | retraso de salida de cada bala recta (-1 = en vuelo) |
| objetivo | `dke.sbl` | ticks de vida de la bala recta (muere a 300) |
| objetivo | `dke.left` | `minecraft.custom:minecraft.leave_game` → detecta volver al mundo |
| fake player | `$barsp dke.compat` | estado de `$bars` del tick anterior |
| fake player | `$sbd dke.compat` | contador de retraso al crear el racimo |
| tag | `dke.sb`, `dke.sbn`, `dke.sbnew` | bala recta / recién creada |
| tag | `dke.sbt` | jugador objetivo (temporal, 1 tick) |
| tag | `dke.sbv` | marcador vector en 0 0 0 del End |
| tag | `dke.cbm` | jugador que ya oye el tema de Chimera |
| predicado | `dke:music_zone` | End, x/z ±192 (solo música) |
| storage | `dke:music clip.n` | número de clip de fade para las macros |

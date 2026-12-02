# Solange der Timer läuft, bleibt die Luft auf 0
execute as @e[scores={drown_timer=1..}] run data modify entity @s Air set value 0s

# Alle 10 Ticks (0,5 Sek.) Ertrinkungsschaden
execute as @e[scores={drown_timer=30}] run damage @s 2 minecraft:drown
execute as @e[scores={drown_timer=20}] run damage @s 2 minecraft:drown
execute as @e[scores={drown_timer=10}] run damage @s 2 minecraft:drown

# Timer herunterzählen
scoreboard players remove @e[scores={drown_timer=1..}] drown_timer 1
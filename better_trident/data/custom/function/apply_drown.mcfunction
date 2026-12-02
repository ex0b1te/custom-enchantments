# Luftblasen sofort leeren & ersten Ertrinkungsschaden auslösen
data modify entity @s Air set value 0s
damage @s 2 minecraft:drown
scoreboard objectives add drown_timer dummy

# Standardmäßig Stufe 1 = 20 Ticks (1 Sekunde) beim Gegner (@s) setzen
scoreboard players set @s drown_timer 20

# Nahkampf: Hat der Spieler in der Nähe das Level-2-Predicate -> Gegner (@s) auf 40 Ticks setzen
execute if entity @p[distance=..8,predicate=custom:deep_sea_curse_2] run scoreboard players set @s drown_timer 40

# Fernkampf (geworfener Dreizack): Hat ein Dreizack direkt am Gegner Stufe 2 -> Gegner (@s) auf 40 Ticks setzen
execute if entity @e[type=minecraft:trident,distance=..4,nbt={item:{components:{"minecraft:enchantments":{"custom:deep_sea_curse":2}}}}] run scoreboard players set @s drown_timer 40
#advancement revoke @s only skull:right_click
#function skull:start_skull
#item modify entity @s weapon.mainhand skull:cooldown

advancement revoke @s only skull:right_click
scoreboard objectives add skull_cd dummy

execute store result score #now skull_cd run time query gametime
execute unless score @s skull_cd matches 1.. run scoreboard players set @s skull_cd 0

# Wenn Cooldown abgelaufen und Level da:
execute if score #now skull_cd >= @s skull_cd if entity @s[level=10..] run function skull:start_skull
execute if score #now skull_cd >= @s skull_cd if entity @s[level=10..] run xp add @s -10 levels
execute if score #now skull_cd >= @s skull_cd if entity @s[level=10..] run scoreboard players operation @s skull_cd = #now skull_cd
execute if score #now skull_cd >= @s skull_cd if entity @s[level=10..] run scoreboard players add @s skull_cd 100

# Fehler-Meldungen (Level fehlen / Cooldown aktiv):
execute if score #now skull_cd >= @s skull_cd unless entity @s[level=10..] run title @s actionbar {"text":"Nicht genug XP! (10 Level benötigt)","color":"red"}

scoreboard players set #twenty skull_cd 20
scoreboard players set #offset skull_cd 19
scoreboard players operation #remaining skull_cd = @s skull_cd
scoreboard players operation #remaining skull_cd -= #now skull_cd
scoreboard players operation #remaining skull_cd += #offset skull_cd
scoreboard players operation #remaining skull_cd /= #twenty skull_cd
execute if score #now skull_cd < @s skull_cd run title @s actionbar {"text":"Wither Skull lädt noch auf! (","color":"yellow","extra":[{"score":{"name":"#remaining","objective":"skull_cd"}},{"text":"s Cooldown)","color":"yellow"}]}
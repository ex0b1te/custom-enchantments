# 1. Sound abspielen
playsound minecraft:entity.wither.shoot player @a ~ ~ ~ 1 1

# 2. Scoreboard anlegen
scoreboard objectives add skull_vec dummy

# 3. Wither-Schädel mit initialem Motion-Array & acceleration_power vor deinen Augen spawnen
execute anchored eyes positioned ^ ^ ^1.5 run summon minecraft:wither_skull ~ ~ ~ {Tags:["player_skull"],Motion:[0.0,0.0,0.0],acceleration_power:0.1d}

# 4. Ziel-Marker 1 Block weiter in deine Blickrichtung setzen
execute anchored eyes positioned ^ ^ ^2.5 run summon minecraft:marker ~ ~ ~ {Tags:["skull_target"]}

# 5. Vektor-Differenz berechnen (WICHTIG: "at @s" sorgt dafür, dass der Spieler das Zentrum ist!)
execute at @s as @e[type=minecraft:wither_skull,tag=player_skull,distance=..3,sort=nearest,limit=1] store result score #sx skull_vec run data get entity @s Pos[0] 1000
execute at @s as @e[type=minecraft:marker,tag=skull_target,distance=..4,sort=nearest,limit=1] store result score #tx skull_vec run data get entity @s Pos[0] 1000
scoreboard players operation #tx skull_vec -= #sx skull_vec
execute at @s as @e[type=minecraft:wither_skull,tag=player_skull,distance=..3,sort=nearest,limit=1] store result entity @s Motion[0] double 0.0015 run scoreboard players get #tx skull_vec

execute at @s as @e[type=minecraft:wither_skull,tag=player_skull,distance=..3,sort=nearest,limit=1] store result score #sy skull_vec run data get entity @s Pos[1] 1000
execute at @s as @e[type=minecraft:marker,tag=skull_target,distance=..4,sort=nearest,limit=1] store result score #ty skull_vec run data get entity @s Pos[1] 1000
scoreboard players operation #ty skull_vec -= #sy skull_vec
execute at @s as @e[type=minecraft:wither_skull,tag=player_skull,distance=..3,sort=nearest,limit=1] store result entity @s Motion[1] double 0.0015 run scoreboard players get #ty skull_vec

execute at @s as @e[type=minecraft:wither_skull,tag=player_skull,distance=..3,sort=nearest,limit=1] store result score #sz skull_vec run data get entity @s Pos[2] 1000
execute at @s as @e[type=minecraft:marker,tag=skull_target,distance=..4,sort=nearest,limit=1] store result score #tz skull_vec run data get entity @s Pos[2] 1000
scoreboard players operation #tz skull_vec -= #sz skull_vec
execute at @s as @e[type=minecraft:wither_skull,tag=player_skull,distance=..3,sort=nearest,limit=1] store result entity @s Motion[2] double 0.0015 run scoreboard players get #tz skull_vec

# 6. Aufräumen
execute at @s run kill @e[type=minecraft:marker,tag=skull_target,distance=..5]
execute at @s run tag @e[type=minecraft:wither_skull,tag=player_skull,distance=..3,sort=nearest,limit=1] remove player_skull
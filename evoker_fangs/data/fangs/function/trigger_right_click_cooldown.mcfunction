advancement revoke @s only fangs:right_click
scoreboard objectives add fangs_cd dummy
scoreboard objectives add fangs_aoe_cd dummy
scoreboard objectives add fangs_step dummy
scoreboard objectives add fang_drop dummy
scoreboard objectives add fang_found dummy

# Aktuelle Weltzeit in Ticks auslesen:
execute store result score #now fangs_cd run time query gametime

# Wenn der Spieler noch nie geschossen hat, Zielwerte auf 0 setzen:
execute unless score @s fangs_cd matches 1.. run scoreboard players set @s fangs_cd 0
execute unless score @s fangs_aoe_cd matches 1.. run scoreboard players set @s fangs_aoe_cd 0

# --- SNEAK + RECHTSKLICK AOE (eigener 10s Cooldown = 200 Ticks, 5 Level Kosten) ---
scoreboard players set #did_aoe fangs_cd 0
execute if predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_aoe_cd if entity @s[level=5..] at @s run function fangs:cast_aoe
execute if predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_aoe_cd if entity @s[level=5..] run xp add @s -5 levels
execute if predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_aoe_cd if entity @s[level=5..] run scoreboard players operation @s fangs_aoe_cd = #now fangs_cd
execute if predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_aoe_cd if entity @s[level=5..] run scoreboard players add @s fangs_aoe_cd 200
execute if predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_aoe_cd if entity @s[level=5..] run scoreboard players set #did_aoe fangs_cd 1

# --- NORMALER RECHTSKLICK (eigener 2s Cooldown = 40 Ticks, 1 Level Kosten) ---
execute if score #did_aoe fangs_cd matches 0 unless predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_cd if entity @s[level=1..] run scoreboard players set @s fangs_step 0
execute if score #did_aoe fangs_cd matches 0 unless predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_cd if entity @s[level=1..] at @s run function fangs:cast_line
execute if score #did_aoe fangs_cd matches 0 unless predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_cd if entity @s[level=1..] run xp add @s -1 levels
execute if score #did_aoe fangs_cd matches 0 unless predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_cd if entity @s[level=1..] run scoreboard players operation @s fangs_cd = #now fangs_cd
execute if score #did_aoe fangs_cd matches 0 unless predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_cd if entity @s[level=1..] run scoreboard players add @s fangs_cd 40

# --- HINWEISE, WENN LEVEL FEHLEN ---
execute unless predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_cd unless entity @s[level=1..] run title @s actionbar {"text":"Nicht genug XP! (1 Level benötigt)","color":"red"}
execute if predicate fangs:is_sneaking if score #now fangs_cd >= @s fangs_aoe_cd unless entity @s[level=5..] run title @s actionbar {"text":"Nicht genug XP! (5 Level benötigt)","color":"red"}

# --- HINWEISE, WENN COOLDOWN NOCH LÄUFT (MIT 10-SEGMENT-BALKEN) ---
scoreboard players set #twenty fangs_cd 20
scoreboard players set #offset fangs_cd 19
scoreboard players set #hundred fangs_cd 100
scoreboard players set #cd_line_max fangs_cd 40
scoreboard players set #cd_aoe_max fangs_cd 200

# 1) Restzeit für AoE beim Schleichen berechnen
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd run scoreboard players operation #rem_ticks fangs_cd = @s fangs_aoe_cd
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd run scoreboard players operation #rem_ticks fangs_cd -= #now fangs_cd

execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd run scoreboard players operation #remaining fangs_cd = #rem_ticks fangs_cd
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd run scoreboard players operation #remaining fangs_cd += #offset fangs_cd
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd run scoreboard players operation #remaining fangs_cd /= #twenty fangs_cd

# Fortschritt (0..100) für AoE berechnen
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd run scoreboard players operation #pct fangs_cd = #cd_aoe_max fangs_cd
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd run scoreboard players operation #pct fangs_cd -= #rem_ticks fangs_cd
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd run scoreboard players operation #pct fangs_cd *= #hundred fangs_cd
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd run scoreboard players operation #pct fangs_cd /= #cd_aoe_max fangs_cd

# Balken-Ausgabe für AoE beim Schleichen
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches ..9 run title @s actionbar ["AOE CD ",{text:"▯▯▯▯▯▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 10..19 run title @s actionbar ["AOE CD ",{text:"▮",color:"yellow"},{text:"▯▯▯▯▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 20..29 run title @s actionbar ["AOE CD ",{text:"▮▮",color:"yellow"},{text:"▯▯▯▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 30..39 run title @s actionbar ["AOE CD ",{text:"▮▮▮",color:"yellow"},{text:"▯▯▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 40..49 run title @s actionbar ["AOE CD ",{text:"▮▮▮▮",color:"yellow"},{text:"▯▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 50..59 run title @s actionbar ["AOE CD ",{text:"▮▮▮▮▮",color:"yellow"},{text:"▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 60..69 run title @s actionbar ["AOE CD ",{text:"▮▮▮▮▮▮",color:"yellow"},{text:"▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 70..79 run title @s actionbar ["AOE CD ",{text:"▮▮▮▮▮▮▮",color:"yellow"},{text:"▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 80..89 run title @s actionbar ["AOE CD ",{text:"▮▮▮▮▮▮▮▮",color:"yellow"},{text:"▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 90..99 run title @s actionbar ["AOE CD ",{text:"▮▮▮▮▮▮▮▮▮",color:"yellow"},{text:"▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute if predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 100.. run title @s actionbar ["AOE CD ",{text:"▮▮▮▮▮▮▮▮▮▮",color:"gold"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]

# 2) Restzeit für Linie ohne Sneak berechnen
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd run scoreboard players operation #rem_ticks fangs_cd = @s fangs_cd
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd run scoreboard players operation #rem_ticks fangs_cd -= #now fangs_cd

execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd run scoreboard players operation #remaining fangs_cd = #rem_ticks fangs_cd
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd run scoreboard players operation #remaining fangs_cd += #offset fangs_cd
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd run scoreboard players operation #remaining fangs_cd /= #twenty fangs_cd

# Fortschritt (0..100) für Linie berechnen
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd run scoreboard players operation #pct fangs_cd = #cd_line_max fangs_cd
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd run scoreboard players operation #pct fangs_cd -= #rem_ticks fangs_cd
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd run scoreboard players operation #pct fangs_cd *= #hundred fangs_cd
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd run scoreboard players operation #pct fangs_cd /= #cd_line_max fangs_cd

# Balken-Ausgabe für Linie ohne Sneak
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd if score #pct fangs_cd matches ..9 run title @s actionbar ["Fangs CD ",{text:"▯▯▯▯▯▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd if score #pct fangs_cd matches 10..19 run title @s actionbar ["Fangs CD ",{text:"▮",color:"yellow"},{text:"▯▯▯▯▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd if score #pct fangs_cd matches 20..29 run title @s actionbar ["Fangs CD ",{text:"▮▮",color:"yellow"},{text:"▯▯▯▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd if score #pct fangs_cd matches 30..39 run title @s actionbar ["Fangs CD ",{text:"▮▮▮",color:"yellow"},{text:"▯▯▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd if score #pct fangs_cd matches 40..49 run title @s actionbar ["Fangs CD ",{text:"▮▮▮▮",color:"yellow"},{text:"▯▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_aoe_cd if score #pct fangs_cd matches 50..59 run title @s actionbar ["Fangs CD ",{text:"▮▮▮▮▮",color:"yellow"},{text:"▯▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd if score #pct fangs_cd matches 60..69 run title @s actionbar ["Fangs CD ",{text:"▮▮▮▮▮▮",color:"yellow"},{text:"▯▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd if score #pct fangs_cd matches 70..79 run title @s actionbar ["Fangs CD ",{text:"▮▮▮▮▮▮▮",color:"yellow"},{text:"▯▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd if score #pct fangs_cd matches 80..89 run title @s actionbar ["Fangs CD ",{text:"▮▮▮▮▮▮▮▮",color:"yellow"},{text:"▯▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd if score #pct fangs_cd matches 90..99 run title @s actionbar ["Fangs CD ",{text:"▮▮▮▮▮▮▮▮▮",color:"yellow"},{text:"▯",color:"dark_gray"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
execute unless predicate fangs:is_sneaking if score #now fangs_cd < @s fangs_cd if score #pct fangs_cd matches 100.. run title @s actionbar ["Fangs CD ",{text:"▮▮▮▮▮▮▮▮▮▮",color:"gold"}," ",{score:{name:"#remaining",objective:"fangs_cd"},color:"gold"},"s"]
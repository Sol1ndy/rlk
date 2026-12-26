data modify entity @s text set value {selector:"@a[tag=player,limit=1]"}
data modify storage rlk:talk nm.raw set from entity @s text.insertion
kill @s

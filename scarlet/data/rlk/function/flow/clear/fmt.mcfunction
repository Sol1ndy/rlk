# 걸린 시간(틱) #flDt(홍련전) · #flDa(골짜기부터) → 저장소 rlk:flow clr.t · clr.ta = "분:초"
scoreboard players operation #s fl = #flDt fl
function rlk:flow/clear/mss
data modify storage rlk:flow clr.t set from storage rlk:flow clr.o
scoreboard players operation #s fl = #flDa fl
function rlk:flow/clear/mss
data modify storage rlk:flow clr.ta set from storage rlk:flow clr.o

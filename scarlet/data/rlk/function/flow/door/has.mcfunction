# (매크로 s; 실행자 없음) 그 장면이 팩에 있나 → #opG fl 1 · 0: 예약이 받아지면 있다(바로 지운다)
$execute store success score #opG fl run schedule function rlk:story/$(s)/start 9999t
$execute if score #opG fl matches 1 run schedule clear rlk:story/$(s)/start

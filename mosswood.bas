Dim sqhigh
Dim teleyes
Dim spelltravel
Dim gamef
Dim badgerquest
Dim foxquest
Dim otterdonutquest
Dim qstline
Dim ractrainquest
Dim fairyquest
Dim elily
Dim maptravel
Dim infcro
Dim saintquest
Dim bunnyweg
Dim wheattime
Dim leafbunny
Dim berrybunny
Dim bakalr
Dim firstbake
Dim bagel
Dim donut
Dim croissant
Dim cinnamonroll
Dim vbutterbunny
Dim oilbunny
Dim bread
Dim mousecredit
Dim bkryst
Dim racquest
Dim sqrlquest
Dim bkryquest
Dim gen1quest
Dim gen2quest
Dim bunnyquest
Dim piggyquest
Dim pk$
Dim piggyfirst
Dim oil
Dim generator1
Dim generator2
Dim box1
Dim box2
Dim box3
Dim bakerydoor
Dim wheatgrown
Dim flour
Dim sugar
Dim cinnamon
Dim itemtotake$
Dim lastanswer
Dim spectalk$
Dim upo(4)
Dim maxwt
Dim npcmaxwt
Dim idletime
Dim walking
Dim walktime
Dim climbing
Dim climbr
Dim climbtime
Dim clseite
Dim roomNumber
Dim roomfilename$
Dim inventory$(25)
Dim itemcount
Dim itchkflag
Dim itemfromroom(100,2)
Dim gametime

Dim obj1x, obj1y
Dim obj1name$
Dim obj2x, obj2y
Dim obj2name$

Dim door1x, door1y
Dim door1locked, door1to, door1spez
Dim doorstep

Dim item1x, item1y
Dim item1name$
Dim item2x, item2y
Dim item2name$

Dim ladder1x, ladder1ybot, ladder1top
Dim ladder2x, ladder2ybot, ladder2top

Dim npc1$
Dim npc1x, npc1y, npc1richtg, npc1speed, npc1cyc
Dim npc2$
Dim npc2x, npc2y, npc2richtg, npc2speed, npc2cyc
Dim npc1walking, npc1walktime,npc1idletime
Dim npc2walking, npc2walktime,npc2idletime
Dim npc1rangeA
Dim npc1rangeB
Dim npc2rangeA
Dim npc2rangeB
Dim raccoonfirst
Dim raccoonfeed
Dim bearfirst
Dim frogfirst
Dim frogshroom
Dim squirrelfirst
Dim squirrelfeed
Dim squirreldrink
Dim owlfirst

'playerrichtg kann 0 (rechts) oder 1 (links) sein
Dim playerx, playery, playerrichtg, playerspeed, playercyc
'Sprites: 1,2,3: player, 4,5: items, 6,7: npc1, 8: klettern
'Sprites: 9, 10: Objekte, 11,12,13: npc2 (drei zustae$nde)
'levels von player: 220, 102, 7

'--------------------
room0:
Data 130,265,"rock",0,0,"" 'object1, object2
Data 0,0,0,0,0 'door1 x,y,locked=1,to(Raumnummer),spez(1=Tuer nicht zeichnen)
Data 220,290,"key",0,0,"" 'item 1, item 2
Data 0,0,0,0,0,0 'ladder1x, ladder1bot, ladder1top; ladder2x,bot,top
Data "",0,0,0,0,"",0,0,0,0 'npc1$,npc1x, npc1y, npc1richtg, npc1speed
room1:
Data 0,0,"",239,262,"rock"
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "raccoon",160,240,0,0,"",0,0,0,0
room2:
Data 0,0,"",0,0,""
Data 260,196,0,4,1
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room3:
Data 40,160,"tree",160,160,"tree"
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "bird",40,15,0,15,"",0,0,0,0
room4:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 230,275,"mushroom",0,0,""
Data 253,85,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room5:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 123,270,"mushroom",270,160,"mushroom"
Data 230,296,182,170,182,85
Data "",0,0,0,0,"",0,0,0,0
room6:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 70,210,"crystal",270,210,"crystal"
Data 145,380,240,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room7:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 220,250,"berries",275,253,"berries"
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room8:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 170,270,"potion",0,0,""
Data 75,296,182,0,0,0
Data "bear",165,112,0,0,"",0,0,0,0
room9:
Data 25,160,"tree",0,0,""
Data 260,80,0,4,1
Data 0,0,"",0,0,""
Data 260,296,182,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room10:
Data 0,0,"",0,0,""
Data 130,7,0,12,1
Data 0,0,"",0,0,""
Data 140,270,90,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room11:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "frog",135,170,0,0,"",0,0,0,0
room12:
Data 0,0,"",0,0,""
Data 145,220,0,10,1
Data 248,242,"empty cup",0,0,""
Data 272,76,0,68,240,86
Data "squirrel",255,240,0,0,"",0,0,0,0
room13:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 220,350,300,0,0,0
Data "owl",110,120,1,20,"",0,0,0,0
room14:
Data 0,0,"",0,0,""
Data 72,165,1,15,1
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room15:
Data 0,0,"",0,0,""
Data 6,206,0,14,1
Data 0,0,"",0,0,""
Data 270,291,85,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room16:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room17:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "mouse",233,280,0,0,"",0,0,0,0
room18:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 240,290,178,0,0,0
Data "otter",56,133,0,0,"",0,0,0,0
room19:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "piggy",262,229,0,0,"",0,0,0,0
room20:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "piggy",262,229,0,0,"",0,0,0,0
room21:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 265,289,"teleport spell",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room22:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room23:
Data 0,0,"",0,0,""
Data 233,196,0,26,1
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room24:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room25:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 163,275,"yellow mushroom",37,271,"berries"
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room26:
Data 0,0,"",0,0,""
Data 185,218,1,36,1
Data 41,61,"potion",0,0,""
Data 0,0,0,0,0,0
Data "bunny",96,245,0,0,"",0,0,0,0
room27:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 168,62,"crystal",237,286,""
Data 52,85,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room28:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 35,63,"potion",148,276,"crystal"
Data 220,296,85,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room29:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 78,230,"spectrum gem",0,0,""
Data 145,380,240,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room30:
Data 152,243,"lok3",195,243,"lok2"
Data 195,243,0,24,1
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "train cat",240,243,0,0,"",0,0,0,0
room31:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "stork",270,237,0,8,"",0,0,0,0
room32:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 146,254,"grains",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room33:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "fox",254,240,0,15,"",0,0,0,0
room34:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 150,275,"green mushroom",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room35:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 109,302,"magnifyer",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room36:
Data 0,0,"",0,0,""
Data 80,190,0,26,1
Data 0,0,"",0,0,""
Data 153,380,274,0,0,0
Data "",0,0,0,0,"",0,0,0,0
room37:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 50,299,0,270,299,0
Data "frog saint",193,102,0,0,"",0,0,0,0
room38:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 0,0,0,0,0,0
Data "badger",60,250,0,0,"",0,0,0,0
room39:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 0,0,"",0,0,""
Data 83,299,126,245,319,297
Data "",0,0,0,0,"",0,0,0,0
room40:
Data 0,0,"",0,0,""
Data 0,0,0,0,0
Data 142,288,"emerald lily",0,0,""
Data 0,0,0,0,0,0
Data "",0,0,0,0,"",0,0,0,0

'------------------------


Sub loadRoomdata
 If roomNumber=0 Then Restore room0
 If roomNumber=1 Then Restore room1
 If roomNumber=2 Then Restore room2
 If roomNumber=3 Then Restore room3
 If roomNumber=4 Then Restore room4
 If roomNumber=5 Then Restore room5
 If roomNumber=6 Then Restore room6
 If roomNumber=7 Then Restore room7
 If roomNumber=8 Then Restore room8
 If roomNumber=9 Then Restore room9
 If roomNumber=10 Then Restore room10
 If roomNumber=11 Then Restore room11
 If roomNumber=12 Then Restore room12
 If roomNumber=13 Then Restore room13
 If roomNumber=14 Then Restore room14
 If roomNumber=15 Then Restore room15
 If roomNumber=16 Then Restore room16
 If roomNumber=17 Then Restore room17
 If roomNumber=18 Then Restore room18
 If roomNumber=19 Then Restore room19
 If roomNumber=20 Then Restore room20
 If roomNumber=21 Then Restore room21
 If roomNumber=22 Then Restore room22
 If roomNumber=23 Then Restore room23
 If roomNumber=24 Then Restore room24
 If roomNumber=25 Then Restore room25
 If roomNumber=26 Then Restore room26
 If roomNumber=27 Then Restore room27
 If roomNumber=28 Then Restore room28
 If roomNumber=29 Then Restore room29
 If roomNumber=30 Then Restore room30
 If roomNumber=31 Then Restore room31
 If roomNumber=32 Then Restore room32
 If roomNumber=33 Then Restore room33
 If roomNumber=34 Then Restore room34
 If roomNumber=35 Then Restore room35
 If roomNumber=36 Then Restore room36
 If roomNumber=37 Then Restore room37
 If roomNumber=38 Then Restore room38
 If roomNumber=39 Then Restore room39
 If roomNumber=40 Then Restore room40

 Read obj1x
 Read obj1y
 Read obj1name$

 Read obj2x
 Read obj2y
 Read obj2name$

 Read door1x
 Read door1y
 Read door1locked
 Read door1to
 Read door1spez

 Read item1x
 Read item1y
 Read item1name$
 Read item2x
 Read item2y
 Read item2name$

 Read ladder1x
 Read ladder1bot
 Read ladder1top
 Read ladder2x
 Read ladder2bot
 Read ladder2top

 Read npc1$
 Read npc1x
 Read npc1y
 Read npc1richtg
 Read npc1speed
 Read npc2$
 Read npc2x
 Read npc2y
 Read npc2richtg
 Read npc2speed

' ---- Zusaetzliche Objekte
If roomnumber=12 And squirreldrink=1 Then
  obj1name$="hot chocolate"
  obj1x=248:obj1y=242
EndIf

If roomnumber=15 And generator1=1 Then
  obj1name$="crystal"
  obj1x=79:obj1y=53
EndIf

If roomnumber=15 And generator1=2 Then
  obj1name$="spectrum gem"
  obj1x=75:obj1y=55
EndIf

If roomnumber=15 And bunnyquest=2 Then
 npc1$="happybunny"
 npc1x=116
 npc1y=254
 npc1richtg=0
 npc1speed=0
EndIf

If roomnumber=16 And generator2=1 Then
  obj1name$="crystal"
  obj1x=188:obj1y=263
EndIf

If roomnumber=26 And bunnyquest=2 Then
 npc1$="happybunny"
 npc1y=235
EndIf

If roomnumber=26 And bunnyweg=1 Then
 npc1$=""
 npc1x=0
 npc1y=0
EndIf

If roomnumber=26 And elily=3 Then
 obj1name$="emerald lily"
 obj1x=116:obj1y=268
 door1spez=0
 door1locked=0
EndIf

If roomnumber=30 And ractrainquest<2 Then
 obj1name$=""
 obj2name$=""
 obj1x=0
 obj2x=0
 door1x=0
 door1y=0
EndIf

End Sub

'-----------------------------------------------

Sub drawPlayer
 If playercyc=1 Then
  Sprite show #1,playerx, playery,1, playerrichtg
 ElseIf playercyc=2 Then
  Sprite show #2,playerx, playery,1, playerrichtg
 ElseIf playercyc=3 Then
  Sprite show #3,playerx, playery,1,playerrichtg
 ElseIf playercyc=8 Then
  Sprite show #8,playerx, playery,1,playerrichtg
 EndIf
End Sub

Sub hidePlayer
 If playercyc=1 Then
  Sprite hide #1
 ElseIf playercyc=2 Then
  Sprite hide #2
 ElseIf playercyc=3 Then
  Sprite hide #3
 ElseIf playercyc=8 Then
  Sprite hide #8
 EndIf
End Sub
'----------------------------------------
Sub drawNpc
If npc1x<>0 Then
 If npc1cyc=1 Then
  Sprite show #6,npc1x, npc1y,1,npc1richtg
 ElseIf npc1cyc=2 Then
  Sprite show #7,npc1x, npc1y,1,npc1richtg
 EndIf
EndIf
If npc2x<>0 Then
 If npc2cyc=1 Then
  Sprite show #11,npc2x, npc2y,1,npc2richtg
 ElseIf npc2cyc=2 Then
  Sprite show #12,npc2x, npc2y,1,npc2richtg
 ElseIf npc2cyc=3 Then
  Sprite show #13,npc2x, npc2y,1,npc2richtg
 EndIf
EndIf
End Sub

Sub hideNpc
If npc1x<>0 Then
 If npc1cyc=1 Then
  Sprite hide #6
 ElseIf npc1cyc=2 Then
  Sprite hide #7
 EndIf
EndIf
If npc2x<>0 Then
 If npc2cyc=1 Then
  Sprite hide #11
 ElseIf npc2cyc=2 Then
  Sprite hide #12
 ElseIf npc2cyc=3 Then
  Sprite hide #13
 EndIf
EndIf
End Sub
'---------------------------------------
Sub drawRoom
 CLS
 Load image "b:mosswood/room"+Str$(roomNumber)+".bmp"
End Sub
'-----------------------------------
Sub drawRoomdata
 If door1x<>0 And door1y<>0 Then
  If door1spez=0 Then 'doorspez heisst, tuer nicht zeichnen, z.b. hoehle
   If door1locked=0 Then
    Box door1x,door1y,50,80,2,RGB(beige),RGB(black)
   ElseIf door1locked=1 Then
    Box door1x,door1y,50,80,2,RGB(beige),RGB(brown)
    Circle door1x+35,door1y+40, 3,,,RGB(beige),RGB(beige)
    EndIf
   EndIf
  EndIf
 EndIf

 If ladder1x<>0 Then drawLadder(ladder1x,ladder1bot, ladder1top)
 If ladder2x<>0 Then drawLadder(ladder2x,ladder2bot, ladder2top)

 If obj1name$<>"" Then Sprite show #9, obj1x, obj1y,1
 If obj2name$<>"" Then Sprite show #10, obj2x, obj2y,1
 If item1name$<>"" Then Sprite show #4, item1x, item1y,1
 If item2name$<>"" Then Sprite show #5, item2x, item2y,1
End Sub
'-----------------------
Sub drawLadder(lx,lbot,ltop)
 Box lx,ltop,2,(lbot-ltop),,RGB(brown)
 Box lx+25,ltop,2,lbot-ltop,,RGB(brown)
 For i=1 To (lbot-ltop)-10 Step 10
  Box lx,ltop+5+i,25,2,,RGB(brown)
 Next i
End Sub

'-----------------------
Sub initObj(objname$, obnum)
'Muss vor Raum Zeichnen stattfinden
 If objname$="rock" Then
  If obnum=9 Then
   Sprite LOADBMP #9, "B:/mosswood/rock.bmp"
  ElseIf obnum=10 Then
   Sprite LOADBMP #10, "B:/mosswood/rock.bmp"
  EndIf
 EndIf

 If objname$="tree" Then
  If obnum=9 Then
   Sprite LOADBMP #9, "B:/mosswood/tree1.bmp"
  ElseIf obnum=10 Then
   Sprite LOADBMP #10, "B:/mosswood/tree1.bmp"
  EndIf
 EndIf

 If objname$="crystal" Then
  If obnum=9 Then
   Sprite LOADBMP #9, "B:/mosswood/crystal.bmp"
  ElseIf obnum=10 Then
   Sprite LOADBMP #10, "B:/mosswood/crystal.bmp"
  EndIf
 EndIf

 If objname$="spectrum gem" Then
  If obnum=9 Then
   Sprite LOADBMP #9, "B:/mosswood/spectrum gem.bmp"
  ElseIf obnum=10 Then
   Sprite LOADBMP #10, "B:/mosswood/spectrum gem.bmp"
  EndIf
 EndIf

 If objname$="hot chocolate" Then
  If obnum=9 Then
   Sprite LOADBMP #9, "B:/mosswood/hot chocolate.bmp"
  ElseIf obnum=10 Then
   Sprite LOADBMP #10, "B:/mosswood/hot chocolate.bmp"
  EndIf
 EndIf

  If objname$="lok2" Then
  If obnum=9 Then
   Sprite LOADBMP #9, "B:/mosswood/lok2.bmp"
  ElseIf obnum=10 Then
   Sprite LOADBMP #10, "B:/mosswood/lok2.bmp"
  EndIf
 EndIf

  If objname$="lok3" Then
  If obnum=9 Then
   Sprite LOADBMP #9, "B:/mosswood/lok3.bmp"
  ElseIf obnum=10 Then
   Sprite LOADBMP #10, "B:/mosswood/lok3.bmp"
  EndIf
 EndIf

  If objname$="emerald lily" Then
  If obnum=9 Then
   Sprite LOADBMP #9, "B:/mosswood/emerald lily.bmp"
  ElseIf obnum=10 Then
   Sprite LOADBMP #10, "B:/mosswood/emerald lily.bmp"
  EndIf
 EndIf

End Sub
'-----------------------------
Sub initNpc(nname$,nnb)
 npc1cyc=1
 npc2cyc=1
 npc1rangeA=0
 npc1rangeB=300
 npc2rangeA=0
 npc2rangeB=300
'npc1walking: 1=gehend, 2=stationaer mit 2 zustaenden

 If nnb=1 And nname$<>"" Then
  npcld$="B:/mosswood/"+nname$+"1"+".bmp"
  Sprite LOADBMP #6, npcld$
  npcld$="B:/mosswood/"+nname$+"2"+".bmp"
  Sprite LOADBMP #7, npcld$
  npc1walkingtime=0
  npc1idletime=0

  If nname$="bird" Then
   npc1walking=1 : maxwt=100
   npc1rangeA=30
   npc1rangeB=270
  EndIf

  If nname$="owl" Then
   npc1walking=1 : maxwt=100
   npc1rangeA=70
   npc1rangeB=115
  EndIf

  If nname$="stork" Then
   npc1walking=1 : maxwt=90
   npc1rangeA=30
   npc1rangeB=290
  EndIf

  If nname$="fox" Then
   npc1walking=1 : maxwt=90
   npc1rangeA=30
   npc1rangeB=290
  EndIf

  If nname$="raccoon" Then
   npc1walking=2
  EndIf

  If nname$="bear" Then
   npc1walking=2
  EndIf

  If nname$="squirrel" Then
   npc1walking=2
  EndIf

  If nname$="frog" Then
   npc1walking=2
  EndIf

  If nname$="piggy" Then
   npc1walking=2
  EndIf

  If nname$="mouse" Then
   npc1walking=2
  EndIf

  If nname$="bunny" Then
   npc1walking=2
  EndIf

  If nname$="happybunny" Then
   npc1walking=2
  EndIf

  If nname$="otter" Then
   npc1walking=2
  EndIf

  If nname$="train cat" Then
   npc1walking=2
  EndIf

  If nname$="frog saint" Then
   npc1walking=2
  EndIf

  If nname$="badger" Then
   npc1walking=2
  EndIf


 ElseIf nnb=2 Then
  Sprite LOADBMP #11, "B:/mosswood/"+nname$+"1"+".bmp"
  Sprite LOADBMP #12, "B:/mosswood/"+nname$+"2"+".bmp"
  Sprite LOADBMP #13, "B:/mosswood/"+nname$+"3"+".bmp"
 EndIf
End Sub
'-----------------------------
Sub initItem(itemname$, itnum)
'Muss vor Raum Zeichnen stattfinden
itchkflag=0
If itemfromroom(roomnumber,itnum-3)<>0 Then itchkflag=1

If itchkflag=1 Then
 If itnum=4 Then
 item1x=0
 item1y=0
 item1name$=""
 EndIf
 If itnum=5 Then
 item2x=0
 item2y=0
 item2name$=""
 EndIf

EndIf
 If itemname$="key" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/key.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/key.bmp"
  EndIf
 EndIf

 If itemname$="mushroom" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/mushroom.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/mushroom.bmp"
  EndIf
 EndIf

 If itemname$="crystal" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/crystal.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/crystal.bmp"
  EndIf
 EndIf

 If itemname$="berries" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/berries.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/berries.bmp"
  EndIf
 EndIf

 If itemname$="potion" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/potion.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/potion.bmp"
  EndIf
 EndIf

 If itemname$="empty cup" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/empty cup.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/empty cup.bmp"
  EndIf
 EndIf

 If itemname$="yellow mushroom" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/yellow mushroom.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/yellow mushroom.bmp"
  EndIf
 EndIf

  If itemname$="green mushroom" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/green mushroom.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/green mushroom.bmp"
  EndIf
 EndIf

 If itemname$="spectrum gem" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/spectrum gem.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/spectrum gem.bmp"
  EndIf
 EndIf

  If itemname$="grains" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/grains.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/grains.bmp"
  EndIf
 EndIf

 If itemname$="magnifyer" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/magnifyer.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/magnifyer.bmp"
  EndIf
 EndIf

 If itemname$="map" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/map.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/map.bmp"
  EndIf
 EndIf

  If itemname$="emerald lily" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/emerald lily.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/emerald lily.bmp"
  EndIf
 EndIf

  If itemname$="vegan butter" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/vegan butter.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/vegan butter.bmp"
  EndIf
 EndIf

  If itemname$="teleport spell" Then
  If itnum=4 Then
   Sprite LOADBMP #4, "B:/mosswood/teleport spell.bmp"
  ElseIf itnum=5 Then
   Sprite LOADBMP #5, "B:/mosswood/teleport spell.bmp"
  EndIf
 EndIf


End Sub
'-------------------------
Sub NpcMovelogic
 npcmaxwt=120
 If npc1$="owl" Then npcmaxwt=300
 If npc1$="stork" Then
  If npc1richtg=1 And npc1x<playerx+50 And npc1x>playerx-20 Then npc1walking=0
  If npc1richtg=0 And npc1x>playerx-30 And npc1x<playerx+10 Then npc1walking=0
 If npc1walking=0 And npc1x<playerx-90  Then npc1walking=1
 If npc1walking=0 And npc1x>playerx+90  Then npc1walking=1
 EndIf

 If npc1x<>0 Then
  If npc1walking=1 Then
   npc1walktime=npc1walktime+1
    If npc1walktime>npcmaxwt Then
     hidenpc
     npc1walktime=0
     npc1x=npc1x+npc1speed
     If npc1x<npc1rangeA Then npc1richtg=0 : npc1speed=-npc1speed
     If npc1x>npc1rangeB Then npc1richtg=1 : npc1speed=-npc1speed
     If npc1cyc=1 Then
      'Sprite swap 6,7,npc1richtg
      npc1cyc=2
     ElseIf npc1cyc=2 Then
      'Sprite swap 7,6,npc1richtg
      npc1cyc=1
     EndIf
     drawnpc
   'Sprite next #6, npc1x,npc1y
   'Sprite next #7, npc1x,npc1y
   'Sprite move
   FRAMEBUFFER copy f,n
  EndIf
 EndIf

  If npc1walking=2 Then
   npc1idletime=npc1idletime+1
   If npc1idletime>700 Then
    npc1idletime=0
    hidenpc
    If npc1cyc=1 Then
     'Sprite swap 6,7,npc1richtg
     npc1cyc=2
    ElseIf npc1cyc=2 Then
     'Sprite swap 7,6,npc1richtg
     npc1cyc=1
    EndIf
    drawnpc
    FRAMEBUFFER copy f,n
   EndIf
  EndIf

 EndIf
End Sub

'------------------- WALK ---------
Sub walk
 checkstopline
 If walking=0 Then GoTo yuyu
 If playerx>290 And playerrichtg=0 Then
  ortsw
  GoTo yuyu
 EndIf
 If playerx<15 And playerrichtg=1 Then ortsw : Exit Sub

  playerx=playerx+playerspeed
  If playercyc=1 Then
   Sprite swap 1,2,playerrichtg : playercyc=2
  ElseIf playercyc=2 Then
   Sprite swap 2,1,playerrichtg : playercyc=1
  EndIf
  idletime=0
  Sprite next #1, playerx, playery
  Sprite next #2, playerx, playery
  Sprite move
  FRAMEBUFFER copy f,n
 yuyu:
 walktime=0
End Sub

'------------------- CLIMB ---------
Sub climb
 If playery>240 And climbr=2 Then
  ortsw
  GoTo yuyuc
 EndIf
 If playery<-30 And climbr=1 Then ortsw : Exit Sub

If activeladder=1 Then
 If climbr=1 And playery<ladder1top-81 Then climbing=0 : activeladder=0 : lvlch=1:GoTo yuyuc
 If climbr=2 And playery>ladder1bot-80 Then climbing=0 : activeladder=0 : lvlch=1:GoTo yuyuc
EndIf

If activeladder=2 Then
 If climbr=1 And playery<ladder2top-81 Then climbing=0 : activeladder=0 : lvlch=1:GoTo yuyuc
 If climbr=2 And playery>ladder2bot-80 Then climbing=0 : activeladder=0 : lvlch=1:GoTo yuyuc
EndIf
  Sprite hide #8
  If climbr=1 Then playery=playery-15
  If climbr=2 Then playery=playery+15

  idletime=0
  'Sprite next #8, playerx, playery
  'Sprite move
  Sprite show #8,playerx,playery,1,clseite
  If clseite=0 Then clseite=1:GoTo clspr
  If clseite=1 Then clseite=0
  clspr:
  FRAMEBUFFER copy f,n
 yuyuc:
 climbtime=0
 If lvlch=1 Then
 hideplayer
  If roomnumber=12 And playery>50 Then playery=220
  If playery>180 And playery<230 Then playery=220
  If playery>80 And playery<120 Then playery=102
  If playery<61 Then playery=7
If roomnumber=39 And playery>220 Then playery=220
If roomnumber=39 And playery<40 Then playery=40
  lvlch=0
  playercyc=3
  drawplayer
  FRAMEBUFFER copy f,n
 EndIf
End Sub
'-----------------------
Sub checkstopline
 If roomnumber=5 And playery=102 And playerx<155 And playerrichtg=1 Then walking=0
 If roomnumber=5 And playery>102 And playerx>270 And playerrichtg=0 Then walking=0
 If roomnumber=5 And playery=7 And playerx>165 And playerrichtg=0 Then walking=0
If roomnumber=4 And playery=7 And playerx<245 And playerrichtg=1 Then walking=0
If roomnumber=6 And playerx<50 And playerrichtg=1 Then walking=0
If roomnumber=8 And playerx>270 And playerrichtg=0 And playery=220 Then walking=0
If roomnumber=8 And playerx<30 And playerrichtg=1 And playery=220 Then walking=0
If roomnumber=9 And playerx>280 And playerrichtg=0 And playery=102 Then walking=0
If roomnumber=9 And playerx<240 And playerrichtg=1 And playery=102 Then walking=0
If roomnumber=10 And playerx<110 And playerrichtg=1 And playery=7 Then walking=0
If roomnumber=10 And playerx>170 And playerrichtg=0 And playery=7 Then walking=0
If roomnumber=18 And playerx<156 And playerrichtg=1 And playery=102 Then walking=0
If roomnumber=22 And playerx>24 And playerrichtg=0 And playery=102 Then walking=0
If roomnumber=30 And playerx>225 And playerrichtg=0 Then walking=0
If roomnumber=39 And playerx>260 And playerrichtg=0 Then walking=0
If roomnumber=39 And playerx<70 And playerrichtg=1 Then walking=0
If roomnumber=39 And playerx>105 And playerrichtg=0 And playery=40 Then walking=0


End Sub

Sub checktalk
 If npc1x=0 And npc2x=0 Then Exit Sub
 If npc1$="otter" And playery=220 Then Exit Sub
 If npc1$="otter" And playery=102 And playerx<150 Then talk(npc1$,npc1x,npc1y)

 If playerx>npc1x-70 And playerx<npc1x+80 And npc1x<>0 Then
  If playery>npc1y-82 And playery<npc1y+160 Then
   talk(npc1$,npc1x,npc1y)
  End If
 End If
 If playerx>npc2x-70 And playerx<npc2x+80 And npc2x<>0 Then
  If playery>npc2y-82 And playery<npc2y+160 Then
   talk(npc2$,npc2x,npc2y)
  End If
 End If
End Sub
'-------------------TALK ------
Sub talk(partner$,partx,party)

 If partx>240 Then partx=240
 If partx<11 Then partx=11
 If party<11 Then party=11

 If partner$="raccoon" Then
  If spectalk$<>"" Then
   Print @(30, party-50) spectalk$
   If raccoonfeed>10 And raccoonfeed<100 Then
    Print @(partx-50, party-39) "There are other types of"
    Print @(partx-50, party-28) "croissants, you know..."
   EndIf
   If raccoonfeed>99 And ractrainquest<2 Then
    ractrainquest=2
    Print @(partx-80, party-39) "Let's see if I can"
    Print @(partx-80, party-28) "get that train running."
   EndIf
   GoTo endtalk
  EndIf
  If raccoonfirst=0 And raccoonfeed=0 Then
   Print @(partx-10, party-30) "I am hungry."
   raccoonfirst=1
   racquest=1
   GoTo endtalk
  EndIf
  If raccoonfirst=0 And raccoonfeed>0 Then
   Print @(partx-10, party-30) "'ello."
   raccoonfirst=1
   GoTo endtalk
  EndIf

  If raccoonfirst=1 Then
   If raccoonfeed=0 Then
    Print @(partx-60, party-41) "Do you have anything"
Print @(partx-60, party-30) "to eat for me?"
    racquest=1
    GoTo endtalk
   EndIf
   If raccoonfeed=1 Then Print @(partx-40, party-41) "You are nice.":Print @(partx-80, party-30) "I am only a little bit hungry.": racquest=1:GoTo endtalk
   If raccoonfeed=2 Then Print @(partx-80, party-52) "My friend, do you have any":Print @(partx-80, party-41) "munchings and crunchings?":racquest=1:GoTo endtalk
   If raccoonfeed=3 Then Print @(partx-115, party-41) "I am almost not hungry anymore...":Print @(partx-115, party-30) "Almost."    :racquest=1:GoTo endtalk
   If raccoonfeed>3 And raccoonfeed<10 Then Print @(partx-80, party-41) "I have an intense craving ":Print @(partx-60, party-30) "for a croissant." : GoTo endtalk
   If raccoonfeed>9 And raccoonfeed<100 Then Print @(partx-80,party-41) "I feel energized!" : GoTo endtalk
   If raccoonfeed>99 And raccoonfeed<1000 Then
  Print @(partx-80,party-41) "Now I have cravings for an"
  Print @(partx-80,party-30) "infinity croissant."
  GoTo endtalk
  EndIf
 If raccoonfeed>999 Then
   Print @(20,party-52) "I decided to join the bunny"
  Print @(20,party-41) "as an assistant baker."
  Print @(20,party-30) "On Wednesdays and Fridays."
  GoTo endtalk
 EndIf
   EndIf
  EndIf
 EndIf


  If partner$="badger" Then
  If spectalk$<>"" Then Print @(20, party-62) spectalk$:GoTo endtalk
  If badgerquest=0 Then
   Print @(20, party-62) "Take this special leaf."
   Print @(20, party-51) "It is needed for my favorite"
   Print @(20, party-40) "recipe, 'Space Cake'."
   takeitem("leaf")
   badgerquest=1
   GoTo endtalk
  EndIf
  If badgerquest=1 Then
   Print @(partx-10, party-62) "Did you bake a"
   Print @(partx-10, party-51) "'Space Cake'?"
   GoTo endtalk
  EndIf
  If badgerquest=2 Then
   Print @(partx-10, party-62) "That cake was"
   Print @(partx-10, party-51) "so yummy!"
   GoTo endtalk
  EndIf
  GoTo endtalk
 EndIf

 If partner$="bird" Then
  If spectalk$<>"" Then
   Print @(partx-10, party+60) spectalk$
   GoTo endtalk
  EndIf
 EndIf

 If partner$="bear" Then
  If spectalk$<>"" Then
   If Len(spectalk$)<10 Then
   Print @(partx-5, party-42) spectalk$
   If spectalk$="OMG yum!" Then
    Play tone 200,170,40
    Play tone 140,220,30
    Play tone 230,140,40
    Play tone 150,240,30
    Print @(partx-60, party-31) "I'ma tell u a secret."
    Print @(partx-60, party-20) "The mouse likes potions."
   EndIf
   GoTo endtalk
   EndIf
   Print @(partx-110, party-41) Left$(spectalk$,21)
   Print @(partx-110, party-30) Mid$(spectalk$,22)
   GoTo endtalk
  EndIf
  If bearfirst=0 Then
   Print @(partx-10, party-30) "Hullo!"
   bearfirst=1:GoTo endtalk
  EndIf
  If bearfirst=1 Then
   bearanswer=Int(Rnd*6)+1
   Select Case bearanswer
    Case 1
     Print @(partx-40, party-30) "Found any crystals?"
     GoTo endtalk
    Case 2
     Print @(partx-80, party-30) "The raccoon is always hungry."
     GoTo endtalk
    Case 3
     Print @(partx-35, party-41) "Yummy berries can"
     Print @(partx-35, party-30)"be found in the forest."
     GoTo endtalk
    Case 4
     Print @(partx-60, party-41) "If you need anything from "
     Print @(partx-60, party-30) "the cellar, just take it."
     GoTo endtalk
    Case 5
     Print @(partx-10, party-41) "I wonder if the sun"
      Print @(partx-10, party-30) "is shining outside."
    Case 6
     Print @(partx-60, party-52) "Some berries and mushrooms"
      Print @(partx-60, party-41) "grow back after"
      Print @(partx-60, party-30)"you've picked them."
     GoTo endtalk
    End Select
  EndIf
 EndIf

 If partner$="frog" Then
  If spectalk$="*burp*" Then Print @(partx-10,party-30) spectalk$:GoTo endtalk
  If spectalk$<>"" Then
   Print @(partx-110, party-41) Left$(spectalk$,30)
   Print @(partx-110, party-30) Mid$(spectalk$,31)
   GoTo endtalk
  EndIf
  If frogfirst=0 Then
   Print @(partx-110, party-85) "Good morrow, wayworn wanderer."
   Print @(partx-110, party-74) "Pray thee, rest thy boots beside"
   Print @(partx-110, party-63) "mine humble pond. The reeds do"
   Print @(partx-110, party-52) "whisper softly, and no ill befalleth"
   Print @(partx-110, party-41) "those who share discourse with"
   Print @(partx-110, party-30) "Sir Frogge this eve."
   frogfirst=1:GoTo endtalk
  EndIf
  If frogfirst=1 And frogshroom=0 Then
   froganswer=Int(Rnd*5)+1
   Select Case froganswer
    Case 1
     Print @(partx-110, party-52) "Tell me, good traveller,"
     Print @(partx-110, party-41) "what tidings drift"
     Print @(partx-110, party-30) "beyond the marsh and meadow?"
     GoTo endtalk
    Case 2
     Print @(partx-110, party-63) "Ah... the house amidst the elder"
     Print @(partx-110, party-52) "branches. Tell me true, wanderer,"
     Print @(partx-110, party-41) "seekest thou shelter there..."
     Print @(partx-110, party-30) "or answers?"
     GoTo endtalk
    Case 3
     Print @(partx-110, party-41) "Ah... a golden key, sayest thou?"
     Print @(partx-110, party-30) "I know naught of such things."
     GoTo endtalk
    Case 4
     Print @(partx-110, party-63) "You speak truly; I am no sir."
     Print @(partx-110, party-52) "I am Sir Frogge only in manner"
     Print @(partx-110, party-41) "of speech, not in birth nor"
     Print @(partx-110, party-30) "in station of kin."
     GoTo endtalk
    Case 5
     Print @(partx-110, party-41) "Common though they be, the mountain"
      Print @(partx-110, party-30) "crystals still find purpose."
     GoTo endtalk
    End Select
  EndIf
  If frogfirst=1 And frogshroom=1 Then
     Print @(partx-110, party-63) "The world is vast,"
     Print @(partx-110, party-52) "more than pond and reed."
     Print @(partx-110, party-41) "All things are one breath,"
     Print @(partx-110, party-30) "and I but a ripple."
     GoTo endtalk
  EndIf
  If frogfirst=1 And frogshroom=2 Then
     Print @(partx-110, party-63) "The Frogge Saint dwelleth deep"
     Print @(partx-110, party-52) "within a cavern of the mount."
     Print @(partx-110, party-41) "Yet no traveller may find"
     Print @(partx-110, party-30) "the hidden passage by chance."
     FRAMEBUFFER copy f,n
     Do
     pfk$=Inkey$
     If pfk$<>"" Then Exit Do
     Loop
     Print @(partx-110, party-63) "Place the Emerald Lily upon   "
     Print @(partx-110, party-52) "the ancient stone pedestal,   "
     Print @(partx-110, party-41) "and the mountain shall reveal "
     Print @(partx-110, party-30) "the secret way below.         "
     If elily=0 Then elily=1
     GoTo endtalk
  EndIf

 EndIf

 If partner$="owl" Then
  If spectalk$<>"" Then
   Print @(partx-40, party-30) spectalk$
   GoTo endtalk
  EndIf
  If owlfirst=0 Then
   Print @(partx-40, party-30) "Hi!"
   owlfirst=1:GoTo endtalk
  EndIf
  If owlfirst=1 Then
   owlagain:
   owlanswer=Int(Rnd*4)+1
   Select Case owlanswer
    Case 1
     Print @(partx-40, party-41) "Sir Frogge likes mushrooms."
     Print @(partx-40, party-30) "Especially green ones."
     GoTo endtalk
    Case 2
     If squirreldrink=0 Then
      Print @(partx-40, party-52) "The squirrel is grumpy"
      Print @(partx-40, party-41) "because he is"
      Print @(partx-40, party-30) "out of hot chocolate."
      sqrlquest=1
     EndIf
     If squirreldrink>0 Then
      Print @(partx-40, party-52) "Good thing"
      Print @(partx-40, party-41) "you filled the"
      Print @(partx-40, party-30) "squirrel's mug."
     EndIf
     GoTo endtalk
    Case 3
     If bkryquest=0 Then
      Print @(partx-60, party-41) "I miss the time when the"
      Print @(partx-60, party-30) "forest bakery was still open."
      bkryquest=1:GoTo endtalk
     EndIf
     If bkryquest=1 And bunnyquest<2 Then
       Print @(partx-60, party-41) "The bunny used to be"
       Print @(partx-60, party-30) "a baker. But not anymore."
       GoTo endtalk
     EndIf
     If bkryquest=2 Then
      Print @(partx-60, party-41) "I'm so happy that the"
      Print @(partx-60, party-30) " bakery is open again."
     GoTo endtalk
     EndIf
     GoTo owlagain
    Case 4
     Print @(partx-40, party-30) "Hooo-hooo!"
     GoTo endtalk
    End Select
  EndIf
 EndIf

 If partner$="squirrel" Then
  If spectalk$<>"" Then
   If Len(spectalk$)>30 Then
    Print @(100,party-51) Left$(spectalk$,27)
    Print @(100,party-40) Mid$(spectalk$,29)
   GoTo endtalk
   EndIf
   Print @(partx-10-Len(spectalk$)*5, party-40) spectalk$
   GoTo endtalk
  EndIf
  If squirrelfirst=0 Then
   Print @(partx-40, party-40) "Hi there."
   squirrelfirst=1:GoTo endtalk
  EndIf
  If sqhigh>0 Then
   Print @(partx-40, party-40) "*giggle*"
   sqhigh=sqhigh-1:GoTo endtalk
  EndIf
  If squirrelfirst=1 Then
   squirrelanswer=Int(Rnd*7)+1
   If squirrelanswer=lastanswer Then
    squirrelanswer=squirrelanswer+1
    If squirrelanswer=8 Then     squirrelanswer=1
   EndIf
   lastanswer=squirrelanswer
   Select Case squirrelanswer
    Case 1
     Print @(partx-60, party-40) "Nice to meet you."
     GoTo endtalk
    Case 2
    If squirreldrink=0 Then
     Print @(partx-70, party-40) "My cup is empty."
     sqrlquest=1
    EndIf
    If squirreldrink=1 Then
     Print @(partx-112, party-40) "I feel squirrely today."
    EndIf
     GoTo endtalk
    Case 3
     If squirreldrink=0 Then
     Print @(partx-80, party-51) "I wish I had some"
     Print @(partx-80, party-40) "hot chocolate."
     sqrlquest=1
     EndIf
     If squirreldrink=1 Then
     Print @(partx-150, party-51) "Thank you so much"
     Print @(partx-150, party-40) "for the hot chocolate."
     EndIf
     GoTo endtalk
    Case 4
     Print @(partx-100, party-62) "Do you like books?"
     Print @(partx-100, party-51) "I have a library"
     Print @(partx-100, party-40) "upstairs."
     GoTo endtalk
    Case 5
     Print @(partx-120, party-51) "I love hot chocolate"
      Print @(partx-120, party-40) "even more than books."
     GoTo endtalk
    Case 6
    If bkryquest<2 Then
     Print @(partx-100, party-62) "Everything was better"
     Print @(partx-100, party-51) "when the forest bakery"
     Print @(partx-100, party-40) "was still open."
     bkryquest=1
     EndIf
    If bkryquest=2 Then
     Print @(partx-100, party-62) "I'm so happy"
     Print @(partx-100, party-51) "that the forest bakery"
     Print @(partx-100, party-40) "is back."
     EndIf
     GoTo endtalk
    Case 7
     If squirreldrink=0 Then
     Print @(partx-100, party-62) "I wish my cup was"
     Print @(partx-100, party-51) "filled to the brim"
     Print @(partx-100, party-40) "with hot chocolate."
     sqrlquest=1
     EndIf
     If squirreldrink=1 Then
     Print @(partx-100, party-62) "Nothing better than"
     Print @(partx-100, party-51) "a steaming cup of"
     Print @(partx-100, party-40) "hot chocolate."
     EndIf
     GoTo endtalk
    End Select
  EndIf
 EndIf

 If partner$="mouse" Then
 partx=200
   If spectalk$<>"" Then
    If Len(spectalk$)<16 Then Print @(partx-20, party-20) spectalk$ Else Print @(15, 150) spectalk$
   GoTo endtalk
  EndIf
  Print @(partx-120, party-200) "I've collected some stuff."
  Print @(partx-120, party-189) "Do you need anything?"
  Print @(partx-120, party-178) "    Ask for oil"
  Print @(partx-120, party-167) "    Ask for sugar"
  Print @(partx-120, party-156) "    Ask for cinnamon"
  Print @(partx-120, party-145) "    Ask for butter"
 aupos=party-178
 Print @(partx-120,aupos) "->"
 FRAMEBUFFER copy f,n
 itslflg=0

 Do
  ik$=Inkey$
  If ik$<>"" Then
   Select Case Asc(ik$)
   Case 128
    Print @(partx-120,aupos) "  "
    If aupos=party-178 Then
     aupos=party-145
    Else
     aupos=aupos-11
    EndIf
    Print @(partx-120,aupos) "->"
    FRAMEBUFFER copy f,n
   Case 129
    Print @(partx-120,aupos) "  "
    If aupos=party-145 Then
     aupos=party-178
    Else
     aupos=aupos+11
    EndIf
    Print @(partx-120,aupos) "->"
    FRAMEBUFFER copy f,n
   Case 27: itslflg=0:Exit Do
   Case 13: itslflg=1:Exit Do
   End Select
  EndIf
 Loop
  If itslflg=0 Then GoTo direktraus
  If itslflg=1 Then
   If aupos=party-178 Then
    If oil=1 Then
     Print @(partx-120, party-123) "You aready have oil."
     GoTo endtalk
    EndIf
    If oil=0 Then
     If mousecredit>0 Then
      Print @(partx-120, party-123) "OK, here you go."
      mousecredit=mousecredit-1
      oil=1
      takeitem("oil")
      GoTo endtalk
     ElseIf mousecredit=0 Then
      Print @(partx-120, party-123) "I'd trade it for potion."
     EndIf
    EndIf
   EndIf
   If aupos=party-167 Then
    If sugar=1 Then Print @(partx-120, party-123) "You aready have sugar." :GoTo endtalk
    If sugar=0 Then
     If mousecredit>0 Then
     Print @(partx-120, party-123) "OK, here you go."
     mousecredit=mousecredit-1
     sugar=1
     takeitem("sugar")
     GoTo endtalk
     ElseIf mousecredit=0 Then
      Print @(partx-120, party-123) "I'd trade it for potion."
     EndIf
    EndIf
   EndIf
   If aupos=party-156 Then
    If cinnamon=1 Then Print @(partx-120, party-123) "You aready have cinnamon.":GoTo endtalk
    If cinnamon=0 Then
     If mousecredit>0 Then
     Print @(partx-120, party-123) "OK, here you go."
     mousecredit=mousecredit-1
     cinnamon=1
     takeitem("cinnamon")
     GoTo endtalk
     ElseIf mousecredit=0 Then
      Print @(partx-120, party-123) "I'd trade it for potion."
     EndIf
    EndIf
   EndIf

   If aupos=party-145 Then
    Print @(partx-150, party-123) "The otter has butter."
    Print @(partx-150, party-112) "He might trade it for a donut."
   GoTo endtalk
   EndIf

EndIf
EndIf

 If partner$="piggy" Then
  If spectalk$<>"" Then
   If Len(spectalk$)>30 Then
    Print @(1,party-40) spectalk$
    GoTo endtalk
   EndIf
   Print @(partx-15-Len(spectalk$)*5, party-40) spectalk$
   GoTo endtalk
  EndIf
  If piggyfirst=0 Then
   Print @(partx-40, party-40) "Howdy!"
   piggyfirst=1:GoTo endtalk
  EndIf
  If piggyfirst=1 Then
   If wheatgrown=0 Then
    Print @(partx-100, party-50) "I would like to"
    Print @(partx-100, party-39) "sow some wheat but"
    Print @(partx-100, party-28) "I don't have grains."
    piggyquest=1
    GoTo endtalk
   EndIf ' if wheatgrown=0
   If wheatgrown=1 Then
    Print @(30, party-50) "The grains have sprouted."
    Print @(30, party-39) "Come back soon to see them grow."
    wheatgrown=2
    GoTo endtalk
   EndIf ' if wheatgrown=1
   If wheatgrown=2 Then
    If roomnumber=19 Then
     Print @(partx-100, party-50) "The grains are growing."
     GoTo endtalk
    EndIf
    Print @(partx-100, party-50) "The wheat is"
    Print @(partx-100, party-39) "growing nicely."
    If flour=0 And gametime>wheattime+3 Then
     Print @(partx-100, party-28) "I made some flour."
     Print @(partx-100, party-18) "here, take some."
     takeitem("flour")
     flour=1
     bkryst=bkryst+1
    EndIf ' flour
    GoTo endtalk
   EndIf ' if wheatgrown=2
  EndIf ' if piggyfirst=1
 EndIf

 If partner$="happybunny" Then
  If spectalk$<>"" Then
   If Len(spectalk$)>30 Then
    Print @(100,party-51) Left$(spectalk$,27)
    Print @(100,party-40) Mid$(spectalk$,29)
    GoTo endtalk
   EndIf
   Print @(30,party-40) spectalk$
   GoTo endtalk
  EndIf
  If roomnumber=15 And vbutterbunny=0 Then
   Print @(partx-100, party-61) "Could you ask the"
   Print @(partx-100, party-50) "otter for some butter?"
   Print @(partx-100, party-39) "BTW, he likes donuts."
   otterdonutquest=1
   GoTo endtalk
  EndIf
  If gamef=1 Then
   Print @(partx-100, party-61) "The raccoon is late"
   Print @(partx-100, party-50) "for his shift..."
   GoTo endtalk
  EndIf
   Print @(partx-60, party-50) "What should I bake"
   Print @(partx-60, party-39) "today?"
   GoTo endtalk
 EndIf

 If partner$="bunny" Then
  If bunnyquest=0 Then bunnyquest=1
  If spectalk$<>"" Then
   Print @(120, party-40) spectalk$
   GoTo endtalk
  EndIf
  bunnyanswer=Int(Rnd*5)+1
   Select Case bunnyanswer
    Case 1
     Print @(partx-40, party-41) "I used to run the bakery."
     Print @(partx-40, party-30) "But not anymore."
     GoTo endtalk
    Case 2
     Print @(partx-40, party-30) "I'm sad and depressed."
    GoTo endtalk
    Case 3
     Print @(partx-40, party-41) "I don't even know"
     Print @(partx-40, party-30) "why I am sad."
    GoTo endtalk
    Case 4
     Print @(partx-40, party-41) "I just want to sit in"
     Print @(partx-40, party-30) "my cave all day long."
    GoTo endtalk
    Case 5
     Print @(partx-50, party-52) "Maybe if something could"
     Print @(partx-50, party-41) "cheer me up I would go"
     Print @(partx-50, party-30) "and re-open the bakery."
    GoTo endtalk
   End Select
 EndIf

 If partner$="otter" Then
  If spectalk$<>"" Then
   If Len(spectalk$)<30 Then
   Print @(partx-5, party-50) spectalk$
   GoTo endtalk
   EndIf
   Print @(30, party-61) Left$(spectalk$,30)
   Print @(30, party-50) Mid$(spectalk$,31)
   GoTo endtalk
  EndIf
   otteragain:
   otteranswer=Int(Rnd*7)+1
   Select Case otteranswer
    Case 1
     If bunnyquest<2 Then
      Print @(partx-40, party-50) "The bunny used to be a baker."
      GoTo endtalk
     EndIf
     If bunnyquest=2 And otterdonutquest<2 Then
      Print @(20, party-50) "Could you bring me a donut, please?"
      otterdonutquest=1
      GoTo endtalk
     EndIf
     GoTo otteragain
    Case 2
     Print @(partx-40, party-50) "I like this icy mountain water."
     GoTo endtalk
    Case 3
     If bunnyquest<2 Then
      Print @(partx-40, party-61) "If there was a baker"
      Print @(partx-40, party-50) "the bakery could re-open."
      GoTo endtalk
     EndIf
     If bunnyquest=2 And otterdonutquest<2 Then
      Print @(20, party-50) "Could you bring me a donut, please?"
      otterdonutquest=1
      GoTo endtalk
     EndIf
     GoTo otteragain
    Case 4
     Print @(partx-40, party-61) "Ah, the fresh"
     Print @(partx-40, party-50) "mountain air."
     GoTo endtalk
    Case 5
     If bunnyquest<2 Then
      Print @(partx-40, party-61) "I wished the bunny"
      Print @(partx-40, party-50) "would make donuts again."
     EndIf
     If bunnyquest=2 Then
      Print @(partx-40, party-61) "I'm glad the bunny is"
      Print @(partx-40, party-50) "making donuts again."
      If otterdonutquest=0 Then otterdonutquest=1
     EndIf
     GoTo endtalk
    Case 6
     Print @(partx-40, party-72) "Did you know otters"
     Print @(partx-40, party-61) "can sleep while floating"
     Print @(partx-40, party-50) "in the water?"
     GoTo endtalk
    Case 7
     Print @(partx-40, party-72) "The galaxy croissant"
     Print @(partx-40, party-61) "is more potent than"
     Print @(partx-40, party-50) "a normal one."
     GoTo endtalk
    End Select
 EndIf

 If partner$="train cat" Then
 If spectalk$<>"" Then Print @(partx -60,party-40) spectalk$:GoTo endtalk
 If ractrainquest<2 Then
  Print @(partx -160,party-85) "My train cars derailed."
  Print @(partx -160,party-74) "Only the raccoon can put"
  Print @(partx -160,party-63) "them back on the tracks."
  Print @(partx -160,party-52) "His favorite food is"
  Print @(partx -160,party-41) "croissants. He needs them"
  Print @(partx -160,party-30) "to gain strength."
  If ractrainquest=0 Then ractrainquest=1
  GoTo endtalk
 EndIf
 tcanswer=Int(Rnd*5)+1
   Select Case tcanswer
    Case 1
     Print @(partx-90, party-61) "Big locomotive"
     Print @(partx-90, party-50) "coming down the line!"
     GoTo endtalk
    Case 2
     Print @(partx-10, party-50) "Choo-choo!"
    GoTo endtalk
    Case 3
     Print @(partx-90, party-50) "We're right on time!"
    GoTo endtalk
    Case 4
     Print @(partx-80, party-61) "Take a seat,"
     Print @(partx-80, party-50) "we're ready to go!"
    GoTo endtalk
    Case 5
     Print @(partx-130, party-72) "If you're looking"
     Print @(partx-130, party-61) "for green mushrooms"
     Print @(partx-130, party-50) "I can take you there."
    GoTo endtalk
   End Select
 EndIf

 If partner$="stork" Then
  If spectalk$<>"" Then Print @(60,party-40 ) spectalk$:GoTo endtalk
  storkanswer=Int(Rnd*4)+1
   Select Case storkanswer
    Case 1
     Print @(90, party-61) "I've lost my"
     Print @(90, party-50) "magnifying glass."
     GoTo endtalk
    Case 2
     Print @(90, party-50) "Can you help me, please?"
    GoTo endtalk
    Case 3
     Print @(80, party-72) "I was gathering mushrooms,"
     Print @(80, party-61) "but then I lost my"
     Print @(90, party-50) "magnifying glass."
    GoTo endtalk
    Case 4
     Print @(80, party-72) "Green mushrooms can"
     Print @(80, party-61) "be found in these"
     Print @(80, party-50) "parts of the wood."
    GoTo endtalk
   End Select
 EndIf

 If partner$="fox" Then
   If spectalk$<>"" Then Print @(20, party-62) spectalk$:GoTo endtalk

  If foxquest=0 Then
   Print @(100, party-62) "Hey."
  Print @(100, party-51) "Bring me a bagel"
 Print @(100, party-40) "And I tell you a secret."
   foxquest=1
   GoTo endtalk
  EndIf
  If foxquest=1 Then
   Print @(partx-20, party-62) "..."
   GoTo endtalk
  EndIf
    If foxquest=2 Then
   Print @(50, party-62) "The forest is losing its magic."
  Print @(50, party-51) "Give the raccoon an infinity"
 Print @(50, party-40) "croissant. He will fix it."
   GoTo endtalk
  EndIf
    If foxquest=3 Then
   Print @(50, party-62) "The forest magic is restored."
  Print @(50, party-62) "The raccoon did a good job"
  Print @(50, party-62) "and so did you."
  EndIf
 EndIf

 If partner$="frog saint" Then
  If spectalk$<>"" Then Print @(40,party-40) spectalk$:GoTo endtalk
  Print @(20, 20) "Greetings, wanderer."
  Print @(20, 31) "You desire the infinity croissant?"
  Print @(20, 42) "It can only be baked on the highest"
  Print @(20, 53) "mountain top of the Northeastern"
  Print @(20, 64) "range. Take the ladder to the right."
  Print @(20, 75) "Oh, and you need fairy flour."
  Print @(20, 86) "Good luck!"
  If fairyquest=0 Then fairyquest=1
  GoTo endtalk
 EndIf

'----------
 endtalk:
 FRAMEBUFFER copy f,n

 Do
  pk$=Inkey$
  If pk$<>"" Then Exit Do
 Loop
 direktraus:
 safehidesprites
 drawfullroom
End Sub

'-------------------------
Sub checkpickup
 If item1x=0 And item2x=0 Then Exit Sub
 If item1x<>0 Then
  If playerx>item1x-20 And playerx<item1x+20 And playery+80>item1y-15 And playery<item1y+10 Then  pickupitem(1):GoTo skipgrains
  If item1name$="grains" And playerx>item1x-50 And playerx<item1x+50 Then
  pickupitem(1)
  skipgrains:
  EndIf
 EndIf

 If item2x<>0 Then
  If playerx>item2x-20 And playerx<item2x+20 And playery+80>item2y-15 And playery<item2y+10 Then
  pickupitem(2)
  EndIf
 EndIf
End Sub

Sub pickupitem(itemcase)
If item1name$="" And item2name$="" Then Exit Sub
If itemcount=25 Then
 Print @(100,10) "-Inventory full-"
 FRAMEBUFFER copy f,n
 Do
  ik$=Inkey$
  If ik$<>"" Then Exit Do
 Loop
safehidesprites
drawfullroom
Exit Sub
EndIf

If itemcase=1 Then nowpickit$=item1name$ Else nowpickit$=item2name$
If nowpickit$="spectrum gem" Then playfanfare3
If nowpickit$="teleport spell" Then teleyes=1
If nowpickit$="emerald lily" Then pelily=1
If itemcount=0 Then GoTo firstpick

For i= 1 To itemcount
'Gibt es im Inventory das Item schon? Dann (2)
If nowpickit$=inventory$(i) Then inventory$(i)=inventory$(i)+" (2)":GoTo endpick
' Gibt es das Item mit (Zahl)?
brackpos=Instr(inventory$(i),"(")
If brackpos<>0 Then
 itbracknum=Val(Right$(inventory$(i),2))
 If nowpickit$=Left$(inventory$(i),Len(nowpickit$)) Then

  If itbracknum=9 Then
  Print @(120,10) "You can't carry that."
  FRAMEBUFFER copy f,n
  keyp
  safehidesprites
  drawfullroom
  Exit Sub
  EndIf

  inventory$(i)=nowpickit$+" ("+Str$(itbracknum+1)+")"
  GoTo endpick
 EndIf
EndIf
Next i

' Wenn es das Item noch nicht gibt
firstpick:
itemcount=itemcount+1
inventory$(itemcount)=nowpickit$

endpick:

itemfromroom(roomnumber,itemcase)=gametime+1

If itemcase=1 Then item1x=0:item1y=0:item1name$=""
If itemcase=2 Then item2x=0:item2y=0:item2name$=""

endpick2:
hideplayer
If itemcase=1 Then Sprite hide #4:Sprite close #4
If itemcase=2 Then Sprite hide #5:Sprite close #5
drawplayer
FRAMEBUFFER copy f,n

End Sub

Sub takeitem(itemtotake$)
If itemcount=25 Then
 Print @(100,10) "-Inventory full-"
 FRAMEBUFFER copy f,n
 Do
  ik$=Inkey$
  If ik$<>"" Then Exit Do
 Loop
safehidesprites
drawfullroom
Exit Sub
EndIf
itemcount=itemcount+1
inventory$(itemcount)=itemtotake$
End Sub

Sub giveitem(itname$,npcn$,nx,ny)
 drawfullroom
 spectalk$=""
 If npcn$="raccoon" Then
  If itname$="mushroom" Then
   spectalk$="I don't eat that."
   GoTo weiterspec
  EndIf
  If itname$="berries" Or itname$="bread" Or itname$="bagel" Or itname$="donut" Or itname$="cinnamon roll" Then
   spectalk$="Thanks."
   loseitem(itname$)
   Play tone 200,170,40
   Play tone 140,220,30
   Play tone 230,140,40
   Play tone 150,240,30
   If raccoonfeed<4 Then
    raccoonfeed=raccoonfeed+1
   EndIf
   GoTo weiterspec
  EndIf
  If itname$="croissant" Then
   spectalk$="THANK YOU! Now I'm stuffed."
   raccoonfeed=raccoonfeed+10
   loseitem("croissant")
   GoTo weiterspec
  EndIf
  If itname$="galaxy croissant" Then
   spectalk$="Now I crave an infinity croissant"
   raccoonfeed=raccoonfeed+100
   loseitem("galaxy croissant")
   GoTo weiterspec
  EndIf
  If itname$="infinity croissant" Then
   spectalk$="You really did it!"
   raccoonfeed=raccoonfeed+1000
   loseitem("infinity croissant")
   talk(npcn$,nx,ny)
   spectalk$=""
   If gamef=0 Then gamefinished
   gamef=1
   Exit Sub
  EndIf
  If itname$="berry pie" Then
   spectalk$="Now I'm really impressed!"
   loseitem("berry pie")
   GoTo weiterspec
  EndIf
   spectalk$="I don't want that."
 EndIf

 If npcn$="fox" Then
  If itname$="bagel" Then
   spectalk$="Now ask me about the secret."
   loseitem("bagel")
   foxquest=2
   GoTo weiterspec
  EndIf
   spectalk$="No thanks."
 EndIf

 If npcn$="badger" Then
  If itname$="space cake" Then
   spectalk$="Groovy! Here's some fairy flour."
   playfanfare1
   takeitem("fairy flour")
   loseitem("space cake")
   fairyquest=2
   badgerquest=2
   GoTo weiterspec
  EndIf
   spectalk$="No thanks."
 EndIf

 If npcn$="stork" Then
  If itname$="magnifyer" Then
   spectalk$="Yippee! Here's your reward."
   Playfanfare1
   takeitem("map")
   loseitem("magnifyer")
   GoTo weiterspec
  EndIf
  If itname$="mushroom" Then
   spectalk$="Thank you."
   loseitem("mushroom")
   GoTo weiterspec
  EndIf
  If itname$="berries" Then
   spectalk$="Nice. Thanks."
   loseitem("berries")
   GoTo weiterspec
  EndIf
  spectalk$="That's not it."
 EndIf

 If npcn$="frog saint" Then
  If itname$="mushroom" Or itname$="yellow mushroom" Or itname$="green mushroom" Then
   spectalk$="Mushrooms have no effect on me."
   GoTo weiterspec
  EndIf
  If itname$="bread" Then
   spectalk$="A simple meal. Thank you."
   loseitem("bread")
   GoTo weiterspec
  EndIf
  If itname$="berries" Then
   spectalk$="Thank you, kind wanderer."
   loseitem("berries")
   GoTo weiterspec
  EndIf
  spectalk$="Thank you, but no."
 EndIf


 If npcn$="bunny" Then
  If itname$="yellow mushroom" Then
   Print @(50,200) "What...? I feel... happy!"
   FRAMEBUFFER copy f,n
   keyp
   loseitem("yellow mushroom")
   bunnyquest=2
   bkryst=bkryst+1
   safehidesprites
   drawfullroom
   Exit Sub
'   GoTo weiterspec
  EndIf
  If itname$="mushroom" Or itname$="leaf" Or itname$="potion" Then
   spectalk$="This is not strong enough."
   GoTo weiterspec
  EndIf
  If itname$="berries" Then
   spectalk$="I'm not hungry."
   GoTo weiterspec
  EndIf
  spectalk$="No thanks."
 EndIf

 If npcn$="otter" Then
  If itname$="berries" Then
   spectalk$="Yum, thanks!"
   loseitem("berries")
   GoTo weiterspec
  EndIf
  If itname$="donut" Then
   spectalk$="I love it! Here, take this!"
   playfanfare1
   otterdonutquest=2
   loseitem("donut")
   takeitem("vegan butter")
   GoTo weiterspec
  EndIf
  spectalk$="No thanks."
 EndIf

 If npcn$="piggy" Then
  If itname$="yellow mushroom" Then
  spectalk$="I'm already happy!"
  GoTo weiterspec
  EndIf
  If itname$="grains" Then
  spectalk$="Great! Come back soon for the harvest!"
  loseitem("grains")
  piggyquest=2
  wheatgrown=1
  wheattime=gametime
  GoTo weiterspec
  EndIf
  spectalk$="No thanks."
 EndIf

 If npcn$="happybunny" Then
   If itname$="leaf" Then
  leafbunny=1
  loseitem("leaf")
  spectalk$="Okiedokie"
  GoTo weiterspec
  EndIf
  If itname$="berries" Then
  berrybunny=1
  loseitem("berries")
  spectalk$="Okiedokie"
  GoTo weiterspec
  EndIf
  If itname$="oil" Then
  oilbunny=1
  loseitem("oil")
  spectalk$="Okiedokie"
  GoTo weiterspec
  EndIf
  If itname$="vegan butter" Then
  vbutterbunny=1
  loseitem("vegan butter")
  spectalk$="Okiedokie"
  GoTo weiterspec
  EndIf
  If itname$="spectrum gem" Or itname$="crystal" Then
  spectalk$="Put it in the generator."
  GoTo weiterspec
  EndIf
  If itname$="recipe book" Then
  spectalk$="Choose any recipe from the  book and I'll bake it!"
  GoTo weiterspec
  EndIf
  spectalk$="I can't use that."
 End If

 If npcn$="bird" Then
  spectalk$="*gah-gaah*"
 End If

 If npcn$="mouse" Then
  If Left$(itname$,6)="potion" Then
   spectalk$="Thanks. Take anything from my cart."
   mousecredit=mousecredit+1
   loseitem("potion")
   GoTo weiterspec
  EndIf
  spectalk$="*squeak squeak*"
 End If

If npcn$="bear" Then
  If itname$="mushroom" Then
   spectalk$="I don't need that."
   GoTo weiterspec
  EndIf
  If itname$="berries" Then
   spectalk$="OMG yum!"
   loseitem("berries")
   GoTo weiterspec
  EndIf
  If itname$="berry pie" Then
   spectalk$="Yum yum!"
   loseitem("berry pie")
   GoTo weiterspec
  EndIf
   spectalk$="What do you expect meto do with this?"
 EndIf

If npcn$="frog" Then
  If itname$="mushroom" Then
   spectalk$="I thank thee kindly, wanderer. A curious gift indeed."
   loseitem("mushroom")
   If frogshroom=0 Then frogshroom=1
   GoTo weiterspec
  EndIf
  If itname$="yellow mushroom" Then
   spectalk$="I say, yellow mushrooms are quite disagreeable to me."
   GoTo weiterspec
  EndIf
  If itname$="green mushroom" Then
   spectalk$="*burp*"
   loseitem("green mushroom")
   frogshroom=2
   GoTo weiterspec
  EndIf
   spectalk$="I thank thee, wanderer, yet I must decline."
 EndIf

 If npcn$="owl" Then
  If itname$="mushroom" Then
   spectalk$="Give it to the frog."
   GoTo weiterspec
  EndIf
  If itname$="hot chocolate" Then
   spectalk$="Give it to the squirrel."
   GoTo weiterspec
  EndIf
  If itname$="empty cup" Then
   spectalk$="Fill it up for the squirrel."
   GoTo weiterspec
  EndIf
  If itname$="berries" Then
   spectalk$="Yum yum! Thank you."
   loseitem("berries")
   GoTo weiterspec
  EndIf
   spectalk$="I have no use for that."
 EndIf

 If npcn$="squirrel" Then
  If sqhigh>0 And itname$<>"hot chocolate" Then
   spectalk$="*giggle*"
   sqhigh=sqhigh-1
   GoTo weiterspec
  EndIf
  If itname$="mushroom" Then
   spectalk$="*Sigh.*"
   GoTo weiterspec
  EndIf
  If itname$="cinnamon roll" Then
   spectalk$="Ooh, tasty!"
   loseitem("cinnamon roll")
   squirrelfeed=squirrelfeed+1
   GoTo weiterspec
  EndIf
  If itname$="potion" Then
   spectalk$="I'd rather have a hot chocolate."
   GoTo weiterspec
  EndIf
  If itname$="space cake" Then
   spectalk$="A boring cake? Why not..."
   loseitem("space cake")
   squirrelfeed=squirrelfeed+1
   sqhigh=3
   GoTo weiterspec
  EndIf
  If itname$="galaxy croissant" Or itname$="infinity croissant" Then
   spectalk$="This looks weird."
   GoTo weiterspec
  EndIf
  If itname$="berries" Then
   spectalk$="No thanks. Too healthy."
   GoTo weiterspec
  EndIf
  If itname$="empty cup" Then
   spectalk$="I don't need an empty cup."
   GoTo weiterspec
  EndIf
  If itname$="croissant" Then
   spectalk$="Thank you."
   loseitem("croissant")
   squirrelfeed=squirrelfeed+1
   GoTo weiterspec
  EndIf
  If itname$="berry pie" Then
   spectalk$="Thank you, that's really nice."
   loseitem("berry pie")
   squirrelfeed=squirrelfeed+1
   GoTo weiterspec
  EndIf
  If itname$="hot chocolate" Then
   spectalk$="Thank you sooo much! Here,  take this book!"
   takeitem("recipe book")
   loseitem("hot chocolate")
   squirreldrink=squirreldrink+1
   sqrlquest=2
   obj1name$="hot chocolate"
   obj1x=248:obj1y=242
   Sprite LOADBMP #9, "B:/mosswood/hot chocolate.bmp"
  Sprite show #9, obj1x, obj1y,1
   GoTo weiterspec
  EndIf
   spectalk$="Thanks, but no."
 EndIf

 weiterspec:
 talk(npcn$,nx,ny)
 spectalk$=""
End Sub

Sub loseitem(itname$)
For i=1 To itemcount
 If Right$(inventory$(i),1)=")" Then
  If Left$(inventory$(i),Len(inventory$(i))-4)=itname$ Then
   anzit=Val(Left$(Right$(inventory$(i),2),1))
   If anzit=2 Then inventory$(i)=Left$(inventory$(i),Len(inventory$(i))-4):Exit Sub
   inventory$(i)=Left$(inventory$(i),Len(inventory$(i))-4)+" ("+Str$(anzit-1)+")":Exit Sub
  EndIf
 EndIf
 If inventory$(i)=itname$ Then
  ' Shift remaining elements left
  For j=i To itemcount-1
   inventory$(j)=inventory$(j+1)
  Next j
  ' Clear the last duplicate entry
  inventory$(itemcount)=""
  ' Reduce item count
  itemcount=itemcount-1
  Exit For
 EndIf
Next i
End Sub

Sub keyp
Do
  pk$=Inkey$
  If pk$<>"" Then Exit Do
 Loop
End Sub

Sub useitem(uitname$)
 drawfullroom

 If uitname$="map" Then storkmap:GoTo enduseit2
 If uitname$="teleport spell" Then
 'drawfullroom
 spelltravel=1
 ortsw
 GoTo enduseit2
 EndIf

 If uitname$="recipe book" Then
  If roomnumber=15 Or roomnumber=21 Then recipebook:GoTo enduseit2
Print @(70,40) "The recipe book can only"
Print @(70,51) "be used inside the bakery."
GoTo enduseit
 EndIf

 If uitname$="mushroom" Then Print @(120,40) "Better not.":GoTo enduseit
 If uitname$="potion" Then
  Print @(70,10) "Just a little sip..."
 FRAMEBUFFER copy f,n
 keyp
 Print @(70,21) "*sip*"
 FRAMEBUFFER copy f,n
 keyp
Print @(70,32) "I don't feel any effects."
  GoTo enduseit
 EndIf

 If roomnumber=14 Then
  If uitname$="key" And playerx>55 And playerx<125 Then
   loseitem(uitname$)
   bakerydoor=1:bkryst=bkryst+1
   Print @(playerx, playery-140) "You unlock the door."
   playfanfare2
  GoTo enduseit
  EndIf
 EndIf

 If roomnumber=15 Then
  If uitname$="crystal" And playerx>68 And playerx<123 And playery=7 And generator1=0 Then
  generator1=1:gen1quest=2
  loseitem(uitname$)
  Sprite LOADBMP #9, "B:/mosswood/crystal.bmp"
  obj1name$="crystal"
  obj1x=83:obj1y=43
  Sprite show #9, obj1x, obj1y,1
  Print @(5, playery+140) "You put the crystal in the generator."
  Print @(5, playery+151) "It's producing energy now!"
  bkryst=bkryst+1
  Play tone 440,440,300
  GoTo enduseit
  EndIf
  If uitname$="spectrum gem" And playerx>62 And playerx<110 And playery=7 Then
  If generator1=1 Then
   Sprite close #9
  EndIf
  generator1=2
  gen1quest=2
  loseitem(uitname$)
  Sprite LOADBMP #9, "B:/mosswood/spectrum gem.bmp"
  obj1name$="spectrum gem"
  obj1x=83:obj1y=43
  Sprite show #9, obj1x, obj1y,1
  Print @(5, playery+140) "You put the gem in the generator."
  Print @(5, playery+151) "It's producing energy now!"
  Play tone 440,440,300
  GoTo enduseit
  EndIf
  If uitname$="flour" And playerx>129 And playerx<164 And playery=7 Then
  box1=1
  loseitem(uitname$)
  Print @(playerx, playery+140) "You put the flour"
  Print @(playerx, playery+151) "in the box."
  GoTo enduseit
  EndIf
  If uitname$="sugar" And playerx>163 And playerx<200 And playery=7 Then
  box2=1
  loseitem(uitname$)
  Print @(playerx, playery+140) "You put the sugar"
  Print @(playerx, playery+151) "in the box."
  GoTo enduseit
  EndIf
  If uitname$="cinnamon" And playerx>199 And playerx<246 And playery=7 Then
  box3=1
  loseitem(uitname$)
  Print @(160, playery+140) "You put the cinnamon"
  Print @(160, playery+151) "in the box."
  GoTo enduseit
  EndIf
 EndIf

 If roomnumber=16 Then
  If uitname$="crystal" And playerx>170 And playerx<211 Then
   generator2=1:gen2quest=2
   loseitem(uitname$)
   Sprite LOADBMP #9, "B:/mosswood/crystal.bmp"
   obj1name$="crystal"
   obj1x=192:obj1y=257
   Sprite show #9, obj1x, obj1y,1
   Print @(1, playery-40) "You put the crystal in the generator."
   Print @(1, playery-29) "It's producing energy now!"
   Play tone 440,440,300
  GoTo enduseit
  EndIf
  If uitname$="spectrum gem" And playerx>170 And playerx<211 Then
   Print @(1, playery-40) "Hot drinks don't need"
   Print @(1, playery-29) "spectrum energy."
  GoTo enduseit
  EndIf
  If uitname$="empty cup" And playerx>210 And playerx<250 And generator2=1 Then
   Print @(3, playery-40) "You fill the squirrel's cup."
   loseitem(uitname$)
   takeitem("hot chocolate")
   GoTo enduseit
  EndIf
  If uitname$="empty cup" And playerx>210 And playerx<250 And generator2=0 Then
   Print @(playerx-140, playery-40) "The tap doesn't work."
  GoTo enduseit
  EndIf
  If uitname$="empty cup" And playerx>249 And playerx<289 Then
   Print @(100, playery-40) "The squirrel wanted "
   Print @(100, playery-29) "hot chocolate, not coffee."
  GoTo enduseit
  EndIf
 EndIf

 If roomnumber=21 Then
  If playerx>43 And playerx<178 Then
   If uitname$="flour" Or uitname$="sugar" Or uitname$="oil" Or uitname$="cinnamon" Or uitname$="vegan butter" Then
    Print @(30, playery-40) "Only a baker can operate the oven."
    GoTo enduseit
   EndIf
   If uitname$="crystal" Or uitname$="spectrum gem"
    Print @(30, playery-40) "You must place it in the generator."
    GoTo enduseit
   EndIf
  EndIf
 EndIf

 If roomnumber=26 Then
  If playerx>94 And playerx<134 Then
   If uitname$="emerald lily" Then
    loseitem(uitname$)
    elily=3
    Sprite LOADBMP #9, "B:/mosswood/emerald lily.bmp"
     obj1name$="emerald lily"
     obj1x=116:obj1y=268
     Sprite show #9, obj1x, obj1y,1
     FRAMEBUFFER copy f,n
     Play tone 600,680,60
     Pause 40
     Play tone 710,690,20
     Pause 20
     entrappear
     GoTo enduseit2
   EndIf
  EndIf
 EndIf

  If roomnumber=39 Then
  If playery=40 Then
   If uitname$="fairy flour" Then
    Print @(120,60) "The Infinity Croissant"
    playfanfare3
    loseitem("fairy flour")
    takeitem("infinity croissant")
    GoTo enduseit
   EndIf
  EndIf
 EndIf

 Print @(60,140) "You cannot use that here."
 enduseit:
 FRAMEBUFFER copy f,n
 keyp
 enduseit2:
 safehidesprites
 drawfullroom
End Sub

Sub inventorypanel
safehidesprites
CLS
Box 0,0,320,320,2,RGB(brown)
Box 0,0,319,319,1,RGB(beige)

If itemcount=0 Then
Print @(10,10) "Your pockets are empty."
FRAMEBUFFER copy f,n
 Do
  ik$=Inkey$
  If ik$<>"" Then Exit Do
 Loop
drawfullroom
Exit Sub
End If

For i=1 To itemcount
Print @(30,(i)*10) inventory$(i)
Next

Print @(30,((i+1)*10)+1)

Print @(30,290) "Enter: select / Esc: close"


aupos=10
Print @(10,aupos) "->"
drawsmit((aupos/10))
FRAMEBUFFER copy f,n
itslflg=0

 Do
  ik$=Inkey$
  If ik$<>"" Then
   Select Case Asc(ik$)
   Case 128
    Print @(10,aupos) "  "
    If aupos=10 Then
     aupos=(itemcount)*10
    Else
     aupos=aupos-10
    EndIf
    Print @(10,aupos) "->"
    drawsmit((aupos/10))
    FRAMEBUFFER copy f,n
   Case 129
    Print @(10,aupos) "  "
    If aupos=(itemcount)*10 Then
     aupos=10
    Else
     aupos=aupos+10
    EndIf
    Print @(10,aupos) "->"
    drawsmit((aupos/10))
    FRAMEBUFFER copy f,n
   Case 27: itslflg=0:Exit Do
   Case 13: itslflg=1:Exit Do
   End Select
  EndIf
 Loop

Print @(30,290) "                          "

 totupo=270 'total positionen
 upo(1)=0 'position 1 auf linie 270
 upo(2)=0
 upo(3)=0

 chosenitem$=inventory$((aupos/10))
 If Right$(chosenitem$,1)=")" Then chosenitem$=Left$(chosenitem$, Len(chosenitem$)-4)

 If itslflg=1 Then
  If npc1x<>0 Then
   Print @(30,totupo) "Give "+chosenitem$+" to "+npc1$+"?"
   upo((totupo/10)-26)=1
   totupo=totupo+10
  EndIf
  If npc2x<>0 Then
   Print @(30,totupo) "Give "+chosenitem$+" to "+npc2$+"?"
   upo((totupo/10)-26)=2
   totupo=totupo+10
  EndIf
  Print @(30,totupo) "Use "+chosenitem$+"?"
   upo((totupo/10)-26)=3
'discard?
  usepos=270
  Print @(10,usepos) "->"
  FRAMEBUFFER copy f,n

  Do
   ik$=Inkey$
   If ik$<>"" Then
    Select Case Asc(ik$)
     Case 128
      Print @(10,usepos) "  "
       If usepos=270 Then
        usepos=totupo
       Else
        usepos=usepos-10
       EndIf
      Print @(10,usepos) "->"
      FRAMEBUFFER copy f,n
     Case 129
      Print @(10,usepos) "  "
       If usepos=totupo Then
        usepos=270
       Else
        usepos=usepos+10
       EndIf
      Print @(10,usepos) "->"
      FRAMEBUFFER copy f,n
     Case 27: Exit Do
     Case 13
   'Print @(10,250) upo(1),upo(2),upo(3)
     FRAMEBUFFER copy f,n

     If upo((usepos/10)-26)=1 Then      giveitem(chosenitem$,npc1$,npc1x,npc1y):Exit Sub
     If upo((usepos/10)-26)=2 Then      giveitem(chosenitem$,npc2$,npc2x,npc2y):Exit Sub
     If upo((usepos/10)-26)=3 Then useitem(chosenitem$):Exit Sub

    End Select
   EndIf
  Loop
 EndIf
 drawfullroom
End Sub

Sub drawsmit(ittosh)
 Box 210,20,70,70,2,RGB(brown),RGB(black)
 Box 209,19,70,70,1,RGB(beige)
 If itemcount>0 Then
  smx=233
  smy=40
 chosenitem$=inventory$(ittosh)
 If Right$(chosenitem$,1)=")" Then chosenitem$=Left$(chosenitem$, Len(chosenitem$)-4)

  If chosenitem$="flour" Or chosenitem$="cinnamon" Then smx=237:  smy=43
  If chosenitem$="empty cup" Or chosenitem$="hot chocolate" Then smx=240:  smy=44
  If chosenitem$="key" Then smy=48:  smx=237
  If chosenitem$="mushroom" Then smy=41:smx=235
  If chosenitem$="berries" Then Load image"b:/mosswood/berry.bmp",235,45:GoTo exptit
  Load image"b:/mosswood/"+chosenitem$+".bmp",smx,smy
  exptit:
 EndIf
End Sub
'----------

Sub quests
safehidesprites
CLS
Box 0,0,320,320,2,RGB(brown)
Box 0,0,319,319,1,RGB(beige)

Print @(10,20) "QUESTS"
qstline=0
firstquest=0

If gamef=1 Then
 firstquest=1
 Print @(10,42) "Congratulations! You have finished"
 Print @(10,53) "the game."
 GoTo enqu
EndIf

If racquest>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Feed raccoon ";
 If raccoonfeed<10 Then
  Print "[ ]"
  qstline=qstline+1
  Print @(10,42+qstline*11) "  status: "+Str$(raccoonfeed)+"/5"
 EndIf
 If raccoonfeed>9 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If sqrlquest>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Bring hot chocolate to squirrel ";
 If squirreldrink=0 Then Print "[ ]"
 If squirreldrink=1 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If bkryquest>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Re-open the forest bakery ";
 If bkryquest=1 Then
  Print "[ ]"
  qstline=qstline+1
  Print @(10,42+qstline*11) "  status: "+Str$(bkryst)+"/5"
 qstline=qstline+2
 checkqstl
 EndIf
 If bkryquest=2 Then Print "[X]": qstline=qstline+2
 checkqstl
EndIf

If gen1quest>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Get bakery generator working ";
 If gen1quest=1 Then Print "[ ]"
 If gen1quest=2 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If gen2quest>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Get hot chocolate/coffee"
 qstline=qstline+1
 Print @(10,42+qstline*11) "  generator working ";
 If gen2quest=1 Then Print "[ ]"
 If gen2quest=2 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If bunnyquest>0 Then
 firstquest=1
  Print @(10,42+qstline*11) "- Cheer up bunny ";
  If bunnyquest=1 Then Print "[ ]"
  If bunnyquest=2 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If piggyquest>0 Then
 firstquest=1
  Print @(10,42+qstline*11) "- Give grains to piggy ";
  If piggyquest=1 Then Print "[ ]"
  If piggyquest=2 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If piggyquest>0 And sqrlquest=2 And piggyfirst=1 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Collect flour from piggy ";
  If flour=0 Then Print "[ ]"
  If flour=1 Then Print "[X]"
 qstline=qstline+2
EndIf

If otterdonutquest>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Bring donut to otter ";
  If otterdonutquest=1 Then Print "[ ]"
  If otterdonutquest=2 Then Print "[X]"
 qstline=qstline+2
EndIf

If ractrainquest>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Get the train running ";
  If ractrainquest=1 Then Print "[ ]"
  If ractrainquest=2 Then Print "[X]"
 qstline=qstline+2
EndIf

If saintquest>0 And infcro=0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Find the frog saint ";
  If saintquest=1 Then Print "[ ]"
  If saintquest=2 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If elily>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Place emerald lily on pedestal ";
  If elily<3 Then Print "[ ]"
  If elily=3 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If fairyquest>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Find fairy flour ";
  If fairyquest=1 Then Print "[ ]"
  If fairyquest=2 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If foxquest>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Bring bagel to fox ";
  If foxquest=1 Then Print "[ ]"
  If foxquest>1 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If foxquest>1 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Restore the forest's magic ";
  If foxquest=2 Then Print "[ ]"
  If foxquest=3 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf

If badgerquest>0 Then
 firstquest=1
 Print @(10,42+qstline*11) "- Bring 'space cake' to badger ";
  If badgerquest=1 Then Print "[ ]"
  If badgerquest=2 Then Print "[X]"
 qstline=qstline+2
 checkqstl
EndIf


'---
If firstquest=0 Then Print @(10,42) "Explore the forest"
enqu:
Print @(10,290) "Press H for hints or any key to exit."
FRAMEBUFFER copy f,n
keyp
If pk$="h" Then
 CLS
 Box 0,0,320,320,2,RGB(brown)
 Box 0,0,319,319,1,RGB(beige)
 qstline=0
 Print @(10,20) "HINTS"
 Print @(10,42+qstline*11) "F1 Inv., F2 Save, F3 Load, F4 Quests"
 qstline=qstline+1
 Print @(10,42+qstline*11) "To talk to someone stand very close to"
 qstline=qstline+1
 Print @(10,42+qstline*11) "or directly under them."
 qstline=qstline+1
 Print @(10,42+qstline*11) "Press T repeatedly. Answers may vary."
 qstline=qstline+1
 Print @(10,42+qstline*11) "To examine or pick up something stand"
 qstline=qstline+1
 Print @(10,42+qstline*11) "directly over it."
 qstline=qstline+2
 Print @(10,42+qstline*11) "Quest-related hints (updated):"
 qstline=qstline+1
 Print @(10,42+qstline*11) "..."

 If gamef=1 Then
 qstline=qstline-1
 Print @(10,42+qstline*11) "FWIW you have fed the squirrel"
 qstline=qstline+1
 Print @(10,42+qstline*11) Str$(squirrelfeed)+" times..."
 qstline=qstline+1
 Print @(10,42+qstline*11) "and crossed "+Str$(gametime)+" screens."
  GoTo enhe
 EndIf

 If raccoonfeed>3 And raccoonfeed<10 Then
  Print @(10,42+qstline*11) "Bring a croissant to"
  qstline=qstline+1
  Print @(10,42+qstline*11) "the raccoon."
  qstline=qstline+1
  checkqstl
 EndIf

 If raccoonfeed>9 And raccoonfeed<100 Then
  Print @(10,42+qstline*11) "Bring a galaxy croissant"
  qstline=qstline+1
  Print @(10,42+qstline*11) "to the raccoon."
  qstline=qstline+1
  checkqstl
 EndIf

 If raccoonfeed>99 And raccoonfeed<1000 Then
  Print @(10,42+qstline*11) "Bring an infinity croissant"
  qstline=qstline+1
  Print @(10,42+qstline*11) "to the raccoon."
  qstline=qstline+1
  checkqstl
 EndIf

 If teleyes=1 Then
 Print @(10,42+qstline*11) "Use the teleport spell to go"
  qstline=qstline+1
  Print @(10,42+qstline*11) "to the bakery instantly."
  qstline=qstline+1
  checkqstl
 EndIf

 If gen1quest=1 Or gen2quest=1 Then
  Print @(10,42+qstline*11) "Use a blue crystal to make"
  qstline=qstline+1
  Print @(10,42+qstline*11) "a generator work."
  qstline=qstline+1
  checkqstl
 EndIf

 If squirrelfirst=1 And squirreldrink<1 Then
  Print @(10,42+qstline*11) "Pick up the blue cup"
  qstline=qstline+1
  Print @(10,42+qstline*11) "from the squirrel's table."
  qstline=qstline+1
  checkqstl
 EndIf

 If squirreldrink=1 And firstbake=0 Then
  Print @(10,42+qstline*11) "Use recipe book inside bakery"
  qstline=qstline+1
  Print @(10,42+qstline*11) "to bake stuff."
  qstline=qstline+1
  checkqstl
 EndIf

 If piggyquest=1 Then
   Print @(10,42+qstline*11) "Find some grains"
  qstline=qstline+1
  Print @(10,42+qstline*11) "and give them to piggy."
  qstline=qstline+1
  checkqstl
 EndIf

  If piggyquest=2 And flour=0 Then
   Print @(10,42+qstline*11) "Wait for the wheat to grow"
  qstline=qstline+1
  Print @(10,42+qstline*11) "and collect flour from piggy."
  qstline=qstline+1
  checkqstl
 EndIf


  If saintquest=1 Then
   Print @(10,42+qstline*11) "Sir Frogge may know about the"
   qstline=qstline+1
   Print @(10,42+qstline*11) "frog saint. But he may need"
   qstline=qstline+1
   Print @(10,42+qstline*11) "a green mushroom first."
  qstline=qstline+1
  checkqstl
 EndIf

 If pelily=1 And elily=0 Then
  Print @(10,42+qstline*11) "To find out more about the lily:"
  qstline=qstline+1
  Print @(10,42+qstline*11) "give the frog a green mushroom."
  qstline=qstline+1
  checkqstl
 End If


 If elily=1 Then
  Print @(10,42+qstline*11) "To find out more about the"
  qstline=qstline+1
  Print @(10,42+qstline*11) "pedestal: help the stork."
  qstline=qstline+1
  checkqstl
 End If

 If ractrainquest=1 Then
  Print @(10,42+qstline*11) "Give a galaxy croissant to"
  qstline=qstline+1
  Print @(10,42+qstline*11) "the raccoon."
  qstline=qstline+1
  checkqstl
 End If

  If fairyquest=2 Then
   Print @(10,42+qstline*11) "Use fairy flour with the"
   qstline=qstline+1
   Print @(10,42+qstline*11) "oven on the mountaintop."
   qstline=qstline+1
  checkqstl
 EndIf

enhe:
 FRAMEBUFFER copy f,n
 keyp
End If
drawfullroom
End Sub
'----------- DIVERSE SUBROUTINEN

Sub playendmel
' Group 1
Play TONE 220.00,220.00,400
Pause 390
Play TONE 293.66,293.66,400
Pause 390
Play TONE 370.00,370.00,400
Pause 390

' Group 2
Play TONE 246.94,246.94,400
Pause 390
Play TONE 293.66,293.66,400
Pause 390
Play TONE 392.00,392.00,400
Pause 390

' Group 3
Play TONE 277.18,277.18,400
Pause 390
Play TONE 329.62,329.62,400
Pause 390
Play TONE 440.00,440.00,400
Pause 390

' Group 4
Play TONE 293.66,293.66,640
Pause 630
Play TONE 370.00,370.00,680
Pause 670
Play TONE 440.00,440.00,720
Pause 710
Play TONE 587.33,587.33,720
Pause 1000
End Sub

Sub gamefinished
'drawfullroom
drawnpc
safehidesprites
CLS
Box 0,0,320,320,2,RGB(brown)
Box 0,0,319,319,1,RGB(beige)
Print @(20,20) "With the power of the infinity"
Print @(20,31) "croissant the raccoon is able to"
Print @(20,42) "overcome his insecurities and"
Print @(20,53) "joins the bunny as an"
Print @(20,64) "assistant baker."
Print @(20,75) "The forest's magic is restored."
Print @(100,97) "- The End -"
 Load image"b:/mosswood/raccoon1.bmp",130,220
FRAMEBUFFER copy f,n
playendmel
/*
 Pause 100
 Load image"b:/mosswood/happybunny2.bmp",250,230
 FRAMEBUFFER copy f,n
 Pause 100
 Load image"b:/mosswood/happybunny1.bmp",250,230
 FRAMEBUFFER copy f,n
 Pause 100
 Load image"b:/mosswood/happybunny2.bmp",250,230
 FRAMEBUFFER copy f,n
*/
'FRAMEBUFFER copy f,n
keyp
drawfullroom
End Sub

Sub entrappear
Pause 1000
Pixel 185,218,RGB(beige)
Pixel 234,218,RGB(beige)
Pixel 185,290,RGB(beige)
Pixel 234,290,RGB(beige)
FRAMEBUFFER copy f,n
Play tone 120,190,60
Pause 1500
Pixel 195,218,RGB(beige)
Pixel 234,228,RGB(beige)
Pixel 185,278,RGB(beige)
Pixel 224,290,RGB(beige)
FRAMEBUFFER copy f,n
Play tone 150,230,60
Pause 400
Pixel 215,218,RGB(beige)
Pixel 234,248,RGB(beige)
Pixel 185,258,RGB(beige)
Pixel 205,290,RGB(beige)
FRAMEBUFFER copy f,n
Play tone 160,110,60
Pixel 225,218,RGB(beige)
Pixel 234,258,RGB(beige)
Pixel 185,248,RGB(beige)
Pixel 195,290,RGB(beige)
FRAMEBUFFER copy f,n
Pause 900
itse=40
For i=400 To 700 Step itse
itse=itse*1.5
Play tone i, i,15
Box 185,218,50,80,2,RGB(black),RGB(black)
FRAMEBUFFER copy f,n
Pause 15
Box 185,218,50,80,2,RGB(red),RGB(black)
FRAMEBUFFER copy f,n
Play tone i+5, 850-i,15
Pause 15
Next i
Box 185,218,50,80,2,RGB(beige),RGB(black)
FRAMEBUFFER copy f,n

End Sub

Sub checkqstl
 If qstline>15 Then
  Print @(10,290) "Press any key to turn page"
  FRAMEBUFFER copy f,n
  qstline=0
  keyp
  CLS
  Box 0,0,320,320,2,RGB(brown)
  Box 0,0,319,319,1,RGB(beige)
  Print @(10,20) "CONTINUED..."
  FRAMEBUFFER copy f,n
 EndIf
End Sub

Sub playfanfare1
Play TONE 523,523,200   ' C5
Pause 200
Play TONE 659,659,200   ' E5
Pause 200
Play TONE 784,784,200   ' G5
Pause 200
Play TONE 1047,1047,400  ' C6
Pause 400
Pause 100

Play TONE 784,784,200   ' G5
Pause 200
Play TONE 1047,1047,600  ' C6
Pause 600
End Sub

Sub playfanfare3
Play TONE 523,523,150
Pause 150
Play TONE 659,659,150
Pause 150
Play TONE 784,784,150
Pause 150
Play TONE 1047,1047,300
Pause 300
Pause 100

Play TONE 988,988,150
Pause 150
Play TONE 1175,1175,150
Pause 150
Play TONE 1319,1319,500
Pause 500
End Sub

Sub playfanfare2
Play TONE 523,659,200
Pause 200
Play TONE 659,784,200
Pause 200
Play TONE 784,1047,250
Pause 250
Play TONE 1047,1319,600
Pause 600
Pause 100

Play TONE 1319,1047,200
Pause 200
Play TONE 1568,1319,800
Pause 800
End Sub

Sub trainmove
drawfullroom
 For i=1 To 15
If npc1x<320 Then hidenpc
If playerx<320 Then hideplayer
If obj2x<320 Then Sprite hide #10
If obj1x<320 Then Sprite hide #9
  npc1x=npc1x+10
  playerx=playerx+10
  playery=195
  playercyc=3
  obj1x=obj1x+10
  obj2x=obj2x+10
If obj1x<320 Then Sprite show #9,obj1x,obj1y,1,0
If obj2x<320 Then Sprite show #10,obj2x,obj2y,1,0
If playerx<320 Then drawplayer
If npc1x<320 Then drawnpc
  FRAMEBUFFER copy f,n
  If obj1x>309 Then Exit For
 Next i
' Sprite hide #9
 Sprite close #9
' Sprite hide #10
 Sprite close #10
' Sprite hide #6
 Sprite close #6
' Sprite hide #7
 Sprite close #7
End Sub

Sub storkmap
safehidesprites
CLS
Box 0,0,320,320,2,RGB(brown)
Box 0,0,319,319,1,RGB(beige)
Print @(30,30) "This map shows the way to the"
Print @(30,41) "STONE PEDESTAL"
Print @(30,52) "in the Northeastern Mountains."
Print @(30,280) "Do you want to travel there? (Y/N)"
FRAMEBUFFER copy f,n
Do
 ktra$=Inkey$
 If ktra$<>"" Then Exit Do
Loop
drawfullroom
If ktra$="y" Then maptravel=1:ortsw
End Sub

Sub recipebook
safehidesprites
rcpage=1
startrcbook:
CLS
Box 0,0,320,320,2,RGB(brown)
Box 0,0,319,319,1,RGB(beige)

If rcpage=1 Then
Print @(10,20) "RECIPE BOOK"
Print @(30,42) "#1 Bread"
Print @(30,53) " flour ";
If box1=1 Then Print "[X]" Else Print "[ ]"
Print @(30,75) "#2 Bagel"
Print @(30,86) " flour ";
If box1=1 Then Print "[X]" Else Print "[ ]"
Print @(30,108) "#3 Donut"
Print @(30,119) " flour ";
If box1=1 Then Print "[X]" Else Print "[ ]"
Print @(30,130) " sugar ";
If box2=1 Then Print "[X]" Else Print "[ ]"
Print @(30,141) " oil ";
If oilbunny=1 Then Print "[X]" Else Print "[ ]"
Print @(30,163) "#4 Cinnamon roll"
Print @(30,174) " flour ";
If box1=1 Then Print "[X]" Else Print "[ ]"
Print @(30,185) " sugar ";
If box2=1 Then Print "[X]" Else Print "[ ]"
Print @(30,196) " cinnamon ";
If box3=1 Then Print "[X]" Else Print "[ ]"
Print @(30,218) "#5 Croissant"
Print @(30,229) " flour ";
If box1=1 Then Print "[X]" Else Print "[ ]"
Print @(30,240) " vegan butter ";
If vbutterbunny=1 Then Print "[X]" Else Print "[ ]"

Print @(10,279) "Choose recipe number or press"
Print @(10,290) "left/right to turn pages, Esc to quit."
EndIf

If rcpage=2 Then
Print @(30,42) "#6 Galaxy Croissant"
Print @(30,53) " flour ";
If box1=1 Then Print "[X]" Else Print "[ ]"
Print @(30,64) " vegan butter ";
If vbutterbunny=1 Then Print "[X]" Else Print "[ ]"
Print @(30,75) " spectrum gem (for generator) ";
If generator1=2 Then Print "[X]" Else Print "[ ]"
Print @(30,97) "#7 Infinity Croissant"
Print @(30,108) " ask frog saint "
Print @(30,130) "#8 Space Cake"
Print @(30,141) " flour ";
If box1=1 Then Print "[X]" Else Print "[ ]"
Print @(30,152) " sugar ";
If box2=1 Then Print "[X]" Else Print "[ ]"
Print @(30,163) " special leaf ";
If leafbunny=1 Then Print "[X]" Else Print "[ ]"
Print @(30,185) "#9 Berry Pie"
Print @(30,196) " flour ";
If box1=1 Then Print "[X]" Else Print "[ ]"
Print @(30,207) " berries ";
If berrybunny=1 Then Print "[X]" Else Print "[ ]"

Print @(10,279) "Choose recipe number or press"
Print @(10,290) "left/right to turn pages, Esc to quit."

EndIf

FRAMEBUFFER copy f,n
bakalr=0

 Do
  ik$=Inkey$
  If ik$<>"" Then
   Select Case Asc(ik$)
   Case 130
    If rcpage=1 Then Play tone 220,220,60
    If rcpage>1 Then rcpage=rcpage-1:GoTo startrcbook
   Case 131
    If rcpage=2 Then Play tone 220,220,60
    If rcpage<2 Then rcpage=rcpage+1:GoTo startrcbook
   Case 27: drawfullroom:Exit Sub
   End Select

   If ik$="1" Then
    If box1=1 Then
     bakit$="bread"
     For i= 1 To itemcount
      If bakit$=inventory$(i) Then bakalr=1:nobake:GoTo startrcbook
     Next i
     bakestuff(bakit$)
     GoTo endrcbook
    EndIf ' if box1=1
    nobake
    GoTo startrcbook
   EndIf

   If ik$="2" Then
    If box1=1 Then
     bakit$="bagel"
     For i= 1 To itemcount
      If bakit$=inventory$(i) Then bakalr=1:nobake:GoTo startrcbook
     Next i
     bakestuff(bakit$)
     GoTo endrcbook
    EndIf ' if box1=1
    nobake
    GoTo startrcbook
   EndIf

   If ik$="3" Then
    If box1=1 And box2=1 And oilbunny=1 Then
     bakit$="donut"
     For i= 1 To itemcount
      If bakit$=inventory$(i) Then bakalr=1:nobake:GoTo startrcbook
     Next i
     bakestuff(bakit$)
     GoTo endrcbook
    EndIf ' if box1=1
    nobake
    GoTo startrcbook
   EndIf

   If ik$="4" Then
    If box1=1 And box2=1 And box3=1 Then
     bakit$="cinnamon roll"
     For i= 1 To itemcount
      If bakit$=inventory$(i) Then bakalr=1:nobake:GoTo startrcbook
     Next i
     bakestuff(bakit$)
     GoTo endrcbook
    EndIf ' if box1=1
    nobake
    GoTo startrcbook
   EndIf

   If ik$="5" Then
    If box1=1 And vbutterbunny=1 Then
     bakit$="croissant"
     For i= 1 To itemcount
      If bakit$=inventory$(i) Then bakalr=1:nobake:GoTo startrcbook
     Next i
     bakestuff(bakit$)
     GoTo endrcbook
    EndIf ' if box1=1
    nobake
    GoTo startrcbook
   EndIf

   If ik$="6" Then
    If box1=1 And vbutterbunny=1 And generator1=2 Then
     bakit$="galaxy croissant"
     For i= 1 To itemcount
      If bakit$=inventory$(i) Then bakalr=1:nobake:GoTo startrcbook
     Next i
     bakestuff(bakit$)
     GoTo endrcbook
    EndIf ' if box1=1
    nobake
    GoTo startrcbook
   EndIf

   If ik$="7" Then
   bakalr=2:nobake
   saintquest=1
   GoTo startrcbook
   EndIf

   If ik$="8" Then
    If box1=1 And leafbunny=1 Then
     bakit$="space cake"
     For i= 1 To itemcount
      If bakit$=inventory$(i) Then bakalr=1:nobake:GoTo startrcbook
     Next i
     bakestuff(bakit$)
     GoTo endrcbook
    EndIf ' if box1=1
    nobake
    GoTo startrcbook
   EndIf

   If ik$="9" Then
    If box1=1 And berrybunny=1 Then
     bakit$="berry pie"
     For i= 1 To itemcount
      If bakit$=inventory$(i) Then bakalr=1:nobake:GoTo startrcbook
     Next i
     bakestuff(bakit$)
     GoTo endrcbook
    EndIf ' if box1=1
    nobake
    GoTo startrcbook
   EndIf

  EndIf ' if ik$<>""
 Loop
endrcbook:
drawfullroom
End Sub

Sub bakestuff(recipe$)
CLS
Box 0,0,320,320,2,RGB(brown)
Box 0,0,319,319,1,RGB(beige)
Print @(30,30) "No problem!"
 Load image"b:/mosswood/happybunny1.bmp",250,230
FRAMEBUFFER copy f,n
 Pause 100
 Load image"b:/mosswood/happybunny2.bmp",250,230
 FRAMEBUFFER copy f,n
 Pause 100
 Load image"b:/mosswood/happybunny1.bmp",250,230
 FRAMEBUFFER copy f,n
 Pause 100
 Load image"b:/mosswood/happybunny2.bmp",250,230
 FRAMEBUFFER copy f,n
' Pause 300
If recipe$="galaxy croissant" Then playfanfare2:GoTo weiterfan
If recipe$="infinity croissant" Then playfanfare3: GoTo weiterfan
 playfanfare1
 weiterfan:

If firstbake=0 Then bkryst=bkryst+1:bkryquest=2

If recipe$="bread" Then
 firstbake=1
 bread=1
 takeitem("bread")
 Load image"b:/mosswood/bread.bmp",150,150
 FRAMEBUFFER copy f,n
End If

If recipe$="bagel" Then
 firstbake=1
 bagel=1
 takeitem("bagel")
 Load image"b:/mosswood/bagel.bmp",150,150
 FRAMEBUFFER copy f,n
End If

If recipe$="donut" Then
 firstbake=1
 donut=1
 takeitem("donut")
 Load image"b:/mosswood/donut.bmp",150,150
 FRAMEBUFFER copy f,n
End If

If recipe$="cinnamon roll" Then
 firstbake=1
 cinnamonroll=1
 takeitem("cinnamon roll")
 Load image"b:/mosswood/cinnamon roll.bmp",150,150
 FRAMEBUFFER copy f,n
End If

If recipe$="croissant" Then
 firstbake=1
 croissant=1
 takeitem("croissant")
 Load image"b:/mosswood/croissant.bmp",150,150
 FRAMEBUFFER copy f,n
End If

If recipe$="galaxy croissant" Then
 takeitem("galaxy croissant")
 Load image"b:/mosswood/galaxy croissant.bmp",150,150
 FRAMEBUFFER copy f,n
End If

If recipe$="space cake" Then
 takeitem("space cake")
 Load image"b:/mosswood/space cake.bmp",150,150
 FRAMEBUFFER copy f,n
End If

If recipe$="berry pie" Then
 takeitem("berry pie")
 Load image"b:/mosswood/berry pie.bmp",150,150
 FRAMEBUFFER copy f,n
End If

circount=0
Do
  ik$=Inkey$
  If ik$<>"" Then Exit Do
  If circount=0 Then Circle 160,160,45,,,RGB(yellow):FRAMEBUFFER copy f,n
  circount=circount+1
  If circount=50 Then Circle 160,160,45,,,RGB(black):circount=0:FRAMEBUFFER copy f,n
  'EndIf
Loop

End Sub


Sub nobake
CLS
Box 0,0,320,320,2,RGB(brown)
Box 0,0,319,319,1,RGB(beige)
If bunnyquest<>2 Then
 Print @(30,30) "You need a baker first!"
 FRAMEBUFFER copy f,n
 keyp
 Exit Sub
EndIf
If bakalr=1 Then
 Print @(30,30) "You already have that"
 Print @(30,41) "in your inventory."
 bakalr=0
 FRAMEBUFFER copy f,n
 keyp
 Exit Sub
EndIf
If bakalr=2 Then
 Print @(30,30) "Only the frog saint"
 Print @(30,41) "can tell you how you"
 Print @(30,52) "can can obtain an"
 Print @(30,63) "infinity croissant."
 bakalr=0
 FRAMEBUFFER copy f,n
 keyp
 Exit Sub
EndIf
Print @(30,30) "You don't have all ingredients."
Print @(30,52) "Important:"
Print @(30,63) "Flour, sugar and cinnamon must be"
Print @(30,74) "placed in their boxes, other"
Print @(30,85) "ingredients must"
Print @(30,96) "be given to the baker."
FRAMEBUFFER copy f,n
keyp
End Sub


'---------------------
Sub examineobj
If playerx>160 Then pxkorr=-(playerx-160)/1.2
If playerx<161 Then pxkorr=(160-playerx)/1.2

If obj1x<>0 Then
 If playerx>obj1x-20 And playerx<obj1x+30 Then
  If obj1name$="rock" Then Print @(obj1x+pxkorr, playery-40) "It's just a rock.":GoTo endexamine
  If obj1name$="tree" Then Print @(obj1x+pxkorr, playery-20) "It's a tree.":GoTo endexamine
 EndIf
EndIf
' genau dasselbe mit obj2
If obj2x<>0 Then
 If playerx>obj2x-20 And playerx<obj2x+30 Then
  If obj2name$="rock" Then Print @(obj2x+pxkorr, playery-40) "It's just a rock.":GoTo endexamine
  If obj2name$="tree" Then Print @(obj2x+pxkorr, playery-20) "It's a tree.":GoTo endexamine
 End If
EndIf

If item1x<>0 Then
 If playerx>item1x-20 And playerx<item1x+20 Then
  If item1name$="key" Then Print @(item1x-30, playery-20) "A golden key."
  If item1name$="empty cup" Then Print @(item1x-90, playery-20) "The cup is empty."
  If item1name$="berries" Then
   If item1x>160 Then newix=item1x-150 Else newix=20
   Print @(newix, playery-20) "Some forest berries."
  EndIf
  If item1name$="crystal" Then Print @(30+item1x/2, playery-20) "A blue crystal."
  If item1name$="yellow mushroom" Or item1name$="green mushroom" Then Print @(10+item1x/2, playery-20) "This mushroom looks special."
  If item1name$="magnifyer" Then
   Print @(100, playery-51) "This must be the"
   Print @(100, playery-41) "stork's magnifying glass."
  EndIf
  If item1name$="emerald lily" Then Print @(30+item1x/2, playery-20) "A lily, made of gemstones."
  If item1name$="potion" Then Print @(30+item1x/2, playery-20) "A blueish liquid."
  If item1name$="spectrum gem" Then Print @(30+item1x/2, playery-20) "A rare gem."
  GoTo endexamine
 EndIf
EndIf

If item2x<>0 Then
 If playerx>item2x-20 And playerx<item2x+20 Then
  If item2name$="berries" Then
   If item2x>160 Then newix=item2x-150 Else newix=20
   Print @(newix, playery-20) "Some forest berries."
  EndIf
  If item2name$="crystal" Then Print @(30+item2x/2, playery-20) "A blue crystal."
  If item2name$="potion" Then Print @(30+item2x/2, playery-20) "A blueish liquid."
  GoTo endexamine
 EndIf
EndIf

If npc1$="raccoon" And playerx>npc1x-20 And playerx<npc1x+20 Then
 If raccoonfeed<10 Then Print @(npc1x-80, playery-20) "This raccoon looks hungry."
 If raccoonfeed>10 And raccoonfeed<100 Then Print @(npc1x-80, playery-20) "This raccoon looks happy."
 If raccoonfeed>100 And raccoonfeed<1000 Then Print @(npc1x-80, playery-20) "This racoon is full of energy."
 If raccoonfeed>1000 Then Print @(npc1x-80, playery-31) "This raccoon seems to":Print @(npc1x-80, playery-20) "possess infinite powers."
 GoTo endexamine
EndIf

If npc1$="fox" And playerx>npc1x-20 And playerx<npc1x+20 Then
 Print @(20, playery-42) "A fox."
 GoTo endexamine
EndIf

If npc1$="badger" And playerx>npc1x-20 And playerx<npc1x+20 Then
 Print @(20, playery-42) "This is a mean-looking badger."
 Print @(20, playery-32) "But she's really nice, actually."
 GoTo endexamine
EndIf

If npc1$="mouse" And playerx>npc1x-20 And playerx<npc1x+20 Then
 Print @(npc1x-100, playery-42) "This mouse is tiny."
 Print @(npc1x-100, playery-32) "I wonder how it is"
 Print @(npc1x-100, playery-20) "able to pull that cart."
 GoTo endexamine
EndIf

If npc1$="bird" Then
 Print @(20+npc1x/2.5, npc1y+60) "The bird ignores you."
 GoTo endexamine
EndIf

If npc1$="bunny" And playerx>npc1x-20 And playerx<npc1x+20 And playery=220 Then
Print @(20+npc1x/2.5, npc1y-60) "The bunny looks sad."
 GoTo endexamine
EndIf

If npc1$="happybunny" And playerx>npc1x-20 And playerx<npc1x+20 And playery=220 Then
 Print @(20+npc1x/2.5, npc1y-60) "The bunny looks happy."
 GoTo endexamine
EndIf

If npc1$="piggy" And playerx>npc1x-20 And playerx<npc1x+20 Then
 Print @(1, npc1y-60) "This piggy is an expert of agroforestry"
 GoTo endexamine
EndIf

If npc1$="owl" And playerx>npc1x-20 And playerx<npc1x+20 Then
 Print @(5, npc1y+60) "Is the owl dancing or just walking?"
 GoTo endexamine
EndIf

If npc1$="bear" And playerx>npc1x-20 And playerx<npc1x+20 Then
 Print @(20+npc1x/2.5, npc1y-60) "This is a friendly bear."
 GoTo endexamine
EndIf


roomexcheck:
If roomnumber=2 Then
If playerx>242 And playerx<290 Then
 Print @(30,100) "A cave entrance."
 GoTo endexamine
EndIf
EndIf

If roomnumber=11 Then
Print @(40, playery-20) "This pond looks really shallow."
GoTo endexamine
End If

If roomnumber=12 Then
 '----- bookshelf
 If playery=7 And playerx<77 Then
 bookshelf=Int(Rnd*7)+1
   Select Case bookshelf
    Case 1
     Print @(playerx+45, playery) "*Forest Gardening 101*"
     GoTo endexamine
    Case 2
     Print @(playerx+45, playery) "*Book of Legends*"
     Print @(playerx+45, playery+11) "Ancient legends speak of"
     Print @(playerx+45, playery+22) "a frog saint. He will"
     Print @(playerx+45, playery+33) "show himself when the"
     Print @(playerx+45, playery+44) "time is right."
     GoTo endexamine
    Case 3
     Print @(playerx+45, playery) "*Magic Mushrooms*"
     Print @(playerx+45, playery+11) "pink=mild effects"
     Print @(playerx+45, playery+22) "green=profound wisdom"
     Print @(playerx+45, playery+33) "yellow=antidepressant"
     Print @(playerx+45, playery+44) "Some frogs are natural"
     Print @(playerx+45, playery+55) "mushroom mystics."
     GoTo endexamine
    Case 4
     Print @(playerx+45, playery) "*Book of Raccoons*"
     Print @(playerx+45, playery+11) "Raccoons can do"
     Print @(playerx+45, playery+22) "extraordinary things"
     Print @(playerx+45, playery+33) "when they aren't hungry."
     GoTo endexamine
    Case 5
     Print @(playerx+45, playery+11) "*The Forest Bakery*"
     Print @(playerx+45, playery+22) "There once was a bakery"
     Print @(playerx+45, playery+33) "deep inside the forest..."
     If bkryquest=0 Then bkryquest=1
     GoTo endexamine
    Case 6
     Print @(playerx+45, playery+11) "*Generator Manual*"
     Print @(playerx+45, playery+22) "Blue crystals supply"
     Print @(playerx+45, playery+33) "energy. Use gemstones"
     Print @(playerx+45, playery+44) "for other functions."
     GoTo endexamine
    Case 7
     Print @(playerx+45, playery+11) "*Foraging for Beginners*"
     Print @(playerx+45, playery+22) "Some berries and"
     Print @(playerx+45, playery+33) "mushrooms respawn"
     Print @(playerx+45, playery+44) "after a while."
     GoTo endexamine
    End Select
 EndIf
EndIf

If roomnumber=8 Then
 If playery=220 Then
  If playerx>17 And playerx<55 Then
   Print @(playerx-10, playery-20) "old barrels"
   GoTo endexamine
  End If
  If playerx>197 And playerx<301 Then
   Print @(playerx-60, playery-20) "old barrels"
   GoTo endexamine
  End If
 End If
EndIf

If roomnumber=14 Then
 If bakerydoor=0 Then
  Print @(70,100) "This must be the famous"
  Print @(70,111) "Forest Bakery."
  Print @(70,122) "It looks closed."
  GoTo endexamine
 EndIf
 If bakerydoor=1 Then
  Print @(70,100) "'Forest Bakery'."
  GoTo endexamine
 EndIf

EndIf

If roomnumber=15 Then
 If playery=7 Then
  If playerx>60 And playerx<118 Then
   If generator1=0 Then
    Print @(100,playery+120) "This generator is not"
    Print @(100,playery+131) "running. Something seems"
    Print @(100,playery+142) "to be missing."
    GoTo endexamine
   EndIf
   If generator1=1 Or generator1=2 Then
    Print @(playerx-15,playery+120) "The generator is running."
    GoTo endexamine
   EndIf
  EndIf
  If playerx>132 And playerx<165 Then
   Print @(playerx-100,playery+120) "The label says 'Flour'."
   If box1=0 Then Print @(playerx-100,playery+131) "The box is empty."
   If box1=1 Then Print @(playerx-100,playery+131) "The box is full of flour."
   GoTo endexamine
  EndIf
  If playerx>164 And playerx<202 Then
   Print @(playerx-130,playery+120) "The label says 'Sugar'."
   If box2=0 Then Print @(playerx-130,playery+131) "The box is empty."
   If box2=1 Then Print @(playerx-130,playery+131) "The box is full of sugar."
   GoTo endexamine
  EndIf
  If playerx>201 And playerx<243 Then
   Print @(50,playery+120) "The label says 'Cinnamon'."
   If box3=0 Then Print @(50,playery+131) "The box is empty."
   If box3=1 Then Print @(50,playery+131) "The box is full"
   If box3=1 Then Print @(50,playery+142) "of cinnamon."
   GoTo endexamine
  EndIf
 EndIf

 If playery=220 Then
  If playerx<91 And bunnyquest<>2 Then
   Print @(70,playery-51) "The baker is missing."
   GoTo endexamine
  EndIf
  If playerx>90 And playerx<240 Then
   If firstbake=0 Then
    Print @(70,playery-51) "The display counter"
    Print @(70,playery-40) "is empty."
    GoTo endexamine
   EndIf
   If firstbake=1 Then
    Print @(70,playery-51) "This looks good!"
    GoTo endexamine
   EndIf
 EndIf
EndIf
EndIf

If roomnumber=16 Then
 If playerx>170 And playerx<217 Then
  If generator2=0 Then
   Print @(5,playery-60) "This generator is not"
   Print @(5,playery-49) "running. Something seems"
Print @(5,playery-38) "to be missing."
   GoTo endexamine
  EndIf
  If generator2=1 Then
   Print @(100,playery-38) "The generator is running."
   GoTo endexamine
  EndIf
 EndIf
 If playerx>216 And playerx<251 Then
  If generator2=0 Then
   Print @(playerx-200,playery-38) "'Hot chocolate'. It's cold"
   Print @(playerx-200,playery-27) "and it doesn't seem to work."
   GoTo endexamine
  EndIf
  If generator2=1 Then
   Print @(playerx-100,playery-38) "'Hot chocolate'"
   GoTo endexamine
  EndIf
 EndIf
 If playerx>250 And playerx<287 Then
  If generator2=0 Then
   Print @(playerx-200,playery-38) "'Coffee'. It's cold"
   Print @(playerx-200,playery-27) "and it doesn't seem to work."
   GoTo endexamine
  EndIf
  If generator2=1 Then
   Print @(playerx-100,playery-38) "'Coffee'"
   GoTo endexamine
  EndIf
 EndIf
EndIf

If roomnumber=17 Then
 If playerx>250 And playerx<305 Then Print @(playerx-100,playery-38) "A little cart."
 GoTo endexamine
 EndIf
EndIf

If roomnumber=19 Then
 If playerx>28 And playerx<230 Then Print @(20,playery-38) "A freshly ploughed field."
 GoTo endexamine
 EndIf
EndIf

If roomnumber=20 Then
 If playerx>28 And playerx<230 Then Print @(20,playery-38) "A wheat field."
 GoTo endexamine
 EndIf
EndIf

If roomnumber=21 Then
 If playerx>48 And playerx<178 Then
  If generator1=0 Then
   Print @(playerx-40,playery-40) "The oven is cold."
   Print @(playerx-40,playery-29) "It has no power."
   GoTo endexamine
  EndIf
  If generator1=1 Then
   Print @(playerx-40,playery-40) "The oven is on."
   GoTo endexamine
  EndIf
  If generator1=2 Then
   Print @(20,playery-40) "The oven is humming ominously."
   GoTo endexamine
  EndIf
 EndIf
 If playerx>195 And playerx<245 Then
  Print @(playerx-40,playery-40) "A shelf."
  GoTo endexamine
 EndIf
EndIf

If roomnumber=24 Then
 If playerx>15 And playerx<52 Then
    Print @(20,playery-51) "The signs says"
    Print @(20,playery-40) "'choo-choo'."
    GoTo endexamine
 End If
EndIf

If roomnumber=26 Then
 If playerx>94 And playerx<134 Then
  If bunnyweg=1 Then
   If elily<3 Then
    Print @(20,playery-51) "There is a kind of pedestal"
    Print @(20,playery-40) "on the wall."
   EndIf
   If elily=3 Then
    Print @(20,playery-51) "That's the emerald lily!"
   EndIf
  EndIf
    GoTo endexamine
 End If
EndIf

If roomnumber=30 Then
 If playerx>120 And playerx<290 Then
  If ractrainquest=2 Then
   Print @(playerx-90,playery-51) "A little train."
   Print @(playerx-90,playery-40) "One seat is empty."
  EndIf
  If ractrainquest<2 Then
   Print @(playerx-90,playery-51) "There is a locomotive"
   Print @(playerx-90,playery-40) "but no train cars."
   ractrainquest=1
  EndIf
 GoTo endexamine
 End If
EndIf

If roomnumber=32 Then
 If playerx>114 And playerx<188 Then
    Print @(playerx-90,playery-51) "This grain box"
    Print @(playerx-90,playery-40) "is full of wheat grains."
    GoTo endexamine
 End If
  If playerx>187 And playerx<296 Then
    Print @(playerx-90,playery-40) "A grain silo."
    GoTo endexamine
 End If
EndIf

If roomnumber=35 Then
 If playerx>260 And playerx<302 Then
    Print @(120,playery-51) "A shortcut to the"
    Print @(120,playery-40) "Northeastern Mountains!"
    GoTo endexamine
 End If
EndIf

If roomnumber=37 Then
 Print @(20,playery-51) "The frog saint looks very"
 Print @(20,playery-40) "impressive."
 GoTo endexamine
EndIf

If roomnumber=39 Then
 If playery=40 Then
    Print @(120,10) "Who would put an oven"
    Print @(120,21) "on a mountaintop?"
    GoTo endexamine
 End If
EndIf

Exit Sub
endexamine:
FRAMEBUFFER copy f,n
Do
 pk$=Inkey$
 If pk$<>"" Then Exit Do
Loop
safehidesprites
CLS
drawfullroom
End Sub
'------------------

Sub savegame
Print @(110,10) "Save game y/n?"
FRAMEBUFFER copy f,n
Do
 pk$=Inkey$
 If pk$="y" Then
  Open "B:/mosswood/savegmwf.txt" For output As #1
  Print #1,roomNumber
  Print #1,gametime
  Print #1,itemcount
  For i=0 To 24
    Print #1, Inventory$(i)
  Next i
  For i=0 To 50
   Print #1, itemfromroom(i,1)
   Print #1, itemfromroom(i,2)
  Next i
  Print #1, raccoonfirst
  Print #1, raccoonfeed
  Print #1,bearfirst
  Print #1,frogfirst
  Print #1,frogshroom
  Print #1,squirrelfirst
  Print #1,squirrelfeed
  Print #1,squirreldrink
  Print #1,owlfirst
  Print #1,generator1
  Print #1,generator2
  Print #1,box1
  Print #1,box2
  Print #1,box3
  Print #1,bakerydoor
  Print #1,wheatgrown
  Print #1,flour
  Print #1,sugar
  Print #1,cinnamon
  Print #1,piggyfirst
  Print #1,oil
  Print #1,racquest
  Print #1,sqrlquest
  Print #1,bkryquest
  Print #1,gen1quest
  Print #1,gen2quest
  Print #1,bunnyquest
  Print #1,piggyquest
  Print #1,bkryst
  Print #1,mousecredit
  Print #1, vbutterbunny
  Print #1, oilbunny
  Print #1, bread
  Print #1, bagel
  Print #1, donut
  Print #1, croissant
  Print #1, cinnamonroll
  Print #1,firstbake
  Print #1,leafbunny
  Print #1,berrybunny
  Print #1,wheattime
  Print #1,saintquest
  Print #1,infcro
  Print #1,elily
  Print #1,fairyquest
  Print #1,ractrainquest
  Print #1,otterdonutquest
  Print #1,foxquest
  Print #1,badgerquest
  Print #1,gamef
  Print #1,teleyes
  Print #1,playerx
  Print #1,playery
  Print #1,bunnyweg
Close #1
  Exit Do
 EndIf
 If Asc(pk$)=27 Or pk$="n" Then Exit Do
Loop
safehidesprites
drawfullroom
End Sub

Sub loadgame
Print @(60,10) "Load last saved game y/n?"
FRAMEBUFFER copy f,n
safehidesprites
CLS
Do
 pk$=Inkey$
 If pk$="y" Then
   Open "B:/mosswood/savegmwf.txt" For input As #1
  Input #1,roomNumber
  Input #1,gametime
  Input #1,itemcount

  For i=0 To 24
    Line Input #1, Inventory$(i)
  Next i
  For i=0 To 50
   Input #1, itemfromroom(i,1)
   Input #1, itemfromroom(i,2)
  Next i
  Input #1, raccoonfirst
  Input #1, raccoonfeed
  Input #1,bearfirst
  Input #1,frogfirst
  Input #1,frogshroom
  Input #1,squirrelfirst
  Input #1,squirrelfeed
  Input #1,squirreldrink
  Input #1,owlfirst
  Input #1,generator1
  Input #1,generator2
  Input #1,box1
  Input #1,box2
  Input #1,box3
  Input #1,bakerydoor
  Input #1,wheatgrown
  Input #1,flour
  Input #1,sugar
  Input #1,cinnamon
  Input #1,piggyfirst
  Input #1,oil
  Input #1,racquest
  Input #1,sqrlquest
  Input #1,bkryquest
  Input #1,gen1quest
  Input #1,gen2quest
  Input #1,bunnyquest
  Input #1,piggyquest
  Input #1,bkryst
  Input #1,mousecredit
  Input #1, vbutterbunny
  Input #1, oilbunny
  Input #1, bread
  Input #1, bagel
  Input #1, donut
  Input #1, croissant
  Input #1, cinnamonroll
  Input #1,firstbake
  Input #1,leafbunny
  Input #1,berrybunny
  Input #1,wheattime
  Input #1,saintquest
  Input #1,infcro
  Input #1,elily
  Input #1,fairyquest
  Input #1,ractrainquest
  Input #1,otterdonutquest
  Input #1,foxquest
  Input #1,badgerquest
  Input #1,gamef
  Input #1,teleyes
  Input #1,playerx
  Input #1,playery
  Input #1,bunnyweg
  Close #1
  'playerx=145
  'playery=220
  playercyc=3
  Exit Do
 EndIf
 If Asc(pk$)=27 Or pk$="n" Then Exit Do
Loop
 doorstep=0
 walking=0
 walktime=0
 climbing=0
 climbr=0
 climbtime=0
 activeladder=0

drawfullroom
End Sub


'---------------------------
Sub safehidesprites
 If npc1x<>0 Then
  If npc1cyc=1 Then Sprite hide #6
  If npc1cyc=2 Then Sprite hide #7
  Sprite close #6 : Sprite close #7
 EndIf

 If npc2x<>0 Then
  If npc2cyc=1 Then Sprite hide #11
  If npc2cyc=2 Then Sprite hide #12
  If npc2cyc=3 Then Sprite hide #13
  Sprite close #11 : Sprite close #12 : Sprite close #13
 EndIf

 If playercyc=1 Then Sprite hide #1
 If playercyc=2 Then Sprite hide #2
 If playercyc=3 Then Sprite hide #3
 If playercyc=8 Then Sprite hide #8

 If item1name$<>"" Then Sprite hide #4 : Sprite close #4
 If item2name$<>"" Then Sprite hide #5 : Sprite close #5

 If obj1name$<>"" Then Sprite hide #9 : Sprite close #9
 If obj2name$<>"" Then Sprite hide #10 : Sprite close #10
End Sub

'------------------- ORTSW --------
Sub ortsw
 'Zuerst klaeren, ob Raumwechsel moegl.
If roomNumber=0 And playerx<20 Then Exit Sub

 safehidesprites
 gametime=gametime+1
 lastanswer=0
 'respawn
If gametime>itemfromroom(4,1)+9 Then itemfromroom(4,1)=0
If gametime>itemfromroom(5,1)+9 Then itemfromroom(5,1)=0
If gametime>itemfromroom(5,2)+9 Then itemfromroom(5,2)=0
If gametime>itemfromroom(7,1)+9 Then itemfromroom(7,1)=0
If gametime>itemfromroom(7,2)+9 Then itemfromroom(7,2)=0
If gametime>itemfromroom(25,2)+9 Then itemfromroom(25,2)=0

If maptravel=1 Then roomNumber=26:playerx=5:playery=220:maptravel=0:GoTo plpl
If spelltravel=1 Then roomNumber=15:playerx=5:playery=220:playercyc=1:playerrichtg=0:spelltravel=0:GoTo plpl

 'Dann Anweisungen fuer Raumwechsel
 If roomNumber=0 And playerx>200 Then roomNumber=1 : playerx=5 : GoTo plpl
 If roomNumber=1 And playerx<20 Then roomNumber=0 : playerx=298 : GoTo plpl
 If roomNumber=1 And playerx>200 Then roomNumber=2 : playerx=10 : GoTo plpl
 If roomNumber=2 And doorstep=1 Then roomNumber=4 : playerx=10 : playerrichtg=0: playercyc=1 : GoTo plpl
 If roomNumber=2 And playerx<20 Then roomNumber=1 : playerx=298 : GoTo plpl
 If roomNumber=2 And playerx>200 Then roomNumber=3 : playerx=5 : GoTo plpl
 If roomNumber=3 And playerx<20 Then roomNumber=2 : playerx=298 : GoTo plpl
 If roomNumber=3 And playerx>200 Then roomNumber=7 : playerx=10 : GoTo plpl
 If roomNumber=4 And playerx<20 Then roomNumber=2 : playerx=260 : GoTo plpl
 If roomNumber=4 And playerx>280 Then roomNumber=5 : playerx=10 : GoTo plpl
 If roomNumber=4 And playery<7 Then roomNumber=6 : playerx=145 : playery=150: GoTo plpl
 If roomNumber=5 And playerx<20 Then roomNumber=4 : playerx=298 : GoTo plpl
 If roomNumber=5 And playerx>240 Then roomNumber=8 : playerx=5 : GoTo plpl
 If roomNumber=6 And playery>240 Then roomNumber=4 : playerx=250:playery=7 : GoTo plpl
 If roomNumber=7 And playerx<20 Then roomNumber=3 : playerx=298 : GoTo plpl
 If roomNumber=7 And playerx>240 Then roomNumber=17 : playerx=5 : GoTo plpl
 If roomNumber=8 And playerx>240 Then roomNumber=9 : playerx=260:playery=102:playerrichtg=1:GoTo plpl
 If roomNumber=8 And playerx<20 Then roomNumber=5 : playerx=298:playery=102:GoTo plpl
 If roomNumber=9 And playerx<20 Then roomNumber=10 : playerx=298 : GoTo plpl
 If roomNumber=9 And doorstep=1 Then roomNumber=8 : playerx=298 : playerrichtg=1: playercyc=1 :playery=102:GoTo plpl
 If roomNumber=10 And playerx<20 Then roomNumber=11 : playerx=298 : GoTo plpl
 If roomNumber=10 And playerx>240 Then roomNumber=9 : playerx=10 : GoTo plpl
 If roomNumber=10 And doorstep=1 Then roomNumber=12 : playerx=145 : playery= 220: playercyc=3:playerrichtg=0:GoTo plpl
 If roomNumber=11 And playerx>240 Then roomNumber=10 : playerx=10 : GoTo plpl
 If roomNumber=11 And playerx<20 Then
  If wheatgrown=0 Then roomNumber=19
  If wheatgrown=1 And gametime> wheattime+4 Then wheatgrown=2
  If wheatgrown=2 Then roomNumber=20
  playerx=298 : GoTo plpl
 EndIf
 If roomNumber=12 And doorstep=1 Then roomNumber=10 : playerx=145 : playery=7: playercyc=3:GoTo plpl
 If roomNumber=12 And playerx>260 And playery<1 Then roomNumber=13 : playerx=219 : playery= 215:playercyc=3:GoTo plpl
 If roomNumber=13 And playery>240 Then roomNumber=12 : playerx=285 : playery= 7: GoTo plpl
 If roomNumber=14 And playerx<20 Then roomNumber=16 : playerx=298 : GoTo plpl
 If roomNumber=14 And playerx>200 Then
  If wheatgrown=0 Or wheatgrown=1 Then roomNumber=19
 If wheatgrown=1 And gametime> wheattime+4 Then wheatgrown=2
  If wheatgrown=2 Then roomNumber=20
  playerx=5 : GoTo plpl
 EndIf
 If roomNumber=14 And doorstep=1 Then roomNumber=15 : playerx=15 : playery=220: playercyc=1:playerrichtg=0:GoTo plpl
 If roomNumber=15 And doorstep=1 Then roomNumber=14 : playerx=77 : playery=220: playercyc=3:GoTo plpl
 If roomNumber=15 And playerx>260 And playery=220 Then roomNumber=21 : playerx=5 : playery= 220:playercyc=1: GoTo plpl
 If roomNumber=16 And playerx<20 Then roomNumber=22 : playerx=298 : GoTo plpl
 If roomNumber=16 And playerx>200 Then roomNumber=14 : playerx=10 : GoTo plpl
 If roomNumber=17 And playerx<20 Then roomNumber=7 : playerx=298 : GoTo plpl
 If roomNumber=17 And playerx>240 Then roomNumber=32 : playerx=10 : GoTo plpl
 If roomNumber=18 And playerx>200 Then roomNumber=22 : playerx=10 : GoTo plpl
 If roomNumber=18 And playerx<20 Then roomNumber=23 : playerx=298 : GoTo plpl
 If roomNumber=19 And playerx<20 Then roomNumber=14 : playerx=298 : GoTo plpl
 If roomNumber=19 And playerx>200 Then roomNumber=11 : playerx=10 : GoTo plpl
 If roomNumber=20 And playerx<20 Then roomNumber=14 : playerx=298 : GoTo plpl
 If roomNumber=20 And playerx>200 Then roomNumber=11 : playerx=10 : GoTo plpl
 If roomNumber=21 And playerx<20 Then roomNumber=15 : playerx=298 : GoTo plpl
 If roomNumber=22 And playerx>200 Then roomNumber=16 : playerx=10 : GoTo plpl
 If roomNumber=22 And playerx<20 Then roomNumber=18 : playerx=298 : GoTo plpl
 If roomNumber=23 And playerx>200 And doorstep=0 Then roomNumber=18 : playerx=10 : GoTo plpl
 If roomNumber=23 And playerx<20 Then roomNumber=38 : playerx=298 : GoTo plpl
 If roomNumber=23 And doorstep=1 Then roomNumber=26 : playerx=10 : playercyc=1:playerrichtg=0:GoTo plpl
 If roomNumber=25 And playerx<20 Then roomNumber=32 : playerx=298 : GoTo plpl
 If roomNumber=25 And playerx>200 Then roomNumber=30 : playerx=10 : GoTo plpl
 If roomNumber=26 And playerx>280 Then roomNumber=27 : playerx=10 : GoTo plpl
 If roomNumber=26 And playerx<20 And playery=220 Then roomNumber=23 : playerx=233 : playercyc=3:GoTo plpl
 If roomNumber=26 And doorstep=1 Then roomNumber=36 : playerx=90 : playery=200:playercyc=1:playerrichtg=0:GoTo plpl
 If roomNumber=27 And playerx<20 Then roomNumber=26 : playerx=298 :GoTo plpl
 If roomNumber=27 And playerx>260 Then roomNumber=28 : playerx=10 : GoTo plpl
 If roomNumber=27 And playery<7 Then roomNumber=29 : playerx=145 : playery=150: GoTo plpl
 If roomNumber=28 And playerx<20 Then roomNumber=27 : playerx=298 : GoTo plpl
 If roomNumber=29 And playery>240 Then roomNumber=27 : playerx=52:playery=7 : GoTo plpl
 If roomNumber=30 And playerx<20 Then roomNumber=25 : playerx=298 : GoTo plpl
 If roomNumber=30 And doorstep=1 Then playerx=219: trainmove:roomNumber=24 : playerx=0 : playerrichtg=0:playery=220:GoTo plpl
 If roomNumber=24 And playerx<20 Then roomNumber=30 : playerx=219 : playercyc=3:walking=0:GoTo plpl
 If roomNumber=24 And playerx>220 Then roomNumber=31 : playerx=10 :GoTo plpl
 If roomNumber=31 And playerx>220 Then roomNumber=33 : playerx=10 :GoTo plpl
 If roomNumber=31 And playerx<20 Then roomNumber=24 : playerx=298 :GoTo plpl
 If roomNumber=32 And playerx>220 Then roomNumber=25 : playerx=10 :GoTo plpl
 If roomNumber=32 And playerx<20 Then roomNumber=17 : playerx=298 :GoTo plpl
 If roomNumber=33 And playerx>220 Then roomNumber=34 : playerx=10 :GoTo plpl
 If roomNumber=33 And playerx<20 Then roomNumber=31 : playerx=298 :GoTo plpl
 If roomNumber=34 And playerx<20 Then roomNumber=33 : playerx=298 :GoTo plpl
 If roomNumber=34 And playerx>220 Then roomNumber=35 : playerx=10 :GoTo plpl
 If roomNumber=35 And playerx<20 Then roomNumber=34 : playerx=298 :GoTo plpl
 If roomNumber=35 And playerx>220 Then roomNumber=22 : playerx=180 :playercyc=3:GoTo plpl
 If roomNumber=36 And playerx>45 And playery<95 Then roomNumber=26 : playerx=190:playery=220:playercyc=3 :GoTo plpl
 If roomNumber=36 And playery>240 Then roomNumber=37 : playerx=50 :playery=0:saintquest=2:GoTo plplsaint
 If roomNumber=36 And doorstep=1 Then playerx=188:playery=220:roomnumber=26:playercyc=3:GoTo plpl
 If roomNumber=37 And playery<7 And playerx<160 Then roomNumber=36: playerx=145 : playery=200: GoTo plpl
 If roomNumber=37 And playery<7 And playerx>160 Then roomNumber=39: playerx=245 : playery=220: GoTo plpl
 If roomNumber=38 And playerx>200 Then roomNumber=23 : playerx=5 :GoTo plpl
 If roomNumber=38 And playerx<20 Then roomNumber=40 : playerx=298 :GoTo plpl
 If roomNumber=39 And playery>240 Then roomnumber=22: playerx=180 :playercyc=3:playery=220:GoTo plpl
 If roomNumber=40 And playerx>200 Then roomNumber=38 : playerx=5 :GoTo plpl

 plpl:
 If bunnyquest=2 And roomnumber=26 Then bunnyweg=1
 doorstep=0
 walking=0
 walktime=0
 climbing=0
 climbr=0
 climbtime=0
 activeladder=0
 plplsaint:
'-- Raumquests checken
 If roomnumber=14 And generator1=0 Then gen1quest=1
 If roomnumber=16 And generator2=0 Then gen2quest=1

 drawfullroom
End Sub

Sub drawfullroom
 loadRoomdata
 If obj1name$<>"" Then initObj(obj1name$, 9)
 If obj2name$<>"" Then initObj(obj2name$, 10)
 If item1name$<>"" Then initItem(item1name$, 4)
 If item2name$<>"" Then initItem(item2name$, 5)
 If npc1x<>0 Then initNpc(npc1$,1)
 If npc2x<>0 Then initNpc(npc2$,2)
 drawRoom
 drawRoomdata 'Objekte, Leitern, items
If roomnumber=15 Then drawbread
drawPlayer
If npc1x<>0 Or npc2x<>0 Then
 drawNpc
EndIf
FRAMEBUFFER copy f,n
 'maxwt=175
End Sub

Sub drawbread
If bread=1 Then Load image "b:/mosswood/bread.bmp",117,243
If bagel=1 Then Load image "b:/mosswood/bagel.bmp",140,243
If donut=1 Then Load image "b:/mosswood/donut.bmp",165,243
If croissant=1 Then Load image "b:/mosswood/croissant.bmp",216,243
If cinnamonroll=1 Then Load image "b:/mosswood/cinnamon roll.bmp",191,244

End Sub

Sub glitter
glits:
glitx=45+Rnd*232
glity=58+Rnd*93
'Box 45,58,44,43
mrand=Rnd*10
If mrand>7 Then
glitx=45+Rnd*44
glity=58+Rnd*43
EndIf
If glity>100 And glitx<90 Then GoTo glits
If glity>100 And glitx>230 Then GoTo glits
Sprite show #14,glitx,glity,1,0
FRAMEBUFFER copy f,n
Pause 10
Sprite hide #14
Sprite show #15,glitx,glity,1,0
FRAMEBUFFER copy f,n
Pause 10
Sprite hide #15
Sprite show #16,glitx,glity,1,0
FRAMEBUFFER copy f,n
Pause 10
Sprite hide #16
Sprite show #15,glitx,glity,1,0
FRAMEBUFFER copy f,n
Pause 10
Sprite hide #15
Sprite show #14,glitx,glity,1,0
FRAMEBUFFER copy f,n
Pause 10
Sprite hide #14
FRAMEBUFFER copy f,n
End Sub

Sub startbildschirm
CLS
Load image "b:mosswood/startscreen.bmp"
FRAMEBUFFER copy f,n

Sprite loadbmp #14, "B:/mosswood/glit1.bmp"
Sprite loadbmp #15, "B:/mosswood/glit2.bmp"
Sprite loadbmp #16, "B:/mosswood/glit3.bmp"

glittime=0
glitrand=Rnd*6000
glitrand2=Rnd*10
If glitrand2>8 Then glitrand=glitrand/2
Do
k$=Inkey$
If k$<>"" Then Exit Do
glittime=glittime+1
If glittime>glitrand Then
 glitter
 glittime=0
 glitrand=Rnd*7000
 glitrand2=Rnd*10
If glitrand2>8 Then glitrand=glitrand/2
EndIf
Loop

Sprite close #14
Sprite close #15
Sprite close #16
k$=""
CLS
Box 0,0,320,320,2,RGB(brown)
Box 0,0,319,319,1,RGB(beige)
Print @(30,30) "Controls"
Print @(30,41) "Left/right: WALK"
Print @(30,52) "Up/down:    CLIMB"
Print @(30,63) "Down:       PICK UP"
Print @(30,74) "Up:         OPEN/ENTER DOOR"
Print @(30,85) "E:          EXAMINE"
Print @(30,96) "T:          TALK"
Print @(30,107) "F1:         INVENTORY"
Print @(30,118) "F2:         SAVE GAME"
Print @(30,129) "F3:         LOAD GAME"
Print @(30,140) "F4:         QUESTS"
Print @(30,151) "Esc:        EXIT GAME"
Print @(30,173) "Press any key to start"
scrolltime=0
FRAMEBUFFER copy f,n

Dim scrolltxt$(10)
scrolltxt$(1)="Game design: Tok"
scrolltxt$(2)="Deer pic: NYFoody/Unsplash"
scrolltxt$(3)="Quest ideas: Mr. Qi"
scrolltxt$(4)="Forest pic: Nadia Ivanova/Unsplash"
scrolltxt$(5)="Forest pic: Don't forget to use F4"
i=1

Do
k$=Inkey$
If k$<>"" Then Exit Do
scrolltime=scrolltime+1
If scrolltime>7000 Then
 scrolltime=0
 Print @(30,280) "                                   "
 Print @(30,280) scrolltxt$(i)
 i=i+1
 If i=5 Then i=1
 FRAMEBUFFER copy f,n
EndIf
Loop
End Sub

'-----------------------------------------------
'Setup
CLS

gametime=0
doorstep=0
playerx=10
playery=220
playercyc=1
playerrichtg=0
playerspeed=15
playerlife=10
walking=0
walktime=0
maxwt=175
maptravel=0

FRAMEBUFFER create f
FRAMEBUFFER write f
CLS

startbildschirm
CLS

Sprite LOADBMP #1, "B:/mosswood/player1.bmp"
Sprite LOADBMP #2, "B:/mosswood/player2.bmp"
Sprite LOADBMP #3, "B:/mosswood/player3.bmp"
Sprite LOADBMP #8, "B:/mosswood/player8.bmp"

loadRoomdata
If obj1name$<>"" Then initObj(obj1name$, 9)
If obj2name$<>"" Then initObj(obj2name$, 10)
If item1name$<>"" Then initItem(item1name$, 4)
If item2name$<>"" Then initItem(item2name$, 5)
drawRoom
drawRoomdata 'Objekte, Leitern, items
drawPlayer

FRAMEBUFFER copy f,n

'------------------------------------

' Hauptloop
idletime=0
Do

 If walking=1 Then
  walktime=walktime+1
  If roomNumber=1 Then walktime=walktime+1
  If walktime>maxwt Then walk
  If roomNumber=3 Then walktime=walktime+2
  If walktime>maxwt Then walk
 End If

 If climbing=1 Then
  climbtime=climbtime+1
  If climbtime>175 Then climb
 End If

 idletime=idletime+1
 If idletime=5000 Then
  If playercyc=3 Or playercyc=8 Then GoTo idlreset
  If playercyc=1 Then Sprite hide #1
  If playercyc=2 Then Sprite hide #2
  Sprite show #3,playerx,playery,1,playerrichtg
  playercyc=3
  FRAMEBUFFER copy f,n
  idlreset:
  idletime=0
 EndIf

 If npc1x<>0 Or npc2x<>0 Then NpcMovelogic

 k$=Inkey$
  If k$<>"" Then
   Select Case Asc(k$)
     Case 131
      If climbing=1 Then GoTo endkeysel
      If walking=1 And playerrichtg=0      Then walking=0 : GoTo endkeysel
      If playercyc=3 Or playercyc=8 Then hideplayer : playercyc=1 : drawplayer
      playerrichtg=0
      playerspeed=15
      walktime=0
      walking=1
      walk

     Case 130
      If climbing=1 Then GoTo endkeysel
      If walking=1 And playerrichtg=1 Then walking=0 : GoTo endkeysel
      If playercyc=3 Or playercyc=8 Then hideplayer : playercyc=1 : drawplayer
      playerrichtg=1
      playerspeed=-15
      walktime=0
      walking=1
      walk

     Case 128
      If door1x<>0 Then
       If playerx>door1x-25 And playerx<door1x+45 And playery>door1y-70 And playery<door1y+70 Then
        If roomnumber=14 And bakerydoor=1 Then door1locked=0
        If door1locked=1 Then
         Play tone 200,280,10
         'Pause 300
         Print @(80,100) "It's locked."
         FRAMEBUFFER copy f,n
         keyp
         safehidesprites: drawfullroom
         GoTo endkeysel
        EndIf
        If door1locked=0 Then
         hideplayer
         playercyc=8
         drawPlayer
         FRAMEBUFFER copy f,n
         Pause 600
         doorstep=1
         ortsw
        EndIf
       EndIf
      EndIf

      If ladder1x<>0 Then
       If playerx>ladder1x-15 And playerx<ladder1x+15 Then
        If playery>ladder1top And playery<ladder1bot+15 Then
         climbing=1
         climbr=1 'nach oben
         walking=0
         activeladder=1
         hideplayer
         playercyc=8
         drawPlayer
         FRAMEBUFFER copy f,n
        EndIf
       EndIf
      EndIf

      If ladder2x<>0 Then
       If playerx>ladder2x-15 And playerx<ladder2x+15 Then
        If playery>ladder2top And playery<ladder2bot+15 Then
         climbing=1
         climbr=1
         walking=0
         activeladder=2
         hideplayer
         playercyc=8
         drawPlayer
         FRAMEBUFFER copy f,n
        EndIf
       EndIf
      EndIf

     Case 129
     checkpickup
'     If pickflag=0 Then checktalk 'Else pickflag=0
      If ladder1x<>0 Then
       If playerx>ladder1x-15 And playerx<ladder1x+15 Then
        If playery>ladder1top-150 And playery<ladder1bot Then
         climbing=1
         climbr=2
         walking=0
         activeladder=1
         hideplayer
         playercyc=8
         drawPlayer
         FRAMEBUFFER copy f,n
        EndIf
       EndIf
      EndIf

      If ladder2x<>0 Then
       If playerx>ladder2x-15 And playerx<ladder2x+15 Then
        If playery>ladder2top-150 And playery<ladder2bot Then
         climbing=1
         climbr=2
         walking=0
         activeladder=2
         hideplayer
         playercyc=8
         drawPlayer
         FRAMEBUFFER copy f,n
        EndIf
       EndIf
      EndIf

     Case 145: inventorypanel
     Case 146: savegame
     Case 147: loadgame
     Case 148: quests
     Case 27: Exit Do
   endkeysel:
   End Select
   If k$="e" Then examineobj
   If k$="t" Then checktalk
 EndIf

Loop

Sprite close all
CLS
End

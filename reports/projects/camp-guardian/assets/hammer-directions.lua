local a=app.open("C:/Users/ehdwn/.codex/generated_images/01a273ac-cab9-76d2-84e8-a0e376fdd6a3/exec-3949bdb9-2ba8-49ca-a52e-262fdea6668e.png")
local src=Image(a.width,a.height)
src:drawSprite(a,1)
a:close()
local sheet=Image(512,256)
local s=Sprite(128,128)
for i,name in ipairs({"S","SE","E","NE","N","NW","W","SW"}) do
local frame=Image(128,128)
local cx=({250,697,1125,1540,215,640,1100,1550})[i]
local base=({390,390,391,391,835,835,835,839})[i]
for y=0,127 do for x=0,127 do
local u=cx+(x-64)*(i==4 and -3.25 or 3.25)
local v=base+(y-123)*3.25
if u>=0 and v>=0 then
local c=src:getPixel(math.floor(u),math.floor(v))
if app.pixelColor.rgbaA(c)>=155 then frame:drawPixel(x,y,app.pixelColor.rgba(app.pixelColor.rgbaR(c),app.pixelColor.rgbaG(c),app.pixelColor.rgbaB(c),255)) end
end end end
if i>1 then s:newEmptyFrame() end
if s.layers[1]:cel(i) then s.layers[1]:cel(i).image=frame else s:newCel(s.layers[1],i,frame) end
s:newTag(i,i).name=name
sheet:drawImage(frame,Point((i-1)%4*128,math.floor((i-1)/4)*128))
end
sheet:saveAs("C:/Projects/agent-archive-reports/reports/projects/camp-guardian/assets/hammer-directions.png")
s:saveAs("C:/Projects/agent-archive-reports/reports/projects/camp-guardian/assets/hammer-directions.aseprite")

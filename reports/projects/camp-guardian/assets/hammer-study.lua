local root="C:/Projects/camp-guardian/game/assets/characters/giant-hammer-infantry/motions/"
local src={}
for i=1,2 do
local file=app.open(root.."attack-"..i..".png")
src[i]=file.cels[1].image:clone()
file:close()
end
local s=Sprite(256,192)
local floor,cos,sin=math.floor,math.cos,math.sin
local pal={}
for h in ("302934 514551 70626b 908087 b4a3a0 e4d5bd 005969 029da8 00e1df 80ffed 654333 a36c42 e8af5c fff1a7 fffff0"):gmatch("%w+") do
pal[#pal+1]=app.pixelColor.rgba(tonumber(h:sub(1,2),16),tonumber(h:sub(3,4),16),tonumber(h:sub(5),16),255)
end
local im
local function dot(x,y,c)
x,y=floor(x+.5),floor(y+.5)
if x>=0 and x<256 and y>=0 and y<192 then im:drawPixel(x,y,pal[c]) end
end
local function oval(x,y,w,h,c)
for j=-h,h do local r=floor(w*math.sqrt(1-(j/h)^2))
for i=-r,r do dot(x+i,y+j,c) end end end
local function line(x,y,u,v,r,c)
local n=math.max(1,math.ceil(math.max(math.abs(u-x),math.abs(v-y))))
for i=0,n do oval(x+(u-x)*i/n,y+(v-y)*i/n,r,r,c) end end
local layers={s.layers[1],s:newLayer(),s:newLayer()}
for i,name in ipairs({"Giant hammer infantry","Arc","Sparks"}) do layers[i].name=name end
local sheet=Image(2048,192)
for k,p in ipairs({{1,1,220},{1,2,80},{1,3,100},{1,4,170},{2,5,50},{1,6,110},{1,7,80},{2,6,110}}) do
if k>1 then s:newEmptyFrame() end
s.frames[k].duration=p[3]/1000
local function begin(i)
if not layers[i]:cel(k) then s:newCel(layers[i],k,Image(256,192)) end
im=layers[i]:cel(k).image
end
begin(1)
for y=0,191 do for x=0,255 do
local pixel=src[p[1]]:getPixel(x+256*(p[2]-1),y)
local xx,yy=x,y
local w=math.max(0,math.min(1,(174-y)/58))
if k==2 then xx=x-5*w yy=y+6*w end
if k==3 then xx=x-9*w yy=y+2*w end
if k==4 then xx=x-6*w yy=y+3*w end
if k==5 then xx=x-7*w yy=y+4*w end
if k==6 and x>164 and y<148 then pixel=0 end
if k==7 and x>170 and y<148 then pixel=0 end
if k==8 then xx=x-12*w yy=y+6*w end
local u,v=floor(2*x-xx+.5),floor(2*y-yy+.5)
if u>=0 and u<256 and v>=0 and not ((k==6 or k==7) and x>164 and y<148) then im:drawPixel(x,y,src[p[1]]:getPixel(u+256*(p[2]-1),v)) end
end end
begin(2)
if k==5 or k==6 then
for j=0,300 do
local t=math.rad((k==5 and -113 or -54)+j*.20)
local width=math.floor(10*sin(j*math.pi/300))
for r=105-width,105 do
dot(119+r*cos(t),133+r*sin(t),r>103 and 15 or r>100 and 14 or 13)
end
dot(119+111*cos(t),133+111*sin(t),13)
end end
begin(3)
if k==6 or k==7 then
for j=1,9 do
local t=j*.32 local r=(k==6 and 21 or 30)+j%3*4
local x,y=201+r*cos(t),188-r*sin(t)*.58
line(x,y,x+7*cos(t),y-10*sin(t),1,j%2==0 and 14 or 13)
dot(x,y,15)
end end
local f=Image(256,192)
f:drawSprite(s,k)
sheet:drawImage(f,Point((k-1)*256,0))
end
local path="C:/Projects/agent-archive-reports/reports/projects/camp-guardian/assets/hammer-study"
sheet:saveAs(path..".png")
s:saveAs(path..".aseprite")
s:saveCopyAs(path..".gif")


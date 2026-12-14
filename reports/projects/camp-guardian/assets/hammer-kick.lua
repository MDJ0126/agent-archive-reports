local file=app.open("C:/Projects/camp-guardian/game/assets/characters/giant-hammer-infantry/sprite.png")
local src=file.cels[1].image:clone()
file:close()
local s=Sprite(256,192)
local layers={s.layers[1],s:newLayer(),s:newLayer(),s:newLayer()}
for i,n in ipairs({"Support","Kicking leg","Knight and hammer","Speed lines"}) do layers[i].name=n end
local sheet=Image(2048,192)
local F=math.floor
local function round(v) return F(v+.5) end
local pal={}
for h in ("393237 4a4045 605359 75666b 89797c a09292 b7a9a6 ead2a6 fff3d5"):gmatch("%w+") do pal[#pal+1]=app.pixelColor.rgba(tonumber(h:sub(1,2),16),tonumber(h:sub(3,4),16),tonumber(h:sub(5),16),255) end
local im
local function dot(x,y,c) im:drawPixel(round(x)+52,round(y)+48,pal[c] or c) end
local function poly(c,...)
local a={...}
for y=0,130 do
local t={}
for i=1,#a,2 do
local j=i%#a+2
if j>#a then j=1 end
if (a[i+1]>y)~=(a[j+1]>y) then t[#t+1]=a[i]+(y-a[i+1])*(a[j]-a[i])/(a[j+1]-a[i+1]) end
end
table.sort(t)
for i=1,#t,2 do for x=round(t[i]),round(t[i+1]) do dot(x,y,c) end end
end end
local function armor(x,y,u,v,w,r)
local a=math.atan(v-y,u-x)
local C,S=math.cos(a),math.sin(a)
local len=math.sqrt((u-x)^2+(v-y)^2)
for j=F(math.min(y,v)-w),round(math.max(y,v)+w) do
for i=F(math.min(x,u)-w),round(math.max(x,u)+w) do
local d=(i-x)*C+(j-y)*S
local b=(i-x)*S-(j-y)*C
local width=w+(r-w)*d/len
if d>=-2 and d<=len+2 and math.abs(b)<width then
local h=b/width
local c=h<-.86 and 1 or h<-.48 and 2 or h<.1 and 3 or h<.65 and 4 or h<.88 and 5 or 3
if d<3 or d>len-2 then c=2 elseif d<5 then c=c+1 end
dot(i,j,c)
end end end end
local function knee(x,y)
for j=-10,10 do for i=-11,11 do
local r=math.abs(i)*.65+math.abs(j)
if r<13 and i<10 and j<9 then
local c=r>11 and 2 or j>4 and 3 or i-j>4 and 6 or i< -5 and 3 or 4
if j>1 and i>0 then c=5 end
if j< -5 and i>0 then c=7 end
dot(x+i,y+j,c)
end end end end
local function boot(x,y,a)
local C,S=math.cos(math.rad(a)),math.sin(math.rad(a))
for j=-20,20 do for i=-20,20 do
local u,v=round(i*C+j*S),round(-i*S+j*C)
if u>=-8 and u<=18 and v>=-8 and v<=8 and u-v<=17 and u+v<=24 and u-v>=-15 and (u<8 or v>=-3) then
local c=v>=6 and 1 or v>=4 and 3 or u< -4 and 2 or u+v<2 and 3 or 4
if u>5 and v<4 then c=5 end
if u-v>=13 and v<4 then c=6 end
if v==5 then c=5 end
if u==5 or u==6 then c=2 end
dot(x+i,y+j,c)
end end end end
for k,p in ipairs({
{0,0,0,101,96,112,116,0,230},
{-6,6,3,98,98,111,116,0,90},
{-15,1,-4,100,79,99,104,14,100},
{-18,-3,-10,103,62,117,87,-12,100},
{-9,-4,-14,113,70,145,65,-83,60},
{-7,-3,-12,115,73,147,71,-79,110},
{-14,0,-7,104,79,119,100,-18,90},
{-6,4,0,99,97,110,116,0,110}
}) do
if k>1 then s:newEmptyFrame() end
local dx,dy,a,nx,ny,fx,fy,rot,ms=table.unpack(p)
s.frames[k].duration=ms/1000
local function begin(i)
if not layers[i]:cel(k) then s:newCel(layers[i],k,Image(256,192)) end
im=layers[i]:cel(k).image end
begin(1)
armor(70+dx,82+dy,51+dx*.35,97,12,9)
local C,S=math.cos(math.rad(a)),math.sin(math.rad(a))
local function pixel(x,y)
if x<0 or x>127 or y<0 or y>127 then return 0 end
return src:getPixel(x,y) end
local pc=app.pixelColor
for y=82,127 do for x=15,69 do
local u=round(x-dx*math.max(0,115-y)/55)
local v=round(y-dy*math.max(0,115-y)/35)
local c=pixel(u,v)
if pc.rgbaA(c)>0 and u<62 and pc.rgbaG(c)<pc.rgbaR(c)*1.3 then dot(x,y,c) end
end end
begin(2)
armor(80+dx,84+dy,nx,ny,12,10)
armor(nx,ny,fx,fy,10,7)
boot(fx,fy,rot)
knee(nx,ny)
begin(3)
for y=-20,130 do for x=-28,149 do
local X,Y=x-76-dx,y-83-dy
local u,v=round(76+X*C+Y*S),round(83-X*S+Y*C)
if v>79 and u<87 then u=u+round((v-79)*dx*.24/12) end
local c=pixel(u,v)
local cloth=pc.rgbaG(c)>pc.rgbaR(c)*1.3
local gold=pc.rgbaR(c)>pc.rgbaB(c)*1.35
if pc.rgbaA(c)>0 and (v<82 or cloth or (gold and u<87) or (u>=94 and v<.68*u+23 and v>.68*u+8) or (u>=98 and v<91 and u<=115)) then dot(x,y,c) end
end end
begin(4)
if k==5 then
poly(9,115,101,143,80,137,88)
poly(8,122,103,144,86,135,96)
poly(9,157,49,161,55,159,66)
end
local f=Image(256,192)
f:drawSprite(s,k)
sheet:drawImage(f,Point((k-1)*256,0))
end
local out="C:/Projects/agent-archive-reports/reports/projects/camp-guardian/assets/hammer-kick"
sheet:saveAs(out..".png")
s:saveAs(out..".aseprite")
s:resize(512,384)
s:saveCopyAs(out..".gif")

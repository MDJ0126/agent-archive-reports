local file=app.open("C:/Projects/camp-guardian/game/assets/characters/giant-hammer-infantry/sprite.png")
local src=file.cels[1].image:clone()
file:close()
local s=Sprite(256,192)
local layers={s.layers[1],s:newLayer(),s:newLayer(),s:newLayer()}
for i,n in ipairs({"Rear cloth","Far leg","Near leg","Knight, front tabard and hammer"}) do layers[i].name=n end
local sheet=Image(3072,192)
local F=math.floor
local function round(v) return F(v+.5) end
local pal={}
for h in ("393237 4a4045 605359 75666b 89797c a09292 b7a9a6 ead2a6 fff3d5"):gmatch("%w+") do pal[#pal+1]=app.pixelColor.rgba(tonumber(h:sub(1,2),16),tonumber(h:sub(3,4),16),tonumber(h:sub(5),16),255) end
local im
local function dot(x,y,c) im:drawPixel(round(x)+52,round(y)+48,pal[c] or c) end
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
local stride={
{100,95,105,116,-12},{96,99,87,116,0},{84,101,69,116,0},
{71,99,51,112,19},{58,96,34,102,40},{54,93,28,89,60},
{59,92,34,82,70},{72,96,46,85,63},{87,94,61,94,46},
{99,84,82,101,28},{105,80,102,104,3},{104,86,116,109,-21}}

for k=1,12 do
if k>1 then s:newEmptyFrame() end
s.frames[k].duration=.06
local phase=(k-1)*math.pi/6
local dy=({0,4,5,1,-4,-5})[(k-1)%6+1]
local dx=-5+2*math.sin(phase)
local a=10+2*math.sin(phase*2)+2*math.cos(phase)
local function begin(i)
if not layers[i]:cel(k) then s:newCel(layers[i],k,Image(256,192)) end
im=layers[i]:cel(k).image end
local function leg(i,q,offset)
begin(i)
local nx,ny,fx,fy,rot=table.unpack(stride[q])
nx,fx=nx+offset,fx+offset
armor(73+offset,80+dy,nx,ny,12,10)
armor(nx,ny,fx,fy,10,7)
boot(fx,fy,rot)
knee(nx,ny)
end
leg(2,(k+5)%12+1,4)
for it in im:pixels() do
local c=it()
local pc=app.pixelColor
if pc.rgbaA(c)>0 then it(pc.rgba(F(pc.rgbaR(c)*.76),F(pc.rgbaG(c)*.76),F(pc.rgbaB(c)*.8),255)) end end
leg(3,k,-6)
local C,S=math.cos(math.rad(a)),math.sin(math.rad(a))
local pc=app.pixelColor
local function pixel(x,y)
if x<0 or x>127 or y<0 or y>127 then return 0 end
return src:getPixel(x,y) end
for layer=1,4,3 do
begin(layer)
for y=-20,130 do for x=-28,149 do
local X,Y=x-76-dx,y-83-dy
local u,v=round(76+X*C+Y*S),round(83-X*S+Y*C)
if v>79 and u<93 then
u=u+round((v-79)*(.27+.15*math.sin(phase*2+(v-79)*.09)))
v=v+round(math.max(0,75-u)*.12)
end
local front=v<83 or u>=93 or (u>=57 and u<=92)
if (layer==4)==front then
local c=pixel(u,v)
local cloth=pc.rgbaG(c)>pc.rgbaR(c)*1.3
local gold=pc.rgbaR(c)>pc.rgbaB(c)*1.35
if pc.rgbaA(c)>0 and (v<82 or (cloth and (v<90 or u<91)) or (gold and u<87) or (u>=94 and v<.68*u+23 and v>.68*u+8) or (u>=98 and v<91 and u<=115)) then dot(x,y,c) end
end end
end end
local f=Image(256,192)
f:drawSprite(s,k)
for it in layers[4]:cel(k).image:pixels() do
local c=it()
if pc.rgbaA(c)==255 then assert(f:getPixel(it.x,it.y)==c) end
end
local function components(img)
local pts,groups={},{}
for it in img:pixels() do
if pc.rgbaA(it())>0 then pts[it.y*256+it.x]=true end end
while next(pts) do
local id=next(pts)
local q={id}
pts[id]=nil
for _,n in ipairs(q) do
for _,d in ipairs({-257,-256,-255,-1,1,255,256,257}) do
if pts[n+d] then pts[n+d]=nil q[#q+1]=n+d end
end end
groups[#groups+1]=q end
table.sort(groups,function(a,b) return #a>#b end)
return groups end
local groups=components(f)
assert(#groups[1]>7000)
local removed=0
for j=2,#groups do
assert(#groups[j]<=9)
for _,n in ipairs(groups[j]) do
removed=removed+1
for _,layer in ipairs(layers) do layer:cel(k).image:drawPixel(n%256,F(n/256),0) end
end end
local cleaned=Image(256,192)
cleaned:drawSprite(s,k)
assert(#components(cleaned)==1)
for _,n in ipairs(groups[1]) do
assert(f:getPixel(n%256,F(n/256))==cleaned:getPixel(n%256,F(n/256))) end
print(k,#groups-1,removed)
f=cleaned
sheet:drawImage(f,Point((k-1)*256,0))
end
local out="C:/Projects/agent-archive-reports/reports/projects/camp-guardian/assets/hammer-run-clean"
sheet:saveAs(out..".png")
s:saveAs(out..".aseprite")
s:resize(512,384)
s:saveCopyAs(out..".gif")

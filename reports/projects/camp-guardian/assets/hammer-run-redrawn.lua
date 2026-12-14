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
for h in ("393237 4a4045 605359 75666b 89797c a09292 b7a9a6 ead2a6 fff3d5 007f89 00bbc2 00f5f3 94ffff b77b47 efb461 ffdb88"):gmatch("%w+") do pal[#pal+1]=app.pixelColor.rgba(tonumber(h:sub(1,2),16),tonumber(h:sub(3,4),16),tonumber(h:sub(5),16),255) end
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
local function shape(c,x,y,...)
local p={...}
for v=-16,44 do
local xs={}
for i=1,#p,2 do
local j=i+2
if j>#p then j=1 end
if (p[i+1]>v)~=(p[j+1]>v) then xs[#xs+1]=round(p[i]+(v-p[i+1])*(p[j]-p[i])/(p[j+1]-p[i+1])) end
end
table.sort(xs)
for i=1,#xs,2 do for u=xs[i],xs[i+1] do dot(x+u,y+v,c) end end
end end
local function knee(x,y)
shape(2,x,y,-11,-4,-5,-10,5,-10,11,-4,10,4,4,10,-5,9,-11,4)
shape(4,x,y,-9,-4,-4,-9,4,-9,9,-4,8,3,4,7,-4,6,-9,2)
shape(5,x,y,-7,-4,-3,-8,4,-8,9,-3,6,1,-3,1)
shape(6,x,y,-5,-5,0,-8,5,-7,8,-4,1,-3)
shape(7,x,y,-3,-6,1,-8,5,-7,2,-6)
shape(3,x,y,-7,2,2,4,8,2,4,7,-4,6)
end
local function boot(x,y,a)
local C,S=math.cos(math.rad(a)),math.sin(math.rad(a))
for j=-20,20 do for i=-20,20 do
local u,v=round(i*C+j*S),round(-i*S+j*C)
if u>=-8 and u<=18 and v>=-8 and v<=8 and u-v<=17 and u+v<=24 and u-v>=-15 and (u<8 or v>=-3) then
local c=v>=6 and 1 or v>=4 and 3 or u< -4 and 2 or u+v<2 and 3 or 4
if u>5 and v<4 then c=5 end
if u-v>=13 and v<4 then c=6 end
if v==5 then c=5 end
if u>=6 and v>=-2 and v<=0 then c=6 end
if u>=10 and v==0 then c=7 end
if u<=-3 and v<=-3 then c=4 end
if (u==4 or u==5) and v<5 then c=2 end
if v==7 or v==8 then c=1 end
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
local dx=-5+round(2*math.sin(phase))
local a=9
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
-- Tail tip, fold dip, front hem offset, length and tilt, in pose order
local keys={
{-48,9,3,-12,32,3},{-47,5,1,-11,30,2},{-45,4,0,-10,29,1},
{-46,7,2,-12,31,2},{-49,13,5,-15,33,4},{-50,14,6,-16,34,5},
{-49,10,3,-13,33,4},{-46,6,1,-10,31,2},{-44,3,0,-9,29,1},
{-46,6,2,-12,30,3},{-50,12,4,-16,32,5},{-51,15,6,-17,33,5}}
local tx,ty,b,h,L,t=table.unpack(keys[k])
local x,y=76+dx,82+dy
begin(1)
shape(11,x,y,-9,-13,-20,-9,-29,-3,-18,3,-5,0)
shape(10,x,y,-5,-9,-28,-3,tx,ty,tx+1,ty+7,-30,9+b,-17,16,-4,12)
shape(11,x,y,-7,-9,-29,-4,tx,ty,tx+1,ty+5,-32,6+b,-17,11,-6,5)
shape(12,x,y,-10,-9,-29,-4,tx,ty,tx+2,ty+2,-31,3+b,-20,4,-9,1)
begin(4)
shape(10,x,y,-15,-9,13,-5,h+16,L-2,h+10,L+2,h-13,L-t,h-15,L-t-4)
shape(11,x,y,-14,-9,12,-6,h+14,L-3,h+10,L+1,h-12,L-t-1)
shape(12,x,y,-10,-9,11,-5,h+12,L-3,h+8,L,h-9,L-t-1)
shape(14,x,y,-11,-4,-8,-4,h-8,L-t-8,h+7,L-7,9,-3,11,-3,h+9,L-4,h-11,L-t-5)
shape(15,x,y,-10,-4,-9,-4,h-9,L-t-7,h+8,L-6,10,-3,11,-3,h+9,L-4,h-10,L-t-5)
local mx=x+round(h*.45)
shape(15,mx,y,1,1,4,8,8,11,2,14,-2,21,-4,14,-8,10,-3,8)
shape(16,mx,y,1,3,2,10,-6,10,-2,8)
shape(12,mx,y,0,8,2,11,-1,14,-3,11)
shape(2,x,y,-18,-10,9,-6,9,-2,-17,-6)
shape(3,x,y,-17,-9,7,-6,7,-4,-17,-7)
shape(1,x,y,26,8,32,6,48,27,44,32,26,16)
shape(2,x,y,27,9,32,8,47,27,44,30,26,15)
shape(3,x,y,30,10,33,10,46,26,44,27)
shape(14,x,y,39,21,44,18,48,24,43,28)
shape(15,x,y,42,20,44,19,47,23,46,24)
for Y=-14,121 do for X=-22,139 do
local u=round(76+(X-x)*C+(Y-y-1)*S)
local v=round(83-(X-x)*S+(Y-y-1)*C)
local c=pixel(u,v)
if not (v>=68 and u<62 and pc.rgbaG(c)>pc.rgbaR(c)*1.25) and pc.rgbaA(c)>128 and (v<=76 or (u>=93 and v<=89 and u<=116)) then dot(X,Y,c) end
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
print(k,#groups)
sheet:drawImage(f,Point((k-1)*256,0))
end
local out="C:/Projects/agent-archive-reports/reports/projects/camp-guardian/assets/hammer-run-redrawn"
sheet:saveAs(out..".png")
s:saveAs(out..".aseprite")
s:resize(512,384)
s:saveCopyAs(out..".gif")

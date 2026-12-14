local file=app.open("C:/Projects/camp-guardian/game/assets/characters/giant-hammer-infantry/sprite.png")
local src=file.cels[1].image:clone()
file:close()
local s=Sprite(160,144)
local layers={s.layers[1],s:newLayer(),s:newLayer(),s:newLayer()}
for i,n in ipairs({"Rear grip","Greaves","Cuirass and helm","Front grip"}) do layers[i].name=n end
local sheet=Image(640,288)
local F=math.floor
local function round(v) return F(v+.5) end
local pal={}
for h in ("393237 4a4045 605359 75666b 89797c a09292 b7a9a6 ead2a6 fff3d5 007f89 00bbc2 00f5f3 94ffff b77b47 efb461 ffdb88"):gmatch("%w+") do pal[#pal+1]=app.pixelColor.rgba(tonumber(h:sub(1,2),16),tonumber(h:sub(3,4),16),tonumber(h:sub(5),16),255) end
local im
local function dot(x,y,c) im:drawPixel(round(x),round(y),pal[c] or c) end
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
local function oval(x,y,w,h,c)
for j=-h,h do local r=F(w*math.sqrt(1-j*j/(h*h)))
for i=-r,r do dot(x+i,y+j,c) end end end
local function plate(x,y,w,h)
oval(x,y,w,h,1)
oval(x,y-1,w-1,h-1,2)
oval(x,y-3,w-2,h-3,3)
oval(x,y-5,w-4,h-5,4)
shape(5,x,y,-w+5,-5,-4,-h+2,4,-h+2,w-5,-5,3,-8,-5,-8)
shape(6,x,y,-6,-h+4,0,-h+1,6,-h+3,1,-h+5)
shape(3,x,y,-w+2,-1,-4,-5,5,-5,w-2,-1,w-2,2,3,-2,-5,-2,-w+2,2)
end
local pc=app.pixelColor
for k,name in ipairs({"S","SE","E","NE","N","NW","W","SW"}) do
if k>1 then s:newEmptyFrame() end
s:newTag(k,k).name=name
local function begin(n)
if not layers[n]:cel(k) then s:newCel(layers[n],k,Image(160,144)) end
im=layers[n]:cel(k).image end
local a=math.pi*(k-1)/4
local c,d=math.cos(a),math.sin(a)
local side=math.abs(d)>.99
local back=c<-.1
local x=80-round(d*7)
local function leg(q)
local foot=x+q*(side and 17 or round(28*math.abs(c)+6*math.abs(d)))
local y=126-(q*d*c>0 and 6 or 0)-(side and q==1 and 5 or 0)
local nx=foot-q*5+round(d*6)
armor(x+q*9,83,nx,y-22,12,11)
armor(nx,y-22,foot,y-3,10,8)
if not back then knee(nx,y-22) else plate(nx,y-21,11,10) end
local sign=d<-.1 and -1 or d>.1 and 1 or q
local w=back and 10 or 15
shape(1,foot,y,-10,6,-8,-7,8,-7,10,6)
for j=-6,6 do
local endx=math.min(w,j+12)
for i=-9,endx do
local col=j>4 and 1 or j>2 and 3 or i< -4 and 2 or i>6 and 5 or 4
if j==1 and i>1 then col=6 end
dot(foot+sign*i,y+j,col)
end end end
begin(2)
leg(1) leg(-1)
begin(3)
local w=side and 20 or 26
plate(x,66,w,25)
local hx=x+round(d*7)
local tx=x+round(d*(back and -11 or 13))
local tw=side and 7 or back and 21 or 14
for j=0,39 do
local m=tx-round(d*j*.23)
local r=tw+F(j/9)
for i=-r,r do
local u=i/r
local col=u<-.82 and 10 or u<-.45 and 11 or u>.75 and 11 or 12
if back and math.abs(u)<.21 then col=11 end
if math.abs(i)==r-3 or math.abs(i)==r-4 or (j==33 or j==34) and math.abs(i)<r-3 then col=15 end
if not back and not side and math.abs(math.abs(i)+math.abs(j-15)*.65-7)<1.8 then col=15 end
if j<38-3*u*u then dot(m+i,81+j,col) end
end end
if not back then
shape(11,tx,65,-tw,-11,tw,-11,tw-2,16,-tw+1,16)
shape(12,tx,65,-tw+3,-10,tw-3,-10,tw-5,16,-tw+3,16)
else
shape(2,x,65,-19,-4,0,3,19,-4,16,4,0,11,-17,4)
shape(4,x,65,-17,-6,0,0,17,-6,15,-1,0,6,-16,-1)
end
shape(2,x,80,-w,0,w,0,w-2,6,-w+2,6)
shape(3,x,80,-w+1,0,w-1,0,w-2,3,-w+2,3)
local function helmet()
oval(hx,49,15,14,2)
for j=-10,10 do for i=-12,12 do
local col=i< -9 and 2 or i< -4 and 3 or i>9 and 3 or i>3 and 5 or 4
if j>7 or j== -6 then col=3 end
if not back and math.abs(i-round(d*9))<10 and j>=-2 and j<=0 then col=pc.rgba(22,19,24,255) end
if not back and math.abs(i-round(d*9))<=1 and j>=0 and j<7 then col=2 end
dot(hx+i,46+j,col)
end end
oval(hx,36,12,4,3) oval(hx,35,10,3,5) oval(hx-1,35,7,2,4)
if back then shape(2,hx,46,-12,2,12,2,11,5,-11,5) end
end
local bx=x+round(d*(side and 45 or 21))
local mx=bx-round(50*c)+round(d*math.abs(c)*(c>0 and -15 or 19))
local my=40+round(d*6)
local ex2=bx+round(44*c)
local ey2=106-round(d*6)
local function grip(q)
local t=q<0 and .34 or .75
return round(mx+(ex2-mx)*t),round(my+(ey2-my)*t)
end
local function arm(q)
local ax=x+round(q*27*c-d*5)
local ay=57-round(q*d*6)
local gx,gy=grip(q)
local ex=ax+round(q*10*c+d*(side and 19 or 7))
local ey=ay+21
armor(ax,ay,ex,ey,11,10)
armor(ex,ey,gx,gy,10,8)
plate(ax,ay,17,15)
end
local function hammer()
local ex,ey=ex2,ey2
for j=0,120 do
local px=mx+(ex-mx)*j/120
local py=my+(ey-my)*j/120
oval(px,py,4,4,1) oval(px,py-1,3,3,2) oval(px,py-2,2,2,j>108 and 15 or 14)
end
for v=0,59 do for u=0,47 do
local color=src:getPixel(u,v)
if pc.rgbaA(color)>150 and u+v*.49<55 and u+v*.49>16 then dot(mx+(u-24)*(c<0 and -1 or 1),my+v-30,color) end
end end
for q=-1,1,2 do
local gx,gy=grip(q)
plate(gx,gy,9,9)
for j=-1,1 do shape(2,gx+j*4,gy,-2,-2,2,2,2,5,-2,1) end end
end
if back then
begin(1) hammer()
begin(3) arm(1) arm(-1) helmet()
else
begin(3) arm(1) arm(-1) helmet()
begin(4) hammer()
end
local f=Image(160,144)
f:drawSprite(s,k)
for it in f:pixels() do
if pc.rgbaA(it())>0 then assert(it.x>0 and it.x<159 and it.y>0 and it.y<143) end end
sheet:drawImage(f,Point((k-1)%4*160,F((k-1)/4)*144))
end
local path="C:/Projects/agent-archive-reports/reports/projects/camp-guardian/assets/hammer-ase-eight"
sheet:saveAs(path..".png")
s:saveAs(path..".aseprite")

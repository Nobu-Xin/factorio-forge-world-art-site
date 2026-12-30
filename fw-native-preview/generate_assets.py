from PIL import Image, ImageDraw, ImageFilter
from pathlib import Path
import math
root=Path(__file__).resolve().parent; ent=root/'graphics/entity'; icons=root/'graphics/icons'; ent.mkdir(parents=True,exist_ok=True); icons.mkdir(parents=True,exist_ok=True)
W,H=312,278; S=2
iron=(29,28,27,255); dark=(15,15,15,255); steel=(70,74,73,255); steel2=(102,104,96,255); red=(103,25,25,255); red2=(146,43,34,255); brass=(164,117,52,255); gold=(213,166,78,255); white=(194,188,170,255); orange=(228,103,42,255); black=(7,7,7,255)
def pts(a): return [(int(x*S),int(y*S)) for x,y in a]
def main():
 im=Image.new('RGBA',(W*S,H*S),(0,0,0,0)); d=ImageDraw.Draw(im)
 # floor footprint and rear mass
 d.polygon(pts([(22,215),(58,198),(246,198),(290,218),(277,242),(39,242)]),fill=dark,outline=black,width=5*S)
 d.polygon(pts([(48,204),(61,91),(91,57),(218,57),(253,91),(268,204)]),fill=iron,outline=black,width=6*S)
 # top plane, Factorio-like readable roof
 d.polygon(pts([(61,91),(92,40),(215,40),(253,91),(218,112),(91,112)]),fill=steel2,outline=black,width=5*S)
 d.line(pts([(72,88),(99,51),(208,51),(241,88)]),fill=brass,width=4*S)
 d.polygon(pts([(105,55),(126,28),(187,28),(208,55)]),fill=dark,outline=black,width=4*S)
 d.rectangle((126*S,25*S,187*S,40*S),fill=red,outline=brass,width=2*S)
 # top machinery and vents
 for x,h in ((112,42),(149,26),(186,42)):
  d.rectangle((x*S,(h-7)*S,(x+12)*S,61*S),fill=dark,outline=brass,width=2*S)
  d.rectangle(((x+3)*S,(h-4)*S,(x+9)*S,57*S),fill=steel2)
 # side faces and red armor
 d.polygon(pts([(61,91),(91,112),(91,211),(50,202)]),fill=(45,47,46,255),outline=black,width=4*S)
 d.polygon(pts([(218,112),(253,91),(268,202),(218,211)]),fill=(38,40,40,255),outline=black,width=4*S)
 d.polygon(pts([(65,102),(88,116),(88,198),(57,194)]),fill=red,outline=dark,width=3*S)
 d.polygon(pts([(221,116),(246,102),(257,194),(222,198)]),fill=red,outline=dark,width=3*S)
 # front wall and central shrine
 d.polygon(pts([(91,108),(218,108),(218,213),(91,213)]),fill=steel,outline=black,width=5*S)
 d.line(pts([(98,113),(98,207)]),fill=brass,width=3*S); d.line(pts([(211,113),(211,207)]),fill=brass,width=3*S)
 d.polygon(pts([(112,213),(112,135),(124,113),(188,113),(200,135),(200,213)]),fill=dark,outline=brass,width=4*S)
 d.polygon(pts([(128,211),(128,140),(139,123),(173,123),(184,140),(184,211)]),fill=red,outline=black,width=3*S)
 d.rectangle((145*S,150*S,167*S,210*S),fill=red2,outline=gold,width=2*S)
 # brass cog emblem
 cx,cy,rr=156*S,132*S,15*S; p=[]
 for i in range(16):
  a=-math.pi/2+i*math.pi/8; r=rr+(4*S if i%2==0 else 0); p.append((int(cx+math.cos(a)*r),int(cy+math.sin(a)*r)))
 d.polygon(p,fill=gold,outline=black,width=2*S); d.ellipse((147*S,123*S,165*S,141*S),fill=dark,outline=brass,width=2*S)
 d.rectangle((146*S,181*S,168*S,198*S),fill=orange,outline=black,width=2*S)
 # side pipes angle toward interfaces
 for side in (-1,1):
  x=72 if side<0 else 240
  d.line(pts([(x,69),(x+side*8,205)]),fill=brass,width=5*S)
  d.line(pts([(x+side*9,74),(x+side*17,198)]),fill=steel2,width=4*S)
  for y in (95,150,194):
   d.ellipse((int((x+side*8-6)*S),int((y-4)*S),int((x+side*8+6)*S),int((y+4)*S)),fill=gold,outline=dark,width=2*S)
 # interfaces and red status lamps
 for x in (82,230):
  d.rectangle((int((x-7)*S),196*S,int((x+7)*S),213*S),fill=dark,outline=gold,width=2*S)
  d.ellipse((int((x-4)*S),int(199*S),int((x+4)*S),int(207*S)),fill=red2,outline=black,width=1*S)
 # floor rails
 d.line(pts([(36,221),(276,221)]),fill=gold,width=3*S); d.line(pts([(48,233),(266,233)]),fill=steel2,width=2*S)
 return im.resize((W,H),Image.Resampling.LANCZOS)
def shadow():
 im=Image.new('RGBA',(W*S,H*S),(0,0,0,0)); d=ImageDraw.Draw(im)
 d.polygon(pts([(34,208),(78,190),(254,203),(292,224),(273,250),(52,245)]),fill=(0,0,0,145))
 d.ellipse((50*S,219*S,288*S,256*S),fill=(0,0,0,85)); return im.filter(ImageFilter.GaussianBlur(2*S)).resize((W,H),Image.Resampling.LANCZOS)
def icon(m):
 im=Image.new('RGBA',(256,256),(0,0,0,0)); d=ImageDraw.Draw(im); d.rounded_rectangle((9,9,247,247),radius=28,fill=iron,outline=gold,width=7); d.rounded_rectangle((20,20,236,236),radius=20,fill=steel,outline=black,width=4); im.alpha_composite(m.resize((214,190),Image.Resampling.LANCZOS),(21,39)); d.line((35,222,221,222),fill=gold,width=5); return im.resize((64,64),Image.Resampling.LANCZOS)
m=main(); s=shadow(); m.save(ent/'warhammer-barracks.png'); s.save(ent/'warhammer-barracks-shadow.png'); icon(m).save(icons/'warhammer-barracks.png'); print('generated v0.2',m.size,s.size,(64,64))

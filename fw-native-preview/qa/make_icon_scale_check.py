from PIL import Image, ImageDraw, ImageFont
from pathlib import Path
root=Path(__file__).resolve().parent.parent
src=Image.open(root/'graphics/icons/warhammer-barracks.png').convert('RGBA')
canvas=Image.new('RGBA',(420,170),(24,27,28,255)); d=ImageDraw.Draw(canvas)
for x,size,label in [(24,64,'64 px'),(150,32,'32 px'),(250,16,'16 px')]:
  im=src.resize((size,size),Image.Resampling.LANCZOS)
  y=48+(64-size)//2
  canvas.alpha_composite(im,(x,y))
  d.text((x,125),label,fill=(220,210,185,255))
canvas.convert('RGB').save(root/'qa/icon-scale-check.png')
print('wrote',root/'qa/icon-scale-check.png')


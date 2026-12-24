# Builds assets/frontmatter/contents-landscape-paper.jpg from cover-panorama-v2.jpg (run from the repository root).
import numpy as np
from PIL import Image,ImageFilter
im=Image.open('assets/cover/cover-panorama-v2.jpg').convert('RGB');a=np.asarray(im).astype(float);H=a.shape[0]
b=np.asarray(im.filter(ImageFilter.GaussianBlur(5))).astype(float);s=np.asarray(im.filter(ImageFilter.GaussianBlur(1.5))).astype(float)
sky=((b.min(2)>205)&((b.max(2)-b.min(2))<30))|((s.min(2)>196)&((s.max(2)-s.min(2))<42));sky[int(H*.74):]=False
m=Image.fromarray((sky*255).astype('uint8')).filter(ImageFilter.MedianFilter(5)).filter(ImageFilter.MaxFilter(9)).filter(ImageFilter.GaussianBlur(1.6))
M=np.asarray(m).astype(float)[...,None]/255
o=Image.fromarray((a*(1-M)+np.array([251,251,250.])*M).clip(0,255).astype('uint8')).crop((0,720,4320,2660))
o=o.resize((2600,int(2600*1940/4320)),Image.LANCZOS);o.save('assets/frontmatter/contents-landscape-paper.jpg',quality=93);print(o.size)

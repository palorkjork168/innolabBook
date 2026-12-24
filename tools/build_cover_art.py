"""Builds the night cover artwork from the original panorama. Run from the repository root."""
import numpy as np
from PIL import Image,ImageFilter
im=Image.open('assets/cover/cover-panorama-v2.jpg').convert('RGB')
a=np.asarray(im).astype(float)
H,W,_=a.shape
b=np.asarray(im.filter(ImageFilter.GaussianBlur(5))).astype(float)
s=np.asarray(im.filter(ImageFilter.GaussianBlur(1.5))).astype(float)
sky=((b.min(2)>205)&((b.max(2)-b.min(2))<30))|((s.min(2)>196)&((s.max(2)-s.min(2))<42))
sky[int(H*.74):]=False
m=Image.fromarray((sky*255).astype('uint8')).filter(ImageFilter.MedianFilter(5)).filter(ImageFilter.MaxFilter(9)).filter(ImageFilter.GaussianBlur(1.6))
print(W,H,sky.mean())
M=np.asarray(m).astype(float)/255
# land layer with transparent sky: usable over any background
def save(rgb,name):
    Image.fromarray(np.dstack([np.clip(rgb,0,255),(1-M)*255]).astype('uint8'),'RGBA').save(name,optimize=True)
g=a.mean(2,keepdims=True)
t=np.clip((g-45)/140,0,1)
dark=np.array([4,26,34.]);mid=np.array([44,122,136.]);gold=np.array([196,160,84.])
night=dark+(mid-dark)*t
warm=np.clip((a[...,0:1]-a[...,2:3])/70,0,1)   # fields keep a gold tone
night=night*(1-.55*warm)+(gold*(.25+.6*t))*.55*warm
yy,xx=np.mgrid[0:H,0:W]/10.0   # mm within the artwork; the page sits 12 mm lower
py=yy+12
smooth=lambda v,a,b:(lambda q:q*q*(3-2*q))(np.clip((v-a)/(b-a),0,1))
# palms fade out behind the back-cover text only
M=1-(1-M)*np.where(xx<205,smooth(py,146,174),1)
# foreground darkens for the front-cover text and stays open around the elephant
k=(smooth(py,212,268)*(.30+.60*smooth(xx,170,250)))[...,None]
night=night*(1-k)+np.array([10,43,53.])*k
save(night,'assets/cover/cover-panorama-night.png')

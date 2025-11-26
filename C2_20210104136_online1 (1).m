clc;
clear;
img = imread('turkey.jpg');


R=img(:,:,1);G=img(:,:,2);B=img(:,:,3);

thr=220;
fg=R>thr & G>=0 & B>=0;

out=zeros(size(img),'uint8');

bg=~fg;

out(:,:,1)=uint8(bg)*255;
out(:,:,2)=uint8(bg)*0;
out(:,:,3)=uint8(bg)*255;
figure;
imshow(out);

clc; clear; close all;
img = imread('Girl 2.jpg');
gray = rgb2gray(img);   
modified = gray;
for r=1:size(gray,1)
    for c=1:size(gray,2)
        pixel=double(gray(r,c));
        if pixel >=90
            val=pixel*1.8;
        else 
            val=pixel*0.3;
        end
        if val>255
            val=255;
        elseif val<0
            val=0;
        end 
        modified(r,c)=uint8(val);
    end
end

figure;
subplot(1,2,1);
imshow(gray);
subplot(1,2,2);
imshow(modified);


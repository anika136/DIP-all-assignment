I=imread('Pokemon.jpg');
I=rgb2gray(I);
figure();
imshow(I);
I_trans=imcomplement(I);
figure();
imshow(I_trans);

figure();
imhist(I);

figure();
imhist(I_trans);

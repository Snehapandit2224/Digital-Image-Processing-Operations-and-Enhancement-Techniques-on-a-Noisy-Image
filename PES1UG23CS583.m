% Replace '<SRN>' with your actual SRN
SRN = 'PES1UG23CS583';
img = imread('Image_L73.jpeg');

% Task 1: Resize
task1 = imresize(img, 0.5);
imwrite(task1, sprintf('%s_task_1.jpg', SRN));

% Task 2: 128 gray levels
gray_img = im2gray(task1);
task2 = uint8(floor(double(gray_img) / 2));
imwrite(task2, sprintf('%s_task_2.jpg', SRN));

% Task 3: Crop (manual or fixed)
figure, imshow(task2), title('Select crop area');
task3 = imcrop;
imwrite(task3, sprintf('%s_task_3.jpg', SRN));
close;

% Task 4: Add constant
task4 = uint8(min(double(task3) + 70, 255));
imwrite(task4, sprintf('%s_task_4.jpg', SRN));

% Task 5: Intensity adjustment (invert)
task5 = imcomplement(task4);
imwrite(task5, sprintf('%s_task_5.jpg', SRN));

% Task 6: Gamma correction
task6 = imadjust(task4, [], [], 1.75);
imwrite(task6, sprintf('%s_task_6.jpg', SRN));

% Task 7: Logarithmic transformation
task7 = uint8(255 * log(1 + double(task4)) / log(256));
imwrite(task7, sprintf('%s_task_7.jpg', SRN));

% Task 8: Gray-level slicing (binary)
task8 = uint8((task4 >= 100 & task4 <= 150) * 255);
imwrite(task8, sprintf('%s_task_8.jpg', SRN));

% Task 9: Enhancement
task9 = imadjust(task4);
imwrite(task9, sprintf('%s_task_9.jpg', SRN));

% Task 10: 3x3 box filter
h = fspecial('average', [3 3]);
task10 = imfilter(task4, h);
imwrite(task10, sprintf('%s_task_10.jpg', SRN));

% Task 11: Gaussian filter (σ=1)
g_filter = fspecial('gaussian', [3 3], 1);
task11 = imfilter(task4, g_filter, 'same');
imwrite(task11, sprintf('%s_task_11.jpg', SRN));

% Task 12: Median filter (3x3)
task12 = medfilt2(task4, [3 3]);
imwrite(task12, sprintf('%s_task_12.jpg', SRN));

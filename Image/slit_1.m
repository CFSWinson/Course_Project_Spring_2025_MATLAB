% 图像拼接脚本 - 将第一张图的左边与第二张图的右边拼接在一起

% 读取两张图片
img1 = imread('6.jpg');
img2 = imread('8.jpg');

% 显示原始图片
figure;
subplot(2,2,1);
imshow(img1);
title('原始图片1');

subplot(2,2,2);
imshow(img2);
title('原始图片2');

% 获取图片尺寸
[h1, w1, ~] = size(img1);
[h2, w2, ~] = size(img2);

% 确定目标尺寸（以较大的高度和宽度为基准）
target_height = max(h1, h2);
target_width = max(w1, w2);

% 调整两张图片为相同尺寸
resized_img1 = imresize(img1, [target_height, target_width]);
resized_img2 = imresize(img2, [target_height, target_width]);

% 显示调整后的图片
subplot(2,2,3);
imshow(resized_img1);
title('调整尺寸后的图片1');

subplot(2,2,4);
imshow(resized_img2);
title('调整尺寸后的图片2');

% 确定拼接位置（默认为宽度的一半）
split_position = floor(target_width /2);

% 创建拼接后的图像
stitched_img = cat(2, resized_img1(:, 1:split_position, :), resized_img2(:, split_position+1:end, :));

% 显示拼接结果
figure;
imshow(stitched_img);
title('拼接后的图像');

% 保存结果
imwrite(stitched_img, 'stitched_image.jpg');
fprintf('拼接完成，结果已保存为 stitched_image.jpg\n');    
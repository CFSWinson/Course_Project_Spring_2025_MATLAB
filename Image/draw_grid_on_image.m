
% 读取图像
img = imread('3.jpg'); % 请替换为实际图像路径

% 显示原始图像
figure;
subplot(1,2,1);
imshow(img);
title('原始图像');

% 获取图像尺寸
[rows, cols, ~] = size(img);

% 定义网格大小（m行，n列）
m = 5; % 行数
n = 5; % 列数

% 计算网格间隔
row_step = rows / m;
col_step = cols / n;

% 创建带有网格的图像副本
img_with_grid = img;

% 绘制水平网格线
for i = 1:m-1
    row_pos = round(i * row_step);
    img_with_grid(row_pos:row_pos+1, :, 1) = 255; % 红色通道
    img_with_grid(row_pos:row_pos+1, :, 2) = 0;   % 绿色通道
    img_with_grid(row_pos:row_pos+1, :, 3) = 0;   % 蓝色通道
end

% 绘制垂直网格线
for j = 1:n-1
    col_pos = round(j * col_step);
    img_with_grid(:, col_pos:col_pos+1, 1) = 255; % 红色通道
    img_with_grid(:, col_pos:col_pos+1, 2) = 0;   % 绿色通道
    img_with_grid(:, col_pos:col_pos+1, 3) = 0;   % 蓝色通道
end

% 显示带有网格的图像
subplot(1,2,2);
imshow(img_with_grid);
title(sprintf('带有 %dx%d 网格的图像', m, n));

% 保存带有网格的图像
imwrite(img_with_grid, 'image_with_grid.jpg');
fprintf('已保存带有网格的图像为 image_with_grid.jpg\n');    
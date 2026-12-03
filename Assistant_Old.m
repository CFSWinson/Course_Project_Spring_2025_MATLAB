clc;
clear;

%多级菜单、数值/矩阵计算、游戏、画图、图像处理、词频分析，根据板块给分
disp('你好，我是对外经济贸易大学的人工智能助手。');
disp('请输入数字来选择你需要的功能板块。'); %需要改动表达
disp('0: 校内网站');
disp('1: 数值计算');
disp('2: 游戏');
disp('3: 画图');
disp('4: 图像处理');
disp('5: 地图');
disp('9: 退出系统');

while true
    com = input('请输入数字选择功能: ');

    switch com
        case 0
            Websites();
            
        case 1
            Calculations();
            
        case 2
            Games();
            
        case 3
            Plots();
            
        case 5
            loc = inputdlg('请输入你想搜寻的地址');
            if ~isempty(loc)
                output = showMap(loc{1});
            else
                output = '请检查后再试';
            end
            
        case 9
            disp('再见，欢迎下次使用。');
            break
            
        otherwise
            disp('抱歉，我不理解你的意思。');
    end
end


classdef AssistantUI_exported < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure          matlab.ui.Figure
        PlotTypeDropDown  matlab.ui.control.DropDown
        Image             matlab.ui.control.Image
        TFIDFDropDown     matlab.ui.control.DropDown
        TFIDFButton       matlab.ui.control.Button
        ImageButton       matlab.ui.control.Button
        PlotButton        matlab.ui.control.Button
        OutputArea        matlab.ui.control.TextArea
        GameButton        matlab.ui.control.Button
        CalcButton        matlab.ui.control.Button
        WebsiteButton     matlab.ui.control.Button
        UIAxes            matlab.ui.control.UIAxes
    end

    
    properties (Access = public)
        ImageAppHandle
    end
    

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: GameButton
        function GameButtonPushed(app, event)

            choice = inputdlg('请输入你想玩的游戏编号：1.猜数字；2.圣诞树；3.魔法药水；4.乘法表问答；5.词语接龙');
        
            if isempty(choice)
                app.OutputArea.Value = "⚠️ 未输入游戏编号。";
                return;
            end
        
            levelStr = strtrim(choice{1});  % 去除多余空格
            level = str2double(levelStr);
        
            if isnan(level)
                app.OutputArea.Value = "⚠️ 输入不是有效的数字，请重新输入！";
                return;
            end
        
            output = Games(level);  % 调用你写的 Games(level)
            app.OutputArea.Value = output;  % 显示在文本框
        end

        % Button pushed function: TFIDFButton
        function TFIDFButtonPushed(app, event)
            % 获取选择的模式
            mode = app.TFIDFDropDown.Value;
            defaultFolder = fullfile(pwd, 'Word_Data');  % 当前目录下的 data 文件夹

             % 选择目标文本文件
            [file, path] = uigetfile('*.txt', '请选择要分析的文本文件', defaultFolder);
            if isequal(file, 0)
                app.OutputArea.Value = {'❌ 未选择文件'};
                return;
            end
            targetFile = fullfile(path, file);
        
            % 执行词频分析
            try
                result = WordAnalysis(mode, targetFile);
                if isstring(result) || ischar(result)
                    app.OutputArea.Value = splitlines(string(result));  % 多行显示
                else
                    app.OutputArea.Value = {'✅ 分析完成，但未返回文本结果'};
                end
            catch ME
                app.OutputArea.Value = {['❌ 分析错误：' ME.message]};
            end

        

        end

        % Button pushed function: WebsiteButton
        function WebsiteButtonPushed(app, event)
            % 网站选项
            websites = {'官网', '教务处', '暑期学校', '选课网站', 'i惠园', '成长惠园'};
            urls = {
                'https://www.uibe.edu.cn', ...
                'https://jwc.uibe.edu.cn', ...
                'https://iss.uibe.edu.cn', ...
                'https://zhjw.uibe.edu.cn', ...
                'https://cas.uibe.edu.cn', ...
                'https://ea.uibe.edu.cn'
                };

            % 弹出选择对话框
            [selectionIdx, ok] = listdlg( ...
                'PromptString', '请选择要访问的网站：', ...
                'SelectionMode', 'single', ...
                'ListString', websites, ...
                'ListSize', [200, 150], ...
                'Name', '访问校内网站', ...
                'OKString', '打开', ...
                'CancelString', '取消' ...
                );

            % 用户取消
            if ~ok || isempty(selectionIdx)
                return;
            end

            % 打开选择的网站
            selectedURL = urls{selectionIdx};
            web(selectedURL, '-browser');  % 使用默认浏览器打开
        end

        % Button pushed function: ImageButton
        function ImageButtonPushed(app, event)
        % 创建图像处理子窗口实例
            imageApp = ImageProcessingUI();
            
            % 可选：将句柄存为主界面 App 的属性以便后续操作（比如关闭时一并关闭）
            app.ImageAppHandle = imageApp;
        end

        % Button pushed function: CalcButton
        function CalcButtonPushed(app, event)
                    % 输入第一个矩阵/数值
            inputA = inputdlg('请输入第一个数值或矩阵（例如：[1 2; 3 4]）:', ...
                              '输入A', [1 50]);
        
            if isempty(inputA)
                return; % 用户取消
            end
        
            % 输入第二个矩阵/数值
            inputB = inputdlg('请输入第二个数值或矩阵（例如：[5 6; 7 8]）:', ...
                              '输入B', [1 50]);
        
            if isempty(inputB)
                return;
            end
        
            % 选择运算类型
            ops = {'加法（A + B）', '减法（A - B）', '乘法（A * B）', '除法（A / B）'};
            [selection, ok] = listdlg('PromptString', '选择运算类型：', ...
                                      'SelectionMode', 'single', ...
                                      'ListString', ops);
            if ~ok
                return;
            end
        
            % 解析输入为矩阵
            try
                A = eval(inputA{1});
                B = eval(inputB{1});
            catch
                uialert(app.UIFigure, '输入格式不正确，请输入合法的数值或矩阵。', '错误');
                return;
            end
        
            try
                switch selection
                    case 1  % 加法
                        result = A + B;
                    case 2  % 减法
                        result = A - B;
                    case 3  % 乘法
                        result = A * B;
                    case 4
                        result = A / B;
                end
        
                % 显示结果到 AssistantUI
                app.OutputArea.Value = ['计算结果为：', newline, mat2str(result)];
        
            catch ME
                uialert(app.UIFigure, ['计算错误：', ME.message], '错误');
            end
        end

        % Button pushed function: PlotButton
        function PlotButtonPushed(app, event)
            plotType = app.PlotTypeDropDown.Value;
            cla(app.UIAxes); % 清空图像
            rng('shuffle');  % 保证每次随机不同
            
            x = linspace(0, 10, 100);
            y = randn(1, 100);  % 高斯分布
        
            switch plotType
                case 'Line Plot'
                    plot(app.UIAxes, x, y);
                    title(app.UIAxes, '线图');
                case 'Scatter Plot'
                    scatter(app.UIAxes, x, y);
                    title(app.UIAxes, '散点图');
                case 'Bar Chart'
                    bar(app.UIAxes, y(1:10));
                    title(app.UIAxes, '柱状图');
                case 'Histogram'
                    histogram(app.UIAxes, y, 20);
                    title(app.UIAxes, '直方图');
                case 'Area Plot'
                    area(app.UIAxes, x, y);
                    title(app.UIAxes, '面积图');
                case 'Box Plot'
                    boxplot(app.UIAxes, y);
                    title(app.UIAxes, '箱线图');
                otherwise
                    uialert(app.UIFigure, '未知绘图类型', '错误');
                    return;
            end
        
            app.OutputArea.Value = sprintf("成功生成 %s。", plotType);
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Get the file path for locating images
            pathToMLAPP = fileparts(mfilename('fullpath'));

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 100 800 600];
            app.UIFigure.Name = 'MATLAB App';

            % Create UIAxes
            app.UIAxes = uiaxes(app.UIFigure);
            title(app.UIAxes, 'Title')
            xlabel(app.UIAxes, 'X')
            ylabel(app.UIAxes, 'Y')
            zlabel(app.UIAxes, 'Z')
            app.UIAxes.Position = [112 257 376 326];

            % Create WebsiteButton
            app.WebsiteButton = uibutton(app.UIFigure, 'push');
            app.WebsiteButton.ButtonPushedFcn = createCallbackFcn(app, @WebsiteButtonPushed, true);
            app.WebsiteButton.FontSize = 18;
            app.WebsiteButton.Position = [11 529 100 30];
            app.WebsiteButton.Text = '校内网站';

            % Create CalcButton
            app.CalcButton = uibutton(app.UIFigure, 'push');
            app.CalcButton.ButtonPushedFcn = createCallbackFcn(app, @CalcButtonPushed, true);
            app.CalcButton.FontSize = 18;
            app.CalcButton.Position = [11 500 100 30];
            app.CalcButton.Text = '数值计算';

            % Create GameButton
            app.GameButton = uibutton(app.UIFigure, 'push');
            app.GameButton.ButtonPushedFcn = createCallbackFcn(app, @GameButtonPushed, true);
            app.GameButton.FontSize = 18;
            app.GameButton.Position = [11 471 100 30];
            app.GameButton.Text = '游戏';

            % Create OutputArea
            app.OutputArea = uitextarea(app.UIFigure);
            app.OutputArea.Editable = 'off';
            app.OutputArea.FontSize = 14;
            app.OutputArea.Position = [495 260 284 320];
            app.OutputArea.Value = {'选择功能后，输出的信息将会在此显示。'};

            % Create PlotButton
            app.PlotButton = uibutton(app.UIFigure, 'push');
            app.PlotButton.ButtonPushedFcn = createCallbackFcn(app, @PlotButtonPushed, true);
            app.PlotButton.FontSize = 18;
            app.PlotButton.Position = [12 416 100 30];
            app.PlotButton.Text = '画图';

            % Create ImageButton
            app.ImageButton = uibutton(app.UIFigure, 'push');
            app.ImageButton.ButtonPushedFcn = createCallbackFcn(app, @ImageButtonPushed, true);
            app.ImageButton.FontSize = 18;
            app.ImageButton.Position = [12 286 100 30];
            app.ImageButton.Text = '图像处理';

            % Create TFIDFButton
            app.TFIDFButton = uibutton(app.UIFigure, 'push');
            app.TFIDFButton.ButtonPushedFcn = createCallbackFcn(app, @TFIDFButtonPushed, true);
            app.TFIDFButton.FontSize = 18;
            app.TFIDFButton.Position = [12 352 100 30];
            app.TFIDFButton.Text = '词频分析';

            % Create TFIDFDropDown
            app.TFIDFDropDown = uidropdown(app.UIFigure);
            app.TFIDFDropDown.Items = {'1: 总统 VS 全部数据', '2: 歌手 VS 全部数据', '3: 总统 VS 全部总统', '4: 歌手 VS 全部歌手', '5: 总统 VS 歌手'};
            app.TFIDFDropDown.ItemsData = [1 2 3 4 5];
            app.TFIDFDropDown.FontSize = 14;
            app.TFIDFDropDown.Position = [12 331 100 22];
            app.TFIDFDropDown.Value = 1;

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.Position = [2 1 598 257];
            app.Image.ImageSource = fullfile(pathToMLAPP, 'Requirement.jpg');

            % Create PlotTypeDropDown
            app.PlotTypeDropDown = uidropdown(app.UIFigure);
            app.PlotTypeDropDown.Items = {'线图', '散点图', '柱状图', '直方图', '面积图', '箱线图'};
            app.PlotTypeDropDown.ItemsData = {'Line Plot', 'Scatter Plot', 'Bar Chart', 'Histogram', 'Area Plot', 'Box Plot'};
            app.PlotTypeDropDown.FontSize = 14;
            app.PlotTypeDropDown.Position = [12 395 100 22];
            app.PlotTypeDropDown.Value = 'Line Plot';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = AssistantUI_exported

            runningApp = getRunningApp(app);

            % Check for running singleton app
            if isempty(runningApp)

                % Create UIFigure and components
                createComponents(app)

                % Register the app with App Designer
                registerApp(app, app.UIFigure)
            else

                % Focus the running singleton app
                figure(runningApp.UIFigure)

                app = runningApp;
            end

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end
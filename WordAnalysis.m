function result = WordAnalysis(mode, targetFile)
    % WordAnalysis - 对比文本与某类数据之间的词频差异（TF-IDF）
    % 参数：
    %   mode - 对比模式（1~5）
    %   targetFile - 指定目标文本文件（如某总统/某歌手）

    % 路径设定
    basePath = 'Word_Data';
    singerDir = fullfile(basePath, 'Singers');
    presidentDir = fullfile(basePath, 'Presidents');

    % 判断路径和模式
    switch mode
        case 1  % 某总统 VS 全部数据（全部文件夹）
            txtA = extractText(targetFile);
            txtB = readAllTextFromFolders({singerDir, presidentDir});

        case 2  % 某歌手 VS 全部数据
            txtA = extractText(targetFile);
            txtB = readAllTextFromFolders({singerDir, presidentDir});

        case 3  % 某总统 VS 全部总统
            txtA = extractText(targetFile);
            txtB = readAllTextFromFolders({presidentDir}, targetFile);

        case 4  % 某歌手 VS 全部歌手
            txtA = extractText(targetFile);
            txtB = readAllTextFromFolders({singerDir}, targetFile);

        case 5  % 某总统 VS 全部歌手
            txtA = extractText(targetFile);
            txtB = readAllTextFromFolders({singerDir});

        otherwise
            result = "❌ 无效的对比模式";
            return;
    end

    result = compareTFIDF(txtA, txtB);
end

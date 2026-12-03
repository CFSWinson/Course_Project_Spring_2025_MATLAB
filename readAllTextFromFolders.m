function combinedText = readAllTextFromFolders(folderList, excludeFile)
    combinedText = "";

    for i = 1:numel(folderList)
        files = dir(fullfile(folderList{i}, '*.txt'));

        for j = 1:length(files)
            fullPath = fullfile(files(j).folder, files(j).name);

            % 可选：排除当前选中的文件，避免自我对比
            if nargin == 2 && strcmp(fullPath, excludeFile)
                continue;
            end

            txt = extractText(fullPath);
            combinedText = combinedText + " " + txt;
        end
    end
end

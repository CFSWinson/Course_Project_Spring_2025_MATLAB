function text = extractText(filePath)
    if exist(filePath, 'file')
        fid = fopen(filePath, 'r');
        text = fread(fid, '*char')';
        fclose(fid);
    else
        text = '';
    end
end

function result = compareTFIDF(targetText, backgroundText)
%COMPARETFIDF 计算目标文本相对于背景文本的 TF-IDF 并返回高频词汇 + 显示词云
% 输入：
%   - targetText: 字符串，目标文本内容
%   - backgroundText: 字符串，背景语料库文本内容
% 输出：
%   - result: 字符串，TF-IDF 排名前 20 的词及其分数

    % 文本预处理
    targetWords = preprocessText(targetText);
    backgroundWords = preprocessText(backgroundText);

    % 创建词频表
    targetCounts = countWords(targetWords);
    backgroundCounts = countWords(backgroundWords);

    % 计算 TF
    totalTargetWords = sum(cell2mat(values(targetCounts)));
    TF = containers.Map();
    keysT = keys(targetCounts);
    for i = 1:length(keysT)
        word = keysT{i};
        TF(word) = targetCounts(word) / totalTargetWords;
    end

    % 计算 IDF
    totalCorpusWords = sum(cell2mat(values(backgroundCounts)));
    IDF = containers.Map();
    for i = 1:length(keysT)
        word = keysT{i};
        if isKey(backgroundCounts, word)
            idf_val = log((1 + totalCorpusWords) / (1 + backgroundCounts(word)));
        else
            idf_val = log((1 + totalCorpusWords)); % unseen word
        end
        IDF(word) = idf_val;
    end

    % 计算 TF-IDF
    tfidfValues = containers.Map();
    for i = 1:length(keysT)
        word = keysT{i};
        tfidfValues(word) = TF(word) * IDF(word);
    end

    % 排序并提取前 N 个关键词
    N = 20;
    [sortedVals, sortedIdx] = sort(cell2mat(values(tfidfValues)), 'descend');
    sortedWords = keys(tfidfValues);
    sortedWords = sortedWords(sortedIdx);

    output = strings(min(N, length(sortedVals)), 1);
    topWordsScores = cell(min(N, length(sortedVals)), 2);
    
    for i = 1:min(N, length(sortedVals))
        word = sortedWords{i};
        score = sortedVals(i);
        
        output(i) = sprintf('%-15s: %.4f', word, score);
        topWordsScores{i, 1} = word;
        topWordsScores{i, 2} = score;
    end
    
    result = join(output, newline);
    
    % 显示词云
    figure('Name', 'TF-IDF 词云');
    wordcloud(topWordsScores(:,1), cell2mat(topWordsScores(:,2)));
    title('TF-IDF 词频');
end

%% 辅助函数 - 文本预处理
function words = preprocessText(txt)
    txt = lower(txt);                          % 转小写
    txt = regexprep(txt, '[^a-z\s]', '');      % 移除非字母字符
    words = split(txt);                        % 拆分为单词
    words = words(strlength(words) > 2);       % 去掉短词
end

%% 辅助函数 - 计算词频
function countMap = countWords(wordList)
    countMap = containers.Map('KeyType', 'char', 'ValueType', 'double');
    for i = 1:length(wordList)
        word = wordList{i};
        if isKey(countMap, word)
            countMap(word) = countMap(word) + 1;
        else
            countMap(word) = 1;
        end
    end
end

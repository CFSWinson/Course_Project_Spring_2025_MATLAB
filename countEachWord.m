function counts = countEachWord(wordList, vocab)
    counts = zeros(length(vocab),1);
    for i = 1:length(vocab)
        counts(i) = sum(wordList == vocab(i));
    end
end

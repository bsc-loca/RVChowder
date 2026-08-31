    printf("Branch predictor pattern recognition:\n");

    initializeBranchHistFuncArr();

    uint32_t testSizeCount = sizeof(branchHistoryLengths) / sizeof(int);
        
    for (uint32_t branchCountIdx = 0; branchCountIdx < MAX_BRANCH_COUNT; branchCountIdx++) {
        for (uint32_t testSizeIdx = 0; testSizeIdx < testSizeCount; testSizeIdx++) {
            uint32_t testSize = branchHistoryLengths[testSizeIdx];
            printf("Testing branch count %d history length %d\n", branchCounts[branchCountIdx], testSize);
            float randResult = runBranchHistTest(testSize, branchCountIdx, 1, iterations);
            float predResult = runBranchHistTest(testSize, branchCountIdx, 0, iterations);
            resultsRandom[branchCountIdx][testSizeIdx] = randResult;
            resultsPredictable[branchCountIdx][testSizeIdx] = predResult;
            printf("%d, %d (/100), %d (/100)\n", testSize, 100*((uint32_t)randResult), 100*((uint32_t)predResult));
        }
    }

    printf("Random:\n");
    printResultFloatArr(&resultsRandom[0][0], branchHistoryLengths, testSizeCount, branchCounts, MAX_BRANCH_COUNT);
    printf("\nPredictable:\n");
    printResultFloatArr(&resultsPredictable[0][0], branchHistoryLengths, testSizeCount, branchCounts, MAX_BRANCH_COUNT);


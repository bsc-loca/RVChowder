// this is a partial C file that's appended into generated code

// Read RISC-V cycle counter
static inline uint64_t read_cycles() {
    uint64_t start;
    asm volatile ("rdcycle %0" : "=r"(start));
    return start;
}

// Run a test, return the result in time (ns) per branch
// historyLen: length of random array that the test loops through
// branchCountIdx: index into array of branch counts, max determined by generated header/asm
// random: if 1, randomize test array contents. If 0, fill with zeroes
float runBranchHistTest(uint32_t historyLen, uint32_t branchCountIdx, int random, int max_iterations) {    
    uint32_t branchCount = branchCounts[branchCountIdx];
    uint64_t iterations = max_iterations / branchCount;

    if (iterations == 0) iterations = 1;

    uint64_t(*branchtestFunc)(uint64_t, uint32_t**, uint32_t) __attribute((sysv_abi)) = branchtestFuncArr[branchCountIdx];
    float onesCount = 0.0f;
        

    for (uint32_t i = 0; i < branchCount; i++) {
        testArrPtrs[i] = testData[i];
        for (uint32_t j = 0; j < historyLen; j++) {
            testData[i][j] = random ? (simple_rand() % 2) : 0;
            if (testData[i][j]) onesCount += 1.0f;
        }
    }

    printf("Starting test, approx %ld%% (/100) ones\n", 10000 * ((int) onesCount) / (historyLen * branchCount));


    uint64_t start = read_cycles();
    uint64_t takenBranchCount = branchtestFunc(iterations, testArrPtrs, historyLen);
    uint64_t end = read_cycles();

    float latency = (float)(end - start) / iterations;
    latency /= branchCount;

    printf("History length %u, branch count %u: %ld%% (/100) not taken\n",
        historyLen, branchCount,
        10000 * ((int) takenBranchCount) / (iterations * branchCount));

    return latency;
}

void printCsvHeader(uint32_t* xCounts, uint32_t xLen) {
    printf("x");
    for (uint32_t testSizeIdx = 0; testSizeIdx < xLen; testSizeIdx++) {
        printf(", %d", xCounts[testSizeIdx]);
    }

    printf("\n");
}

void printResultFloatArr(float* arr, uint32_t* xCounts, uint32_t xLen, uint32_t* yCounts, uint32_t yLen) {
    uint32_t testSizeCount = xLen;
    printCsvHeader(xCounts, xLen);
    for (uint32_t branchCountIdx = 0; branchCountIdx < yLen; branchCountIdx++) {
        // row header
        printf("%d", yCounts[branchCountIdx]);
        for (uint32_t testSizeIdx = 0; testSizeIdx < testSizeCount; testSizeIdx++) {
            printf(",%u (/100)", (uint64_t) arr[branchCountIdx * testSizeCount + testSizeIdx]);
        }

        printf("\n");
    }
}


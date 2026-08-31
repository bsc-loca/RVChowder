#pragma GCC optimize ("O0")

#include "util.h"

static uint32_t rand_state = 1;
uint32_t simple_rand() {
    rand_state = rand_state * 1103515245 + 12345;
    return (rand_state >> 16) & 0x7FFF;
}

void FillPatternArr(uint64_t* pattern_arr, uint32_t list_size, uint32_t byte_increment) {
    uint32_t increment = byte_increment / sizeof(uint64_t);
    uint32_t element_count = list_size / increment;
    for (int i = 0; i < element_count; i++) {
        pattern_arr[i * increment] = i * increment;
     }

    int iter = element_count;
    while (iter > 1) {
        iter -= 1;
        int j = iter - 1 == 0 ? 0 : simple_rand() % (iter - 1);
        uint32_t tmp = pattern_arr[iter * increment];
        pattern_arr[iter * increment] = pattern_arr[j * increment];
        pattern_arr[j * increment] = tmp;
    }
}


void preplatencyarr2(uint64_t* dataset, uint32_t size, uint32_t stride) {

    uint32_t increment = stride / sizeof(uint64_t);
    uint32_t element_count = size / stride;

    for (int i = 0; i < element_count; i += 1) {
            // printf("preplatencyarr2: before A[%d]=%d\n", i*increment, dataset[i*increment]);
        dataset[i * increment] *= 8;
        dataset[i * increment] += ((uint64_t)dataset);
            // printf("preplatencyarr2: after A[%d] (0x%lx)=%lx\n", i*increment, &dataset[i*increment], dataset[i*increment]);
    }
}


extern uint64_t branchhist1(uint64_t iterations, uint32_t **arr, uint32_t arrLen) __attribute((sysv_abi));
extern uint64_t branchhist2(uint64_t iterations, uint32_t **arr, uint32_t arrLen) __attribute((sysv_abi));
extern uint64_t branchhist4(uint64_t iterations, uint32_t **arr, uint32_t arrLen) __attribute((sysv_abi));
extern uint64_t branchhist8(uint64_t iterations, uint32_t **arr, uint32_t arrLen) __attribute((sysv_abi));
extern uint64_t branchhist16(uint64_t iterations, uint32_t **arr, uint32_t arrLen) __attribute((sysv_abi));
extern uint64_t branchhist32(uint64_t iterations, uint32_t **arr, uint32_t arrLen) __attribute((sysv_abi));
extern uint64_t branchhist64(uint64_t iterations, uint32_t **arr, uint32_t arrLen) __attribute((sysv_abi));
extern uint64_t branchhist128(uint64_t iterations, uint32_t **arr, uint32_t arrLen) __attribute((sysv_abi));
extern uint64_t branchhist256(uint64_t iterations, uint32_t **arr, uint32_t arrLen) __attribute((sysv_abi));
extern uint64_t branchhist512(uint64_t iterations, uint32_t **arr, uint32_t arrLen) __attribute((sysv_abi));


// Configuration
#define MAX_BRANCH_COUNT 10
#define MAX_HISTORY_LEN 32768
#define MAX_BRANCHES 512


uint32_t branchCounts[MAX_BRANCH_COUNT] = {  1, 2, 4, 8, 16, 32, 64, 128, 256, 512 };
uint32_t branchHistoryLengths[] = {  2, 4, 8, 12, 16, 24, 32, 48, 64, 96, 128, 192, 256, 512, 600, 768, 1024, 1536, 2048, 3072, 4096, 5120, 6144, 8192, 10240, 12288, 16384, 24567, 32768 };


uint64_t (__attribute((sysv_abi)) *branchtestFuncArr[10])(uint64_t iterations, uint32_t **arr, uint32_t arrLen);


float resultsRandom[MAX_BRANCH_COUNT][sizeof(branchHistoryLengths) / sizeof(uint32_t)];
float resultsPredictable[MAX_BRANCH_COUNT][sizeof(branchHistoryLengths) / sizeof(uint32_t)];


static uint32_t testData[MAX_BRANCHES][MAX_HISTORY_LEN];
static uint32_t* testArrPtrs[MAX_BRANCHES];


void initializeBranchHistFuncArr() {
  branchtestFuncArr[0] = branchhist1;
  branchtestFuncArr[1] = branchhist2;
  branchtestFuncArr[2] = branchhist4;
  branchtestFuncArr[3] = branchhist8;
  branchtestFuncArr[4] = branchhist16;
  branchtestFuncArr[5] = branchhist32;
  branchtestFuncArr[6] = branchhist64;
  branchtestFuncArr[7] = branchhist128;
  branchtestFuncArr[8] = branchhist256;
  branchtestFuncArr[9] = branchhist512;
}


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


int main(int argc, char *argv[]) {
    uint64_t structIterations = 100;
    int nc=1, cid=0;
    
    int iterations = 100;
    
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



    return 0; /* always pass */ 
}

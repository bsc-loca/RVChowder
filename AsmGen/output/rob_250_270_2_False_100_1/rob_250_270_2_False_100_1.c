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


extern uint64_t *rob_250_270_2_False_100_1__250(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));
extern uint64_t *rob_250_270_2_False_100_1__252(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));
extern uint64_t *rob_250_270_2_False_100_1__254(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));
extern uint64_t *rob_250_270_2_False_100_1__256(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));
extern uint64_t *rob_250_270_2_False_100_1__258(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));
extern uint64_t *rob_250_270_2_False_100_1__260(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));
extern uint64_t *rob_250_270_2_False_100_1__262(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));
extern uint64_t *rob_250_270_2_False_100_1__264(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));
extern uint64_t *rob_250_270_2_False_100_1__266(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));
extern uint64_t *rob_250_270_2_False_100_1__268(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));
extern uint64_t *rob_250_270_2_False_100_1__270(uint64_t iterations, uint64_t *ptr, uint64_t *dataset) __attribute((sysv_abi));

#define DATASET_SIZE_UINT64 262144


#define DATASET_SIZE_DOUBLE 128


double dblArr[DATASET_SIZE_DOUBLE / sizeof(double) + 8192 / sizeof(double) ] __attribute__((aligned(64)));
uint64_t A[DATASET_SIZE_UINT64 / sizeof(uint64_t)  + 8192 / sizeof(uint64_t) ]  __attribute__((aligned(64)));

int main(int argc, char *argv[]) {
    uint64_t structIterations = 100;
    int nc=1, cid=0;
    
    uint64_t *ptr = A;

    FillPatternArr(A, DATASET_SIZE_UINT64 / sizeof(uint64_t), 8 * 1024);

    
    for (int i = 0; i < DATASET_SIZE_DOUBLE / sizeof(double); i++) { dblArr[i] = i + .1; }
    
    preplatencyarr2(A, DATASET_SIZE_UINT64, 8 * 1024);

write_csr(mcountinhibit, -1);
hpm_snapshot_t snap;
char buf[2048];
hpm_fill_names(&snap);
hpm_format_csv_header(buf, &snap);
printf("%s\n", buf);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__250(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__250(structIterations, ptr, A), structIterations);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__252(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__252(structIterations, ptr, A), structIterations);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__254(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__254(structIterations, ptr, A), structIterations);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__256(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__256(structIterations, ptr, A), structIterations);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__258(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__258(structIterations, ptr, A), structIterations);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__260(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__260(structIterations, ptr, A), structIterations);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__262(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__262(structIterations, ptr, A), structIterations);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__264(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__264(structIterations, ptr, A), structIterations);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__266(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__266(structIterations, ptr, A), structIterations);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__268(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__268(structIterations, ptr, A), structIterations);

#ifdef PREALLOCATE
    ptr = rob_250_270_2_False_100_1__270(1, ptr, A);
#endif

    stats_csv_self_managed(ptr = rob_250_270_2_False_100_1__270(structIterations, ptr, A), structIterations);

    return 0; /* always pass */ 
}

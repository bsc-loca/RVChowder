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


extern uint64_t *storesched_4_72_2_100_1__4(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__6(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__8(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__10(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__12(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__14(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__16(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__18(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__20(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__22(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__24(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__26(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__28(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__30(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__32(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__34(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__36(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__38(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__40(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__42(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__44(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__46(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__48(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__50(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__52(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__54(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__56(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__58(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__60(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__62(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__64(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__66(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__68(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__70(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *storesched_4_72_2_100_1__72(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));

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
    ptr = storesched_4_72_2_100_1__4(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__4(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__6(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__6(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__8(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__8(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__10(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__10(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__12(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__12(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__14(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__14(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__16(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__16(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__18(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__18(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__20(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__20(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__22(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__22(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__24(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__24(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__26(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__26(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__28(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__28(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__30(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__30(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__32(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__32(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__34(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__34(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__36(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__36(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__38(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__38(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__40(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__40(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__42(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__42(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__44(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__44(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__46(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__46(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__48(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__48(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__50(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__50(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__52(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__52(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__54(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__54(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__56(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__56(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__58(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__58(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__60(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__60(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__62(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__62(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__64(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__64(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__66(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__66(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__68(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__68(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__70(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__70(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = storesched_4_72_2_100_1__72(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = storesched_4_72_2_100_1__72(structIterations, ptr, A, dblArr), structIterations);

    return 0; /* always pass */ 
}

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


extern uint64_t *fmulsched_30_250_2_100_1__30(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__32(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__34(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__36(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__38(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__40(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__42(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__44(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__46(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__48(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__50(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__52(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__54(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__56(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__58(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__60(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__62(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__64(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__66(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__68(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__70(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__72(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__74(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__76(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__78(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__80(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__82(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__84(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__86(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__88(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__90(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__92(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__94(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__96(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__98(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__100(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__102(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__104(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__106(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__108(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__110(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__112(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__114(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__116(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__118(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__120(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__122(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__124(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__126(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__128(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__130(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__132(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__134(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__136(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__138(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__140(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__142(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__144(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__146(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__148(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__150(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__152(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__154(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__156(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__158(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__160(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__162(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__164(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__166(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__168(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__170(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__172(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__174(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__176(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__178(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__180(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__182(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__184(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__186(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__188(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__190(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__192(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__194(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__196(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__198(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__200(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__202(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__204(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__206(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__208(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__210(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__212(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__214(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__216(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__218(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__220(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__222(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__224(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__226(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__228(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__230(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__232(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__234(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__236(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__238(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__240(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__242(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__244(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__246(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__248(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));
extern uint64_t *fmulsched_30_250_2_100_1__250(uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr) __attribute((sysv_abi));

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
    ptr = fmulsched_30_250_2_100_1__30(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__30(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__32(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__32(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__34(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__34(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__36(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__36(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__38(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__38(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__40(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__40(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__42(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__42(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__44(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__44(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__46(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__46(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__48(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__48(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__50(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__50(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__52(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__52(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__54(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__54(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__56(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__56(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__58(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__58(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__60(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__60(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__62(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__62(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__64(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__64(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__66(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__66(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__68(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__68(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__70(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__70(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__72(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__72(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__74(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__74(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__76(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__76(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__78(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__78(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__80(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__80(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__82(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__82(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__84(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__84(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__86(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__86(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__88(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__88(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__90(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__90(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__92(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__92(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__94(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__94(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__96(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__96(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__98(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__98(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__100(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__100(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__102(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__102(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__104(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__104(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__106(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__106(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__108(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__108(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__110(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__110(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__112(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__112(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__114(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__114(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__116(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__116(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__118(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__118(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__120(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__120(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__122(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__122(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__124(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__124(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__126(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__126(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__128(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__128(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__130(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__130(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__132(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__132(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__134(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__134(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__136(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__136(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__138(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__138(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__140(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__140(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__142(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__142(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__144(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__144(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__146(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__146(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__148(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__148(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__150(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__150(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__152(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__152(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__154(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__154(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__156(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__156(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__158(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__158(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__160(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__160(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__162(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__162(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__164(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__164(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__166(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__166(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__168(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__168(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__170(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__170(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__172(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__172(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__174(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__174(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__176(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__176(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__178(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__178(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__180(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__180(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__182(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__182(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__184(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__184(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__186(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__186(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__188(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__188(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__190(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__190(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__192(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__192(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__194(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__194(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__196(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__196(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__198(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__198(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__200(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__200(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__202(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__202(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__204(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__204(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__206(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__206(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__208(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__208(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__210(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__210(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__212(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__212(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__214(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__214(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__216(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__216(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__218(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__218(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__220(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__220(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__222(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__222(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__224(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__224(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__226(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__226(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__228(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__228(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__230(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__230(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__232(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__232(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__234(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__234(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__236(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__236(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__238(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__238(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__240(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__240(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__242(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__242(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__244(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__244(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__246(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__246(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__248(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__248(structIterations, ptr, A, dblArr), structIterations);

#ifdef PREALLOCATE
    ptr = fmulsched_30_250_2_100_1__250(1, ptr, A, dblArr);
#endif

    stats_csv_self_managed(ptr = fmulsched_30_250_2_100_1__250(structIterations, ptr, A, dblArr), structIterations);

    return 0; /* always pass */ 
}

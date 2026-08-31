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


extern uint64_t *returnstack_1_64_2_100_1__1(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__3(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__5(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__7(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__9(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__11(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__13(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__15(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__17(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__19(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__21(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__23(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__25(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__27(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__29(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__31(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__33(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__35(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__37(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__39(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__41(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__43(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__45(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__47(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__49(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__51(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__53(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__55(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__57(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__59(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__61(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *returnstack_1_64_2_100_1__63(uint64_t iterations) __attribute((sysv_abi));
int main(int argc, char *argv[]) {
    uint64_t structIterations = 100;
    int nc=1, cid=0;
    
write_csr(mcountinhibit, -1);
hpm_snapshot_t snap;
char buf[2048];
hpm_fill_names(&snap);
hpm_format_csv_header(buf, &snap);
printf("%s\n", buf);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__1(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__1(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__3(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__3(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__5(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__5(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__7(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__7(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__9(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__9(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__11(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__11(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__13(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__13(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__15(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__15(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__17(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__17(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__19(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__19(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__21(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__21(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__23(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__23(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__25(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__25(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__27(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__27(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__29(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__29(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__31(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__31(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__33(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__33(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__35(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__35(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__37(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__37(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__39(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__39(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__41(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__41(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__43(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__43(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__45(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__45(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__47(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__47(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__49(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__49(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__51(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__51(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__53(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__53(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__55(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__55(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__57(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__57(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__59(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__59(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__61(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__61(structIterations), structIterations);

#ifdef PREALLOCATE
    returnstack_1_64_2_100_1__63(1);
#endif

    stats_csv_self_managed(returnstack_1_64_2_100_1__63(structIterations), structIterations);

    return 0; /* always pass */ 
}

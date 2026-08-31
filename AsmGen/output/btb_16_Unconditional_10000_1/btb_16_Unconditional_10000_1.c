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


extern uint64_t *btb_16_Unconditional_10000_1__1(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__2(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__4(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__8(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__16(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__32(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__48(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__56(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__64(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__128(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__256(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__512(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__768(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__1024(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__1536(uint64_t iterations) __attribute((sysv_abi));
extern uint64_t *btb_16_Unconditional_10000_1__2048(uint64_t iterations) __attribute((sysv_abi));
int main(int argc, char *argv[]) {
    uint64_t structIterations = 10000;
    int nc=1, cid=0;
    
write_csr(mcountinhibit, -1);
hpm_snapshot_t snap;
char buf[2048];
hpm_fill_names(&snap);
hpm_format_csv_header(buf, &snap);
printf("%s\n", buf);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__1(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__1(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__2(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__2(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__4(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__4(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__8(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__8(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__16(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__16(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__32(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__32(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__48(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__48(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__56(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__56(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__64(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__64(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__128(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__128(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__256(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__256(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__512(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__512(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__768(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__768(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__1024(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__1024(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__1536(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__1536(structIterations), structIterations);

#ifdef PREALLOCATE
    btb_16_Unconditional_10000_1__2048(1);
#endif

    stats_csv_self_managed(btb_16_Unconditional_10000_1__2048(structIterations), structIterations);

    return 0; /* always pass */ 
}

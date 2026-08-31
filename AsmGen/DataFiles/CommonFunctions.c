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


amd64:
	gcc -pthread clammicrobench_amd64.c clammicrobench_amd64.s -o cb
aarch64:
	gcc -march=armv8.5-a+aes clammicrobench_aarch64.c clammicrobench_aarch64.s -o cb -static
android:
	clang -march=armv8.3-a -mfpu=neon-fp-armv8 clammicrobench_aarch64.c clammicrobench_aarch64.s -o cb
mips64:
	gcc -pthread clammicrobench_mips64.c clammicrobench_mips64.s -o cb
riscv:
	gcc -pthread clammicrobench_riscv.c clammicrobench_riscv.s -o cb
win64:
	x86_64-w64-mingw32-gcc clammicrobench_amd64.c clammicrobench_amd64.s -o cb.exe
clean:
	rm clammicrobench_* cb

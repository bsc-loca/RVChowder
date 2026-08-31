using System.Collections.Generic;
using System.Text;

namespace AsmGen
{
    public class StqTest : UarchTest
    {
        private bool initialDependentBranch;
        private int spacing;

        public StqTest(int low, int high, int step, bool initialDependentBranch, int iterations, int warmupIterations, int spacing = 0)
        {
            this.Counts = UarchTestHelpers.GenerateCountArray(low, high, step);
            this.Prefix = "stq" + "_" + low + "_" + high + "_" + step + "_" + initialDependentBranch + "_" + spacing + "_" + iterations + "_" + warmupIterations;
            this.Description = "Store Queue" + (initialDependentBranch ? ", preceded by independent branch" : string.Empty);
            this.FunctionDefinitionParameters = "uint64_t iterations, uint64_t *ptr, uint64_t *dataset, double *dblArr";
            this.GetFunctionCallParameters = "structIterations, ptr, A, dblArr";
            this.DivideTimeByCount = false;
            this.initialDependentBranch = initialDependentBranch;
            this.spacing = spacing;
            this.Iterations = iterations;
            this.warmupIterations = warmupIterations;
        }

        public override bool SupportsIsa(IUarchTest.ISA isa)
        {
            if (this.initialDependentBranch)
            {
                if (isa == IUarchTest.ISA.aarch64) return true;
                if (isa == IUarchTest.ISA.riscv) return true;
                return false;
            }

            if (isa == IUarchTest.ISA.amd64) return true;
            if (isa == IUarchTest.ISA.aarch64) return true;
            if (isa == IUarchTest.ISA.mips64) return true;
            if (isa == IUarchTest.ISA.riscv) return true;
            return false;
        }

        public override void GenerateAsm(StringBuilder sb, IUarchTest.ISA isa)
        {
            if (isa == IUarchTest.ISA.amd64)
            {
                string[] unrolledStores;
                string postLoadInstrs = "";
                if (this.spacing > 0)
                {
                    postLoadInstrs = "mov %r8, %r11";
                    List<string> storeInstrs = new List<string>();
                    for (int i = 0; i < this.Counts[Counts.Length - 1]; i++)
                    {
                        // Send to different cache lines
                        storeInstrs.Add($"  mov %r15, (%r11)\n  add ${this.spacing}, %r11");
                    }

                    unrolledStores = storeInstrs.ToArray();
                }
                else
                {
                    unrolledStores = new string[4];
                    unrolledStores[0] = "  mov %r15, (%r8)";
                    unrolledStores[1] = "  mov %r14, (%r8)";
                    unrolledStores[2] = "  mov %r13, (%r8)";
                    unrolledStores[3] = "  mov %r12, (%r8)";
                }

                UarchTestHelpers.GenerateX86AsmStructureTestFuncs(
                    sb, 
                    this.Counts, 
                    this.Prefix, 
                    unrolledStores, 
                    unrolledStores, 
                    postLoadInstrs1: postLoadInstrs, 
                    postLoadInstrs2: postLoadInstrs, 
                    includePtrChasingLoads: false);
            }
            else if (isa == IUarchTest.ISA.aarch64)
            {
                string postLoadInstrs = this.initialDependentBranch ? UarchTestHelpers.GetArmDependentBranch(this.Prefix) : null;
                string[] unrolledStores = new string[4];
                unrolledStores[0] = "  str x15, [x2]";
                unrolledStores[1] = "  str x14, [x2]";
                unrolledStores[2] = "  str x13, [x2]";
                unrolledStores[3] = "  str x12, [x2]";
                UarchTestHelpers.GenerateArmAsmStructureTestFuncs(
                    sb, this.Counts, this.Prefix, unrolledStores, unrolledStores, includePtrChasingLoads: false, postLoadInstrs1: postLoadInstrs, postLoadInstrs2: postLoadInstrs);
                if (this.initialDependentBranch) sb.AppendLine(UarchTestHelpers.GetArmDependentBranchTarget(this.Prefix));
            }
            else if (isa == IUarchTest.ISA.mips64)
            {
                string[] unrolledStores = new string[4];
                unrolledStores[0] = "  st.d $r15, $r6, 0";
                unrolledStores[1] = "  st.d $r16, $r6, 0";
                unrolledStores[2] = "  st.d $r17, $r6, 0";
                unrolledStores[3] = "  st.d $r18, $r6, 0";
                UarchTestHelpers.GenerateMipsAsmStructureTestFuncs(sb, this.Counts, this.Prefix, unrolledStores, unrolledStores, includePtrChasingLoads: false);
            }
            else if (isa == IUarchTest.ISA.riscv)
            {
                string postLoadInstrs = this.initialDependentBranch ? UarchTestHelpers.GetRiscvDependentBranch(this.Prefix) : null;
                string[] unrolledStores;
                if (this.spacing > 0)
                {
                    // Stride each filler by `spacing` bytes. With a banked STQ
                    // selected by physical-address bits above the line offset
                    // (e.g. paddr[7:6] for a 4x16 design), pick spacing=64 to
                    // rotate one bank per store. 32 unique offsets fit in
                    // imm12 for spacing<=64 and inside the 256 KiB `A` window.
                    List<string> stores = new List<string>();
                    for (int i = 0; i < 32; i++)
                    {
                        stores.Add($"  sd x28, {i * this.spacing}(x13)");
                    }

                    unrolledStores = stores.ToArray();
                }
                else
                {
                    unrolledStores = new string[4];
                    unrolledStores[0] = "  sd x28, (x13)";
                    unrolledStores[1] = "  sd x29, 8(x13)";
                    unrolledStores[2] = "  sd x30, 16(x13)";
                    unrolledStores[3] = "  sd x31, 24(x13)";
                }

                UarchTestHelpers.GenerateRiscvAsmStructureTestFuncs(sb, this.Counts, this.Prefix, unrolledStores, unrolledStores, false,
                    postLoadInstrs1: postLoadInstrs, postLoadInstrs2: postLoadInstrs);
                if (this.initialDependentBranch) sb.AppendLine(UarchTestHelpers.GetRiscvDependentBranchTarget(this.Prefix));
            }
        }
    }
}

using System.Collections.Generic;
using System.Text;

namespace AsmGen
{
    public class LdqTest : UarchTest
    {
        bool initialDependentBranch;
        int spacing;
        public LdqTest(int low, int high, int step, bool initialDependentBranch, int iterations, int warmupIterations, int spacing = 0)
        {
            this.Counts = UarchTestHelpers.GenerateCountArray(low, high, step);
            this.Prefix = "ldq" + "_" + low + "_" + high + "_" + step + "_" + initialDependentBranch + "_" + spacing + "_" + iterations + "_" + warmupIterations;
            this.Description = "Load Queue" + (initialDependentBranch ? ", preceded by dependent branch"  : string.Empty);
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
                string[] unrolledLoads = new string[4];
                unrolledLoads[0] = "  mov (%r8), %r15";
                unrolledLoads[1] = "  mov (%r8), %r14";
                unrolledLoads[2] = "  mov (%r8), %r13";
                unrolledLoads[3] = "  mov (%r8), %r12";
                UarchTestHelpers.GenerateX86AsmStructureTestFuncs(sb, this.Counts, this.Prefix, unrolledLoads, unrolledLoads, includePtrChasingLoads: true);
            }
            else if (isa == IUarchTest.ISA.aarch64)
            {
                string postLoadInstr = this.initialDependentBranch ? UarchTestHelpers.GetArmDependentBranch(this.Prefix) : null;
                string[] unrolledLoads = new string[4];
                unrolledLoads[0] = "  ldr x15, [x2]";
                unrolledLoads[1] = "  ldr x14, [x2]";
                unrolledLoads[2] = "  ldr x13, [x2]";
                unrolledLoads[3] = "  ldr x12, [x2]";
                UarchTestHelpers.GenerateArmAsmStructureTestFuncs(
                    sb, this.Counts, this.Prefix, unrolledLoads, unrolledLoads, includePtrChasingLoads: true, postLoadInstrs1: postLoadInstr, postLoadInstrs2: postLoadInstr);
                if (this.initialDependentBranch) sb.AppendLine(UarchTestHelpers.GetArmDependentBranchTarget(this.Prefix));
            }
            else if (isa == IUarchTest.ISA.mips64)
            {
                string[] unrolledLoads = new string[4];
                unrolledLoads[0] = "  ld.d $r15, $r6, 0";
                unrolledLoads[1] = "  ld.d $r16, $r6, 8";
                unrolledLoads[2] = "  ld.d $r17, $r6, 16";
                unrolledLoads[3] = "  ld.d $r18, $r6, 24";
                UarchTestHelpers.GenerateMipsAsmStructureTestFuncs(sb, this.Counts, this.Prefix, unrolledLoads, unrolledLoads, includePtrChasingLoads: true);
            }
            else if (isa == IUarchTest.ISA.riscv)
            {
                string postLoadInstrs = this.initialDependentBranch ? UarchTestHelpers.GetRiscvDependentBranch(this.Prefix) : null;
                string[] unrolledLoads;
                if (this.spacing > 0)
                {
                    // Stride each filler by `spacing` bytes so consecutive
                    // loads walk distinct addresses. With a banked LDQ that
                    // selects by physical-address bits above the line offset
                    // (e.g. paddr[7:6] for a 4x16 design), pick spacing=64 to
                    // rotate one bank per load; 128/256/... probe coarser
                    // patterns. 32 unique offsets keep us under imm12 for
                    // spacing<=64 and fit in the 256 KiB `A` window.
                    List<string> loads = new List<string>();
                    if (this.spacing <= 64)
                    {
                        for (int i = 0; i < 32; i++)
                        {
                            loads.Add($"  ld x28, {i * this.spacing}(x11)");
                        }
                    }
                    else
                    {
                        int loadCount = 32;

                        for (int i = 0; i < loadCount; i++)
                        {
                            loads.Add($"  ld x28, 0(x11)");
                            loads.Add($"  addi x11, x11, {this.spacing}");

                        }
                    }
                    unrolledLoads = loads.ToArray();
                }
                else
                {
                    unrolledLoads = new string[4];
                    unrolledLoads[0] = "  ld x28, (x11)";
                    unrolledLoads[1] = "  ld x29, 8(x11)";
                    unrolledLoads[2] = "  ld x30, 16(x11)";
                    unrolledLoads[3] = "  ld x31, 24(x11)";
                }
                UarchTestHelpers.GenerateRiscvAsmStructureTestFuncs(sb, this.Counts, this.Prefix, unrolledLoads, unrolledLoads,
                    includePtrChasingLoads: true, postLoadInstrs1: postLoadInstrs, postLoadInstrs2: postLoadInstrs);
                if (this.initialDependentBranch) sb.AppendLine(UarchTestHelpers.GetRiscvDependentBranchTarget(this.Prefix));
            }
        }
    }
}

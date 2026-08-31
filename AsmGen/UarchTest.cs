using System.Diagnostics.Metrics;
using System.Runtime.Serialization;
using System.Text;

namespace AsmGen
{
    public abstract class UarchTest : IUarchTest
    {
        public string Prefix { get; set; }

        public string Description { get; set; }

        public int[] Counts;

        public string FunctionDefinitionParameters { get; set; }

        public string GetFunctionCallParameters { get; set; }

        public int Iterations { get; set; }

        public int warmupIterations { get; set; }

        public bool DivideTimeByCount { get; set; }

        public bool hasPrepArray { get; set; }

        public bool DivideItersByCount { get; set; } = false;
                

        public abstract bool SupportsIsa(IUarchTest.ISA isa);
        public abstract void GenerateAsm(StringBuilder sb, IUarchTest.ISA isa);

        public UarchTest()
        {
                // Disable 'hasPrepArray' in Constructor of the test, if dataset  A[] is not to be used
            hasPrepArray = true;
        }

        public void GenerateAsmGlobalLines(StringBuilder sb)
        {
            for (int i = 0; i < Counts.Length; i++)
                sb.AppendLine(".global " + Prefix + "__" + Counts[i]);
        }

        public void GenerateExternLines(StringBuilder sb)
        {
            for (int i = 0; i < Counts.Length; i++)
            {
                sb.AppendLine("extern uint64_t *" + Prefix + "__" + Counts[i] + $"({FunctionDefinitionParameters}) __attribute((sysv_abi));");
            }
        }

        public void GenerateTestBlock(StringBuilder sb, IUarchTest.ISA isa)
        {
                // btb test doesn't need preplatency
            if (!Prefix.Contains("btb") && hasPrepArray)
            {
                if (isa == IUarchTest.ISA.mips64 || isa == IUarchTest.ISA.riscv)
                {
                    sb.AppendLine("    preplatencyarr2(A, DATASET_SIZE_UINT64, 8 * 1024);\n");
                }
            }

            // Add header
            sb.AppendLine("write_csr(mcountinhibit, -1);");
            sb.AppendLine("hpm_snapshot_t snap;");
            sb.AppendLine("char buf[2048];");
            sb.AppendLine("hpm_fill_names(&snap);");
            sb.AppendLine("hpm_format_csv_header(buf, &snap);");
            sb.AppendLine("printf(\"%s\\n\", buf);");

            for (int i = 0; i < Counts.Length; i++)
            {
                string line_to_append;

                if (this.warmupIterations > 0) {
                    sb.AppendLine("");
                    sb.AppendLine("#ifdef PREALLOCATE");
                    string params_for_warmup = new string($"{GetFunctionCallParameters}");
                    params_for_warmup = params_for_warmup.Replace("structIterations", $"{this.warmupIterations}");
                    sb.AppendLine("    " + (hasPrepArray?"ptr = ":"") + Prefix + "__" + Counts[i] + $"({params_for_warmup});");
                    sb.AppendLine("#endif");
                    sb.AppendLine("");
                }

                line_to_append = new string(
                    "    stats_csv_self_managed(" +
                    (hasPrepArray?"ptr = ":"") +
                    Prefix + "__" +
                    Counts[i] +
                    $"({GetFunctionCallParameters})" +
                    $", structIterations);");
                               

                if (DivideItersByCount)
                {
                    line_to_append = line_to_append.Replace("structIterations", $"structIterations / {Counts[i]}");
                }                

                sb.AppendLine(line_to_append);
            }

        }

        /// <summary>
        /// MIPS doesn't have an indexed load instruction which means we'd have to use an
        /// add+shift (extra two instructions), which would complicate measurements
        /// So screw around in order to use direct addressing
        /// </summary>
        /// <param name="sb"></param>
        public static void GenerateMipsPrepArrayFunction(StringBuilder sb)
        {
            // r4 = ptr to arr, r5 = arr len, in 32-bit elements
            sb.AppendLine(".global preplatencyarr");
            sb.AppendLine("preplatencyarr:");
            sb.AppendLine("  xor $r12, $r12, $r12");
            sb.AppendLine("  xor $r13, $r13, $r13");
            sb.AppendLine("  xor $r14, $r14, $r14");
            sb.AppendLine("  xor $r15, $r15, $r15"); // array index
            sb.AppendLine("  addi.d $r14, $r14, 1");
            sb.AppendLine("preplatencyarr_loop:");
            sb.AppendLine("  alsl.d $r12, $r15, $r0, 0x3"); // shift by 3 = multiply by 8 for 64-bit
            sb.AppendLine("  add.d $r12, $r4, $r12"); // add loaded value to base address
            sb.AppendLine(" ld.d $r13, $r12, 0");
            sb.AppendLine("  alsl.d $r13, $r13, $r0, 0x2"); // address calculation for loaded index. this is in 32-bit values
            sb.AppendLine("  add.d $r13, $r4, $r13");
            sb.AppendLine("  st.d $r13, $r12, 0");  // save calculated address
            sb.AppendLine("  add.d $r15, $r15, $r14");
            sb.AppendLine("  alsl.d $r16, $r15, $r0, 0x1"); // muliply 64-bit index by 2 to prevent out of bounds for 32-bit list size count
            sb.AppendLine("  bne $r16, $r5, preplatencyarr_loop"); // while idx != len
            sb.AppendLine("  jr $r1");
        }

        public static void GenerateRiscvPrepArrayFunction(StringBuilder sb)
        {
            sb.AppendLine(".global preplatencyarr");
            sb.AppendLine("preplatencyarr:");
            sb.AppendLine("  li x7, 0");
            sb.AppendLine("  mv x5, x10");
            sb.AppendLine("preplatencyarr_loop:");
            sb.AppendLine("  ld x28, (x5)");
            sb.AppendLine("  slli x28, x28, 2"); // index specified in 32-bit values
            sb.AppendLine("  add x28, x28, x10");
            sb.AppendLine("  sd x28, (x5)");
            sb.AppendLine("  addi x5, x5, 8"); // next element
            sb.AppendLine("  addi x7, x7, 2"); // list size is given in 32-bit elements
            sb.AppendLine("  blt x7, x11, preplatencyarr_loop");
            sb.AppendLine("  ret");
        }
    }
}


#define JSON_INPUT

using System;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Reflection;
using System.Reflection.Emit;
using System.Text;
using System.Text.Json;
using System.Threading.Tasks;
using System.Xml.Linq;
using static System.Net.Mime.MediaTypeNames;

namespace AsmGen
{
    class Program
    {
        public static string DataFilesDir = "DataFiles";

        static int structTestIterations = 1000;
        static int iterations = 100 * structTestIterations;
        //static int latencyListSize = 131072 * 1024 / 4; // 128 MB
        //static int latencyListSize = 28554; // 128 MB
        static int datasetSize = 256 * 1024; // 256 KB, what will be traversed in strides of 8KB
        static int doubleDatasetSize = 16 * sizeof(double); // 128 KB, what will be traversed in strides of 8KB
        static string outputDir = "output";

        static void Main(string[] args)
        {
            List<IUarchTest> tests = new List<IUarchTest>();

#if JSON_INPUT
            if (args.Length == 0)
            {
                Console.WriteLine("Usage: <program> <json_file> [output_directory]");
                return;
            }

            string jsonFile = args[0];
            if (!File.Exists(jsonFile))
            {
                Console.WriteLine($"File '{jsonFile}' not found.");
                return;
            }

            if (args.Length >= 2)
            {
                outputDir = args[1];
            }

            Directory.CreateDirectory(outputDir);

            string json = File.ReadAllText(jsonFile);
            var options = new JsonSerializerOptions { PropertyNameCaseInsensitive = true };

                // format of the JSON file is:
                //  "testName_1" : [                          /* testName_1 needs to be a name of a class within tests/ directory */
                //      { "param1":value, "param2":value, ... }         /* params for 1st instantiation of 'testName_1' */  
                //      { "param1":value, "param2":value, ... }         
                //      ...
                //  ],
                //  "testName_2" : [
                //      { "param1":value, "param2":value, ... }         
                //      ....
                //  ]
            var testClasses = JsonSerializer.Deserialize<Dictionary<string, List<Dictionary<string, object>>>>(json, options);

            foreach (var testClass in testClasses)
            {
                string testName = testClass.Key;
                //string testName = testFullName.Split('_')[0]
                var setOfParams = testClass.Value;

                    // Traverse set of params - each set of parameters instantiated as a 'testName' test
                foreach (var paramData in setOfParams)
                {
                    Type test = Type.GetType($"AsmGen.{testName}", throwOnError: false);
                    if (test == null)
                    {
                        foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
                        {
                            test = asm.GetType(testName);
                            if (test != null) break;
                        }
                    }

                    if (test == null)
                    {
                        Console.WriteLine($"Test '{testName}' not available, check spelling.");
                        continue;
                    }

                    ConstructorInfo ctor = test.GetConstructors()[0];
                    ParameterInfo[] parameters = ctor.GetParameters();

                    object[] argsForCtor = new object[parameters.Length];

                    bool paramsOk = true;

                    string paramString = new string("");

                    for (int i = 0; i < parameters.Length; i++)
                    {
                        string paramName = parameters[i].Name;
                        Type paramType = parameters[i].ParameterType;
                        object rawValue = null;
                        try
                        {
                            rawValue = paramData[paramName];

                            if (paramType == typeof(int))
                            {
                                argsForCtor[i] = ((JsonElement)rawValue).GetInt32();
                            }
                            else if (paramType == typeof(string))
                            {
                                argsForCtor[i] = ((JsonElement)rawValue).GetString();
                            }
                            else if (paramType == typeof(bool))
                            {
                                argsForCtor[i] = ((JsonElement)rawValue).GetBoolean();
                            }
                            else if (paramType.IsEnum)
                            {
                                string enumText = ((JsonElement)rawValue).GetString();
                                argsForCtor[i] = Enum.Parse(paramType, enumText, ignoreCase: true);
                            }
                            else if (paramType == typeof(int[]))
                            {
                                var arr = (JsonElement)rawValue;
                                argsForCtor[i] = arr.EnumerateArray().Select(e => e.GetInt32()).ToArray();
                            }

                            if (argsForCtor[i] is int[] intArr)
                                paramString += $"{paramName}: [{string.Join(", ", intArr)}]; ";
                            else
                                paramString += $"{paramName}: {argsForCtor[i]}; ";
                        }
                        catch (KeyNotFoundException)
                        {
                            if (parameters[i].HasDefaultValue)
                            {
                                argsForCtor[i] = parameters[i].DefaultValue;
                            }
                            else
                            {
                                Console.WriteLine($"In test {testName}, missing parameter {parameters[i].Name}, skipping that test.");
                                paramsOk = false;
                            }
                        }
                    }

                    if (paramsOk)
                    {
                        Console.WriteLine($"Instantiate {testName} with params: {paramString}");
                        object instance = Activator.CreateInstance(test, argsForCtor);
                        tests.Add((IUarchTest)instance);
                    }
                                       
                }
            }            
#else
                    // instantiation of tests here has been moved to JSON-based strategy

            tests.Add(new RobTest(12, 800, 1, initialDependentBranch: false, 1000));

            tests.Add(new BtbTest(4, BtbTest.BranchType.Unconditional, 100000));
            tests.Add(new BtbTest(8, BtbTest.BranchType.Unconditional, 100000));
            tests.Add(new BtbTest(16, BtbTest.BranchType.Unconditional, 100000));
            tests.Add(new BtbTest(32, BtbTest.BranchType.Unconditional, 100000));
            tests.Add(new BtbTest(64, BtbTest.BranchType.Unconditional, 100000));

            tests.Add(new BtbTest(4, BtbTest.BranchType.Conditional, 100000));
            tests.Add(new BtbTest(8, BtbTest.BranchType.Conditional, 100000));
            tests.Add(new BtbTest(16, BtbTest.BranchType.Conditional, 100000));
            tests.Add(new BtbTest(32, BtbTest.BranchType.Conditional, 100000));

            tests.Add(new BranchHistoryTest(10000));

            //tests.Add(new MaskRfTest(32, 256, 1));

            //tests.Add(new IdrfTest(32, 192, 1));
            //tests.Add(new ZeroRobTest(12, 240, 1, initialDependentBranch: false));

            tests.Add(new IntRfTest(32, 240, 1, initialDependentBranch: false));
            tests.Add(new FpRfTest(32, 240, 1, initialDependentBranch: false)); ;

            //tests.Add(new FlagRfTest(8, 240, 1, initialDependentBranch: false));

            tests.Add(new LdqTest(10, 240, 1, initialDependentBranch: false));
            tests.Add(new StqTest(4, 240, 1, initialDependentBranch: false, spaced: true));

            //tests.Add(new MixIntVec128RfTest(4, 600, 1, initialDependentBranch: false));

            tests.Add(new AddSchedTest(16, 100, 1, 1000));

            //tests.Add(new PdepSchedTest(10, 100, 1));
            //tests.Add(new RorSchedTest(10, 110, 1));
            //tests.Add(new ShlSchedTest(10, 100, 1));

            tests.Add(new MulSchedTest(4, 64, 1, 1000));

            //tests.Add(new LeaSchedTest(4, 64, 1));
            //tests.Add(new MaddSchedTest(4, 64, 1));

            tests.Add(new JumpSchedTest(4, 64, 1, 1000));

            //tests.Add(new JumpNsqTest(4, 80, 1));
            //tests.Add(new MixJumpStoreSchedTest(4, 100, 1));
            //tests.Add(new MixJumpStoreDataSched(4, 100, 1));
            ////tests.Add(new MixJumpThenAddSched(20, 160, 1));
            //tests.Add(new TakenJumpSchedTest(4, 64, 1));

            tests.Add(new LoadSchedTest(4, 72, 1, 1000));

            //tests.Add(new StoreNsq(4, 100, 1));
            //tests.Add(new LoadNsq(10, 100, 1));

            tests.Add(new MixLoadStoreSched(20, 150, 1, 1000));
            tests.Add(new StoreSchedTest(4, 72, 1, 1000));

            //tests.Add(new StoreDataNsq(20, 70, 1));
            //tests.Add(new StoreDataSchedTest(4, 80, 1));
            //tests.Add(new MixAddJumpSchedTest(64, 100, 1));

            tests.Add(new FaddSchedTest(30, 250, 1, 1000));
            tests.Add(new FmulSchedTest(30, 250, 1, 1000));

            //tests.Add(new FcmpSchedTest(10, 60, 1));
            //tests.Add(new JsCvtSched(8, 120, 1));
            //tests.Add(new MixAddvJsCvtSched(8, 120, 1));
            //tests.Add(new AddvSched(8, 120, 1));
            //tests.Add(new FmovSched(8, 120, 1));
            //tests.Add(new FaddNsq(4, 64, 1, 110));
            //tests.Add(new AddNsq(4, 128, 1, 128));
            //tests.Add(new Fadd128SchedTest(4, 160, 1));
            //tests.Add(new Fadd256SchedTest(4, 160, 1));
            //tests.Add(new Fma256SchedTest(4, 160, 1));
            //tests.Add(new CvtSchedTest(4, 180, 1));
            //tests.Add(new Fadd128RfTest(200, 400, 1, false));
            //tests.Add(new Fadd256RfTest(50, 300, 1, Fadd256RfTest.TestMode.none));

            tests.Add(new ReturnStackTest(1, 128, 1, 1000));

            //tests.Add(new BranchBufferTest(4, 200, 1, initialDependentBranch: false));
            //tests.Add(new TakenBranchBufferTest(4, 200, 1, initialDependentBranch: false));
            //tests.Add(new MixBranchStoreTest(4, 100, 1, initialDependentBranch: true));
            //tests.Add(new IndirectBranchTest(false));

            //tests.Add(new NopLoopTest(512, 1));
            //tests.Add(new AddLoopTest(4, 100, 1));
            //tests.Add(new AeseSchedTest(4, 180, 1));
            //tests.Add(new VecMulNsq(4, 160, 1, 160));
            //tests.Add(new FpStoreDataNsqTest(10, 115, 1));
            //tests.Add(new MmxRfTest(20, 200, 1));
#endif
            List<Task> tasks = new List<Task>();
            //tasks.Add(Task.Run(() => GenerateCFile(tests, IUarchTest.ISA.amd64)));
            //tasks.Add(Task.Run(() => GenerateCFile(tests, IUarchTest.ISA.aarch64)));
            //tasks.Add(Task.Run(() => GenerateCFile(tests, IUarchTest.ISA.mips64)));

            foreach (IUarchTest test in tests) 
            { 
                tasks.Add(Task.Run(() => GenerateCFile(test, IUarchTest.ISA.riscv)));
            }

            //tasks.Add(Task.Run(() => GenerateAsmFile(tests, IUarchTest.ISA.amd64)));
            //tasks.Add(Task.Run(() => GenerateAsmFile(tests, IUarchTest.ISA.aarch64)));
            //tasks.Add(Task.Run(() => GenerateAsmFile(tests, IUarchTest.ISA.mips64)));
            foreach (IUarchTest test in tests) 
            {
                tasks.Add(Task.Run(() => GenerateAsmFile(test, IUarchTest.ISA.riscv)));
            }
            Task.WaitAll(tasks.ToArray());

            GenerateMakefile();
        }

        static void GenerateCFile(IUarchTest test, IUarchTest.ISA isa)
        {
            StringBuilder sb = new StringBuilder();            
            string commonFunctions = File.ReadAllText(Path.Combine(DataFilesDir, "CommonFunctions.c"));
            sb.AppendLine(commonFunctions);

            
            if (test.SupportsIsa(isa))
            {
                test.GenerateExternLines(sb);
            //    Console.WriteLine("Test " + test.Prefix + " supports ISA " + isa);
            }

            if (test.hasPrepArray)
            {
                sb.AppendLine($"\n#define DATASET_SIZE_UINT64 {datasetSize}\n");
                sb.AppendLine($"\n#define DATASET_SIZE_DOUBLE {doubleDatasetSize}\n");

                // no indexed addressing mode on these architectures, so make sure we can do pointer
                // chasing with a single instruction

                // Commented out: will use now preplatencyarr2(..), in C, when changed stride of chasing pointer
                // if (isa == IUarchTest.ISA.mips64 || isa == IUarchTest.ISA.riscv)
                // {
                //    sb.AppendLine("\nextern void preplatencyarr(int *arr, uint32_t list_size);\n");
                // }
            }
            
            AddCommonInitCode(sb, test);
            if (test.SupportsIsa(isa)) test.GenerateTestBlock(sb, isa);            
            AddCommonEndCode(sb);

            //File.WriteAllText("clammicrobench_" + isa.ToString() + ".c", sb.ToString());
            Directory.CreateDirectory(outputDir + "/" + test.Prefix); // will create directory if doesn't exist
            File.WriteAllText(outputDir + "/" + test.Prefix + "/" + test.Prefix + ".c", sb.ToString());
        }

        static void GenerateAsmFile(IUarchTest test, IUarchTest.ISA isa)
        {
            //string filename = "clammicrobench_" + isa.ToString() + ".S";
            string filename = outputDir + "/" + test.Prefix + "/" + test.Prefix + ".S";
            StringBuilder sb = new StringBuilder();
            sb.AppendLine(".text");

            if(test.hasPrepArray)
            {
                if (isa == IUarchTest.ISA.mips64)
                {
                    UarchTest.GenerateMipsPrepArrayFunction(sb);
                }
                else if (isa == IUarchTest.ISA.riscv)
                {
                    // No need of prepArrayFunction, now implemented in C preplatencyarr2, from CommonFunctions.c
                    // UarchTest.GenerateRiscvPrepArrayFunction(sb);
                }
            }            

            Directory.CreateDirectory(outputDir + "/" + test.Prefix); // will create directory if doesn't exist
            File.WriteAllText(filename, sb.ToString());
            sb.Clear();

            
            if (test.SupportsIsa(isa))
            {
                sb.Clear();
                test.GenerateAsmGlobalLines(sb);
                test.GenerateAsm(sb, isa);
                File.AppendAllText(filename, sb.ToString());
            }            
        }

        static void GenerateMakefile()
        {
            StringBuilder sb = new StringBuilder();
            foreach (IUarchTest.ISA isa in Enum.GetValues(typeof(IUarchTest.ISA)))
            {
                sb.AppendLine(isa.ToString() + ":");
                if (isa == IUarchTest.ISA.aarch64)
                {
                    sb.AppendLine($"\tgcc -march=armv8.5-a+aes clammicrobench_{isa.ToString()}.c clammicrobench_{isa.ToString()}.s -o cb -static");
                    // hack for stupid compilers that need a ton of flags to do basic things
                    sb.AppendLine("android:");
                    sb.AppendLine("\tclang -march=armv8.3-a -mfpu=neon-fp-armv8 clammicrobench_aarch64.c clammicrobench_aarch64.s -o cb");
                }
                else sb.AppendLine($"\tgcc -pthread clammicrobench_{isa.ToString()}.c clammicrobench_{isa.ToString()}.s -o cb");
            }

            sb.AppendLine("win64:");
            sb.AppendLine($"\tx86_64-w64-mingw32-gcc clammicrobench_{IUarchTest.ISA.amd64.ToString()}.c clammicrobench_{IUarchTest.ISA.amd64.ToString()}.s -o cb.exe");

            sb.AppendLine("clean:");
            sb.AppendLine("\trm clammicrobench_* cb");

            File.WriteAllText(outputDir + "/" + "Makefile", sb.ToString());
        }

        // Adds largely ISA independent initialization code that gives tests a basic foundation,
        // like a pointer chasing array
        static void AddCommonInitCode(StringBuilder sb, IUarchTest test)
        {
            if (test.hasPrepArray)
            {
                    // arrays include a zeroed section of 8192 / sizeof(double) at the end. This may be used in the benchmark to detect
                    // accesses out of the non-zeroed area (eg. end of chasing pointer)
                sb.AppendLine("");
                sb.AppendLine("double dblArr[DATASET_SIZE_DOUBLE / sizeof(double) + 8192 / sizeof(double) ] __attribute__((aligned(64)));");
                sb.AppendLine("uint64_t A[DATASET_SIZE_UINT64 / sizeof(uint64_t)  + 8192 / sizeof(uint64_t) ]  __attribute__((aligned(64)));");                
                sb.AppendLine("");
            }

            sb.AppendLine("int main(int argc, char *argv[]) {");
            sb.AppendLine($"    uint64_t structIterations = {test.Iterations};");                        
            sb.AppendLine("    int nc=1, cid=0;");
            sb.AppendLine("    ");

            if (test.hasPrepArray)
            {
                sb.AppendLine("    uint64_t *ptr = A;");
            }            

            // btb test doesn't use latency array
            if (!test.Prefix.Contains("btb"))
            {
                if(test.hasPrepArray)
                {
                    GenerateLatencyTestArray(sb);
                                        
                    sb.AppendLine("    ");
                    sb.AppendLine("    for (int i = 0; i < DATASET_SIZE_DOUBLE / sizeof(double); i++) { dblArr[i] = i + .1; }");
                    sb.AppendLine("    ");
                }
                
            }
        }

        static void AddCommonEndCode(StringBuilder sb)
        {
            sb.AppendLine("\n    return 0; /* always pass */ \n}");
        }

        static void GenerateLatencyTestArray(StringBuilder sb)
        {
            // Fill list to create random access pattern
            sb.AppendLine("\n    FillPatternArr(A, DATASET_SIZE_UINT64 / sizeof(uint64_t), 8 * 1024);\n");            
        }
    }
}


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
        static string outputDir = "output";

            // default sizes for dataset and strides, in bytes
        static int datasetSize       = 256 * 1024;
        static int datasetStride     = 8 * 1024;
        static int doubleDatasetSize = 256 * 1024;

        static void Main(string[] args)
        {
            List<IUarchTest> tests = new List<IUarchTest>();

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
                //  "datasets" : {                            /* optional, global; values in KiB, unset keys keep their defaults */
                //      "datasetSizeKiB": 64, "datasetStrideKiB": 4, "doubleDatasetSizeKiB": 1024
                //  },
                //  "testName_1" : [                          /* testName_1 needs to be a name of a class within tests/ directory */
                //      { "param1":value, "param2":value, ... }         /* params for 1st instantiation of 'testName_1' */  
                //      { "param1":value, "param2":value, ... }         
                //      ...
                //  ],
                //  "testName_2" : [
                //      { "param1":value, "param2":value, ... }         
                //      ....
                //  ]

            var testClasses = new Dictionary<string, List<Dictionary<string, object>>>();

            using (JsonDocument doc = JsonDocument.Parse(json))
            {
                foreach (JsonProperty section in doc.RootElement.EnumerateObject())
                {
                    if (section.Name.Equals("datasets", StringComparison.OrdinalIgnoreCase))
                    {
                        ApplyDatasets(section.Value);
                    }
                    else
                    {
                        testClasses[section.Name] =
                            section.Value.Deserialize<List<Dictionary<string, object>>>(options);
                    }
                }
            }

            Console.WriteLine($"Datasets: size={datasetSize} B, stride={datasetStride} B, double={doubleDatasetSize} B");


            foreach (var testClass in testClasses)
            {
                string testName = testClass.Key;                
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

        static void ApplyDatasets(JsonElement ds)
        {
            foreach (JsonProperty p in ds.EnumerateObject())
            {
                if (p.Name.Equals("datasetSizeKiB", StringComparison.OrdinalIgnoreCase))
                    datasetSize = KiBToBytes(p);
                else if (p.Name.Equals("datasetStrideKiB", StringComparison.OrdinalIgnoreCase))
                    datasetStride = KiBToBytes(p);
                else if (p.Name.Equals("doubleDatasetSizeKiB", StringComparison.OrdinalIgnoreCase))
                    doubleDatasetSize = KiBToBytes(p);
                else
                    Console.WriteLine($"Unknown key '{p.Name}' in datasets, ignored.");
            }
        }

        static int KiBToBytes(JsonProperty p)
        {
            if (p.Value.ValueKind != JsonValueKind.Number || !p.Value.TryGetInt32(out int kib) || kib <= 0)
                throw new InvalidDataException($"datasets.{p.Name} must be a positive integer (KiB), got {p.Value}");
            return checked(kib * 1024);   // throws OverflowException above ~2 GiB
        }

        static void GenerateCFile(IUarchTest test, IUarchTest.ISA isa)
        {
            StringBuilder sb = new StringBuilder();            
            string commonFunctions = File.ReadAllText(Path.Combine(DataFilesDir, "CommonFunctions.c"));
            sb.AppendLine(commonFunctions);

            
            if (test.SupportsIsa(isa))
            {
                test.GenerateExternLines(sb);            
            }

            if (test.hasPrepArray)
            {
                sb.AppendLine($"\n#define DATASET_SIZE_UINT64 {datasetSize}\n");
                sb.AppendLine($"\n#define DATASET_STRIDE {datasetStride}\n");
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
            
            Directory.CreateDirectory(outputDir + "/" + test.Prefix); // will create directory if doesn't exist
            File.WriteAllText(outputDir + "/" + test.Prefix + "/" + test.Prefix + ".c", sb.ToString());
        }

        static void GenerateAsmFile(IUarchTest test, IUarchTest.ISA isa)
        {            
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
                sb.AppendLine("double dblArr[DATASET_SIZE_DOUBLE / sizeof(double) + DATASET_STRIDE / sizeof(double) ] __attribute__((aligned(64)));");
                sb.AppendLine("uint64_t A[DATASET_SIZE_UINT64 / sizeof(uint64_t)  + DATASET_STRIDE / sizeof(uint64_t) ]  __attribute__((aligned(64)));");                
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

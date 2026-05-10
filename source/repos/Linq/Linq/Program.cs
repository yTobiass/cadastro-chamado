using System;

namespace Linq
{
    internal static class Program
    {
        [STAThread]
        static void Main()
        {
            Console.WriteLine("=== EXEMPLO 1 - Lista em memória ===");
            Exemplo1.Executar();

            Console.WriteLine("\n=== EXEMPLO 2 - MySQL direto ===");
            Exemplo2.Executar();

            Console.WriteLine("\n=== EXEMPLO 2 - Entity Framework ===");
            ExemploEntityFramework.Executar();

            Console.ReadKey();
        }
    }
}
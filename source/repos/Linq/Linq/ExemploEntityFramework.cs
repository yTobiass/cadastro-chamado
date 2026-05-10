using System;
using System.Linq;
using Microsoft.EntityFrameworkCore;

namespace Linq
{
    public class ExemploEntityFramework
    {
        public static void Executar()
        {
            var context = new EscolaContext();

            context.Database.EnsureCreated();

            var aprovados = from aluno in context.Alunos
                            where aluno.Nota > 7
                            orderby aluno.Nota descending
                            select aluno;

            Console.WriteLine("Alunos aprovados (Entity Framework):");
            foreach (var aluno in aprovados)
                Console.WriteLine($"{aluno.Nome} - Nota: {aluno.Nota}");

            context.Dispose();
        }
    }
}
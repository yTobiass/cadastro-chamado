using System;
using System.Collections.Generic;
using System.Linq;

namespace Linq
{
    public class Exemplo1
    {
        public static void Executar()
        {
            List<Aluno> alunos = new List<Aluno>
            {
                new Aluno { Nome = "João",  Idade = 20, Nota = 8.0 },
                new Aluno { Nome = "Maria", Idade = 22, Nota = 9.5 },
                new Aluno { Nome = "Ana",   Idade = 19, Nota = 7.0 },
                new Aluno { Nome = "Pedro", Idade = 23, Nota = 6.7 }
            };

            var aprovados = from aluno in alunos
                            where aluno.Nota > 7
                            orderby aluno.Nota descending
                            select aluno;

            Console.WriteLine("Alunos aprovados:");
            foreach (var aluno in aprovados)
                Console.WriteLine($"{aluno.Nome} - Nota: {aluno.Nota}");
        }
    }
}
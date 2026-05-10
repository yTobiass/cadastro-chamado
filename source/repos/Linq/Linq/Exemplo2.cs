using MySql.Data.MySqlClient;
using MySqlConnector;
using System;
using System.Collections.Generic;
using System.Linq;

namespace Linq
{
    public class Exemplo2
    {
        public static void Executar()
        {
            string connStr = "Server=localhost;Database=Escola;Uid=root;Pwd=;";

            List<Aluno> alunos = new List<Aluno>();

            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();
                string sql = "SELECT nome, idade, nota FROM alunos";
                MySqlCommand cmd = new MySqlCommand(sql, conn);

                using (MySqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        alunos.Add(new Aluno
                        {
                            Nome = reader.GetString("nome"),
                            Idade = reader.GetInt32("idade"),
                            Nota = reader.GetDouble("nota")
                        });
                    }
                }
            }

            var aprovados = from aluno in alunos
                            where aluno.Nota > 7
                            orderby aluno.Nota descending
                            select aluno;

            Console.WriteLine("Alunos aprovados (MySQL direto):");
            foreach (var aluno in aprovados)
                Console.WriteLine($"{aluno.Nome} - Nota: {aluno.Nota}");
        }
    }
}
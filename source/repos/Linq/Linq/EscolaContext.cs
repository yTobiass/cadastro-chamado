using Microsoft.EntityFrameworkCore;
using Pomelo.EntityFrameworkCore.MySql.Infrastructure;

namespace Linq
{
    public class EscolaContext : DbContext
    {
        public DbSet<Aluno> Alunos { get; set; }

        protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        {
            optionsBuilder.UseMySql(
                "Server=localhost;Database=Escola;Uid=root;Pwd=;",
                mySqlOptions => mySqlOptions.ServerVersion(new System.Version(8, 0, 0), ServerType.MySql)
            );
        }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);
            modelBuilder.Entity<Aluno>().HasKey(a => a.Id);
            modelBuilder.Entity<Aluno>().Property(a => a.Nome).IsRequired().HasMaxLength(100);
        }
    }
}
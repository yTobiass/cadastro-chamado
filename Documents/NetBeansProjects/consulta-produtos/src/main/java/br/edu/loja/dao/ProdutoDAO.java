package br.edu.loja.dao;

import br.edu.loja.model.Produto;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

/**
 * DAO — responsável por toda comunicação com o banco de dados.
 *
 * @Repository  → o Spring gerencia este objeto automaticamente.
 * @Autowired   → o Spring injeta o JdbcTemplate declarado no spring-mvc.xml.
 */
@Repository
public class ProdutoDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    /**
     * Busca um produto pelo ID.
     * Retorna null se não encontrar.
     */
    public Produto buscarPorId(Long id) {
        String sql = "SELECT id, nome, descricao, preco FROM produto WHERE id = ?";
        List<Produto> lista = jdbcTemplate.query(sql, new ProdutoRowMapper(), id);
        return lista.isEmpty() ? null : lista.get(0);
    }

    /**
     * RowMapper: converte cada linha do ResultSet em um objeto Produto.
     */
    private static class ProdutoRowMapper implements RowMapper<Produto> {
        @Override
        public Produto mapRow(ResultSet rs, int rowNum) throws SQLException {
            Produto p = new Produto();
            p.setId(rs.getLong("id"));
            p.setNome(rs.getString("nome"));
            p.setDescricao(rs.getString("descricao"));
            p.setPreco(rs.getDouble("preco"));
            return p;
        }
    }
}

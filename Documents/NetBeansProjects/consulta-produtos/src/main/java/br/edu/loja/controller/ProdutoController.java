package br.edu.loja.controller;

import br.edu.loja.dao.ProdutoDAO;
import br.edu.loja.model.Produto;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * CONTROLLER — processa as requisições HTTP e decide qual View exibir.
 *
 * @Controller  → o Spring identifica esta classe como controlador web.
 * @Autowired   → o Spring injeta o ProdutoDAO automaticamente (sem usar "new").
 */
@Controller
public class ProdutoController {

    @Autowired
    private ProdutoDAO produtoDAO;

    /**
     * GET /  →  exibe a página inicial com o formulário de busca.
     */
    @GetMapping("/")
    public String index() {
        return "index"; // → /WEB-INF/views/index.jsp
    }

    /**
     * POST /buscar  →  recebe o ID, consulta o banco e exibe o resultado.
     */
    @PostMapping("/buscar")
    public String buscar(@RequestParam("id") Long id, Model model) {

        Produto produto = produtoDAO.buscarPorId(id);

        if (produto != null) {
            model.addAttribute("produto", produto);
            return "resultado"; // → /WEB-INF/views/resultado.jsp
        } else {
            model.addAttribute("erro", "Produto não encontrado para o ID: " + id);
            return "index";
        }
    }
}

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultado - ${produto.nome}</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .card {
            background: #fff;
            border-radius: 12px;
            padding: 2.5rem;
            width: 100%;
            max-width: 480px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.10);
        }
        .badge {
            display: inline-block; background: #d1fae5; color: #065f46;
            font-size: 0.78rem; font-weight: 600; padding: 0.25rem 0.75rem;
            border-radius: 99px; margin-bottom: 1rem;
        }
        .nome { font-size: 1.4rem; font-weight: 700; color: #111827; margin-bottom: 0.3rem; }
        .preco { font-size: 1.8rem; font-weight: 700; color: #1a73e8; margin-bottom: 1.5rem; }
        hr { border: none; border-top: 1px solid #e5e7eb; margin: 1.2rem 0; }
        .campo {
            display: flex; justify-content: space-between; align-items: flex-start;
            padding: 0.55rem 0; border-bottom: 1px solid #f3f4f6; gap: 1rem;
        }
        .campo:last-of-type { border-bottom: none; }
        .campo-label {
            font-size: 0.82rem; color: #6b7280; font-weight: 600;
            text-transform: uppercase; letter-spacing: 0.04em; white-space: nowrap;
        }
        .campo-valor { font-size: 0.95rem; color: #1f2937; text-align: right; }
        .btn-voltar {
            display: block; margin-top: 1.8rem; text-align: center;
            background: #f3f4f6; color: #374151; text-decoration: none;
            padding: 0.7rem; border-radius: 8px; font-weight: 600; font-size: 0.9rem;
        }
        .btn-voltar:hover { background: #e5e7eb; }
    </style>
</head>
<body>
<div class="card">
    <span class="badge">&#10003; Produto encontrado</span>

    <div class="nome">${produto.nome}</div>
    <div class="preco">
        R$ <fmt:formatNumber value="${produto.preco}" minFractionDigits="2" maxFractionDigits="2" />
    </div>

    <hr>

    <div class="campo">
        <span class="campo-label">ID</span>
        <span class="campo-valor">${produto.id}</span>
    </div>
    <div class="campo">
        <span class="campo-label">Nome</span>
        <span class="campo-valor">${produto.nome}</span>
    </div>
    <div class="campo">
        <span class="campo-label">Descri&ccedil;&atilde;o</span>
        <span class="campo-valor">${produto.descricao}</span>
    </div>
    <div class="campo">
        <span class="campo-label">Pre&ccedil;o</span>
        <span class="campo-valor">
            R$ <fmt:formatNumber value="${produto.preco}" minFractionDigits="2" maxFractionDigits="2" />
        </span>
    </div>

    <a href="${pageContext.request.contextPath}/" class="btn-voltar">&#8592; Nova Consulta</a>
</div>
</body>
</html>

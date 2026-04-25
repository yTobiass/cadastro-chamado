<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Consulta de Produtos</title>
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
            max-width: 420px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.10);
        }
        .logo { font-size: 1.6rem; font-weight: 700; color: #1a73e8; margin-bottom: 0.25rem; }
        .subtitulo { font-size: 0.9rem; color: #6b7280; margin-bottom: 2rem; }
        label { display: block; font-size: 0.85rem; font-weight: 600; color: #374151; margin-bottom: 0.4rem; }
        input[type="number"] {
            width: 100%; padding: 0.65rem 0.9rem;
            border: 1.5px solid #d1d5db; border-radius: 8px;
            font-size: 1rem; outline: none;
        }
        input[type="number"]:focus { border-color: #1a73e8; }
        button {
            margin-top: 1.2rem; width: 100%; padding: 0.75rem;
            background: #1a73e8; color: white; border: none;
            border-radius: 8px; font-size: 1rem; font-weight: 600;
            cursor: pointer;
        }
        button:hover { background: #1558b0; }
        .erro {
            margin-top: 1.2rem; background: #fef2f2;
            border: 1px solid #fca5a5; color: #b91c1c;
            border-radius: 8px; padding: 0.75rem 1rem; font-size: 0.9rem;
        }
    </style>
</head>
<body>
<div class="card">
    <div class="logo">&#128421; Consulta Produtos</div>

    <form action="buscar" method="post">
        <label for="id">C&oacute;digo do Produto (ID)</label>
        <input type="number" id="id" name="id" placeholder="Ex: 1" min="1" required autofocus />
        <button type="submit">&#128269; Buscar Produto</button>
    </form>

    <c:if test="${not empty erro}">
        <div class="erro">&#9888; ${erro}</div>
    </c:if>
</div>
</body>
</html>

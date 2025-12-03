<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.text.NumberFormat,java.util.Locale" %>
<%!
    private Integer getIdUsuario(HttpSession session) {
        Object obj = session.getAttribute("id_usuario");
        if (obj == null) return null;
        try {
            return obj instanceof Number ? ((Number)obj).intValue() : Integer.parseInt(obj.toString());
        } catch (Exception e) { return null; }
    }
%>
<%
    Integer id_usuario = getIdUsuario(session);
    if (id_usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String nombre = (String) session.getAttribute("compra_nombre");
    Double precio = (Double) session.getAttribute("compra_precio");
    Integer cantidad = (Integer) session.getAttribute("compra_cantidad");
    Double total = (Double) session.getAttribute("compra_total");

    if (nombre == null || precio == null || cantidad == null || total == null) {
        response.sendRedirect("eventos.jsp");
        return;
    }

    NumberFormat fmt = NumberFormat.getCurrencyInstance(new Locale("es", "CR"));
    fmt.setCurrency(java.util.Currency.getInstance("CRC"));
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Confirmar Compra - EventosCR</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@500;700;900&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" rel="stylesheet">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@500;700;900&display=swap');
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Space Grotesk',sans-serif; }
        body {
            background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
            color: white; min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px;
        }
        .card {
            background: rgba(255,255,255,0.08); backdrop-filter: blur(25px); border-radius: 40px;
            padding: 50px 40px; max-width: 500px; width: 100%; text-align: center;
            border: 2px solid rgba(0,255,136,0.3); box-shadow: 0 30px 80px rgba(0,0,0,0.6);
            animation: float 6s ease-in-out infinite;
        }
        @keyframes float { 0%,100%{transform:translateY(0)} 50%{transform:translateY(-20px)} }
        h1 {
            font-size: 4.5rem; background: linear-gradient(90deg, #00ff88, #00dbde, #fc00ff);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent; margin-bottom: 40px;
        }
        .info { font-size: 1.6rem; margin: 20px 0; color: #00dbde; }
        .total {
            font-size: 4rem; font-weight: 900; color: #00ff88; margin: 40px 0;
            text-shadow: 0 0 30px rgba(0,255,136,0.8); padding: 25px; background: rgba(0,255,136,0.1);
            border-radius: 25px; border: 3px dashed #00ff88;
        }
        .btn {
            padding: 20px 60px; margin: 20px 10px; border-radius: 50px; font-size: 1.8rem; font-weight: 900;
            text-decoration: none; display: inline-block; width: 80%; transition: all 0.4s; cursor: pointer;
        }
        .btn-comprar {
            background: linear-gradient(45deg, #00ff88, #00dbde); color: black;
            box-shadow: 0 15px 40px rgba(0,255,136,0.5);
        }
        .btn-comprar:hover { transform: scale(1.08); box-shadow: 0 25px 60px rgba(0,255,136,0.7); }
        .btn-cancelar {
            background: linear-gradient(45deg, #ff006e, #ff3388); color: white;
            box-shadow: 0 15px 40px rgba(255,0,110,0.5);
        }
        .btn-cancelar:hover { transform: scale(1.08); box-shadow: 0 25px 60px rgba(255,0,110,0.7); }
    </style>
    <script src="https://cdn.jsdelivr.net/npm/canvas-confetti@1.6.0/dist/confetti.browser.min.js"></script>
</head>
<body>

<div class="card">
    <h1>¡CASI LISTO!</h1>

    <div class="info">Evento: <strong style="color:#fc00ff;"><%= nombre %></strong></div>
    <div class="info">Cantidad: <strong style="color:#00ff88;"><%= cantidad %> entrada(s)</strong></div>
    <div class="info">Precio unitario: <strong style="color:#00dbde;"><%= fmt.format(precio) %></strong></div>

    <div class="total">
        TOTAL A PAGAR<br>
        <%= fmt.format(total) %>
    </div>

    <form action="ConfirmarReservaServlet" method="post">
        <button type="submit" class="btn btn-comprar"
                onclick="confetti({particleCount: 300, spread: 100, origin: { y: 0.6 }})">
            Sí, COMPRAR YA
        </button>
    </form>

    
    <a href="eventos.jsp" class="btn btn-cancelar">
        CANCELAR
    </a>
</div>

</body>
</html>
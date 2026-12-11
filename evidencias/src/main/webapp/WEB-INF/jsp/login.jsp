<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acceso Admin | Ricardo Coronel</title>

    <c:choose>
        <c:when test="${apariencia != null and apariencia.tieneIconoMarca}">
            <link rel="icon" href="${apariencia.iconoMarcaUrl}">
        </c:when>
        <c:otherwise>
            <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Cdefs%3E%3ClinearGradient id='g' x1='0' y1='0' x2='1' y2='1'%3E%3Cstop offset='0%25' stop-color='%2300f0ff'/%3E%3Cstop offset='50%25' stop-color='%238b5cf6'/%3E%3Cstop offset='100%25' stop-color='%23ff1e8e'/%3E%3C/linearGradient%3E%3C/defs%3E%3Crect width='64' height='64' rx='16' fill='url(%23g)'/%3E%3Ctext x='50%25' y='55%25' dominant-baseline='middle' text-anchor='middle' font-family='sans-serif' font-weight='900' font-size='28' fill='%2305070e'%3ERC%3C/text%3E%3C/svg%3E">
        </c:otherwise>
    </c:choose>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@500;700&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Space+Grotesk:wght@600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --bg-void: #04060d;
            --surface-glass: rgba(12, 17, 32, 0.82);
            --neon-cyan: #00f0ff;
            --neon-magenta: #ff1e8e;
            --neon-violet: #8b5cf6;
            --danger: #fb7185;
            --text-primary: #f8fafc;
            --text-secondary: #94a3b8;
            --text-muted: #64748b;
            --border-subtle: rgba(255, 255, 255, 0.09);
            --font-display: "Space Grotesk", "Segoe UI", system-ui, sans-serif;
            --font-sans: "Plus Jakarta Sans", "Segoe UI", system-ui, sans-serif;
            --font-mono: "JetBrains Mono", Consolas, monospace;
        }

        *, *::before, *::after {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: var(--font-sans);
            background-color: var(--bg-void);
            color: var(--text-primary);
            min-height: 100vh;
            display: grid;
            place-items: center;
            padding: 2rem 1.25rem;
            position: relative;
            overflow-x: hidden;
        }

        .bg-ambient {
            position: fixed;
            inset: 0;
            z-index: -2;
            pointer-events: none;
            background:
                radial-gradient(ellipse 55% 45% at 20% 20%, rgba(139, 92, 246, 0.18), transparent 65%),
                radial-gradient(ellipse 50% 45% at 85% 15%, rgba(0, 240, 255, 0.14), transparent 60%),
                radial-gradient(ellipse 50% 45% at 80% 85%, rgba(255, 30, 142, 0.14), transparent 65%),
                var(--bg-void);
        }

        .bg-grid {
            position: fixed;
            inset: 0;
            z-index: -1;
            pointer-events: none;
            background-image:
                linear-gradient(rgba(0, 240, 255, 0.035) 1px, transparent 1px),
                linear-gradient(90deg, rgba(139, 92, 246, 0.035) 1px, transparent 1px);
            background-size: 46px 46px;
            -webkit-mask-image: radial-gradient(ellipse 75% 75% at 50% 50%, #000 30%, transparent 100%);
            mask-image: radial-gradient(ellipse 75% 75% at 50% 50%, #000 30%, transparent 100%);
        }

        .login-card {
            position: relative;
            width: 100%;
            max-width: 440px;
            border-radius: 24px;
            background: var(--surface-glass);
            backdrop-filter: blur(22px);
            -webkit-backdrop-filter: blur(22px);
            border: 1px solid var(--border-subtle);
            box-shadow: 0 28px 70px rgba(0, 0, 0, 0.65);
            overflow: hidden;
            animation: cardIn 0.42s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .login-card::before {
            content: "";
            position: absolute;
            inset: 0;
            border-radius: inherit;
            padding: 1px;
            background: linear-gradient(135deg, rgba(0, 240, 255, 0.55), rgba(139, 92, 246, 0.25), rgba(255, 30, 142, 0.55));
            -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
            -webkit-mask-composite: xor;
            mask-composite: exclude;
            pointer-events: none;
        }

        @keyframes cardIn {
            from { opacity: 0; transform: translateY(18px) scale(0.98); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }

        .login-header {
            padding: 2.25rem 2rem 1.65rem;
            text-align: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.06);
            background: radial-gradient(circle at 50% 0%, rgba(0, 240, 255, 0.09), transparent 70%);
        }

        .brand-icon {
            width: 60px;
            height: 60px;
            margin: 0 auto 1.1rem;
            border-radius: 16px;
            display: grid;
            place-items: center;
            font-family: var(--font-display);
            font-size: 1.4rem;
            font-weight: 800;
            color: #04060d;
            background: linear-gradient(135deg, var(--neon-cyan), var(--neon-violet), var(--neon-magenta));
            box-shadow: 0 0 26px rgba(0, 240, 255, 0.35), 0 0 36px rgba(255, 30, 142, 0.22);
            overflow: hidden;
        }

        .brand-icon.has-image {
            background: #0a0f1f;
            padding: 3px;
            border: 1.5px solid rgba(0, 240, 255, 0.55);
        }

        .brand-icon img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 12px;
            display: block;
        }

        .login-tag {
            font-family: var(--font-mono);
            font-size: 0.68rem;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            color: var(--neon-cyan);
            margin-bottom: 0.45rem;
        }

        .login-header h1 {
            font-family: var(--font-display);
            font-size: 1.55rem;
            font-weight: 700;
            letter-spacing: -0.3px;
            margin-bottom: 0.35rem;
        }

        .login-header p {
            color: var(--text-secondary);
            font-size: 0.88rem;
        }

        .login-body {
            padding: 1.85rem 2rem;
        }

        .alert-error {
            display: flex;
            align-items: center;
            gap: 0.65rem;
            padding: 0.85rem 1rem;
            margin-bottom: 1.35rem;
            border-radius: 12px;
            background: rgba(251, 113, 133, 0.12);
            border: 1px solid rgba(251, 113, 133, 0.38);
            color: #fda4af;
            font-size: 0.86rem;
            font-weight: 600;
        }

        .form-group {
            margin-bottom: 1.25rem;
        }

        .form-label {
            display: block;
            margin-bottom: 0.48rem;
            font-family: var(--font-mono);
            font-size: 0.72rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.9px;
            color: var(--text-secondary);
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            display: grid;
            place-items: center;
            pointer-events: none;
        }

        .form-control {
            width: 100%;
            padding: 0.85rem 2.8rem 0.85rem 2.75rem;
            border-radius: 12px;
            background: rgba(5, 8, 18, 0.85);
            border: 1.5px solid rgba(255, 255, 255, 0.1);
            color: var(--text-primary);
            font-size: 0.94rem;
            font-family: inherit;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }

        .form-control::placeholder {
            color: var(--text-muted);
        }

        .form-control:focus {
            outline: none;
            border-color: var(--neon-cyan);
            box-shadow: 0 0 0 3px rgba(0, 240, 255, 0.16);
        }

        .toggle-pass {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            background: transparent;
            border: none;
            color: var(--text-muted);
            cursor: pointer;
            padding: 6px;
            border-radius: 8px;
            display: grid;
            place-items: center;
            transition: color 0.2s ease;
        }

        .toggle-pass:hover {
            color: var(--neon-cyan);
        }

        .btn-submit {
            width: 100%;
            padding: 0.9rem 1.2rem;
            margin-top: 0.5rem;
            border: none;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--neon-cyan) 0%, #38bdf8 100%);
            color: #030712;
            font-family: var(--font-display);
            font-size: 0.95rem;
            font-weight: 800;
            letter-spacing: 0.6px;
            text-transform: uppercase;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.55rem;
            box-shadow: 0 0 26px rgba(0, 240, 255, 0.35);
            transition: transform 0.22s ease, box-shadow 0.22s ease;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 36px rgba(0, 240, 255, 0.58);
        }

        .login-footer {
            padding: 1.2rem 2rem 1.5rem;
            text-align: center;
            border-top: 1px solid rgba(255, 255, 255, 0.06);
            background: rgba(4, 6, 13, 0.45);
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            color: var(--text-secondary);
            font-size: 0.86rem;
            font-weight: 600;
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .back-link:hover {
            color: var(--neon-cyan);
        }
    </style>
</head>
<body>

<div class="bg-ambient" aria-hidden="true"></div>
<div class="bg-grid" aria-hidden="true"></div>

<div class="login-card">
    <div class="login-header">
        <div class="brand-icon ${apariencia != null and apariencia.tieneIconoMarca ? 'has-image' : ''}">
            <c:choose>
                <c:when test="${apariencia != null and apariencia.tieneIconoMarca}">
                    <img src="${apariencia.iconoMarcaUrl}" alt="Icono de Ricardo Coronel" />
                </c:when>
                <c:otherwise>
                    RC
                </c:otherwise>
            </c:choose>
        </div>
        <div class="login-tag">AUTH.GATEWAY // ADMIN</div>
        <h1>Panel Administrativo</h1>
        <p>Gestiona tus evidencias, foto de perfil e icono</p>
    </div>

    <div class="login-body">
        <c:if test="${not empty error}">
            <div class="alert-error" role="alert">
                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                <span><c:out value="${error}" /></span>
            </div>
        </c:if>

        <form action="/login" method="POST">
            <div class="form-group">
                <label class="form-label" for="correo">Correo Electrónico</label>
                <div class="input-wrapper">
                    <span class="input-icon">
                        <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                    </span>
                    <input type="email"
                           id="correo"
                           name="correo"
                           class="form-control"
                           placeholder="admin@portafolio.com"
                           value="${fn:escapeXml(correoIngresado != null ? correoIngresado : '')}"
                           required
                           autofocus />
                </div>
            </div>

            <div class="form-group">
                <label class="form-label" for="password">Contraseña</label>
                <div class="input-wrapper">
                    <span class="input-icon">
                        <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                    </span>
                    <input type="password"
                           id="password"
                           name="password"
                           class="form-control"
                           placeholder="••••••••"
                           required />
                    <button type="button" class="toggle-pass" onclick="togglePassword()" aria-label="Mostrar u ocultar contraseña">
                        <svg id="eyeIcon" width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>
                    </button>
                </div>
            </div>

            <button type="submit" class="btn-submit">
                <span>Acceder al Panel</span>
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
            </button>
        </form>
    </div>

    <div class="login-footer">
        <a href="/" class="back-link">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><line x1="19" y1="12" x2="5" y2="12"></line><polyline points="12 19 5 12 12 5"></polyline></svg>
            Volver al portafolio público
        </a>
    </div>
</div>

<script>
    function togglePassword() {
        const input = document.getElementById('password');
        input.type = input.type === 'password' ? 'text' : 'password';
    }
</script>

</body>
</html>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin | Ricardo Coronel</title>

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
            --bg-deep: #070b16;
            --surface-glass: rgba(12, 17, 32, 0.78);
            --surface-solid: #0b1020;

            --neon-cyan: #00f0ff;
            --neon-cyan-dim: rgba(0, 240, 255, 0.14);
            --neon-magenta: #ff1e8e;
            --neon-magenta-dim: rgba(255, 30, 142, 0.14);
            --neon-violet: #8b5cf6;
            --neon-violet-dim: rgba(139, 92, 246, 0.16);
            --neon-green: #10f5a0;
            --danger: #fb7185;

            --text-primary: #f8fafc;
            --text-secondary: #94a3b8;
            --text-muted: #64748b;

            --border-subtle: rgba(255, 255, 255, 0.08);
            --radius-sm: 10px;
            --radius-md: 16px;
            --radius-lg: 22px;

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
            padding-bottom: 4.5rem;
            line-height: 1.55;
        }

        .bg-ambient {
            position: fixed;
            inset: 0;
            z-index: -2;
            pointer-events: none;
            background:
                radial-gradient(ellipse 60% 45% at 10% 5%, rgba(139, 92, 246, 0.15), transparent 65%),
                radial-gradient(ellipse 55% 45% at 92% 8%, rgba(0, 240, 255, 0.12), transparent 60%),
                radial-gradient(ellipse 50% 40% at 75% 95%, rgba(255, 30, 142, 0.10), transparent 65%),
                var(--bg-void);
        }

        .bg-grid {
            position: fixed;
            inset: 0;
            z-index: -1;
            pointer-events: none;
            background-image:
                linear-gradient(rgba(0, 240, 255, 0.03) 1px, transparent 1px),
                linear-gradient(90deg, rgba(139, 92, 246, 0.03) 1px, transparent 1px);
            background-size: 48px 48px;
            -webkit-mask-image: radial-gradient(ellipse 85% 75% at 50% 20%, #000 35%, transparent 100%);
            mask-image: radial-gradient(ellipse 85% 75% at 50% 20%, #000 35%, transparent 100%);
        }

        a {
            color: inherit;
            text-decoration: none;
        }

        button {
            font-family: inherit;
        }

        /* ==================== TOPBAR ==================== */
        .topbar {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(4, 6, 13, 0.84);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.07);
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.45);
        }

        .topbar::after {
            content: "";
            position: absolute;
            left: 0;
            right: 0;
            bottom: -1px;
            height: 1px;
            background: linear-gradient(90deg, transparent, rgba(0, 240, 255, 0.45), rgba(255, 30, 142, 0.35), transparent);
        }

        .topbar-inner {
            max-width: 1320px;
            margin: 0 auto;
            padding: 0.85rem 1.5rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .brand {
            display: inline-flex;
            align-items: center;
            gap: 0.85rem;
        }

        .brand-icon {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            display: grid;
            place-items: center;
            font-family: var(--font-display);
            font-weight: 800;
            font-size: 1.05rem;
            color: #04060d;
            background: linear-gradient(135deg, var(--neon-cyan), var(--neon-violet), var(--neon-magenta));
            box-shadow: 0 0 18px rgba(0, 240, 255, 0.32);
            overflow: hidden;
            flex-shrink: 0;
        }

        .brand-icon.has-image {
            background: #0a0f1f;
            padding: 2px;
            border: 1.5px solid rgba(0, 240, 255, 0.55);
        }

        .brand-icon img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 9px;
            display: block;
        }

        .brand-title {
            font-family: var(--font-display);
            font-weight: 700;
            font-size: 1rem;
            letter-spacing: 0.6px;
            text-transform: uppercase;
        }

        .brand-sub {
            display: block;
            font-family: var(--font-mono);
            font-size: 0.68rem;
            font-weight: 700;
            letter-spacing: 1.2px;
            color: var(--neon-cyan);
            text-transform: uppercase;
        }

        .topbar-actions {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            flex-wrap: wrap;
        }

        .user-pill {
            display: inline-flex;
            align-items: center;
            gap: 0.65rem;
            padding: 0.42rem 0.9rem;
            border-radius: 999px;
            background: rgba(15, 22, 41, 0.9);
            border: 1px solid var(--border-subtle);
            font-size: 0.84rem;
            font-weight: 600;
        }

        .role-badge {
            font-family: var(--font-mono);
            font-size: 0.68rem;
            font-weight: 700;
            padding: 0.18rem 0.55rem;
            border-radius: 999px;
            background: var(--neon-cyan-dim);
            color: var(--neon-cyan);
            border: 1px solid rgba(0, 240, 255, 0.3);
        }

        .btn-topbar {
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            padding: 0.56rem 0.95rem;
            border-radius: 10px;
            font-size: 0.84rem;
            font-weight: 700;
            transition: all 0.2s ease;
        }

        .btn-public {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid var(--border-subtle);
            color: var(--text-primary);
        }

        .btn-public:hover {
            border-color: var(--neon-cyan);
            color: var(--neon-cyan);
            background: var(--neon-cyan-dim);
        }

        .btn-logout {
            background: rgba(251, 113, 133, 0.1);
            border: 1px solid rgba(251, 113, 133, 0.34);
            color: #fda4af;
        }

        .btn-logout:hover {
            background: rgba(251, 113, 133, 0.2);
            color: #fff;
        }

        /* ==================== CONTAINER ==================== */
        .container {
            max-width: 1320px;
            margin: 2rem auto 0;
            padding: 0 1.5rem;
        }

        /* ==================== ALERTS ==================== */
        .alert {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            padding: 1rem 1.25rem;
            margin-bottom: 1.5rem;
            border-radius: var(--radius-md);
            font-size: 0.9rem;
            font-weight: 600;
            backdrop-filter: blur(12px);
            animation: slideDown 0.3s ease;
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-8px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .alert-success {
            background: rgba(16, 245, 160, 0.12);
            border: 1px solid rgba(16, 245, 160, 0.38);
            color: #6ee7b7;
        }

        .alert-error {
            background: rgba(251, 113, 133, 0.12);
            border: 1px solid rgba(251, 113, 133, 0.4);
            color: #fda4af;
        }

        .alert-close {
            background: none;
            border: none;
            color: inherit;
            font-size: 1.1rem;
            cursor: pointer;
            opacity: 0.75;
        }

        .alert-close:hover {
            opacity: 1;
        }

        /* ==================== METRICS ==================== */
        .metrics-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 1rem;
            margin-bottom: 1.75rem;
        }

        .metric-card {
            background: var(--surface-glass);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 1.2rem 1.3rem;
            display: flex;
            align-items: center;
            gap: 1rem;
            backdrop-filter: blur(16px);
            transition: transform 0.22s ease, border-color 0.22s ease;
        }

        .metric-card:hover {
            transform: translateY(-2px);
            border-color: rgba(0, 240, 255, 0.3);
        }

        .metric-icon {
            width: 46px;
            height: 46px;
            border-radius: 12px;
            display: grid;
            place-items: center;
            flex-shrink: 0;
        }

        .metric-icon.cyan {
            background: var(--neon-cyan-dim);
            color: var(--neon-cyan);
            border: 1px solid rgba(0, 240, 255, 0.3);
        }

        .metric-icon.magenta {
            background: var(--neon-magenta-dim);
            color: var(--neon-magenta);
            border: 1px solid rgba(255, 30, 142, 0.3);
        }

        .metric-icon.violet {
            background: var(--neon-violet-dim);
            color: #c4b5fd;
            border: 1px solid rgba(139, 92, 246, 0.32);
        }

        .metric-icon.green {
            background: rgba(16, 245, 160, 0.12);
            color: var(--neon-green);
            border: 1px solid rgba(16, 245, 160, 0.3);
        }

        .metric-info h4 {
            font-family: var(--font-mono);
            font-size: 0.7rem;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: var(--text-muted);
            margin-bottom: 0.2rem;
        }

        .metric-value {
            font-family: var(--font-display);
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--text-primary);
            line-height: 1.15;
        }

        /* ==================== WORKSPACE TABS ==================== */
        .workspace-nav {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .dash-tabs {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 5px;
            border-radius: 14px;
            background: rgba(12, 17, 32, 0.9);
            border: 1px solid var(--border-subtle);
        }

        .dash-tab {
            display: inline-flex;
            align-items: center;
            gap: 0.55rem;
            padding: 0.68rem 1.25rem;
            border-radius: 10px;
            border: 1px solid transparent;
            background: transparent;
            color: var(--text-secondary);
            font-family: var(--font-display);
            font-size: 0.88rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.22s ease;
        }

        .dash-tab:hover {
            color: var(--text-primary);
            background: rgba(255, 255, 255, 0.04);
        }

        .dash-tab.active {
            color: var(--text-primary);
            background: linear-gradient(180deg, rgba(0, 240, 255, 0.16), rgba(0, 240, 255, 0.05));
            border-color: rgba(0, 240, 255, 0.45);
            box-shadow: 0 0 18px rgba(0, 240, 255, 0.16);
        }

        .dash-tab.magenta-active.active {
            background: linear-gradient(180deg, rgba(255, 30, 142, 0.18), rgba(139, 92, 246, 0.06));
            border-color: rgba(255, 30, 142, 0.5);
            box-shadow: 0 0 20px rgba(255, 30, 142, 0.18);
        }

        .tab-panel {
            display: none;
            animation: fadeUp 0.3s ease;
        }

        .tab-panel.active {
            display: block;
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ==================== ACTIONS BAR & BUTTONS ==================== */
        .actions-bar {
            background: var(--surface-glass);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 1.1rem 1.35rem;
            margin-bottom: 1.25rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .search-box {
            position: relative;
            flex: 1;
            min-width: 240px;
        }

        .search-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--neon-cyan);
            display: grid;
            place-items: center;
        }

        .search-input {
            width: 100%;
            padding: 0.74rem 1rem 0.74rem 2.6rem;
            border-radius: 10px;
            background: rgba(5, 8, 18, 0.82);
            border: 1.5px solid rgba(255, 255, 255, 0.1);
            color: var(--text-primary);
            font-size: 0.9rem;
            font-family: inherit;
            outline: none;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }

        .search-input::placeholder {
            color: var(--text-muted);
        }

        .search-input:focus {
            border-color: var(--neon-cyan);
            box-shadow: 0 0 0 3px rgba(0, 240, 255, 0.14);
        }

        .actions-right {
            display: flex;
            align-items: center;
            gap: 0.7rem;
            flex-wrap: wrap;
        }

        .btn-primary {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            padding: 0.75rem 1.3rem;
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--neon-cyan) 0%, #38bdf8 100%);
            color: #030712;
            font-family: var(--font-display);
            font-size: 0.88rem;
            font-weight: 800;
            cursor: pointer;
            box-shadow: 0 0 22px rgba(0, 240, 255, 0.3);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 32px rgba(0, 240, 255, 0.52);
        }

        .btn-magenta {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            padding: 0.75rem 1.3rem;
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--neon-magenta) 0%, var(--neon-violet) 100%);
            color: #fff;
            font-family: var(--font-display);
            font-size: 0.88rem;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 0 22px rgba(255, 30, 142, 0.3);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .btn-magenta:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 32px rgba(255, 30, 142, 0.52);
        }

        .btn-secondary {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.45rem;
            padding: 0.72rem 1.15rem;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.14);
            color: var(--text-primary);
            font-size: 0.86rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-secondary:hover {
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(255, 255, 255, 0.28);
        }

        .btn-danger-outline {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.45rem;
            padding: 0.72rem 1.1rem;
            border-radius: 10px;
            background: rgba(251, 113, 133, 0.1);
            border: 1px solid rgba(251, 113, 133, 0.35);
            color: #fda4af;
            font-size: 0.85rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-danger-outline:hover {
            background: rgba(251, 113, 133, 0.2);
            color: #fff;
        }

        /* ==================== DATA TABLE ==================== */
        .table-card {
            background: var(--surface-glass);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            overflow: hidden;
            backdrop-filter: blur(18px);
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
            font-size: 0.9rem;
        }

        thead {
            background: rgba(6, 10, 22, 0.9);
            border-bottom: 1px solid rgba(0, 240, 255, 0.2);
        }

        th {
            padding: 1rem 1.25rem;
            font-family: var(--font-mono);
            font-size: 0.72rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.9px;
            color: var(--text-muted);
            white-space: nowrap;
        }

        tbody tr {
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            transition: background 0.16s ease;
        }

        tbody tr:hover {
            background: rgba(0, 240, 255, 0.04);
        }

        td {
            padding: 1.05rem 1.25rem;
            vertical-align: middle;
        }

        .semana-badge {
            display: inline-block;
            padding: 0.32rem 0.72rem;
            border-radius: 8px;
            background: var(--neon-violet-dim);
            border: 1px solid rgba(139, 92, 246, 0.35);
            color: #ddd6fe;
            font-family: var(--font-mono);
            font-size: 0.76rem;
            font-weight: 700;
            white-space: nowrap;
        }

        .evidencia-titulo {
            font-family: var(--font-display);
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 0.22rem;
        }

        .evidencia-desc {
            color: var(--text-secondary);
            font-size: 0.84rem;
            line-height: 1.45;
            max-width: 460px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .file-link {
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
            padding: 0.4rem 0.75rem;
            border-radius: 8px;
            font-family: var(--font-mono);
            font-size: 0.76rem;
            font-weight: 700;
            background: rgba(0, 240, 255, 0.1);
            color: var(--neon-cyan);
            border: 1px solid rgba(0, 240, 255, 0.28);
            white-space: nowrap;
            transition: all 0.2s ease;
        }

        .file-link:hover {
            background: var(--neon-cyan);
            color: #030712;
        }

        .file-link.apk {
            background: rgba(52, 211, 153, 0.12);
            color: #34d399;
            border-color: rgba(52, 211, 153, 0.35);
        }

        .file-link.apk:hover {
            background: #34d399;
            color: #030712;
        }

        .file-link.zip {
            background: rgba(251, 191, 36, 0.12);
            color: #fbbf24;
            border-color: rgba(251, 191, 36, 0.38);
        }

        .file-link.zip:hover {
            background: #fbbf24;
            color: #030712;
        }

        .file-link.rar {
            background: rgba(192, 132, 252, 0.14);
            color: #c084fc;
            border-color: rgba(192, 132, 252, 0.4);
        }

        .file-link.rar:hover {
            background: #c084fc;
            color: #030712;
        }

        .file-link.empty {
            background: transparent;
            color: var(--text-muted);
            border: 1px dashed rgba(255, 255, 255, 0.16);
        }

        .table-actions {
            display: flex;
            align-items: center;
            justify-content: flex-end;
            gap: 0.5rem;
            white-space: nowrap;
        }

        .btn-action {
            display: inline-flex;
            align-items: center;
            gap: 0.35rem;
            padding: 0.46rem 0.8rem;
            border-radius: 8px;
            font-size: 0.8rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-action.edit {
            background: rgba(0, 240, 255, 0.1);
            color: var(--neon-cyan);
            border: 1px solid rgba(0, 240, 255, 0.3);
        }

        .btn-action.edit:hover {
            background: var(--neon-cyan);
            color: #030712;
        }

        .btn-action.delete {
            background: rgba(251, 113, 133, 0.1);
            color: #fda4af;
            border: 1px solid rgba(251, 113, 133, 0.32);
        }

        .btn-action.delete:hover {
            background: #e11d48;
            color: #fff;
            border-color: #e11d48;
        }

        .empty-row {
            text-align: center;
            padding: 3.5rem 1rem !important;
            color: var(--text-secondary);
        }

        /* ==================== IDENTIDAD VISUAL STUDIO ==================== */
        .identity-intro {
            background: linear-gradient(135deg, rgba(0, 240, 255, 0.08), rgba(255, 30, 142, 0.08));
            border: 1px solid rgba(0, 240, 255, 0.24);
            border-radius: var(--radius-md);
            padding: 1.15rem 1.4rem;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .identity-intro h2 {
            font-family: var(--font-display);
            font-size: 1.15rem;
            margin-bottom: 0.2rem;
        }

        .identity-intro p {
            color: var(--text-secondary);
            font-size: 0.86rem;
        }

        .identity-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 1.5rem;
        }

        .visual-card {
            position: relative;
            background: var(--surface-glass);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: 1.75rem;
            backdrop-filter: blur(20px);
            display: flex;
            flex-direction: column;
            gap: 1.35rem;
        }

        .visual-card::before {
            content: "";
            position: absolute;
            inset: 0;
            border-radius: inherit;
            padding: 1px;
            background: linear-gradient(135deg, rgba(0, 240, 255, 0.4), transparent 55%, rgba(255, 30, 142, 0.4));
            -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
            -webkit-mask-composite: xor;
            mask-composite: exclude;
            pointer-events: none;
        }

        .visual-card-header {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 1rem;
        }

        .visual-card-header h3 {
            font-family: var(--font-display);
            font-size: 1.18rem;
            margin-bottom: 0.25rem;
        }

        .visual-card-header p {
            color: var(--text-secondary);
            font-size: 0.85rem;
        }

        .status-chip {
            font-family: var(--font-mono);
            font-size: 0.7rem;
            font-weight: 700;
            padding: 0.28rem 0.65rem;
            border-radius: 999px;
            white-space: nowrap;
        }

        .status-chip.custom {
            background: rgba(16, 245, 160, 0.14);
            border: 1px solid rgba(16, 245, 160, 0.35);
            color: var(--neon-green);
        }

        .status-chip.default {
            background: rgba(139, 92, 246, 0.15);
            border: 1px solid rgba(139, 92, 246, 0.35);
            color: #c4b5fd;
        }

        /* Live Preview Stages */
        .preview-stage {
            border-radius: 16px;
            background:
                radial-gradient(circle at 50% 25%, rgba(255, 30, 142, 0.12), transparent 65%),
                rgba(4, 6, 13, 0.88);
            border: 1px solid rgba(255, 255, 255, 0.07);
            padding: 1.65rem;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 225px;
            gap: 0.85rem;
        }

        .live-profile-frame {
            width: 158px;
            height: 158px;
            border-radius: 22px;
            padding: 3px;
            background: linear-gradient(135deg, var(--neon-magenta), var(--neon-violet), var(--neon-cyan));
            box-shadow: 0 0 28px rgba(255, 30, 142, 0.34), 0 0 38px rgba(0, 240, 255, 0.14);
        }

        .live-profile-inner {
            width: 100%;
            height: 100%;
            border-radius: 19px;
            background: #070b16;
            display: grid;
            place-items: center;
            overflow: hidden;
        }

        .live-profile-inner img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        .live-monogram-lg {
            font-family: var(--font-display);
            font-size: 3.1rem;
            font-weight: 700;
            color: var(--neon-cyan);
            text-shadow: 0 0 20px rgba(0, 240, 255, 0.5);
        }

        /* Navbar Mockup Preview */
        .navbar-mockup {
            width: 100%;
            max-width: 390px;
            padding: 0.9rem 1.15rem;
            border-radius: 14px;
            background: rgba(7, 11, 22, 0.96);
            border: 1px solid rgba(0, 240, 255, 0.25);
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.5);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 0.8rem;
        }

        .mockup-brand {
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .mockup-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: grid;
            place-items: center;
            font-family: var(--font-display);
            font-weight: 800;
            font-size: 1.1rem;
            color: #04060d;
            background: linear-gradient(135deg, var(--neon-cyan), var(--neon-violet), var(--neon-magenta));
            box-shadow: 0 0 18px rgba(0, 240, 255, 0.35);
            overflow: hidden;
            flex-shrink: 0;
        }

        .mockup-icon.has-image {
            background: #0a0f1f;
            padding: 2px;
            border: 1.5px solid rgba(0, 240, 255, 0.55);
        }

        .mockup-icon img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 9px;
            display: block;
        }

        .mockup-text strong {
            display: block;
            font-family: var(--font-display);
            font-size: 0.88rem;
            letter-spacing: 0.7px;
            text-transform: uppercase;
        }

        .mockup-text span {
            font-family: var(--font-mono);
            font-size: 0.62rem;
            color: var(--neon-cyan);
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .mockup-pill {
            font-family: var(--font-mono);
            font-size: 0.62rem;
            padding: 0.3rem 0.55rem;
            border-radius: 7px;
            background: var(--neon-cyan);
            color: #030712;
            font-weight: 800;
        }

        .preview-caption {
            font-family: var(--font-mono);
            font-size: 0.74rem;
            color: var(--text-muted);
            text-align: center;
        }

        /* Dropzone */
        .dropzone {
            position: relative;
            border: 1.5px dashed rgba(0, 240, 255, 0.35);
            border-radius: 14px;
            padding: 1.25rem 1rem;
            text-align: center;
            background: rgba(5, 8, 18, 0.7);
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .dropzone:hover,
        .dropzone.dragover {
            border-color: var(--neon-cyan);
            background: rgba(0, 240, 255, 0.08);
        }

        .dropzone input[type="file"] {
            position: absolute;
            inset: 0;
            opacity: 0;
            cursor: pointer;
            width: 100%;
            height: 100%;
        }

        .dropzone-title {
            font-weight: 700;
            font-size: 0.9rem;
            color: var(--text-primary);
            margin-bottom: 0.25rem;
        }

        .dropzone-sub {
            font-family: var(--font-mono);
            font-size: 0.72rem;
            color: var(--text-muted);
        }

        .file-feedback {
            font-family: var(--font-mono);
            font-size: 0.75rem;
            min-height: 1.15rem;
            margin-top: 0.45rem;
        }

        .file-feedback.ok {
            color: var(--neon-green);
        }

        .file-feedback.err {
            color: #fda4af;
        }

        .visual-actions {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 0.75rem;
            flex-wrap: wrap;
        }

        /* ==================== MODALS ==================== */
        .modal-overlay {
            position: fixed;
            inset: 0;
            background: rgba(2, 4, 10, 0.82);
            backdrop-filter: blur(8px);
            z-index: 1000;
            display: none;
            place-items: center;
            padding: 1rem;
        }

        .modal-overlay.active {
            display: grid;
        }

        .modal-content {
            width: 100%;
            max-width: 560px;
            border-radius: var(--radius-lg);
            background: #0a1022;
            border: 1px solid rgba(0, 240, 255, 0.32);
            box-shadow: 0 28px 70px rgba(0, 0, 0, 0.7);
            overflow: hidden;
            animation: fadeUp 0.22s ease;
        }

        .modal-header {
            padding: 1.2rem 1.5rem;
            background: rgba(15, 22, 44, 0.95);
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .modal-header h3 {
            font-family: var(--font-display);
            font-size: 1.12rem;
            font-weight: 700;
        }

        .modal-close-btn {
            background: rgba(255, 255, 255, 0.06);
            border: 1px solid rgba(255, 255, 255, 0.12);
            color: var(--text-primary);
            width: 32px;
            height: 32px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1rem;
            display: grid;
            place-items: center;
        }

        .modal-close-btn:hover {
            background: rgba(255, 30, 142, 0.22);
            border-color: var(--neon-magenta);
        }

        .modal-body {
            padding: 1.5rem;
        }

        .form-group {
            margin-bottom: 1.15rem;
        }

        .form-label {
            display: block;
            margin-bottom: 0.42rem;
            font-family: var(--font-mono);
            font-size: 0.72rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.7px;
            color: var(--text-secondary);
        }

        .form-control {
            width: 100%;
            padding: 0.75rem 0.95rem;
            border-radius: 10px;
            background: rgba(4, 6, 13, 0.9);
            border: 1.5px solid rgba(255, 255, 255, 0.12);
            color: var(--text-primary);
            font-size: 0.9rem;
            font-family: inherit;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--neon-cyan);
            box-shadow: 0 0 0 3px rgba(0, 240, 255, 0.14);
        }

        textarea.form-control {
            resize: vertical;
            min-height: 92px;
        }

        .file-hint {
            display: block;
            margin-top: 0.38rem;
            font-size: 0.78rem;
            color: var(--text-muted);
        }

        .modal-footer {
            padding: 1.05rem 1.5rem;
            background: rgba(6, 10, 22, 0.85);
            border-top: 1px solid var(--border-subtle);
            display: flex;
            align-items: center;
            justify-content: flex-end;
            gap: 0.65rem;
        }

        /* ==================== RESPONSIVE ==================== */
        @media (max-width: 1000px) {
            .metrics-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
            .identity-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 680px) {
            .metrics-grid {
                grid-template-columns: 1fr;
            }
            .dash-tabs {
                width: 100%;
            }
            .dash-tab {
                flex: 1;
                justify-content: center;
                padding: 0.65rem 0.75rem;
                font-size: 0.82rem;
            }
            .actions-bar {
                flex-direction: column;
                align-items: stretch;
            }
            .actions-right {
                width: 100%;
            }
            .actions-right > * {
                flex: 1;
            }
        }
    </style>
</head>
<body>

<div class="bg-ambient" aria-hidden="true"></div>
<div class="bg-grid" aria-hidden="true"></div>

<!-- ==================== TOPBAR ==================== -->
<header class="topbar">
    <div class="topbar-inner">
        <a href="/" class="brand">
            <div class="brand-icon ${apariencia != null and apariencia.tieneIconoMarca ? 'has-image' : ''}">
                <c:choose>
                    <c:when test="${apariencia != null and apariencia.tieneIconoMarca}">
                        <img src="${apariencia.iconoMarcaUrl}" alt="Icono superior" />
                    </c:when>
                    <c:otherwise>
                        RC
                    </c:otherwise>
                </c:choose>
            </div>
            <div>
                <span class="brand-title">Ricardo Coronel</span>
                <span class="brand-sub">Admin Command Center</span>
            </div>
        </a>

        <div class="topbar-actions">
            <div class="user-pill">
                <span><c:out value="${usuario != null ? usuario.nombre : 'Administrador'}" /></span>
                <span class="role-badge"><c:out value="${usuario != null ? usuario.rol : 'ADMIN'}" /></span>
            </div>

            <a href="/" class="btn-topbar btn-public" target="_blank" rel="noopener noreferrer">
                Ver Portafolio ↗
            </a>

            <a href="/logout" class="btn-topbar btn-logout">
                Cerrar Sesión
            </a>
        </div>
    </div>
</header>

<!-- ==================== MAIN CONTENT ==================== -->
<main class="container">

    <!-- Flash messages -->
    <c:if test="${not empty mensajeExito}">
        <div class="alert alert-success" role="status">
            <span>✓ <c:out value="${mensajeExito}" /></span>
            <button type="button" class="alert-close" onclick="this.parentElement.remove()" aria-label="Cerrar aviso">✕</button>
        </div>
    </c:if>

    <c:if test="${not empty mensajeError}">
        <div class="alert alert-error" role="alert">
            <span>⚠ <c:out value="${mensajeError}" /></span>
            <button type="button" class="alert-close" onclick="this.parentElement.remove()" aria-label="Cerrar error">✕</button>
        </div>
    </c:if>

    <!-- KPI Metrics -->
    <section class="metrics-grid">
        <div class="metric-card">
            <div class="metric-icon cyan">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline></svg>
            </div>
            <div class="metric-info">
                <h4>Total Evidencias</h4>
                <div class="metric-value">${fn:length(evidencias)}</div>
            </div>
        </div>

        <div class="metric-card">
            <div class="metric-icon magenta">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
            </div>
            <div class="metric-info">
                <h4>Semanas Activas</h4>
                <div class="metric-value">${totalSemanas}</div>
            </div>
        </div>

        <div class="metric-card">
            <div class="metric-icon violet">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect><circle cx="8.5" cy="8.5" r="1.5"></circle><polyline points="21 15 16 10 5 21"></polyline></svg>
            </div>
            <div class="metric-info">
                <h4>Foto &amp; Icono</h4>
                <div class="metric-value" style="font-size: 1.05rem;">
                    <c:choose>
                        <c:when test="${apariencia != null and apariencia.tieneFotoPerfil and apariencia.tieneIconoMarca}">2 / 2 Activos</c:when>
                        <c:when test="${apariencia != null and (apariencia.tieneFotoPerfil or apariencia.tieneIconoMarca)}">1 / 2 Activo</c:when>
                        <c:otherwise>Monograma RC</c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <div class="metric-card">
            <div class="metric-icon green">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path><polyline points="22 4 12 14.01 9 11.01"></polyline></svg>
            </div>
            <div class="metric-info">
                <h4>Persistencia BD</h4>
                <div class="metric-value" style="font-size: 1.05rem; color: var(--neon-green);">Conectado</div>
            </div>
        </div>
    </section>

    <!-- Workspace Tab Switcher -->
    <div class="workspace-nav">
        <div class="dash-tabs" role="tablist">
            <button type="button"
                    id="dashTabEvidencias"
                    class="dash-tab ${tabActiva ne 'identidad' ? 'active' : ''}"
                    onclick="cambiarTabDashboard('evidencias')">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"></path></svg>
                Gestión de Evidencias
            </button>
            <button type="button"
                    id="dashTabIdentidad"
                    class="dash-tab magenta-active ${tabActiva eq 'identidad' ? 'active' : ''}"
                    onclick="cambiarTabDashboard('identidad')">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect><circle cx="8.5" cy="8.5" r="1.5"></circle><polyline points="21 15 16 10 5 21"></polyline></svg>
                Foto de Perfil e Icono
            </button>
        </div>
    </div>

    <!-- ==================== PANEL 1: EVIDENCIAS ==================== -->
    <div id="panelEvidencias" class="tab-panel ${tabActiva ne 'identidad' ? 'active' : ''}">
        <section class="actions-bar">
            <div class="search-box">
                <span class="search-icon">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
                </span>
                <input type="text"
                       id="searchInput"
                       class="search-input"
                       placeholder="Buscar por título, descripción o semana..."
                       oninput="filtrarTabla()" />
            </div>

            <div class="actions-right">
                <button type="button" class="btn-magenta" onclick="cambiarTabDashboard('identidad')">
                    Personalizar Foto / Icono
                </button>
                <button type="button" class="btn-primary" onclick="abrirModalCrear()">
                    + Nueva Evidencia
                </button>
            </div>
        </section>

        <section class="table-card">
            <div class="table-responsive">
                <table id="tablaEvidencias">
                    <thead>
                        <tr>
                            <th style="width: 120px;">Semana</th>
                            <th>Título y Descripción</th>
                            <th style="width: 170px;">Archivo Adjunto</th>
                            <th style="width: 180px; text-align: right;">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty evidencias}">
                                <tr>
                                    <td colspan="4" class="empty-row">
                                        <strong>No hay evidencias registradas</strong>
                                        <p style="margin-top: 6px; font-size: 0.86rem; color: var(--text-muted);">
                                            Haz clic en "+ Nueva Evidencia" para registrar tu primera actividad.
                                        </p>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${evidencias}" var="e">
                                    <tr class="fila-evidencia"
                                        data-semana="${fn:escapeXml(fn:toLowerCase(e.semana))}"
                                        data-titulo="${fn:escapeXml(fn:toLowerCase(e.titulo))}"
                                        data-desc="${fn:escapeXml(fn:toLowerCase(e.descripcion))}">

                                        <td>
                                            <span class="semana-badge"><c:out value="${e.semana}" /></span>
                                        </td>

                                        <td>
                                            <div class="evidencia-titulo"><c:out value="${e.titulo}" /></div>
                                            <div class="evidencia-desc"><c:out value="${e.descripcion}" /></div>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty e.imagenUrl and e.imagenUrl ne '#'}">
                                                    <c:set var="eUrlLower" value="${fn:toLowerCase(e.imagenUrl)}" />
                                                    <c:choose>
                                                        <c:when test="${fn:endsWith(eUrlLower, '.apk')}">
                                                            <a href="${fn:escapeXml(e.imagenUrl)}" download class="file-link apk" title="${fn:escapeXml(e.imagenUrl)}">
                                                                APK ⬇
                                                            </a>
                                                        </c:when>
                                                        <c:when test="${fn:endsWith(eUrlLower, '.zip')}">
                                                            <a href="${fn:escapeXml(e.imagenUrl)}" download class="file-link zip" title="${fn:escapeXml(e.imagenUrl)}">
                                                                ZIP ⬇
                                                            </a>
                                                        </c:when>
                                                        <c:when test="${fn:endsWith(eUrlLower, '.rar')}">
                                                            <a href="${fn:escapeXml(e.imagenUrl)}" download class="file-link rar" title="${fn:escapeXml(e.imagenUrl)}">
                                                                RAR ⬇
                                                            </a>
                                                        </c:when>
                                                        <c:when test="${fn:endsWith(eUrlLower, '.pdf')}">
                                                            <a href="${fn:escapeXml(e.imagenUrl)}" target="_blank" rel="noopener noreferrer" class="file-link" title="${fn:escapeXml(e.imagenUrl)}">
                                                                PDF ↗
                                                            </a>
                                                        </c:when>
                                                        <c:when test="${fn:endsWith(eUrlLower, '.png') or fn:endsWith(eUrlLower, '.jpg') or fn:endsWith(eUrlLower, '.jpeg') or fn:endsWith(eUrlLower, '.webp') or fn:endsWith(eUrlLower, '.gif')}">
                                                            <a href="${fn:escapeXml(e.imagenUrl)}" target="_blank" rel="noopener noreferrer" class="file-link" title="${fn:escapeXml(e.imagenUrl)}">
                                                                IMAGEN ↗
                                                            </a>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <a href="${fn:escapeXml(e.imagenUrl)}" target="_blank" rel="noopener noreferrer" class="file-link" title="${fn:escapeXml(e.imagenUrl)}">
                                                                ARCHIVO ↗
                                                            </a>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="file-link empty">Sin archivo</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <div class="table-actions">
                                                <button type="button"
                                                        class="btn-action edit"
                                                        data-id="${e.id}"
                                                        data-semana="${fn:escapeXml(e.semana)}"
                                                        data-titulo="${fn:escapeXml(e.titulo)}"
                                                        data-descripcion="${fn:escapeXml(e.descripcion)}"
                                                        data-archivo="${fn:escapeXml(e.imagenUrl)}"
                                                        onclick="abrirModalEditar(this)">
                                                    Editar
                                                </button>

                                                <button type="button"
                                                        class="btn-action delete"
                                                        data-id="${e.id}"
                                                        data-titulo="${fn:escapeXml(e.titulo)}"
                                                        onclick="abrirModalEliminar(this)">
                                                    Borrar
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </section>
    </div>

    <!-- ==================== PANEL 2: IDENTIDAD VISUAL (FOTO E ICONO) ==================== -->
    <div id="panelIdentidad" class="tab-panel ${tabActiva eq 'identidad' ? 'active' : ''}">
        <div class="identity-intro">
            <div>
                <h2>Identidad Visual del Portafolio</h2>
                <p>
                    Sube tu foto principal de perfil y el icono superior del navbar/pestaña. Las imágenes se validan y
                    almacenan directamente en la base de datos para conservarse incluso tras reinicios en Docker o Azure.
                </p>
            </div>
            <a href="/" target="_blank" rel="noopener noreferrer" class="btn-secondary">
                Previsualizar en Vivo ↗
            </a>
        </div>

        <div class="identity-grid">

            <!-- CARD 1: FOTO DE PERFIL DE INICIO -->
            <section class="visual-card">
                <div class="visual-card-header">
                    <div>
                        <h3>Foto de Inicio (Perfil)</h3>
                        <p>Reemplaza el recuadro principal "RC" dentro de Información General.</p>
                    </div>
                    <c:choose>
                        <c:when test="${apariencia != null and apariencia.tieneFotoPerfil}">
                            <span class="status-chip custom">Foto Activa</span>
                        </c:when>
                        <c:otherwise>
                            <span class="status-chip default">Monograma RC</span>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Live Preview Stage -->
                <div class="preview-stage">
                    <div class="live-profile-frame">
                        <div class="live-profile-inner" id="previewPerfilContainer">
                            <c:choose>
                                <c:when test="${apariencia != null and apariencia.tieneFotoPerfil}">
                                    <img id="previewPerfilImg" src="${apariencia.fotoPerfilUrl}" alt="Foto actual de perfil" />
                                </c:when>
                                <c:otherwise>
                                    <span id="previewPerfilMonogram" class="live-monogram-lg">RC</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                    <span class="preview-caption" id="previewPerfilCaption">
                        <c:choose>
                            <c:when test="${apariencia != null and apariencia.tieneFotoPerfil}">Mostrando foto actual del perfil</c:when>
                            <c:otherwise>Mostrando monograma neón predeterminado</c:otherwise>
                        </c:choose>
                    </span>
                </div>

                <!-- Upload Form -->
                <form id="formFotoPerfil"
                      action="/dashboard/apariencia/foto-perfil"
                      method="POST"
                      enctype="multipart/form-data"
                      novalidate>
                    <div class="dropzone" id="dropzonePerfil">
                        <input type="file"
                               id="inputFotoPerfil"
                               name="fotoPerfil"
                               accept="image/png,image/jpeg,image/webp,image/gif"
                               onchange="previsualizarImagenPerfil(this)"
                               required />
                        <div class="dropzone-title">Haz clic o arrastra tu nueva foto aquí</div>
                        <div class="dropzone-sub">PNG, JPG, WEBP o GIF · Máx. 4 MB · Recomendado 1:1 (ej. 512×512)</div>
                    </div>
                    <div id="feedbackPerfil" class="file-feedback"></div>

                    <div class="visual-actions" style="margin-top: 0.9rem;">
                        <button type="submit" id="btnGuardarPerfil" class="btn-primary">
                            Guardar Foto de Perfil
                        </button>

                        <c:if test="${apariencia != null and apariencia.tieneFotoPerfil}">
                            <button type="button"
                                    class="btn-danger-outline"
                                    onclick="document.getElementById('formRestaurarPerfil').submit()">
                                Restaurar RC
                            </button>
                        </c:if>
                    </div>
                </form>

                <form id="formRestaurarPerfil"
                      action="/dashboard/apariencia/foto-perfil/restaurar"
                      method="POST"
                      style="display: none;"></form>
            </section>

            <!-- CARD 2: ICONO SUPERIOR (NAVBAR & FAVICON) -->
            <section class="visual-card">
                <div class="visual-card-header">
                    <div>
                        <h3>Icono Superior (Navbar y Favicon)</h3>
                        <p>Reemplaza el icono "RC" superior izquierdo y el icono de la pestaña del navegador.</p>
                    </div>
                    <c:choose>
                        <c:when test="${apariencia != null and apariencia.tieneIconoMarca}">
                            <span class="status-chip custom">Icono Activo</span>
                        </c:when>
                        <c:otherwise>
                            <span class="status-chip default">Icono RC</span>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Live Navbar Mockup Stage -->
                <div class="preview-stage">
                    <div class="navbar-mockup">
                        <div class="mockup-brand">
                            <div class="mockup-icon ${apariencia != null and apariencia.tieneIconoMarca ? 'has-image' : ''}" id="previewIconoContainer">
                                <c:choose>
                                    <c:when test="${apariencia != null and apariencia.tieneIconoMarca}">
                                        <img id="previewIconoImg" src="${apariencia.iconoMarcaUrl}" alt="Icono actual superior" />
                                    </c:when>
                                    <c:otherwise>
                                        <span id="previewIconoMonogram">RC</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="mockup-text">
                                <strong>Ricardo Coronel</strong>
                                <span>Portafolio Académico</span>
                            </div>
                        </div>
                        <span class="mockup-pill">ADMIN</span>
                    </div>
                    <span class="preview-caption" id="previewIconoCaption">
                        <c:choose>
                            <c:when test="${apariencia != null and apariencia.tieneIconoMarca}">Vista previa en barra superior y pestaña</c:when>
                            <c:otherwise>Mostrando degradado neón RC predeterminado</c:otherwise>
                        </c:choose>
                    </span>
                </div>

                <!-- Upload Form -->
                <form id="formIconoMarca"
                      action="/dashboard/apariencia/icono-marca"
                      method="POST"
                      enctype="multipart/form-data"
                      novalidate>
                    <div class="dropzone" id="dropzoneIcono">
                        <input type="file"
                               id="inputIconoMarca"
                               name="iconoMarca"
                               accept="image/png,image/jpeg,image/webp,image/gif"
                               onchange="previsualizarIconoMarca(this)"
                               required />
                        <div class="dropzone-title">Haz clic o arrastra tu nuevo icono aquí</div>
                        <div class="dropzone-sub">PNG, JPG, WEBP o GIF · Máx. 4 MB · Ideal 1:1 cuadrado (ej. 128×128)</div>
                    </div>
                    <div id="feedbackIcono" class="file-feedback"></div>

                    <div class="visual-actions" style="margin-top: 0.9rem;">
                        <button type="submit" id="btnGuardarIcono" class="btn-magenta">
                            Guardar Icono Superior
                        </button>

                        <c:if test="${apariencia != null and apariencia.tieneIconoMarca}">
                            <button type="button"
                                    class="btn-danger-outline"
                                    onclick="document.getElementById('formRestaurarIcono').submit()">
                                Restaurar RC
                            </button>
                        </c:if>
                    </div>
                </form>

                <form id="formRestaurarIcono"
                      action="/dashboard/apariencia/icono-marca/restaurar"
                      method="POST"
                      style="display: none;"></form>
            </section>

        </div>
    </div>

</main>

<!-- ==================== MODAL: CREAR EVIDENCIA ==================== -->
<div id="modalCrear" class="modal-overlay">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Nueva Evidencia de Aprendizaje</h3>
            <button type="button" class="modal-close-btn" onclick="cerrarModal('modalCrear')">✕</button>
        </div>

        <form action="/dashboard/subir" method="POST" enctype="multipart/form-data">
            <div class="modal-body">
                <div class="form-group">
                    <label class="form-label" for="crear_semana">Semana Académica *</label>
                    <input type="text"
                           id="crear_semana"
                           name="semana"
                           class="form-control"
                           placeholder="Ej: Semana 8"
                           list="listaSemanas"
                           required />
                    <datalist id="listaSemanas">
                        <option value="Semana 1"></option>
                        <option value="Semana 2"></option>
                        <option value="Semana 3"></option>
                        <option value="Semana 4"></option>
                        <option value="Semana 5"></option>
                        <option value="Semana 6"></option>
                        <option value="Semana 7"></option>
                        <option value="Semana 8"></option>
                        <option value="Semana 9"></option>
                        <option value="Semana 10"></option>
                        <option value="Semana 11"></option>
                        <option value="Semana 12"></option>
                        <option value="Semana 13"></option>
                        <option value="Semana 14"></option>
                        <option value="Semana 15"></option>
                        <option value="Semana 16"></option>
                    </datalist>
                </div>

                <div class="form-group">
                    <label class="form-label" for="crear_titulo">Título de la Evidencia *</label>
                    <input type="text"
                           id="crear_titulo"
                           name="titulo"
                           class="form-control"
                           placeholder="Ej: Infografía de Arquitectura de Software"
                           required />
                </div>

                <div class="form-group">
                    <label class="form-label" for="crear_descripcion">Descripción Detallada *</label>
                    <textarea id="crear_descripcion"
                              name="descripcion"
                              class="form-control"
                              placeholder="Describe la actividad, competencias y resultados..."
                              required></textarea>
                </div>

                <div class="form-group">
                    <label class="form-label" for="crear_archivo">Archivo / Evidencia (PDF, Imagen, APK, ZIP, RAR)</label>
                    <input type="file"
                           id="crear_archivo"
                           name="archivo"
                           class="form-control"
                           accept=".pdf,.apk,.zip,.rar,application/vnd.android.package-archive,application/zip,application/x-zip-compressed,application/vnd.rar,application/x-rar-compressed,image/png,image/jpeg,image/jpg,image/webp,image/gif" />
                    <span class="file-hint">Formatos soportados: PDF, PNG, JPG, WEBP, GIF, APK, ZIP, RAR (máx. 150 MB). Opcional.</span>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary" onclick="cerrarModal('modalCrear')">Cancelar</button>
                <button type="submit" class="btn-primary">Guardar Evidencia</button>
            </div>
        </form>
    </div>
</div>

<!-- ==================== MODAL: EDITAR EVIDENCIA ==================== -->
<div id="modalEditar" class="modal-overlay">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Editar Evidencia</h3>
            <button type="button" class="modal-close-btn" onclick="cerrarModal('modalEditar')">✕</button>
        </div>

        <form action="/dashboard/editar" method="POST" enctype="multipart/form-data">
            <input type="hidden" id="edit_id" name="id" />

            <div class="modal-body">
                <div class="form-group">
                    <label class="form-label" for="edit_semana">Semana Académica *</label>
                    <input type="text"
                           id="edit_semana"
                           name="semana"
                           class="form-control"
                           list="listaSemanas"
                           required />
                </div>

                <div class="form-group">
                    <label class="form-label" for="edit_titulo">Título de la Evidencia *</label>
                    <input type="text"
                           id="edit_titulo"
                           name="titulo"
                           class="form-control"
                           required />
                </div>

                <div class="form-group">
                    <label class="form-label" for="edit_descripcion">Descripción *</label>
                    <textarea id="edit_descripcion"
                              name="descripcion"
                              class="form-control"
                              required></textarea>
                </div>

                <div class="form-group">
                    <label class="form-label" for="edit_archivo">Reemplazar Archivo (Opcional)</label>
                    <input type="file"
                           id="edit_archivo"
                           name="archivo"
                           class="form-control"
                           accept=".pdf,.apk,.zip,.rar,application/vnd.android.package-archive,application/zip,application/x-zip-compressed,application/vnd.rar,application/x-rar-compressed,image/png,image/jpeg,image/jpg,image/webp,image/gif" />
                    <span id="edit_archivo_actual" class="file-hint" style="color: var(--neon-cyan);"></span>
                    <span class="file-hint">Formatos soportados: PDF, PNG, JPG, WEBP, GIF, APK, ZIP, RAR (máx. 150 MB). Déjalo vacío si deseas mantener el archivo actual.</span>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary" onclick="cerrarModal('modalEditar')">Cancelar</button>
                <button type="submit" class="btn-primary">Guardar Cambios</button>
            </div>
        </form>
    </div>
</div>

<!-- ==================== MODAL: CONFIRMAR ELIMINACIÓN ==================== -->
<div id="modalEliminar" class="modal-overlay">
    <div class="modal-content" style="max-width: 440px; border-color: rgba(251, 113, 133, 0.45);">
        <div class="modal-header" style="background: rgba(251, 113, 133, 0.12);">
            <h3 style="color: #fda4af;">Confirmar Eliminación</h3>
            <button type="button" class="modal-close-btn" onclick="cerrarModal('modalEliminar')">✕</button>
        </div>

        <form action="/dashboard/eliminar" method="POST">
            <input type="hidden" id="delete_id" name="id" />

            <div class="modal-body">
                <p style="font-size: 0.94rem; color: var(--text-primary);">
                    ¿Estás seguro de que deseas eliminar permanentemente esta evidencia?
                </p>
                <p id="delete_titulo_preview" style="margin-top: 0.7rem; font-weight: 700; color: #fda4af; font-size: 0.95rem;"></p>
                <p style="margin-top: 0.6rem; font-size: 0.8rem; color: var(--text-muted);">
                    Esta acción no se puede deshacer.
                </p>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary" onclick="cerrarModal('modalEliminar')">Cancelar</button>
                <button type="submit" class="btn-primary" style="background: #e11d48; color: #fff; box-shadow: 0 0 18px rgba(225, 29, 72, 0.35);">
                    Sí, Eliminar
                </button>
            </div>
        </form>
    </div>
</div>

<!-- ==================== SCRIPTS ==================== -->
<script>
    const MAX_IMAGE_BYTES = 4 * 1024 * 1024;
    const ALLOWED_IMAGE_TYPES = ['image/png', 'image/jpeg', 'image/webp', 'image/gif'];

    function cambiarTabDashboard(tab) {
        const esIdentidad = tab === 'identidad';
        document.getElementById('panelEvidencias').classList.toggle('active', !esIdentidad);
        document.getElementById('panelIdentidad').classList.toggle('active', esIdentidad);
        document.getElementById('dashTabEvidencias').classList.toggle('active', !esIdentidad);
        document.getElementById('dashTabIdentidad').classList.toggle('active', esIdentidad);

        if (history.replaceState) {
            const nuevaUrl = esIdentidad ? '/dashboard?tab=identidad' : '/dashboard';
            history.replaceState(null, '', nuevaUrl);
        }
    }

    function validarArchivoImagen(file) {
        if (!file) {
            return { valido: false, mensaje: 'No se seleccionó ningún archivo.' };
        }
        if (ALLOWED_IMAGE_TYPES.indexOf(file.type) === -1) {
            return { valido: false, mensaje: 'Formato inválido. Usa PNG, JPG, WEBP o GIF.' };
        }
        if (file.size > MAX_IMAGE_BYTES) {
            const mb = (file.size / (1024 * 1024)).toFixed(2);
            return { valido: false, mensaje: 'El archivo pesa ' + mb + ' MB (máximo permitido: 4 MB).' };
        }
        const kb = Math.max(1, Math.round(file.size / 1024));
        return { valido: true, mensaje: 'Listo para subir: ' + file.name + ' (' + kb + ' KB)' };
    }

    function previsualizarImagenPerfil(input) {
        const feedback = document.getElementById('feedbackPerfil');
        const btn = document.getElementById('btnGuardarPerfil');
        const file = input.files && input.files[0];

        const res = validarArchivoImagen(file);
        feedback.textContent = res.mensaje;
        feedback.className = 'file-feedback ' + (res.valido ? 'ok' : 'err');
        btn.disabled = !res.valido;

        if (!res.valido) {
            input.value = '';
            return;
        }

        const reader = new FileReader();
        reader.onload = function(e) {
            const container = document.getElementById('previewPerfilContainer');
            container.innerHTML = '';
            const img = document.createElement('img');
            img.src = e.target.result;
            img.alt = 'Vista previa foto de perfil';
            container.appendChild(img);
            document.getElementById('previewPerfilCaption').textContent = 'Vista previa lista (haz clic en "Guardar Foto de Perfil")';
        };
        reader.readAsDataURL(file);
    }

    function previsualizarIconoMarca(input) {
        const feedback = document.getElementById('feedbackIcono');
        const btn = document.getElementById('btnGuardarIcono');
        const file = input.files && input.files[0];

        const res = validarArchivoImagen(file);
        feedback.textContent = res.mensaje;
        feedback.className = 'file-feedback ' + (res.valido ? 'ok' : 'err');
        btn.disabled = !res.valido;

        if (!res.valido) {
            input.value = '';
            return;
        }

        const reader = new FileReader();
        reader.onload = function(e) {
            const container = document.getElementById('previewIconoContainer');
            container.classList.add('has-image');
            container.innerHTML = '';
            const img = document.createElement('img');
            img.src = e.target.result;
            img.alt = 'Vista previa icono superior';
            container.appendChild(img);
            document.getElementById('previewIconoCaption').textContent = 'Vista previa lista (haz clic en "Guardar Icono Superior")';
        };
        reader.readAsDataURL(file);
    }

    // Validación explícita al enviar los formularios de imagen (evita fallos silenciosos en inputs opacity:0)
    document.getElementById('formFotoPerfil').addEventListener('submit', function(e) {
        const input = document.getElementById('inputFotoPerfil');
        const res = validarArchivoImagen(input.files && input.files[0]);
        if (!res.valido) {
            e.preventDefault();
            const fb = document.getElementById('feedbackPerfil');
            fb.textContent = res.mensaje;
            fb.className = 'file-feedback err';
        }
    });

    document.getElementById('formIconoMarca').addEventListener('submit', function(e) {
        const input = document.getElementById('inputIconoMarca');
        const res = validarArchivoImagen(input.files && input.files[0]);
        if (!res.valido) {
            e.preventDefault();
            const fb = document.getElementById('feedbackIcono');
            fb.textContent = res.mensaje;
            fb.className = 'file-feedback err';
        }
    });

    // Drag-and-drop highlight feedback
    ['dropzonePerfil', 'dropzoneIcono'].forEach(function(id) {
        const zone = document.getElementById(id);
        if (!zone) return;
        zone.addEventListener('dragover', function() { zone.classList.add('dragover'); });
        zone.addEventListener('dragleave', function() { zone.classList.remove('dragover'); });
        zone.addEventListener('drop', function() { zone.classList.remove('dragover'); });
    });

    function abrirModalCrear() {
        document.getElementById('modalCrear').classList.add('active');
        document.getElementById('crear_semana').focus();
    }

    function abrirModalEditar(btn) {
        const id = btn.getAttribute('data-id');
        const semana = btn.getAttribute('data-semana') || '';
        const titulo = btn.getAttribute('data-titulo') || '';
        const desc = btn.getAttribute('data-descripcion') || '';
        const archivo = btn.getAttribute('data-archivo') || '';

        document.getElementById('edit_id').value = id;
        document.getElementById('edit_semana').value = semana;
        document.getElementById('edit_titulo').value = titulo;
        document.getElementById('edit_descripcion').value = desc;
        document.getElementById('edit_archivo').value = '';

        const archivoHint = document.getElementById('edit_archivo_actual');
        if (archivo && archivo !== '#') {
            archivoHint.textContent = 'Archivo actual: ' + archivo;
        } else {
            archivoHint.textContent = 'Sin archivo adjunto actualmente.';
        }

        document.getElementById('modalEditar').classList.add('active');
        document.getElementById('edit_titulo').focus();
    }

    function abrirModalEliminar(btn) {
        const id = btn.getAttribute('data-id');
        const titulo = btn.getAttribute('data-titulo') || '';
        document.getElementById('delete_id').value = id;
        document.getElementById('delete_titulo_preview').textContent = '«' + titulo + '»';
        document.getElementById('modalEliminar').classList.add('active');
    }

    function cerrarModal(modalId) {
        const modal = document.getElementById(modalId);
        if (modal) modal.classList.remove('active');
    }

    document.querySelectorAll('.modal-overlay').forEach(function(overlay) {
        overlay.addEventListener('click', function(e) {
            if (e.target === this) this.classList.remove('active');
        });
    });

    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            document.querySelectorAll('.modal-overlay.active').forEach(function(m) {
                m.classList.remove('active');
            });
        }
    });

    function filtrarTabla() {
        const query = (document.getElementById('searchInput').value || '').toLowerCase().trim();
        document.querySelectorAll('.fila-evidencia').forEach(function(fila) {
            const semana = fila.getAttribute('data-semana') || '';
            const titulo = fila.getAttribute('data-titulo') || '';
            const desc = fila.getAttribute('data-desc') || '';
            const visible = semana.indexOf(query) !== -1 || titulo.indexOf(query) !== -1 || desc.indexOf(query) !== -1;
            fila.style.display = visible ? '' : 'none';
        });
    }
</script>

</body>
</html>

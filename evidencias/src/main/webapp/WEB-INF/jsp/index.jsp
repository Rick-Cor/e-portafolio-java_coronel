<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ricardo Coronel | E-Portafolio Académico</title>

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
        /* =========================================================
           CYBER-NEON DESIGN TOKENS
        ========================================================= */
        :root {
            --bg-void: #04060d;
            --bg-deep: #070b16;
            --surface-glass: rgba(12, 17, 32, 0.76);
            --surface-elevated: rgba(17, 24, 44, 0.88);
            --surface-hover: rgba(24, 34, 62, 0.92);

            --neon-cyan: #00f0ff;
            --neon-cyan-dim: rgba(0, 240, 255, 0.14);
            --neon-magenta: #ff1e8e;
            --neon-magenta-dim: rgba(255, 30, 142, 0.14);
            --neon-violet: #8b5cf6;
            --neon-violet-dim: rgba(139, 92, 246, 0.16);
            --neon-green: #10f5a0;

            --text-primary: #f8fafc;
            --text-secondary: #94a3b8;
            --text-muted: #64748b;

            --border-subtle: rgba(255, 255, 255, 0.08);
            --border-cyan: rgba(0, 240, 255, 0.35);
            --border-magenta: rgba(255, 30, 142, 0.40);

            --radius-sm: 10px;
            --radius-md: 16px;
            --radius-lg: 24px;

            --font-display: "Space Grotesk", "Segoe UI", system-ui, sans-serif;
            --font-sans: "Plus Jakarta Sans", "Segoe UI", system-ui, -apple-system, sans-serif;
            --font-mono: "JetBrains Mono", Consolas, monospace;
        }

        /* =========================================================
           BASE & ATMOSPHERE
        ========================================================= */
        *, *::before, *::after {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: var(--font-sans);
            background-color: var(--bg-void);
            color: var(--text-primary);
            min-height: 100vh;
            overflow-x: hidden;
            line-height: 1.6;
            position: relative;
        }

        /* Ambient Cyber Grid & Aurora Orbs */
        .bg-ambient {
            position: fixed;
            inset: 0;
            z-index: -2;
            pointer-events: none;
            background:
                radial-gradient(ellipse 60% 45% at 15% 15%, rgba(139, 92, 246, 0.16), transparent 65%),
                radial-gradient(ellipse 55% 45% at 88% 12%, rgba(0, 240, 255, 0.14), transparent 60%),
                radial-gradient(ellipse 50% 45% at 75% 92%, rgba(255, 30, 142, 0.12), transparent 65%),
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
            background-size: 48px 48px;
            -webkit-mask-image: radial-gradient(ellipse 80% 70% at 50% 30%, #000 35%, transparent 100%);
            mask-image: radial-gradient(ellipse 80% 70% at 50% 30%, #000 35%, transparent 100%);
        }

        a {
            color: inherit;
            text-decoration: none;
        }

        button {
            font-family: inherit;
        }

        /* =========================================================
           STICKY GLASS TOPBAR
        ========================================================= */
        .topbar {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(4, 6, 13, 0.80);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.07);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.45);
        }

        .topbar::after {
            content: "";
            position: absolute;
            left: 0;
            right: 0;
            bottom: -1px;
            height: 1px;
            background: linear-gradient(90deg, transparent, rgba(0, 240, 255, 0.45), rgba(255, 30, 142, 0.35), transparent);
            opacity: 0.65;
        }

        .topbar-inner {
            max-width: 1240px;
            margin: 0 auto;
            padding: 0.85rem 1.5rem;
            display: grid;
            grid-template-columns: 1fr auto 1fr;
            align-items: center;
            gap: 1rem;
        }

        /* Brand & Dynamic Icon */
        .brand {
            display: inline-flex;
            align-items: center;
            gap: 0.85rem;
            justify-self: start;
        }

        .brand-icon {
            position: relative;
            width: 44px;
            height: 44px;
            border-radius: 12px;
            display: grid;
            place-items: center;
            font-family: var(--font-display);
            font-weight: 800;
            font-size: 1.05rem;
            letter-spacing: -0.5px;
            color: #04060d;
            background: linear-gradient(135deg, var(--neon-cyan) 0%, var(--neon-violet) 52%, var(--neon-magenta) 100%);
            box-shadow:
                0 0 18px rgba(0, 240, 255, 0.32),
                0 0 28px rgba(255, 30, 142, 0.18);
            overflow: hidden;
            flex-shrink: 0;
            transition: transform 0.25s ease, box-shadow 0.25s ease;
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

        .brand:hover .brand-icon {
            transform: translateY(-1px) scale(1.04);
            box-shadow:
                0 0 24px rgba(0, 240, 255, 0.55),
                0 0 36px rgba(255, 30, 142, 0.30);
        }

        .brand-text {
            display: flex;
            flex-direction: column;
            line-height: 1.15;
        }

        .brand-name {
            font-family: var(--font-display);
            font-weight: 700;
            font-size: 1.02rem;
            letter-spacing: 0.8px;
            color: var(--text-primary);
            text-transform: uppercase;
        }

        .brand-sub {
            font-family: var(--font-mono);
            font-size: 0.68rem;
            font-weight: 700;
            letter-spacing: 1.4px;
            color: var(--neon-cyan);
            text-transform: uppercase;
            margin-top: 2px;
        }

        /* Segmented Navigation Pill */
        .nav-pill {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 5px;
            border-radius: 14px;
            background: rgba(15, 22, 41, 0.85);
            border: 1px solid var(--border-subtle);
            box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.05);
        }

        .nav-tab {
            position: relative;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.55rem 1.25rem;
            border: 1px solid transparent;
            border-radius: 10px;
            background: transparent;
            color: var(--text-secondary);
            font-family: var(--font-display);
            font-size: 0.82rem;
            font-weight: 700;
            letter-spacing: 1.2px;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.22s ease;
        }

        .nav-tab:hover {
            color: var(--text-primary);
            background: rgba(255, 255, 255, 0.04);
        }

        .nav-tab.active {
            color: var(--text-primary);
            background: linear-gradient(180deg, rgba(0, 240, 255, 0.14), rgba(0, 240, 255, 0.04));
            border-color: rgba(0, 240, 255, 0.45);
            box-shadow:
                0 0 18px rgba(0, 240, 255, 0.18),
                inset 0 -2px 0 var(--neon-cyan);
        }

        .nav-count {
            font-family: var(--font-mono);
            font-size: 0.7rem;
            padding: 0.12rem 0.45rem;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.08);
            color: var(--text-secondary);
            transition: all 0.2s ease;
        }

        .nav-tab.active .nav-count {
            background: rgba(0, 240, 255, 0.22);
            color: var(--neon-cyan);
        }

        /* Admin Button */
        .admin-btn {
            justify-self: end;
            position: relative;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.65rem 1.25rem;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--neon-cyan) 0%, #22d3ee 100%);
            color: #030712;
            font-family: var(--font-display);
            font-size: 0.82rem;
            font-weight: 800;
            letter-spacing: 0.9px;
            text-transform: uppercase;
            box-shadow:
                0 0 22px rgba(0, 240, 255, 0.38),
                0 4px 14px rgba(0, 0, 0, 0.4);
            overflow: hidden;
            transition: transform 0.22s ease, box-shadow 0.22s ease;
        }

        .admin-btn::before {
            content: "";
            position: absolute;
            top: 0;
            left: -120%;
            width: 80%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.55), transparent);
            transform: skewX(-20deg);
            transition: left 0.55s ease;
        }

        .admin-btn:hover {
            transform: translateY(-2px);
            box-shadow:
                0 0 32px rgba(0, 240, 255, 0.62),
                0 8px 20px rgba(0, 0, 0, 0.45);
        }

        .admin-btn:hover::before {
            left: 140%;
        }

        /* =========================================================
           MAIN STAGE & VIEW TRANSITIONS
        ========================================================= */
        .page-shell {
            max-width: 1180px;
            margin: 0 auto;
            padding: 2.75rem 1.5rem 5rem;
        }

        .view-panel {
            display: none;
            animation: panelReveal 0.4s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .view-panel.active {
            display: block;
        }

        @keyframes panelReveal {
            from {
                opacity: 0;
                transform: translateY(14px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Section Title Header */
        .section-heading {
            text-align: center;
            margin-bottom: 2.4rem;
        }

        .eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.35rem 0.9rem;
            border-radius: 999px;
            background: rgba(0, 240, 255, 0.08);
            border: 1px solid rgba(0, 240, 255, 0.24);
            font-family: var(--font-mono);
            font-size: 0.72rem;
            font-weight: 700;
            letter-spacing: 1.3px;
            text-transform: uppercase;
            color: var(--neon-cyan);
            margin-bottom: 0.9rem;
        }

        .pulse-dot {
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: var(--neon-green);
            box-shadow: 0 0 10px var(--neon-green);
            animation: neonPulse 2s ease-in-out infinite;
        }

        @keyframes neonPulse {
            0%, 100% { opacity: 1; transform: scale(1); }
            50% { opacity: 0.45; transform: scale(0.8); }
        }

        .display-title {
            font-family: var(--font-display);
            font-size: clamp(1.9rem, 4vw, 2.85rem);
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
            background: linear-gradient(90deg, var(--neon-cyan) 0%, #818cf8 52%, var(--neon-magenta) 100%);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            filter: drop-shadow(0 0 22px rgba(0, 240, 255, 0.22));
            line-height: 1.15;
        }

        .section-subtitle {
            margin: 0.65rem auto 0;
            max-width: 640px;
            color: var(--text-secondary);
            font-size: 0.96rem;
        }

        /* =========================================================
           HERO PROFILE CARD (ASYMMETRIC CYBER-NEON SHOWCASE)
        ========================================================= */
        .hero-card {
            position: relative;
            border-radius: var(--radius-lg);
            padding: 2.5rem;
            background:
                radial-gradient(circle at 12% 20%, rgba(255, 30, 142, 0.12), transparent 45%),
                radial-gradient(circle at 88% 80%, rgba(0, 240, 255, 0.10), transparent 45%),
                var(--surface-glass);
            backdrop-filter: blur(22px);
            -webkit-backdrop-filter: blur(22px);
            border: 1px solid rgba(255, 255, 255, 0.09);
            box-shadow:
                0 24px 60px rgba(0, 0, 0, 0.55),
                inset 0 1px 0 rgba(255, 255, 255, 0.08);
            overflow: hidden;
            margin-bottom: 1.75rem;
        }

        .hero-card::before {
            content: "";
            position: absolute;
            inset: 0;
            border-radius: inherit;
            padding: 1px;
            background: linear-gradient(135deg, rgba(255, 30, 142, 0.55), rgba(139, 92, 246, 0.25), rgba(0, 240, 255, 0.55));
            -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
            -webkit-mask-composite: xor;
            mask-composite: exclude;
            pointer-events: none;
        }

        .hero-grid {
            display: grid;
            grid-template-columns: 240px minmax(0, 1fr);
            gap: 2.75rem;
            align-items: center;
            position: relative;
            z-index: 1;
        }

        /* Profile Photo / Avatar Frame */
        .avatar-column {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 1rem;
        }

        .avatar-frame {
            position: relative;
            width: 224px;
            height: 224px;
            border-radius: 26px;
            padding: 4px;
            background: linear-gradient(135deg, var(--neon-magenta) 0%, var(--neon-violet) 50%, var(--neon-cyan) 100%);
            box-shadow:
                0 0 34px rgba(255, 30, 142, 0.34),
                0 0 54px rgba(0, 240, 255, 0.16);
            transition: transform 0.35s cubic-bezier(0.16, 1, 0.3, 1), box-shadow 0.35s ease;
        }

        .avatar-frame:hover {
            transform: translateY(-4px) scale(1.02);
            box-shadow:
                0 0 42px rgba(255, 30, 142, 0.48),
                0 0 64px rgba(0, 240, 255, 0.28);
        }

        /* HUD Corner Brackets */
        .avatar-frame::before,
        .avatar-frame::after {
            content: "";
            position: absolute;
            width: 22px;
            height: 22px;
            pointer-events: none;
            transition: transform 0.3s ease;
        }

        .avatar-frame::before {
            top: -8px;
            left: -8px;
            border-top: 2.5px solid var(--neon-cyan);
            border-left: 2.5px solid var(--neon-cyan);
            border-radius: 6px 0 0 0;
        }

        .avatar-frame::after {
            bottom: -8px;
            right: -8px;
            border-bottom: 2.5px solid var(--neon-magenta);
            border-right: 2.5px solid var(--neon-magenta);
            border-radius: 0 0 6px 0;
        }

        .avatar-inner {
            width: 100%;
            height: 100%;
            border-radius: 22px;
            background: radial-gradient(circle at 30% 25%, #111831 0%, #070b16 100%);
            overflow: hidden;
            display: grid;
            place-items: center;
            position: relative;
        }

        .avatar-photo {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
            transition: transform 0.45s ease;
        }

        .avatar-frame:hover .avatar-photo {
            transform: scale(1.06);
        }

        .avatar-monogram {
            font-family: var(--font-display);
            font-size: 4.5rem;
            font-weight: 700;
            letter-spacing: -2px;
            color: var(--neon-cyan);
            text-shadow:
                0 0 24px rgba(0, 240, 255, 0.55),
                0 0 48px rgba(0, 240, 255, 0.22);
            user-select: none;
        }

        .avatar-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            padding: 0.35rem 0.85rem;
            border-radius: 999px;
            background: rgba(15, 23, 42, 0.9);
            border: 1px solid rgba(139, 92, 246, 0.4);
            font-family: var(--font-mono);
            font-size: 0.72rem;
            font-weight: 700;
            color: #c4b5fd;
            letter-spacing: 0.6px;
        }

        /* Identity Content Column */
        .identity-status {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            font-family: var(--font-mono);
            font-size: 0.74rem;
            font-weight: 700;
            color: var(--neon-green);
            letter-spacing: 0.8px;
            text-transform: uppercase;
            margin-bottom: 0.75rem;
        }

        .identity-name {
            font-family: var(--font-display);
            font-size: clamp(1.8rem, 3.3vw, 2.65rem);
            font-weight: 700;
            letter-spacing: -0.5px;
            line-height: 1.12;
            color: var(--text-primary);
            margin-bottom: 0.45rem;
        }

        .identity-role {
            font-family: var(--font-mono);
            font-size: 0.92rem;
            font-weight: 700;
            letter-spacing: 2.2px;
            text-transform: uppercase;
            color: var(--neon-cyan);
            text-shadow: 0 0 18px rgba(0, 240, 255, 0.35);
            margin-bottom: 1.15rem;
        }

        .identity-bio {
            color: var(--text-secondary);
            font-size: 0.98rem;
            line-height: 1.72;
            max-width: 650px;
            margin-bottom: 1.65rem;
        }

        .hero-actions {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 0.9rem;
        }

        .btn-neon-primary {
            display: inline-flex;
            align-items: center;
            gap: 0.6rem;
            padding: 0.82rem 1.5rem;
            border: none;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--neon-cyan) 0%, #38bdf8 100%);
            color: #030712;
            font-family: var(--font-display);
            font-size: 0.9rem;
            font-weight: 700;
            letter-spacing: 0.4px;
            cursor: pointer;
            box-shadow: 0 0 26px rgba(0, 240, 255, 0.35);
            transition: transform 0.22s ease, box-shadow 0.22s ease;
        }

        .btn-neon-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 36px rgba(0, 240, 255, 0.58);
        }

        .btn-neon-ghost {
            display: inline-flex;
            align-items: center;
            gap: 0.55rem;
            padding: 0.8rem 1.35rem;
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 30, 142, 0.42);
            color: var(--text-primary);
            font-family: var(--font-display);
            font-size: 0.88rem;
            font-weight: 700;
            letter-spacing: 0.4px;
            cursor: pointer;
            transition: all 0.22s ease;
        }

        .btn-neon-ghost:hover {
            background: rgba(255, 30, 142, 0.14);
            border-color: var(--neon-magenta);
            box-shadow: 0 0 22px rgba(255, 30, 142, 0.28);
            transform: translateY(-2px);
        }

        /* =========================================================
           LIVE TELEMETRY STRIP
        ========================================================= */
        .telemetry-strip {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 1rem;
            margin-bottom: 1.75rem;
        }

        .telemetry-card {
            background: var(--surface-glass);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 1.15rem 1.25rem;
            display: flex;
            align-items: center;
            gap: 0.95rem;
            backdrop-filter: blur(14px);
            transition: transform 0.22s ease, border-color 0.22s ease;
        }

        .telemetry-card:hover {
            transform: translateY(-3px);
            border-color: rgba(0, 240, 255, 0.3);
        }

        .telemetry-icon {
            width: 42px;
            height: 42px;
            border-radius: 12px;
            display: grid;
            place-items: center;
            flex-shrink: 0;
        }

        .telemetry-icon.cyan {
            background: var(--neon-cyan-dim);
            color: var(--neon-cyan);
            border: 1px solid rgba(0, 240, 255, 0.28);
        }

        .telemetry-icon.magenta {
            background: var(--neon-magenta-dim);
            color: var(--neon-magenta);
            border: 1px solid rgba(255, 30, 142, 0.28);
        }

        .telemetry-icon.violet {
            background: var(--neon-violet-dim);
            color: #c4b5fd;
            border: 1px solid rgba(139, 92, 246, 0.3);
        }

        .telemetry-icon.green {
            background: rgba(16, 245, 160, 0.12);
            color: var(--neon-green);
            border: 1px solid rgba(16, 245, 160, 0.28);
        }

        .telemetry-label {
            font-family: var(--font-mono);
            font-size: 0.68rem;
            font-weight: 700;
            letter-spacing: 0.9px;
            text-transform: uppercase;
            color: var(--text-muted);
        }

        .telemetry-value {
            font-family: var(--font-display);
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--text-primary);
            line-height: 1.2;
            margin-top: 2px;
        }

        /* =========================================================
           BENTO TECH STACK GRID
        ========================================================= */
        .stack-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1rem;
            padding: 0 0.25rem;
        }

        .stack-header h2 {
            font-family: var(--font-display);
            font-size: 1.05rem;
            letter-spacing: 1.2px;
            text-transform: uppercase;
            color: var(--text-secondary);
        }

        .stack-header span {
            font-family: var(--font-mono);
            font-size: 0.74rem;
            color: var(--neon-cyan);
        }

        .bento-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 1.2rem;
        }

        .stack-card {
            --mx: 50%;
            --my: 50%;
            position: relative;
            border-radius: var(--radius-md);
            padding: 1.55rem 1.65rem;
            background: var(--surface-glass);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
            transition: transform 0.28s cubic-bezier(0.16, 1, 0.3, 1), border-color 0.28s ease, box-shadow 0.28s ease;
        }

        .stack-card::before {
            content: "";
            position: absolute;
            left: 0;
            top: 16px;
            bottom: 16px;
            width: 3px;
            border-radius: 0 4px 4px 0;
            background: linear-gradient(180deg, var(--neon-magenta), var(--neon-violet), var(--neon-cyan));
        }

        .stack-card::after {
            content: "";
            position: absolute;
            inset: 0;
            background: radial-gradient(360px circle at var(--mx) var(--my), rgba(0, 240, 255, 0.09), transparent 50%);
            opacity: 0;
            transition: opacity 0.3s ease;
            pointer-events: none;
        }

        .stack-card:hover {
            transform: translateY(-4px);
            border-color: rgba(139, 92, 246, 0.45);
            box-shadow: 0 18px 40px rgba(0, 0, 0, 0.45), 0 0 28px rgba(139, 92, 246, 0.12);
        }

        .stack-card:hover::after {
            opacity: 1;
        }

        .stack-card-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 0.85rem;
        }

        .stack-cat {
            font-family: var(--font-mono);
            font-size: 0.72rem;
            font-weight: 700;
            letter-spacing: 1.1px;
            text-transform: uppercase;
            color: var(--text-secondary);
        }

        .stack-svg {
            width: 36px;
            height: 36px;
            border-radius: 10px;
            display: grid;
            place-items: center;
            background: rgba(139, 92, 246, 0.14);
            color: #c4b5fd;
            border: 1px solid rgba(139, 92, 246, 0.28);
        }

        .stack-pills {
            display: flex;
            flex-wrap: wrap;
            gap: 0.55rem;
            margin-bottom: 0.8rem;
        }

        .tech-pill {
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
            padding: 0.38rem 0.8rem;
            border-radius: 8px;
            background: rgba(0, 240, 255, 0.08);
            border: 1px solid rgba(0, 240, 255, 0.25);
            color: var(--text-primary);
            font-family: var(--font-display);
            font-size: 0.9rem;
            font-weight: 700;
        }

        .tech-pill.alt {
            background: rgba(255, 30, 142, 0.09);
            border-color: rgba(255, 30, 142, 0.28);
        }

        .stack-desc {
            color: var(--text-muted);
            font-size: 0.86rem;
            line-height: 1.55;
        }

        /* =========================================================
           VIEW 2: EVIDENCIAS REPOSITORY
        ========================================================= */
        .repo-toolbar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            padding: 1rem 1.25rem;
            margin-bottom: 1.2rem;
            border-radius: var(--radius-md);
            background: var(--surface-glass);
            border: 1px solid var(--border-subtle);
            backdrop-filter: blur(16px);
        }

        .search-wrap {
            position: relative;
            flex: 1;
            min-width: 240px;
        }

        .search-wrap svg {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--neon-cyan);
            pointer-events: none;
        }

        .repo-search {
            width: 100%;
            padding: 0.72rem 2.4rem 0.72rem 2.65rem;
            border-radius: 10px;
            background: rgba(4, 6, 13, 0.75);
            border: 1px solid rgba(255, 255, 255, 0.1);
            color: var(--text-primary);
            font-size: 0.92rem;
            font-family: inherit;
            outline: none;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }

        .repo-search::placeholder {
            color: var(--text-muted);
        }

        .repo-search:focus {
            border-color: var(--neon-cyan);
            box-shadow: 0 0 0 3px rgba(0, 240, 255, 0.14);
        }

        .search-clear {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            width: 24px;
            height: 24px;
            border: none;
            border-radius: 6px;
            background: rgba(255, 255, 255, 0.08);
            color: var(--text-secondary);
            cursor: pointer;
            display: none;
            place-items: center;
            font-size: 0.8rem;
        }

        .search-clear.visible {
            display: grid;
        }

        .btn-toggle-all {
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            padding: 0.68rem 1.05rem;
            border-radius: 10px;
            background: rgba(139, 92, 246, 0.12);
            border: 1px solid rgba(139, 92, 246, 0.34);
            color: #ddd6fe;
            font-family: var(--font-mono);
            font-size: 0.78rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-toggle-all:hover {
            background: rgba(139, 92, 246, 0.22);
            border-color: var(--neon-violet);
            color: #fff;
        }

        /* Week Filter Pills */
        .week-pills {
            display: flex;
            flex-wrap: wrap;
            gap: 0.5rem;
            margin-bottom: 1.6rem;
        }

        .week-pill {
            padding: 0.42rem 0.9rem;
            border-radius: 999px;
            background: rgba(15, 23, 42, 0.75);
            border: 1px solid var(--border-subtle);
            color: var(--text-secondary);
            font-family: var(--font-mono);
            font-size: 0.75rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .week-pill:hover {
            color: var(--text-primary);
            border-color: rgba(0, 240, 255, 0.35);
        }

        .week-pill.active {
            background: rgba(0, 240, 255, 0.15);
            border-color: var(--neon-cyan);
            color: var(--neon-cyan);
            box-shadow: 0 0 16px rgba(0, 240, 255, 0.18);
        }

        /* Accordion List */
        .accordion-list {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }

        .week-accordion {
            border-radius: var(--radius-md);
            background: var(--surface-glass);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
            transition: border-color 0.25s ease, box-shadow 0.25s ease;
        }

        .week-accordion.open {
            border-color: rgba(0, 240, 255, 0.35);
            box-shadow: 0 14px 36px rgba(0, 0, 0, 0.42), 0 0 24px rgba(0, 240, 255, 0.08);
        }

        .week-trigger {
            width: 100%;
            padding: 1.2rem 1.45rem;
            background: transparent;
            border: none;
            color: var(--text-primary);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            cursor: pointer;
            text-align: left;
            transition: background 0.2s ease;
        }

        .week-trigger:hover {
            background: rgba(255, 255, 255, 0.03);
        }

        .week-trigger-left {
            display: flex;
            align-items: center;
            gap: 0.9rem;
        }

        .week-code {
            font-family: var(--font-mono);
            font-size: 0.74rem;
            font-weight: 700;
            padding: 0.32rem 0.65rem;
            border-radius: 8px;
            background: rgba(255, 30, 142, 0.14);
            border: 1px solid rgba(255, 30, 142, 0.35);
            color: #ff6db8;
            transition: all 0.25s ease;
        }

        .week-accordion.open .week-code {
            background: rgba(0, 240, 255, 0.14);
            border-color: rgba(0, 240, 255, 0.45);
            color: var(--neon-cyan);
        }

        .week-title {
            font-family: var(--font-display);
            font-size: 1.12rem;
            font-weight: 700;
            letter-spacing: 0.2px;
        }

        .week-trigger-right {
            display: flex;
            align-items: center;
            gap: 0.9rem;
        }

        .week-count-badge {
            font-family: var(--font-mono);
            font-size: 0.74rem;
            padding: 0.25rem 0.7rem;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.06);
            color: var(--text-secondary);
        }

        .week-plus {
            width: 30px;
            height: 30px;
            border-radius: 8px;
            display: grid;
            place-items: center;
            background: rgba(255, 30, 142, 0.12);
            color: var(--neon-magenta);
            font-size: 1.25rem;
            font-weight: 700;
            line-height: 1;
            transition: transform 0.25s ease, background 0.25s ease, color 0.25s ease;
        }

        .week-accordion.open .week-plus {
            transform: rotate(45deg);
            background: rgba(0, 240, 255, 0.15);
            color: var(--neon-cyan);
        }

        .week-content {
            display: none;
            padding: 0 1.45rem 1.45rem;
            border-top: 1px solid rgba(255, 255, 255, 0.06);
        }

        .week-accordion.open .week-content {
            display: block;
            animation: panelReveal 0.28s ease;
        }

        .evidences-stack {
            display: grid;
            grid-template-columns: 1fr;
            gap: 0.9rem;
            padding-top: 1.15rem;
        }

        .evidence-row-card {
            position: relative;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1.35rem;
            padding: 1.25rem 1.35rem;
            border-radius: 14px;
            background: rgba(6, 10, 21, 0.85);
            border: 1px solid rgba(255, 255, 255, 0.07);
            transition: transform 0.22s ease, border-color 0.22s ease, box-shadow 0.22s ease;
        }

        .evidence-row-card:hover {
            transform: translateX(4px);
            border-color: rgba(0, 240, 255, 0.4);
            box-shadow: 0 10px 28px rgba(0, 0, 0, 0.38);
        }

        .evidence-main {
            display: flex;
            align-items: flex-start;
            gap: 1rem;
            min-width: 0;
            flex: 1;
        }

        .file-badge-icon {
            width: 46px;
            height: 46px;
            border-radius: 12px;
            display: grid;
            place-items: center;
            flex-shrink: 0;
            font-family: var(--font-mono);
            font-size: 0.68rem;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        .file-badge-icon.pdf {
            background: rgba(255, 30, 142, 0.14);
            border: 1px solid rgba(255, 30, 142, 0.35);
            color: #ff6db8;
        }

        .file-badge-icon.img {
            background: rgba(0, 240, 255, 0.13);
            border: 1px solid rgba(0, 240, 255, 0.35);
            color: var(--neon-cyan);
        }

        .file-badge-icon.apk {
            background: rgba(52, 211, 153, 0.14);
            border: 1px solid rgba(52, 211, 153, 0.4);
            color: #34d399;
        }

        .file-badge-icon.zip {
            background: rgba(251, 191, 36, 0.14);
            border: 1px solid rgba(251, 191, 36, 0.42);
            color: #fbbf24;
        }

        .file-badge-icon.rar {
            background: rgba(192, 132, 252, 0.15);
            border: 1px solid rgba(192, 132, 252, 0.42);
            color: #c084fc;
        }

        .file-badge-icon.other {
            background: rgba(139, 92, 246, 0.15);
            border: 1px solid rgba(139, 92, 246, 0.35);
            color: #c4b5fd;
        }

        .evidence-copy h4 {
            font-family: var(--font-display);
            font-size: 1.04rem;
            font-weight: 700;
            color: var(--neon-cyan);
            margin-bottom: 0.3rem;
            line-height: 1.35;
        }

        .evidence-copy p {
            color: var(--text-secondary);
            font-size: 0.88rem;
            line-height: 1.55;
        }

        .evidence-actions {
            display: flex;
            align-items: center;
            gap: 0.6rem;
            flex-shrink: 0;
        }

        .btn-preview {
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
            padding: 0.58rem 0.95rem;
            border-radius: 10px;
            background: rgba(0, 240, 255, 0.1);
            border: 1px solid rgba(0, 240, 255, 0.35);
            color: var(--neon-cyan);
            font-size: 0.82rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
            white-space: nowrap;
        }

        .btn-preview:hover {
            background: var(--neon-cyan);
            color: #030712;
            box-shadow: 0 0 18px rgba(0, 240, 255, 0.45);
        }

        .btn-open-file {
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
            padding: 0.58rem 0.95rem;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.06);
            border: 1px solid rgba(255, 255, 255, 0.14);
            color: var(--text-primary);
            font-size: 0.82rem;
            font-weight: 700;
            transition: all 0.2s ease;
            white-space: nowrap;
        }

        .btn-open-file:hover {
            background: rgba(255, 30, 142, 0.15);
            border-color: var(--neon-magenta);
            color: #fff;
        }

        .no-file-chip {
            font-family: var(--font-mono);
            font-size: 0.76rem;
            padding: 0.45rem 0.8rem;
            border-radius: 8px;
            border: 1px dashed rgba(255, 255, 255, 0.16);
            color: var(--text-muted);
        }

        /* Empty States */
        .empty-box {
            text-align: center;
            padding: 4rem 1.5rem;
            border-radius: var(--radius-lg);
            background: var(--surface-glass);
            border: 1px dashed rgba(0, 240, 255, 0.25);
            color: var(--text-secondary);
        }

        .empty-box strong {
            display: block;
            font-family: var(--font-display);
            font-size: 1.15rem;
            color: var(--text-primary);
            margin-bottom: 0.4rem;
        }

        /* =========================================================
           PREVIEW MODAL (IMAGE LIGHTBOX & PDF VIEWER)
        ========================================================= */
        .preview-modal {
            position: fixed;
            inset: 0;
            z-index: 1000;
            background: rgba(2, 4, 10, 0.86);
            backdrop-filter: blur(12px);
            display: none;
            place-items: center;
            padding: 1.25rem;
        }

        .preview-modal.active {
            display: grid;
            animation: panelReveal 0.22s ease;
        }

        .preview-dialog {
            width: 100%;
            max-width: 980px;
            max-height: 90vh;
            display: flex;
            flex-direction: column;
            border-radius: var(--radius-lg);
            background: #080d1c;
            border: 1px solid rgba(0, 240, 255, 0.35);
            box-shadow: 0 28px 80px rgba(0, 0, 0, 0.75), 0 0 40px rgba(0, 240, 255, 0.14);
            overflow: hidden;
        }

        .preview-header {
            padding: 1rem 1.35rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            background: rgba(12, 18, 36, 0.95);
            border-bottom: 1px solid var(--border-subtle);
        }

        .preview-meta {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            min-width: 0;
        }

        .preview-week {
            font-family: var(--font-mono);
            font-size: 0.72rem;
            font-weight: 700;
            padding: 0.25rem 0.6rem;
            border-radius: 6px;
            background: var(--neon-cyan-dim);
            color: var(--neon-cyan);
            flex-shrink: 0;
        }

        .preview-title {
            font-family: var(--font-display);
            font-size: 1rem;
            font-weight: 700;
            color: var(--text-primary);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .preview-header-actions {
            display: flex;
            align-items: center;
            gap: 0.6rem;
            flex-shrink: 0;
        }

        .preview-close {
            width: 34px;
            height: 34px;
            border-radius: 9px;
            border: 1px solid rgba(255, 255, 255, 0.12);
            background: rgba(255, 255, 255, 0.05);
            color: var(--text-primary);
            font-size: 1.1rem;
            cursor: pointer;
            display: grid;
            place-items: center;
            transition: all 0.2s ease;
        }

        .preview-close:hover {
            background: rgba(255, 30, 142, 0.2);
            border-color: var(--neon-magenta);
        }

        .preview-body {
            flex: 1;
            min-height: 420px;
            background: #04060d;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: auto;
            padding: 1rem;
        }

        .preview-body img {
            max-width: 100%;
            max-height: 74vh;
            border-radius: 10px;
            object-fit: contain;
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.55);
        }

        .preview-body iframe {
            width: 100%;
            height: 74vh;
            border: none;
            border-radius: 10px;
            background: #ffffff;
        }

        /* =========================================================
           FOOTER
        ========================================================= */
        .site-footer {
            max-width: 1180px;
            margin: 0 auto;
            padding: 1.5rem 1.5rem 2.5rem;
            border-top: 1px solid rgba(255, 255, 255, 0.06);
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 1rem;
            color: var(--text-muted);
            font-size: 0.82rem;
        }

        .footer-tech {
            font-family: var(--font-mono);
            font-size: 0.74rem;
            color: var(--text-secondary);
        }

        /* =========================================================
           RESPONSIVE
        ========================================================= */
        @media (max-width: 960px) {
            .hero-grid {
                grid-template-columns: 1fr;
                text-align: center;
                gap: 2rem;
            }

            .identity-bio {
                margin-left: auto;
                margin-right: auto;
            }

            .hero-actions {
                justify-content: center;
            }

            .telemetry-strip {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 780px) {
            .topbar-inner {
                grid-template-columns: 1fr auto;
                grid-template-rows: auto auto;
            }

            .nav-pill {
                grid-column: 1 / -1;
                grid-row: 2;
                justify-self: center;
                width: 100%;
                justify-content: center;
            }

            .nav-tab {
                flex: 1;
                justify-content: center;
            }

            .bento-grid {
                grid-template-columns: 1fr;
            }

            .evidence-row-card {
                flex-direction: column;
                align-items: stretch;
            }

            .evidence-actions {
                justify-content: flex-end;
            }
        }

        @media (max-width: 520px) {
            .hero-card {
                padding: 1.65rem 1.25rem;
            }

            .avatar-frame {
                width: 176px;
                height: 176px;
            }

            .telemetry-strip {
                grid-template-columns: 1fr;
            }

            .brand-sub {
                display: none;
            }
        }

        :focus-visible {
            outline: 2px solid var(--neon-cyan);
            outline-offset: 3px;
        }

        @media (prefers-reduced-motion: reduce) {
            *, *::before, *::after {
                animation-duration: 0.01ms !important;
                transition-duration: 0.01ms !important;
                scroll-behavior: auto !important;
            }
        }
    </style>
</head>
<body>

<div class="bg-ambient" aria-hidden="true"></div>
<div class="bg-grid" aria-hidden="true"></div>

<!-- =========================================================
     TOPBAR NAVIGATION
========================================================= -->
<header class="topbar">
    <div class="topbar-inner">
        <a href="/" class="brand" aria-label="Inicio del Portafolio de Ricardo Coronel">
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
            <div class="brand-text">
                <span class="brand-name">Ricardo Coronel</span>
                <span class="brand-sub">Portafolio Académico</span>
            </div>
        </a>

        <nav class="nav-pill" role="tablist" aria-label="Secciones del portafolio">
            <button type="button"
                    id="tabBtnPerfil"
                    class="nav-tab active"
                    role="tab"
                    aria-selected="true"
                    aria-controls="vistaPerfil"
                    onclick="cambiarVista('perfil')">
                Perfil
            </button>
            <button type="button"
                    id="tabBtnEvidencias"
                    class="nav-tab"
                    role="tab"
                    aria-selected="false"
                    aria-controls="vistaEvidencias"
                    onclick="cambiarVista('evidencias')">
                Evidencias
                <span class="nav-count">${fn:length(evidencias)}</span>
            </button>
        </nav>

        <a href="/login" class="admin-btn">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
            </svg>
            Panel Admin
        </a>
    </div>
</header>

<!-- =========================================================
     MAIN CONTENT
========================================================= -->
<main class="page-shell">

    <!-- ==================== VISTA 1: PERFIL ==================== -->
    <section id="vistaPerfil" class="view-panel active" role="tabpanel" aria-labelledby="tabBtnPerfil">
        <div class="section-heading">
            <div class="eyebrow">
                <span class="pulse-dot"></span>
                SYSTEM.IDENTITY // PORTAFOLIO ACTIVO
            </div>
            <h1 class="display-title">Información General</h1>
            <p class="section-subtitle">
                Arquitectura backend, desarrollo web escalable y registro documentado de evidencias académicas.
            </p>
        </div>

        <!-- Hero Identity Card -->
        <article class="hero-card">
            <div class="hero-grid">
                <div class="avatar-column">
                    <div class="avatar-frame">
                        <div class="avatar-inner">
                            <c:choose>
                                <c:when test="${apariencia != null and apariencia.tieneFotoPerfil}">
                                    <img src="${apariencia.fotoPerfilUrl}"
                                         alt="Foto de perfil de Ricardo Samuel Coronel Rojas"
                                         class="avatar-photo" />
                                </c:when>
                                <c:otherwise>
                                    <span class="avatar-monogram">RC</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                    <div class="avatar-badge">
                        <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><polyline points="16 18 22 12 16 6"></polyline><polyline points="8 6 2 12 8 18"></polyline></svg>
                        JAVA 21 · SPRING BOOT
                    </div>
                </div>

                <div>
                    <div class="identity-status">
                        <span class="pulse-dot"></span>
                        Disponible para proyectos de ingeniería web
                    </div>
                    <h2 class="identity-name">Ricardo Samuel Coronel Rojas</h2>
                    <div class="identity-role">Desarrollo Web &amp; Backend</div>
                    <p class="identity-bio">
                        Desarrollador enfocado en la construcción de aplicaciones web robustas y escalables bajo
                        arquitectura MVC, integración de bases de datos relacionales en la nube y despliegues
                        modernos con contenedores Docker en Microsoft Azure.
                    </p>
                    <div class="hero-actions">
                        <button type="button" class="btn-neon-primary" onclick="cambiarVista('evidencias')">
                            Explorar Evidencias (${fn:length(evidencias)})
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                        </button>
                        <a href="/login" class="btn-neon-ghost">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9c.26.6.85 1 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"></path></svg>
                            Gestionar Portafolio
                        </a>
                    </div>
                </div>
            </div>
        </article>

        <!-- Live Telemetry KPI Strip -->
        <div class="telemetry-strip">
            <div class="telemetry-card">
                <div class="telemetry-icon cyan">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line></svg>
                </div>
                <div>
                    <div class="telemetry-label">Evidencias</div>
                    <div class="telemetry-value">${fn:length(evidencias)}</div>
                </div>
            </div>

            <div class="telemetry-card">
                <div class="telemetry-icon magenta">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
                </div>
                <div>
                    <div class="telemetry-label">Semanas</div>
                    <div class="telemetry-value">${totalSemanas}</div>
                </div>
            </div>

            <div class="telemetry-card">
                <div class="telemetry-icon violet">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="12 2 2 7 12 12 22 7 12 2"></polygon><polyline points="2 17 12 22 22 17"></polyline><polyline points="2 12 12 17 22 12"></polyline></svg>
                </div>
                <div>
                    <div class="telemetry-label">Arquitectura</div>
                    <div class="telemetry-value">Spring MVC</div>
                </div>
            </div>

            <div class="telemetry-card">
                <div class="telemetry-icon green">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 10h-1.26A8 8 0 1 0 9 20h9a5 5 0 0 0 0-10z"></path></svg>
                </div>
                <div>
                    <div class="telemetry-label">Despliegue</div>
                    <div class="telemetry-value">Azure Cloud</div>
                </div>
            </div>
        </div>

        <!-- Bento Tech Stack -->
        <div class="stack-header">
            <h2>Stack Tecnológico &amp; Arquitectura</h2>
            <span>04 MÓDULOS CORE</span>
        </div>

        <div class="bento-grid">
            <article class="stack-card">
                <div class="stack-card-top">
                    <span class="stack-cat">Lenguajes Principales</span>
                    <div class="stack-svg">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="16 18 22 12 16 6"></polyline><polyline points="8 6 2 12 8 18"></polyline></svg>
                    </div>
                </div>
                <div class="stack-pills">
                    <span class="tech-pill">Java 21</span>
                    <span class="tech-pill alt">PHP</span>
                </div>
                <p class="stack-desc">
                    Programación orientada a objetos moderna, tipado sólido y lógica backend orientada a mantenibilidad.
                </p>
            </article>

            <article class="stack-card">
                <div class="stack-card-top">
                    <span class="stack-cat">Arquitectura &amp; Frameworks</span>
                    <div class="stack-svg">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
                    </div>
                </div>
                <div class="stack-pills">
                    <span class="tech-pill">Spring Boot</span>
                    <span class="tech-pill alt">Patrón MVC</span>
                </div>
                <p class="stack-desc">
                    Separación limpia entre controladores, servicios, repositorios JPA y vistas dinámicas con JSP/JSTL.
                </p>
            </article>

            <article class="stack-card">
                <div class="stack-card-top">
                    <span class="stack-cat">Bases de Datos</span>
                    <div class="stack-svg">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><ellipse cx="12" cy="5" rx="9" ry="3"></ellipse><path d="M21 12c0 1.66-4 3-9 3s-9-1.34-9-3"></path><path d="M3 5v14c0 1.66 4 3 9 3s9-1.34 9-3V5"></path></svg>
                    </div>
                </div>
                <div class="stack-pills">
                    <span class="tech-pill">MySQL</span>
                    <span class="tech-pill alt">TiDB Cloud</span>
                </div>
                <p class="stack-desc">
                    Diseño relacional normalizado, persistencia distribuida y sincronización segura en la nube.
                </p>
            </article>

            <article class="stack-card">
                <div class="stack-card-top">
                    <span class="stack-cat">Infraestructura</span>
                    <div class="stack-svg">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path><polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline><line x1="12" y1="22.08" x2="12" y2="12"></line></svg>
                    </div>
                </div>
                <div class="stack-pills">
                    <span class="tech-pill">Docker</span>
                    <span class="tech-pill alt">Azure App Service</span>
                </div>
                <p class="stack-desc">
                    Empaquetado multi-stage en imágenes Alpine ligeras y despliegue productivo automatizado.
                </p>
            </article>
        </div>
    </section>

    <!-- ==================== VISTA 2: EVIDENCIAS ==================== -->
    <section id="vistaEvidencias" class="view-panel" role="tabpanel" aria-labelledby="tabBtnEvidencias">
        <div class="section-heading">
            <div class="eyebrow">
                <span class="pulse-dot"></span>
                ARCHIVE.INDEX // ${fn:length(evidencias)} ARCHIVOS EN ${totalSemanas} SEMANAS
            </div>
            <h1 class="display-title">Repositorio de Archivos</h1>
            <p class="section-subtitle">
                Explora, filtra y previsualiza las actividades, infografías y documentos académicos por semana.
            </p>
        </div>

        <c:choose>
            <c:when test="${empty evidencias}">
                <div class="empty-box">
                    <strong>No hay evidencias registradas todavía</strong>
                    <p>Las actividades y documentos aparecerán aquí automáticamente al publicarse desde el Panel Admin.</p>
                </div>
            </c:when>
            <c:otherwise>
                <!-- Search & Controls -->
                <div class="repo-toolbar">
                    <div class="search-wrap">
                        <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
                        <input type="text"
                               id="repoSearchInput"
                               class="repo-search"
                               placeholder="Buscar por semana, título o descripción..."
                               oninput="filtrarEvidenciasPublico()" />
                        <button type="button" id="repoSearchClear" class="search-clear" onclick="limpiarBusqueda()" aria-label="Limpiar búsqueda">✕</button>
                    </div>
                    <button type="button" id="btnToggleAll" class="btn-toggle-all" onclick="alternarTodasSemanas()">
                        Expandir todo
                    </button>
                </div>

                <!-- Week Filter Pills -->
                <div class="week-pills" id="weekPills">
                    <button type="button" class="week-pill active" data-week="ALL" onclick="filtrarPorSemana('ALL', this)">
                        Todas (${fn:length(evidencias)})
                    </button>
                    <c:forEach items="${semanasUnicas}" var="sem">
                        <button type="button"
                                class="week-pill"
                                data-week="${fn:escapeXml(fn:toLowerCase(sem))}"
                                onclick="filtrarPorSemana(this.getAttribute('data-week'), this)">
                            <c:out value="${sem}" />
                        </button>
                    </c:forEach>
                </div>

                <!-- Accordion Grouped by Week -->
                <div class="accordion-list" id="accordionList">
                    <c:set var="semanaActual" value="__INIT__" />
                    <c:set var="indiceSemana" value="0" />

                    <c:forEach items="${evidencias}" var="item">
                        <c:set var="semanaItem" value="${empty item.semana ? 'Sin semana' : item.semana}" />
                        <c:if test="${semanaItem != semanaActual}">
                            <c:if test="${semanaActual ne '__INIT__'}">
                                        </div>
                                    </div>
                                </article>
                            </c:if>

                            <c:set var="indiceSemana" value="${indiceSemana + 1}" />
                            <c:set var="semanaActual" value="${semanaItem}" />

                            <article class="week-accordion ${indiceSemana == 1 ? 'open' : ''}"
                                     data-week-key="${fn:escapeXml(fn:toLowerCase(semanaItem))}">
                                <button type="button"
                                        class="week-trigger"
                                        aria-expanded="${indiceSemana == 1 ? 'true' : 'false'}"
                                        onclick="toggleSemana(this)">
                                    <div class="week-trigger-left">
                                        <span class="week-code">
                                            #<c:if test="${indiceSemana < 10}">0</c:if>${indiceSemana}
                                        </span>
                                        <span class="week-title"><c:out value="${semanaItem}" /></span>
                                    </div>
                                    <div class="week-trigger-right">
                                        <span class="week-count-badge"></span>
                                        <span class="week-plus" aria-hidden="true">+</span>
                                    </div>
                                </button>
                                <div class="week-content">
                                    <div class="evidences-stack">
                        </c:if>

                        <c:set var="urlLower" value="${fn:toLowerCase(item.imagenUrl)}" />
                        <c:set var="tieneArchivo" value="${not empty item.imagenUrl and item.imagenUrl ne '#'}" />
                        <c:set var="esPdf" value="${tieneArchivo and fn:endsWith(urlLower, '.pdf')}" />
                        <c:set var="esApk" value="${tieneArchivo and fn:endsWith(urlLower, '.apk')}" />
                        <c:set var="esZip" value="${tieneArchivo and fn:endsWith(urlLower, '.zip')}" />
                        <c:set var="esRar" value="${tieneArchivo and fn:endsWith(urlLower, '.rar')}" />
                        <c:set var="esImagen" value="${tieneArchivo and (fn:endsWith(urlLower, '.png') or fn:endsWith(urlLower, '.jpg') or fn:endsWith(urlLower, '.jpeg') or fn:endsWith(urlLower, '.webp') or fn:endsWith(urlLower, '.gif'))}" />

                        <div class="evidence-row-card"
                             data-search="${fn:escapeXml(fn:toLowerCase(item.semana))} ${fn:escapeXml(fn:toLowerCase(item.titulo))} ${fn:escapeXml(fn:toLowerCase(item.descripcion))}">
                            <div class="evidence-main">
                                <c:choose>
                                    <c:when test="${esPdf}">
                                        <div class="file-badge-icon pdf">PDF</div>
                                    </c:when>
                                    <c:when test="${esApk}">
                                        <div class="file-badge-icon apk">APK</div>
                                    </c:when>
                                    <c:when test="${esZip}">
                                        <div class="file-badge-icon zip">ZIP</div>
                                    </c:when>
                                    <c:when test="${esRar}">
                                        <div class="file-badge-icon rar">RAR</div>
                                    </c:when>
                                    <c:when test="${esImagen}">
                                        <div class="file-badge-icon img">IMG</div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="file-badge-icon other">DOC</div>
                                    </c:otherwise>
                                </c:choose>

                                <div class="evidence-copy">
                                    <h4><c:out value="${item.titulo}" /></h4>
                                    <p><c:out value="${item.descripcion}" /></p>
                                </div>
                            </div>

                            <div class="evidence-actions">
                                <c:choose>
                                    <c:when test="${tieneArchivo}">
                                        <c:if test="${esPdf or esImagen}">
                                            <button type="button"
                                                    class="btn-preview"
                                                    data-url="${fn:escapeXml(item.imagenUrl)}"
                                                    data-titulo="${fn:escapeXml(item.titulo)}"
                                                    data-semana="${fn:escapeXml(item.semana)}"
                                                    data-tipo="${esPdf ? 'pdf' : 'img'}"
                                                    onclick="abrirPreview(this)">
                                                Vista Previa
                                            </button>
                                        </c:if>
                                        <c:choose>
                                            <c:when test="${esApk}">
                                                <a href="${fn:escapeXml(item.imagenUrl)}"
                                                   download
                                                   class="btn-open-file">
                                                    Descargar APK ⬇
                                                </a>
                                            </c:when>
                                            <c:when test="${esZip}">
                                                <a href="${fn:escapeXml(item.imagenUrl)}"
                                                   download
                                                   class="btn-open-file">
                                                    Descargar ZIP ⬇
                                                </a>
                                            </c:when>
                                            <c:when test="${esRar}">
                                                <a href="${fn:escapeXml(item.imagenUrl)}"
                                                   download
                                                   class="btn-open-file">
                                                    Descargar RAR ⬇
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="${fn:escapeXml(item.imagenUrl)}"
                                                   target="_blank"
                                                   rel="noopener noreferrer"
                                                   class="btn-open-file">
                                                    Ver Archivo ↗
                                                </a>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="no-file-chip">Sin adjunto</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </c:forEach>

                    <c:if test="${not empty evidencias}">
                                </div>
                            </div>
                        </article>
                    </c:if>
                </div>

                <div id="emptySearchBox" class="empty-box" style="display: none; margin-top: 1rem;">
                    <strong>Sin coincidencias para tu búsqueda</strong>
                    <p>Intenta con otro término o selecciona "Todas" las semanas.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </section>

</main>

<!-- =========================================================
     FOOTER
========================================================= -->
<footer class="site-footer">
    <span>© Ricardo Samuel Coronel Rojas · E-Portafolio Académico</span>
    <span class="footer-tech">Java 21 · Spring Boot · Docker · Azure App Service</span>
</footer>

<!-- =========================================================
     INTERACTIVE FILE PREVIEW MODAL
========================================================= -->
<div id="previewModal" class="preview-modal" role="dialog" aria-modal="true" aria-labelledby="previewModalTitle">
    <div class="preview-dialog">
        <div class="preview-header">
            <div class="preview-meta">
                <span id="previewModalWeek" class="preview-week"></span>
                <h3 id="previewModalTitle" class="preview-title"></h3>
            </div>
            <div class="preview-header-actions">
                <a id="previewModalOpenLink" href="#" target="_blank" rel="noopener noreferrer" class="btn-open-file">
                    Abrir ↗
                </a>
                <button type="button" class="preview-close" onclick="cerrarPreview()" aria-label="Cerrar vista previa">✕</button>
            </div>
        </div>
        <div id="previewModalBody" class="preview-body"></div>
    </div>
</div>

<!-- =========================================================
     INTERACTIVE SCRIPTS
========================================================= -->
<script>
    let semanaSeleccionada = 'ALL';
    let todoExpandido = false;

    function cambiarVista(vista) {
        const esEvidencias = vista === 'evidencias';
        const vistaPerfil = document.getElementById('vistaPerfil');
        const vistaEvidencias = document.getElementById('vistaEvidencias');
        const btnPerfil = document.getElementById('tabBtnPerfil');
        const btnEvidencias = document.getElementById('tabBtnEvidencias');

        vistaPerfil.classList.toggle('active', !esEvidencias);
        vistaEvidencias.classList.toggle('active', esEvidencias);

        btnPerfil.classList.toggle('active', !esEvidencias);
        btnPerfil.setAttribute('aria-selected', String(!esEvidencias));

        btnEvidencias.classList.toggle('active', esEvidencias);
        btnEvidencias.setAttribute('aria-selected', String(esEvidencias));

        if (history.replaceState) {
            history.replaceState(null, '', esEvidencias ? '#evidencias' : '#perfil');
        }
        window.scrollTo({ top: 0, behavior: 'smooth' });
    }

    function toggleSemana(triggerBtn) {
        const accordion = triggerBtn.closest('.week-accordion');
        const isOpen = accordion.classList.toggle('open');
        triggerBtn.setAttribute('aria-expanded', String(isOpen));
    }

    function alternarTodasSemanas() {
        const accordions = document.querySelectorAll('.week-accordion');
        todoExpandido = !todoExpandido;
        accordions.forEach(function(acc) {
            if (acc.style.display !== 'none') {
                acc.classList.toggle('open', todoExpandido);
                const btn = acc.querySelector('.week-trigger');
                if (btn) btn.setAttribute('aria-expanded', String(todoExpandido));
            }
        });
        const btnAll = document.getElementById('btnToggleAll');
        if (btnAll) {
            btnAll.textContent = todoExpandido ? 'Contraer todo' : 'Expandir todo';
        }
    }

    function filtrarPorSemana(weekKey, pillBtn) {
        semanaSeleccionada = weekKey;
        document.querySelectorAll('.week-pill').forEach(function(p) {
            p.classList.remove('active');
        });
        if (pillBtn) pillBtn.classList.add('active');
        filtrarEvidenciasPublico();
    }

    function limpiarBusqueda() {
        const input = document.getElementById('repoSearchInput');
        if (input) {
            input.value = '';
            filtrarEvidenciasPublico();
            input.focus();
        }
    }

    function actualizarContadoresSemanas() {
        document.querySelectorAll('.week-accordion').forEach(function(acc) {
            const visibles = acc.querySelectorAll('.evidence-row-card:not([data-hidden="true"])').length;
            const badge = acc.querySelector('.week-count-badge');
            if (badge) {
                badge.textContent = visibles + (visibles === 1 ? ' archivo' : ' archivos');
            }
        });
    }

    function filtrarEvidenciasPublico() {
        const input = document.getElementById('repoSearchInput');
        const clearBtn = document.getElementById('repoSearchClear');
        const query = input ? input.value.toLowerCase().trim() : '';

        if (clearBtn) {
            clearBtn.classList.toggle('visible', query.length > 0);
        }

        let totalVisibles = 0;
        const accordions = document.querySelectorAll('.week-accordion');

        accordions.forEach(function(acc) {
            const weekKey = acc.getAttribute('data-week-key') || '';
            const coincideSemana = (semanaSeleccionada === 'ALL' || weekKey === semanaSeleccionada);
            const cards = acc.querySelectorAll('.evidence-row-card');
            let visiblesEnSemana = 0;

            cards.forEach(function(card) {
                const haystack = card.getAttribute('data-search') || '';
                const match = coincideSemana && (query === '' || haystack.indexOf(query) !== -1);
                card.style.display = match ? '' : 'none';
                card.setAttribute('data-hidden', match ? 'false' : 'true');
                if (match) visiblesEnSemana++;
            });

            if (visiblesEnSemana > 0) {
                acc.style.display = '';
                totalVisibles += visiblesEnSemana;
                if (query !== '' || semanaSeleccionada !== 'ALL') {
                    acc.classList.add('open');
                    const btn = acc.querySelector('.week-trigger');
                    if (btn) btn.setAttribute('aria-expanded', 'true');
                }
            } else {
                acc.style.display = 'none';
            }
        });

        actualizarContadoresSemanas();

        const emptyBox = document.getElementById('emptySearchBox');
        if (emptyBox) {
            emptyBox.style.display = totalVisibles === 0 ? 'block' : 'none';
        }
    }

    function abrirPreview(btn) {
        const url = btn.getAttribute('data-url') || '';
        const titulo = btn.getAttribute('data-titulo') || '';
        const semana = btn.getAttribute('data-semana') || '';
        const tipo = btn.getAttribute('data-tipo') || '';

        const modal = document.getElementById('previewModal');
        const body = document.getElementById('previewModalBody');
        document.getElementById('previewModalWeek').textContent = semana;
        document.getElementById('previewModalTitle').textContent = titulo;
        document.getElementById('previewModalOpenLink').setAttribute('href', url);

        body.innerHTML = '';
        if (tipo === 'pdf') {
            const iframe = document.createElement('iframe');
            iframe.src = url;
            iframe.title = titulo;
            body.appendChild(iframe);
        } else {
            const img = document.createElement('img');
            img.src = url;
            img.alt = titulo;
            body.appendChild(img);
        }

        modal.classList.add('active');
        document.body.style.overflow = 'hidden';
    }

    function cerrarPreview() {
        const modal = document.getElementById('previewModal');
        const body = document.getElementById('previewModalBody');
        modal.classList.remove('active');
        body.innerHTML = '';
        document.body.style.overflow = '';
    }

    // Subtle cursor spotlight for stack bento cards
    document.querySelectorAll('.stack-card').forEach(function(card) {
        card.addEventListener('mousemove', function(e) {
            const rect = card.getBoundingClientRect();
            card.style.setProperty('--mx', (e.clientX - rect.left) + 'px');
            card.style.setProperty('--my', (e.clientY - rect.top) + 'px');
        });
    });

    // Backdrop and ESC handling for preview modal
    document.getElementById('previewModal').addEventListener('click', function(e) {
        if (e.target === this) cerrarPreview();
    });

    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') cerrarPreview();
    });

    // Init state from URL hash & count badges
    window.addEventListener('DOMContentLoaded', function() {
        actualizarContadoresSemanas();
        if (window.location.hash === '#evidencias') {
            cambiarVista('evidencias');
        }
    });
</script>

</body>
</html>

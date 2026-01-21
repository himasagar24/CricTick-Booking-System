<style>
    :root {
        --admin-bg: #0f172a;
        --sidebar-bg: #1e1b4b;
        --accent-lime: #bef264;
        --text-dim: #94a3b8;
    }
    .sidebar {
        width: 280px; height: 100vh; background: var(--sidebar-bg);
        position: fixed; left: 0; top: 0; padding: 40px 20px;
        border-right: 1px solid rgba(190, 242, 100, 0.1);
    }
    .nav-group { display: flex; flex-direction: column; gap: 8px; margin-top: 40px; }
    .nav-link {
        text-decoration: none; color: var(--text-dim); padding: 14px 20px;
        border-radius: 12px; font-weight: 700; transition: 0.3s;
        display: flex; align-items: center; gap: 12px;
    }
    .nav-link:hover, .nav-link.active {
        background: rgba(190, 242, 100, 0.1); color: var(--accent-lime);
    }
</style>

<div class="sidebar">
    <div style="font-size: 1.8rem; font-weight: 900; color: white; padding-left: 15px;">
        Cric<span style="color: var(--accent-lime);">Tick</span>
        <div style="font-size: 0.6rem; text-transform: uppercase; letter-spacing: 2px; color: var(--accent-lime);">Admin Control</div>
    </div>

    <div class="nav-group">
        <a href="tourlist.jsp" class="nav-link">TOURNAMENTS</a>
        <a href="matches" class="nav-link">ALL MATCHES</a>
        <a href="asigntour.jsp" class="nav-link">ASSIGN TOURNAMENTS</a>
        <a href="Stadium.jsp" class="nav-link">STADIUMS</a>
        <div style="margin-top: 50px; border-top: 1px solid rgba(255,255,255,0.05); padding-top: 20px;">
            <a href="logout" class="nav-link" style="color: #ef4444;">LOG OUT</a>
        </div>
    </div>
</div>
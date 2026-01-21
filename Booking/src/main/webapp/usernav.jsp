<%-- nav.jsp --%>
<style>
    :root {
        --nav-bg: rgba(15, 23, 42, 0.9);
        --accent-green: #bef264;
        --text-gray: #94a3b8;
    }

    .main-nav {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 70px;
        background: var(--nav-bg);
        backdrop-filter: blur(15px);
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0 5%;
        z-index: 1000;
    }

    .nav-logo {
        font-weight: 900;
        font-size: 1.4rem;
        letter-spacing: 1px;
        color: #fff;
        text-decoration: none;
    }

    .nav-logo span { color: var(--accent-green); }

    .nav-links {
        display: flex;
        gap: 30px;
        list-style: none;
    }

    .nav-links a {
        text-decoration: none;
        color: var(--text-gray);
        font-weight: 500;
        font-size: 0.95rem;
        transition: 0.3s;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .nav-links a:hover, .nav-links a.active {
        color: var(--accent-green);
    }

    .nav-profile {
        display: flex;
        align-items: center;
        gap: 12px;
        background: rgba(255,255,255,0.05);
        padding: 8px 18px;
        border-radius: 50px;
        border: 1px solid rgba(255,255,255,0.1);
        color: #fff;
        text-decoration: none;
        font-size: 0.9rem;
    }

    .profile-icon {
        width: 30px;
        height: 30px;
        background: var(--accent-green);
        border-radius: 50%;
        color: #000;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: bold;
    }

    /* Padding for page content so it doesn't hide under the fixed nav */
    .content-wrapper {
        padding-top: 100px;
        padding-left: 5%;
        padding-right: 5%;
    }
</style>

<nav class="main-nav">
    <a href="home.jsp" class="nav-logo">CRIC<span>TICK</span></a>
    
    <ul class="nav-links">
        <li><a href="stadiums.jsp">Stadiums</a></li>
        <li><a href="matches.jsp">Matches</a></li>
        <li><a href="tournaments.jsp">Tournaments</a></li>
        <li><a href="myBookings.jsp">My Bookings</a></li>
    </ul>

    <a href="profile.jsp" class="nav-profile">
        <span>User Name</span>
        <div class="profile-icon">U</div>
    </a>
</nav>
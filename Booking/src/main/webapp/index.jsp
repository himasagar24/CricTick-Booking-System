<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CricTick | Stadium Access</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;700;900&family=Playfair+Display:ital,wght@1,900&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-dark: #020617;
            --accent: #bef264; 
            --glass-white: rgba(255, 255, 255, 0.03);
            --border: rgba(255, 255, 255, 0.1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Outfit', sans-serif;
        }

        body {
            background-color: var(--bg-dark);
            color: #ffffff;
            height: 100vh;
            overflow: hidden;
        }

        /* Background Visuals */
        .page-wrapper {
            display: flex;
            height: 100vh;
            background: radial-gradient(circle at top right, rgba(190, 242, 100, 0.1), transparent),
                        url('https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?auto=format&fit=crop&w=1920&q=80');
            background-size: cover;
            background-position: center;
        }

        /* Left Side: Branding/Content */
        .content-side {
            flex: 1.2;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 0 8%;
            background: linear-gradient(to right, var(--bg-dark) 40%, transparent);
        }

        .tagline {
            color: var(--accent);
            text-transform: uppercase;
            letter-spacing: 4px;
            font-weight: 700;
            font-size: 0.9rem;
            margin-bottom: 1rem;
        }

        .hero-text {
            font-size: 5rem;
            font-weight: 900;
            line-height: 0.9;
            margin-bottom: 2rem;
        }

        .hero-text em {
            font-family: 'Playfair Display', serif;
            font-weight: 900;
            color: transparent;
            -webkit-text-stroke: 1px white;
        }

        .features {
            display: flex;
            gap: 20px;
            margin-top: 20px;
        }

        .feature-item {
            font-size: 0.8rem;
            color: #94a3b8;
            border-left: 2px solid var(--accent);
            padding-left: 10px;
        }

        /* Right Side: Login Panel */
        .login-side {
            flex: 0.8;
            display: flex;
            align-items: center;
            justify-content: center;
            padding-right: 5%;
        }

        .login-card {
            background: rgba(15, 23, 42, 0.8);
            backdrop-filter: blur(20px);
            padding: 3rem;
            border-radius: 32px;
            border: 1px solid var(--border);
            width: 100%;
            max-width: 420px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
        }

        .login-card h2 {
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }

        .login-card p {
            color: #94a3b8;
            margin-bottom: 2rem;
            font-size: 0.9rem;
        }

        .input-group {
            margin-bottom: 1.5rem;
        }

        .input-group label {
            display: block;
            font-size: 0.8rem;
            margin-bottom: 0.5rem;
            color: #cbd5e1;
        }

        .input-group input {
            width: 100%;
            padding: 1rem;
            background: var(--glass-white);
            border: 1px solid var(--border);
            border-radius: 12px;
            color: white;
            outline: none;
            transition: 0.3s;
        }

        .input-group input:focus {
            border-color: var(--accent);
            background: rgba(255,255,255,0.05);
        }

        .btn-login {
            width: 100%;
            padding: 1rem;
            background: var(--accent);
            color: #000;
            border: none;
            border-radius: 12px;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 1rem;
        }

        .btn-login:hover {
            box-shadow: 0 0 20px rgba(190, 242, 100, 0.4);
            transform: translateY(-2px);
        }

        .footer-links {
            margin-top: 2rem;
            text-align: center;
            font-size: 0.8rem;
            color: #64748b;
        }

        .footer-links a {
            color: var(--accent);
            text-decoration: none;
        }
    </style>
</head>
<body>

    <div class="page-wrapper">
        <div class="content-side">
            <div class="tagline">The Home of Cricket</div>
            <h1 class="hero-text">
                WITNESS <br> <em>LEGENDS</em> <br> IN ACTION.
            </h1>
            
        </div>

        <div class="login-side">
            <div class="login-card">
                <h2>Welcome Back</h2>
                <p>Login to secure your stadium seats.</p>
                
                <form action="login" method="POST">
                    <div class="input-group">
                        <label>Email Address</label>
                        <input type="email" name="email" placeholder="name@example.com" required>
                    </div>
                    
                    <div class="input-group">
                        <label>Password</label>
                        <input type="password" name="password" placeholder="••••••••" required>
                    </div>

                    <button type="submit" class="btn-login">Login</button>
                </form>

                <div class="footer-links">
                    Don't have an account? <a href="signup.jsp">Register Now</a>
                </div>
            </div>
        </div>
    </div>

</body>
</html>
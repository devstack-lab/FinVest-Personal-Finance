<%-- 
    Document   : index
    Created on : 19-Dec-2025, 7:31:45 pm
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>FinVest | Register</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 80px;
            background: linear-gradient(135deg, #0f172a, #020617);
            color: white;
            overflow: hidden;
        }

        /* LEFT BRAND */
        .brand-area {
            max-width: 520px;
            text-align: left;
            animation: fadeUp 1.2s ease;
        }

        .brand {
            font-size: 64px;
            font-weight: 700;
            letter-spacing: 2px;
            background: linear-gradient(135deg, #38bdf8, #22c55e);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 16px;
        }

        .tagline {
            font-size: 20px;
            color: #e5e7eb;
            line-height: 1.6;
        }

        .highlight {
            color: #38bdf8;
            font-weight: 500;
        }

        /* RIGHT REGISTER BOX */
        .register-box {
            width: 320px;
            background: white;
            padding: 28px;
            border-radius: 14px;
            box-shadow: 0 25px 60px rgba(0,0,0,0.4);
            animation: slideRight 1.1s ease;
        }

        .register-box h3 {
            text-align: center;
            margin-bottom: 20px;
            color: #020617;
            font-weight: 600;
        }

        .input-box {
            margin-bottom: 14px;
        }

        .input-box input {
            width: 100%;
            padding: 11px;
            border-radius: 8px;
            border: 1px solid #cbd5f5;
            outline: none;
            font-size: 14px;
        }

        .input-box input:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 2px rgba(37,99,235,0.2);
        }

        .btn {
            width: 100%;
            padding: 11px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(135deg, #2563eb, #22c55e);
            color: white;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn:hover {
            transform: scale(1.03);
            box-shadow: 0 12px 30px rgba(34,197,94,0.4);
        }

        .login-link {
            color:black;
            margin-top: 12px;
            text-align: center;
            font-size: 13px;
        }

        .login-link a {
            color: #2563eb;
            text-decoration: none;
            font-weight: 500;
        }

        /* ANIMATIONS */
        @keyframes slideRight {
            from {
                opacity: 0;
                transform: translateX(60px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes fadeUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* RESPONSIVE */
        @media(max-width: 900px) {
            body {
                flex-direction: column;
                justify-content: center;
                padding: 40px;
                text-align: center;
            }

            .brand-area {
                text-align: center;
                margin-bottom: 40px;
            }
        }
    </style>
</head>

<body>

<!-- LEFT BRAND -->
<div class="brand-area">
    <div class="brand">FinVest</div>
    <div class="tagline">
        Smart finance for a <span class="highlight">secure future</span>.<br>
        Track budgets, plan savings,<br>
        and grow your money with confidence.
    </div>
</div>

<!-- RIGHT REGISTER -->
<div class="register-box">
    <h3>Create Account</h3>

    <form action="RegisterServlet" method="post">
        <div class="input-box">
            <input type="text" name="name" placeholder="Full Name" required>
        </div>

        <div class="input-box">
            <input type="email" name="email" placeholder="Email Address" required>
        </div>

        <div class="input-box">
            <input type="password" name="password" placeholder="Password" required>
        </div>

        <button class="btn">Sign Up</button>
    </form>

    <div class="login-link">
        Already have an account?
        <a href="login.jsp">Login</a>
    </div>
</div>

</body>
</html>

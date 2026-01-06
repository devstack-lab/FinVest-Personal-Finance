<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("userEmail") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard | FinVest</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    min-height:100vh;
    background:linear-gradient(-45deg,#0f2027,#203a43,#2c5364);
    background-size:400% 400%;
    animation:bg 12s ease infinite;
    color:#fff;
}

@keyframes bg{
    0%{background-position:0% 50%}
    50%{background-position:100% 50%}
    100%{background-position:0% 50%}
}

/* ===== HEADER ===== */
header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:20px 50px;
    background:rgba(0,0,0,0.45);
}

header h1{
    font-size:28px;
    letter-spacing:2px;
}

header .actions a{
    margin-left:15px;
    text-decoration:none;
    padding:10px 22px;
    background:#00c6ff;
    color:#000;
    border-radius:25px;
    font-weight:bold;
}

/* ===== HERO SECTION ===== */
.hero{
    text-align:center;
    padding:60px 20px 40px;
}

.hero h2{
    font-size:36px;
    margin-bottom:10px;
    animation:fadeUp 1s ease;
}

.hero p{
    font-size:16px;
    opacity:0.85;
    animation:fadeUp 1.3s ease;
}

/* ===== CARDS ===== */
.cards{
    display:flex;
    justify-content:center;
    gap:30px;
    flex-wrap:wrap;
    margin:40px auto 80px;
    max-width:1000px;
}

.card{
    width:300px;
    background:rgba(255,255,255,0.18);
    backdrop-filter:blur(12px);
    border-radius:22px;
    padding:30px;
    text-align:center;
    animation:fadeUp 1.6s ease;
    transition:transform .3s ease, box-shadow .3s ease;
}

.card:hover{
    transform:translateY(-8px);
    box-shadow:0 15px 30px rgba(0,0,0,.4);
}

.card h3{
    margin-bottom:12px;
    font-size:22px;
}

.card p{
    font-size:14px;
    opacity:.9;
}

.card a{
    display:inline-block;
    margin-top:18px;
    padding:10px 26px;
    background:#00c6ff;
    color:#000;
    border-radius:25px;
    font-weight:bold;
    text-decoration:none;
}

/* ===== FOOTER ===== */
footer{
    text-align:center;
    padding:15px;
    background:rgba(0,0,0,.4);
    font-size:14px;
}

/* ===== ANIMATION ===== */
@keyframes fadeUp{
    from{opacity:0;transform:translateY(30px)}
    to{opacity:1;transform:translateY(0)}
}

/* ===== RESPONSIVE ===== */
@media(max-width:768px){
    header{
        flex-direction:column;
        gap:15px;
    }

    .hero h2{
        font-size:28px;
    }
}
</style>

</head>

<body>

<header>
    <h1>FinVest</h1>
    <div class="actions">
        <a href="insurance.jsp">Insurance</a>
        <a href="Logout">Logout</a>
    </div>
</header>

<section class="hero">
    <h2>Smart Finance Starts Here</h2>
    <p>Manage income, plan expenses, and grow your wealth confidently</p>
</section>

<div class="cards">
    <div class="card">
        <h3>50-30-20 Budget</h3>
        <p>Analyze your income and get smart suggestions to balance needs, wants, and savings.</p>
        <a href="smartanalyzer.jsp">Explore</a>
    </div>

    <div class="card">
        <h3>EMI Calculator</h3>
        <p>Calculate EMIs and view a detailed month-wise loan repayment schedule.</p>
        <a href="emi.jsp">Explore</a>
    </div>
</div>

<footer>
© 2025 FinVest • Smart Budgeting Made Simple
</footer>

</body>
</html>

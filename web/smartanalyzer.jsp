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
<title>Smart Analyzer</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    min-height:100vh;
    background:linear-gradient(-45deg,#141e30,#243b55);
    background-size:400% 400%;
    animation:bg 10s ease infinite;
    color:#fff;
}

@keyframes bg{
    0%{background-position:0% 50%}
    50%{background-position:100% 50%}
    100%{background-position:0% 50%}
}

/* Header */
header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:20px 40px;
    background:rgba(0,0,0,0.4);
}

header h1{
    font-size:26px;
}

header a{
    text-decoration:none;
    padding:10px 22px;
    background:#00e5ff;
    color:#000;
    border-radius:25px;
    font-weight:bold;
}

/* Container */
.container{
    max-width:900px;
    margin:40px auto;
    padding:30px;
}

/* Title */
.container h2{
    text-align:center;
    margin-bottom:20px;
    font-size:32px;
}

/* Form */
.form{
    display:flex;
    flex-wrap:wrap;
    gap:15px;
    justify-content:center;
    margin-bottom:30px;
}

.form input{
    width:200px;
    padding:14px;
    border-radius:25px;
    border:none;
    text-align:center;
    font-size:15px;
    outline:none;
}

.form button{
    padding:14px 30px;
    border:none;
    border-radius:25px;
    background:#00e5ff;
    font-weight:bold;
    cursor:pointer;
}

/* Status Boxes */
.status{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(240px,1fr));
    gap:20px;
    margin-bottom:30px;
}

.box{
    padding:20px;
    border-radius:20px;
    text-align:center;
    backdrop-filter:blur(10px);
    animation:fadeUp 0.8s ease;
}

.green{ background:rgba(0,255,0,0.25); }
.orange{ background:rgba(255,165,0,0.3); }
.red{ background:rgba(255,0,0,0.3); }

.box h3{
    margin-bottom:8px;
}

.box p{
    font-size:14px;
}

/* Suggestions */
.suggestions{
    background:rgba(255,255,255,0.15);
    border-radius:20px;
    padding:25px;
    animation:fadeUp 1s ease;
}

.suggestions h3{
    margin-bottom:15px;
}

.suggestions ul{
    line-height:1.8;
    font-size:15px;
}

/* 50-30-20 Section */
.rule-section{
    padding:60px 20px;
    text-align:center;
    animation:fadeUp 1s ease;
}

.rule-section h2{
    font-size:36px;
    margin-bottom:15px;
}

.rule-intro{
    max-width:800px;
    margin:0 auto 40px;
    font-size:16px;
    opacity:.9;
}

.rule-cards{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
    gap:25px;
    max-width:1100px;
    margin:auto;
}

.rule-card{
    background:rgba(255,255,255,0.18);
    backdrop-filter:blur(12px);
    border-radius:20px;
    padding:25px;
    text-align:left;
}

.rule-card h3{
    margin-bottom:10px;
    font-size:22px;
}

.rule-card ul{
    list-style:none;
    line-height:1.8;
}

.needs{border-top:4px solid #ff6b6b;}
.wants{border-top:4px solid #feca57;}
.savings{border-top:4px solid #1dd1a1;}

.rule-extra{
    max-width:900px;
    margin:50px auto 0;
    background:rgba(0,0,0,0.35);
    padding:30px;
    border-radius:20px;
    text-align:left;
}

.rule-extra ul{
    list-style:none;
    line-height:1.8;
}

.example{
    margin-top:15px;
    font-weight:bold;
}

/* Footer */
footer{
    text-align:center;
    padding:15px;
    background:rgba(0,0,0,.4);
    margin-top:40px;
    font-size:14px;
}

@keyframes fadeUp{
    from{opacity:0;transform:translateY(25px)}
    to{opacity:1;transform:translateY(0)}
}
</style>

<script>
function analyzeBudget(){

    var income = Number(document.getElementById("income").value);
    var needs = Number(document.getElementById("needs").value);
    var wants = Number(document.getElementById("wants").value);
    var savings = Number(document.getElementById("savings").value);

    if(income<=0 || needs<0 || wants<0 || savings<0){
        alert("Please enter valid values");
        return;
    }

    var idealNeeds = income * 0.5;
    var idealWants = income * 0.3;
    var idealSavings = income * 0.2;

    setBox("needsBox", needs, idealNeeds, false);
    setBox("wantsBox", wants, idealWants, false);
    setBox("savingsBox", savings, idealSavings, true);

    var tips = "";
    tips += "<li>Ideal Needs: Rs. " + idealNeeds.toFixed(0) + "(Rent, food, bills, essentials)" + "</li>";
    tips += "<li>Ideal Wants: Rs. " + idealWants.toFixed(0) + "(Shopping, travel, entertainment)" + "</li>";
    tips += "<li>Ideal Savings: Rs. " + idealSavings.toFixed(0) + "(Investments & emergency fund)" + "</li><br>";

    if(needs > idealNeeds)
        tips += "<li>Reduce Needs by Rs. " + (needs-idealNeeds).toFixed(0) + "</li>";
    else
        tips += "<li>Needs are well managed</li>";

    if(wants > idealWants)
        tips += "<li>Cut Wants by Rs. " + (wants-idealWants).toFixed(0) + "</li>";
    else
        tips += "<li>Wants are under control</li>";

    if(savings < idealSavings)
        tips += "<li>Increase Savings by Rs. " + (idealSavings-savings).toFixed(0) + "</li>";
    else
        tips += "<li>Savings goal achieved</li>";

    document.getElementById("tips").innerHTML = tips;
}

function setBox(id, value, ideal, reverse){
    var box = document.getElementById(id);
    box.className = "box";

    if(reverse){
        if(value >= ideal) box.classList.add("green");
        else box.classList.add("orange");
    } else {
        if(value <= ideal) box.classList.add("green");
        else if(value <= ideal * 1.2) box.classList.add("orange");
        else box.classList.add("red");
    }

    box.querySelector("p").innerHTML =
        "Rs. " + value + " (" + ((value/ideal)*100).toFixed(1) + "%)";
}
</script>


</head>

<body>

<header>
    <h1>FinVest</h1>
    <a href="dashboard.jsp">← Dashboard</a>
</header>

<div class="container">
    <h2>Smart 50-30-20 Budget Advisor</h2>

    <div class="form">
        <input type="number" id="income" placeholder="Monthly Income">
        <input type="number" id="needs" placeholder="Needs Amount">
        <input type="number" id="wants" placeholder="Wants Amount">
        <input type="number" id="savings" placeholder="Savings Amount">
        <button onclick="analyzeBudget()">Analyze</button>
    </div>

    <div class="status">
        <div class="box" id="needsBox">
            <h3>Needs (50%)</h3>
            <p>—</p>
        </div>
        <div class="box" id="wantsBox">
            <h3>Wants (30%)</h3>
            <p>—</p>
        </div>
        <div class="box" id="savingsBox">
            <h3>Savings (20%)</h3>
            <p>—</p>
        </div>
    </div>

    <div class="suggestions">
        <h3>Smart Suggestions</h3>
        <ul id="tips">
            Enter values to get personalized advice.
        </ul>
    </div>
</div>
    
<section class="rule-section">
    <h2>What is the 50-30-20 Budget Rule?</h2>

    <p class="rule-intro">
        The <b>50-30-20 rule</b> is a simple budgeting technique that helps you manage
        income efficiently, control expenses, and save consistently.
    </p>

    <div class="rule-cards">
        <div class="rule-card needs">
            <h3>50% – Needs</h3>
            <ul>
                <li>🏠 Rent / Home EMI</li>
                <li>🍽️ Groceries</li>
                <li>💡 Utilities</li>
                <li>🚍 Transport</li>
                <li>🏥 Healthcare</li>
            </ul>
        </div>

        <div class="rule-card wants">
            <h3>30% – Wants</h3>
            <ul>
                <li>🎬 Entertainment</li>
                <li>🍔 Dining out</li>
                <li>🛍️ Shopping</li>
                <li>✈️ Travel</li>
                <li>📱 Subscriptions</li>
            </ul>
        </div>

        <div class="rule-card savings">
            <h3>20% – Savings</h3>
            <ul>
                <li>💰 Emergency fund</li>
                <li>📈 Investments</li>
                <li>🏦 Fixed deposits</li>
                <li>🛡️ Insurance</li>
                <li>🎓 Future goals</li>
            </ul>
        </div>
    </div>

    <div class="rule-extra">
        <h3>Why follow this rule?</h3>
        <ul>
            <li>✔ Controls overspending</li>
            <li>✔ Builds savings habit</li>
            <li>✔ Reduces financial stress</li>
            <li>✔ Ideal for students & professionals</li>
        </ul>

        <p class="example">
            <b>Example:</b><br>
            Income ₹50,000 → Needs ₹25,000 | Wants ₹15,000 | Savings ₹10,000
        </p>
    </div>
</section>


<footer>
© 2025 FinVest • Smart Budgeting Made Simple
</footer>

</body>
</html>

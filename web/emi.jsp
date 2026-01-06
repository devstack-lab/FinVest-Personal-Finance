<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("userEmail") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Double EMI = null, totalInterest = null, totalPayable = null;
    int months = 0;

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        double P = Double.parseDouble(request.getParameter("amount"));
        double rate = Double.parseDouble(request.getParameter("rate"));
        int years = Integer.parseInt(request.getParameter("years"));

        double R = rate / 12 / 100;
        months = years * 12;

        EMI = (P * R * Math.pow(1 + R, months)) /
              (Math.pow(1 + R, months) - 1);

        totalPayable = EMI * months;
        totalInterest = totalPayable - P;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EMI Calculator | FinVest</title>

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

header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:20px 50px;
    background:rgba(0,0,0,0.4);
}

header h1{
    font-size:28px;
    letter-spacing:2px;
}

header a{
    text-decoration:none;
    padding:10px 22px;
    background:#00c6ff;
    color:#000;
    border-radius:25px;
    font-weight:bold;
}

.container{
    max-width:1000px;
    margin:auto;
    padding:40px 20px;
}

.container h2{
    text-align:center;
    margin-bottom:25px;
    font-size:36px;
}

form{
    display:flex;
    justify-content:center;
    gap:20px;
    flex-wrap:wrap;
    margin-bottom:30px;
}

form input{
    padding:14px;
    width:220px;
    border-radius:30px;
    border:none;
    font-size:15px;
    text-align:center;
}

form button{
    padding:14px 30px;
    border:none;
    border-radius:30px;
    background:#00c6ff;
    font-weight:bold;
    cursor:pointer;
}

.results{
    display:flex;
    justify-content:center;
    gap:25px;
    flex-wrap:wrap;
    margin-bottom:40px;
}

.result-box{
    width:260px;
    padding:20px;
    border-radius:22px;
    background:rgba(255,255,255,0.18);
    backdrop-filter:blur(12px);
    text-align:center;
}

.table-box{
    background:rgba(255,255,255,0.15);
    border-radius:20px;
    padding:20px;
    overflow-x:auto;
}

table{
    width:100%;
    border-collapse:collapse;
}

th,td{
    padding:12px;
    text-align:center;
    font-size:14px;
}

th{
    background:rgba(0,0,0,0.4);
}

tr:nth-child(even){
    background:rgba(255,255,255,0.1);
}

footer{
    text-align:center;
    padding:15px;
    background:rgba(0,0,0,.4);
    margin-top:40px;
    font-size:14px;
}
</style>

</head>
<body>

<header>
    <h1>FinVest</h1>
    <a href="dashboard.jsp">← Dashboard</a>
</header>

<div class="container">
    <h2>EMI Calculator</h2>

    <form method="post">
        <input type="number" name="amount" placeholder="Loan Amount" required>
        <input type="number" name="rate" placeholder="Interest Rate (%)" required>
        <input type="number" name="years" placeholder="Tenure (Years)" required>
        <button type="submit">Calculate</button>
    </form>

    <% if (EMI != null) { %>
    <div class="results">
        <div class="result-box">
            <h3>Monthly EMI</h3>
            ₹ <%= String.format("%.2f", EMI) %>
        </div>

        <div class="result-box">
            <h3>Total Interest</h3>
            ₹ <%= String.format("%.2f", totalInterest) %>
        </div>

        <div class="result-box">
            <h3>Total Payable</h3>
            ₹ <%= String.format("%.2f", totalPayable) %>
        </div>
    </div>

    <div class="table-box">
        <table>
            <tr>
                <th>Month</th>
                <th>Principal</th>
                <th>Interest</th>
                <th>Balance</th>
            </tr>

            <%
                double balance = Double.parseDouble(request.getParameter("amount"));
                double monthlyRate = Double.parseDouble(request.getParameter("rate")) / 12 / 100;

                for(int i=1; i<=months; i++){
                    double interest = balance * monthlyRate;
                    double principal = EMI - interest;
                    balance -= principal;
                    if(balance < 0) balance = 0;
            %>
            <tr>
                <td><%= i %></td>
                <td>₹ <%= String.format("%.2f", principal) %></td>
                <td>₹ <%= String.format("%.2f", interest) %></td>
                <td>₹ <%= String.format("%.2f", balance) %></td>
            </tr>
            <% } %>

        </table>
    </div>
    <% } %>
</div>

<footer>
© 2025 FinVest • Calculate Smart. Borrow Better.
</footer>

</body>
</html>

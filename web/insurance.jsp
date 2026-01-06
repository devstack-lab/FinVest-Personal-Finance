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
<title>Insurance Policies | FinVest</title>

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

/* Header */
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

/* Container */
.container{
    max-width:1100px;
    margin:auto;
    padding:40px 20px;
}

.container h2{
    text-align:center;
    margin-bottom:30px;
    font-size:36px;
}

/* Policy Grid */
.policies{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
    gap:25px;
}

/* Policy Card */
.policy-card{
    background:rgba(255,255,255,0.18);
    backdrop-filter:blur(12px);
    border-radius:20px;
    padding:25px;
    text-align:center;
    animation:fadeUp .7s ease;
}

.policy-card .icon{
    font-size:42px;
    margin-bottom:10px;
}

.policy-card h3{
    margin-bottom:8px;
}

.policy-card p{
    font-size:14px;
    opacity:.9;
    margin-bottom:15px;
}

.policy-card button{
    padding:10px 24px;
    border:none;
    border-radius:25px;
    background:#00c6ff;
    font-weight:bold;
    cursor:pointer;
}

/* Modal */
.modal{
    display:none;
    position:fixed;
    top:0;left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,.75);
    justify-content:center;
    align-items:center;
    z-index:999;
}

.modal-content{
    background:#fff;
    color:#000;
    width:90%;
    max-width:500px;
    border-radius:20px;
    padding:30px;
    animation:zoom .4s ease;
}

@keyframes zoom{
    from{transform:scale(.7);opacity:0}
    to{transform:scale(1);opacity:1}
}

.modal-content h3{
    margin-bottom:15px;
}

.modal-content ul{
    list-style:none;
    line-height:1.8;
    font-size:15px;
}

.close{
    margin-top:20px;
    background:#00c6ff;
    border:none;
    padding:10px 22px;
    border-radius:25px;
    cursor:pointer;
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

/* Responsive */
@media(max-width:768px){
    header{
        flex-direction:column;
        gap:15px;
    }
}
</style>

<script>
function openModal(title, details){
    document.getElementById("modalTitle").innerText = title;
    document.getElementById("modalDetails").innerHTML = details;
    document.getElementById("modal").style.display="flex";
}

function closeModal(){
    document.getElementById("modal").style.display="none";
}
</script>

</head>

<body>

<header>
    <h1>FinVest</h1>
    <a href="dashboard.jsp">← Dashboard</a>
</header>

<div class="container">
    <h2>Insurance Policies</h2>

    <div class="policies">

    <!-- 1. Health -->
    <div class="policy-card">
        <div class="icon">🛡️</div>
        <h3>Health Insurance</h3>
        <p>Medical & hospitalization coverage</p>
        <button onclick="openModal(
            'Health Insurance',
            '<ul>\
            <li><b>Coverage:</b> ₹5L – ₹50L</li>\
            <li><b>Benefits:</b> Cashless hospitalization</li>\
            <li><b>Premium:</b> ₹6,000 – ₹25,000 / year</li>\
            <li><b>Eligibility:</b> 18–65 years</li>\
            <li><b>Best For:</b> Individuals & families</li>\
            </ul>'
        )">Explore</button>
    </div>

    <!-- 2. Life -->
    <div class="policy-card">
        <div class="icon">❤️</div>
        <h3>Life Insurance</h3>
        <p>Financial security for family</p>
        <button onclick="openModal(
            'Life Insurance',
            '<ul>\
            <li><b>Coverage:</b> ₹10L – ₹1 Cr</li>\
            <li><b>Benefits:</b> Death & maturity benefits</li>\
            <li><b>Premium:</b> ₹5,000 – ₹20,000 / year</li>\
            <li><b>Eligibility:</b> 18–60 years</li>\
            <li><b>Best For:</b> Long-term protection</li>\
            </ul>'
        )">Explore</button>
    </div>

    <!-- 3. Vehicle -->
    <div class="policy-card">
        <div class="icon">🚗</div>
        <h3>Vehicle Insurance</h3>
        <p>Car & bike protection</p>
        <button onclick="openModal(
            'Vehicle Insurance',
            '<ul>\
            <li><b>Coverage:</b> Own damage + Third party</li>\
            <li><b>Benefits:</b> Accident & theft cover</li>\
            <li><b>Premium:</b> ₹2,000 – ₹15,000 / year</li>\
            <li><b>Eligibility:</b> Valid RC</li>\
            <li><b>Best For:</b> Vehicle owners</li>\
            </ul>'
        )">Explore</button>
    </div>

    <!-- 4. Travel -->
    <div class="policy-card">
        <div class="icon">✈️</div>
        <h3>Travel Insurance</h3>
        <p>Safe & worry-free travel</p>
        <button onclick="openModal(
            'Travel Insurance',
            '<ul>\
            <li><b>Coverage:</b> Medical & trip cancellation</li>\
            <li><b>Benefits:</b> Emergency support abroad</li>\
            <li><b>Premium:</b> ₹1,000 – ₹8,000</li>\
            <li><b>Eligibility:</b> All travelers</li>\
            <li><b>Best For:</b> International trips</li>\
            </ul>'
        )">Explore</button>
    </div>

    <!-- 5. Home -->
    <div class="policy-card">
        <div class="icon">🏠</div>
        <h3>Home Insurance</h3>
        <p>Protects home & belongings</p>
        <button onclick="openModal(
            'Home Insurance',
            '<ul>\
            <li><b>Coverage:</b> Structure + contents</li>\
            <li><b>Benefits:</b> Fire, theft & disaster cover</li>\
            <li><b>Premium:</b> ₹3,000 – ₹12,000 / year</li>\
            <li><b>Eligibility:</b> Home owners</li>\
            <li><b>Best For:</b> Property protection</li>\
            </ul>'
        )">Explore</button>
    </div>

    <!-- 6. Education -->
    <div class="policy-card">
        <div class="icon">🎓</div>
        <h3>Education Insurance</h3>
        <p>Secures child’s education</p>
        <button onclick="openModal(
            'Education Insurance',
            '<ul>\
            <li><b>Coverage:</b> Education expenses</li>\
            <li><b>Benefits:</b> Guaranteed payout</li>\
            <li><b>Premium:</b> ₹10,000 – ₹30,000 / year</li>\
            <li><b>Eligibility:</b> Parents</li>\
            <li><b>Best For:</b> Child future planning</li>\
            </ul>'
        )">Explore</button>
    </div>

    <!-- 7. Senior Citizen -->
    <div class="policy-card">
        <div class="icon">👴</div>
        <h3>Senior Citizen Insurance</h3>
        <p>Healthcare for elders</p>
        <button onclick="openModal(
            'Senior Citizen Insurance',
            '<ul>\
            <li><b>Coverage:</b> ₹3L – ₹20L</li>\
            <li><b>Benefits:</b> Pre-existing disease cover</li>\
            <li><b>Premium:</b> ₹8,000 – ₹35,000 / year</li>\
            <li><b>Eligibility:</b> 60+ years</li>\
            <li><b>Best For:</b> Elder care</li>\
            </ul>'
        )">Explore</button>
    </div>

    <!-- 8. Term Insurance -->
    <div class="policy-card">
        <div class="icon">📜</div>
        <h3>Term Insurance</h3>
        <p>High coverage at low cost</p>
        <button onclick="openModal(
            'Term Insurance',
            '<ul>\
            <li><b>Coverage:</b> ₹50L – ₹2 Cr</li>\
            <li><b>Benefits:</b> Death benefit</li>\
            <li><b>Premium:</b> ₹3,000 – ₹12,000 / year</li>\
            <li><b>Eligibility:</b> 18–55 years</li>\
            <li><b>Best For:</b> Income protection</li>\
            </ul>'
        )">Explore</button>
    </div>

</div>

</div>

<!-- Modal -->
<div class="modal" id="modal">
    <div class="modal-content">
        <h3 id="modalTitle"></h3>
        <div id="modalDetails"></div>
        <button class="close" onclick="closeModal()">Close</button>
    </div>
</div>

<footer>
© 2025 FinVest • Secure Your Future Smartly
</footer>

</body>
</html>

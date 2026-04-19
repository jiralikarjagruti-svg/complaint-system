<html>
<head>
<title>Admin Login</title>

<style>
body {
    font-family: 'Segoe UI';
    background: linear-gradient(135deg,#667eea,#764ba2);
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.box{
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 20px 40px rgba(0,0,0,0.3);
    text-align:center;
}

input{
    width:100%;
    padding:10px;
    margin-top:10px;
    border-radius:8px;
}

button{
    margin-top:15px;
    padding:10px;
    width:100%;
    background:#667eea;
    color:white;
    border:none;
    border-radius:8px;
}
</style>

</head>

<body>

<div class="box">
<h2> Admin Login</h2>

<form action="logincheck.jsp" method="post">
<input type="text" name="username" placeholder="Username" required>
<input type="password" name="password" placeholder="Password" required>
<button type="submit">Login</button>
</form>

</div>

</body>
</html>
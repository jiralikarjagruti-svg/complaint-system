<html>
<head>
<title>College Complaint System</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', sans-serif;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    
    /* Animated Gradient Background */
    background: linear-gradient(-45deg, #667eea, #764ba2, #00c6ff, #0072ff);
    background-size: 400% 400%;
    animation: gradientBG 10s ease infinite;
}

@keyframes gradientBG {
    0% {background-position: 0% 50%;}
    50% {background-position: 100% 50%;}
    100% {background-position: 0% 50%;}
}

.container {
    width: 420px;
    padding: 35px;
    border-radius: 25px;

    /* Glassmorphism Effect */
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(15px);

    box-shadow: 0 25px 60px rgba(0,0,0,0.4);

    transform: perspective(1000px) rotateX(0deg);
    transition: 0.5s;
}

.container:hover {
    transform: perspective(1000px) rotateX(5deg) scale(1.03);
}

h1 {
    text-align: center;
    color: #fff;
    font-size: 26px;
    text-shadow: 0 0 10px rgba(255,255,255,0.7);
}

h3 {
    text-align: center;
    color: #eee;
    margin-top: 5px;
    font-weight: normal;
}

input, textarea {
    width: 100%;
    padding: 12px;
    margin-top: 15px;
    border-radius: 12px;
    border: none;
    outline: none;
    font-size: 14px;

    background: rgba(255,255,255,0.8);
    box-shadow: inset 0 0 5px rgba(0,0,0,0.2);
}

input:focus, textarea:focus {
    box-shadow: 0 0 10px #00c6ff;
}

button {
    width: 100%;
    padding: 14px;
    margin-top: 20px;
    border: none;
    border-radius: 12px;

    background: linear-gradient(45deg, #00c6ff, #0072ff);
    color: white;
    font-size: 16px;
    cursor: pointer;

    transition: 0.3s;
}

button:hover {
    transform: scale(1.07);
    box-shadow: 0 10px 25px rgba(0,0,0,0.4);
}

.link {
    text-align: center;
    margin-top: 20px;
}

.link a {
    text-decoration: none;
    color: #fff;
    font-weight: bold;
    transition: 0.3s;
}

.link a:hover {
    text-shadow: 0 0 10px #fff;
}
</style>

</head>

<body>

<div class="container">
    <h1> College Complaint System</h1>
    <h3>Raise Your Issue Easily</h3>

    <!-- FORM SAME AS BEFORE -->
    <form action="AJinsert.jsp" method="post">
        <input type="text" name="name" placeholder="Enter Your Name" required>
        <input type="email" name="email" placeholder="Enter Your Email" required>
        <textarea name="issue" placeholder="Describe your issue..." required></textarea>
        <button type="submit">Submit Complaint </button>
    </form>

    <div class="link">
        <a href="NewFile111.jsp"> View Complaints</a>
    </div>
</div>

</body>
</html>
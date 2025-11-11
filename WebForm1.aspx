<<<<<<< HEAD
﻿<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SurpriseQuestion.aspx.cs" Inherits="CuteLoveProject.SurpriseQuestion" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>💖 Cute Surprise for You 💖</title>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>

   <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');


    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #ffb6c1, #ffe6f2);
        text-align: center;
        padding: 20px;
        overflow-x: hidden;
    }

    .container {
        background: white;
        width: 90%;
        max-width: 450px;
        margin: 0 auto;
        border-radius: 20px;
        box-shadow: 0 0 25px rgba(255, 105, 180, 0.4);
        padding: 25px;
        animation: fadeIn 1.5s ease-in-out;
        position: relative;
        z-index: 2;
    }

    h2 {
        color: #ff69b4;
        margin-bottom: 20px;
        animation: pop 1s ease-in-out;
    }

    label {
        color: #ff4081;
        font-weight: 600;
        display: block;
        text-align: left;
        margin-left: 5%;
    }

    input[type=text], select {
        width: 90%;
        padding: 10px;
        margin: 8px 0 5px 0;
        border: 2px solid #ffc0cb;
        border-radius: 10px;
        outline: none;
        transition: 0.3s;
        font-size: 15px;
    }

    input[type=text]:focus {
        border-color: #ff69b4;
        box-shadow: 0 0 8px rgba(255, 105, 180, 0.4);
    }

    .validator {
        color: red;
        font-size: 13px;
        margin-bottom: 10px;
        display: block;
        text-align: left;
        margin-left: 5%;
    }

    .btn {
        background: #ff69b4;
        color: white;
        border: none;
        border-radius: 10px;
        padding: 12px 25px;
        cursor: pointer;
        transition: 0.3s;
        font-size: 16px;
        margin-top: 10px;
    }

    .btn:hover {
        background: #ff1493;
        transform: scale(1.05);
    }

    .heart {
        font-size: 22px;
        color: #ff1493;
        animation: beat 1s infinite;
        margin-top: 15px;
    }
    .dropdown {
    width: 90%;
    padding: 10px;
    margin: 8px 0 5px 0;
    border: 2px solid #ffc0cb;
    border-radius: 10px;
    outline: none;
    transition: 0.3s;
    font-size: 15px;
    background-color: #fff0f5;
    color: #ff1493;
}
.dropdown:focus {
    border-color: #ff69b4;
    box-shadow: 0 0 8px rgba(255, 105, 180, 0.4);
}


    @keyframes beat {
        0%, 100% { transform: scale(1); }
        50% { transform: scale(1.3); }
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @keyframes pop {
        0% { transform: scale(0.8); opacity: 0; }
        100% { transform: scale(1); opacity: 1; }
    }

    .floating-hearts span {
        position: fixed;
        bottom: -10px;
        font-size: 20px;
        color: #ff69b4;
        animation: floatUp 6s linear infinite;
        opacity: 0.7;
    }

    @keyframes floatUp {
        0% { transform: translateY(0); opacity: 0.7; }
        100% { transform: translateY(-700px); opacity: 0; }
    }

    @media screen and (max-width: 500px) {
        .container {
            width: 95%;
            padding: 20px;
        }
        h2 { font-size: 22px; }
        input[type=text] { font-size: 14px; }
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>💞 A Cute Surprise For You 💞</h2>
            <p style="color:#d63384;">Just answer honestly 💖</p>

            <asp:Label ID="Label1" runat="server" Text="Do you like surprises? 🎁"></asp:Label><br />
            <asp:TextBox ID="TextBox1" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label2" runat="server" Text="If I told you someone secretly admires you, what will you say? 💌"></asp:Label><br />
            <asp:TextBox ID="TextBox2" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="TextBox2" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label3" runat="server" Text="If I told you I like your vibe, what will you reply? ✨"></asp:Label><br />
            <asp:TextBox ID="TextBox3" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv3" runat="server" ControlToValidate="TextBox3" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label4" runat="server" Text="If I told you that smile of yours makes someone’s whole day, how would you react? 😊"></asp:Label><br />
            <asp:TextBox ID="TextBox4" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv4" runat="server" ControlToValidate="TextBox4" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label5" runat="server" Text="If I told you I think about you before sleeping, what will you reply? 🌙💭"></asp:Label><br />
            <asp:TextBox ID="TextBox5" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv5" runat="server" ControlToValidate="TextBox5" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label6" runat="server" Text="If I told you I saved your picture because you looked too cute, will you smile or blush? 😳📸"></asp:Label><br />
            <asp:TextBox ID="TextBox6" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv6" runat="server" ControlToValidate="TextBox6" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label7" runat="server" Text="If I told you someone wants to walk beside you forever, what would you say? 💞"></asp:Label><br />
            <asp:TextBox ID="TextBox7" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv7" runat="server" ControlToValidate="TextBox7" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label8" runat="server" Text="If I told you someone wrote your name secretly in their diary, how would you feel? 📖💗"></asp:Label><br />
            <asp:TextBox ID="TextBox8" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv8" runat="server" ControlToValidate="TextBox8" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label9" runat="server" Text="If I told you I can’t stop smiling when I see your message, what will you do? 💬😊"></asp:Label><br />
            <asp:TextBox ID="TextBox9" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv9" runat="server" ControlToValidate="TextBox9" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label10" runat="server" Text="If I told you someone dreams about holding your hand, will you let them? 🤝💖"></asp:Label><br />
            <asp:TextBox ID="TextBox10" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv10" runat="server" ControlToValidate="TextBox10" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label11" runat="server" Text="If I told you someone calls you their ‘what if’, would you want to be their ‘forever’? 💍✨"></asp:Label><br />
            <asp:TextBox ID="TextBox11" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv11" runat="server" ControlToValidate="TextBox11" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label12" runat="server" Text="Would you go on a coffee date with your secret admirer ☕💖?"></asp:Label><br />
<asp:DropDownList ID="ddlDate" runat="server" CssClass="dropdown">
    <asp:ListItem Text="Select your answer 💭" Value="" />
    <asp:ListItem Text="Definitely Yes 💕" Value="Definitely Yes 💕" />
    <asp:ListItem Text="Forever Yes 💞" Value="Forever Yes 💞" />
    <asp:ListItem Text="Anytime Yes 💖" Value="Anytime Yes 💖" />
    <asp:ListItem Text="Maybe... if it’s you ☺️" Value="Maybe... if it’s you ☺️" />
</asp:DropDownList>
<asp:RequiredFieldValidator ID="rfv12" runat="server" ControlToValidate="ddlDate" InitialValue="" ErrorMessage="Please select an answer 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Button ID="btnSubmit" runat="server" CssClass="btn" Text="Send 💌" OnClick="btnSubmit_Click" />
            <br /><br />
            <asp:Label ID="lblMessage" runat="server" ForeColor="#ff1493"></asp:Label>
            <div class="heart">❤️</div>
        </div>

        <div class="floating-hearts">
            <span>💖</span><span>💞</span><span>💕</span><span>❤️</span><span>💓</span>
        </div>

        <script>
            const hearts = document.querySelectorAll('.floating-hearts span');
            hearts.forEach(h => {
                h.style.left = Math.random() * 100 + 'vw';
                h.style.animationDuration = (5 + Math.random() * 3) + 's';
            });
        </script>
    </form>
    http://localhost:12345/SurpriseQuestion.aspx
</body>
</html>
=======
﻿<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SurpriseQuestion.aspx.cs" Inherits="CuteLoveProject.SurpriseQuestion" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>💖 Cute Surprise for You 💖</title>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>

   <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');


    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #ffb6c1, #ffe6f2);
        text-align: center;
        padding: 20px;
        overflow-x: hidden;
    }

    .container {
        background: white;
        width: 90%;
        max-width: 450px;
        margin: 0 auto;
        border-radius: 20px;
        box-shadow: 0 0 25px rgba(255, 105, 180, 0.4);
        padding: 25px;
        animation: fadeIn 1.5s ease-in-out;
        position: relative;
        z-index: 2;
    }

    h2 {
        color: #ff69b4;
        margin-bottom: 20px;
        animation: pop 1s ease-in-out;
    }

    label {
        color: #ff4081;
        font-weight: 600;
        display: block;
        text-align: left;
        margin-left: 5%;
    }

    input[type=text], select {
        width: 90%;
        padding: 10px;
        margin: 8px 0 5px 0;
        border: 2px solid #ffc0cb;
        border-radius: 10px;
        outline: none;
        transition: 0.3s;
        font-size: 15px;
    }

    input[type=text]:focus {
        border-color: #ff69b4;
        box-shadow: 0 0 8px rgba(255, 105, 180, 0.4);
    }

    .validator {
        color: red;
        font-size: 13px;
        margin-bottom: 10px;
        display: block;
        text-align: left;
        margin-left: 5%;
    }

    .btn {
        background: #ff69b4;
        color: white;
        border: none;
        border-radius: 10px;
        padding: 12px 25px;
        cursor: pointer;
        transition: 0.3s;
        font-size: 16px;
        margin-top: 10px;
    }

    .btn:hover {
        background: #ff1493;
        transform: scale(1.05);
    }

    .heart {
        font-size: 22px;
        color: #ff1493;
        animation: beat 1s infinite;
        margin-top: 15px;
    }
    .dropdown {
    width: 90%;
    padding: 10px;
    margin: 8px 0 5px 0;
    border: 2px solid #ffc0cb;
    border-radius: 10px;
    outline: none;
    transition: 0.3s;
    font-size: 15px;
    background-color: #fff0f5;
    color: #ff1493;
}
.dropdown:focus {
    border-color: #ff69b4;
    box-shadow: 0 0 8px rgba(255, 105, 180, 0.4);
}


    @keyframes beat {
        0%, 100% { transform: scale(1); }
        50% { transform: scale(1.3); }
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @keyframes pop {
        0% { transform: scale(0.8); opacity: 0; }
        100% { transform: scale(1); opacity: 1; }
    }

    .floating-hearts span {
        position: fixed;
        bottom: -10px;
        font-size: 20px;
        color: #ff69b4;
        animation: floatUp 6s linear infinite;
        opacity: 0.7;
    }

    @keyframes floatUp {
        0% { transform: translateY(0); opacity: 0.7; }
        100% { transform: translateY(-700px); opacity: 0; }
    }

    @media screen and (max-width: 500px) {
        .container {
            width: 95%;
            padding: 20px;
        }
        h2 { font-size: 22px; }
        input[type=text] { font-size: 14px; }
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>💞 A Cute Surprise For You 💞</h2>
            <p style="color:#d63384;">Just answer honestly 💖</p>

            <asp:Label ID="Label1" runat="server" Text="Do you like surprises? 🎁"></asp:Label><br />
            <asp:TextBox ID="TextBox1" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label2" runat="server" Text="If I told you someone secretly admires you, what will you say? 💌"></asp:Label><br />
            <asp:TextBox ID="TextBox2" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="TextBox2" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label3" runat="server" Text="If I told you I like your vibe, what will you reply? ✨"></asp:Label><br />
            <asp:TextBox ID="TextBox3" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv3" runat="server" ControlToValidate="TextBox3" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label4" runat="server" Text="If I told you that smile of yours makes someone’s whole day, how would you react? 😊"></asp:Label><br />
            <asp:TextBox ID="TextBox4" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv4" runat="server" ControlToValidate="TextBox4" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label5" runat="server" Text="If I told you I think about you before sleeping, what will you reply? 🌙💭"></asp:Label><br />
            <asp:TextBox ID="TextBox5" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv5" runat="server" ControlToValidate="TextBox5" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label6" runat="server" Text="If I told you I saved your picture because you looked too cute, will you smile or blush? 😳📸"></asp:Label><br />
            <asp:TextBox ID="TextBox6" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv6" runat="server" ControlToValidate="TextBox6" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label7" runat="server" Text="If I told you someone wants to walk beside you forever, what would you say? 💞"></asp:Label><br />
            <asp:TextBox ID="TextBox7" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv7" runat="server" ControlToValidate="TextBox7" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label8" runat="server" Text="If I told you someone wrote your name secretly in their diary, how would you feel? 📖💗"></asp:Label><br />
            <asp:TextBox ID="TextBox8" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv8" runat="server" ControlToValidate="TextBox8" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label9" runat="server" Text="If I told you I can’t stop smiling when I see your message, what will you do? 💬😊"></asp:Label><br />
            <asp:TextBox ID="TextBox9" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv9" runat="server" ControlToValidate="TextBox9" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label10" runat="server" Text="If I told you someone dreams about holding your hand, will you let them? 🤝💖"></asp:Label><br />
            <asp:TextBox ID="TextBox10" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv10" runat="server" ControlToValidate="TextBox10" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label11" runat="server" Text="If I told you someone calls you their ‘what if’, would you want to be their ‘forever’? 💍✨"></asp:Label><br />
            <asp:TextBox ID="TextBox11" runat="server" placeholder="Type your answer..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv11" runat="server" ControlToValidate="TextBox11" ErrorMessage="Please answer this 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Label ID="Label12" runat="server" Text="Would you go on a coffee date with your secret admirer ☕💖?"></asp:Label><br />
<asp:DropDownList ID="ddlDate" runat="server" CssClass="dropdown">
    <asp:ListItem Text="Select your answer 💭" Value="" />
    <asp:ListItem Text="Definitely Yes 💕" Value="Definitely Yes 💕" />
    <asp:ListItem Text="Forever Yes 💞" Value="Forever Yes 💞" />
    <asp:ListItem Text="Anytime Yes 💖" Value="Anytime Yes 💖" />
    <asp:ListItem Text="Maybe... if it’s you ☺️" Value="Maybe... if it’s you ☺️" />
</asp:DropDownList>
<asp:RequiredFieldValidator ID="rfv12" runat="server" ControlToValidate="ddlDate" InitialValue="" ErrorMessage="Please select an answer 💕" CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator><br />

            <asp:Button ID="btnSubmit" runat="server" CssClass="btn" Text="Send 💌" OnClick="btnSubmit_Click" />
            <br /><br />
            <asp:Label ID="lblMessage" runat="server" ForeColor="#ff1493"></asp:Label>
            <div class="heart">❤️</div>
        </div>

        <div class="floating-hearts">
            <span>💖</span><span>💞</span><span>💕</span><span>❤️</span><span>💓</span>
        </div>

        <script>
            const hearts = document.querySelectorAll('.floating-hearts span');
            hearts.forEach(h => {
                h.style.left = Math.random() * 100 + 'vw';
                h.style.animationDuration = (5 + Math.random() * 3) + 's';
            });
        </script>
    </form>
    http://localhost:12345/SurpriseQuestion.aspx
</body>
</html>
>>>>>>> origin/main

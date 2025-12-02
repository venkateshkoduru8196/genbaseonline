<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<!DOCTYPE html>
<html>
<head>
    <title>Login</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI';
            width:400px;
            background: url('documents/wholesale.jpeg');
            background-size: cover;
            background-position: center;
            backdrop-filter: blur(2px);
        }

        .overlay {
            background: rgba(0,0,0,0.45);
            height: 100vh;
            width: 100vw;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .login-box {
            width: 380px;
            background: rgba(255,255,255,0.92);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.3);
        }

        .login-box h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #444;
        }

        input {
            width: 100%;
            padding: 15px;
            margin-top: 15px;
            border-radius: 5px;
            border: 1px solid #aaa;
            font-size: 16px;
        }

        .btn {
            width: 100%;
            background: #2575fc;
            padding: 15px;
            margin-top: 20px;
            border-radius: 5px;
            color: white;
            font-size: 18px;
            border: none;
            cursor: pointer;
        }

        .btn:hover {
            background: #0c4ec3;
        }

        .error {
            color: red;
            margin-top: 10px;
            text-align: center;
        }

    </style>
</head>

<body>
    <form id="Form1" runat="server">
        <div class="overlay">
            <div class="login-box">
                <h2>Login</h2>
                <label>Usernmae</label>
                <asp:TextBox ID="txtUser" runat="server" placeholder="Username"></asp:TextBox>
                <label>Password</label>
                <asp:TextBox ID="txtPass" runat="server" TextMode="Password" placeholder="Password"></asp:TextBox>

                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" />

                <asp:Label ID="lblMsg" runat="server" CssClass="error"></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>

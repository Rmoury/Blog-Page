<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Blog.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
         /* Basic reset and font */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        /* Container card */
        .login-card {
            background: #ffffff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 400px;
        }

        /* Header styling */
        .login-header {
            font-size: 24px;
            font-weight: bold;
            color: #333;
            text-align: center;
            margin-bottom: 25px;
        }

        /* Table and input adjustments */
        .login-table { width: 100%; }
        .login-table td { padding: 10px 0; }

        .label-style {
            font-size: 14px;
            color: #666;
            display: block;
            margin-bottom: 5px;
        }

        .input-box {
            width: 100%;
            padding: 12px 20px;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-sizing: border-box; /* Ensures padding doesn't break width */
            font-size: 16px;
        }

        /* Button styling */
        .submit-btn {
            width:2%;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 5px;
            font-size: 25px;
            font-weight: bolder;
            cursor: pointer;
            margin-top: 20px;
            margin-left:5rem;
            transition: background 0.3s;
        }

        .submit-btn:hover {
            width:10%;
            background-color: #faf3d6;
        }

        /* Error message */
        .error-msg {
            display: block;
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
        }
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 246px;
        }
         .auto-style2-login {
          width: 246px;
          text-align:center;
          font-family:cursive;
         }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td class="auto-style2-login">
                    <h2>Login</h2>
                    <p>Demo Login </p>
                    <p>U~Anos, P~godofgod.</p>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <asp:Label ID="Label2" runat="server" Text="Username"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="Name_txt" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <asp:Label ID="Label3" runat="server" Text="Password"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="Pass_txt" runat="server"></asp:TextBox>
                </td>
            </tr>
        </table>
        <div class="submit-btn">
            <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="Button1_Click" />
             <br /><br />
        <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>
        </div>
    </form>
</body>
</html>

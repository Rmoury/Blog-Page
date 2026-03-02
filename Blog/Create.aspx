<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Create.aspx.cs" Inherits="Blog.Create" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <table style="width: 100%; border: 1px solid #41464B; background-color: #BCD0C7">
        <tr>
            <td style="width: 219px">
                <asp:Label ID="Label1" runat="server" ForeColor="#0000CC" Text="Createpage" Width="150px"></asp:Label>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 219px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 219px">
                <asp:Label ID="Label2" runat="server" Text="Title"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="title_txt" runat="server" Width="317px"></asp:TextBox>
&nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage=" *" ControlToValidate="title_txt" ForeColor="Red">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td style="width: 219px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 219px">
                <asp:Label ID="Label3" runat="server" Text="Author"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="author_txt" runat="server" Width="317px"></asp:TextBox>
&nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage=" *" ForeColor="Red" ControlToValidate="author_txt"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td style="width: 219px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 219px; height: 24px">
                <asp:Label ID="Label4" runat="server" Text="Content"></asp:Label>
            </td>
            <td style="height: 24px">
                <asp:TextBox ID="content_txt" runat="server" Width="317px"></asp:TextBox>
&nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage=" *" ForeColor="Red" ControlToValidate="content_txt"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td style="width: 219px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 219px">
                <asp:Label ID="Label5" runat="server" Text="Content_Image"></asp:Label>
            </td>
            <td>
                <asp:FileUpload ID="ci_img" runat="server" />
            </td>
        </tr>
        <tr>
            <td style="width: 219px; height: 24px;"></td>
            <td style="height: 24px"></td>
        </tr>
        <tr>
            <td style="width: 219px">
                <asp:Label ID="Label6" runat="server" Text="Genre"></asp:Label>
            </td>
            <td>
                <asp:DropDownList ID="DropDownList1" runat="server" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">
                   <asp:ListItem Value="1" Text="Select Genre"></asp:ListItem>
                        <asp:ListItem Value="2" Text="option2"> Food</asp:ListItem>
                        <asp:ListItem Value="3" Text="option3">Travel</asp:ListItem>
                        <asp:ListItem Value="4" Text="option4">Health</asp:ListItem>
                        <asp:ListItem Value="5" Text="option5">DIY</asp:ListItem>
                        <asp:ListItem Value="6" Text="option6">Tech</asp:ListItem>     
                        <asp:ListItem Value="7" Text="option7">Finance</asp:ListItem>
                    
                    </asp:DropDownList>
&nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage=" *" ForeColor="Red" ControlToValidate="DropDownList1"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td style="width: 219px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="width: 219px; height: 36px">
                <asp:Button ID="Button1" runat="server" BackColor="#006600" ForeColor="#CCCCCC" Text="Submit" Width="162px" OnClick="Button1_Click" />
            </td>
            <td style="height: 36px">
                <asp:Button ID="Button2" runat="server" BackColor="#FF6699" ForeColor="Black" OnClick="Button2_Click" Text="HomePage" Width="140px"  CausesValidation="false" />
            </td>
        </tr>
        <tr>
            <td style="width: 219px">&nbsp;</td>
            <td>
                 <asp:Label ID="Label7" runat="server" Text="lblmsg"></asp:Label>
            &nbsp;&nbsp;&nbsp;&nbsp;
            </td>
        </tr>
    </table>
</asp:Content>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Exam.aspx.cs" Inherits="program2.Exam" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Online Exam</title>
</head>
<body>
    <form id="form1" runat="server">
        <div style="text-align:center; margin-top:50px;">
            <h2>Welcome, <asp:Label ID="lblUser" runat="server"></asp:Label></h2>
            <br />
            <asp:Panel ID="pnlQuestions" runat="server">
                <asp:Label ID="lblQ1" runat="server" Text="1. What is 2 + 2?"></asp:Label><br />
                <asp:RadioButtonList ID="rblQ1" runat="server">
                    <asp:ListItem Value="A">3</asp:ListItem>
                    <asp:ListItem Value="B">4</asp:ListItem>
                    <asp:ListItem Value="C">5</asp:ListItem>
                </asp:RadioButtonList><br />

                <asp:Label ID="lblQ2" runat="server" Text="2. What is the capital of France?"></asp:Label><br />
                <asp:RadioButtonList ID="rblQ2" runat="server">
                    <asp:ListItem Value="A">Berlin</asp:ListItem>
                    <asp:ListItem Value="B">Paris</asp:ListItem>
                    <asp:ListItem Value="C">Madrid</asp:ListItem>
                </asp:RadioButtonList><br />

                <asp:Button ID="btnSubmit" runat="server" Text="Submit Exam" OnClick="btnSubmit_Click" />
            </asp:Panel>
            <br /><br />
            <asp:Label ID="lblResult" runat="server" Font-Bold="True"></asp:Label>
        </div>
    </form>
</body>
</html>

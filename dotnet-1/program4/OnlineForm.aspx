<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OnlineForm.aspx.cs" Inherits="program4.OnlineForm" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Online Registration</title>
    <link href="Style.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2 class="form-title">Online Registration</h2>
            <table class="form-table">
                <tr>
                    <td><asp:Label runat="server" Text="First Name"></asp:Label></td>
                    <td><asp:TextBox runat="server" ID="txtfirstname" CssClass="form-input" AutoComplete="off"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><asp:Label runat="server" Text="Last Name"></asp:Label></td>
                    <td><asp:TextBox runat="server" ID="txtlastname" CssClass="form-input" AutoComplete="off"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><asp:Label runat="server" Text="Contact"></asp:Label></td>
                    <td><asp:TextBox runat="server" ID="txtcontact" CssClass="form-input" AutoComplete="off"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><asp:Label runat="server" Text="Address"></asp:Label></td>
                    <td><asp:TextBox runat="server" ID="txtaddress" CssClass="form-input" TextMode="MultiLine" AutoComplete="off"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><asp:Label runat="server" Text="City"></asp:Label></td>
                    <td><asp:TextBox runat="server" ID="txtcity" CssClass="form-input" AutoComplete="off"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><asp:Label runat="server" Text="State"></asp:Label></td>
                    <td><asp:TextBox runat="server" ID="txtstate" CssClass="form-input" AutoComplete="off"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><asp:Label runat="server" Text="Username"></asp:Label></td>
                    <td><asp:TextBox runat="server" ID="txtusername" CssClass="form-input" AutoComplete="off"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><asp:Label runat="server" Text="Password"></asp:Label></td>
                    <td><asp:TextBox runat="server" ID="txtpassword" CssClass="form-input" TextMode="Password" AutoComplete="off"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><asp:Label runat="server" Text="Confirm Password"></asp:Label></td>
                    <td><asp:TextBox runat="server" ID="txtconfirmpassword" CssClass="form-input" TextMode="Password" AutoComplete="off"></asp:TextBox></td>
                </tr>
                <tr>
                    <td colspan="2" class="form-button">
                        <asp:Button runat="server" ID="btnSubmit" Text="Submit" CssClass="submit-btn" OnClick="btnSubmit_Click" />
                    </td>
                </tr>
            </table>
            <div class="message-container">
                <asp:Label runat="server" ID="success" ForeColor="Green"></asp:Label>
                <asp:Label runat="server" ID="error" ForeColor="Red"></asp:Label>
            </div>
        </div>

        <!-- GridView for displaying user details -->
        <div class="grid-container">
            <asp:GridView ID="gvUserDetails" runat="server" AutoGenerateColumns="False" GridLines="Both">
                <Columns>
                    <asp:BoundField DataField="FirstName" HeaderText="First Name" />
                    <asp:BoundField DataField="LastName" HeaderText="Last Name" />
                    <asp:BoundField DataField="Contact" HeaderText="Contact" />
                    <asp:BoundField DataField="Address" HeaderText="Address" />
                    <asp:BoundField DataField="City" HeaderText="City" />
                    <asp:BoundField DataField="State" HeaderText="State" />
                    <asp:BoundField DataField="Username" HeaderText="Username" />
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>

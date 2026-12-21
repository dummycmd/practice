<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Catalog.aspx.cs" Inherits="program3.Catalog" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <title>Mobile Phone Catalog</title>
    <link href="Styles/style.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <h1>Mobile Phone Catalog</h1>
        <div id="catalog">
            <asp:Repeater ID="rptCatalog" runat="server">
                <ItemTemplate>
                    <div class="product">
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Name") %>' width="150" height="200" />
                        <h2><%# Eval("Name") %></h2>
                        <p><strong>Brand:</strong> <%# Eval("Brand") %></p>
                        <p><strong>Price:</strong> $<%# Eval("Price") %></p>
                        <button type="button" onclick="addToCart(<%# Eval("Id") %>)">Add to Cart</button>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </form>
    <script type="text/javascript">
        function addToCart(productId) {
            alert('Product ' + productId + ' added to cart!');
        }
    </script>
</body>
</html>

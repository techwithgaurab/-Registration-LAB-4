<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="Lab4.Registration" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Lab 4 - Validation</title>
    <script>
        function checkUsername(source, args) {
            args.IsValid = args.Value.length >= 5;
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Registration Form</h2>

        <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" HeaderText="Please fix these errors:" />

        Username:
        <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required." Text="*" ForeColor="Red" />
        <asp:CustomValidator ID="cvUsername" runat="server" ControlToValidate="txtUsername" ClientValidationFunction="checkUsername" OnServerValidate="cvUsername_ServerValidate" ErrorMessage="Username must have at least 5 characters." Text="*" ForeColor="Red" />
        <br /><br />

        Email:
        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." Text="*" ForeColor="Red" />
        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Enter a valid email." Text="*" ForeColor="Red" />
        <br /><br />

        Phone:
        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone is required." Text="*" ForeColor="Red" />
        <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone" ValidationExpression="^\d{10}$" ErrorMessage="Phone must be 10 digits." Text="*" ForeColor="Red" />
        <br /><br />

        Age:
        <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvAge" runat="server" ControlToValidate="txtAge" ErrorMessage="Age is required." Text="*" ForeColor="Red" />
        <asp:RangeValidator ID="rvAge" runat="server" ControlToValidate="txtAge" MinimumValue="18" MaximumValue="60" Type="Integer" ErrorMessage="Age must be between 18 and 60." Text="*" ForeColor="Red" />
        <br /><br />

        Password:
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." Text="*" ForeColor="Red" />
        <br /><br />

        Confirm Password:
        <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirm" ErrorMessage="Confirm your password." Text="*" ForeColor="Red" />
        <asp:CompareValidator ID="cmpPassword" runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPassword" ErrorMessage="Passwords do not match." Text="*" ForeColor="Red" />
        <br /><br />

        <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
        <br /><br />
        <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
    </form>
</body>
</html>
<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Ejemplo2ASP._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <asp:Label runat="server" Font-Bold="true" Text="Customer" CssClass="fw-bold fs-4" />
    <br /><br />

    <asp:Table runat="server" CssClass="formBox">
        
        <%-- Fila Zip Code --%>
        <asp:TableRow>
            <asp:TableCell>
                <asp:Label runat="server" Text="Zip Code" />
            </asp:TableCell>
            <asp:TableCell>
                <asp:TextBox runat="server" ID="txtZipCode" CssClass="inputStyle" />

                <asp:RequiredFieldValidator runat="server"
                    ControlToValidate="txtZipCode"
                    Display="Dynamic"
                    ErrorMessage="Zip code is a required field. Please enter a zip code."
                    ForeColor="Red"
                    SetFocusOnError="true"
                    Text="*" />

                <asp:RegularExpressionValidator runat="server"
                    ControlToValidate="txtZipCode"
                    Display="Dynamic"
                    ErrorMessage="Zip code is invalid. Please enter a zip code of the form: #####."
                    ForeColor="Red"
                    SetFocusOnError="true"
                    Text="*"
                    ValidationExpression="\d{5}" />
            </asp:TableCell>
        </asp:TableRow>

        <%-- Fila Phone --%>
        <asp:TableRow>
            <asp:TableCell>
                <asp:Label runat="server" Text="Phone" />
            </asp:TableCell>
            <asp:TableCell>
                <asp:TextBox runat="server" ID="txtPhone" CssClass="inputStyle" />

                <asp:RequiredFieldValidator runat="server"
                    ControlToValidate="txtPhone"
                    Display="Dynamic"
                    ErrorMessage="Phone number is a required field. Please enter a phone number."
                    ForeColor="Red"
                    SetFocusOnError="true"
                    Text="*" />

                <asp:RegularExpressionValidator runat="server"
                    ControlToValidate="txtPhone"
                    Display="Dynamic"
                    ErrorMessage="Phone number is invalid. Please enter a phone number of the form: ###-###-####."
                    ForeColor="Red"
                    SetFocusOnError="true"
                    Text="*"
                    ValidationExpression="\d{3}-\d{3}-\d{4}" />
            </asp:TableCell>
        </asp:TableRow>

    </asp:Table>

    <br />

    <asp:Button 
        runat="server" 
        ID="btnSave" 
        Text="Save" 
        CssClass="btnSave"
        OnClick="btnSave_Click" />

    <br /><br />

    <asp:ValidationSummary runat="server"
        DisplayMode="BulletList"
        ForeColor="Red"
        HeaderText="The following errors have occurred on this page. Please correct them."
        ShowMessageBox="false"
        ShowSummary="true" />

</asp:Content>
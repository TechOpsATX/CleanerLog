<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Cleaner_Log._Default" MasterPageFile="~/Site.Master" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <script type="text/javascript">
        function HideMessage() {
            var message = document.getElementById('<%= lblSuccessMessage.ClientID %>');
            if (message) {
                message.style.display = 'none';
            }
        }

        function ShowMessage() {
            var message = document.getElementById('<%= lblSuccessMessage.ClientID %>');
            if (message) {
                message.style.display = 'block';
                setTimeout(HideMessage, 5000);
            }
        }

        document.addEventListener("DOMContentLoaded", function () {
            var inputs = document.querySelectorAll('input[type="text"]');
            inputs.forEach(function (input) {
                input.addEventListener("keypress", function (event) {
                    if (event.key === "Enter") {
                        event.preventDefault();
                    }
                });
            });
        });
    </script>
    <div class="container mt-1">
        <h2 class="text-center">Cleaner Log</h2>
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="form-group">
                    <asp:Label ID="lblEmployee" runat="server" Text="Employee:" CssClass="form-label"></asp:Label>
                    <asp:TextBox ID="txtEmployee" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <asp:Label ID="lblRecipe" runat="server" Text="Recipe:" CssClass="form-label"></asp:Label>
                    <asp:DropDownList ID="ddlRecipe" runat="server" CssClass="form-control">
                        <asp:ListItem Value="Normal Clean">Normal Clean</asp:ListItem>
                        <asp:ListItem Value="Express Clean">Express Clean</asp:ListItem>
                        <asp:ListItem Value="Rinse">Rinse</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="form-group">
                    <asp:Label ID="lblBasket" runat="server" Text="Basket:" CssClass="form-label"></asp:Label>
                    <asp:TextBox ID="txtBasket" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-12">
                <div class="row mb-2">
                    <div class="col-md-2">
                        <asp:TextBox ID="txt1" runat="server" placeholder="1" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2 mx-2">
                        <asp:TextBox ID="txt2" runat="server" placeholder="2" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt3" runat="server" placeholder="3" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt4" runat="server" placeholder="4" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt5" runat="server" placeholder="5" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                </div>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-12">
                <div class="row mb-2">
                    <div class="col-md-2">
                        <asp:TextBox ID="txt6" runat="server" placeholder="6" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2 mx-2">
                        <asp:TextBox ID="txt7" runat="server" placeholder="7" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt8" runat="server" placeholder="8" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt9" runat="server" placeholder="9" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt10" runat="server" placeholder="10" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                </div>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-12">
                <div class="row mb-2">
                    <div class="col-md-2">
                        <asp:TextBox ID="txt11" runat="server" placeholder="11" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2 mx-2">
                        <asp:TextBox ID="txt12" runat="server" placeholder="12" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt13" runat="server" placeholder="13" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt14" runat="server" placeholder="14" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt15" runat="server" placeholder="15" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                </div>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-12">
                <div class="row mb-2">
                    <div class="col-md-2">
                        <asp:TextBox ID="txt16" runat="server" placeholder="16" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2 mx-2">
                        <asp:TextBox ID="txt17" runat="server" placeholder="17" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt18" runat="server" placeholder="18" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt19" runat="server" placeholder="19" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt20" runat="server" placeholder="20" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                </div>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-12">
                <div class="row mb-2">
                    <div class="col-md-2">
                        <asp:TextBox ID="txt21" runat="server" placeholder="21" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2 mx-2">
                        <asp:TextBox ID="txt22" runat="server" placeholder="22" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt23" runat="server" placeholder="23" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt24" runat="server" placeholder="24" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt25" runat="server" placeholder="25" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                </div>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-12">
                <div class="row mb-2">
                    <div class="col-md-2">
                        <asp:TextBox ID="txt26" runat="server" placeholder="26" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2 mx-2">
                        <asp:TextBox ID="txt27" runat="server" placeholder="27" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt28" runat="server" placeholder="28" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt29" runat="server" placeholder="29" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txt30" runat="server" placeholder="30" CssClass="form-control text-center"></asp:TextBox>
                    </div>
                </div>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-12 text-center">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn btn-primary mx-2" OnClick="btnSubmit_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary mx-2" OnClick="btnClear_Click" />
                <asp:Button ID="btnPrevious" runat="server" Text="Previous" CssClass="btn btn-info mx-2" OnClick="btnPrevious_Click" />
                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn btn-success mx-2" OnClick="btnNext_Click" />
            </div>
        </div>
        <asp:Label ID="lblMessage" runat="server"></asp:Label>
        <asp:Label ID="lblSuccessMessage" runat="server" Visible="false" CssClass="success-message"></asp:Label>
    </div>
</asp:Content>

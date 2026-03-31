<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Archive.aspx.cs" Inherits="Cleaner_Log.Archive" MasterPageFile="~/Site.Master" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <h2 class="text-center">Cleaner Log Archive</h2>
        <div class="row mb-4">
            <div class="col-md-8">
                <div class="input-group">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search..."></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnClearSearch" runat="server" Text="Clear Search" CssClass="btn btn-secondary" OnClick="btnClearSearch_Click" />
                </div>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-12 text-center">
                <asp:Image ID="imgBasket" runat="server" Width="800px" Height="500" ImageUrl="~/Inline Basket.PNG" />
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-12">
                <div style="width: 90%; height: 800px; overflow: auto; margin: 0 auto;">
                    <asp:GridView ID="gvArchive" runat="server" AutoGenerateColumns="false" CssClass="table table-striped gvArchive"
                        Width="100%">
                        <HeaderStyle CssClass="sticky-header" />
                        <Columns>
                            <asp:BoundField DataField="ID" HeaderText="ID" ItemStyle-Width="5%" />
                            <asp:BoundField DataField="Employee" HeaderText="Employee" ItemStyle-Width="15%" />
                            <asp:BoundField DataField="Basket" HeaderText="Basket" ItemStyle-Width="10%" />
                            <asp:BoundField DataField="Recipe" HeaderText="Recipe" ItemStyle-Width="10%" />
                            <asp:BoundField DataField="DateTime" HeaderText="DateTime" ItemStyle-Width="20%" />
                            <asp:BoundField DataField="1" HeaderText="1" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="2" HeaderText="2" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="3" HeaderText="3" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="4" HeaderText="4" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="5" HeaderText="5" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="6" HeaderText="6" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="7" HeaderText="7" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="8" HeaderText="8" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="9" HeaderText="9" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="10" HeaderText="10" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="11" HeaderText="11" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="12" HeaderText="12" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="13" HeaderText="13" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="14" HeaderText="14" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="15" HeaderText="15" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="16" HeaderText="16" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="17" HeaderText="17" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="18" HeaderText="18" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="19" HeaderText="19" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="20" HeaderText="20" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="21" HeaderText="21" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="22" HeaderText="22" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="23" HeaderText="23" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="24" HeaderText="24" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="25" HeaderText="25" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="26" HeaderText="26" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="27" HeaderText="27" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="28" HeaderText="28" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="29" HeaderText="29" ItemStyle-Width="3%" />
                            <asp:BoundField DataField="30" HeaderText="30" ItemStyle-Width="3%" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
    <script type="text/javascript">
        function highlightRows(searchTerm) {
            var rows = document.getElementsByTagName("tr");
            for (var i = 0; i < rows.length; i++) {
                var cells = rows[i].getElementsByTagName("td");
                for (var j = 0; j < cells.length; j++) {
                    if (cells[j].innerHTML.toLowerCase().includes(searchTerm.toLowerCase())) {
                        cells[j].style.backgroundColor = "yellow";
                        break;
                    }
                }
            }
        }

        function clearHighlighting() {
            var rows = document.getElementsByTagName("tr");
            for (var i = 0; i < rows.length; i++) {
                var cells = rows[i].getElementsByTagName("td");
                for (var j = 0; j < cells.length; j++) {
                    cells[j].style.backgroundColor = "";
                }
            }
        }
    </script>
    <style>
        .sticky-header {
            position: sticky;
            top: 0;
            background-color: #fff;
            z-index: 1;
        }
    </style>
</asp:Content>

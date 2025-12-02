<%@ Page Language="C#" AutoEventWireup="true" CodeFile="accdet.aspx.cs" Inherits="accdet" %>

<!DOCTYPE html>
<html> 
<head>
    <title>Account Details</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
     body {
    margin:0;
    background:#f5f5f5;
    font-family: Segoe UI;
}

.header {
    background:#1e1e2e;
    padding:15px;
    font-size:22px;
    color:white;
    text-align:center;
}

.container {
    padding:10px;
}

/* FILTER ROW */
.filter-row {
    display:flex;
    flex-wrap:wrap;
    gap:6px;
    align-items:center;
    background:white;
    padding:10px;
    border-radius:5px;
    margin-bottom:10px;
    box-shadow:0 2px 5px rgba(0,0,0,0.1);
}

.filter-label {
    font-size:14px;
}

.filter-input {
    flex:1;
    height:20px;
    padding:2px;
    font-size:14px;
    min-width:20px;
}

.btn {
    height:40px;
    padding:0 15px;
    background:#d99000;
    color:white;
    border:none;
    cursor:pointer;
    border-radius:5px;
    font-size:14px;
    min-width:90px;
}
.btn:hover{
    background:#a47000;
}

/* Make filters stay in one row in all devices */
@media(max-width:900px){
    .filter-row{
        display:flex;
        flex-wrap:wrap;
    }
    .filter-input, .btn{
        flex:1 0 22%;
    }
}

/* TABLE STYLE */
.table-responsive {
    width:100%;
    border-collapse:collapse;
    font-size:16px;
}

.table-responsive th {
    background:#d99000;
    color:white;
    padding:10px;
    border:1px solid #ddd;
}

.table-responsive td {
    padding:10px;
    border:1px solid #ddd !important;
    white-space:nowrap;
}

.table-responsive tr:nth-child(even){
    background:#fafafa;
}

.table-responsive tr:hover {
    background:#f1f1f1;
}

/* MOBILE – allow horizontal scroll */
@media(max-width:768px){
    .table-responsive {
        display:block;
        overflow-x:auto;
        white-space:nowrap;
    }
}

.footerTotal {
    background:#1e1e2e;
    color:white;
    padding:12px;
    text-align:right;
    font-size:17px;
    font-weight:bold;
}

    </style>
</head>
<body>

    <form id="form1" runat=server>

        <div class="header">Account Details (ACCDET)</div>

        <div class="container">

            <!-- FILTER AREA -->
            <div class="filter-row">
                <span class="filter-label">Search (Any):</span>
                <asp:TextBox ID="txtSearch" runat="server" CssClass="filter-input" 
                             placeholder="AC Code / Doc No / Name"></asp:TextBox>

                <span class="filter-label">From:</span>
                <asp:TextBox ID="txtFrom" runat="server" CssClass="filter-input" TextMode="Date"></asp:TextBox>

                <span class="filter-label">To:</span>
                <asp:TextBox ID="txtTo" runat="server" CssClass="filter-input" TextMode="Date"></asp:TextBox>

                <asp:Button ID="btnFilter" runat="server" CssClass="btn" Text="Filter" 
                            OnClick="btnFilter_Click" />
            </div>

            <!-- GRID -->
            <asp:GridView ID="GridAcc" runat="server" CssClass="table-responsive"
                AutoGenerateColumns="False" GridLines="None" CellPadding="8">

                <Columns>
                    <asp:BoundField DataField="accode" HeaderText="AC Code" />
                    <asp:BoundField DataField="curr" HeaderText="Curr" />
                    <asp:BoundField DataField="doctype" HeaderText="Doc Type" />
                    <asp:BoundField DataField="docno" HeaderText="Doc No" />
                    <asp:BoundField DataField="currname" HeaderText="Currency Name" />
                    <asp:BoundField DataField="docdate" HeaderText="Date" DataFormatString="{0:dd-MM-yyyy}" />
                </Columns>

            </asp:GridView>

            <asp:Label ID="lblFooter" runat="server" CssClass="footerTotal"></asp:Label>

        </div>

    </form>

</body>
</html>

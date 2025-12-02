<%@ Page Language="C#" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="dashboard" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
   "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8">
    <title>Jewellery Store Dashboard</title>

    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css" />
    <link href="http://code.ionicframework.com/ionicons/2.0.0/css/ionicons.min.css" rel="stylesheet" />
    <link href="dist/css/AdminLTE.min.css" rel="stylesheet" />
    <link href="dist/css/skins/_all-skins.min.css" rel="stylesheet" />

    <style>
        .content-wrapper { padding: 15px; }

        @media (min-width: 992px) {
            .col-lg-3-custom {
                width: 33.3333%;
                float: left;
            }
        }

        .small-box.bg-total {
            background-color: #007bff !important;
            color: #fff !important;
        }

        .small-box.bg-open {
            background-color: #ffc107 !important;
            color: #fff !important;
        }

        .small-box.bg-closed {
            background-color: #28a745 !important;
            color: #fff !important;
        }

        .small-box .icon {
            position: absolute;
            top: -15px;
            right: 10px;
            z-index: 0;
            font-size: 90px;
            color: rgba(0,0,0,0.15);
        }

        .modern-chart-box {
            border-radius: 8px;
            background: #fff;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 20px;
        }

        .chart-header {
            background: #f7f7f7;
            color: #333;
            padding: 15px 20px;
            font-size: 1.2rem;
            font-weight: 600;
            border-bottom: 1px solid #eee;
        }
    </style>
</head>

<body class="skin-blue fixed">
    <form id="form1" runat="server">
        <div class="wrapper">

            <header class="main-header">
                <a href="#" class="logo"><b>Jewellery</b> Portal</a>
                <nav class="navbar navbar-static-top" role="navigation">
                    <a href="#" class="sidebar-toggle" data-toggle="offcanvas" role="button">
                        <span class="sr-only">Toggle navigation</span>
                    </a>
                    <div class="navbar-custom-menu">
                        <ul class="nav navbar-nav">
                            <li class="dropdown user user-menu">
                                <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                                    <i class="fa fa-user"></i>
                                    <span class="hidden-xs">
                                        <asp:Label ID="LabelUserFirstName" runat="server" Text="Jewellery Shop"></asp:Label>
                                    </span>
                                </a>

                                <ul class="dropdown-menu">
                                    <li class="user-header bg-light-blue">
                                        <i class="fa fa-user fa-3x" style="color: rgba(255,255,255,0.6);"></i>
                                        <p>
                                            <asp:Label ID="textCompname" runat="server"></asp:Label><br />
                                            <asp:Label ID="LabelFullName" runat="server" Text="Store Owner"></asp:Label>
                                        </p>
                                    </li>

                                    <li class="user-footer">
                                        <div class="pull-right">
                                            <asp:LinkButton ID="btnLogout" runat="server" OnClick="btnLogout_Click"
                                                CssClass="btn btn-default btn-flat">
                                                <i class="fa fa-sign-out"></i> Sign out
                                            </asp:LinkButton>
                                        </div>
                                    </li>
                                </ul>

                            </li>
                        </ul>
                    </div>
                </nav>
            </header>


            <aside class="main-sidebar">
                <section class="sidebar">
                    <ul class="sidebar-menu">
                        <li class="header">JEWELLERY MANAGEMENT</li>
                        <li class="active"><a href="dashboard.aspx"><i class="fa fa-dashboard"></i> <span>Dashboard</span></a></li>
                        <li><a href="accdet.aspx"><i class="fa fa-diamond"></i> <span>Accdet</span></a></li>
                        <li><a href="Orders.aspx"><i class="fa fa-shopping-cart"></i> <span>Orders</span></a></li>
                        <li><a href="InvoiceHistory.aspx"><i class="fa fa-files-o"></i> <span>Invoices</span></a></li>
                    </ul>
                </section>
            </aside>

            <div class="content-wrapper">

                <section class="content-header">
                    <h1>Jewellery Store Dashboard <small>Business Overview</small></h1>
                    <h1>Welcome to <asp:Label ID="showCompname" runat="server" /></h1>
                </section>

                <section class="content">

                    <div class="row">
                        <div class="col-lg-3-custom col-md-4 col-sm-6 col-xs-12">
                            <div class="small-box bg-total">
                                <div class="inner">
                                    <h3><span id="totalcount" runat="server">0</span></h3>
                                    <p>Total Sales</p>
                                </div>
                                <div class="icon"><i class="fa fa-diamond"></i></div>
                                <a href="InvoiceHistory.aspx" class="small-box-footer">More info <i class="fa fa-arrow-circle-right"></i></a>
                            </div>
                        </div>

                        <div class="col-lg-3-custom col-md-4 col-sm-6 col-xs-12">
                            <div class="small-box bg-open">
                                <div class="inner">
                                    <h3><span id="pendingcount" runat="server">0</span></h3>
                                    <p>Total Purchases</p>
                                </div>
                                <div class="icon"><i class="fa fa-shopping-cart"></i></div>
                                <a href="Orders.aspx?status=Pending" class="small-box-footer">View Pending <i class="fa fa-arrow-circle-right"></i></a>
                            </div>
                        </div>

                        <div class="col-lg-3-custom col-md-4 col-sm-6 col-xs-12">
                            <div class="small-box bg-closed">
                                <div class="inner">
                                    <h3><span id="resolvecount" runat="server">0</span></h3>
                                    <p>Completed Sales</p>
                                </div>
                                <div class="icon"><i class="fa fa-check-circle"></i></div>
                                <a href="Orders.aspx?status=Completed" class="small-box-footer">View Completed <i class="fa fa-arrow-circle-right"></i></a>
                            </div>
                        </div>
                    </div>


                    <div class="row">
                        <div class="col-lg-12">
                            <div class="modern-chart-box">
                                <div class="chart-header"><i class="fa fa-bar-chart"></i> Recent Transactions</div>
                                <div class="box-body no-padding">
                                    <table class="table table-hover">
                                        <thead>
                                            <tr>
                                                <th>Invoice No</th>
                                                <th>Customer Name</th>
                                                <th>Item / Gold</th>
                                                <th>Date</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>

                                        <tbody id="recentTickets" runat="server"></tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>

                </section>
            </div>

            <footer class="main-footer">
                <div class="pull-right hidden-xs">Version 1.0</div>
                <strong>&copy; <%= DateTime.Now.Year %> Genbase.</strong> All rights reserved.
            </footer>

        </div>

        <script src="plugins/jQuery/jQuery-2.1.3.min.js"></script>
        <script src="bootstrap/js/bootstrap.min.js"></script>
        <script src="dist/js/app.min.js"></script>
    </form>
</body>
</html>

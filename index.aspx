<%@ Page Language="C#" AutoEventWireup="true" CodeFile="index.aspx.cs" Inherits="index" %>

<!DOCTYPE html>
<html>
<head>
    <title>Online Jewellery Accounting Software</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma;
            background: #f5f5f5;
        }

        .top-navbar {
            background: #333;
            color: white;
            padding: 18px;
            font-size: 22px;
            font-weight: bold;
        }

        .banner {
            background: linear-gradient(135deg,#ff6f61,#f9d423);
            color: white;
            padding: 100px 20px;
            text-align: center;
        }

        .banner h1 {
            font-size: 44px;
            margin: 0;
        }

        .banner p {
            font-size: 18px;
            margin-top: 10px;
        }

        .btn-start {
            background: white;
            padding: 15px 45px;
            font-size: 20px;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            color: black;
            font-weight: bold;
            margin-top: 25px;
        }

        .btn-start:hover {
            background: black;
            color: white;
        }

        .cards-container {
            display: flex;
            gap: 20px;
            justify-content: space-between;
            padding: 40px 50px;
        }

        .card {
            background: white;
            width: 32%;
            padding: 25px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 4px 14px rgba(0,0,0,.2);
            transition: 0.3s;
            cursor: pointer;
        }

        .card:hover {
            transform: scale(1.05);
            background: #f1f1f1;
        }

        .card h3 {
            font-size: 22px;
            color: #333;
        }

        .footer-note {
            background: #333;
            padding: 20px;
            color: white;
            text-align: center;
            margin-top: 30px;
            font-size: 15px;
            letter-spacing: 1px;
        }

        @media (max-width: 768px) {
            .cards-container {
                flex-direction: column;
            }

            .card {
                width: 100%;
            }
        }
    </style>

</head>
<body>

    <div class="top-navbar">
        Jewellery Accounting ERP
    </div>

    <div class="banner">
        <h1>Online Jewellery Accounting Software</h1>
        <p>Billing | Inventory | Sales | Purchase | Karigar | GST | Reports | Gold & Silver Ledger</p>
        
        <a href="login.aspx" class="btn-start" >Get Started</a>
    </div>

    <div class="cards-container">

        <div class="card">
            <h3>Billing & POS</h3>
            <p>Fast barcode billing with GST & print options.</p>
        </div>

        <div class="card">
            <h3>Stock & Inventory</h3>
            <p>Gold, silver & ornaments tracking.</p>
        </div>

        <div class="card">
            <h3>Customer Management</h3>
            <p>Ledger, history, orders & SMS alerts.</p>
        </div>

    </div>

    <div class="footer-note">
        © 2025 Jewellery Accounting Software | All Rights Reserved.
    </div>

</body>
</html>

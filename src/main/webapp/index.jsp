<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>FashionHub - Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: 'Helvetica Neue', sans-serif;
            background: #F4F2EE;
        }

        .navbar {
            width: 100%;
            padding: 22px 40px;
            background: #000;
            color: #fff;
            display: flex;
            justify-content: space-between;
            align-items: center;
            letter-spacing: 2px;
            font-size: 15px;
        }

        .header {
            padding: 40px 60px 10px 60px;
        }

        .header h1 {
            font-weight: 300;
            font-size: 34px;
            letter-spacing: 2px;
            margin-bottom: 5px;
        }

        .header p {
            color: #555;
            letter-spacing: 1px;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            padding: 30px 60px;
        }

        .card {
            background: #FFFFFF;
            padding: 35px;
            border-radius: 14px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
            height: 160px;
            transition: 0.3s;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        }

        .card h3 {
            margin: 0;
            font-weight: 400;
            font-size: 20px;
            letter-spacing: 1.5px;
        }

        .card p {
            margin-top: 10px;
            color: #777;
            font-size: 14px;
        }
    </style>
</head>

<body>

<div class="navbar">
    <div class="logo">FASHIONHUB</div>
    <div>Kasir: <strong><%= request.getAttribute("username") %></strong></div>
</div>

<div class="header">
    <h1>Dashboard</h1>
    <p>Kelola pelanggan, produk, transaksi, dan pembayaran.</p>
</div>

<div class="grid">

    <div class="card">
        <h3>Pelanggan</h3>
        <p>Tambah dan kelola data pelanggan.</p>
    </div>

    <div class="card">
        <h3>Produk Pakaian</h3>
        <p>Kelola Baju, Celana, dan Aksesoris.</p>
    </div>

    <div class="card">
        <h3>Transaksi Baru</h3>
        <p>Buat transaksi dan tambahkan item.</p>
    </div>

    <div class="card">
        <h3>Riwayat Transaksi</h3>
        <p>Lihat transaksi yang telah diproses.</p>
    </div>

    <div class="card">
        <h3>Pembayaran</h3>
        <p>Pilih metode Cash atau QRIS.</p>
    </div>

    <div class="card">
        <h3>Kasir</h3>
        <p>Informasi kasir & shift.</p>
    </div>

</div>

</body>
</html>

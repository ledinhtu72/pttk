<%@ page contentType="text/html; charset=UTF-8"%>
<link rel="stylesheet" href="css/style.css">

<style>
body {
	font-family: Arial, sans-serif;
	background: #f4f7fb;
}

.header {
	width: 100%;
	background: linear-gradient(135deg, #4a90e2, #357ac6);
	padding: 25px 0;
	text-align: center;
	color: white;
	margin-bottom: 30px;
	box-shadow: 0px 3px 8px rgba(0, 0, 0, 0.2);
}

.header h1 {
	margin: 0;
	font-size: 28px;
	letter-spacing: 1px;
}

.menu-card {
	background: white;
	padding: 25px;
	border-radius: 10px;
	margin: 0 auto;
	width: 600px;
	box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
	text-align: center;
	transition: 0.3s;
}

.menu-card:hover {
	transform: translateY(-3px);
	box-shadow: 0px 6px 15px rgba(0, 0, 0, 0.15);
}

.menu-btn {
	display: block;
	margin: 20px auto;
	padding: 14px 20px;
	width: 70%;
	text-align: center;
	font-size: 17px;
	text-decoration: none;
	background: #4a90e2;
	color: white;
	border-radius: 6px;
	transition: 0.25s;
}

.menu-btn:hover {
	background: #357ac6;
}

.footer {
	margin-top: 40px;
	text-align: center;
	font-size: 13px;
	color: #777;
}
</style>

<div class="header">
	<h1>Hệ Thống Quản Lý Giải Bóng Đá</h1>
</div>

<div class="menu-card">
	<h2>Chức năng chính</h2>
	<p style="color: #666;">Chọn một chức năng bên dưới để bắt đầu</p>

	<!-- MODULE 1 -->
	<a class="menu-btn" href="ql/gdDanhSachDoi.jsp">⚽ Quản lý đội bóng</a>

	<!-- MODULE 2 -->
	<a class="menu-btn" href="ltd/gdDanhSachLich.jsp">📅 Lịch thi đấu</a>

	<!-- MODULE 3 -->
	<a class="menu-btn" href="bxh/gdBangXepHang.jsp">📊 Bảng xếp hạng</a> <a
		class="menu-btn" href="kq/gdNhapKetQua.jsp">📝 Nhập kết quả trận
		đấu</a>

</div>

<div class="footer">© Namle – Hệ thống quản lý bóng đá</div>

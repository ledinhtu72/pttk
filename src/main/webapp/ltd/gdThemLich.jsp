<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.TeamDAO, model.Team, java.util.List"%>

<%
TeamDAO tdao = new TeamDAO();
List<Team> teams = tdao.getAll();
%>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Thêm lịch</title>

<!-- Bootstrap 5 CSS CDN -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
	crossorigin="anonymous">

<style>
body {
	background-color: #f8f9fa;
	padding: 20px;
}
</style>

</head>
<body>

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-md-8">
				<div class="card shadow-sm mt-4">
					<div class="card-header bg-primary text-white">
						<h2 class="mb-0 text-center">Thêm lịch thi đấu</h2>
					</div>
					<div class="card-body">
						<form action="xlThemLich.jsp" method="post">

							<div class="mb-3">
								<label for="doiNha" class="form-label">Đội nhà</label> <select
									class="form-select" id="doiNha" name="doiNha" required>
									<option value="">-- Chọn đội --</option>
									<%
									for (Team t : teams) {
									%>
									<option value="<%=t.getMaDoi()%>"><%=t.getTenDoi()%></option>
									<%
									}
									%>
								</select>
							</div>

							<div class="mb-3">
								<label for="doiKhach" class="form-label">Đội khách</label> <select
									class="form-select" id="doiKhach" name="doiKhach" required>
									<option value="">-- Chọn đội --</option>
									<%
									for (Team t : teams) {
									%>
									<option value="<%=t.getMaDoi()%>"><%=t.getTenDoi()%></option>
									<%
									}
									%>
								</select>
							</div>

							<div class="mb-3">
								<label for="ngayThiDau" class="form-label">Ngày thi đấu</label>
								<input type="date" class="form-control" id="ngayThiDau"
									name="ngayThiDau" required>
							</div>

							<div class="mb-3">
								<label for="sanThiDau" class="form-label">Sân thi đấu</label> <input
									type="text" class="form-control" id="sanThiDau"
									name="sanThiDau" required>
							</div>

							<div class="mb-3">
								<label for="vongDau" class="form-label">Vòng đấu</label> <input
									type="text" class="form-control" id="vongDau" name="vongDau"
									placeholder="Ví dụ: Vòng 1" required>
							</div>

							<div class="mb-3">
								<label for="loaiTran" class="form-label">Loại trận</label> <select
									class="form-select" id="loaiTran" name="loaiTran" required>
									<option value="">-- Chọn loại trận --</option>
									<option value="Vòng bảng">Vòng bảng</option>
									<option value="Tứ kết">Tứ kết</option>
									<option value="Bán kết">Bán kết</option>
									<option value="Chung kết">Chung kết</option>
								</select>
							</div>

							<div class="d-grid gap-2 d-md-flex justify-content-md-end">
								<button type="submit" class="btn btn-success me-md-2">Lưu
									lịch</button>
								<a href="gdDanhSachLich.jsp" class="btn btn-secondary">Danh
									sách lịch</a>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Bootstrap 5 JS CDN (optional, for interactive components if needed) -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
		crossorigin="anonymous"></script>

</body>
</html>
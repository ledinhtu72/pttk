<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.MatchDAO, model.Match, java.util.List"%>

<%
MatchDAO dao = new MatchDAO();
List<Match> list = dao.getAll();
%>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Danh sách lịch thi đấu</title>
<!-- Bootstrap 5 CSS CDN -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #f8f9fa;
}
</style>
</head>
<body>

	<div class="container mt-4">
		<div class="row justify-content-center">
			<div class="col-12">
				<div class="card shadow-sm">
					<div
						class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
						<h2 class="mb-0">Lịch thi đấu</h2>
						<a href="gdThemLich.jsp" class="btn btn-light">+ Thêm lịch</a>
					</div>
					<div class="card-body p-0">
						<div class="table-responsive">
							<table class="table table-striped table-hover mb-0">
								<thead class="table-dark">
									<tr>
										<th>Mã trận</th>
										<th>Đội nhà</th>
										<th>Đội khách</th>
										<th>Ngày thi đấu</th>
										<th>Sân thi đấu</th>
										<th>Vòng đấu</th>
										<th>Loại trận</th>
										<th>Thao tác</th>
									</tr>
								</thead>
								<tbody>
									<%
									int i = 1;
									for (Match m : list) {
									%>
									<tr>
										<td><%=i++%></td>
										<td><strong><%=m.getDoiNha()%></strong></td>
										<td><%=m.getDoiKhach()%></td>
										<td><%=m.getNgayThiDau()%></td>
										<td><%=m.getSanThiDau()%></td>
										<td><%=m.getVongDau()%></td>
										<td><%=m.getLoaiTran()%></td>
										<td><a
											href="gdCapNhatLich.jsp?maTran=<%=m.getMaTran()%>"
											class="btn btn-primary btn-sm me-1">Sửa</a> <a
											href="xlXoaLich.jsp?maTran=<%=m.getMaTran()%>"
											class="btn btn-danger btn-sm"
											onclick="return confirm('Bạn có chắc muốn xóa?');">Xóa</a></td>
									</tr>
									<%
									}
									%>
								</tbody>
							</table>
						</div>
					</div>
				</div>
			</div>
		</div>
		<div class="row mt-3">
			<div class="col-12 text-center">
				<a href="../index.jsp" class="btn btn-secondary">Quay lại trang
					chủ</a>
			</div>
		</div>
	</div>

	<!-- Bootstrap 5 JS CDN (optional) -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
<%@ page contentType="text/html; charset=UTF-8"%>
<%@ page import="dao.TeamDAO, model.Team, java.util.List"%>
<link rel="stylesheet" href="../css/style.css">

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Danh sách đội bóng</title>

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
						<h2 class="mb-0">Danh sách đội bóng</h2>
						<a href="gdThemDoi.jsp" class="btn btn-light">+ Thêm đội mới</a>
					</div>
					<div class="card-body p-0">
						<div class="table-responsive">
							<table class="table table-striped table-hover mb-0">
								<thead class="table-dark">
									<tr>
										<th>Mã đội</th>
										<th>Tên đội</th>
										<th>HLV</th>
										<th>Liên hệ</th>
										<th>Thao tác</th>
									</tr>
								</thead>
								<tbody>
									<%
									TeamDAO dao = new TeamDAO();
									List<Team> list = dao.getAll();
									for (Team t : list) {
									%>
									<tr>
										<td><%=t.getMaDoi()%></td>
										<td><strong><%=t.getTenDoi()%></strong></td>
										<td><%=t.getHlv()%></td>
										<td><%=t.getThongTinLienHe()%></td>
										<td><a class="btn btn-primary btn-sm me-1"
											href="gdCapNhatDoi.jsp?maDoi=<%=t.getMaDoi()%>">Sửa</a> <a
											class="btn btn-danger btn-sm delete"
											href="xoaDoi.jsp?maDoi=<%=t.getMaDoi()%>"
											onclick="return confirm('Bạn có chắc muốn xóa đội này?');">Xóa</a>
										</td>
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
				<a href="../index.jsp" class="btn btn-secondary">← Quay lại
					trang chủ</a>
			</div>
		</div>
	</div>


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
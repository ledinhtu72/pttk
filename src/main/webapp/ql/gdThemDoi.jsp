<%@ page contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Thêm đội bóng</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet" href="../css/style.css">
<style>
body {
	background-color: #f8f9fa;
}
</style>
</head>
<body>

	<div class="container mt-4">
		<div class="row justify-content-center">
			<div class="col-md-6">
				<div class="card shadow-sm">
					<div class="card-header bg-primary text-white">
						<h2 class="mb-0 text-center">Thêm đội bóng</h2>
					</div>
					<div class="card-body">
						<form action="xlThemDoi.jsp" method="post">

							<div class="mb-3">
								<label for="maDoi" class="form-label">Mã đội</label> <input
									type="text" class="form-control" id="maDoi" name="maDoi"
									required>
							</div>

							<div class="mb-3">
								<label for="tenDoi" class="form-label">Tên đội</label> <input
									type="text" class="form-control" id="tenDoi" name="tenDoi"
									required>
							</div>

							<div class="mb-3">
								<label for="hlv" class="form-label">HLV</label> <input
									type="text" class="form-control" id="hlv" name="hlv" required>
							</div>

							<div class="mb-3">
								<label for="lh" class="form-label">Liên hệ</label> <input
									type="text" class="form-control" id="lh" name="lh" required>
							</div>

							<div class="d-grid gap-2 d-md-flex justify-content-md-end">
								<button type="submit" class="btn btn-success me-md-2">Lưu
									đội</button>
								<a href="gdDanhSachDoi.jsp" class="btn btn-secondary">← Quay
									lại</a>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
		<div class="row mt-3">
			<div class="col-12 text-center">
				<a href="../index.jsp" class="btn btn-outline-secondary">← Quay
					lại trang chủ</a>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
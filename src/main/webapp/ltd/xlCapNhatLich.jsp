<%@ page import="dao.MatchDAO, model.Match"%>
<%@ page contentType="text/html; charset=UTF-8"%>
<%
request.setCharacterEncoding("UTF-8");
int maTran = Integer.parseInt(request.getParameter("maTran"));
String doiNha = request.getParameter("doiNha");
String doiKhach = request.getParameter("doiKhach");
java.sql.Date ngay = null;
try {
	String d = request.getParameter("ngayThiDau");
	if (d != null && !d.isEmpty())
		ngay = java.sql.Date.valueOf(d);
} catch (Exception e) {
}
String san = request.getParameter("sanThiDau");
String vong = request.getParameter("vongDau");
String loai = request.getParameter("loaiTran");

Match m = new Match();
m.setMaTran(maTran);
m.setDoiNha(doiNha);
m.setDoiKhach(doiKhach);
m.setNgayThiDau(ngay);
m.setSanThiDau(san);
m.setVongDau(vong);
m.setLoaiTran(loai);

MatchDAO dao = new MatchDAO();
boolean ok = dao.update(m);
if (ok)
	response.sendRedirect("gdDanhSachLich.jsp");
else
	out.println("Cập nhật lỗi.");
%>

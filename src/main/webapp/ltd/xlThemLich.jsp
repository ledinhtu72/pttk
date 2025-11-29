<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.MatchDAO, model.Match, java.util.List"%>
<%
request.setCharacterEncoding("UTF-8");

String doiNha = request.getParameter("doiNha");
String doiKhach = request.getParameter("doiKhach");
String ngayThiDau = request.getParameter("ngayThiDau");
String sanThiDau = request.getParameter("sanThiDau");
String vongDau = request.getParameter("vongDau");
String loaiTran = request.getParameter("loaiTran");


if (doiNha == null || doiNha.trim().isEmpty() || 
    doiKhach == null || doiKhach.trim().isEmpty() || 
    ngayThiDau == null || ngayThiDau.trim().isEmpty() || 
    sanThiDau == null || sanThiDau.trim().isEmpty()) {
%>
<h3 style="color: red;">❌ Vui lòng điền đầy đủ thông tin!</h3>
<a href="gdThemLich.jsp">Quay lại</a>
<%
    return;
}


if (doiNha.equals(doiKhach)) {
%>
<h3 style="color: red;">❌ Đội nhà và đội khách không được trùng nhau!</h3>
<a href="gdThemLich.jsp">Quay lại</a>
<%
    return; 
}


MatchDAO dao = new MatchDAO(); 
try {
    java.sql.Date date = java.sql.Date.valueOf(ngayThiDau);
    List<Match> existingMatches = dao.getMatchesByDateAndStadium(ngayThiDau, sanThiDau); 
    if (!existingMatches.isEmpty()) {
%>
<h3 style="color: red;">❌ Ngày <%= ngayThiDau %> và sân <%= sanThiDau %> đã được sử dụng cho trận đấu khác! Vui lòng chọn ngày/sân khác.</h3>
<a href="gdThemLich.jsp">Quay lại</a>
<%
        return; 
    }
} catch (IllegalArgumentException e) {
%>
<h3 style="color: red;">❌ Ngày thi đấu không hợp lệ! Vui lòng chọn định dạng YYYY-MM-DD.</h3>
<a href="gdThemLich.jsp">Quay lại</a>
<%
    return;
}

Match m = new Match();
m.setDoiNha(doiNha);
m.setDoiKhach(doiKhach);
m.setNgayThiDau(java.sql.Date.valueOf(ngayThiDau));
m.setSanThiDau(sanThiDau);
m.setVongDau(vongDau);
m.setLoaiTran(loaiTran);

boolean ok = dao.insert(m);

if (ok) {
%>
<h3 style="color: green;">✔ Thêm lịch thành công!</h3>
<%
} else {
%>
<h3 style="color: red;">❌ Lỗi! Không thể thêm lịch. Vui lòng thử lại.</h3>
<%
}
%>

<a href="gdDanhSachLich.jsp">Danh sách lịch</a>
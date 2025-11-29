<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.TeamDAO, model.Team"%>
<%
String maDoi = request.getParameter("maDoi");
String tenDoi = request.getParameter("tenDoi");
String hlv = request.getParameter("hlv");
String lh = request.getParameter("lh");

Team t = new Team(maDoi, tenDoi, hlv, lh);

TeamDAO dao = new TeamDAO(); // tạo đối tượng DAO
boolean success = dao.addTeam(t); // gọi instance method

if (success) {
%>
<script>
	alert('Thêm đội bóng thành công!');
	location = 'gdDanhSachDoi.jsp';
</script>
<%
} else {
%>
<script>
	alert('Lỗi: Mã đội trùng!');
	history.back();
</script>
<%
}
%>

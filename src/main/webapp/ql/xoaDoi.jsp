<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="dao.TeamDAO" %>
<%
    String ma = request.getParameter("maDoi");

    TeamDAO dao = new TeamDAO();  
    boolean success = dao.deleteTeam(ma);

    if (success) {
%>
        <script>
            alert('Xóa đội bóng thành công!');
            location='gdDanhSachDoi.jsp';
        </script>
<%
    } else {
%>
        <script>
            alert('Không thể xóa đội bóng!');
            history.back();
        </script>
<%
    }
%>

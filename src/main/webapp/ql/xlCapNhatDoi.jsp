<%@ page contentType="text/html; charset=UTF-8"%>
<%@ page import="dao.TeamDAO, model.Team" %>
<%
    // Lấy dữ liệu từ form
    String maDoi = request.getParameter("maDoi");
    String tenDoi = request.getParameter("tenDoi");
    String hlv = request.getParameter("hlv");
    String lh = request.getParameter("lh");

    // Tạo đối tượng Team
    Team t = new Team(maDoi, tenDoi, hlv, lh);

    // Tạo DAO và gọi phương thức cập nhật
    TeamDAO dao = new TeamDAO();
    boolean success = dao.updateTeam(t);

    if (success) {
%>
        <script>
            alert('Cập nhật đội bóng thành công!');
            location='gdDanhSachDoi.jsp';
        </script>
<%
    } else {
%>
        <script>
            alert('Lỗi khi cập nhật đội bóng!');
            history.back();
        </script>
<%
    }
%>
